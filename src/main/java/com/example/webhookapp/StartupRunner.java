package com.example.webhookapp;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.http.HttpEntity;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Component;
import org.springframework.web.client.RestTemplate;

@Component
public class StartupRunner implements CommandLineRunner {
    
    private static final Logger logger = LoggerFactory.getLogger(StartupRunner.class);
    
    @Autowired
    private SqlTestService sqlTestService;
    
    @Autowired
    private RestTemplate restTemplate;
    
    @Override
    public void run(String... args) throws Exception {
        try {

            // Step 1: Generate webhook
            logger.info("Step 1: Generating webhook...");
            String url = "https://bfhldevapigw.healthrx.co.in/hiring/generateWebhook/JAVA";
            Map<String, String> reqBody = Map.of(
                "name", "John Doe",
                "regNo", "REG12347",
                "email", "john@example.com"
            );
            
            // Fix: Add Content-Type header for JSON
            HttpHeaders headers = new HttpHeaders();
            headers.setContentType(MediaType.APPLICATION_JSON);
            HttpEntity<Map<String, String>> entity = new HttpEntity<>(reqBody, headers);
            
            ResponseEntity<Map> response = restTemplate.postForEntity(url, entity, Map.class);

            Map<String, Object> responseBody = response.getBody();
            if (responseBody == null) {
                throw new RuntimeException("Response body is null");
            }
            
            String webhookUrl = (String) responseBody.get("webhook");
            String accessToken = (String) responseBody.get("accessToken");
            logger.info("Webhook URL: {}", webhookUrl);
            logger.info("Access Token: {}", accessToken);

            // Step 2: Test SQL query locally first
            logger.info("Step 2: Testing SQL query locally...");
            sqlTestService.testSqlQuery();

            // Step 3: SQL query for Question 2 (since REG12347 ends with 47, which is odd)
            // For each employee, count how many department colleagues are younger than them
            String finalQuery = "SELECT e.EMP_ID, e.FIRST_NAME, e.LAST_NAME, d.DEPARTMENT_NAME, (SELECT COUNT(*) FROM EMPLOYEE e2 WHERE e2.DEPARTMENT = e.DEPARTMENT AND e2.DOB > e.DOB) AS YOUNGER_EMPLOYEES_COUNT FROM EMPLOYEE e JOIN DEPARTMENT d ON e.DEPARTMENT = d.DEPARTMENT_ID ORDER BY e.EMP_ID DESC";

            // Step 3.5: Store the result (optional but requested)
            try {
                Files.writeString(Path.of("target/finalQuery.sql"), finalQuery);
                logger.info("SQL query saved to target/finalQuery.sql");
            } catch (IOException e) {
                logger.warn("Could not save SQL query to file: {}", e.getMessage());
            }

            // Step 4: Submit solution
            logger.info("Step 4: Submitting solution...");
            String submitUrl = "https://bfhldevapigw.healthrx.co.in/hiring/testWebhook/JAVA";
            HttpHeaders submitHeaders = new HttpHeaders();
            submitHeaders.setContentType(MediaType.APPLICATION_JSON);
            submitHeaders.set("Authorization", accessToken); // Remove "Bearer " prefix as per requirements

            Map<String, String> ansBody = Map.of("finalQuery", finalQuery);
            HttpEntity<Map<String, String>> answerEntity = new HttpEntity<>(ansBody, submitHeaders);

            ResponseEntity<String> submitResponse = restTemplate.postForEntity(submitUrl, answerEntity, String.class);

            logger.info("Submission status: {}", submitResponse.getStatusCode());
            logger.info("Submission response: {}", submitResponse.getBody());
            
        } catch (RuntimeException e) {
            logger.error("Error during webhook execution: {}", e.getMessage(), e);
            throw e;
        }
    }
}


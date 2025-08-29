package com.example.webhookapp;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.stereotype.Service;

@Service
public class SqlTestService {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    public void testSqlQuery() {
        System.out.println("=== Testing SQL Query Locally ===");
        
        String sqlQuery = """
            SELECT 
              e.EMP_ID,
              e.FIRST_NAME,
              e.LAST_NAME,
              d.DEPARTMENT_NAME,
              (
                SELECT COUNT(*)
                FROM EMPLOYEE e2
                WHERE
                  e2.DEPARTMENT = e.DEPARTMENT
                  AND e2.DOB > e.DOB
              ) AS YOUNGER_EMPLOYEES_COUNT
            FROM 
              EMPLOYEE e
            JOIN 
              DEPARTMENT d
              ON e.DEPARTMENT = d.DEPARTMENT_ID
            ORDER BY 
              e.EMP_ID DESC
            """;

        try {
            List<Map<String, Object>> results = jdbcTemplate.queryForList(sqlQuery);
            
            System.out.println("Query executed successfully!");
            System.out.println("Results:");
            System.out.println("EMP_ID | FIRST_NAME | LAST_NAME | DEPARTMENT_NAME | YOUNGER_EMPLOYEES_COUNT");
            System.out.println("-------|------------|-----------|-----------------|------------------------");
            
            for (Map<String, Object> row : results) {
                System.out.printf("%-7s | %-11s | %-10s | %-16s | %-24s%n",
                    row.get("EMP_ID"),
                    row.get("FIRST_NAME"),
                    row.get("LAST_NAME"),
                    row.get("DEPARTMENT_NAME"),
                    row.get("YOUNGER_EMPLOYEES_COUNT"));
            }
            
            System.out.println("\nTotal rows returned: " + results.size());
            
        } catch (RuntimeException e) {
            System.err.println("Error executing SQL query: " + e.getMessage());
            System.err.println("Stack trace: " + e);
        }
        
        System.out.println("=== End SQL Test ===\n");
    }
}

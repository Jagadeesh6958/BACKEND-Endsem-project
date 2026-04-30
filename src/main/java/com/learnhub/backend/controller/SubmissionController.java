package com.learnhub.backend.controller;

import com.learnhub.backend.entity.Submission;
import com.learnhub.backend.service.SubmissionService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api/submissions")
@CrossOrigin(origins = "*")
public class SubmissionController {

    @Autowired
    private SubmissionService submissionService;

    @PostMapping
    public Submission submitAssignment(@RequestBody Submission submission) {
        return submissionService.submitAssignment(submission);
    }

    @GetMapping("/user/{userId}")
    public List<Submission> getUserSubmissions(@PathVariable Long userId) {
        return submissionService.getSubmissionsByUserId(userId);
    }

    @GetMapping("/assignment/{assignmentId}")
    public List<Submission> getAssignmentSubmissions(@PathVariable Long assignmentId) {
        return submissionService.getSubmissionsByAssignmentId(assignmentId);
    }

    @PutMapping("/{id}/grade")
    public Submission gradeSubmission(@PathVariable Long id, @RequestBody Map<String, String> payload) {
        return submissionService.gradeSubmission(id, payload.get("grade"), payload.get("feedback"));
    }
}

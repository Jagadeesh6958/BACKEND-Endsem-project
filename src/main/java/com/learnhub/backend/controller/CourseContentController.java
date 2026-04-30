package com.learnhub.backend.controller;

import com.learnhub.backend.entity.CourseContent;
import com.learnhub.backend.service.CourseContentService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/content")
@CrossOrigin(origins = "*")
public class CourseContentController {

    @Autowired
    private CourseContentService courseContentService;

    @GetMapping("/course/{courseId}")
    public List<CourseContent> getContentByCourseId(@PathVariable Long courseId) {
        return courseContentService.getContentByCourseId(courseId);
    }

    @PostMapping
    public CourseContent addCourseContent(@RequestBody CourseContent content) {
        return courseContentService.addCourseContent(content);
    }

    @PutMapping("/{id}")
    public CourseContent updateContent(@PathVariable Long id, @RequestBody CourseContent content) {
        return courseContentService.updateContent(id, content);
    }

    @DeleteMapping("/{id}")
    public void deleteContent(@PathVariable Long id) {
        courseContentService.deleteContent(id);
    }
}

package com.learnhub.backend.service;

import com.learnhub.backend.entity.CourseContent;
import com.learnhub.backend.repository.CourseContentRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class CourseContentService {
    @Autowired
    private CourseContentRepository courseContentRepository;

    public CourseContent addCourseContent(CourseContent content) {
        return courseContentRepository.save(content);
    }

    public List<CourseContent> getContentByCourseId(Long courseId) {
        return courseContentRepository.findByCourseId(courseId);
    }

    public CourseContent updateContent(Long id, CourseContent contentDetails) {
        CourseContent content = courseContentRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Course content not found"));
        content.setTitle(contentDetails.getTitle());
        content.setType(contentDetails.getType());
        content.setDuration(contentDetails.getDuration());
        content.setUrl(contentDetails.getUrl());
        content.setBody(contentDetails.getBody());
        return courseContentRepository.save(content);
    }

    public void deleteContent(Long id) {
        courseContentRepository.deleteById(id);
    }
}

package spring.ex.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import spring.ex.model.Exam;

public interface IExamService {
    Page<Exam> findExamPagination(Pageable pageable);
    Exam findById(Long id);
    Exam save(Exam exam);
}

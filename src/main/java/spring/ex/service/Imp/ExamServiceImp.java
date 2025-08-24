package spring.ex.service.Imp;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import spring.ex.model.Exam;
import spring.ex.repository.IExamRepository;
import spring.ex.service.IExamService;

import java.util.NoSuchElementException;

@Service
public class ExamServiceImp implements IExamService {
    @Autowired
    private IExamRepository examRepository;


    @Override
    public Page<Exam> findExamPagination(Pageable pageable) {
        return examRepository.findAll(pageable);
    }

    @Override
    public Exam findById(Long id) {
        return examRepository.findById(id).orElseThrow(()-> new NoSuchElementException("Exam not found"));
    }

    @Override
    public Exam save(Exam exam) {
        return examRepository.save(exam);
    }
}

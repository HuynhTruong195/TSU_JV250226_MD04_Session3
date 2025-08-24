package spring.ex.service;

import spring.ex.model.Question;

import java.util.List;

public interface IQuestionService {
    List<Question> findAllByExamId(Long id);
}

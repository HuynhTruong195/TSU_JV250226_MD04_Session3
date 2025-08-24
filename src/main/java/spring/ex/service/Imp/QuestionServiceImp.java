package spring.ex.service.Imp;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import spring.ex.model.Question;
import spring.ex.repository.IQuestionRepository;
import spring.ex.service.IQuestionService;

import java.util.List;

@Service
public class QuestionServiceImp implements IQuestionService {
    @Autowired
    private IQuestionRepository questionRepository;
    @Override
    public List<Question> findAllByExamId(Long id) {
        return questionRepository.findAllByExam_Id(id);
    }
}

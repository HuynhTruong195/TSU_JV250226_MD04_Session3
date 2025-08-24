package spring.ex.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import spring.ex.model.Exam;
import spring.ex.service.IExamService;
import spring.ex.service.IQuestionService;

import java.util.List;

@Controller
@RequestMapping("/question")
public class QuestionController {

    @Autowired
    private IQuestionService iQuestionService;
    @Autowired
    private IExamService iExamService;

    @GetMapping("/exam/{id}")
    public String question(@PathVariable Long id, Model model) {
        model.addAttribute("question", iQuestionService.findAllByExamId(id));
        model.addAttribute("exam", iExamService.findById(id).getTitle());
        return "question/questionList";
    }
}


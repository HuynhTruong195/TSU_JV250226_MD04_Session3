package spring.ex.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.web.PageableDefault;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import spring.ex.model.Exam;
import spring.ex.service.IExamService;

@Controller
@RequestMapping("/exams")
public class ExamController {
    @Autowired
    private IExamService examService;

    @GetMapping
    public String listExams(@PageableDefault(page = 0, size = 5) Pageable pageable, Model model) {
        model.addAttribute("page", examService.findExamPagination(pageable));
        return "exam/examList";
    }

    @GetMapping("/initadd")
    public String initAdd(Model model) {
        model.addAttribute("exam", new Exam());
        return "exam/addExam";
    }

    @PostMapping("/add")
    public String addExam(@ModelAttribute("exam") Exam exam
            , BindingResult result
            , Model model) {
        if (result.hasErrors()) {
            return "exam/addExam";
        }
            examService.save(exam);
        return "redirect:/exams";
    }

}

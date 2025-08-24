package spring.ex.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import spring.ex.model.Exam;
@Repository
public interface IExamRepository extends JpaRepository<Exam,Long> {
}

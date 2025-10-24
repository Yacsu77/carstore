package br.com.carstore.repository;

import br.com.carstore.entity.CarEntity;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CarRepository extends JpaRepository<CarEntity, Long> {
    
    List<CarEntity> findByNameContainingIgnoreCase(String name);
    
    List<CarEntity> findByColorContainingIgnoreCase(String color);
}

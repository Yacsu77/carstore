package br.com.carstore.config;

import br.com.carstore.entity.CarEntity;
import br.com.carstore.repository.CarRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

@Component
public class DataInitializer implements CommandLineRunner {

    private static final Logger logger = LoggerFactory.getLogger(DataInitializer.class);

    @Autowired
    private CarRepository carRepository;

    @Override
    public void run(String... args) throws Exception {
        logger.info("Iniciando DataInitializer...");
        
        try {
            // Verificar se já existem dados para evitar duplicação
            long count = carRepository.count();
            logger.info("Quantidade de carros encontrados: {}", count);
        
        if (count == 0) {
            // Inserir dados de exemplo para carros
            CarEntity car1 = new CarEntity();
            car1.setName("Honda Civic");
            car1.setColor("Branco");
            car1.setDescription("Carro econômico e confiável, ideal para o dia a dia.");
            car1.setImageUrl("https://upload.wikimedia.org/wikipedia/commons/thumb/6/63/Honda_Civic_Hybrid_%282022%2C_Europe%29_IAA_2023_1X7A0545_%282%29.jpg/1200px-Honda_Civic_Hybrid_%282022%2C_Europe%29_IAA_2023_1X7A0545_%282%29.jpg");
            car1.setPrice(85000.00);
            carRepository.save(car1);

            CarEntity car2 = new CarEntity();
            car2.setName("Toyota Corolla");
            car2.setColor("Prata");
            car2.setDescription("Sedan compacto com excelente custo-benefício.");
            car2.setImageUrl("https://cdn.motor1.com/images/mgl/6ZzYpG/s1/toyota-corolla-hybrid-2024.webp");
            car2.setPrice(92000.00);
            carRepository.save(car2);

            CarEntity car3 = new CarEntity();
            car3.setName("Volkswagen Golf");
            car3.setColor("Azul");
            car3.setDescription("Hatchback esportivo com tecnologia avançada.");
            car3.setImageUrl("https://s2-autoesporte.glbimg.com/UEBlFkipa5oVi2SOTLamlUzhe_Q=/0x0:620x413/984x0/smart/filters:strip_icc()/i.s3.glbimg.com/v1/AUTH_cf9d035bf26b4646b105bd958f32089d/internal_photos/bs/2020/d/s/4oHpm0QXenGsIgazOgsw/2017-06-28-vw-golf-r-7.jpg");
            car3.setPrice(78000.00);
            carRepository.save(car3);

            logger.info("Dados iniciais inseridos com sucesso! Total de carros: {}", carRepository.count());
        } else {
            logger.info("Dados já existem no banco. Pulando inserção inicial.");
        }
        
        } catch (Exception e) {
            logger.error("Erro durante inicialização dos dados: {}", e.getMessage(), e);
        }
        
        logger.info("DataInitializer finalizado.");
    }
}

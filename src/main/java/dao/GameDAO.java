package dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;
import jakarta.persistence.Query;

import dto.Game;

@Repository
public class GameDAO {

    private EntityManager em = Persistence.createEntityManagerFactory("m17").createEntityManager();
    private EntityTransaction et = em.getTransaction();

    // Save a new game
    public void save(Game game) {
        et.begin();
        em.persist(game);
        et.commit();
    }

    // Get all games
    public List<Game> getAllGames() {
        return em.createQuery("select g from Game g", Game.class).getResultList();
    }

    // Find game by ID
    public Game findById(int id) {
        return em.find(Game.class, id);
    }

    // Delete a game
    public void delete(int id) {
        Game g = findById(id);
        if (g != null) {
            et.begin();
            em.remove(g);
            et.commit();
        }
    }

    // Update a game
    public void update(Game game) {
        et.begin();
        em.merge(game);
        et.commit();
    }
}

package controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import dao.GameDAO;
import dto.Game;

@Controller
public class GameController {

    @Autowired
    GameDAO dao;

    // Load home page
    @GetMapping("/")
    public String loadMain() {
        return "home.jsp";
    }

    // Load add game form
    @GetMapping("/add")
    public String loadAdd() {
        return "addgame.jsp";
    }

    // Add a new game to the database
    @PostMapping("submit")
    public String addGame(@ModelAttribute Game game, RedirectAttributes attributes) {
        dao.save(game);
        attributes.addFlashAttribute("message", "Game added successfully!");
        return "redirect:home.jsp";
    }

    // View all games
    @GetMapping("/view")
    public String viewAll(ModelMap map) {
        List<Game> games = dao.getAllGames();
        map.put("games", games);
        return "viewgames.jsp";
    }

    // Delete a game by ID
    @GetMapping("/delete")
    public String deleteGame(@RequestParam("id") int id, RedirectAttributes attributes) {
        dao.delete(id);
        attributes.addFlashAttribute("message", "Game deleted successfully!");
        return "redirect:/view";
    }

    // Load edit page with existing data
    @GetMapping("/edit")
    public String editGame(@RequestParam("id") int id, ModelMap map) {
        Game game = dao.findById(id);
        map.put("game", game);
        return "editgame.jsp";
    }

    // Update game details
    @PostMapping("/update")
    public String updateGame(@ModelAttribute Game game, RedirectAttributes attributes) {
        dao.update(game);
        attributes.addFlashAttribute("message", "Game details updated successfully!");
        return "redirect:/view";
    }
}

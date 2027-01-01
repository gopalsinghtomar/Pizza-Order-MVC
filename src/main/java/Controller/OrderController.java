package Controller;

import Model.PizzaOrder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class OrderController {
    @RequestMapping({"/","/pizza"})
    public String ShowOrderPage(){
        System.out.println("Opening Pizza Order Form...");
return "index";
    }
    @RequestMapping(path = "/placeOrder", method = RequestMethod.POST)
    public String geberateBill(@ModelAttribute PizzaOrder order , Model model){

        int basePrice = 0;
        if (order.getPizzaSize().equals("Small")) {
            basePrice = 150;
        } else if (order.getPizzaSize().equals("Medium")) {
            basePrice = 250;
        } else {
            basePrice = 400;
        }

        int cheeseCost = order.getExtraCheese().equals("Yes") ? 50 : 0;
        int totalAmount = (basePrice + cheeseCost) * order.getQuantity();

        System.out.println("New Order Received: " + order);
        System.out.println("Total Bill Amount: Rs. " + totalAmount);

        model.addAttribute("totalBill", totalAmount);
        model.addAttribute("unitPrice", basePrice);

        return "bill";
    }
}

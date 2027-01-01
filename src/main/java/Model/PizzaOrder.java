package Model;

public class PizzaOrder {
    private String customerName;
    private String pizzaSize;
    private int quantity;
    private String extraCheese;

    public PizzaOrder() {}

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getPizzaSize() { return pizzaSize; }
    public void setPizzaSize(String pizzaSize) { this.pizzaSize = pizzaSize; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public String getExtraCheese() { return extraCheese; }
    public void setExtraCheese(String extraCheese) { this.extraCheese = extraCheese; }

    @Override
    public String toString() {
        return "PizzaOrder [customerName=" + customerName + ", pizzaSize=" + pizzaSize + ", quantity=" + quantity + ", extraCheese=" + extraCheese + "]";
    }
}

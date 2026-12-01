package murach.data;

import murach.model.Product;

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.IOException;
import java.util.ArrayList;
import java.util.StringTokenizer;

public class ProductIO {

    public static Product getProduct(String code, String filepath) throws IOException {
        try (BufferedReader in = new BufferedReader(new FileReader(filepath))) {
            String line;
            while ((line = in.readLine()) != null) {
                StringTokenizer tokens = new StringTokenizer(line, "|");
                if (tokens.countTokens() < 3) {
                    continue;
                }

                String productCode = tokens.nextToken();
                if (code != null && code.equalsIgnoreCase(productCode)) {
                    String description = tokens.nextToken();
                    double price = Double.parseDouble(tokens.nextToken());
                    return new Product(productCode, description, price);
                }
            }
        }
        return null;
    }

    public static ArrayList<Product> getProducts(String filepath) throws IOException {
        ArrayList<Product> products = new ArrayList<>();
        try (BufferedReader in = new BufferedReader(new FileReader(filepath))) {
            String line;
            while ((line = in.readLine()) != null) {
                StringTokenizer tokens = new StringTokenizer(line, "|");
                if (tokens.countTokens() < 3) {
                    continue;
                }

                String code = tokens.nextToken();
                String description = tokens.nextToken();
                double price = Double.parseDouble(tokens.nextToken());
                products.add(new Product(code, description, price));
            }
        }
        return products;
    }
}

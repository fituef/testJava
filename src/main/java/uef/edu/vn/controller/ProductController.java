/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package uef.edu.vn.controller;

import java.util.ArrayList;
import java.util.List;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import uef.edu.vn.model.Product;

/**
 *
 * @author ADMIN
 */
@Controller
public class ProductController {

    @GetMapping("/product-detail")
    public String productDetail(@RequestParam("id") int id, Model model) {
        Product product = null;

        for (Product p : getAll()) {
            if (p.getId() == id) {
                product = p;
                break;
            }
        }
        model.addAttribute("product", product);
        return "product-detail";
    }

    public List<Product> getAll() {
        List<Product> lst = new ArrayList<>();

        lst.add(new Product(1, "Dell Latitude 5410", "Laptop doanh nhân bền bỉ", 18500000, 10,
                "Laptop", "Dell",
                "https://images.unsplash.com/photo-1496181133206-80ce9b88a853?q=80&w=1200&auto=format&fit=crop",
                4.8, true));

        lst.add(new Product(2, "MacBook Air M2", "Laptop Apple siêu mỏng nhẹ", 28900000, 7,
                "Laptop", "Apple",
                "https://images.unsplash.com/photo-1587614382346-4ec70e388b28?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(3, "Asus ROG Strix G15", "Gaming laptop RGB", 32900000, 5,
                "Gaming Laptop", "Asus",
                "https://images.unsplash.com/photo-1603302576837-37561b2e2302?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(4, "HP EliteBook 840", "Laptop văn phòng cao cấp", 21900000, 12,
                "Laptop", "HP",
                "https://images.unsplash.com/photo-1593642632823-8f785ba67e45?q=80&w=1200&auto=format&fit=crop",
                4.6, true));

        lst.add(new Product(5, "Lenovo Legion 5", "Gaming laptop hiệu năng cao", 31500000, 6,
                "Gaming Laptop", "Lenovo",
                "https://images.unsplash.com/photo-1588872657578-7efd1f1555ed?q=80&w=1200&auto=format&fit=crop",
                4.8, true));

        lst.add(new Product(6, "Dell XPS 13", "Ultrabook viền mỏng", 35900000, 4,
                "Laptop", "Dell",
                "https://images.unsplash.com/photo-1498050108023-c5249f4df085?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(7, "MacBook Pro M3", "Laptop đồ họa mạnh", 45900000, 3,
                "Laptop", "Apple",
                "https://images.unsplash.com/photo-1541807084-5c52b6b3adef?q=80&w=1200&auto=format&fit=crop",
                5.0, true));

        lst.add(new Product(8, "Acer Nitro 5", "Gaming laptop giá tốt", 23900000, 9,
                "Gaming Laptop", "Acer",
                "https://images.unsplash.com/photo-1518770660439-4636190af475?q=80&w=1200&auto=format&fit=crop",
                4.5, true));

        lst.add(new Product(9, "MSI Katana GF66", "RTX gaming laptop", 27900000, 6,
                "Gaming Laptop", "MSI",
                "https://images.unsplash.com/photo-1525547719571-a2d4ac8945e2?q=80&w=1200&auto=format&fit=crop",
                4.6, true));

        lst.add(new Product(10, "HP Victus 16", "Gaming laptop màn lớn", 26500000, 8,
                "Gaming Laptop", "HP",
                "https://images.unsplash.com/photo-1587614382346-4ec70e388b28?q=80&w=1200&auto=format&fit=crop",
                4.5, true));

        lst.add(new Product(11, "Asus Zenbook 14", "Laptop thời trang", 22500000, 10,
                "Laptop", "Asus",
                "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1200&auto=format&fit=crop",
                4.7, true));

        lst.add(new Product(12, "Surface Laptop 5", "Laptop Microsoft cao cấp", 34900000, 5,
                "Laptop", "Microsoft",
                "https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=1200&auto=format&fit=crop",
                4.8, true));

        lst.add(new Product(13, "LG Gram 16", "Laptop siêu nhẹ", 29900000, 7,
                "Laptop", "LG",
                "https://images.unsplash.com/photo-1515879218367-8466d910aaa4?q=80&w=1200&auto=format&fit=crop",
                4.7, true));

        lst.add(new Product(14, "Razer Blade 15", "Gaming laptop RGB", 52900000, 2,
                "Gaming Laptop", "Razer",
                "https://images.unsplash.com/photo-1593640408182-31c70c8268f5?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(15, "Gigabyte G5", "Laptop gaming hiệu năng", 24500000, 8,
                "Gaming Laptop", "Gigabyte",
                "https://images.unsplash.com/photo-1587202372775-e229f172b9d7?q=80&w=1200&auto=format&fit=crop",
                4.4, true));

        lst.add(new Product(16, "Huawei MateBook D15", "Laptop đẹp giá tốt", 18900000, 13,
                "Laptop", "Huawei",
                "https://images.unsplash.com/photo-1496171367470-9ed9a91ea931?q=80&w=1200&auto=format&fit=crop",
                4.5, true));

        lst.add(new Product(17, "Dell Vostro 3520", "Laptop văn phòng", 14900000, 16,
                "Laptop", "Dell",
                "https://images.unsplash.com/photo-1484788984921-03950022c9ef?q=80&w=1200&auto=format&fit=crop",
                4.2, true));

        lst.add(new Product(18, "Asus TUF Gaming F15", "Gaming laptop bền bỉ", 28900000, 6,
                "Gaming Laptop", "Asus",
                "https://images.unsplash.com/photo-1598550476439-6847785fcea6?q=80&w=1200&auto=format&fit=crop",
                4.7, true));

        lst.add(new Product(19, "Lenovo IdeaPad 5", "Laptop học tập đa năng", 17500000, 10,
                "Laptop", "Lenovo",
                "https://images.unsplash.com/photo-1589561084283-930aa7b1ce50?q=80&w=1200&auto=format&fit=crop",
                4.4, true));

        lst.add(new Product(20, "HP Pavilion 15", "Laptop giải trí", 19900000, 9,
                "Laptop", "HP",
                "https://images.unsplash.com/photo-1527430253228-e93688616381?q=80&w=1200&auto=format&fit=crop",
                4.5, true));

        lst.add(new Product(21, "MacBook Pro 14", "Laptop cho developer", 48900000, 4,
                "Laptop", "Apple",
                "https://images.unsplash.com/photo-1611186871348-b1ce696e52c9?q=80&w=1200&auto=format&fit=crop",
                5.0, true));

        lst.add(new Product(22, "Alienware M16", "Gaming flagship", 58900000, 3,
                "Gaming Laptop", "Dell",
                "https://images.unsplash.com/photo-1602080858428-57174f9431cf?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(23, "Acer Swift X", "Laptop đồ họa", 22900000, 8,
                "Laptop", "Acer",
                "https://images.unsplash.com/photo-1491472253230-a044054ca35f?q=80&w=1200&auto=format&fit=crop",
                4.6, true));

        lst.add(new Product(24, "MSI Raider GE78", "RTX gaming cao cấp", 64900000, 2,
                "Gaming Laptop", "MSI",
                "https://images.unsplash.com/photo-1517694712202-14dd9538aa97?q=80&w=1200&auto=format&fit=crop",
                5.0, true));

        lst.add(new Product(25, "Asus Vivobook 15", "Laptop học tập", 13900000, 18,
                "Laptop", "Asus",
                "https://images.unsplash.com/photo-1499951360447-b19be8fe80f5?q=80&w=1200&auto=format&fit=crop",
                4.3, true));

        lst.add(new Product(26, "Dell Precision 5570", "Mobile workstation", 55900000, 3,
                "Workstation", "Dell",
                "https://images.unsplash.com/photo-1519125323398-675f0ddb6308?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        lst.add(new Product(27, "ThinkPad X1 Carbon", "ThinkPad cao cấp", 39900000, 5,
                "Laptop", "Lenovo",
                "https://images.unsplash.com/photo-1509395176047-4a66953fd231?q=80&w=1200&auto=format&fit=crop",
                4.8, true));

        lst.add(new Product(28, "Acer Aspire 7", "Laptop gaming tầm trung", 19900000, 11,
                "Laptop", "Acer",
                "https://images.unsplash.com/photo-1577375729152-4c8b5fcda381?q=80&w=1200&auto=format&fit=crop",
                4.4, true));

        lst.add(new Product(29, "MSI Modern 14", "Laptop doanh nhân", 17900000, 9,
                "Laptop", "MSI",
                "https://images.unsplash.com/photo-1516387938699-a93567ec168e?q=80&w=1200&auto=format&fit=crop",
                4.5, true));

        lst.add(new Product(30, "ROG Zephyrus G14", "Gaming laptop premium", 42900000, 4,
                "Gaming Laptop", "Asus",
                "https://images.unsplash.com/photo-1545239351-1141bd82e8a6?q=80&w=1200&auto=format&fit=crop",
                4.9, true));

        return lst;
    }

    @GetMapping("/product-list")
    public String listProduct(Model model) {

        model.addAttribute("products", getAll());
        return "product-list";
    }

    @GetMapping("/greet")
    public String greetUser(@RequestParam String name, Model model) {
        model.addAttribute("name", name);
        return "greeting";
    }

}

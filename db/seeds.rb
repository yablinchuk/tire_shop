# Створення товарів (шини та диски)

products = [
  {
    name: "Michelin Pilot Sport 4",
    brand: "Michelin",
    product_type: "tire",
    diameter: 18,
    price: 4800,
    description: "Спортивна літня шина для водіїв, що цінують керованість та безпеку.",
    image_url: "/products/michelin.png"
  },
  {
    name: "Goodyear Eagle F1 Asymmetric 6",
    brand: "Goodyear",
    product_type: "tire",
    diameter: 19,
    price: 5200,
    description: "Преміальна шина для високошвидкісних авто.",
    image_url: "/products/michelin.png"
  },
  {
    name: "Nokian Hakka Black 2",
    brand: "Nokian",
    product_type: "tire",
    diameter: 17,
    price: 3800,
    description: "Літня шина для спортивного стилю.",
    image_url: "/products/michelin.png"
  },
  {
    name: "Michelin X-Ice Snow",
    brand: "Michelin",
    product_type: "tire",
    diameter: 16,
    price: 4900,
    description: "Зимова фрикційна шина для снігу та льоду.",
    image_url: "https://example.com/xice.jpg"
  },
  {
    name: "OZ Racing Superturismo",
    brand: "OZ Racing",
    product_type: "disk",
    diameter: 18,
    price: 8500,
    description: "Легкосплавні диски для спортивних авто.",
    image_url: "https://example.com/oz.jpg"
  },
  {
    name: "MAK Milano Black",
    brand: "MAK",
    product_type: "disk",
    diameter: 17,
    price: 7200,
    description: "Стильні диски з матовим покриттям.",
    image_url: "https://example.com/mak.jpg"
  }
]

products.each do |attributes|
  Product.create!(attributes)
end

puts "Створено #{Product.count} товарів 🎉"

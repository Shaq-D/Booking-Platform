import 'package:reservations_app/room.dart';
import 'package:flutter/material.dart';

final categories = {
  Categories.superiordeluxe : Category(
    'Superior Deluxe Room', 
    Colors.orangeAccent, 
    'assets/Images/Rooms/superior deluxe/Screenshot 2024-09-03 071528.png'
  ),
  Categories.deluxeroom : Category(
    'Deluxe Room', 
    Colors.indigo, 
    'assets/Images/Rooms/deluxe/signature_by_lafattoria_431467798_17865761868092966_4295728902907557916_n.jpg'
  ),
  Categories.superiorstandard : Category(
    'Superior Standard Room', 
    Colors.pinkAccent, 
    'assets/Images/Rooms/superior standard/Screenshot 2024-04-16 123412.png'
  ),
  Categories.superiortwin : Category(
    'Superior Twin Room', 
    Colors.blue, 
    'assets/Images/Rooms/superior standard/Screenshot 2024-04-16 123332.png'
  ),
  Categories.superiormini : Category(
    'Superior Mini Room', 
    Colors.cyanAccent, 
    'assets/Images/Rooms/superior mini/signature_by_lafattoria_433257494_17866772019092966_4610634647388644600_n.jpg'
  )
};

final shortDescription = {
  Categories.superiortwin : 'Experience comfort and convenience in our Superior Twin Room, designed to accommodate up to 2 adults or 1 adult with 1 child. This well-appointed room is perfect for both leisure and business travelers, offering a blend of modern amenities and serene ambiance.',
  Categories.superiormini : 'Enjoy a comfortable and cozy stay in our Superior Mini Room. Perfect for solo travelers or couples, this room offers a compact yet stylish space with all the essential amenities for a pleasant stay.',
  Categories.superiorstandard : 'Welcome to our Superior Standard Room, a perfect blend of comfort and convenience designed for both leisure and business travelers. This room provides all the essential amenities needed for a pleasant and productive stay.',
  Categories.deluxeroom : 'Indulge in the ultimate comfort and luxury with our Deluxe Room, perfect for discerning travelers seeking a superior accommodation experience. This elegantly designed room offers a blend of modern amenities and sophisticated style, ensuring a memorable stay.',
  Categories.superiordeluxe : 'Discover the perfect blend of luxury and comfort in our Superior Deluxe Room with Balcony. This room is designed to provide an unparalleled experience with modern amenities, elegant decor, and the added bonus of a private balcony.'
};

final roomFeatures = {
  Categories.superiordeluxe : [
    Features(
      'Spacious and Elegant Design:', 
      'The room features a spacious layout with sophisticated decor, creating a serene and luxurious environment.'
    ),
    Features(
      'Private Balcony:', 
      'Step out onto your private balcony to enjoy fresh air and stunning views, perfect for relaxation.'
    ),
    Features(
      'Private Bathroom:', 
      'Enjoy a private bathroom equipped with a bathtub, rain shower, and premium toiletries for a spa-like experience.'
    ),
    Features(
      'King-Size Bed:', 
      'Relax in a plush king-size bed with high-quality linens for a restful sleep.'
    ),
    Features(
      'Complimentary Breakfast:', 
      'Start your day with a delightful breakfast included with your stay.'
    ),
    Features(
      'Mini Bar:',
      'A selection of beverages and snacks is available in the in-room mini bar for your convenience.'
    ),
    Features(
      'Air Conditioning:', 
      'Maintain the perfect temperature with adjustable air conditioning.'
    ),
    Features(
      'Work Desk with High-Speed WIFI:', 
      'Ideal for business travelers, the room includes a spacious desk and complimentary high-speed WIFI.'
    ),
    Features(
      'Smart TV:', 
      'Enjoy your favorite shows and movies on a state-of-the-art smart TV.'
    ),
    Features(
      'In-Room Safe:', 
      'Secure your valuables with the in-room safe for peace of mind.'
    ),
  ],
  Categories.deluxeroom : [
    Features(
      'Spacious and Elegant Design:', 
      'The room features a spacious layout with sophisticated decor, creating a serene and luxurious environment.'
    ),
    Features(
      'Private Balcony:', 
      'Step out onto your private balcony to enjoy fresh air and stunning views, perfect for relaxation.'
    ),
    Features(
      'Private Bathroom:', 
      'Enjoy a private bathroom equipped with a bathtub, rain shower, and premium toiletries for a spa-like experience.'
    ),
    Features(
      'King-Size Bed:', 
      'Relax in a plush king-size bed with high-quality linens for a restful sleep.'
    ),
    Features(
      'Complimentary Breakfast:', 
      'Start your day with a delightful breakfast included with your stay.'
    ),
    Features(
      'Mini Bar:',
      'A selection of beverages and snacks is available in the in-room mini bar for your convenience.'
    ),
    Features(
      'Air Conditioning:', 
      'Maintain the perfect temperature with adjustable air conditioning.'
    ),
    Features(
      'Work Desk with High-Speed WIFI:', 
      'Ideal for business travelers, the room includes a spacious desk and complimentary high-speed WIFI.'
    ),
    Features(
      'Smart TV:', 
      'Enjoy your favorite shows and movies on a state-of-the-art smart TV.'
    ),
    Features(
      'In-Room Safe:', 
      'Secure your valuables with the in-room safe for peace of mind.'
    ),
  ],
  Categories.superiortwin : [
    Features(
      'Private Bathroom:', 
      'Enjoy the privacy and convenience of your own bathroom, equipped with all necessary toiletries.'
    ),
    Features(
      'Bed and Breakfast:', 
      'Start your day with a delicious breakfast included with your stay.'
    ),
    Features(
      'Mini Fridge:', 
      'Keep your drinks and snacks cool with the in-room mini fridge.'
    ),
    Features(
      'Air Conditioning:', 
      'Stay comfortable with the adjustable air conditioning.'
    ),
    Features(
      'Work Desk with High-Speed WIFI:', 
      'Ideal for business travelers, the room includes a spacious desk and complimentary high-speed WIFI.'
    ),
    Features(
      'Smart TV:', 
      'Unwind with your favorite shows and movies on the smart TV.'
    )
  ],
  Categories.superiorstandard : [
    Features(
      'Comfortable Bed:', 
      "Relax in a cozy and comfortable bed designed for a restful night's sleep."
    ),
    Features(
      'Private Bathroom:', 
      "Enjoy the privacy and convenience of your own bathroom, equipped with all necessary toiletries."
    ),
    Features(
      'Complimentary Breakfast:', 
      "Start your day with a delicious breakfast included with your stay."
    ),
    Features(
      'Air Conditioning:', 
      "Stay cool and comfortable with adjustable air conditioning."
    ),
    Features(
      'Working Desk with WIFI:', 
      "Ideal for business travelers, the room includes a working desk and complimentary WIFI."
    ),
    Features(
      'Flat-Screen TV:', 
      "Unwind with your favorite shows and movies on the flat-screen TV."
    ),
    Features(
      'In-Room Safe:', 
      "Keep your valuables secure with the in-room safe."
    )
  ],
  Categories.superiormini : [
    Features(
      'Compact and Stylish Design:', 
      "The room features a smart and efficient layout with modern decor, providing a cozy and inviting atmosphere."
    ),
    Features(
      'Private Bathroom:', 
      "Includes a private bathroom equipped with a rain shower and complimentary toiletries."
    ),
    Features(
      'Comfortable Bed:', 
      "Enjoy a restful sleep in a high-quality bed with soft linens."
    ),
    Features(
      'Complimentary Breakfast:', 
      "Start your day with a delightful breakfast included with your stay."
    ),
    Features(
      'Air Conditioning:', 
      "Maintain a comfortable temperature with adjustable air conditioning."
    ),
    Features(
      'Work Desk with High-Speed WIFI:', 
      "Ideal for staying connected, the room includes a functional desk and complimentary high-speed WIFI."
    ),
    Features(
      'Smart TV:', 
      "Watch your favorite shows and movies on a modern smart TV."
    ),
  ]
};

final longDescription = {
  Categories.superiordeluxe : [
    Description(
      "Our Superior Deluxe Room with Balcony offers an exceptional experience for those who appreciate luxury and comfort. The spacious design and premium amenities ensure a memorable and enjoyable stay. Whether you're traveling for business or leisure, you'll find everything you need to relax, work, and unwind. The private bathroom offers a touch of luxury with a bathtub and rain shower, while the king-size bed promises a restful sleep.",
      Colors.white
    ),
    Description(
      "The private balcony provides a perfect spot to unwind and enjoy the views. Start your day with a delicious breakfast and stay connected with high-speed internet throughout your stay.",
      Colors.black26
    ),
  ],
  Categories.deluxeroom : [
    Description(
      "Our Deluxe Room is designed for those who appreciate the finer things in life. Whether you're traveling for business or pleasure, you'll find everything you need for a comfortable and luxurious stay. The room's spacious layout and elegant design create a serene environment, while the premium amenities ensure your utmost comfort. Enjoy a restful night's sleep in the plush king-size bed and start your day with a sumptuous breakfast. The private bathroom with a rain shower and bathtub adds a touch of luxury to your stay.",
      Colors.white
    )
  ],
  Categories.superiortwin : [
    Description(
      "Our Superior Twin Room offers the perfect blend of comfort and functionality. Whether you're traveling for business or leisure, you'll appreciate the thoughtful amenities designed to make your stay enjoyable and productive. From the cozy twin beds to the modern bathroom, every detail has been carefully curated for your satisfaction. Plus, the added convenience of breakfast and high-speed internet ensures you have everything you need at your fingertips.",
      Colors.white
    )
  ],
  Categories.superiorstandard : [
    Description(
      "Our Superior Standard Room offers the perfect combination of comfort and functionality. Whether you're here for business or pleasure, you'll appreciate the thoughtful amenities designed to make your stay enjoyable and productive. From the comfortable bed to the private bathroom, every detail has been carefully curated for your satisfaction. The added convenience of breakfast and high-speed internet ensures you have everything you need at your fingertips.",
      Colors.white
    )
  ],
  Categories.superiormini : [
    Description(
      "Our Superior Mini Room is an excellent choice for those seeking a comfortable and convenient stay. The smart design and essential amenities ensure a pleasant and hassle-free experience. Whether you're traveling for business or leisure, this room provides everything you need to relax and stay productive. The private bathroom with a rain shower offers a refreshing start to your day, while the comfortable bed ensures a good night's sleep. Enjoy a complimentary breakfast and stay connected with high-speed internet throughout your stay.",
      Colors.black
    )
  ]
};

final longDesc = {
  Categories.superiordeluxe : [
    Description(
      "Imagine unwinding in a spacious, elegantly designed room after a day of meetings or sightseeing. Step out onto your private balcony to enjoy a moment of tranquility with fresh air and beautiful views. Refresh yourself with a rain shower or a relaxing bath in your private bathroom. Enjoy a drink from the mini bar while catching up on your favorite shows on the smart TV. The comfortable king-size bed ensures you wake up refreshed and ready for a new day.",
      Colors.white
    ),
    Description(
      "Whether you're working at the spacious desk or enjoying a leisurely evening, the Superior Deluxe Room with Balcony provides the perfect blend of luxury and convenience.",
      Colors.black26
    )
  ],
  Categories.deluxeroom : [
    Description(
      "Picture yourself unwinding in a spacious room with a luxurious king-size bed and a private bathroom that offers a spa-like experience. Begin your day with a refreshing rain shower, followed by a delicious breakfast. Spend your day exploring the local attractions or working efficiently with the high-speed WIFI and spacious desk. In the evening, relax with a drink from the mini bar and enjoy your favorite shows on the smart TV. The Deluxe Room provides perfect blend of luxury and convenience, making your stay truly unforgettable.",
      Colors.white
    )
  ],
  Categories.superiortwin : [
    Description(
      "Imagine starting your day with a refreshing shower in your private bathroom, followed by a tasty breakfast served right in your room. Spend the day exploring local attractions or attending meetings, knowing you can return to a cool, comfortable room with all the amenities you need to relax and recharge. The working desk and high-speed WIFI make it easy to stay connected, while the smart TV provides entertainment for a relaxing evening in.",
      Colors.white
    )
  ],
  Categories.superiorstandard : [
    Description(
      "Imagine starting your day with a refreshing shower in your private bathroom, followed by a tasty breakfast. Spend the day exploring local attractions or attending meetings, knowing you can return to a cool, comfortable room with all the amenities you need to relax and recharge. The working desk and high-speed WIFI make it easy to stay connected, while the flat-screen TV provides entertainment for a relaxing evening in.",
      Colors.white
    )
  ],
  Categories.superiormini : [
    Description(
      "Imagine a cozy retreat where you can unwind after a busy day. The efficient design of the Superior Mini Room maximizes space, providing a comfortable area to relax and work. Refresh yourself with a rain shower in your private bathroom and enjoy a restful sleep in the high-quality bed. Start your day with a delicious breakfast and stay connected with fast and reliable internet. Whether you're catching up on work at the functional desk or enjoying a movie on the smart TV, the Superior Mini Room offers the perfect balance of comfort and convenience.",
      Colors.black
    )
  ]
};
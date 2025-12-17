import '../models/attraction.dart';

abstract class IAttractionService {
  Future<List<Attraction>> getAllAttractions();
  Future<Attraction?> getAttractionById(String id);
  Future<List<Attraction>> searchAttractions(String query);
  Future<List<Attraction>> getAttractionsByCategory(String category);
}


class MockAttractionService implements IAttractionService {
  static final List<Attraction> _mockAttractions = [
    Attraction(
      id: '1',
      name: 'Baiterek Tower',
      location: 'Astana (Nur-Sultan)',
      description: 'Iconic monument and observation tower symbolizing post-independence Kazakhstan',
      longDescription: 'The Baiterek Tower is a monument and observation tower in Astana, the capital city of Kazakhstan. Standing 105 meters tall, the tower represents a legendary tree holding a golden egg in its branches, inspired by an ancient Kazakh legend about happiness and beginnings. The observation deck offers panoramic views of the futuristic capital.',
      price: 2500,
      rating: 4.7,
      reviews: 1850,

      image: 'https://upload.wikimedia.org/wikipedia/commons/7/72/Baiterek.jpg',
      category: 'Monument',
      duration: '2 hours',
      maxGuests: 30,
      culturalTips: [
        'Place your hand on the golden handprint of President Nazarbayev',
        'Best time to visit is during sunset for stunning city views',
        'Photography is allowed throughout',
        'Don\'t miss the aquarium on the lower level'
      ],
      availableTimes: ['09:00', '11:00', '13:00', '15:00', '17:00'],
      gallery: [
        'https://upload.wikimedia.org/wikipedia/commons/7/72/Baiterek.jpg',
        'https://upload.wikimedia.org/wikipedia/commons/7/72/Baiterek.jpg',
        'https://upload.wikimedia.org/wikipedia/commons/7/72/Baiterek.jpg'
      ],
      title: 'Baiterek Tower',
      summary: 'Iconic monument in Astana',
      lat: 51.1281,
      lng: 71.4304,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '2',
      name: 'Big Almaty Lake',
      location: 'Almaty',
      description: 'Stunning turquoise mountain lake surrounded by majestic peaks',
      longDescription: 'Big Almaty Lake is a natural alpine lake located at an altitude of 2,511 meters in the Tian Shan mountains. The lake is famous for its stunning turquoise color that changes shades depending on the season and weather. Surrounded by three magnificent peaks, it offers breathtaking panoramic views and pristine mountain air.',
      price: 3500,
      rating: 4.9,
      reviews: 2400,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.travelersuniverse.com%2Fhiking-to-the-magical-big-almaty-lake%2F&ved=0CBUQjRxqFwoTCJDC0KmXxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Nature',
      duration: '4 hours',
      maxGuests: 15,
      culturalTips: [
        'Bring warm clothes - temperature drops significantly at altitude',
        'Stay on marked paths to protect the ecosystem',
        'Swimming is strictly prohibited',
        'Best visited in summer and early autumn'
      ],
      availableTimes: ['08:00', '10:00', '14:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.travelersuniverse.com%2Fhiking-to-the-magical-big-almaty-lake%2F&ved=0CBUQjRxqFwoTCJDC0KmXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.travelersuniverse.com%2Fhiking-to-the-magical-big-almaty-lake%2F&ved=0CBUQjRxqFwoTCJDC0KmXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.travelersuniverse.com%2Fhiking-to-the-magical-big-almaty-lake%2F&ved=0CBUQjRxqFwoTCJDC0KmXxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Big Almaty Lake',
      summary: 'Turquoise mountain lake in Almaty',
      lat: 43.0707,
      lng: 76.9856,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '3',
      name: 'Charyn Canyon',
      location: 'Almaty Region',
      description: 'Spectacular canyon with unique rock formations, known as Kazakhstan\'s Grand Canyon',
      longDescription: 'Charyn Canyon stretches for 154 km along the Charyn River, located 200 km east of Almaty. The Valley of Castles is the most famous section, featuring towering rock formations sculpted by millions of years of wind and water erosion. The canyon offers incredible hiking opportunities and stunning desert landscapes.',
      price: 4500,
      rating: 4.8,
      reviews: 1120,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fexplorekazakhstan.net%2Fcanyon-charyn&ved=0CBUQjRxqFwoTCMjjzMWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Nature',
      duration: '6 hours',
      maxGuests: 20,
      culturalTips: [
        'Wear sturdy hiking shoes and sun protection',
        'Bring plenty of water - summer temperatures exceed 40°C',
        'Best visited in spring (April-May) or autumn (September-October)',
        'Flash floods possible - check weather forecast'
      ],
      availableTimes: ['07:00', '09:00', '11:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fexplorekazakhstan.net%2Fcanyon-charyn&ved=0CBUQjRxqFwoTCMjjzMWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fexplorekazakhstan.net%2Fcanyon-charyn&ved=0CBUQjRxqFwoTCMjjzMWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fexplorekazakhstan.net%2Fcanyon-charyn&ved=0CBUQjRxqFwoTCMjjzMWXxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Charyn Canyon',
      summary: 'Spectacular canyon in Almaty Region',
      lat: 43.3650,
      lng: 79.0680,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '4',
      name: 'Medeo Skating Rink',
      location: 'Almaty',
      description: 'World\'s highest mountain skating rink at 1,691 meters altitude',
      longDescription: 'Medeo is the world\'s highest outdoor speed skating rink, located in a spectacular mountain valley. The facility has been the site of over 200 world records in speed skating. The famous 842-step stairway leads to stunning viewpoints, and the nearby cable car provides access to Shymbulak ski resort.',
      price: 6000,
      rating: 4.6,
      reviews: 1820,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.advantour.com%2Fkazakhstan%2Falmaty%2Fmedeo.htm&ved=0CBUQjRxqFwoTCNDvjd2XxZEDFQAAAAAdAAAAABAj&opi=89978449',
      category: 'Sports',
      duration: '3 hours',
      maxGuests: 50,
      culturalTips: [
        'Ice skate rental available on-site',
        'Operational mainly from November to March',
        'Climb the dam stairs for panoramic mountain views',
        'Combine with a trip to Shymbulak ski resort'
      ],
      availableTimes: ['10:00', '12:00', '14:00', '16:00', '18:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.advantour.com%2Fkazakhstan%2Falmaty%2Fmedeo.htm&ved=0CBUQjRxqFwoTCNDvjd2XxZEDFQAAAAAdAAAAABAj&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.advantour.com%2Fkazakhstan%2Falmaty%2Fmedeo.htm&ved=0CBUQjRxqFwoTCNDvjd2XxZEDFQAAAAAdAAAAABAj&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.advantour.com%2Fkazakhstan%2Falmaty%2Fmedeo.htm&ved=0CBUQjRxqFwoTCNDvjd2XxZEDFQAAAAAdAAAAABAj&opi=89978449'
      ],
      title: 'Medeo Skating Rink',
      summary: 'World’s highest mountain skating rink',
      lat: 43.1588,
      lng: 77.0697,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '5',
      name: 'Mausoleum of Khoja Ahmed Yasawi',
      location: 'Turkistan',
      description: 'UNESCO World Heritage site and masterpiece of medieval Timurid architecture',
      longDescription: 'Commissioned by Tamerlane in 1389, this magnificent mausoleum honors the famous Turkic poet and Sufi mystic Khoja Ahmed Yasawi. The unfinished structure is one of the best-preserved examples of Timurid architecture, featuring an enormous turquoise dome, intricate tilework, and massive bronze doors. It remains one of Central Asia\'s most important pilgrimage sites.',
      price: 1500,
      rating: 4.9,
      reviews: 3800,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.freepik.com%2Fpremium-photo%2Fturkestan-kazakhstan-august-31-2023-mausoleum-khoja-ahmed-yasawi-unesco-world-heritage-site-turkestan-kazakhstan_82526461.htm&ved=0CBUQjRxqFwoTCNjPsPWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Historical',
      duration: '3 hours',
      maxGuests: 40,
      culturalTips: [
        'Dress modestly - shoulders and knees must be covered',
        'Women should bring a headscarf for the prayer halls',
        'Maintain silence and respectful behavior inside',
        'Remove shoes before entering certain areas'
      ],
      availableTimes: ['09:00', '12:00', '15:00', '18:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.freepik.com%2Fpremium-photo%2Fturkestan-kazakhstan-august-31-2023-mausoleum-khoja-ahmed-yasawi-unesco-world-heritage-site-turkestan-kazakhstan_82526461.htm&ved=0CBUQjRxqFwoTCNjPsPWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.freepik.com%2Fpremium-photo%2Fturkestan-kazakhstan-august-31-2023-mausoleum-khoja-ahmed-yasawi-unesco-world-heritage-site-turkestan-kazakhstan_82526461.htm&ved=0CBUQjRxqFwoTCNjPsPWXxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwww.freepik.com%2Fpremium-photo%2Fturkestan-kazakhstan-august-31-2023-mausoleum-khoja-ahmed-yasawi-unesco-world-heritage-site-turkestan-kazakhstan_82526461.htm&ved=0CBUQjRxqFwoTCNjPsPWXxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Mausoleum of Khoja Ahmed Yasawi',
      summary: 'UNESCO World Heritage site in Turkistan',
      lat: 43.2976,
      lng: 68.2721,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '6',
      name: 'Bozjyra Tract',
      location: 'Mangistau Region',
      description: 'Otherworldly white chalk plateaus and canyons on the Ustyurt Plateau',
      longDescription: 'Bozjyra is one of Kazakhstan\'s most remote and spectacular natural wonders. This surreal landscape features towering white limestone cliffs, deep canyons, and ancient fossilized seashells from the Tethys Ocean. Often compared to Mars or the Moon, the tract offers an unforgettable adventure into one of Earth\'s most alien-looking terrains.',
      price: 12000,
      rating: 5.0,
      reviews: 520,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwelcome.kz%2Fen%2Finfo-cities%2Fmangystau%2Fbozzhira-tract&ved=0CBUQjRxqFwoTCIiZgYmYxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Nature',
      duration: '24 hours',
      maxGuests: 6,
      culturalTips: [
        'Requires a 4x4 vehicle and experienced driver',
        'No mobile signal - bring satellite phone for emergencies',
        'Camping equipment essential for overnight stays',
        'Pack all supplies including fuel and water'
      ],
      availableTimes: ['06:00 (Full Day Expedition)'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwelcome.kz%2Fen%2Finfo-cities%2Fmangystau%2Fbozzhira-tract&ved=0CBUQjRxqFwoTCIiZgYmYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwelcome.kz%2Fen%2Finfo-cities%2Fmangystau%2Fbozzhira-tract&ved=0CBUQjRxqFwoTCIiZgYmYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fwelcome.kz%2Fen%2Finfo-cities%2Fmangystau%2Fbozzhira-tract&ved=0CBUQjRxqFwoTCIiZgYmYxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Bozjyra Tract',
      summary: 'White chalk plateaus and canyons',
      lat: 44.2000,
      lng: 54.5000,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '7',
      name: 'Lake Kaindy',
      location: 'Almaty Region',
      description: 'The mystical "Sunken Forest" with ghostly spruce trees rising from turquoise water',
      longDescription: 'Lake Kaindy was formed in 1911 after an earthquake triggered a massive landslide that created a natural dam. The most striking feature is the submerged spruce forest - the tree trunks rise eerily from the crystal-clear water like ghostly masts. The water is so pure and cold that the needles on the underwater branches remain preserved.',
      price: 10000,
      rating: 4.8,
      reviews: 2100,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fnextjourneyahead.com%2Fdestinations%2Fasia%2Fkazakhstan%2Fcharyn-canyon-tour-from-almaty%2F&ved=0CBUQjRxqFwoTCPjTtaCYxZEDFQAAAAAdAAAAABAi&opi=89978449',
      category: 'Nature',
      duration: '8 hours',
      maxGuests: 12,
      culturalTips: [
        'Water temperature is 4-6°C year-round - diving gear required',
        'Last 12km is rough terrain - SUV highly recommended',
        'Eco-tax payable at park entrance',
        'Popular spot for underwater photography'
      ],
      availableTimes: ['08:00', '09:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fnextjourneyahead.com%2Fdestinations%2Fasia%2Fkazakhstan%2Fcharyn-canyon-tour-from-almaty%2F&ved=0CBUQjRxqFwoTCPjTtaCYxZEDFQAAAAAdAAAAABAi&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fnextjourneyahead.com%2Fdestinations%2Fasia%2Fkazakhstan%2Fcharyn-canyon-tour-from-almaty%2F&ved=0CBUQjRxqFwoTCPjTtaCYxZEDFQAAAAAdAAAAABAi&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fnextjourneyahead.com%2Fdestinations%2Fasia%2Fkazakhstan%2Fcharyn-canyon-tour-from-almaty%2F&ved=0CBUQjRxqFwoTCPjTtaCYxZEDFQAAAAAdAAAAABAi&opi=89978449'
      ],
      title: 'Lake Kaindy',
      summary: 'Sunken forest in turquoise water',
      lat: 42.9850,
      lng: 78.4750,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '8',
      name: 'Khan Shatyr',
      location: 'Astana',
      description: 'The world\'s largest tent featuring an indoor beach and entertainment complex',
      longDescription: 'Designed by renowned architect Norman Foster, Khan Shatyr is an architectural marvel - a giant transparent tent that creates an indoor microclimate maintaining summer conditions even when it\'s -35°C outside. Inside you\'ll find a shopping mall, restaurants, cinemas, and the famous Sky Beach Club with sand imported from the Maldives.',
      price: 0,
      rating: 4.5,
      reviews: 5600,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Feurasia.travel%2Fkazakhstan%2Fastana%2Fkhan-shatyr%2F&ved=0CBUQjRxqFwoTCOjuo8SYxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Architecture',
      duration: '24 hours',
      maxGuests: 100,
      culturalTips: [
        'Mall entry is free, Sky Beach Club requires ticket purchase',
        'Perfect destination for families with children',
        'Try Kazakh cuisine at the top floor food court',
        'Great for shopping and entertainment year-round'
      ],
      availableTimes: ['10:00', '14:00', '18:00', '21:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Feurasia.travel%2Fkazakhstan%2Fastana%2Fkhan-shatyr%2F&ved=0CBUQjRxqFwoTCOjuo8SYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Feurasia.travel%2Fkazakhstan%2Fastana%2Fkhan-shatyr%2F&ved=0CBUQjRxqFwoTCOjuo8SYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Feurasia.travel%2Fkazakhstan%2Fastana%2Fkhan-shatyr%2F&ved=0CBUQjRxqFwoTCOjuo8SYxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Khan Shatyr',
      summary: 'World’s largest tent in Astana',
      lat: 51.1321,
      lng: 71.4032,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '9',
      name: 'Kolsai Lakes',
      location: 'Almaty Region',
      description: 'Three pristine alpine lakes known as the "Pearls of Tian Shan"',
      longDescription: 'The Kolsai Lakes are three stunning alpine lakes nestled in the Tian Shan mountains at elevations between 1,818 and 2,850 meters. Surrounded by dense spruce forests and mountain peaks, these turquoise lakes offer some of Kazakhstan\'s best hiking. The lower lake is easily accessible, while reaching the middle and upper lakes requires scenic multi-hour treks.',
      price: 10000,
      rating: 4.9,
      reviews: 1650,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fcentral-asia.guide%2Fkazakhstan%2Fdestinations-kz%2Fkolsai-lakes%2F&ved=0CBUQjRxqFwoTCLCgi-CYxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Nature',
      duration: '8 hours',
      maxGuests: 18,
      culturalTips: [
        'Multi-day hiking permits available for experienced trekkers',
        'Berry picking allowed in season (wild strawberries and raspberries)',
        'Stay in traditional homestays in nearby Saty village',
        'Best visited from May to September'
      ],
      availableTimes: ['07:00', '09:00', '11:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fcentral-asia.guide%2Fkazakhstan%2Fdestinations-kz%2Fkolsai-lakes%2F&ved=0CBUQjRxqFwoTCLCgi-CYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fcentral-asia.guide%2Fkazakhstan%2Fdestinations-kz%2Fkolsai-lakes%2F&ved=0CBUQjRxqFwoTCLCgi-CYxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fcentral-asia.guide%2Fkazakhstan%2Fdestinations-kz%2Fkolsai-lakes%2F&ved=0CBUQjRxqFwoTCLCgi-CYxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Kolsai Lakes',
      summary: 'Pearls of Tian Shan in Almaty Region',
      lat: 42.9500,
      lng: 78.3300,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '10',
      name: 'Hazret Sultan Mosque',
      location: 'Astana',
      description: 'The largest mosque in Central Asia with stunning white marble architecture',
      longDescription: 'Opened in 2012, Hazret Sultan Mosque is the largest mosque in Central Asia, accommodating up to 10,000 worshippers. The magnificent structure features gleaming white marble, golden domes, and four 77-meter minarets. The interior is adorned with intricate Islamic calligraphy and geometric patterns, while the chandelier in the main prayer hall is one of the world\'s largest.',
      price: 0,
      rating: 4.8,
      reviews: 0,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fastanatimes.com%2F2018%2F05%2Fhazret-sultan-mosque-presents-updated-website%2F&ved=0CBUQjRxqFwoTCJD-z_OYxZEDFQAAAAAdAAAAABAi&opi=89978449',
      category: 'Religious',
      duration: '2 hours',
      maxGuests: 50,
      culturalTips: [
        'Entry is free but modest dress required',
        'Women must wear headscarves (available at entrance)',
        'Remove shoes before entering prayer areas',
        'Non-prayer times are best for tours'
      ],
      availableTimes: ['09:00', '11:00', '14:00', '16:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fastanatimes.com%2F2018%2F05%2Fhazret-sultan-mosque-presents-updated-website%2F&ved=0CBUQjRxqFwoTCJD-z_OYxZEDFQAAAAAdAAAAABAi&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fastanatimes.com%2F2018%2F05%2Fhazret-sultan-mosque-presents-updated-website%2F&ved=0CBUQjRxqFwoTCJD-z_OYxZEDFQAAAAAdAAAAABAi&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Fastanatimes.com%2F2018%2F05%2Fhazret-sultan-mosque-presents-updated-website%2F&ved=0CBUQjRxqFwoTCJD-z_OYxZEDFQAAAAAdAAAAABAi&opi=89978449'
      ],
      title: 'Hazret Sultan Mosque',
      summary: 'Largest mosque in Central Asia',
      lat: 51.1201,
      lng: 71.4456,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '11',
      name: 'Altyn-Emel National Park',
      location: 'Almaty Region',
      description: 'Vast desert park famous for the singing sand dunes',
      longDescription: 'Altyn-Emel National Park spans 4,600 km² of diverse landscapes including deserts, mountains, and ancient archaeological sites. The park\'s most famous feature is the Singing Dune - a 150-meter-high sand dune that emits a mysterious humming sound when the wind blows. The park is also home to rare wildlife including the endangered Przewalski\'s horse.',
      price: 6000,
      rating: 4.7,
      reviews: 890,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Ftrekking-club.com%2Fcategory2%2Fguide-book%2Fguide-book-altyn-emel-national-park.html&ved=0CBUQjRxqFwoTCPCDyY2ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Nature',
      duration: '10 hours',
      maxGuests: 12,
      culturalTips: [
        'Visit the Singing Dune on a windy day to hear the phenomenon',
        'See ancient petroglyphs at Tamgaly-Tas',
        'Wildlife viewing best at dawn and dusk',
        'Bring binoculars for bird watching'
      ],
      availableTimes: ['06:00', '07:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Ftrekking-club.com%2Fcategory2%2Fguide-book%2Fguide-book-altyn-emel-national-park.html&ved=0CBUQjRxqFwoTCPCDyY2ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Ftrekking-club.com%2Fcategory2%2Fguide-book%2Fguide-book-altyn-emel-national-park.html&ved=0CBUQjRxqFwoTCPCDyY2ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Ftrekking-club.com%2Fcategory2%2Fguide-book%2Fguide-book-altyn-emel-national-park.html&ved=0CBUQjRxqFwoTCPCDyY2ZxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Altyn-Emel National Park',
      summary: 'Desert park with singing sand dunes',
      lat: 44.6000,
      lng: 78.5000,
      thumbnailImg: null,
    ),
    
    Attraction(
      id: '12',
      name: 'Zenkov Cathedral',
      location: 'Almaty',
      description: 'Stunning wooden Orthodox cathedral built without a single nail',
      longDescription: 'The Ascension Cathedral (Zenkov Cathedral) is one of the world\'s tallest wooden buildings, standing 56 meters tall. Built between 1904-1907, this architectural masterpiece is constructed entirely from Tian Shan spruce without using any nails. The cathedral survived a powerful earthquake in 1911 that destroyed most of Almaty, showcasing its remarkable engineering. The colorful exterior and ornate interior make it one of Central Asia\'s most photographed landmarks.',
      price: 0,
      rating: 4.6,
      reviews: 2400,
      image: 'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Favianexperiences.com%2Fattractions%2Fzenkov-cathedral&ved=0CBUQjRxqFwoTCJigpJ6ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
      category: 'Historical',
      duration: '1.5 hours',
      maxGuests: 30,
      culturalTips: [
        'Located in beautiful Panfilov Park',
        'Modest dress required for entry',
        'Photography allowed outside, limited inside',
        'Combine visit with the nearby 28 Panfilov Guardsmen Memorial'
      ],
      availableTimes: ['09:00', '11:00', '13:00', '15:00', '17:00'],
      gallery: [
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Favianexperiences.com%2Fattractions%2Fzenkov-cathedral&ved=0CBUQjRxqFwoTCJigpJ6ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Favianexperiences.com%2Fattractions%2Fzenkov-cathedral&ved=0CBUQjRxqFwoTCJigpJ6ZxZEDFQAAAAAdAAAAABAH&opi=89978449',
        'https://www.google.com/url?sa=t&source=web&rct=j&url=https%3A%2F%2Favianexperiences.com%2Fattractions%2Fzenkov-cathedral&ved=0CBUQjRxqFwoTCJigpJ6ZxZEDFQAAAAAdAAAAABAH&opi=89978449'
      ],
      title: 'Zenkov Cathedral',
      summary: 'Wooden Orthodox cathedral in Almaty',
      lat: 43.2667,
      lng: 76.9564,
      thumbnailImg: null,
    ),
  ];

  @override
  Future<List<Attraction>> getAllAttractions() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockAttractions;
  }

  @override
  Future<Attraction?> getAttractionById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    try {
      return _mockAttractions.firstWhere((a) => a.id == id);
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<Attraction>> searchAttractions(String query) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final lowerQuery = query.toLowerCase();
    return _mockAttractions.where((attraction) {
      return attraction.name.toLowerCase().contains(lowerQuery) ||
          attraction.location.toLowerCase().contains(lowerQuery) ||
          attraction.description.toLowerCase().contains(lowerQuery);
    }).toList();
  }

  @override
  Future<List<Attraction>> getAttractionsByCategory(String category) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _mockAttractions.where((a) => a.category == category).toList();
  }
}
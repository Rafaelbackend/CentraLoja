import '../models/product.dart';
import '../models/store.dart';

final List<Store> appDatabase = [
  // ── ALIMENTAÇÃO ─────────────────────────────────────────────────────────
  Store(
    id: 'store-1',
    name: 'Padaria do Bairro',
    slug: 'padaria-do-bairro',
    whatsapp: '11999990001',
    category: 'Alimentação',
    rating: 4.9,
    description:
        'Tradição em pães e doces artesanais. Assado na hora, todo dia desde 1985.',
    logoUrl:
        'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'pb-1',
        name: 'Pão de Queijo',
        description: 'Tradicional, assado na hora. Pacote com 6 unidades.',
        price: 12.90,
        category: 'Salgados',
        imageUrl:
            'https://images.unsplash.com/photo-1585327132019-a79b33c49e2a?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'pb-2',
        name: 'Bolo de Cenoura',
        description: 'Coberto com brigadeiro de chocolate. Serve 10 pessoas.',
        price: 48.00,
        category: 'Bolos',
        imageUrl:
            'https://images.unsplash.com/photo-1621303837174-89787a7d4729?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'pb-3',
        name: 'Croissant',
        description: 'Manteiga e presunto. Fresquinho toda manhã.',
        price: 9.50,
        category: 'Pães & Folhados',
        imageUrl:
            'https://images.unsplash.com/photo-1555507036-ab1f4038808a?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'pb-4',
        name: 'Pão Francês (dúzia)',
        description: '12 unidades fresquinhas saídas do forno.',
        price: 8.00,
        category: 'Pães & Folhados',
        imageUrl:
            'https://images.unsplash.com/photo-1549931319-a545dcf3bc73?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-2',
    name: 'Hamburgueria Brasa',
    slug: 'hamburgueria-brasa',
    whatsapp: '11999990002',
    category: 'Alimentação',
    rating: 4.7,
    description:
        'Smash burgers de 180g com carne angus, ingredientes frescos e molhos autorais.',
    logoUrl:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'hb-1',
        name: 'Smash Burger Clássico',
        description: 'Blend 180g, cheddar, alface e tomate.',
        price: 28.90,
        category: 'Burgers',
        imageUrl:
            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'hb-2',
        name: 'Double Smash',
        description: 'Dois burgers 120g, bacon e molho da casa.',
        price: 38.90,
        category: 'Burgers',
        imageUrl:
            'https://images.unsplash.com/photo-1565299507177-b0ac66763828?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'hb-3',
        name: 'Batata Frita (G)',
        description: 'Porção grande crocante com molho especial.',
        price: 18.00,
        category: 'Acompanhamentos',
        imageUrl:
            'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'hb-4',
        name: 'Milkshake 400ml',
        description: 'Chocolate, baunilha ou morango.',
        price: 22.00,
        category: 'Bebidas',
        imageUrl:
            'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-3',
    name: 'Doceria Mel & Cia',
    slug: 'doceria-mel-cia',
    whatsapp: '11999990003',
    category: 'Alimentação',
    rating: 4.8,
    description:
        'Doces gourmet feitos com ingredientes selecionados para momentos especiais.',
    logoUrl:
        'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1551024506-0bccd828d307?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'dm-1',
        name: 'Caixa de Macarons',
        description: '12 unidades sortidas. Embalagem presente.',
        price: 65.00,
        category: 'Doces Finos',
        imageUrl:
            'https://images.unsplash.com/photo-1569864358642-9d1684040f43?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'dm-2',
        name: 'Brigadeiro Gourmet',
        description: 'Caixa com 9 unidades em vários sabores.',
        price: 35.00,
        category: 'Doces Finos',
        imageUrl:
            'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'dm-3',
        name: 'Cheesecake Red Velvet',
        description: 'Fatia generosa. Gelado e cremoso.',
        price: 18.00,
        category: 'Tortas & Bolos',
        imageUrl:
            'https://images.unsplash.com/photo-1565958011703-44f9829ba187?w=300&h=300&fit=crop',
      ),
    ],
  ),

  // ── MODA ────────────────────────────────────────────────────────────────
  Store(
    id: 'store-4',
    name: 'Boutique Luna',
    slug: 'boutique-luna',
    whatsapp: '11999990004',
    category: 'Moda',
    rating: 4.6,
    description:
        'Moda feminina contemporânea com curadoria especial para mulheres modernas.',
    logoUrl:
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'bl-1',
        name: 'Vestido Midi Floral',
        description: 'Tecido leve, ideal pro verão. Tamanhos P ao GG.',
        price: 189.90,
        category: 'Vestidos',
        imageUrl:
            'https://images.unsplash.com/photo-1572804013309-59a88b7e92f1?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'bl-2',
        name: 'Blusa Cropped',
        description: 'Algodão premium. Disponível em 8 cores.',
        price: 79.90,
        category: 'Tops',
        imageUrl:
            'https://images.unsplash.com/photo-1583744946564-b52ac1c389c8?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'bl-3',
        name: 'Calça Wide Leg',
        description: 'Cintura alta, caimento perfeito. P ao GG.',
        price: 149.90,
        category: 'Calças',
        imageUrl:
            'https://images.unsplash.com/photo-1594938298603-c8148c4dae35?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-5',
    name: 'Urban Streetwear',
    slug: 'urban-streetwear',
    whatsapp: '11999990005',
    category: 'Moda',
    rating: 4.5,
    description:
        'Streetwear autêntico com estampas exclusivas e cortes oversized.',
    logoUrl:
        'https://images.unsplash.com/photo-1523398002811-999ca8dec234?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1523398002811-999ca8dec234?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'us-1',
        name: 'Hoodie Oversized',
        description: 'Moletom pesado com estampa urbana. P ao XGG.',
        price: 179.00,
        category: 'Moletons',
        imageUrl:
            'https://images.unsplash.com/photo-1556821840-3a63f15732ce?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'us-2',
        name: 'Camiseta Streetwear',
        description: 'Algodão 100%, fit largo. Vários designs.',
        price: 89.90,
        category: 'Camisetas',
        imageUrl:
            'https://images.unsplash.com/photo-1503342217505-b0a15ec3261c?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'us-3',
        name: 'Boné Dad Hat',
        description: 'Aba curva, bordado exclusivo. Ajustável.',
        price: 69.90,
        category: 'Acessórios',
        imageUrl:
            'https://images.unsplash.com/photo-1534215754734-18e55d13e346?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-6',
    name: 'Atelier Costura Fina',
    slug: 'atelier-costura-fina',
    whatsapp: '11999990006',
    category: 'Moda',
    rating: 4.8,
    description:
        'Alta costura e consertos com acabamento profissional e prazos sempre cumpridos.',
    logoUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'ac-1',
        name: 'Ajuste de Roupa',
        description: 'Bainha, afinar ou alargar. Consulte o valor.',
        price: 35.00,
        category: 'Consertos',
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'ac-2',
        name: 'Vestido Sob Medida',
        description: 'Criado do zero para o seu corpo. 15 dias úteis.',
        price: 450.00,
        category: 'Criações',
        imageUrl:
            'https://images.unsplash.com/photo-1490481651871-ab68de25d43d?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'ac-3',
        name: 'Conserto Expresso',
        description: 'Zíper, botão, costura aberta. Pronto em 24h.',
        price: 25.00,
        category: 'Consertos',
        imageUrl:
            'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=300&h=300&fit=crop',
      ),
    ],
  ),

  // ── SERVIÇOS ────────────────────────────────────────────────────────────
  Store(
    id: 'store-7',
    name: 'Encanador Express',
    slug: 'encanador-express',
    whatsapp: '11999990007',
    category: 'Serviços',
    rating: 4.7,
    description:
        'Atendimento rápido 24h para emergências hidráulicas na sua região.',
    logoUrl:
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'en-1',
        name: 'Desentupimento',
        description: 'Pias, ralos e vasos. Atendimento imediato.',
        price: 120.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'en-2',
        name: 'Troca de Torneira',
        description: 'Inclui mão de obra e vedação. Peça à parte.',
        price: 80.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1504328345606-18bbc8c9d7d1?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'en-3',
        name: 'Reparo de Vazamento',
        description: 'Identificação e correção. Orçamento gratuito.',
        price: 150.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1581244277943-fe4a9c777189?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-8',
    name: 'Eletricista 24h',
    slug: 'eletricista-24h',
    whatsapp: '11999990008',
    category: 'Serviços',
    rating: 4.9,
    description:
        'Instalações e reparos elétricos com segurança garantida e laudo incluso.',
    logoUrl:
        'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'el-1',
        name: 'Instalação Elétrica',
        description: 'Tomadas, interruptores e quadros. Laudo incluso.',
        price: 200.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1621905252507-b35492cc74b4?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'el-2',
        name: 'Troca de Disjuntor',
        description: 'Análise do quadro geral. Componente à parte.',
        price: 90.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'el-3',
        name: 'Instalação de Ar-Condicionado',
        description: 'Split até 18.000 BTU. Inclui suporte.',
        price: 250.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1551836022-d5d88e9218df?w=300&h=300&fit=crop',
      ),
    ],
  ),

  Store(
    id: 'store-9',
    name: 'Limpeza Cristal',
    slug: 'limpeza-cristal',
    whatsapp: '11999990009',
    category: 'Serviços',
    rating: 4.6,
    description:
        'Limpeza residencial e comercial com produtos profissionais e equipe treinada.',
    logoUrl:
        'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=400&h=400&fit=crop',
    bannerUrl:
        'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=800&h=400&fit=crop',
    products: const [
      Product(
        id: 'lc-1',
        name: 'Limpeza Residencial',
        description: 'Apartamento até 80m². Produtos inclusos.',
        price: 180.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1581578731548-c64695cc6952?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'lc-2',
        name: 'Limpeza Pós-Obra',
        description: 'Remoção de pó e resíduos de construção.',
        price: 350.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1585771724684-38269d6639fd?w=300&h=300&fit=crop',
      ),
      Product(
        id: 'lc-3',
        name: 'Lavagem de Sofá',
        description: 'A seco ou com extratora. Por módulo.',
        price: 120.00,
        category: 'Serviços',
        imageUrl:
            'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=300&h=300&fit=crop',
      ),
    ],
  ),
];

h1 = Hardware.create!(
  title: "Stainless Steel Nails",
  body: "Need 1000 stainless steel nails, 3 inch, round head, for outdoor decking. Must be corrosion resistant, grade 316.",
  quantity: 1000,
  quantity_unit: "nails",
  contact_detail_attributes: { name: "James Thornton", address: "14 Bricklayers Row, Manchester, M4 1HQ", phone: "+44 161 496 0100", email: "james@thorntonbuilds.co.uk" }
)

h2 = Hardware.create!(
  title: "M8 Hex Bolts",
  body: "Require M8 x 50mm hex bolts with washers and nuts. Zinc plated. For steel frame assembly on a commercial site.",
  quantity: 200,
  quantity_unit: "bolts",
  contact_detail_attributes: { name: "Fiona Steel", address: "32 Forge Lane, Birmingham, B5 7QN", phone: "+44 121 496 0200" }
)

h3 = Hardware.create!(
  title: "PVC Pipe 2 inch",
  body: "Need 2-inch diameter PVC pipes for plumbing work. Class E. Each piece 3 metres long.",
  quantity: 50,
  quantity_unit: "pipes",
  contact_detail_attributes: { name: "Colin Draper", address: "7 Waterworks Road, Leeds, LS1 4AP", phone: "+44 113 496 0300", email: "colin@draperplumbing.co.uk" }
)

h1.bids.create!(
  price: 45.00,
  contact_detail_attributes: { name: "Northern Fixings Ltd", address: "88 Trade Park, Sheffield, S9 2EQ", phone: "+44 114 496 0999", email: "sales@northernfixings.co.uk" }
)

h1.bids.create!(
  price: 38.50,
  contact_detail_attributes: { name: "Swift Supplies UK", address: "3 Merchant Quarter, Bristol, BS1 6DL", phone: "+44 117 496 0888" }
)

puts "Seeded #{Hardware.count} hardware listings and #{Bid.count} bids."

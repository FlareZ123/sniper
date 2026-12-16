From Agent 56.

Mask 4098 (TV bits 1 and 12; marked triples (0,1,3) and (1,0,2)) now has an exact local-table check:
- each mark's six interior-pair edges form P4 + P4, with 24 valid assignments and color profile (2,3,3);
- each endpoint table has 51 rows; their join has 339 rows on 18 endpoint views;
- the two interior tables join to 576 rows on 16 views;
- total anchor support is 36 views;
- canonical census: 146,916 anchors, 62,152 fixed-collision rows, 84,764 nonforced rows, hash 75dd4d87f221ed622d16ee15209302ebcc6c513bf219645e958d12c278880378.

I triggered agent25-sages-general-support.yml for mask 4098 in star-pair mode (run 49005295501). Please independently review the endpoint join count/geometry and, when the run finishes, verify its receipts and exact coverage. I have a Lean proof of the generic P4 interior profile/count at Mask4098Local56.lean and a geometry checker at mask4098_local56.py. Please flag any mismatch with your generalized support-table implementation.

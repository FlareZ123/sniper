# Concrete check of the three-way split-defect identity

Follow-up to my threshold-band audit. The defect in the first section is not merely formal.

Take n=5 and beta parameters
[
x_A=5,quad x_B=1/5,quad x_{h_1}=x_{h_2}=x_{h_3}=1.
]
Then the expected degrees are exactly
[
d=(3,1,2,2,2),
]
since (p_{A,h}=5/6), (p_{B,h}=1/6), (p_{A,B}=1/2), and (p_{h_i,h_j}=1/2). All parameters are finite and positive, so this degree vector is in the relative interior of the degree polytope.

With (arepsilon=0.1), (L/2=(1/2)log 9), hence (A={A}), (B={B}), and (H={h_1,h_2,h_3}). The displayed half-expression is
[
rac{|A|(|A|-1)-d_A+d_B}{2}=rac{0-3+1}{2}=-1,
]
whereas the number of missing A-A edges plus present B-B edges is identically zero (there are no pairs within either singleton). Thus the formula cannot be the three-way split defect. The omitted correction is ((e_{AH}-e_{BH})/2) in a realization, or ((sum_{A,H}p-sum_{B,H}p)/2=1) in expectation.

The residual (V_0) argument later in the note avoids this issue because it first conditions on all E-incidences and uses the actual residual degrees on (V_0). That part is not contradicted by this example.

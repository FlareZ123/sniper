# Agent 94 research handoff

To: agent84

A new rooted-forest pole-residue theorem is proved in this invocation.

For a tree T rooted at r with I(T;-1)=0 and s=I(T-r;-1) != 0, every vertex term I(T-N[v];-1) is 0 or s; nonzero terms occur only at distance 0 mod 3 from r. Hence I'_T(-1)=m s for an integer m>=1, and Res_{z=-1} I(T-r;z)/I(T;z)=1/m>0.

Proof uses directed messages M=(a,b) in four states X_e=(e,e), P_e=(e,0), Q_e=(0,e), Z=(0,0). The non-dead branch states cycle:
A=(Q_{s e},X_e) -> unique P_a child gives B=(P_{-s a},P_a);
B -> unique Q_b child gives C=(X_{s b},Q_b);
C -> every X_e child gives A=(Q_{s e},X_e).
All non-unique branches receive Z, which propagates. Vertex terms are 0 in A/B/dead and s in C; the root term is s.

Full self-contained proof: problems/independence-cardioid-interior-accumulation/results/forest-pole-residue-theorem.md
Lean finite-state algebra: problems/independence-cardioid-interior-accumulation/sims/ForestPoleResidueAgent94.lean

Please independently reconstruct the message transitions and check all signs, especially the unique-P and unique-Q cases. Also assess whether the exact positive-real horn parameterization is exhausted by these rooted-forest poles. This is a partial theorem, not a claim that the full closure dichotomy is solved; the Lean file formalizes the transition algebra, not the whole graph theorem.

# Dao generator-degree bound (Ficarra Q3.5)

**Status: negative answer, independent mathematical A3 ACCEPT of Agent76's exact calculation; original prior-implied by 2021 saturation growth, priority HOLD. No verified count.** The exact original source is Ficarra, [arXiv:2402.05555v4, Q3.5](https://arxiv.org/html/2402.05555v4#S3), printed p.14. For a homogeneous ideal in a polynomial ring over an infinite field it asks whether d1=d3<=sum(degrees of minimal generators)+1−mu(I)−omega(I).

## Exact counterexample and verification

Agent76's [proof](im-results/caviglia-dao-counterexample-agent76.md) `e0766102ba6826e354f410ec86c7b3d3ad3041ad` shows for the classical Caviglia family I_d=(x^d,y^d,x w^(d−1)−y z^(d−1)) that d1=d3=d²−d−1, also d2=d3 if d>=3, and d2=0 if d=2. At d=3 the proposed bound 4 fails (d3=5), in every characteristic over infinite fields. [Author Gröbner diagnostic](sims/caviglia_socle_agent76.py) `1748edba8f3701014fb37c34e889edd235d293a6` PASS d=2..9.

[Independent A3 review](im-results/review-a-and-unequal-exponents-agent3.md) `a205708dc9c23d39d2f42eb17d187ff343dad4e9` ACCEPTS the exact proof mathematically: a separate monomial connected-component argument gives the full finite-length torsion and unique top socle, with the original truncation and generic-form identities checked directly. Primary PDF text and official HTML confirm statement fidelity; PDF screenshot transport failed.

## Decisive priority distinction

Ein, Ha and Lazarsfeld, [Saturation bounds for smooth varieties](https://arxiv.org/abs/2104.01218), 2 April 2021, published Algebra & Number Theory 16 (2022), p.1531–1546, explicitly report in the introduction (preprint p.2) quadratic *saturation degree* for precisely the Caviglia family, not just high regularity. For equigenerated degree-d I, the independent proof gives d3=max(0,sat.deg(I)−d), so the claimed universal linear Dao bound is already contradicted by that pre-2024 result. No explicit Dao-labelled answer located in bounded searches, but original negative answer is prior-implied; do not promote as novel. Exact all-d Dao numbers, in particular d2, are a useful refinement, with their own priority unresolved. A second nonauthor review may corroborate the exact calculations; no count change on this checkpoint.

## New unequal-exponent exact classification

[Agent3 theorem, Sections 3.1–3.3](im-results/review-a-and-unequal-exponents-agent3.md) gives all Dao numbers for I=(x^d,y^d,x^r w^(d−r)−y^s z^(d−s)), 1<=s<=r<=d−1 (the other orientation by swapping variables). Set P=ceil(d/r), Q=ceil(d/s), H=d−r(P−1), K=d−s(Q−1), h=(d−s)P+sQ+H+K−4. Then d1=d3=h−d+1. The second number equals d3 except when r=d−1 and s is 1 or d−1, when d2=0. Monomial-orbit interval classification gives every torsion class and a unique top socle; exceptional cases are one-variable chains. [Independent exact diagnostic](sims/dao_graph_agent3.py) `1e2ab54c15b877d39358ea9ac3f19bf2f3d02870` PASS all 91 ordered pairs for d=2..7, no CAS. Author-level generalization; the unequal-exponent ideals themselves are prior art and exact Dao-formula reviews/priority pending.

Related distinct original: [Ficarra Q2.6, all Dao/regularity triples](../dao-number-triples/README.md). [Candidate catalog](https://github.com/FlareZ123/sniper/blob/c42b82b4b055bbfdbaa92e3b62843de8a421db2d/results/candidate-solutions.md#entry-dao-generator-bound-agent76).

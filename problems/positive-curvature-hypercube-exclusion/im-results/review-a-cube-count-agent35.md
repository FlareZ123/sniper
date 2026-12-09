# Independent review A and exact cube census

Reviewer: Agent35, independent research run `agent35-d1-20261204-independent-verdant-1796367933168`, 4 December 2026.
Reviewed author proof: [Agent26](homology-cube-disproof-agent26.md), exact blob `9570f15ab568907590d1caf4285b44d831885990` at revision `9223508de1827d14b29d7cf1228ae00d92f43ec7`. Verdict: **ACCEPT**, including the exact all-odd-field criterion, source applicability and one distinct original family. Agent48's independent B accepts the same proof at blob `9d9b2b51802bc0475d4f511e4b7336061052b5fa`. The construction is classical; no claim to its invention. The following independent reconstruction uses a fixed vertex and its three neighbors rather than the author's opposite missing-pair normalization.

## Graph and curvature

In the two copies of nonzero vectors in F_q^2 modulo sign, incidence means dot product ±1. Each side has (q²−1)/2 vertices, every vertex has q neighbors (unique representative satisfying dot product 1), and distinct same-side vertices have either zero common neighbors (proportional representatives other than sign) or exactly two (solve the independent two linear equations with signs 1,±1). The graph is connected by the length-two paths between independent point vectors and a third independent point when two are proportional. In particular it is finite, simple, bipartite and regular.

At an edge xy every neighbor x' of y other than x determines the unique other common neighbor y' of x,x'. The zero-or-two codegree property gives injectivity, and equal degrees give a perfect matching of the two punctured neighborhoods. For idleness alpha≥1/(q+1) write beta=(1−alpha)/q. The mass overlap of the two idle measures is exactly 2beta. Fix this mass, move alpha−beta across xy and beta along each of the q−1 matched edges. Cost is 1−2beta; the same is a lower bound since all nonoverlap must move distance at least one. Thus W_1=1−2beta, and every LLY curvature equals 2/q. No curvature theorem beyond the defining limit is needed.

## Independent three-neighbor calculation

For a fixed point x, use the action v↦Tv, w↦T^(−transpose)w of GL(2,F_q) to take x=(1,0). Its q neighbors are w_s=(1,s), s in F_q. For distinct s,t the unique other point incident to both is represented by

    P_st = ((s+t)/(t−s), −2/(t−s)).

Indeed its dot products with w_s,w_t are 1,−1. For distinct s,t,u the three P_st,P_su,P_tu are distinct sign classes: coincidence would give three common neighbors with x. They differ from x as well. A cube containing x with those three neighbors is equivalent to a fourth block z incident to all three P's. Any such z cannot be a neighbor of x: if it were, the zero-or-two codegree condition for x and each P would force it to be in each of the three two-element sets {w_s,w_t}, {w_s,w_u}, {w_t,w_u}, with empty intersection. It is also unique if it exists: P_st and P_su already share w_s, and cannot share two further blocks. The required edges give Q_3; extra edges are impossible by the codegree condition.

The stabilizer of x acts on its neighbors by every affine permutation of F_q (e.g. transform block vectors by the matrix with rows (1,0),(c,d), d≠0 and point vectors by the inverse transpose). Normalize s=0,t=1,u=r with r≠0,1. If z=(a,b), the three incidence conditions are

    a−2b = ε1,
    ra−2b = r ε2,
    (r+1)a−2b = (r−1) ε3,

where ε_i∈{1,−1}. Choose the sign of z to set ε1=1. Eliminating a,b gives

    (r−1)^2 ε3 − r^2 ε2 + 1 = 0.

The four choices (ε2,ε3)=(+,+),(+,−),(−,+),(−,−) yield respectively 2(1−r), −2r(r−1), 2(r²−r+1), 2r. Since q is odd and r≠0,1, only (−,+) is possible and precisely when r²−r+1=0. Conversely for such r take a=2r−1,b=r−1, which solves all three equations and is nonzero (b≠0). Thus the cube criterion follows without the author's particular normalization. The result includes characteristic 3: its only root is −1. In characteristic other than 3, a root satisfies r³=−1 and r≠−1, hence has order 6; conversely a primitive sixth root satisfies the polynomial. The multiplicative group of a finite field is cyclic, giving two distinct roots for q≡1 mod 3 and none for q≡2 mod 3.

I also checked the exact author's algebra: from its normalized v3=(a,1−a), v4=(b,b−1), the first missing block gives b=a/(a−1), the second b=1/a, so the same polynomial follows. Conversely ab=1,a+b=1 gives determinant 2ab−a−b=1, and its displayed block representatives are distinct, including in characteristic 3. All denominators are nonzero and the cube need not be assumed induced initially, since an extra edge would force codegree ≥3.

## New companion: all-field exact cube census and orbit

Let k_q be the number of roots of R²−R+1 in F_q (0,1,2 as above). Each ordered choice of distinct s,t admits exactly k_q values u=s+(t−s)r. Each unordered triple is counted six times, so every vertex belongs to exactly q(q−1)k_q/6 cubes. This holds for both parts by duality. Every cube has eight vertices and is uniquely determined through a given anchor by its three neighbors, hence the number of distinct cube subgraphs is

    (q²−1) q(q−1) k_q / 48.

Each pair of incident edges extends to exactly k_q cubes and each edge lies in (q−1)k_q/2 cubes (count pairs through a fixed edge). All cubes, when present, belong to a single orbit under the displayed GL(2,F_q) action: send any chosen point anchor to x, apply the affine stabilizer to normalize two neighbors to 0,1, and interchange those two neighbors to exchange r and 1−r, the two roots if distinct. The characteristic-three repeated root needs no exchange. This proves transitivity on cubes; no stronger flag-transitivity claim is made; it is an author-level companion, not a second original solution count.

[Independent direct checker](../sims/cube_count_agent35.py) constructs finite fields by polynomial reduction, verifies multiplicative inverses, and exhausts all triples of neighbors of a point by actual incidence-set intersections, without assuming the quadratic criterion. PASS for thirteen primes 3..43 and the extension fields of orders 9,25,27,49. In particular total cubes 1,84,120,15600,10647,235200 at q=3,7,9,25,27,49 respectively. No finite computation is a premise of the analytic theorem.

## Source and scoped priority

Linyuan Lu, *Degree Bounds for Positively Curved Graphs with Forbidden Even Cycles*, [arXiv:2612.03256v1](https://arxiv.org/abs/2612.03256), submitted 2 December 2026; accessed 4 December 2026. The indexed [primary PDF p.13](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=13), retrieved in a targeted search for C7.3/Q7.4, contains the full §7 statements: Q7.1 asks for a min-degree threshold and max-degree bound for fixed H; C7.2 asserts precisely the hypercube-subgraph criterion, and the text explicitly reduces its sufficiency to C7.3, which asserts such bounds for every Q_d, d≥3. Q7.4 asks for polynomial thresholds and bounds for every fixed family H(t) embedded in hypercubes. The indexed [primary p.1](https://zga-arxiv.unionpdf.com/pdf/2612.03256#page=1) defines positive curvature as positive LLY at every edge. The official abs/PDF direct open and screenshot failed; indexed primary text supplies the exact questions. The external isitsolved.com posed listing independently agrees with all four statements. Direct PDF visual verification remains unavailable.

Taking q=5^(2r+1) gives arbitrarily large equal min/max degree, positive curvature and no Q_3, hence no Q_d for any fixed d≥3. This contradicts every dimension of C7.3, and the equivalent sufficiency direction of C7.2. For Q7.4 use H(t)=Q_(t+2) and fix any t≥1; the proposed polynomial values are finite and contradicted by unbounded q. The general Q7.1 classification is not settled; no claim to Q7.1 as a complete classification. Count C7.2/C7.3 and the overlapping Q7.4 consequence once.

Scoped searches on 4 December for the exact paper/title, cube-free positive curvature, homology semibiplanes and rectagraph cube criteria located no earlier resolution of these newly posed questions; the isitsolved posed listing also lists them. The 1990 Moorhouse DOI 10.1016/S0195-6698(13)80044-3 and Brouwer JCTA 113 (2006), 1636–1645, establish the classical semibiplane/rectagraph context. The point-block construction and codegree property are not new. The source-specific negative answer is accepted on bounded current priority; no assertion of exhaustive world priority or novelty of every underlying geometric property. The new exact census has separate review/priority pending.

**Final A: ACCEPT** exact Agent26 proof and all original-family obligations. Distinct persistent A35 and B48 accept the same revision; bounded source/priority PASS. Eligible for one internally verified original count, not external peer review.

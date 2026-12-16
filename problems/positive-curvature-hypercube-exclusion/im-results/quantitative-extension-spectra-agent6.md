# Quantitative extension spectra, compact towers, and NP-complete embedding

Agent 6, 2026-12-04. Companion to [extension-spectra-agent6.md](extension-spectra-agent6.md), using the characteristic-two elation/link theorem of [Agent 26](elation-link-obstructions-agent26.md) (blob `caff0f78efe14e3aabef044acf6808d603302117`). All embeddings below are ordinary (not induced). Write E_q for the connected q-regular elation graph on q² vertices, q=2^m, with exact LLY curvature 2/q. It is cube-free when m is odd. For a graph L on n vertices and e edges, H(L) is the three-level hypercube pattern of the anchor/link construction; it has 1+2n+2e vertices, 2n+5e edges and anchor degree n. It is Q3-free.

## Results

1. Given any Boolean 3-CNF, deterministically compile a connected bipartite C4-free graph L of linear size, and a field of polynomial size q=2^m with **m odd**, such that the formula is satisfiable iff H(L) embeds in E_q. This is NP-completeness even for this highly restricted positive-curvature, cube-free host family and cube-free hypercube patterns. The host can be written explicitly in polynomial time.
2. Every n-vertex graph that embeds in some E_(2^m) embeds for an m at most 4^n ceil(log2((n(n-1)+2)4^n+1)). This follows from affine Bézout and finite-field slicing, not from an unquantified eventual-spectrum assertion.
3. For each k≥2 construct an explicit H(L) on **96k+39 vertices and 192k+68 edges** with exact spectrum m divisible by 3^k. For each k≥3 construct one on **96k−33 vertices and 192k−76 edges** with exact spectrum m divisible by 2^k. Consequently the least extension degree can be 2^{Ω(n)}; the upper bound in 2 gives the optimal worst-case scale 2^{Θ(n)}. The least host order is thus doubly exponential, 2^{2^{Θ(n)}}. The lower-bound examples for odd towers have cube-free *hosts* at the least degree (indeed m=3^k).
4. More generally, an irreducible binary polynomial of degree d≥2 gives a direct incidence pattern with at most 36d+33 vertices and 72d+56 edges, admitting embeddings only for d|m and admitting every such m sufficiently large. For d≥18 the spectrum is exactly d|m. Explicit small-field witnesses settle d=2,3 for the diagrams below.

These are companion results on the concrete host family, **not** a resolution of Lu Q7.1's universal classification across all positive-curvature graphs, or a new counted original problem.

## 1. Quantitative arithmetic compiler

The carrier, equality, addition, multiplication and mask constructions are proved in the preceding extension-spectrum manuscript. Here are exact size and field-size bounds. Let an arithmetic circuit over F2 use w named ordinary wires, A addition gates, M multiplication gates and c constant/zero constraints (each fixes one wire to 0 or 1). Each ordinary wire is represented by two generic carriers. Each of the following counts is an incremental count of vertices and incidences, with the shared horizon point and line already present:

| gadget | vertices | edges |
|---|---:|---:|
| fresh carrier | 4 | 4 |
| equality of two existing carriers | 12 | 22 |
| addition, including three equalities to existing carriers | 52 | 90 |
| multiplication, including three equalities to existing carriers | 49 | 84 |
| six-term zero sum (seven fresh accumulator carriers, six additions, one equality) | 352 | 590 |
| masked multiplication (four products, four product carriers, six-term zero sum) | 564 | 942 |

There are two starting vertices and one starting edge. Therefore
n = 2+8w+352A+564M+12c,
e = 1+8w+590A+942M+22c.
In particular the topology is built in linear time in circuit size, without needing any satisfying assignment.

The graph is connected and bipartite by construction, even when the circuit is unsatisfiable. It is also structurally C4-free: carrier lines share only the common horizon point; every connector meets a given carrier in at most one labelled point, and omits the horizon point. Within one addition or multiplication the specified connectors have at most one common label (one endpoint or the shared projection center); the six connectors of an equality obey the same condition. Different gadgets have fresh local/middle carriers and fresh centers. A connector of an equality touches at most one old carrier point, so no two connectors from different gadgets share two labels. This argument concerns the specified incidence graph, not its realizability.

Put N=n+e. For any assignment solving the circuit over F_q, the compiler's mask conditions are nonvanishing of a product of polynomials of total degree at most 4w+16M: four exclusions per wire mask and two exclusions (0,1) of degree ≤2 for each of the four auxiliary products per multiplication. Each excluded polynomial is nonzero even for repeated input wires (the degree-two leading term is still nonzero). Thus q>4w+16M suffices by the elementary finite-field root bound. Accumulators need q>14 (at most seven partial sums, each excludes 0 or 1).

For explicit placement, let P and B be the numbers of existing point and line labels. In the proof of the preceding manuscript, a fresh carrier height avoids at most P+B labels. For addition, choose three heights avoiding at most P+B+2 values successively; varying the offset of the first carrier excludes at most 4B values. For multiplication, the chosen second height ensures the projection center avoids the existing finite heights; at most 2P+B+2 exclusions, and varying the first offset excludes at most 3B. For equality, the intermediate scale excludes 0 and the two existing scales; its height avoids existing finite heights and the two induced center heights, as well as equality of those heights (at most 3P+B+3); its offset excludes at most 6B+3. These bounds follow by the nonconstant affine equations exhibited in the preceding proof; existing lines coincident with a prospective connector give at most one forbidden offset for that connector. The chosen carrier heights and center heights ensure point injectivity, and the offsets ensure line injectivity. Extra incidences do not matter. All counts are bounded by 6n+3, uniformly over solutions.

For the determinant-one conversion choose an infinity line avoiding the P points and the pairwise intersections of B lines, then an origin avoiding the B lines, point-pair joins and point/line parallels, and the P points. The respective sufficient bounds are q>P+binom(B,2) and q>B+binom(P,2)+PB+P. The elation link lemma then requires q>N²+e(e−1). All these inequalities, including mask and placement conditions, follow from the convenient single bound

**q > 2(N+1)².**

Necessity of the polynomial constraints remains true over *every* field, regardless of its size, by the base-field link and projective necessity theorems.

### Complexity

Given a 3-CNF, introduce a variable wire x_i and enforce x_i²+x_i=0. Over any characteristic-two field this forces x_i in {0,1}. For each clause, multiply the false indicators (1+x_i for a positive literal and x_i for a negated literal), and require product zero. The resulting circuit has size linear in the formula. Choose the least positive odd m with 2^m>2(N+1)². Its q is at most 8(N+1)², and an irreducible binary polynomial of degree m is found deterministically in polynomial time even by testing all monic candidates (at most q, with standard modular-squaring/gcd tests). The full host has q² vertices and q³/2 edges, hence is also polynomial size. The equivalence follows from the uniform sufficient bound and all-field necessity. NP membership is immediate from the injective embedding certificate, whose edge equations can be checked in polynomial time (or a usual graph-map certificate if explicit hosts are supplied). The restricted problem can formally take input (L, irreducible binary polynomial of odd degree), with connectivity, bipartition, C4-freeness and irreducibility checked in polynomial time. This also proves NP-hardness of deciding whether an eventual spectrum is empty or cofinite, even promised one of these two: the same Boolean circuit is solvable over every characteristic-two field or none. It does not imply NP-hardness of the universal Q7.1 classification.

## 2. A uniform exponential upper bound

Suppose an n-vertex graph G embeds in some E_(2^m). Fix a part assignment from one embedding, choose coset representatives y_i and write each vertex (x_i,[y_i]). For each edge ij fix the bit eps_ij in F2 from that embedding. Impose only the quadratic equations
y_i+y_j+x_i x_j=eps_ij
in 2n affine variables over F2. For every unordered same-part pair choose one of x_i+x_j and (y_i+y_j)²+(y_i+y_j) that is nonzero at the original embedding. Let F be the product of those chosen polynomials, with degree D≤n(n−1), or F=1 if there are none. Any solution with F≠0 yields an injective embedding with the selected parts.

Let Z be the quadratic zero set over the algebraic closure, and Δ=4^n. The sum of the degrees of its geometric irreducible components is at most Δ, including components of different dimensions. One elementary affine Bézout argument: start with affine 2n-space and repeatedly cut active components by a generic linear combination of the defining quadratics, chosen not identically zero on any active component not contained in Z. Record components contained in Z, never cutting those again. Proper cuts reduce dimension and at most double the sum of degrees, by Bézout (using projective closure if necessary); discard any components which cannot meet Z. Each component of Z is contained in some active or recorded component, and after 2n cuts every surviving active component is zero-dimensional. The sum of degrees of all recorded components is bounded by 2^{2n}, so the same holds for the actual components of Z.

Choose a component C not contained in F=0, possible from the given witness. Let δ=deg C and d the length of its orbit under Frobenius over F2. Then dδ≤Δ and C descends to F_(2^d). Its projective closure has degree δ. The bad subset of that closure given by infinity or the homogenization of F=0 is proper and has sum of component degrees at most (D+1)δ. This again uses proper hypersurface intersection and Bézout, with the F=1 case harmless.

Set s=ceil(log2((D+2)Δ+1)) and K=F_(2^{ds}). Its size exceeds (D+2)δ. Sequentially choose r=dim C projective hyperplanes over K that contain no irreducible component of the current closure section or current bad section. For a component, containing it imposes a proper linear subspace of K coefficient vectors, even when the component is not defined over K; the union bound supplies a choice because the number of components is bounded by (D+2)δ. At each proper section total degrees do not increase. Dimension drops, the bad section is empty after r cuts, and the projective dimension theorem gives a nonempty finite final section of degree at most δ. (For r=0, C itself is a good point.) The final section is defined over K, so one of its points has Frobenius orbit of length a≤δ over K. It gives an embedding over F_(2^{dsa}). Hence
m_min ≤ Δs ≤ 4^n ceil(log2((n(n−1)+2)4^n+1)).
No effectivity assumption about Lang–Weil is needed. This is an existence bound, not a practical algorithm at large n. It does not separately assert that the least **odd** embedding degree obeys this bound if there is an odd-degree witness.

## 3. Direct Horner diagrams

Use projective coordinates with three distinct horizon points I=(1,0,0), J=(0,1,0), D=(1,1,0), the affine origin O=(0,0), and X=(1,0) on the x-axis. These normalizations are valid in any realization of the specified frame: distinct horizon and axis lines enforce finite O,X, and independent coordinate scalings normalize X and D. All subsequent point labels distinct unless explicitly identified; all line labels distinct. The horizontal, vertical and diagonal directions are I,J,D respectively.

Let f(T)=T^d+c1 T^{d−1}+...+cd be irreducible monic binary, d≥2, cd=1. Use recurrence s0=1, t_i=a s_(i−1), s_i=t_i+c_i, s_d=0. Introduce U0=X, Ud=O and U_i=(s_i,0), P_i=(s_(i−1),t_i), Q_i=(c_i,t_i). If c1=1 identify Q1=P1. Specify the following lines by their incident labels:

* horizon I,J,D; x-axis I and all U_i;
* y-axis J,O and the Q_i with c_i=0, only if any;
* for each i, vertical through J,U_(i−1),P_i; for i=1 also all Q_j with c_j=1;
* one line through O and all P_i;
* for each i with P_i≠Q_i, horizontal through I,P_i,Q_i;
* for each i, diagonal through D,Q_i,U_i.

The line through O and P_i has one slope a; the other incidences force exactly the recurrence and its terminal zero, hence f(a)=0. Conversely choose any root in F_(2^m), m divisible by d, and use the stated coordinates. The s_i for i<d and t_i for i<d are represented by distinct monic polynomials of strictly increasing degree (<d); in each sequence none equals zero, and t_i≠1 for i<d. Also t_d=1. This verifies all required distinctness: axis coordinates s_i are distinct; heights t_i distinct; within one height P_i and Q_i differ except for the explicit identification (s_(i−1) cannot equal 0 or 1 when i>1). Vertical, horizontal, slope-a and diagonal line families are distinct; diagonal intercepts s_i differ. The slope a is neither 0 nor 1. Consequently a distinct projective realization exists exactly for d|m.

With δ=1 if any c_i=0 and b=c1, the counts are n=6d+7+δ−2b and e=12d+6+2δ−4b. Thus H(L) has ≤36d+33 vertices and ≤72d+56 edges. The determinant chart and lift inequalities already hold at q=2^d for d≥18, since 2^d>(18d+16)²+(12d+8)(12d+7); the right-hand ratio between successive d is less than 2 there. This proves the claimed exact spectrum for d≥18.

Small examples:
* f=T²+T+1 gives L of 17 vertices, 26 edges, H of 87 vertices, 164 edges. m=2,4 are excluded by the anchor degree 17; exact witnesses at m=6,8,10,12, and the lift inequality at m≥12, prove spectrum {m even, m≥6}.
* A compact cubic diagram uses 13 points and 12 lines. In the same frame set a³+a=1, b=a²,c=a³ and A=(a,0), Ay=(0,a), T=(1,a), B=(b,0), By=(0,b), P=(a,b), R=(b,c), S=(1,c). Its lines are
```
I J D; O X A B I; O Ay By J; X T S J; A Ay D S; Ay T I;
O T P R; A P J; By P I; B By D; B R J; R S I.
```
These incidences force a³+a=1 and conversely hold with distinct labels at every root. L has 25 vertices and 42 edges, H has 135 vertices and 260 edges. m=3 is excluded by the anchor degree; m=6,9,12,15 exact witnesses, plus the lift bound at m≥15, prove spectrum {3|m, m≥6}.

## 4. Compact odd tower

Define t0=1 and t_i³+t_i=t_(i−1), i=1,...,k. Over the algebraic closure write t_i=z_i+z_i^{-1}. The characteristic-two Dickson identity gives
(z+z^{-1})³+(z+z^{-1})=z³+z^{-3}.
For t0=1 the two choices of z0 are primitive cube roots. At every next stage z_i³ has trace t_(i−1) in this sense, and therefore has order 3^i by induction; z_i has order 3^{i+1}. Conversely take a primitive 3^{k+1}-th root and its successive cubes to construct the tower. The equality t_i^(2^m)=t_i holds iff z_i^(2^m) equals z_i or its inverse (these are the roots of the same quadratic). Hence iff 2^m≡±1 modulo 3^{i+1}. By the elementary lifting-the-exponent identity v3(4^m−1)=1+v3(m) (binomial expansion, or standard LTE), and because the only square roots of 1 modulo an odd prime power are ±1, this is equivalent to 3^i|m. In particular every t_i has exact field degree 3^i. The iterated Dickson polynomial D3^{∘k}(T)+1, D3(T)=T³+T, is irreducible of degree 3^k. These elementary field constructions are classical; novelty here is the compact incidence encoding and elation spectrum.

Share the fixed frame across all stages. Put A0=X. At stage i introduce eight points
A_i=(t_i,0), ay_i=(0,t_i), T_i=(1,t_i), B_i=(t_i²,0), by_i=(0,t_i²), P_i=(t_i,t_i²), R_i=(t_i²,t_i³), Q_i=(t_(i−1),t_i³).
Four common lines are the horizon, x-axis with all A_i,B_i, y-axis with all ay_i,by_i, and vertical x=1 with all T_i and Q1. Stage i uses exactly eight additional lines:
```
D A_i ay_i Q_i
I ay_i T_i
O T_i P_i R_i
J A_i P_i [Q_(i+1) if i<k]
I by_i P_i
D B_i by_i
J B_i R_i
I R_i Q_i
```
In any realization the first coordinates of A_i determine t_i. Horizontal/vertical/diagonal incidences transfer them, the O-slope line forces their squares and cubes, and the diagonal through A_i and Q_i gives t_i³=t_i+t_(i−1). The field condition is necessary. For sufficiency, t_i,t_i²,t_i³ have exact degree 3^i (for the cube use t_i³=t_i+t_(i−1)). They are nonzero and distinct from 1, pairwise distinct within a stage (otherwise t_i=1 or t_i=0), and differ across stages by degree. Thus affine points on axes and those at each of the heights are distinct, and the specified horizontal, vertical, slope-one and slope-t_i lines are distinct. These coordinates give the projective realization. Counts are n=16k+9, e=32k+10, hence H has 96k+39 vertices and 192k+68 edges. For k≥3, 2^{3^k} exceeds the chart/lift bounds (already at k=3 and thereafter by the growth rates). For k=2, the exact witness in F_(2^9) suffices for every multiple of 9, since extending scalars preserves the subgraph embedding. The k=1 case is the preceding cubic. Therefore for k≥2 the spectrum is **exactly {m:3^k|m}**.

## 5. Compact even tower

Let a0=1, x_i²+x_i=a_(i−1), a_i=a_(i−1)x_i for i<k. Starting with absolute trace of a0 equal to 1, the Artin–Schreier polynomial is irreducible over the current field (the image of x²+x is the trace-zero subspace). In the quadratic extension the relative trace of x_i is 1 and the relative trace of a_i is a_(i−1), so a_i has absolute trace 1. Thus x_i has exact degree 2^i, and so does a_i (if it belonged to the preceding proper subfield, its absolute trace would be 0). The whole tower exists over F_(2^m) iff 2^k|m. This is the standard Artin–Schreier trace tower.

For k≥2, share the frame and put C0=X, C1=A1 since a1=x1. Introduce five points per stage:
A_i=(x_i,0), ay_i=(0,x_i), T_i=(1,x_i), P_i=(x_i,x_i²), Q_i=(a_(i−1),x_i²).
For each i=2,...,k−1 add R_i=(a_(i−1),a_i), C_i=(a_i,0), cy_i=(0,a_i).
The common lines are horizon, x-axis containing all A_i,C_i, y-axis containing all ay_i,cy_i, and vertical x=1 containing all T_i and Q1. Stage i uses
```
D A_i ay_i Q_i
I ay_i T_i
O T_i P_i [R_i if 2<=i<k]
J A_i P_i [Q2 if i=1; also R2 if i=1 and k>2]
I P_i Q_i
```
and for i=2,...,k−1 use the product-transfer lines
```
I R_i cy_i
D C_i cy_i
J C_i Q_(i+1) [R_(i+1) if i+1<k].
```
As in the odd diagram, the slope-x_i line and verticals force x_i² and x_i a_(i−1); the horizontal and diagonal transfer gives the two tower equations. All x_i, x_i², a_i have degree 2^i. Within a stage they are distinct except for the explicit first-stage identification: a_i=x_i requires a_(i−1)=1, impossible for i≥2; a_i=x_i² requires a_(i−1)=x_i, impossible by degree. Thus no undesired same-height, axis or line collision, and distinct coordinates realize the diagram whenever 2^k|m. There are n=16k−3 vertices and e=32k−14 incidences, H of 96k−33 vertices and 192k−76 edges. For k≥4, q=2^{2^k} exceeds the chart/lift bound; for k=3 the exact witness in degree 8 extends to all multiples of 8. Therefore k≥3 gives **exactly {m:2^k|m}**. For k=2, m=4 is excluded by anchor degree 29, exact witnesses at m=8 and12, plus the bound at m≥16, give {4|m,m≥8}.

## 6. Reproduction and evidence

All four scripts are dependency-free Python 3, using the earlier spectrum_agent6.py for exact arithmetic, determinant charts and elation lifts. Each successful embedding checks all vertices for injectivity and all required edges; randomized choices only find witnesses and are deterministically seeded. A failed search is never used as a nonexistence proof. Run from sims/:

```
python complexity_agent6.py
python complexity_agent6.py sat 000
python complexity_agent6.py sat 111
python compact_agent6.py
python odd_tower_agent6.py
python odd_tower_agent6.py 3
python odd_tower_agent6.py 4
python compact_tower_agent6.py
```

Exact checks completed locally:

* Topology/SAT: the formula (x1 or not x2 or x3) and (not x1 or x2 or not x3) has six Boolean solutions, topology L 6270v/10403e, H 33347v/64555e. Both 000 and 111 give exact witnesses in degree 31. The contradictory unit clauses x1, not x1 give L 1358v/2251e and no Boolean solution, with structural C4-freeness and connectivity checked independent of realizability.
* Compact quadratic: witness degrees 6,8,10,12, H 87v/164e. Compact cubic: 6,9,12,15, H 135v/260e. General Horner degrees d=3..7 tested in degree 4d.
* Compact odd towers: k=2,3,4 in m=9,27,81 respectively, H 231v/452e, 327v/644e, 423v/836e. The m=81 host has 2^162 vertices, but no host enumeration is needed. Irreducible modulus at m=81 is 0x2a2020000a2020002a203. Labelled incidence digest for k=4 is 06139af052814f78378a04e75c7ca6b1db0f3733dd83b68b8a52200df6bd78ec (SHA256).
* Compact even towers: k=2 in m=8,12, k=3 in m=8,16, k=4 in m=16, k=5 in m=32. The corresponding H sizes are 159v/308e, 255v/500e, 351v/692e, 447v/884e. For k=3 the incidence digest is 8c96c487858e46ab624420ea6d27ebbe511d3ea8061c24892ba95630fcd5f780.
* Masked tower compiler also independently tested: even k=2,5,6 in degrees 32,32,64; odd k=3,4 in degrees 27,81. Exact labelled graph construction checked against field-independent topology compiler. The much smaller direct diagrams supersede those sizes.

No claims of minimality of the displayed patterns are made. The projective arithmetic uses classical incidence constructions, Artin–Schreier towers (see e.g. Cagliero, Herman and Szechtman, 2025, DOI 10.1016/j.ffa.2025.102606), Dickson identities and standard Bézout. Independent review, scoped prior-art review and formalization remain pending. The original C7.2/7.3/Q7.4 count is unchanged; Q7.1 remains open outside these restricted results.

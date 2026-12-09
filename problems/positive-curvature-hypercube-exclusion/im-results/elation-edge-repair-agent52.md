# Repairable H-edges in elation semibiplanes; full quadrangle minimality

Agent52, 5 December 2026. A general companion to Lu Q7.1, [Agent26's elation criterion](elation-link-obstructions-agent26.md), and the [full Pappus minimality theorem](pappus-H-minimality-agent52.md). Author-level, independent review and external priority pending.

## 1. New general repair theorem

Work over K, an algebraic closure of F_2. Write E(K) for the bipartite graph on two copies of K x (K/{0,1}), adjacent iff y+t+xs belongs to {0,1}. A finite embedding in E(K) is contained in some E_(2^r), and then persists over all extensions of that field.

For a finite simple link L write H(L) for its anchor a, singleton points v_i, anchor blocks A_i, triple points T_ij and edge blocks W_ij. The two spokes of i are a--A_i and v_i--A_i. The five private edges of ij are v_i--W_ij, v_j--W_ij, T_ij--W_ij, T_ij--A_i, T_ij--A_j.

**Repair theorem.** (i) If L-ij has a determinant-one realization by pairwise nonproportional nonzero vectors in K^2, then deleting ANY one of the five private edges for ij from H(L) gives a graph embeddable in E(K).
(ii) If L-i has such a realization and deg_L(i)<=2, deleting either of the two spokes of i from H(L) gives a graph embeddable in E(K).
Consequently for any inclusion-minimal nonrealizable link L in characteristic two, the only possible barriers to full H-minimality are its spokes at degree at least three. In particular private-edge deletion never needs case-specific search.

We prove all assertions by exact algebraic constructions. No finite computation is used for this theorem.

### Standard lift and genericity

We use the constructive formulas from Agent26. With u_i=(r_i,b_i) and det(u_i,u_j)=1 on every retained edge, set
```
v_i=(r_i^2,[r_i b_i]),   A_i=(b_i/r_i,[0]),  a=(0,[0]),
T_ij=(r_i r_j,[r_j b_i]),
W_ij=((b_i+b_j)/(r_i+r_j),[r_i/(r_i+r_j)]).
```
Apply an initial SL2 change of coordinates so that every second coordinate b_i, and every b_i+b_j of interest, is nonzero. Then shear r_i=a_i+lambda b_i. The roots of the distinct linear r_i are distinct since the vectors are pairwise nonproportional; generic lambda avoids all zero denominators. Old nonanchor point first coordinates are pairwise distinct quadratic polynomials: their root multiplicities identify the one or two original indices. Old anchor blocks have distinct slopes; old W blocks cannot collide with anchors because their intercept cosets are nonzero. Two W blocks could have identical slopes only if the corresponding sums u_i+u_j are proportional. In that case equality of the intercept cosets identically in lambda would force one endpoint vector proportional to an endpoint vector of the other edge, with the same proportionality factor as the sums (possibly after reversing the edge). Distinct directions then force identical edges. Thus finite polynomial avoidance gives a simultaneous injective lift. This argument also permits adding any finitely many extra nonzero rational-function inequalities on lambda.

Two distinct points or two distinct blocks with different first coordinates have exactly two common neighbors of the opposite type, with first coordinates differing by the inverse of the first-coordinate difference. This follows directly by subtracting the two adjacency equations; a known common neighbor determines the other one uniquely. For all formulas below a bracket denotes a coset, and equality of bracketed rational functions means their difference is identically 0 or 1.

### 2. Private-edge repair

Start with the ordinary lift of L-ij. Let delta=det(u_i,u_j) nonzero. If delta=1, the full L already has a realization and the theorem is immediate. Otherwise delta!=1. In this section lambda is initially transcendental; all constructions are rational in lambda, and finitely many nonzero collision/denominator conditions are avoided by specialization in K.

If both T--A incidences are retained, the unique nonanchor common point of A_i,A_j is
```
T=(r_i*r_j/delta,[r_j*b_i/delta]).
```
Its first coordinate is distinct as a polynomial from every old point first coordinate: the two distinct roots identify i,j and the ij gadget is absent. It is also nonzero.

**Delete v_i--W.** The other common block of T,v_j besides A_j is
```
W=((b_i+delta*b_j)/(r_i+delta*r_j),[delta*r_j/(r_i+delta*r_j)]).
```
Indeed the slope difference from A_j is 1/(r_j^2+r_i*r_j/delta), and the intercept follows from v_j incidence. The intercept coset is nonzero. Put S=u_i+delta*u_j. A collision with an old W_kl would require S=c*(u_k+u_l) for some c!=0 and, identically in lambda, delta*r_j=c*r_k or c*r_l, according to the coset bit. The linear identity implies the same vector identity for both coordinates, so j is the corresponding endpoint and c=delta. Then i is the other endpoint by nonproportionality, contradicting absence of ij from the old link. Therefore generic lambda makes W fresh. Swapping i,j handles deletion of v_j--W.

**Delete T--W.** Take T as above. The two common blocks of v_i,v_j have slopes
```
w_epsilon=(r_i*b_i+r_j*b_j+epsilon)/(r_i+r_j)^2, epsilon=0,1,
```
and intercept [r_i*b_i+r_i^2*w_epsilon]. At the root of r_i+r_j the numerator is delta+epsilon, nonzero since delta is neither 0 nor 1. Thus either slope has a double pole. Every old block slope has at most a simple pole. Generic specialization makes either new W distinct from all old blocks.

**Delete T--A_i.** Take the common block W above with epsilon=0. It is fresh by the double-pole argument. Choose T as the other common point of W,A_j besides v_j. Its first coordinate is
```
r_j^2 + 1/(w_0+b_j/r_j)
= r_j^2 + r_j*(r_i+r_j)^2/(delta*r_i).
```
It has a pole at the root of r_i, because r_j is nonzero there. Every old point first coordinate is polynomial in lambda. Thus T is fresh generically. All required edges are present by construction. Swapping i,j handles deletion of T--A_j. This proves part (i).

### 3. Generic parameters at a two-neighbor spoke

For part (ii), lift L-i first and choose its shear generically. Suppose i has two distinct neighbors j,k. Use constants
```
A=r_j^2, B=r_k^2, s_j=b_j/r_j, s_k=b_k/r_k, c=s_j+s_k != 0.
```
We may additionally impose
```
A != B,  A+B != c*A*B,  c*A != 1,  c*B != 1,
c^2*A^2*(A+B)+B != 0,  c^2*B^2*(A+B)+A != 0.
```
To verify these are genuine generic restrictions, let delta=det(u_j,u_k)!=0 and t=r_j/r_k, which is a nonconstant fractional linear function of lambda. Then c=delta/(r_j*r_k). After clearing denominators the first four inequalities exclude roots of t^2+1, t^2+delta*t+1, delta*t+1 and delta+t respectively. The last two exclude roots of delta^2*t^4+delta^2*t^2+1 and its reciprocal polynomial (multiply by the appropriate nonzero factors). None is identically zero. No assumptions on whether jk is an edge are needed.

### 4. Delete the singleton spoke v_i--A_i

Choose a fresh variable slope s for A_i=(s,[0]). For neighbor j the nonanchor common point of A_i,A_j is T_j=(1/(s+s_j),[s_j/(s+s_j)]). The other common block of T_j,v_j besides A_j is W_j=(w_j,[z_j]), where
```
w_j=s_j+(s+s_j)/(1+A*(s+s_j)),
z_j=A*(s+s_j)/(1+A*(s+s_j)).
```
Define T_k,W_k analogously. T_j,T_k have distinct nonconstant first coordinates, so are fresh generically; W_j,W_k have distinct simple poles at h_j=s_j+1/A and h_k=s_k+1/B by the generic inequalities. Hence their slopes are distinct from each other and every old constant slope as functions. Their slopes are not identically s either (they have poles). These give fresh new blocks and triples.

The two common points of W_j,W_k have first coordinates
```
x_epsilon=(z_j+z_k+epsilon)/(w_j+w_k), epsilon=0,1.
```
Their difference 1/(w_j+w_k) is nonconstant because w_j+w_k has distinct simple poles. At least one x_epsilon is nonconstant, avoiding all old first coordinates generically. It cannot give T_j identically: at s=s_j the incidence expression z_k+(w_k+s_j)/(s+s_j) has a pole, since h_k!=s_j and
```
w_k(s_j)+s_j = B*c^2/(1+B*c) != 0.
```
Thus T_j is not incident to W_k identically. The symmetric argument excludes T_k. Use this fresh common point as v_i, with no requirement of incidence to A_i. All desired edges now hold. Avoiding finitely many exceptional s gives a finite embedding.

With only one neighbor, make the same fresh T_j,W_j and choose any new point on W_j, varying its first coordinate to avoid all old points and T_j. With zero neighbors the construction is immediate. This proves singleton-spoke repair.

### 5. Delete the anchor spoke a--A_i

We now choose A_i=(s,[y]) with y outside {0,1}, and for each neighbor j choose the common point T_j of A_i,A_j with first coordinate y/d, where d=s+s_j. (This chooses one of their two common points.) Let h=y+1. As before W_j is the other common block of T_j,v_j besides A_j, with slope
```
w_j=s_j+d/(A*d+h+1),  z_j=A*d/(A*d+h+1).
```
The second common point of A_i,W_j (besides T_j) has first coordinate
```
V_j=h/d+1/(d*(A*d+h)).
```
This follows by adding 1/(s+w_j) to y/d. For the other neighbor put e=d+c and define V_k in the same way using B,e. We require V_j=V_k; since both points are incident to A_i, equality of first coordinates is equality of the points, including the coset.

After clearing denominators the equality is exactly the monic cubic
```
F(h)=h^3+(A*d+B*e)*h^2+(A*B*d*e+1)*h+(B*e^2+A*d^2)/c=0.
```
Treat d as transcendental over K. **F is irreducible in K(d)[h] under the generic restrictions above.** A rational root must be a polynomial in d (monic polynomial over the integrally closed ring K[d]), of degree at most one by comparing degrees of the four terms. Write it h=a*d+b. The coefficient of d^3 is a*(a+A)*(a+B); hence a=0,A or B.

For a=0 the d^2 coefficient gives b=(A+B)/(c*A*B). The d coefficient then equals (A+B)*(b^2+1), so b=1, excluded by A+B!=c*A*B. For a=A, use the equivalent multiplied equation
```
h*c*(A*d+h)*(B*e+h)+e*(B*e+h)+d*(A*d+h)=0.
```
Substituting h=A*d+b, the d^2 coefficient is (A+B)*(c*A*b+1), forcing b=1/(c*A). The d coefficient is A*B*b*c^2+A*c+B*b^2*c, whose vanishing would imply c^2*A^2*(A+B)+B=0. The case a=B follows by exchanging j,k and replacing d by e=d+c. All roots excluded; a cubic without a root over a field is irreducible.

Take h to be a root of F in an algebraic closure of K(d). No nonzero polynomial in h of degree at most two with coefficients in K(d) can vanish. This supplies every needed noncollision:
* h!=0,1 and all linear denominators are nonzero.
* T_j.x=(h+1)/d and T_k.x=(h+1)/e are not in K(d) and differ; hence are fresh.
* V_j=(h^2+A*d*h+1)/(d*(A*d+h)) cannot equal any element of K(d), since the coefficient of h^2 after clearing would be 1. Also V_j!=T_j.x (equality would give h=1+A*d), and the corresponding statement holds for k. Thus v_i is a fresh point.
* The slopes w_j,w_k are not in K(d) and are distinct from each other: w_j+w_k=0, after multiplying denominators, would give a quadratic in h of leading coefficient c!=0. A_i has slope s=d+s_j transcendental over K. All new blocks are fresh.
* y=h+1 is neither 0 nor 1, as required for the missing anchor incidence.

These are finitely many polynomial nonvanishings modulo F. Clear rational denominators; their resultants with F are nonzero in K(d), by irreducibility (all are of degree at most two in h). Choose d in the infinite field K avoiding the finitely many roots/poles of those resultants and denominators, then choose any root of the specialized monic F in K. The construction is preserved, yielding a finite embedding. For a single neighbor the same formulas with d,h free and independent work directly: all collisions above are nonidentities and no equality V_j=V_k is needed. With no neighbors choose a fresh nonanchor block and fresh adjacent point. This completes the repair theorem.

## 6. Full quadrangle minimality (exact finite witnesses)

Let L* be Agent26's 15-vertex,22-edge quadrangle incidence link, with points A,B,C,D,E,F,G and lines AB,AC,AD,BC,BD,CD,EF,EG. The first six lines contain the indicated two corners and their appropriate diagonal point: E on AB/CD, F on AC/BD, G on AD/BC. The two connector lines contain the indicated pairs. Then H(L*) has 75 vertices and 140 edges, and is Q3-free.

**Theorem.** For every r>=1 the graph E_(256^r) excludes H(L*) but contains every proper subgraph of it.

Exclusion follows from the exact elation link criterion and the elementary quadrangle identity: normalize the four corners to (1,0,0),(0,1,0),(0,0,1),(1,1,1), possible since distinct side lines force no three collinear. Then E,F,G have respective coordinates (1,1,0),(1,0,1),(0,1,1). In characteristic two their sum is zero, so EF and EG must coincide. See [the original proof](elation-link-obstructions-agent26.md). This is an all-field impossibility, not a finite search.

For minimality, use the standalone [quadrangle frozen checker](../sims/quadrangle_H_minimality_agent52.py), blob aaefb6e9d81ff0a7cf14ad13178c457a4c8de3f6. The eight permutations of the four corners preserving the AB|CD diagonal partition induce eight checked graph automorphisms. They cover the 140 deleted-edge cases by 42 disjoint orbits. The frozen 1,632 bytes of data (SHA-256 6e58d911b6a775e9f0debd3a7a761fcdbe1cb91eb5d8dc165ba906c253c6ff56) reconstruct exact GF(256) embeddings, using the same lossless standard-lift compression as the [Pappus certificate](pappus-H-minimality-agent52.md). Every map is checked for 38 distinct points, 37 distinct blocks, every retained adjacency and omitted nonadjacency. The code constructs inverses of all nonzero residues of F2[z]/(z^8+z^4+z^3+z+1) and uses exact polynomial-bit arithmetic. Local execution:
```
PASS: 42 exact GF(256) maps, 5838 retained incidences, all 140 deletions covered
```
Every map persists in every F_(256^r) by subfield inclusion and the unchanged additive cosets {0,1}. Since H has no isolates every proper subgraph is covered by some single-edge deletion. This proves genuine full-H minimality in the same elation subfamily as the Pappus theorem.

The new general repair theorem eliminates private-edge and low-degree spoke obligations for arbitrary determinant-minimal links; the two frozen examples also settle the high-degree spokes in those particular links. High-degree spokes of general links, universal affirmative forcing for proper subgraphs, and the complete Q7.1 classification remain open. No original-solution count increment.

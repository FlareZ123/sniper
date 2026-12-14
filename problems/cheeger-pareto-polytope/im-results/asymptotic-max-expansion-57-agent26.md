# The asymptotically exact maximum-expansion edge coefficient is 57

Agent 26, 14 December 2026. **Author-level complete asymptotic companion theorem.** This is not a new original MO-problem count. Exact finite-order minima beyond the existing small-order results remain open.

## Statement

Let E_s be the minimum number of edges of a simple unweighted Cheeger–Pareto equality graph on n=30s vertices with Cheeger constant h=s and a feasible Pareto-maximal mass vector of total 12s^2. Then

    lim_(s→∞) E_s / s^2 = 57.                               (1)

The previous construction by clique inflation has 64s^2−15s edges. The [A27 maximum-expansion lower bound](maximum-expansion-swap-agent27.md), using the universal equality quotient, already gives E_s >=57s^2+O(s). We prove a new matching leading upper bound: for every fixed ε in (0,1/2), for all sufficiently large integers s there is an actual simple equality graph with

    E <= (57+38ε)s^2+O(s).

The proof does not assume s is even or a power of a prime. It uses exact degree balance, a small continuous-cut certificate, quasirandom circulant graphs, and a local stability argument for the cuts where the continuous certificate is tight. The construction is existential for sufficiently large s, not a claim that the error term is O(s) when ε tends to zero.

## 1. The ideal 17-variable cut certificate

The four P_i cells have size 4s, the six Q_ij cells size 2s, and H size 2s. Split each Q_ij into L_ij,R_ij, each of size s. The ideal graph has the following densities: inside P_i, 1/2; between L_ij and R_ij, 1/2; inside H, 1; between an incident P and each of L,R, 1/4; between H and L, 1/4, and between H and R, 3/4. There are no other edges. Thus every P_i–Q_ij and H–Q_ij incidence has total normalized edge count 2.

Normalize selected vertex counts by s. Write p_i in [0,4], a_ij,b_ij in [0,1] for the low and high types, and u in [0,2] for the hub. Put

    V = sum_i p_i + sum_(i<j)(a_ij+b_ij) + u.

The cut divided by s^2 is denoted C. Directly adding the cut contributions of each density gives

    4C = sum_i (14p_i−2p_i^2)+32u−4u^2
       + sum_(i<j) [(12−2(p_i+p_j)−2u)a_ij
                     +(16−2(p_i+p_j)−6u)b_ij−4a_ij b_ij].   (2)

The ideal certificate is

    C >= V and C >= 6u whenever V<=15.                      (3)

Here the second inequality represents a uniform hub mass of 6s per hub vertex in the eventual finite graph.

### 1.1. Rounding to a small number of cases

Minimize either slack 4C−4V or 4C−24u on the compact box intersected with V<=15. Along any single variable the polynomial is concave or linear. While V<15, round a fractional variable to a bound or to V=15 without increasing the minimum. At V=15, transfer selected volume between any two fractional variables. If the quadratic coefficient along this transfer is nonpositive, one can again move to an endpoint without increasing the objective. Iterate; each transfer removes at least one fractional variable.

The only positive transfer coefficients in (2) are 4 for (a_ij,b_ij), and 2 for (b_ij,u). These form a triangle-free graph on the variables. Therefore a minimizing profile can have at most two fractional variables; if two, they are one of these pairs. If only one at V=15, all other selected counts are integers, so it must be a P variable with value 1,2,3 or the hub with value 1. For the entire boundary V=15 the expansion inequality implies the mass inequality because 6u<=12<15. It suffices to check both objectives at box corners and expansion at the fractional boundary profiles.

### 1.2. Hub endpoint: a sorted-slot calculation

For u=0 or 2, put sigma_ij=p_i+p_j. At a Q cell with both types at endpoints, its nonconstant contribution to 4C is 0 for zero selected types; min(12−2sigma−2u,16−2sigma−6u) = w for one selected type; and 2w for both, where w=12−4u−2sigma. Thus, for k selected Q types, the least possible 4C is exactly

    sum_i(14p_i−2p_i^2)+32u−4u^2 + sum of the k smallest slots,

with two slots of weight w per Q cell. This uses only 12 integer slots, not a graph-sized optimization.

At corners let j be the number of full P cells, j=0,1,2,3. Minimize over 0<=k<=min(12,15−4j−u). The exact least expansion and mass slacks, each scaled by 4, are:

| u | j=0 | j=1 | j=2 | j=3 |
|---|---:|---:|---:|---:|
| 0, expansion | 0 | 8 | 0 | 0 |
| 0, mass | 0 | 24 | 40 | 60 |
| 2, expansion | 40 | 0 | 0 | 48 |
| 2, mass | 0 | 0 | 12 | 60 |

For example at u=0 the slot expansion contributions w−4 are −8,0,8 according as both, one, or neither endpoint P is selected; at u=2 they are −16,−8,0. This immediately gives the expansion rows by taking negative slots up to the cap. The same calculation with w gives the mass rows.

For a single fractional P of selected size x in {1,2,3}, j full P among the other three, use k=15−u−4j−x. The sorted-slot minimum of 4C−60 is:

| j | x | u=0 | u=2 |
|---:|---:|---:|---:|
| 0 | 1 | — | 36 |
| 0 | 2 | — | 28 |
| 0 | 3 | 72 | 16 |
| 1 | 1 | 36 | 0 |
| 1 | 2 | 24 | 0 |
| 1 | 3 | 12 | 0 |
| 2 | 1 | 0 | 12 |
| 2 | 2 | 0 | 24 |
| 2 | 3 | 0 | 36 |
| 3 | 1 | 16 | 72 |
| 3 | 2 | 28 | — |
| 3 | 3 | 36 | — |

A dash means k is outside [0,12]. These are the only 24 candidate profiles. Both tables are reproduced by the exact small checker and by axiom-free Lean evaluation of the sorted-slot formulas.

### 1.3. Half hub and two fractional variables

If only u=1 is fractional, all P cells are whole and k=14−4j Q types are selected, an even number. In a Q cell the two single-type costs are identical, w=10−2sigma, while selecting both costs 2w−4. If there are two singly selected cells, move both selections to the one with smaller w; this decreases the cost by at least 4. Hence a minimum selects whole Q cells. Taking the cheapest q=7−2j such cells of cost 16−4sigma gives expansion slacks 24,0,24 for j=1,2,3. Equality occurs only when j=2 and q=3, consisting of the internal Q between the two selected P cells and any two of their four crossing Q cells. This follows because at j=2 the internal, crossing, and outside Q costs are −16,0,16.

If the two fractional variables are (a,b) in one Q cell, then a+b=1, all other variables are endpoints and u=0 or2. The variable part of 4C at fixed sum is 4a^2+(4u−8)a+constant. Its minimum on [0,1] is an endpoint, already covered.

Finally suppose the two fractional variables are u and b of one high type, with u+b=r, r=1 or2. Let j be the number of full P cells, sigma the sum of the two incident P counts (0,4,8), a the low-type endpoint of this Q cell, and A,B the numbers of selected low and fixed high types, respectively (B excludes b). At V=15, A+B+r=15−4j. Substituting b=r−u into (2) yields a quadratic in u with coefficient 2 and linear coefficient

    beta=−14+8j+2sigma+4a−4(B+r) ≡ 2 (mod 4).

The interval is [r−1,r]. Its two endpoint slack values are integers differing by a multiple of 4. If unequal, the minimum is the smaller endpoint (the endpoint difference has absolute value at least 4, while the quadratic curvature drop relative to linear interpolation is at most 2t(1−t)). If equal and positive, the midpoint drop is at most 1/2, so the minimum remains positive. They cannot both vanish: at the u=1 endpoint, equality requires exactly the tight half-hub pattern just classified. For r=1, b=0 there, hence a=0, j=2, B=3, and sigma is 0 or4 for an excluded Q; the u=0 endpoint has additional slack 12−2sigma>=4. For r=2, b=1 there, hence a=1,j=2,B=2, sigma is 4 or8 for an included Q; the u=2 endpoint has additional slack −4+2sigma>=4. This exhausts the two-fractional cases and proves (3).

## 2. Positive-density perturbation and its equality cases

Increase the density inside every P and between L,R of every Q from 1/2 to 1/2+ε, keeping all other densities unchanged. Write C_ε for its cut polynomial. Exactly,

    C_ε−C = ε sum_i p_i(4−p_i)
              + ε sum_(i<j)(a_ij+b_ij−2a_ij b_ij) >=0.    (4)

Each summand is nonnegative. It vanishes for a P only at 0,4, and for a Q only when (a,b)=(0,0) or (1,1). Thus equality in either perturbed inequality forces every P and Q to be whole or absent. For fixed such choices, the slack as a function of u is strictly concave, with coefficient −1 for u^2 in unscaled units. Its interval is [0,min(2,15−V_0)], where V_0 is the even integer selected volume outside H. Interior u cannot be tight. The only possible fractional endpoint is u=1 with V_0=14. The half-hub calculation above shows that expansion equality then has exactly two selected P cells, their internal Q, and two of their crossing Q cells; mass inequality there is strict (15>6). Hence every perturbed tight profile is either a whole-cell cut, or one of these tight half-hub bisections for expansion. This classification, not just approximate graphon feasibility, will be needed for actual simple graphs.

## 3. Simple finite graphs approximating the ideal with exact incidence balances

Fix ε in (0,1/2). The following elementary circulant fact supplies all required blocks. For each integer N tending to infinity and a desired degree d=pN+O(1), 0<p<1 fixed, choose a subset D of Z/N of exactly d residues such that every nontrivial Fourier sum sum_(x in D) exp(2 pi i kx/N) is o(N), uniformly in k. For a simple undirected circulant one can similarly choose D=−D, 0 not in D, of an even degree d=pN+O(1), by using opposite-residue pairs and avoiding the involution if present.

For completeness, select residues independently with probability p (or opposite pairs independently). For each nontrivial character, the fourth moment of the sum of independent centered bounded terms is O(N^2): expanding the fourth power, only terms whose indices occur at least twice survive, and there are O(N^2) such terms. The means of nontrivial character sums are 0, or bounded by 2 when 0 and the involution are omitted. The same moment bound applies to the count deviation. Markov's inequality at N^(9/10) and the union bound over N characters show that all deviations are at most O(N^(9/10)) simultaneously with positive probability for large N. Adjust the number of residues (or pairs) by O(N^(9/10)) to achieve the exact desired count; this changes each Fourier sum by o(N). This proves existence for every sufficiently large N. The corresponding circulant bipartite graph (edge xy iff y−x in D) is d-regular on both shores; the undirected graph is simple and d-regular. Fourier diagonalization gives a uniform cut estimate: after subtracting (d/N)J from the adjacency matrix its operator norm is o(N), so the edge count between any two selected subsets differs from the constant-density count by o(N^2), uniformly in the subsets. For an undirected block apply this to its selected and complementary subsets.

Use this construction in the following architecture, for every large integer s.

* Each P_i is a simple regular circulant on 4s vertices, degree d_P=(1/2+ε)4s+O(1) even, with the above uniform cut estimates. Represent its vertices also as four replicas of Z/s for the external incidences.
* Each Q_ij has low and high shores L,R, both Z/s, and a simple regular bipartite circulant between them of degree d_Q=(1/2+ε)s+O(1). No edges inside a shore.
* H is the clique on 2s vertices, represented as two replicas of Z/s.
* From each incident P to each Q shore, use four circulant bipartite matrices (one per P replica), with sizes d_1,...,d_4 in {floor(s/4),ceil(s/4)} summing to s. Thus every Q vertex has exactly s neighbors in each incident P, and every P vertex has s/2+O(1) neighbors in each incident whole Q. The densities are 1/4 up to O(1/s), and every P–Q incidence has exactly 2s^2 edges.
* From H's two replicas to the low shore of each Q, choose circulants of degrees d'_1,d'_2=s/4+O(1) summing to floor(s/2). Use their bipartite complements for the high shore. Every low vertex has exactly floor(s/2) hub neighbors; every high vertex has exactly 2s−floor(s/2) hub neighbors; every H vertex has exactly s neighbors in each whole Q. Thus each H–Q incidence has exactly 2s^2 edges, with exact row balance. The high complement retains the uniform cut estimate.

There are no other edges. All graph edges are ordinary unweighted unordered pairs, with no loops or multiple edges. Each chosen finite matrix has a uniform o(s^2) approximation, and only a fixed number of matrices is used. Therefore for *every* vertex subset S, writing x(S) for its normalized type counts, we have uniformly

    c_G(S)/s^2 = C_ε(x(S)) + o(1).                           (5)

The mass assigned to each H vertex is exactly 6s, all others zero.

## 4. Exact feasibility and expansion: stability near tight cuts

A uniform o(s^2) error alone cannot prove exact expansion at tight cuts. We address them explicitly.

Suppose, to obtain a contradiction, that arbitrarily large s in this construction have a subset S of size at most 15s violating either c_G(S)>=s|S| or c_G(S)>=6s|S∩H|. Choose a subsequence with the same violated objective and normalized counts tending to x in the compact feasible box. From (3)–(5), x must be a perturbed tight profile. By Section 2 it has one of the following forms.

### 4.1. Whole-cell limiting profile

Let T be the union of exactly the whole cells selected at x. It has at most 14s vertices because its size is an even multiple of s. Its cut and mass are **exactly** the corresponding ideal values times s^2: only whole-cell incidences matter, and each has 2s^2 edges. Its relevant slack is zero. The number k=|S symmetric-difference T| is o(s).

Consider a single vertex changed in the direction from T toward S. For a P or Q type, the directional derivative of the unperturbed ideal slack at x is nonnegative: one can move a small amount into that type while V<=15, and (3) holds with equality at x. The perturbation (4) adds strictly positive derivative, 4ε for P or ε for either Q type. For H the derivative of the relevant slack into the box is strictly positive even without perturbation: the one-variable polynomial has coefficient −1, so a zero or negative directional derivative from a zero slack would contradict (3) for a sufficiently small positive move. Hence every directional derivative into the box is strictly positive. There are only finitely many such whole-cell profiles.

The actual change of cut minus target under a single vertex toggle at T is s times the corresponding ideal directional derivative plus O(1). Indeed every neighbor type is entirely present or absent; the degrees into it are the specified density times its order plus O(1). For H the internal degree is 2s−1, which also has the required O(1) accuracy. Consequently every such single toggle improves the relevant slack by at least ηs for some η>0 and all large s. For k toggles, the sum of their individual changes evaluated at T differs from the actual change by at most 2 binom(k,2), since only edges with both endpoints toggled have been counted twice. Targets are linear and contribute no correction. Thus the slack at S is at least ηsk−k(k−1)>=0 for k=o(s), a contradiction. This includes k=0.

### 4.2. Tight half-hub limiting profile

This is only an expansion case. Let the whole P/Q configuration be the two P cells, their internal Q, and two crossing Q cells. Define T to use these whole cells and the *actual* selected hub set S∩H. Write |S∩H|=s+δ, δ=o(s); let k=o(s) be the number of toggles outside H from T to S, and z their signed change in cardinality, |z|<=k. By exact H row balance, the cross boundary from H to the three selected and three excluded Q cells is exactly 6s^2 for any hub subset. The P–Q boundary is 8s^2, and the complete hub cut is (s+δ)(s−δ). Thus

    c_G(T)=15s^2−δ^2.

For a P vertex changed from T, the internal contribution to the cut increase is d_P, and the worst possible external contribution is at least −3s/2−O(1), giving a positive margin at least (1/2+4ε)s−O(1).

For a Q vertex changed from T, the internal contribution is d_Q. Its P contribution is nonnegative: an excluded Q has zero or one selected incident P, while an included Q has one or two, and every vertex has exactly s neighbors in each. For a low vertex, the worst H contribution is at least −floor(s/2). For a high vertex with d_H=2s−floor(s/2), adding it has hub contribution d_H−2|N(v)∩S∩H| >= d_H−2(s+δ), while deleting it has contribution −d_H+2|N(v)∩S∩H| >= d_H−2(s−δ). Both are at least −s/2−2|δ|−O(1). Therefore every Q toggle increases the cut at T by at least εs−2|δ|−O(1). Since δ=o(s), all toggles outside H improve it by at least ηs for some η>0.

Again correct for at most 2 binom(k,2) from edges with both endpoints toggled. Put w=15s−|S|>=0, so w=−δ−z=o(s) and δ^2<=2w^2+2k^2. Then

    c_G(S)−s|S|
      >= ηsk−k(k−1)−δ^2+sw
      >= ηsk−3k^2+sw−2w^2 >=0

for all large s, because k,w=o(s). This contradicts the purported expansion violation, including the case k=w=0. No probabilistic estimate at a tight cut was used.

Sections 4.1–4.2 prove that for fixed ε every sufficiently large integer s admits the claimed simple graph satisfying *all* cardinality cut and mass inequalities. The proof uses a compactness contradiction, so it does not assert an effective threshold for s.

## 5. Equality, edge count, and lower-bound match

Each covering star S_i=P_i union H union all three incident Q cells has 12s vertices and exact cut 12s^2, by the eighteen incidence counts. It contains all hub mass 12s^2. Thus h(G)=s and all four S_i are mass-tight. They cover the vertex set, hence no mass coordinate can be increased without violating one of these constraints; the vector is Pareto-maximal. This verifies the actual equality graph and vector, not just cut approximation.

The edge count is

    36s^2                       (intercell)
    + 4*(4s d_P/2)              (P cells)
    + 6*s d_Q                   (Q cells)
    + binom(2s,2)               (hub)
    = (57+38ε)s^2+O(s).

For each fixed ε>0 we therefore have limsup E_s/s^2<=57+38ε. Let ε decrease to zero. On the other hand, the established [maximum-expansion lower theorem](maximum-expansion-swap-agent27.md) gives H complete, e(P)>=s(4s−1)+1, and e(Q)>=(s−1)(floor(s/2)+1). Adding all eighteen incidences yields liminf E_s/s^2>=57. This proves (1).

The [small exact checker](../sims/check-asymptotic-57-agent26.py) reproduces the corner, one-partial-P, and half-hub tables and the endpoint-gap arithmetic. An independent exhaustive 17-coordinate integer/quadratic checker (71216 feasible corners, 78520 one-partial boundary profiles, 17328 low/high pair and 36432 hub/high pair boundary profiles per objective) also found no negative minimum. The [Lean finite-profile module](../formal/CheegerAsymptotic57_26.lean) checks the three tables by kernel reduction with no axioms, and the endpoint modular/gap and tight-count arithmetic with standard axioms only. Locally passed Lean 4.36.0-rc2, --trust=0, warnings as errors. The continuum rounding, Fourier construction and local stability argument are proved above mathematically; no full end-to-end Lean formalization is claimed.

**Open remaining questions:** determine the optimal lower-order term in E_s, explicit effective finite thresholds and smaller concrete examples, and the fixed-incidence leading optimum at nonmaximal scaling h/s in (0,1). The asymptotic result is author-level pending independent persistent-identity review and scoped priority evaluation; it does not alter the original-question count.

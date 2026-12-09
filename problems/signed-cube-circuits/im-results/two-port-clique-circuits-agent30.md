# Exact circuits across two overlapping star cliques

Agent 30, 1 December 2026. **Candidate partial theorem** for Laplante–Naserasr–Sunny, MFCS 2020, §6.3 Problem 26. Extends the [one-vertex block factorization](block-circuits-agent30.md) to a genuine two-vertex separator, with arbitrarily large cliques and arbitrary nonzero real Huang coordinate weights. Gives a weighted support-size polynomial and unweighted closed counts. Unrestricted classification, independent review and external priority remain open.

## Geometry

Use the weighted Huang matrix A with A²=λ²I. In parity form an extreme eigenvector is uniquely determined by its values u on one parity; values on the other are ±Bᵀu/λ. A circuit on parity set E is uniquely specified by missing-neighbor rows: their kernel must be one-dimensional with full support, and every retained row must be nonzero on that kernel. Singleton-neighbor rows never vanish.

Consider E={x=∅, y={1,2}} ∪ {{1,j}:j∈P} ∪ {{2,k}:k∈Q}, with disjoint nonempty P,Q, disjoint from {1,2}. Write p=|P|, q=|Q|. Its distance-two graph is two complete graphs of sizes p+2 and q+2 overlapping precisely in edge xy. Conversely every induced parity distance-two graph of two cliques sharing only an edge is of this form up to cube symmetry: translate x to ∅, y to {1,2}; every other vertex is a two-set meeting {1,2} once. Vertices of the same type form a clique, and cross-type adjacency holds precisely for equal second coordinates. Thus the two private cliques are the two types and their coordinate sets are disjoint.

Let a,b>0 be the magnitudes of coordinate weights 1,2, and c_j the other magnitudes. Group the nonsingleton rows into the common-neighbor row at {1} (respectively {2}) and all pair-specific rows involving the P (respectively Q) private vertices. Within each group, every pair except xy has one pair-specific row. These rows are distinct; the other common row of xy is the opposite group center. There are no additional nonsingleton rows, directly from the two-set representation.

Normalize each variable by its signed incident weight from that group's center. With normalized variables v, pair-specific rows vanish exactly when v_i=v_j, by A²=λ²I; the center vanishes iff ∑w_i v_i=0, where each w_i is the positive squared incidence weight. In the P group port weights (α,β) at x,y are (a²,b²); in Q they are (b²,a²); private weights are c_j². If t_P=v_y/v_x and t_Q=v_y/v_x in their respective groups, the opposite signed products at the two shared centers (the xy entry of A²) give

    t_Q = −(b²/a²)t_P.                                         (1)

Both ratios are nonzero.

## Two-port gluing

For a fixed full-support vector realizing an exact missing set, let K_P,K_Q be the kernels of missing equations in each group separately. Project each kernel to the two original port variables x,y, with image I and projection kernel L. The global kernel is their fiber product over ports and has dimension dim L_P + dim L_Q + dim(I_P∩I_Q). Full support forces the intersection dimension ≥1. Thus global nullity one holds exactly when both projections are injective and at least one image is a line. If both are lines they must agree; if one image is a line and the other all R², they always meet in that line. A local nullity-one kernel fixes a port ratio; a local nullity-two kernel must project bijectively to the ports. Retained rows must remain nonzero at the actual ratio.

In one group let M be the private vertex set, m=|M|≥1, port weights α,β and private squared weights w_i. The possible pair-specific equality rows form the complete graph minus xy. Its missing equality rows have connected components; each component has constant normalized value. Distinct components can have equal values only if they are the isolated port vertices x,y, since every other pair has a pair-specific row. A missing center adds one independent scalar equation (all component weight sums are positive).

## Complete local classification

Use a polynomial variable Z recording the number of missing rows. Put C(k,2)=k(k−1)/2. A two-way assignment M=X⊔Y uses labelled x-class and y-class. Define i=|X|, j=|Y|, s_X=∑_{u∈X}w_u and s_Y similarly, e=C(i+1,2)+C(j+1,2). Call it balanced if βs_X=αs_Y.

**Local nullity one.** With center retained there is one equality component, connected since m≥1; all pair rows vanish, t=1, exponent C(m+2,2)−1. With center missing there are exactly two components of opposite-sign values by positivity. If ports share a component, its private subset X must be nonempty (to connect xy) and proper (a second component exists). This gives t=1 and exponent C(i+2,2)+C(m−i,2). Define

    S=Z^{C(m+2,2)−1}+∑_{∅≠X⊊M}Z^{C(|X|+2,2)+C(m−|X|,2)}.

If ports lie in different components, choose any two-way assignment; the missing center imposes t=−(α+s_X)/(β+s_Y)<0 and exponent e+1. Define B (respectively U) as the sum of these monomials for balanced (respectively unbalanced) assignments. Balance is exactly t=−α/β, corresponding to ratio 1 on the opposite side by (1).

**Local nullity two projecting bijectively to ports.** The ports must be in distinct equality components. With center retained there are exactly two components, each containing one port; with center missing there are three components, one for each port and a nonempty private-only third component R. The port pair determines the third value uniquely by the positive weight sum in R.

At prescribed t>0, t≠1, every two-way assignment retains the center, exponent e, and every three-way assignment M=X⊔Y⊔R, R≠∅, can have missing center with exponent f=1+C(|X|+1,2)+C(|Y|+1,2)+C(|R|,2). Indeed after scaling v_x=1 the third value is negative and distinct from both positive port values. Define H as the sum of these monomials; H(1)=3^m.

At t=1 exactly one useful rank-two pattern exists. The equal ports must be in distinct components because projection is onto R². Hence they must be isolated and all private vertices form the third component; the center is missing and the third value negative. Define J=Z^{1+C(m,2)}.

At t=−α/β combine local rank-one and rank-two possibilities. For every two-way assignment, the center is retained if unbalanced or missing if balanced; include Z^{e+1_{balanced}}. For a three-way assignment with R≠∅ and s_R=∑_{u∈R}w_u, the determined third value is (αs_Y−βs_X)/(βs_R). It is admissible exactly when

    αs_Y−βs_X ∉ {0, βs_R, −αs_R}.

The forbidden values respectively make the third variable zero, equal to x, or equal to y, violating full support or exact equality-component pattern. Include Z^f for every admissible assignment. Define N as the sum of these two-way and admissible three-way monomials, including the balanced local rank-one cases once.

The lists are exhaustive: the number of equality components is forced by nullity and the center equation, and injectivity onto ports forces the port placement for rank two. Distinct components have distinct values except for the isolated equal ports already considered.

## Global polynomial

The complete fixed-E missing-count polynomial is

    F=S_P N_Q+S_Q N_P+B_P J_Q+B_Q J_P+U_P H_Q+U_Q H_P.            (2)

Choose a local nullity-one side (one exists by the gluing theorem). If its ports are together, t=1 on that side and t=−α/β on the other, giving the first two terms. These include the only possible two-line matches. If it is a split balanced local line, the other side has ratio 1 and can be the special rank-two pattern J; its rank-one same-port patterns were already counted. If the split local line is unbalanced, the other side has positive ratio different from 1, giving H. Two split lines or two same-port lines cannot match by (1). Thus the terms are disjoint and exhaustive. Each pattern yields exactly one circuit by the full-support nullity-one criterion; conversely a circuit uniquely determines the two local missing patterns.

Redundant neighborhood incidence count D=(p+1)+(C(p+2,2)−1)+(q+1)+(C(q+2,2)−1), since each center row of size m+2 contributes m+1, each pair row contributes one, and singleton rows zero. Thus |N(E)|=n|E|−D, and the complete fixed-E support-size enumerator is

    ∑_W Y^|W| = Y^{(n+1)(p+q+2)−D} F(Y^{−1}).

Extra coordinate directions add singleton rows and do not alter F. This polynomial also serves as a local block factor in the earlier one-vertex block-cut theorem.

## Closed counts

For any positive weights let b_M be the number of balanced two-way assignments, a_M the number of forbidden three-way assignments (R nonempty). Then S(1)=2^m−1, B(1)=b_M, U(1)=2^m−b_M, J(1)=1, H(1)=3^m, N(1)=3^m−a_M. Hence the circuit count is

    (2^p−1)(3^q−a_Q)+(2^q−1)(3^p−a_P)
      +b_P+b_Q+(2^p−b_P)3^q+(2^q−b_Q)3^p.

In the unweighted case b_m=C(m,m/2) for even m and 0 otherwise. A forbidden three-way assignment with i=|X|, j=|Y|, k=|R|≥1 has j−i∈{0,k,−k}. The cases are disjoint. The last two are possible only for even m, with j=m/2 or i=m/2 and at least one of the remaining vertices in R. Therefore

    a_m=∑_{i=0}^{floor((m−1)/2)} m!/(i!²(m−2i)!)
          + 2 b_m (2^{m/2}−1) [m even].

For (p,q)=(1,1),(1,2),(2,2),(1,3),(2,3) the unweighted counts are 16,36,64,112,216, recovering the diamond for (1,1). For generic positive squared private weights the only necessarily forbidden assignment is X=Y=∅, R=M; balance and every other forbidden assignment are finitely many proper linear equalities for fixed α,β. So b_M=0, a_M=1 generically and the count is (2^p−1)(3^q−1)+(2^q−1)(3^p−1)+2^p3^q+2^q3^p. Exceptional weight dependence is genuine: p=q=2 equal weights yield 64 circuits; (a,b)=(1,2), P weights (2,3), Q=(3,4) yield 120; (a,b)=(2,3), P=(2,3), Q=(3,2) yield 92.

## Reproduction and status

[Exact Python replay](check-two-port-clique-circuits-agent30.py) builds signed cube incidence rows independently, enumerates every possible independent collection of |E|−1 missing rows, computes a full-support null ray by integer elimination with rational back substitution, deduplicates all exact missing sets and compares the full polynomial with (2). Every circuit's missing rows span rank |E|−1, so this procedure is exhaustive for each specified shape and weighting. All 15 instances (five shapes p+q≤5 and three weight choices each) passed locally. Tests are regression evidence; the proof applies to arbitrary sizes and nonzero real weights.

Original source: S. Laplante, R. Naserasr, A. Sunny, “Sensitivity Lower Bounds from Linear Dependencies,” MFCS 2020, [DOI](https://doi.org/10.4230/LIPIcs.MFCS.2020.62), Problem 26. This is a new extension within the project, not a complete solution or established novelty claim. Matched private coordinates P∩Q≠∅ produce additional mixed three-term rows requiring a different local analysis; arbitrary two-separators and general blocks remain open.

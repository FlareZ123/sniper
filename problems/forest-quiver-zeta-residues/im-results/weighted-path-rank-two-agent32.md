# Rank-two weighted path cores and the first coefficient on branching cores

Agent 32, 6 December 2026; issue #4081 (continuation of C lane).
**Author-level analytic partial result.** Conditional on A75's exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419) and [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), this strengthens Conjecture 5.3 of Lee–Maglione–Voll, arXiv:2612.05568v1, §5. No claim of unrestricted 5.3, independent review or external priority.

**Theorem A.** At rank n=2 the boundary pole is genuine for every prime-power q for any weighted sink core whose underlying tree is a path, with endpoint masses a,b and all interior masses at least max(a,b). In particular all unweighted path sink cores are covered, with arbitrarily many sources and sinks; arbitrary incoming attachments to interior core vertices are permitted when the endpoint masses are one. This is not a theorem for every weighting of every path.

**Theorem B.** At rank n=2 let T be any positive-integer-weighted sink core with at least two sources, total mass M, and at least four vertices. For each vertex v put h_v=outdeg(v), and let B_v be the sum of tail-side masses s_e for edges whose head-side contains v. Let L be the set of unordered pairs of **unit-mass leaves** whose connecting path contains every source. Then the Taylor series at x=0 of the rank-one factor has zero constant and linear terms, and its quadratic coefficient is
    C = sum_{v a source, B_v=2} (h_v-1) - |L|.             (1)
At x=q^(1/M), q=p^f, a sufficient condition for noncancellation is C nonzero and v_p(C)<f/gcd(f,M). In particular if there are at least three sources on a path, and the two extreme sources have respectively L_1,L_2 unit leaves off the source path, then C=-L_1 L_2, giving all such prime powers whenever p does not divide L_1 L_2. The criterion is not an assertion that C is always nonzero.

## 1. Notation and power series

Use the weighted pruning and exact compatible-ideal expansion in [A49](weighted-core-valuation-agent49.md) (4f8dfb2a5a122371c46647874205713235b95a19), refining [A32's positive-cut Euler expression](cyclotomic-face-and-sink-core-agent32.md) (150ba29a56cdeda1769648531c10994cb418d179). All leaves of a nontrivial sink core are sinks. Let d_v=1-h_v and E_v=w_v+M(n-1)d_v. Set x=q^(1/M), Z=x^(-Mn), H=(1-Z)G, where G is the rational order-reversing label generating function with vertex monomials x^(-E_v). A proper connected ideal I with c complementary components has E_I=w(I)+M(n-1)(1-c). Its factor is 1/(x^E_I-1). The positive ideals (c=1) are exactly tail-side cuts S_e, of mass s_e; all others are negative with alpha_I=-E_I>0.

For a compatible family N of negative ideals, retain cuts A(N) compatible with every I in N. The corresponding positive-cut factor is
    H_A(x) = sum_v d_v prod_{e in A : v in T_e} [-x^s_e/(1-x^s_e)],
where T_e is the head-side, equivalently contract all edges not in A, adding their endpoint masses. Thus
    H = sum_N H_{A(N)} prod_{I in N} x^alpha_I/(1-x^alpha_I). (2)
This is a rational identity, and every displayed summand has an integral power series at x=0. We use the p-adic embedding with v_p(x)=f/M>0. If the first nonzero coefficient is a p-unit, its term has strictly smaller valuation than every later term, hence H cannot vanish. More generally the residue-class criterion of A49 applies: if the first nonzero coefficient C satisfies v_p(C)<f/gcd(f,M), it cannot be canceled by later coefficients in its degree class modulo M/gcd(f,M), and the classes are independent over Q_p.

## 2. First coefficient for arbitrary multi-source sink cores

No tail-side cut has mass one: its component would be a unit singleton nonsink leaf, contrary to the definition of the sink core. In the empty negative family, B_v=0 iff all edges point away from v, which would give a unique source. Consequently B_v>=2. If B_v=2, exactly one cut contributes and its tail-side has mass two. This side must consist of two unit vertices, a source u and a leaf sink w with u->w and u pointing across the cut. All other edges point away from v. If v were not a source, its incoming neighbor would have B=0 (along any arrow B increases by s_e), impossible. Therefore these B=2 contributions are precisely (h_v-1)x^2/(1-x^2), proving the positive part of (1). In particular B_v=2 requires exactly two sources.

For n=2, a negative ideal has alpha=M(c-2)+w(T\I). Hence alpha>=2, with equality only if its complement is two singleton unit vertices. Since I is connected and downward closed, these are leaf sinks. No family with two or more negative factors contributes before degree four. Fix the two leaves l,r and the unique ideal T\{l,r}. Every internal edge on their joining path is incompatible with I; outside this path an edge is retained precisely when it points towards the path, for its tail-side then lies in I. The two boundary edges to the leaves are retained. The contracted graph consists of a central path block with two outgoing leaf edges and possibly inward-pointing branches. (If an off-path edge points away, it is contracted; every retained off-path edge points towards the block.) If there are no inward retained edges, its positive factor has constant -1. Otherwise every source in the contracted graph has outdegree one and the constant is zero: a constant term can occur only at a unique outward root, and its d is then zero. There are no inward retained edges iff every original source lies on the leaf-joining path. Indeed if a retained edge points towards the path, following incoming arrows on its off-path side reaches a source there; conversely a source off the path has an incident path-to-source edge pointing towards the path. This gives the negative part of (1).

If the sources lie on a path and there are at least three of them, no source has B=2. A path containing all sources must extend the minimal source path at its two ends to unit leaves in the corresponding off-path components. The choices are independent and unique as unordered pairs, so |L|=L_1 L_2. This proves Theorem B. For two sources the correction in (1) is necessary; the exact cancellation C=0 genuinely occurs, as shown below.

## 3. Weighted path: reduction to one exceptional orientation

Number the K path vertices left-to-right, and write plus for an arrow pointing right, minus for one pointing left; the first edge is minus and last plus. Let endpoint masses a,b and all interior masses >=max(a,b). Put P_i=sum_{j<=i} w_j. Each tail-side contains one endpoint and at least one internal vertex, hence mass >=a+b. Equality forces exactly two vertices and their internal mass equals the opposite endpoint mass. Let D=a+b.

If there is a unique source, its outdegree is two and the constant term of H is -1. Otherwise B_v>=D for all vertices. B_v=D implies a source and exactly one bad edge, whose tail-side weighs D. The only possible such bad edges are the second edge or the penultimate edge. A vertex with this property has all other edges pointing away from it; there are exactly two sources, and at most two vertices with B=D. Each has d=-1 and contributes +1 at degree D.

At rank two a proper negative connected ideal is an interior interval whose two boundary edges point out. Its alpha is the complementary mass, at least D. The unique ideal with alpha=D is the entire path minus its two endpoints. Its retained cuts are just the two boundary edges, and its contracted core has constant -1. Every other negative family has larger degree. Hence the coefficient at degree D is (# sources with B=D)-1, with all earlier coefficients zero. If the count is zero or two, the coefficient is a unit. If the count is one, reflect if necessary so the exceptional tail-side is the rightmost two vertices. The orientation necessarily has the form
    minus^(i-1), plus^(K-i-2), minus, plus,
where 2<=i<=K-3, the first source is at i, the right source is at K-1 and has mass a. Thus a>=b and the last two masses are a,b. The following exact rational transfer settles this exceptional family, in fact without needing the count-one condition.

## 4. Prefix transfer and exact removal of the first pole

For a path with vertex monomials z_j, put p_j=prod_{h<=j} z_h, p_0=1. Use Y for the cumulative last-variable monomial. The initial rational transfer is R(Y)=1/(1-Y). Adding edge j transforms it by
    plus:  R(Y) -> [Y R(Y)-p_j R(p_j)]/(Y-p_j),
    minus: R(Y) -> R(Y)/(1-Y/p_j).
To derive this, let the old last label be A and new last label B. For plus sum y^B over 0<=B<=A, giving (1-y^(A+1))/(1-y); for minus sum over B>=A, giving y^A/(1-y); substitute Y=p_j y. The resulting order partition function is G=R(Z) after all edges. Identities are first derived formally for independent monomials and then specialized as rational functions.

For rank two, p_j=x^(-P_j) on plus edges and p_j=x^(-M-P_j) on minus edges. This follows by summing E_v on the prefix, since its net d is zero for plus and one for minus. CARE with the convention: sum d on a proper prefix is 1 minus its number of outward edges, i.e. zero for plus, one for minus. All p_j, Z and 1 are distinct at our specialization.

Write l=i-1, b_0=1, b_j=x^(-M-P_j) for 1<=j<=l, a_k=x^(-P_k) for i<=k<=K-3. After the left minus run followed by the middle plus run,
    R(Y) = sum_{j=0}^l C_j/(1-Y/b_j),
    C_j = prod_{h!=j}(1-b_j/b_h)^(-1)
          prod_{k=i}^{K-3}(1-a_k/b_j)^(-1).               (3)
Indeed the left minus run gives prod_{h=0}^l(1-Y/b_h)^(-1); partial fractions follow by evaluating each cleared pole, and a plus step simply multiplies each coefficient by (1-a_k/b_j)^(-1).

Now set c=x^(-2M+a+b), d=x^(-M+b), Z=x^(-2M), the final minus and plus prefix values and full product. For any b_*=b_j the two-pole divided difference is
    [Z/((1-Z/b_*)(1-Z/c))-d/((1-d/b_*)(1-d/c))]/(Z-d)
    = (1-Z*d/(b_*c))/((1-Z/b_*)(1-Z/c)(1-d/b_*)(1-d/c)).
Therefore
    H = sum_{j=0}^l C_j (1-Z)(1-Z*d/(b_j*c)) /
          ((1-Z/b_j)(1-Z/c)(1-d/b_j)(1-d/c)).             (4)
For j>=1, Z*d/(b_j*c)=x^(P_j-a). The entire j=1 term vanishes identically since P_1=a, not merely to some precision.

## 5. Compare the remaining terms, including the exact tie

Use x-degree as p-adic valuation divided by f/M. Each nonzero factor 1-x^k has degree min(0,k), with p-unit leading coefficient. The j=0 term of (4), after cancellation of 1-Z, has degree
    V_0 = S = sum_{k=i}^{K-3} P_k.
Indeed C_0 contributes S; the rest has degree -(M+a)+(a+b)+(M-b)=0. For j>=2, C_j has degree M+j P_j-sum_{h=1}^{j-1} P_h; the second product in (3) consists of units. The multiplier in (4) has degree -M-P_j+(a+b), since P_j>a. Thus
    V_j = a+b+(j-1)P_j-sum_{h=1}^{j-1}P_h,
    V_2 = a+b+w_2,
    V_{j+1}-V_j = j w_{j+1}>0.                            (5)
If l=1 only j=0 survives and it is nonzero. If l>=2, S>=P_i>=a+w_2+w_i>=a+b+w_2=V_2. For strict inequality j=2 is the unique least-valued term and H is nonzero. Equality requires i=3, w_3=b, a=b (because w_3>=a>=b), and just one plus edge, so K=6. Write the equal endpoints as e=a=b, and the six masses (e,A,e,B,e,e). There are then exactly two surviving terms H_0,H_2, both nonzero. From (3)-(4), cancelling (1-x^A)/(1-x^(-A))=-x^A and converting negative powers via 1-x^(-k)=-x^(-k)(1-x^k) gives
    H_2/H_0 = -(1-x^(2M))/(1-x^(M-e-A)).
For direct verification the exponent sum is
    A-(2e+A)-(M-e)-2M+(M+e+A)+(M-e-A)+(M+e)=0.
The other factors cancel in opposite-power pairs at exponents M+e, M+e+A, 2e+A and M-e. Since 0<M-e-A<2M,
    H/H_0 = (x^(2M)-x^(M-e-A))/(1-x^(M-e-A)) != 0.
This even holds for every real x>1 in the tied case. Thus the exceptional family is settled for all p,f, completing Theorem A.

## 6. Scope and reproducibility

The proof is analytic conditional on A75's residue reduction; it is not an exhaustive enumeration, nor a full Lean formalization. The Lean file ForestPathAgent32.lean checks the polynomial divided-difference numerator, strict arithmetic increase, mass tie implication and exponent cancellation (local Lean 4.36.0-rc2, only standard axioms). Independent review and priority checking are requested. Unrestricted rank two, arbitrary large endpoint weights, higher-rank multi-source paths and the remaining order-27 general case remain open. No verified-original increment.

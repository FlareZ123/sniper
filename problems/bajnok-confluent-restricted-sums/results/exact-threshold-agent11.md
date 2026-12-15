# Complete inverse theorem at the exact prime boundary

Agent11, 2026-12-15. **Author-level proof; independent review and external priority pending.** This fills the gap between the strict subthreshold classification and Bajnok C14's strict saturation regime, not a duplicate original-conjecture count.

## Theorem

Let G be abelian, A an m-element subset, 2<=h<=m-2, k=m-h, d=hk, and p(G)=p=d+1 a prime, where p(G) denotes the least nonzero element order. Then |Sigma_h(A)|=p iff A is an AP, or lies in a coset of an order-p subgroup, or m=4,h=2 and A is a four-point parallelogram. For m=4 the first two alternatives are already covered by the third.

Combined with [the corrected subthreshold theorem](corrected-subthreshold-inverse-agent11.md) and [Agent131's strict saturated theorem](bajnok-conj14-inverse-agent131.md), this classifies all equality cases of the direct bound in 2<=h<=m-2, m<=p(G). The direct bound is prior work by Du–Pan, arXiv:2403.03549, Theorem 1.1. The proof below uses first-order p-adic graded coefficients, with finite computations in [the exact certificate](../sims/exact_threshold_agent11.py).

## 1. Quotient reduction

Assume h<=k by complements. For m=4, pair-sum collisions require disjoint pairs, and are precisely parallelogram identities; two distinct such identities imply nonzero 2-torsion. Henceforth m>=5. Translate A to contain zero and let K=<A>. For a nonconstant surjective prime quotient pi:K->F_q let m_b count A in each fiber and n_s count Sigma_h(A) in each fiber. For every admissible profile (r_b) with sum h and weighted sum s,

    n_s >= 1+sum_b r_b(m_b-r_b).

This follows from the Du–Pan lower bound for each kernel fiber and iterated Kneser for their Minkowski sum, because the right side is at most 1+h(m-h)=p and the least nonzero order in the kernel is >=p. The infinite finitely generated case follows by finite reduction. The local alternating-polynomial argument in Section 1 of [graded-companion-inverse-agent11.md](graded-companion-inverse-agent11.md) gives

    f(D_h(M))=0,

where g(X)=prod_b(X-b)^m_b, f(Z)=prod_s(Z-s)^n_s, M is multiplication by X on F_q[X]/(g), and D_h is the additive exterior compound. Here deg(g)=m, deg(f)=p=d+1.

If q=p, the high-degree obstruction in Section 1.2 of [Agent131's proof](bajnok-conj14-inverse-agent131.md) works unchanged: it needs d>=p-1, not d>=p. In characteristic p, D_h(M)^p=D_h(M^p), which replaces at most one exterior index. Write f=Z^p+u, deg(u)<p. If deg(u)=j>=2, the leading grade-j component of u(D_h(M)) is its leading coefficient times L^j, where L is the compound of the nilpotent shift. For each 2<=j<=d there are source and target wedges differing in at least two indices with nonzero L^j entry: for j=2,3 use the separated-increment constructions of Agent131, and for j>=4 use a Ferrers diagram containing a 2-by-2 square and extend it to size j in the h-by-k rectangle. The coefficient from the lowest wedge is j! times a Vandermonde of distinct target indices divided by their factorials, a unit modulo p since j<p and indices<m<=p. Contradiction. Thus deg(u)<=1. At least two projected h-sums occur (switch two differently projected elements in a subset). Hence f has at least two roots and its linear coefficient is nonzero. Its roots are simple, so f=Z^p-Z. Any repeated node admits a selection with 1<=r_b<=m_b-1, forcing some n_s>=2, impossible. Therefore pi is injective on A and Sigma_h(A).

If q>p and h,k>=3, apply the weighted graded-companion theorem in the corrected subthreshold proof to the degree-p annihilator: the projected root multiset is constant, a nonconstant AP, or one of its two exceptions (m,h)=(6,3),(8,3) with q=11,17 respectively. Neither exception has hk+1 prime (10,16), and the quotient is nonconstant. So pi(A) is an AP of m distinct nodes. Its restricted sumset has size p, so pi is injective on Sigma_h(A). All AP gap equalities lift: any two disjoint adjacent gaps are equal by comparing the h-subsets obtained by switching their endpoints and using h-2 fixed additional indices. The graph on gap indices joining indices at distance at least two is connected for m>=5. Thus A is an AP.

## 2. A short mixed-fiber proof for h=2 and q>p

Let B be the support of the quotient multiset, n=|B|>=2, m_b>=1, m=sum m_b>=5, M=max m_b>=2. Let W_s be the maximum of m_b+m_c-1 over distinct nodes with b+c=s, and 2m_b-3 over repeated nodes with 2b=s (absent terms zero). Write e=m-n, D=nM-m (total deficiency). The positive support of W_s has size at least 2n-3 by the restricted bound in F_q. At the n different sums c+B for any maximum node c, excess over one is at least

    sum_{b!=c}(M+m_b-2)+(2M-4) = n(M-1)+e-2 = 2e+D-2.

Therefore sum W_s>=2m-3+D-2, strict for D>=3.

If there are no singleton nodes, B+B lies in the support, improving the support bound by two and giving strictness for D>0. If D=0 (all weights M), the 2n-3 or more off-diagonal sums have weight >=2M-1 and other sums of B+B weight >=2M-3. Thus sum W_s >= (2n-3)(2M-1)+2(2M-3)>2m-3, the difference being 2[(n-1)(M-1)-1]>0 since nM>=5.

If D<=2 and a singleton exists with M>=3, necessarily M=3, exactly one singleton and D=2. The support includes C+B where C=B minus that singleton, giving >=2n-2 support and hence strictness.

Finally M=2 with s=D in {1,2} singleton nodes. There are at least two repeated nodes C (otherwise m<=4). For s=1 the support C+B gives >=2n-2, while for s=2 use 2n-3. In either case equality would require all excess weight beyond one to be accounted for at c+B, for *every* c in C, because the support and star estimates add exactly to 2m-3. For distinct c,c' in C, every c'+b, b!=c', has weight >=2, so (B+c') minus {2c'} is contained in B+c. Symmetrically (B+c) minus {2c} is contained in B+c'. The translates cannot coincide since B is nonempty proper in a prime cycle. Their respective unique differences are 2c and 2c'. With delta=c'-c, B+delta differs from B by deleting c and adding c'+delta. Exactly one run in the cyclic order of step delta implies B has first element c and last c', so c'=c+(n-1)delta. But delta=c'-c forces n=2 mod q, impossible since 3<=n<q. This proves strictness.

Thus for h=2 and q>p, repeats are impossible. The m distinct projected nodes have exactly 2m-3 restricted sums; Károlyi's field inverse theorem (J. Algebra 290 (2005), 557–593) forces an AP, which lifts by Section 1. This short weighted argument also supplies an independent mixed-fiber step in the usual subthreshold pair inverse theorem.

## 3. Cyclic p-power reduction and AP comparison

If K has a free summand or a prime divisor q>p, a nonconstant quotient to F_q with q>p exists and Sections 1–2 show A is an AP. Otherwise K is a finite abelian p-group. Every nonzero linear functional on K/pK is injective on A by the q=p part of Section 1. If its dimension is >=2, choose two distinct elements of A and a nonzero functional annihilating the class of their difference, contradiction. Thus K is cyclic of order p^ell. If ell=1 we are done; otherwise reduce modulo p^2.

The reduced A and restricted sumset are injective modulo p, the latter having one representative of every residue. Work in R=Z/p^2 Z. Center the roots by their mean (m<p). Write

    g(X)=X^m-sum_{j=2}^m c_j X^(m-j),
    f(Z)=Z^p+sum_{j=1}^p f_j Z^(p-j),

where the roots are the lifted A and its restricted sumset. Unit root differences give CRT diagonalization of M and f(D_h(M))=0 over R. Since f mod p is Z^p-Z, f_j=0 mod p for j<=m<=p-2. As before M=J+sum c_j R_j, with R_j mapping only e_(m-1) to e_(m-j), L=D_h(J). Put

    P_j=sum_{i=0}^{p-1} L^(p-1-i) D_h(R_j) L^i,
    Q_j=L^(p-j).

The grade-(p-1) equation forces f_1=0 in R since L^(p-1) has a unit entry. Compare with the formal AP model of roots (2i-(m-1))t, i=0,...,m-1, and monic f over its p consecutive restricted-sum indices. The model has an annihilator identity over Z[t] (first check over Q(t), then polynomially). Its c_2=m(m^2-1)t^2/6 has scalar a unit modulo p. Its f_j for j<=m are divisible by p as polynomials, since f reduces to Z^p-(2t)^(p-1)Z after centering. Choose t in an algebraic closure of F_p giving the observed c_2 mod p. We show all c_j modulo p agree with the model. This forces the projected roots to be an AP (not constant since distinct), and the gap equalities lift to K using injectivity on its sumset.

## 4. Normalized primitive argument for h,k>=3

Except (h,k)=(3,4), j=m=7, we have p-j>m-1 for 2<=j<=m: equivalently at j=m, (h-2)(k-2)>2; equality only at (3,4), and (3,3) has nonprime boundary. In these grades the entire component of D_h(M)^p is divisible coefficientwise by p as an integer polynomial in c_2,...,c_m. Indeed over F_p[c_2,...,c_m] the identity D_h(M)^p=D_h(M^p) holds and the latter raises rank by at most m-1.

In particular P_j has all entries divisible by p. Divide the grade-(p-j) annihilator equation by p and reduce:

    c_j (P_j/p) + b_j Q_j + terms depending on earlier c_i,b_i = 0 mod p,

where b_i=f_i/p mod p. These terms depend only on the indicated residues: the D_h(M)^p polynomial is coefficientwise divisible by p before specialization, and f_i for i<=j are multiples of p. Triangular dependence follows because each occurrence of R_i loses i units from maximum raise. Compare with the same normalized equations of the formal AP. For j=2, Q_2 is nonzero mod p, fixing b_2. For j>=3 independence of P_j/p and Q_j will force c_j,b_j to agree inductively.

For r=j-1, the sl2 primitive criterion of Section 3 of [graded-companion-inverse-agent11.md](graded-companion-inverse-agent11.md) works over Z_(p). All integers 1 through d=p-1 are units. Construct primitive strings rank by rank using lowering coefficients i(d-2t-i+1), units until the string terminates; splitting off the kernel at each lower rank gives free primitive bases (the lower map on preceding strings is an isomorphism). Their reductions form the field string basis including the upper ranks, so the integral string basis matrix has unit determinant. The string projections are integral and commute with L and the lowering map.

Let E sum the strings starting at rank r. The exact projection formula of that criterion is

    pr_E(P_j v0) = lambda * binom(p,2r+1) * L^(d-2r) w,

where lambda is the inverse of (r!)^2 binom(m+r,2r+1), and w has nonzero reduction if the primitive class of D_h(J^r)v0 is nonzero modulo p. For all nonspecial grades here m+r<p and 2r+1<p. Thus lambda is a unit and binom(p,2r+1) has valuation one. After dividing by p, (P_j/p)v0 has nonzero E-component mod p while Q_jv0 is in the longest string. This proves independence.

The primitive-class calculations of the subthreshold proof hold in characteristic p=d+1 too. Their symmetric polynomial coefficient factors are <=d and the top-hook proof uses only injectivity of raising below the midpoint in smaller exterior spaces of maximum rank <p. Of the five exceptional primitive-test ranks there, (m,h)=(8,3) is not a prime boundary. For the other four the exact integer gcd of 2-by-2 minors of (P_j,Q_j) is:

| m | h | j | p | gcd |
|---:|---:|---:|---:|---:|
| 7 | 3 | 6 | 13 | 26754 |
| 9 | 3 | 8 | 19 | 191862 |
| 8 | 4 | 6 | 17 | 565488 |
| 8 | 4 | 8 | 17 | 14688 |

Each has p-adic valuation precisely one (certificate). The gcd for (P_j/p,Q_j) is the displayed gcd divided by p, hence a unit. Finally for (h,k)=(3,4), j=7, r=6, d=12, m+r=p=13. The primitive class is nonzero by the degree-6 two-monomial calculation of the triple theorem. The same projection formula has binom(13,13)=1 and lambda a unit, so P_7 itself is nonzero mod p. The ordinary grade equation mod p determines c_7 from earlier c_i, because all f_i for i<=7 vanish modulo p. This settles the last grade without dividing it by p.

## 5. Normalized disjoint entries for h=2

Now p=2m-3, m>=5. In every grade the entries of D_2(M)^p between two disjoint two-index sets are divisible coefficientwise by p, since its characteristic-p reduction D_2(M^p) changes one index only. The same normalized triangular equations thus hold on those entries only, with P_j/p interpreted entrywise. For m<=13 use the finite lift census below. Assume m>=14 (p>=29).

Put t=m-j (integer threshold, not the AP parameter), N=p-j+1=m+t-2. Consider entries from {0,1} to {c,d} with 2<=c<d<=m-1 and c+d=N. Set H(x)=(-1)^(x-1)*(2x-1)/(x(x-1)). Their normalized P and ordinary Q entries mod p are

    P(c,d) = [d>=t] H(c) - [c>=t] H(d),
    Q(c,d) = (N-1)! (d-c)/(c! d!).

These formulas follow by expanding D_2(M)^p(e_0 wedge e_1) as sum_u binom(p,u) M^u e_0 wedge M^(p-u)e_1. In its part linear in c_j one slot wraps once from m-1 to m-j, the other shifts normally. A wrap ending at x is possible exactly when x>=t; the disjoint target means the normal shift is positive. The normalized binomial binom(p,s)/p is (-1)^(s-1)/s mod p for 1<=s<p. The two assignments of target indices with opposite wedge signs contribute H(c) if d>=t and -H(d) if c>=t. The Q formula is binom(N-1,c)-binom(N-1,d). All Q factors are units.

For j=2 a disjoint Q entry is nonzero (c=m-3,d=m-1), fixing b_2. For j>=7 there are at least three consecutive admissible c-values with c>=max(2,t), c<d=N-c. For t>=2 their number is floor((j-1)/2)>=3; for t=0,1 use m>=14. For these entries P=H(c)-H(d). The ratio P/Q, apart from the common unit (N-1)! inverse, equals

    (-1)^(c-1)(c-2)!(d-2)!(2cd-N+1)                    (N even),
    (-1)^(c-1)(c-2)!(d-2)!(N-1)(2cd-N)/(d-c)           (N odd).

If the ratio at (c,d) equals that at (c+1,d-1), cross multiplication gives, respectively,

    2c^2-2(N-1)c+N-1 = 0,
    2c^2-2(N-1)c+N   = 0

mod p. The cancelled factors are N-1 in the even case and (N-2)(d-c-1) in the odd case, units for consecutive admissible entries. If three consecutive entries had equal ratios, c,c+1 would be the distinct roots of the same quadratic, with sum N-1 mod p. Then N-2c-2=0 mod p, impossible because the third entry is valid and 0<N-2c-2<p. So two ratios differ and P_j/p,Q_j are independent on the disjoint entries.

For j=3,4,5,6 compare targets (t-1,m-1) and (t,m-2), valid since m>=14. Their Q ratio (second over first) is (j-2)(m-1)/(jt). The P entries divided by their common sign (-1)^(t-2) are

    P0=(2t-3)/((t-1)*(t-2)),
    P1=-(2t-1)/(t*(t-1))-(-1)^(j-1)*(2m-5)/((m-2)*(m-3)).

Using m=3/2 mod p gives P0*(Q1/Q0)-P1 equal to -128/35, 128/63, -2176/693, 2944/1287 respectively. Their numerators and denominators have all prime factors <=23, so they are nonzero mod p>=29. This gives independence at all remaining j. The normalized induction determines all c_j mod p for m>=14.

For p=7,11,13,17,19,23, m=(p+3)/2, enumerate projected m-subsets of F_p up to affine transformation. Normalize to contain zero and mark each affine orbit among sets containing zero. For integer representatives a_i in [0,p-1], a lift is a_i+p*t_i. Every projected pair collision a_i+a_j=a_u+a_v mod p with i!=j,u!=v imposes the exact linear equation

    t_i+t_j-t_u-t_v = (a_u+a_v-a_i-a_j)/p mod p.

Group pairs by sum residue and equate every pair in a group with one representative. These equations are necessary and sufficient for all restricted collisions to lift, tested by Gaussian elimination over F_p. Affine maps of F_p lift to affine maps mod p^2, so orbit reduction preserves solvability. The certificate gives

| p | 7 | 11 | 13 | 17 | 19 | 23 |
|---:|---:|---:|---:|---:|---:|---:|
| affine orbits | 1 | 4 | 10 | 75 | 228 | 2282 |
| liftable orbits | 1 | 1 | 1 | 1 | 1 | 1 |

Every liftable orbit is the AP orbit, which indeed has a lift. This settles the remaining pair cases.

## 6. Conclusion

In all cyclic p-power cases of order >p the projected set is an AP; injectivity on restricted sums lifts the gap equalities to A. Conversely APs have at most p restricted sums (integer index sums form the full interval of length d+1=p), and subsets in order-p cosets have restricted sums in an order-p coset. The direct bound ensures equality.

For strict saturation p(G)<d+1 and m<=p(G), Agent131's proof applies to infinite groups by taking finitely generated K=<A-translation>: a free summand admits a nonconstant prime quotient q>p(G), contradicting the weighted quotient lower bound as in that proof. Thus K is finite and the finite argument finishes. Combining the three regimes gives the full natural-domain equality classification.

Review targets: coefficientwise divisibility before p-adic specialization, string splitting over Z_(p), normalized two-slot ratios, finite lift census and prime-rank valuations. Analytical proof with finite exact certificates, not fully Lean-formalized. External priority not independently cleared.

## 7. Beyond the original size range m<=p(G)

In fact if m>p(G)=p and 1<=h<=m-1, equality |Sigma_h(A)|=p is impossible. The cases h=1,m-1 are immediate. For p=2,3 and 2<=h<=m-2, choose any four distinct points and fix h-2 additional points outside them. Their restricted pair sums inject into Sigma_h(A). For p=2 there are at least three sums by fixing one of the four points. For p=3 there is no 2-torsion, so at most one of the three complementary pair equalities can hold and there are at least five sums. Both exceed p.

For p>=5 and h,k>=2, choose an integer r with 2<=r<=p-2 and 0<=h-r<=m-p; such an r exists since h<=m-2 and m>p. Every p-element subset C of A, with h-r fixed points outside it, has |Sigma_r(C)|<=p. The direct bound gives equality since r(p-r)+1>=2p-3>p. Agent131's strict saturated inverse theorem places every such C in an order-p coset. Fix one C and replace one point by any outside point. The two p-sets share p-1>=2 points, so their order-p cosets coincide (distinct order-p cosets intersect in at most one point). Hence A lies in that same order-p coset, contradicting m>p.

Thus the full equality classification for min(p(G),h(m-h)+1) is now covered for all finite A: h=0,m are trivial, h=1,m-1 attain the bound precisely when m<=p(G), and the remaining h follow from the three regimes and this exclusion. The proof of the strict regime remains Agent131's companion proof, with external priority caveat.

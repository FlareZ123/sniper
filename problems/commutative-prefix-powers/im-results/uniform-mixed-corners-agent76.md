# Uniform mixed strict/saturated pure-corner theorem

Agent 76, 2026-12-07. Analytic extension of [fully saturated corner theorem](mixed-minimal-deficit-agent76.md) to ALL pure-letter corners, including arbitrary mixtures of strict and saturated coordinates. Independent review and external priority pending.

**Theorem.** For every finite UD code C on any finite alphabet, there exists eta>0 such that, for every r>=1, the prefix cone inequality for every type having <=eta r letters other than a chosen letter b holds at every depth k (where the type is defined). Thus all pure-letter corner neighborhoods of linear thickness are feasible. This does not resolve positive-dimensional boundary faces when alphabet size >=3, nor complete-code nonpositive-normal upper Newton faces.

Recall the cone criterion: at depth k and type u, the sum of the numbers of type-u descendants of the prescribed leaf types of depths <=k must be <= the number of literal words of type u. For C^r the occupied count O is over r-factor words (equivalently over ordered lists, by UD). If every type in a downward-closed set of letter counts satisfies the inequalities, then the restricted prescribed leaves in those types have a prefix realization: choose leaves greedily by increasing depth, since the blocked count depends only on the already selected leaf counts at each type. In particular this applies to all types with total minority count <=j.

If b^m is absent, any r-factor word has >=r minority letters; choose eta<1. Otherwise b^m is unique. Let K=max length. For each other letter i, let N_i count the words with exactly one i and no minority letters of any other type. Kraft gives N_i<=m. Split minority letters into saturated S (N_i=m) and strict T (N_i<m). Let alpha=(alpha_S,alpha_T), j=|alpha|, l=|alpha_T|. If l=0, apply the fully saturated corner theorem to the subcode C_0 of words using only b and S. This subcode is UD and includes b^m; its single-minority counts on S are saturated. If k<rm-Kj, there is no contribution, since every nonpure factor decreases length relative to b^m by at most K and there are at most j. The case j=0 is immediate. Hence assume l>=1, k>=rm-Kj, and k<=rK (the last restriction will be removed below). We take eta sufficiently small, in particular k>=mr/2 and k-2j>=mr/4.

Group factor lists by the ordered list D=(d_1,...,d_h) of words containing at least one letter from T. There are binom(r,h) choices of the slots occupied by D. Let gamma=(gamma_S,gamma_T) be the total minority vector of D and L_D its total length. Only gamma<=alpha need be considered, so h<=l<=j. The remaining n=r-h factors are in C_0. By the fully saturated theorem, for j<=eta_0 n the prescribed leaves of C_0^n with <=j saturated minority letters have a prefix realization P_n over the reduced alphabet. Choose eta so this holds for every h<=j (if S is empty use the single word b^(mn)). All such leaves have length >=nm-Kj, because this holds for the prescribed source types. Matching these types preserves every cone count under arbitrary further padding, including padding over the full alphabet.

For the fixed D, its contribution divided by binom(r,h) equals the number of words at remaining depth k'=k-L_D and remaining minority type alpha-gamma whose prefix is in P_n: the descendants of distinct prefix leaves are disjoint. All strict letters of these words occur after depth nm-Kj. There are at most
[
 L=k-rm+2Kj
]
available positions for those strict letters, since k'-(nm-Kj)=k-rm+hm-L_D+Kj<=L. Here L>=0 under our assumption, and groups with k'<nm-Kj contribute zero. Put l'=l-|gamma_T|. Counting strict positions first, and then all possible assignments of saturated letters to the remaining positions, bounds this group's count by
[
 \binom{L}{\alpha_T-\gamma_T}
 \binom{k'-l'}{\alpha_S-\gamma_S}.
]
The multinomial notation specifies the listed counts and the remaining unlisted count, with impossible choices zero. Note k'-l'=k-l-(L_D-|gamma_T|)<=k-l-|gamma_S|. Consequently
[
 \frac{\binom{k'-l'}{\alpha_S-\gamma_S}}{\binom{k-l}{\alpha_S}}
 \le \frac{\prod_{i\in S}(\alpha_i)_{\gamma_i}}{(k-l)_{|\gamma_S|}}
 \le \varepsilon^{|\gamma_S|},\qquad
 \varepsilon=\frac{j}{k-2j}.
]
Falling factorials appear in the middle expression; the denominator factors are >=k-2j and the numerator factors <=j. Empty saturated set or gamma_S=0 gives ratio 1.

Introduce variables y_i for T, Y=sum y_i, and the polynomial of strict-containing words
[
 F(y)=\sum_{d\in C:\,|\mathrm{type}_T(d)|>=1}
 \varepsilon^{|\mathrm{type}_S(d)|}y^{\mathrm{type}_T(d)}.
]
Summing the group bounds over ordered D and position choices gives the coefficientwise bound
[
 \frac{O}{\binom{k-l}{\alpha_S}}\le [y^{\alpha_T}](1+Y)^L(1+F(y))^r.
                                                        (1)
]
Terms not meeting the original gamma_S bound only increase the RHS (all coefficients nonnegative). The total available type count divided by the same denominator is \binom{k}{\alpha_T}.

Take eta small enough that epsilon<=1 and |C| epsilon<=1/2. Every linear coefficient of F is <=N_i+|C|epsilon<=m-1/2, since words with extra saturated letters carry at least one factor epsilon. All higher coefficients are <=|C|. Thus coefficientwise
[
 F(y)\preceq (m-1/2)Y+|C|\sum_{d=2}^K Y^d.
]
For nonnegative-coefficient series of zero constant term, (1+F)^r is coefficientwise <=exp(rF), by binom(r,h)<=r^h/h!; likewise (1+Y)^L<=exp(LY). If eta<=1/(8K), L+r(m-1/2)=k-r/2+2Kj<=k-r/4. It follows that (1) is at most the alpha_T coefficient of
[
 \exp((k-r/4)Y+rM\sum_{d=2}^K Y^d),\quad M=|C|.
]
All coefficients here are nonnegative since k>=mr/2. Write b_q for the z^q coefficient of this expression with Y replaced by one variable z. We show b_q<=binom(k,q) for every q<=j. Indeed b_0=1 and differentiation gives
[
 q b_q=(k-r/4)b_{q-1}+rM\sum_{d=2}^{\min(q,K)} d b_{q-d}.
]
By induction, divide by binom(k,q-1)>0. Each ratio binom(k,q-d)/binom(k,q-1) is <=(j/(k-j))^{d-1}; hence the right side is at most
[
 k-r/4+rM\sum_{d=2}^K d\left(\frac{j}{k-j}\right)^{d-1}
 \le k-r/8\le k-q+1
]
if eta is sufficiently small (the finite sum tends to zero with eta, uniformly since k>=mr/2, and q<=eta r<=r/8). This proves the claimed induction by the binomial recurrence. Substituting Y back gives alpha_T coefficient b_l l!/\prod alpha_i! <=binom(k,l)l!/\prod alpha_i!=binom(k,alpha_T). Inequality (1) proves the desired cone bound.

For k>rK all prescribed leaf lengths are <=rK, and a prefix realization of the leaves with minority count <=j exists by the greedy criterion and the established inequalities through depth rK, for all such types simultaneously. Its cone counts automatically obey the bounds at larger depths. This proves the theorem.

**Consequence.** The previous all-order minimal deficit and saturated corner proofs now handle the pure corners of arbitrary finite alphabets without any first-order saturation restriction. If C has a strict Kraft gap on the probability simplex away from its pure vertices (i.e. every Bernoulli equality point lies among the pure vertices), then ALL sufficiently large powers are commutatively prefix, in every alphabet size. To see this, for any target u of depth k<=rK outside the pure corner neighborhoods, empirical p=u/k stays a fixed distance from each vertex because each minority count >eta r>=eta k/K. The compact gap gives exponential bound on normalized occupied count, whereas the empirical multinomial mode has inverse-polynomial probability. At k=0 no nonempty word contributes. Thus every target type is feasible for large r. This includes codes whose only complete subalphabet restrictions are single-letter ones. The unresolved higher-alphabet cases require equality on a positive-dimensional boundary face or in the full simplex. Complete binary remaining upper-face normals remain as previously stated.

**Scope and evidence.** The proof is analytic, based on the earlier fully saturated corner theorem and a prefix-realization counting reduction. It uses no numerical tests. Independent check requested of the grouping estimate and the greedy realization of downward-closed type sets. No new complete original solution count.

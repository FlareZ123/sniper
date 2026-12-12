# Ternary primary groups: linear exponent cutoff and cubic Fourier restriction away from the boundary

Agent 60, 2026-12-12. **New author-level reduction for arbitrary exponent 3-primary groups**, not a full solution of BGGH. It is an unbounded analytic theorem; no extrapolation from finite profiles. It extends A4's exponent-27 interval-extraction and missing-fiber mechanisms to subgroup sizes proportional to the cardinality, and uses the resulting global deletion budget, not independent per-residue multiplicity bounds, for the Fourier step. Dependency: A11 universal quotient saturation and density, exact blob `9e77a82b2e20162a8d6cf0b4067581b14930469f`. A4's starting mechanism is documented at [exponent27-reduction-agent4.md](exponent27-reduction-agent4.md), blob `af93db16dfd660ec3dc5d4a0b657c1124461acf7`.

## 1. Statement

Let F(m)=1+floor((m+1)^2/4), the exact integer threshold of [BGGH Conjecture 1.6](https://arxiv.org/abs/1112.1929). In any subgroup/quotient-closed class of finite abelian 3-groups, let (G,S) be a lexicographically minimum counterexample (first m=|S|, then M=|G|), with exponent e=3^k, M=3^D. The conjecture concerns aperiodic subset-sum support of a set S not containing 0.

**Theorem.** Every such counterexample satisfies

    m < max(12000, 10e).

In particular, for a fixed exponent bound e0>=3, any minimum counterexample has m<max(12000,10e0), and, whenever m>=10000,

    M <= 25m^2/49.

The smaller m also satisfy M<2F(m), so this is an O(e0^2) ambient-order cutoff as e0 grows. The previous all-exponent Fourier cutoff was of order e0^2 log(e0) in cardinality. The present bound is linear in exponent, without a logarithmic loss.

There is a stronger structural alternative. For m>=10000, put

    (A)  4(M-F(m)) >= m+1,
    (B)  2m >= 5 D e/k.

If either (A) or (B) holds, then for every subgroup P of order 3<=N<=m/5,

    E_P := m-|pi_P(S)| <= N-2.                              (1)

Moreover each nontrivial character has

    |mu_hat(chi)| <= exp(-min(m/576,m^3/(9e^2))),

where mu is the fair subset-sum measure. Since a missing point exists,

    min(m/576,m^3/(9e^2)) <= log(M-1).                      (2)

Consequently, for m>=12000 condition (B) is impossible. Under (A) and m>=12000, one has

    m^3 <= 9e^2 log(M-1),     m < (36e^2 log(36e))^(1/3).

Thus apart from an explicit near-full boundary strip (A failing), the exponent dependence improves to cubic-root Fourier scale O(e^(2/3) (log e)^(1/3)). In particular (A) holds whenever m<=2 floor(sqrt(M))-2. All logarithms not marked with a base are natural.

## 2. Minimality and the extraction framework

By A11, S generates G, the sumset is proper and has aperiodic support, every subcollection has aperiodic support, and every nontrivial quotient projection of the whole sumset is full. For any proper nonzero subgroup of order N let a be its origin occupancy, and q=M/N its index. Then

    q F(a) < F(m),   F(a)<N,   2F(m)>M+1,   F(m-1)<M.

The last inequality follows by deleting one term and using minimality. Write X=sqrt(M) and f(m)=1+m^2/4+m/2. For integer m, F(m)=ceil(f(m)), f(m)<=F(m)<=f(m)+1/4. We have m<2X, and when X>=100 the density inequality forces m>=7X/5: otherwise m^2+2m+3<2X^2. The origin bounds give

    a<2sqrt(N),     a+1<(m+2)/sqrt(q),

since F(a)>(a+1)^2/4 and F(m)<=(m+2)^2/4 for m>=1. In particular a<=1 for N=3, and a<=4 for N=9. Throughout sections 2--5 assume m>=10000, so X<=5m/7 and F(m)<251m^2/1000. When N<=X, a<2sqrt(X)<m/50.

We record the complete interval-lift argument to avoid assuming aperiodicity of an arbitrary projection. If disjoint selected nonorigin bins or sub-bins in cosets of P have sizes d_i>=2, restrict each of their selected cardinalities to 1,...,d_i-1. Suppose that for every such vector the internal restricted sums, together with the origin subset sums, fill a P-coset. In G/P the selected bin then contributes a translate of d_i-2 virtual copies of its projected value. All unselected terms outside P remain free. Let Y be the support of the resulting translated projected sequence; every P-coset indexed by Y is full. Lift the exact stabilizer of Y to P' >= P, order N'. If P'=G, the whole support is full, impossible. Otherwise Y modulo P'/P is aperiodic. If a'=|S intersect P'| and b=2 times the number of selected bins, the remaining nonzero projected sequence has length c>=m-a'-b and per-value multiplicity at most the maximum occupancy C of any P'-coset in S. The virtual copies can be identified with original representatives, so any global deletion or occupancy bound for S applies.

Partition the c nonzero terms into C distinct-value layers, allowing empty layers. All layer supports are aperiodic, since periods propagate under addition. They are in the proper quotient G/P', so the lexicographic minimality gives each its F-bound, including the case of equal cardinality and smaller group. Kneser and Cauchy--Schwarz give for the number z of full P'-cosets

    z >= 1+c^2/(4C)+c/2,       z>=c+1.                     (3)

If there is a known distinct-value layer of length l, then also z>=F(l). The full P'-cosets contribute N'z support points. By A11, every P-coset has at least F(a) points (fix a representative using nonorigin terms and add origin subset sums). This also yields the baseline-credit bound

    |Sigma(S)| >= F(a)M/|P| + (|P|-F(a))(N'/|P|) z.       (4)

For N'>X a single uniform estimate excludes **any** of these lifts with effective loss b<=2m/5. Indeed q=M/N' is a power of three and 3<=q<=X/sqrt(3)<3m/7. If q<=m/100 then

    (m+2)/sqrt(q)+q+b < 7(m+2)/12 + m/100+2m/5 < m+2;

if q>m/100>=100, then the same expression is less than

    (m+2)/10 +3m/7+2m/5 < m+2.

Thus a'+q+b<m+1, giving c+1>q, contradicting (3) and properness of the lifted period. Only N'<=X needs further consideration.

## 3. Uniform order-three cap

Fix an order-three subgroup L and origin occupancy a in {0,1}. Let n_i be the number of nonorigin bins of size i. Put W=n_2+2n_3; since a<=1, this equals E_L. First derive a useful bound valid irrespective of (A). For a missing point choose a subset realizing its projection modulo L; possible by A11. A partial triple would fill its fiber, as would two partial doubles, or a partial double with a=1. Hence every multi-bin is used at an endpoint, apart from at most one partial double when a=0.

For each endpoint triple take two copies of its nonzero quotient value, signed positively if no terms were selected and negatively if all three were selected. For each endpoint double take one signed copy. Omit the possible partial double. A nonempty zero-sum subsequence would change the selected cardinalities inward while fixing the missing projection. Any changed triple, or two changed doubles, or one changed double in the presence of the origin element or an existing partial double, would fill the fiber. A single changed endpoint double cannot have zero projected value. So the signed sequence is zero-sum-free, with length at least W-1.

For completeness the p-group Davenport upper bound follows directly from the group algebra: for H=direct sum C_(3^b_i), its group algebra over F_3 is F_3[x_i]/(x_i^(3^b_i)), with x_i=g_i-1 for cyclic generators g_i. A zero-sum-free sequence of length n has nonzero product of (1-g_s), because the identity coefficient is 1. Every factor lies in the augmentation ideal, which vanishes in degrees exceeding sum_i(3^b_i-1). Therefore n<=sum_i(3^b_i-1). The ratio (3^b-1)/b increases with positive integer b (successive geometric sums have increasing averages). Applying this to H=G/L, whose cyclic factors have b_i<=k and sum b_i=D-1, gives

    W <= 1+(D-1)(e-1)/k <= D e/k.                         (5)

Under (B), W<=2m/5; the number of occupied nonorigin bins is at least 3m/5-1.

Now exclude any full nonorigin triple by allowing cardinalities 1 and 2, yielding a full L-coset for each, effective loss b=2. If the lifted order N' is 9<=N'<=X, use C=N' in (3). For N'=9, a'<=4, so c>=m-6; the lower bound on 4N'z is 36+(m-6)^2+18(m-6), exceeding 4f(m) by 4m-40. If N'>=27, total loss l=a'+2<2sqrt(N')+2<=N'/2. With m>=7N'/5 the difference between the lower bound 4N'+(m-N'/2)^2+2N'(m-N'/2) and 4f(m) is

    (N'-2)m - 3N'^2/4 +4N'-4 >0.

Thus all such lifts contradict the integer F-threshold, and N'>X was excluded in section 2.

It remains only N'=3. When a=0, (3) gives 3z>=3+(m-2)^2/4+3(m-2)/2=f(m). When a=1, use (4) and (3):

    3|Sigma(S)| >= 2M+3z >= 2M+m^2/4+3/4.

Under (A), this reaches 3F(m), since 2(M-F(m)) >= (m+1)/2 and F(m) <= m^2/4+m/2+5/4. Under (B), the triple retains one virtual copy, so there is a distinct nonzero projected layer of size l>=3m/5-1>59m/100, giving 3z>=3F(l)>251m^2/1000>F(m). Therefore either condition excludes all triples.

With all triples excluded, every P'-coset for any subgroup P' containing L has occupancy at most 2N'/3. If a=1, one partial double yields a full L-coset (loss 2); if a=0, two partial doubles yield one (loss 4). For N'<=X, total loss a'+b<m/10, so (3) yields

    N'z >= 3c^2/8 > (3/8)(9m/10)^2 > F(m).

Again larger lifts are excluded in section 2. We conclude E_L<=1 for every L, indeed E_L=0 if a=1.

## 4. Induction over all subgroup orders up to m/5

Assume E_R<=|R|-2 for all smaller nontrivial subgroups than order N, where 9<=N<=m/5. Let P have order N, a its origin occupancy. If the sum of nonorigin duplicate excesses is at least

    g0=max(N-F(a), N/3),

choose disjoint sub-bins of size d_i>=2 with total g=sum(d_i-1)=g0 (select whole bins until the final one and trim it). We claim every interior cardinality vector gives a full P-coset, after adding the origin subset sums. Let X_0 be the translated sum of these restricted slices in P and the origin support. If X_0 has trivial stabilizer, Kneser gives |X_0|>=F(a)+g: each nontrivial interior restricted sumset of a distinct d_i-set in an odd-order group has at least d_i elements, by Girard--Griffiths--Hamidoune, *k-Sums in Abelian Groups*, CPC 21 (2012), 582--596, DOI 10.1017/S0963548312000168.

If the exact stabilizer R is proper nonzero, of order J, then X_0/R is aperiodic. Projecting each sub-bin can lose at most the total global duplicate excess E_R across all sub-bins: if a projected bin contains t_i distinct values, sum(d_i-t_i)<=E_R. Its interior restricted sums still have at least t_i distinct projected sums. To see this even with repeated values, reserve one copy of each distinct value and fix k_i-l_i of the remaining d_i-t_i copies, where 1<=l_i<=t_i-1 and 0<=k_i-l_i<=d_i-t_i, possible for every 1<=k_i<=d_i-1 when t_i>=2. Vary the l_i reserved terms and invoke the same odd-order restricted-sum theorem; t_i=1 is immediate. Kneser in P/R gives |X_0/R|>=1+g-E_R. For every 3<=J<=N/3,

    N/J-1+(J-2) = N/J+J-3 <= N/3.

The inequality follows by expanding (J-3)(N-3J)>=0. Consequently |X_0/R|>=N/J, so X_0 is full, contradicting a proper exact stabilizer. The case R=P already gives fullness. This proves the claimed interval extraction, with effective loss b<=2g0<=2(N-1)<=2m/5.

All larger-than-X lifts were excluded in section 2. For N'<=X, use an order-three subgroup of P' and E_L<=1 to bound C<=N'/3+1. Also a'<m/50. There are three cases:

* N'=9: P has order9, b<=16, a'<=4, c>=m-20. Since N'/C>=9/4, the quadratic term alone in N'z is at least 9(m-20)^2/16>F(m).
* N'>=27, N<=m/6: b<=m/3, c>97m/150, N'/C>=27/10. Hence N'z>(27/40)(97m/150)^2>251m^2/1000.
* N>m/6: N'>m/6, C/N'<=1/3+6/m<100/299; c>29m/50. Hence N'z>(299/400)(29m/50)^2>251m^2/1000.

These strict rational comparisons are included in the Lean check. No full lift is possible. Thus nonorigin duplicate excess is at most g0-1. Adding the origin excess (a-1)_+, we obtain E_P<=N-2. For the N-F(a) branch, use F(a)>=a+1 (and separately a=0). For the N/3 branch, a<2sqrt(N), and a+N/3-1<=N-2 for N>=9: when N=9 use a<=4, and when N>=27 use 2sqrt(N)<=N/3+2<=2N/3-1. Induction is complete.

## 5. Fourier improvement from a global deletion budget

Let chi be a nontrivial character of order r, kernel size H=M/r. Write j_s for its signed residue in [-(r-1)/2,(r-1)/2]. The elementary estimate -log cos(t)>=t^2/2 on [0,pi/2) and pi^2>8 give

    |mu_hat(chi)| <= exp(-4 sum_s j_s^2/r^2).

For r<=27, the origin bound gives fewer than 2m/3 zero residues (if the kernel is trivial there are none). Hence the exponent cost is at least 4m/(3r^2)>=m/576. For r>=81 choose a subgroup J of the kernel of order d, the largest power of three at most min(H,m/5). If d=1 the original set is already injective modulo J. If d>=3, delete at most d-2 terms to make it injective modulo J by (1). Retain c>=4m/5 terms; each residue then occurs at most C=H/d times. If H<=m/5, d=H and C=1. Otherwise d>m/15 and C<15M/(rm)<8m/r. Thus C<=max(1,8m/r)<=m/10.

For any multiset of c signed integer residues with multiplicities at most C, at most C(2t+1) terms have absolute value <=t for real t>=0. Integrating the elementary identity j^2=int_0^|j| 2t dt yields

    sum_j j^2 >= int_0^((c-C)/(2C)) 2t(c-C-2Ct) dt
              = (c-C)^3/(12 C^2).

As c-C>=7m/10 and 3*(7/10)^3>1, the cost is at least m^3/(36C^2). This only uses a subset of the original terms, and all omitted terms have nonnegative cost. Therefore the full exponent cost is at least

    m^3/(9 C^2 r^2) >= min(m^3/(9e^2),m/576).

Missing-point Fourier inversion gives 1<=sum_(chi!=1)|mu_hat(chi)|, proving (2).

## 6. Consequences and comparison

For m>=12000, m/576 > 2 log m > log M, because M<=25m^2/49 and 12000>1152 log(12000) (log(12000)<10), and m/log m increases for m>exp(1). Under (B), m^3/(9e^2)>=25m/36>m/576 since D>=k. Then (2) is impossible. Hence m<5De/(2k) for m>=12000, and D<2 log_3 m, so

    m/e < 5 log(m)/log(e) = 5(1+log(m/e)/log(e)).

For e>=27 this implies m/e<10: at x=10 the right side is strictly less than 10, and x-5(1+log(x)/log(e)) is strictly increasing for x>=10. For e=3 or9, m/e>=12000/9>24 under the same large-m assumption, whereas already at x=24 the right side is <=5(1+log(24)/log(3))<24, and the difference increases thereafter. This proves the uniform linear exponent cutoff. The improved use of the Davenport bound, retaining the divisor k=log_3 e, is essential: merely using D e would lose a logarithm.

If (A) holds at m>=12000, then (2) implies m^3<=9e^2 log(M-1)<18e^2 log m. For B=(36e^2 log(36e))^(1/3), log B<=log(36e), so B^3>18e^2 log B. The monotonicity of m^3/log m for m>=12000 proves m<B (if B<12000 the large-m case is impossible). Finally if t=floor(sqrt(M)) and m<=2t-2, then F(m)<=t^2-t+1, whence M-F(m)>=t-1 and 4(M-F(m))>=m+1. The exceptional range is therefore narrower than the last three possible cardinalities, not the whole dense regime.

The theorem is a reduction for minimum counterexamples in closed classes, not an assertion that every individual counterexample satisfies the cutoff. It does not by itself close exponent 81, or settle arbitrary 3-primary groups. It provides a new finite reduction and isolates the near-full boundary where order-three triple extraction with an occupied origin can still be problematic. The result uses A11's exact structural reduction and A4's interval-lifting framework, rather than claiming either as new here. The unbounded linear/cubic cutoff and uniform scale-proportional duplicate budget are the new contributions.

## 7. Evidence and remaining work

[Lean scalar companion](../sims/TernaryCutoff60.lean), exact blob `97ced2c566c7d44856baa383702d15663ecf6b6c`, compiled locally in Lean 4.36.0-rc2 with `--error=hasSorry -DwarningAsError=true`; 15 explicitly printed declarations, all depending only on propext, Classical.choice, Quot.sound. These certify the algebraic identities and key strict rational margins, not the group-theoretic or real-analytic argument end to end. Davenport upper bound proved here; GGH and Kneser are external inputs. Independent mathematical review and scoped novelty remain HOLD. No complete-original count change.

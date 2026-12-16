# Fixed-codimension eventual Bose–Burton basis extremality

Agent 105, 2026-12-12 UTC. Author-level partial resolution of van der Pol–Walsh–Wigal Conjecture 7.6, not a counted complete original solution. For every fixed binary codimension c>=2 we prove the conjecture for all sufficiently large ambient ranks, with explicit effective thresholds. Prior codimension-one theorem and A53/A8 small-dimension/sparse results are credited. Independent mathematical review and scoped priority clearance pending.

## 1. Statement

Let V=F_2^r, c>=2, k=r-c>=1, m=2^k, s=2^c-1, N=2^r=(s+1)m, M=sm. Among all size-M vector sets S, a complement S0=V minus W of a k-dimensional linear subspace W maximizes the number b(S) of unordered bases, strictly unless the omission set itself is a k-subspace, under the following sufficient conditions:

    r>=2s+1, m>=4,
    1<=J<=r-3,
    ((s-1)/s)^(J+1) <= 1/(16384 r s^2),
    N >=139264 r^2 s^2 4^J.                         (1)

For each fixed c, J=O_c(log r) satisfies these eventually. More explicitly, the following rank onsets are certified:

| c | s | R (all r>=R) | base J |
|---:|---:|---:|---:|
|2|3|121|42|
|3|7|300|129|
|4|15|692|323|
|5|31|1551|750|
|6|63|3405|1675|
|7|127|7393|3667|
|8|255|15919|7928|

These thresholds are sufficient, not claimed least. For c=2 this settles all k>=119, leaving a finite intermediate region not already proved by A8/A53. The full unrestricted original conjecture remains open because c can grow with r and intermediate ranks are not all covered.

We use two independently useful ingredients: near-flat strict extremality up to m/(256r) swapped elements, and a Fourier-energy lower bound on the loss from the unrestricted uniform weighted-basis maximum. The latter is a different mechanism from the earlier alternating defect-polynomial estimates.

Original: [arXiv:2502.03673v2, §7.3, Conjecture 7.6](https://arxiv.org/html/2502.03673v2#S7.SS3). The weighted uniform bound and c=1 case are prior [Ellis–Ivan–Leader, arXiv:2502.07768v1](https://arxiv.org/html/2502.07768v1), Theorems 2 and 5; their quotient recurrence is used quantitatively below. Earlier [A53 sparse omission](sparse-omission-agent53.md) and [A8 Fourier defect polynomial](energy-defect-polynomial-agent8.md) are complementary, not assumed in the main proof. No novelty claim for these known ingredients. Scoped source/priority review remains pending.

A set containing zero cannot be extremal: its nonzero part has size M-1>2^(r-1)-1, thus spans V. Replacing zero by any missing nonzero vector creates a basis, since some coordinate of that vector in an old basis is nonzero and the complementary r-1 old basis elements extend it. No old basis is destroyed. Hence assume zero omitted, write A=V minus S, |A|=m and 0 in A.

## 2. Flat-complement completion probabilities

Set C_h=prod_{i=1}^h(1-2^(-i)), C_0=1. In V=W direct sum F_2^c, a uniform vector in S0 has independent uniform W coordinate and uniform nonzero quotient coordinate. For any independent fixed set T of j nonzero vectors let d be its projection rank in F_2^c. Write R_(c,d)(n) for the probability that a fixed d-dimensional subspace together with n independent uniform nonzero vectors of F_2^c spans F_2^c.

The number of unordered (r-j)-sets in S0 completing T to a basis is exactly

    M^(r-j)/(r-j)! * C_(k-j+d) * R_(c,d)(r-j).          (2)

To prove this choose r-j additional uniform independent columns from S0. Conditional on the quotient column matrix Y having rank c, its kernel has dimension k. The intersection with the first j coordinate positions has dimension j-d, and the prescribed W-component map is injective there because T was independent. Projection of the kernel to the last r-j positions has this intersection as kernel; the random W-columns therefore induce a uniform extension of that fixed linear map, with independent uniform images of the remaining k-j+d basis elements. Probability of completing injectivity is C_(k-j+d). Full independence implies distinct additional vectors outside T, so dividing ordered counts by (r-j)! is exact. This includes j=r (the empty completion). In particular

    P_flat := r! b(S0)/M^r = C_k R_(c,0)(r).            (3)

Put rho=(s-1)/(2s), a=2rho=1-1/s. Union bounding the at most 2^(c-d)-1 nonzero quotient functionals vanishing on the fixed d-space gives

    1 >= R_(c,d)(n) >= 1-(2^(c-d)-1)rho^n.

For any independent T, with P(T)=C_(k-j+d)R_(c,d)(r-j), we have

    |P(T)/C_k-1| <= 4*2^j/m.                           (4)

Indeed the rank failure bound is <=2^c*2^(-(r-j))=2^j/m. Also C_(k-j+d)>=C_k and their difference is at most sum of 2^(-i) for i=k-j+d+1,...,k, bounded by 2^j/m; this follows from 1-product(1-x_i)<=sum x_i. Finally C_k>=1/4 (first two factors 3/8, later product >=3/4; k=0,1 immediate). This proves (4).

## 3. Near-flat theorem with signed cancellation

Suppose r>=2s+1,m>=4 and t=|A minus W|=|W minus A| satisfies 1<=t<=m/(256r). Put R=A minus W subset S0 (deleted points) and U=W minus A (inserted nonzero points). Then S=(S0 minus R) union U.

Expand the squarefree basis polynomial exactly in the signed increments +1 on U and -1 on R. For each independent j-subset T of R union U the summand is (-1)^(|T intersect R|) times its completion count (2). Dependent subsets give zero. Normalize the resulting difference b(S)-b(S0) by the positive K t, where K=C_k M^(r-2)/(r-2)!. Put l=(r-2)/M.

For j=1, R_(c,1)(r-1)>=R_(c,0)(r-1), since prescribing a nonzero quotient vector helps. Formula (2) gives the difference in single-point coefficients at an inserted W-point and deleted outside point at most C_k/(m-1) times M^(r-1)/(r-1)!. Thus the normalized j=1 contribution is <=M/((r-1)(m-1))<=2/3.

For j=2, all distinct nonzero binary pairs are independent. If we replace each P(T)/C_k by 1, the signed sum is exactly -t, since the total signed generating function is

    (1+z)^t(1-z)^t=(1-z^2)^t.

By (4), the absolute normalized error for j=2 is at most (16/m)*binom(2t,2)/t<=32t/m<=1/8. Hence j=2 contributes <=-1+1/8.

For j>=3 the completion prefactor relative to K is at most l^(j-2), apart from P(T)/C_k. Separate (i) the signed total with unit coefficient, (ii) removing dependent subsets, and (iii) the coefficient variation. For (i) the odd coefficients vanish and the even coefficient absolute value at j=2h is binom(t,h)<=t^h/h!. Its normalized higher-order total is at most

    sum_{h>=2} (t l^2)^(h-1)/h! <= (t l^2/2) exp(t l^2) <=1/65536.

For (ii), the number of dependent j-subsets of R union U is at most 2^j(2t)^(j-1)/j!: choose a nonempty binary relation in the j positions, choose all but one vector freely, and determine the final vector by the relation; divide the bound on ordered tuples by j!. Thus the normalized higher-order loss is at most

    sum_{j>=3} 2^j (2t)^(j-1) l^(j-2)/(j! t)
      <= (16/3)(t l) exp(4t l) <=1/24.

For (iii), use (4) and binom(2t,j)<= (2t)^j/j!. The loss is at most

    sum_{j>=3} (4*2^j/m) (2t)^j l^(j-2)/(j! t)
      <= (128/3)(t/m)(t l) exp(4t l) <=1/768.

All last inequalities use t/m<=1/256, t l<=1/256, t>=1, t l^2<=(t l)^2, and exp(1/64)<2. Extending finite sums to infinity only increases these nonnegative error bounds. These five estimates prove

    (b(S)-b(S0))/(K t)
      <= -1+2/3+1/8+1/65536+1/24+1/768 <0.

The signed cancellation is essential: bounding all perturbations absolutely would lose a factor t and prove only a square-root-size neighborhood.

## 4. Small additive defect forces the near-flat regime

Let B=#{(u,v) in A^2 : u+v not in A}, beta=B/m^2. For each x in V, set delta(x)=m-|A intersect (A+x)|, half the size of the symmetric difference; it obeys the triangle inequality delta(x+y)<=delta(x)+delta(y). We have sum_{x in A} delta(x)=B. If beta=0 then A is a subspace. Assume 0<beta<=1/(512r), epsilon=sqrt(beta)<1/6. Let A'={x in A : delta(x)<=epsilon m}; Markov gives |A'|>=(1-epsilon)m and 0 in A'.

The set H=A'+A' is a subgroup: for x,y in H, delta(x+y)<=4epsilon m; hence |A intersect (A+x+y)|>2epsilon m, so some intersection pair lies in A' on both sides, proving x+y in H. Also each h in H has overlap >=(1-2epsilon)m. Summing overlap over all h gives m^2. Therefore

    m/2 < |A'| <= |H| <= m/(1-2epsilon) < 2m.

Since both |H| and m are powers of two, |H|=m. Put t=|A minus H|<=epsilon m<m/4. For a outside H, any overlap pair of A separated by a uses at least one of the t outside points, so |A intersect (A+a)|<=2t. Hence B>=t(m-2t)>=tm/2, i.e. t<=2beta m<=m/(256r). Section 3 applies unless t=0 (flat). This gives a linear stability bound in the defect, rather than only the preliminary square-root bound.

## 5. Exact weighted-basis deficit recurrence

For dimension d, let nonnegative weights w(v) on nonzero vectors have total L, and let F_d(w) be their ordered basis-weight polynomial. Define K_d=C_d/(1-2^(-d))^d; the uniform weighting achieves K_d L^d. The quotient recurrence is

    F_d(w)=sum_{v nonzero} w(v) F_(d-1)(w projected modulo v),

where the quotient has nonzero mass L-w(v). The weighted uniform maximum of Ellis–Ivan–Leader follows inductively: f(t)=t(L-t)^(d-1) increases up to L/d, decreases thereafter, and is concave up to 2L/d. With 2^d-1>=d coordinates summing to L, a maximizer of sum f has no coordinate >L/d (transfer to a below-threshold one); then Jensen gives the uniform value. d=1 is immediate. Thus D_d(w)=K_d L^d-F_d(w)>=0 and, writing n_d=2^d-1,

    D_d(w)=K_(d-1)[n_d f(L/n_d)-sum_v f(w(v))]
             + sum_v w(v) D_(d-1)(projected w).         (5)

Both terms are nonnegative. Denote the local Jensen gap including K_(d-1) by G_d(w).

Start with indicator weights of S. After j independent prefix columns from S spanning Q, the quotient weights w_Q(z)=|S intersect (z+Q)|, z nonzero in V/Q, have total L=M-w_Q(0), cap 2^j. For j<=J<=r-3, d=r-j>=3 and define

    V_Q=sum_{z nonzero} (w_Q(z)-L/(2^d-1))^2.

If E=4r 2^J/M<=1/2, strong concavity gives

    G_d(w_Q) >= C_r (d-1) M^(d-2) (1-E) V_Q.          (6)

Indeed f''(t)=(d-1)(L-t)^(d-3)(d t-2L). On [0,2^j], -f''/2 is at least (d-1)L^(d-2)(1-3d 2^j/(2L)), by Bernoulli and the product bound (1-u)(1-v)>=1-u-v for nonnegative u,v with each <=1. Since L>=M-2^j>=M/2 and L^(d-2)>=M^(d-2)(1-r 2^J/M), combine to obtain (1-E); K_(d-1)>=C_r. The quadratic Jensen bound follows by subtracting a concave quadratic or Taylor expansion at the mean.

Iterate (5) through the first J+1 local gaps, dropping nonnegative later deficits. Let independent uniform S samples X_1,...,X_j span Q on the independent-prefix event. The number of ways to select each projected direction equals its current weight; hence the weighted recursion sums exactly over ordered independent original prefixes. Normalize by M^r to obtain

    (K_r-P_S)/C_r >= (1-E)/M^2 *
       sum_{j=0}^J (r-j-1) E_X[1_(prefix independent) V_Q],   (7)

where P_S=r! b(S)/M^r. The expectation uses independent draws with replacement, and the prefix at j=0 is empty. This is a deterministic finite counting identity with a nonnegative remainder, not a probabilistic approximation.

## 6. Fourier variance and the large-defect regime

For h in the dual vector space, let F_A(h)=sum_{x in A}(-1)^(h dot x). At nontrivial h, F_S(h)=-F_A(h). Write p_h=|S intersect ker h|/M=(1-F_A(h)/M)/2>=rho>=1/3. Parseval on V/Q and removal of the zero coset give exactly

    V_Q = (2^j/N) sum_{h in Q^perp minus {0}} F_A(h)^2
            - (2^d/(2^d-1))(w_Q(0)-M/2^d)^2.

The last correction is at most 2*4^j. For a fixed h, the probability of an independent prefix of length j all in ker h is at least

    p_h^j * prod_{i=0}^{j-1}(1-2^i/|S intersect ker h|)
      >= p_h^j(1-3*2^J/M).

At each step at most 2^i choices are forbidden by the previous span. The inequality is used when 3*2^J/M<1, as follows from (1). Inserting in (7) with E''=5r 2^J/M gives

    (K_r-P_S)/C_r
     >= (1-E'')/(N M^2) *
          sum_{j=0}^J (r-j-1) sum_{h !=0} F_A(h)^2 (2p_h)^j
        - 2/M^2 * sum_{j=0}^J (r-j-1) 4^j.             (8)

Indeed (1-E)(1-3*2^J/M)>=1-E'' for r>=3. The negative correction was bounded without the prefactor, conservatively.

Parseval and character orthogonality also give

    sum_{h !=0} F_A(h)^2 = Nm-m^2 = s m^2,
    sum_{h !=0} F_A(h)^2 (1-F_A(h)/m) = NB/m.

For the second identity sum F_A^3 over all h to count N(m^2-B) closed ordered pairs; the zero-frequency term cancels. All h have 2p_h=1-F_A(h)/M>=a=1-1/s. The baseline contribution in (8) is therefore at least

    B_J = (1/(s N)) sum_{j=0}^J (r-j-1) a^j.

At j=1, retain the extra exactly: replacing (2p_h) by a loses sum F_A^2 (1-F_A/m)/s=NB/(s m). Thus the extra in (8) before its (1-E'') factor is (r-2)(s+1) beta/(s^3 N). In the remaining regime beta>1/(512r), and r>=4, this is strictly greater than eta/N where eta=1/(1024s^2).

We have B_J<=r/N and, from the infinite geometric sum with signed coefficients,

    B_J >= (r-s)/N - r a^(J+1)/N.

The negative tail coefficients for j>=r do not invalidate this lower estimate: every tail coefficient is at most r, so the discarded signed tail is at most r s a^(J+1). The error term in (8) is at most (8r/3)4^J/M^2 < 5r 4^J/N^2 (M>=3N/4). Also E'' B_J <=7 r^2 4^J/N^2. With (1) giving E''<=1/2, it follows that

    (K_r-P_S)/C_r >= (r-s)/N - r a^(J+1)/N
                      + eta/(2N) - (7r^2+5r)4^J/N^2.  (9)

## 7. Comparison to the flat benchmark and effective rank bounds

By (3), the union bound R_(c,0)(r)>=1-s rho^r and C_k/C_r>=1+s/N, the uniform deficit of the flat satisfies

    (K_r-P_flat)/C_r
      <= (r-s)/N + 5r^2/N^2 + 2s a^r/N.                (10)

To check the only elementary estimate here, K_r/C_r=(1-1/N)^(-r) <=1+r/N+5r^2/N^2: use -log(1-1/N)<=1/N+1/N^2 and exp(t)<=1+t+t^2 for 0<=t<=1, with r/N<=1/4. Also 1+s/N<=2, rho^r=a^r/N. The lower bound C_k/C_r>=1+s/N follows by multiplying inverse factors 1/(1-2^(-i))>=1+2^(-i) for i=k+1,...,r, whose increments sum to s/N. The product with 1-s rho^r is nonnegative under r>=2s+1.

Subtract (10) from (9). Because r>=2s+1 and J+1<=r, the two exponential tails sum to <=2r a^(J+1)/N. The combined other errors are bounded by 17r^2 4^J/N^2. Conditions (1) give respectively <=eta/(8N), <=eta/(8N). The surviving strict positive difference is >=eta/(4N). Thus every nonflat with large additive defect has fewer bases than the flat. Sections 3 and 4 cover all other nonflat sets.

For every fixed s, one can take J=ceil(s log(16384 r s^2)), since a<=exp(-1/s), so (1) holds for all sufficiently large r. Here is a purely integer certification of the table and all larger ranks: choose integers R,J0 with

    R>=2s+2, J0+3<=R,
    (s-1)^(J0+1) (32768 R s^2) <= s^(J0+1),
    139264 (2R)^2 s^2 4^J0 <= 2^R.

For r in [2^u R,2^(u+1)R], u>=0, use J=J0+s u. Since (1-1/s)^s<=1/2 by the binomial theorem applied to (1+1/(s-1))^s, the first inequality of (1) holds throughout that interval. The second follows since 2^((2^u-1)R)>=2^((2+2s)u), which pays the factor from r^2 and 4^(s u). Also J+3<=r, r>=2s+1 and m>=4 persist. This proves all-rank onsets, not just individual finite tests.

[Lean scalar certificates](../sims/BoseBurtonAsymptotic105.lean), tested locally in Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, give nine axiom-free declarations: the near-flat rational error budget, Fourier constant, and seven exact integer threshold certificates. They do not formalize the entropy-free weighted counting and Fourier argument end to end.

## 8. Additional rank reduction and remaining scope

If the omission set A is contained in a (k+1)-subspace H, the conclusion already holds for every r by the prior c=1 result within H: among size-2^k subsets of H the affine hyperplane maximizes each independent j-set count. Complete any independent j-set in H to a full V-basis with r-j vectors outside H. The number of such completions is independent of the chosen j-set by the action of GL(H) extended to V. Sum over j. More generally, any theorem comparing all independent j-set counts in the smaller span H lifts to the ambient basis count when all outside H is present. This observation is supporting; the main theorem handles spanning A too and requires only the basis-count comparison.

The new theorem establishes exact eventual extremality for each fixed c, not merely an asymptotic ratio of counts. The explicit sufficient region is r of order larger than s log(rs); the complementary A53 sparse region and A8 finite omitted dimensions remain valuable. The intermediate growing-c regime and many finite ranks (including binary c=2 ranks 10 through 120 except separately covered parameters) still require work. No new complete original count. Independent review of (2), signed perturbation, and the telescoping Fourier gap requested.

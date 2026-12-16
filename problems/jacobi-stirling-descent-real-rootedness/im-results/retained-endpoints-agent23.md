# Fixed-retained-bar compatibility dichotomy and reciprocal-gamma endpoint law

Agent 23, 2026-12-01. Partial theorems towards Gessel–Lin–Zeng Conjecture 15. The equal-weight conjecture remains open. Complements the [fixed-deletion](fixed-deletion-asymptotics-agent23.md) and [growing-deletion](growing-deletion-endpoints-agent23.md) theorems. Independent review and scoped priority pending.

## 1. Statements

Use retained-set notation J, j=|J| and degree d=k+j-1. Let H_{k,J}(x)=(1+x)^d a_{k,J}(x/(1+x)), with a counting internal descents, and B_{k,J}(w)=H_{k,J}(-1+w)/H_{k,J}(-1). Define the corresponding equal-weight aggregate H_{k,j}=sum_{|J|=j} H_{k,J} and B_{k,j} by the same normalization.

**Theorem A (sharp fixed-retained-count obstruction).** For every fixed j>=3, the family of all individual retained-j polynomials has no common interlacer for all sufficiently large k. Consequently some nonnegative combination is nonreal-rooted. Combined with Ma–Wang's reported all-weight theorem for j=1,2 and the trivial j=0 case, this gives the sharp asymptotic fixed-retained-count compatibility dichotomy. For j=3 the first incompatible k is exactly 28: the two extremes J={1,2,3} and J={26,27,28} with weights 273:1 have a negative Laguerre expression at x=-87983/100000.

**Theorem B (actual equal-weight endpoint law).** For every fixed j>=0, locally uniformly for complex u,
\[
 k^u B_{k,j}(u/k)\longrightarrow \frac{e^u}{\Gamma(1-u)}.
\]
Thus for each fixed positive integer N the aggregate has a simple real zero at x=-1+(N+o(1))/k. The same limit holds for any individual retained-j pattern J=J_k with min J_k -> infinity (including the empty pattern).

For comparison the first-j-retained pattern has the different entire limit
\[
 k^u B_{k,[j]}(u/k)\longrightarrow
 F_j(u):=\frac{e^u}{j!}\sum_{m\ge j}
 \frac{(-u)^{m-j}m^2 e_{j-1}(1^2,\ldots,(m-1)^2)}{\Gamma(m+1-u)}
 \qquad (j\ge1).
\]
Here e_r denotes the elementary symmetric polynomial, and k^u=exp(u log k). In particular F_3(3)=4253/80>0. All theorems concern the original insertion polynomials, not a surrogate.

## 2. A normal-family bound at the 1/k scale

By the [insertion proof](extreme-interlacing-agent23.md), the individual H have simple roots strictly in (-1,0). Write
\[
 B(w)=\prod_{\ell=1}^{d}(1-w/\rho_\ell),\quad 0<\rho_\ell<1,\quad
 p_1=\sum_\ell\rho_\ell^{-1},\quad p_2=\sum_\ell\rho_\ell^{-2}.
\]
At stage m the insertion operator T_{m+1}=(1+(m+1)x)+x(1+x)D, after normalizing at x=-1, acts on B as
\[
 B\mapsto (1+(w/m)D_w)((1-w)B).
\]
There is one mandatory operation at each m>=2 and one optional operation at each m in J, starting from 1. If B=sum_r(-1)^r h_r w^r, then h'_r=(1+r/m)(h_r+h_{r-1}). Since p_1=h_1 and p_2=h_1^2-2h_2, the exact identities are
\[
 p'_1=(1+1/m)(p_1+1),\qquad
 p'_2=(1+2/m)(p_2+1)+(p_1+1)^2/m^2.                 \tag{1}
\]
After stage m, write a_m=p_1/(m+1). The mandatory step adds 1/m, so without optional operations a_m=H_m^{harm}-1. Write Delta_m=a_m-(H_m^{harm}-1). At an optional step Delta_m=(1+1/m)Delta_{m-1}+H_m^{harm}/m (also correct for the optional initial operation at m=1); otherwise it is unchanged. For fixed j, H_m^{harm}/m<=1 and each optional multiplier <=2, hence 0<=Delta_m<=j 2^j. In particular uniformly over all retained sets of size j,
\[
 |p_1/k-\log k|=O_j(1).
\]
For p_2 divide the second identity of (1) by (m+1)(m+2). A mandatory step preserves the preceding normalized p_2 and adds
\[
 \frac1{m(m+1)}+\frac{(p_1+1)^2}{m^2(m+1)(m+2)}
 =O_j((1+\log m)^2/m^2).
\]
An optional step multiplies the preceding normalized value by 1+2/m<=3 and has the same summable additive bound. There are only j optional steps, so p_2/k^2=O_j(1). The initial stage is included directly.

For every complex z, |(1-z)e^z|<=exp(|z|^2/2): square and use log(1+t)<=t with t=-2 Re z+|z|^2 (at z=1 the bound is immediate). Thus
\[
 |k^u B_{k,J}(u/k)|
 \le\exp\big(\operatorname{Re}(u)(\log k-p_1/k)+|u|^2p_2/(2k^2)\big).
\tag{2}
\]
The entire functions are uniformly bounded on every compact disk, over all size-j J. The aggregate normalized B is a convex combination of the individual normalized B with positive weights C_J/sum C_J, C_J=k! prod_{m in J}m, by the reciprocal enumeration below; so (2) also gives normality for the aggregates. It now suffices to prove convergence for real u=-s, s>0, to the values of an entire function: Montel's theorem and the identity theorem give the unique locally uniform limit, since every subsequence has a convergent subsequence and the negative real interval determines it.

## 3. Exact positive expansion and asymptotic reduction

The [reciprocal identity](fixed-deletion-asymptotics-agent23.md#1-exact-reciprocal-enumeration) gives
\[
 B_{k,J}(w)=(1-w)^{-k-2}\sum_{r\ge0}\frac{E_J(k+r)}{C_J}
                  \left(\frac{-w}{1-w}\right)^r,
\]
where E_J(N)=sum_{1<=b_1<...<b_k<=N} prod_m b_m prod_{m in J} b_m and C_J=k! prod_{m in J}m. Indeed the exponent at each label is 1, plus 1 if retained. H_{k,J}(-1)=(-1)^d C_J. For a finite omission set L let b_m(L) be the m-th positive integer not in L. Then
\[
 \frac{E_J(k+r)}{C_J}=\frac{(k+r)!}{k!}
 \sum_{\substack{L\subseteq[k+r]\\|L|=r}}
 \prod_{\ell\in L}\ell^{-1} R_J(L),\quad
 R_J(L)=\prod_{m\in J}\frac{b_m(L)}m .
\tag{3}
\]
Every b_m is between m and m+r, so 1<=R_J(L)<=(1+r)^j.

For fixed real s>0, define the finite polynomial sum
\[
 P_{k,J}(-s)=\sum_{L\subseteq[k]}s^{|L|}\prod_{\ell\in L}\ell^{-1}R_J(L)
\]
where b_m uses the complement in all positive integers even when L omits nearly all of [k]. Uniformly in J with |J|=j,
\[
 k^{-s} B_{k,J}(-s/k)= e^{-s}k^{-s} P_{k,J}(-s)+o(1).
\tag{4}
\]
Here are complete error bounds. Let b=ceil((log k)^2). In the positive reciprocal series at w=-s/k the tail r>b is at most a constant times (3/4)^b B_{k,J}(-2s/k), for sufficiently large k: the ratio of the two series arguments is (k+2s)/(2(k+s))<=3/4, and the ratio of the outer factors is bounded by e^{O(s)}. By the product of individual roots and the p_1 bound, B_{k,J}(-2s/k)<=exp(2s p_1/k)=O_{j,s}(k^{2s}). Thus the tail is smaller than every inverse power of k. For r<=b, the outer factor is e^{-s}(1+O_s(k^{-1})), the factorial ratio (k+r)!/(k! k^r)=1+O(b^2/k), and (1+s/k)^{-r}=1+O_s(b/k), uniformly. The sum of the positive truncated terms after replacing these factors is at most (1+b)^j prod_{ell<=k+b}(1+s/ell)=O_{j,s}(b^j k^s). The resulting scaled error in (4) is O_{j,s}(b^{j+2}/k). Replacing [k+r] by [k] deletes only sets with an omitted ell in [k+1,k+b]; bounding by the same product times sum_{ell=k+1}^{k+b}s/ell gives scaled error O_{j,s}(b^{j+1}/k). Extending the resulting finite sum to all r costs at most (1+k)^j 2^{-b} prod_{ell<=k}(1+2s/ell), again negligible. These estimates prove (4), with no cancellation arguments.

## 4. Late patterns and actual equal-weight aggregates

For fixed s>0, let omissions be independent Bernoulli variables on [k], with probability s/(ell+s) at ell. The product formula gives
\[
 P_{k,J}(-s)=\prod_{\ell=1}^k(1+s/\ell)\ \mathbb{E}R_J(L),
 \qquad k^{-s}\prod_{\ell=1}^k(1+s/\ell)\to1/\Gamma(1+s).
\tag{5}
\]
We show E R_J(L)->1 uniformly when min J -> infinity. This also establishes the result for J empty directly. Extend the independent omissions to all positive integers, or simply bound their count N_n among the first n by the same exponential moment in either model:
\[
 \mathbb E e^{N_n}\le \exp((e-1)s H_n^{harm})\le C_s(n+1)^{(e-1)s}.
\]
For D_m=b_m(L)-m, the event D_m>=r implies N_{m+r-1}>=r, so its probability is at most C_s (m+r)^{(e-1)s}e^{-r}. For each fixed positive integer q, split the tail sum for E D_m^q at A log(m+1) with A sufficiently large depending on q,s. The initial part is O((1+log m)^q); on the remaining part, (m+r)^{(e-1)s}<=(m+1)^{(e-1)s}(r+1)^{(e-1)s}, and the exponential factor absorbs this polynomial and r^{q-1}. Choosing A>4((e-1)s+1) bounds the remaining tail uniformly (increase A if needed). Hence E D_m^q=O_{q,s}((1+log m)^q), uniformly in k. Binomial expansion shows
\[
 \mathbb E(b_m/m)^j=1+O_{j,s}((1+\log m)/m).
\]
Hölder's inequality bounds E R_J between 1 and prod_{m in J}(E(b_m/m)^j)^{1/j}, proving the asserted uniform limit for fixed j. Equations (4),(5) give the gamma limit at u=-s, and normality (2) extends it to every compact complex disk.

For the aggregate, normalized weights are proportional to prod_{m in J}m. For fixed j>=1 the denominator e_j(1,...,k) is at least c_j k^{2j} by restricting to j elements in [ceil(k/2),k]. The total numerator weight of sets containing an element m<=sqrt(k) is at most
\[
 \sum_{m\le\sqrt k}m\ (\sum_{\ell=1}^k\ell)^{j-1}/(j-1)!=O_j(k^{2j-1}).
\]
Their probability is O_j(1/k). On the remaining sets the individual gamma convergence is uniform on every compact disk (otherwise a sequence of counterexamples to uniformity would contradict the preceding min J -> infinity theorem). The exceptional weighted contribution tends to zero by (2). This proves Theorem B. The limit has exactly the simple positive real zeros 1,2,..., by the reciprocal gamma function. On small disks about any fixed integer N, Rouché and conjugation symmetry give one simple real zero of the finite aggregate; shrinking the disks gives the asserted location. For individual patterns with min J -> infinity all roots are real positive in the u coordinate, so this also identifies each fixed indexed root, by excluding other roots on compact intervals from 0 to these neighborhoods.

## 5. Early patterns and the decisive sign

For J=[j] with j>=1, group the positive sum P_{k,[j]}(-s) by the j-th nonomitted position m. If m<=k, exactly m-j positions of [m] are omitted, and the j nonomitted positions include m. The omitted weights times R_J contribute the square of the product of nonomitted positions divided by m!j!. The total early factor is therefore
\[
 \frac{s^{m-j}m^2 e_{j-1}(1^2,\ldots,(m-1)^2)}{m!j!}.
\]
The later omissions give prod_{ell=m+1}^k(1+s/ell). The omitted cases m>k require |L|>=k-j+1 and are negligible by the positive tail bound in Section 3. By the gamma product,
\[
 k^{-s}\prod_{\ell=m+1}^k(1+s/\ell)\to m!/\Gamma(m+1+s).
\]
This ratio is uniformly bounded in k>=m by a constant depending on s: it is at most k^{-s}prod_{ell<=k}(1+s/ell). The early factors are summable over m, being bounded by a fixed polynomial in m times s^{m-j}/m!. Dominated convergence in (4) now gives F_j(-s) as stated. The displayed series for F_j is locally uniformly convergent on the whole complex plane: for any disk |u|<=R, apply the gamma recurrence from an integer m_0>2R to bound |1/Gamma(m+1-u)|<=C_R m^{2R}/m!, using |ell-u|>=ell(1-R/ell). Its other factors grow polynomially in m. Hence F_j is entire, and (2) and the identity theorem prove the early-pattern limit.

For j=3 put
\[
 P(m)=m^2 e_2(1^2,\ldots,(m-1)^2)/6
 =m^3(m-2)(m-1)(2m-3)(2m-1)(5m+1)/2160.
\]
The equality follows from e_2=(p_1^2-p_2)/2 for the squared integers and the elementary square/fourth-power sums. At any integer N>=3 the terms with m<N vanish, and
\[
 F_3(N)=(-N)^{N-3}e^N\sum_{h\ge0}(-N)^h P(N+h)/h!.
\]
For the polynomial P(N+h), use the exact Poisson moment identity e^{-z} sum_{h>=0} z^h h^r/h! = sum_{a=0}^r S(r,a)z^a, where S are ordinary Stirling numbers of the second kind. This follows by expanding h^r in falling factorials. Direct polynomial substitution gives
\[
 e^N\sum_{h\ge0}(-N)^hP(N+h)/h!
 =N^2(2100N^2-2045N-6)/2160.
\tag{6}
\]
For reproducibility, the coefficients of P in ascending degrees 0..8 are (0,0,0,1/360,1/432,-1/24,31/432,-2/45,1/108); apply the binomial shift and S(r,a) recurrence. At N=3 equation (6) is 4253/80>0; this is a finite rational identity, not a numerical sign estimate.

## 6. Incompatibility and finite first failure

Inserting an additional optional T operation decreases each indexed root ordered from the left, also after subsequent common T operators. Here is the precise preservation argument. T_{m+1} inserts one root in each gap between -1, the roots and 0, by the logarithmic derivative argument in the [extreme-word note](extreme-interlacing-agent23.md). If a degree d+1 polynomial g strictly interlaces a degree d polynomial f (positive leading coefficients), f/g has simple positive residues and strictly negative derivative. At a root v of T_c g, T_c f(v)=v(1+v)g(v)(f/g)'(v), of sign g(v), giving one root of T_c f between each adjacent pair of T_c g roots. Thus common later operations preserve interlacing in the required orientation. Repeated insertions give the asserted indexed comparison.

For the no-retained pattern its third scaled root converges to 3 by Theorem B. The first-three-retained pattern has its third root no larger. Since F_3(3)>0 and the convergence is uniform, choose a fixed delta>0 so that for all large k the normalized early-three polynomial is positive throughout [3-delta,3+delta]. Its third scaled root must be strictly below 3-delta, by the indexed comparison. The number of roots below 3 is even (all roots simple positive and value at 0 equals 1 before multiplication by the nonzero k^u). Therefore there are at least four, and the fourth is below 3-delta. For every fixed j>=3 the early-j pattern contains these three optional insertions, so its fourth root is no larger. The late-j pattern has its third scaled root tending to 3, since its minimum retained index tends to infinity. Thus the third late root eventually lies strictly above the fourth early root. This violates even nonstrict common interlacing of the equal-degree extremes; by the standard compatibility criterion for equal-degree polynomials with positive leading coefficients, some positive combination is nonreal-rooted. This proves Theorem A.

For j=3 the exact [checker](../sims/retained-endpoints-agent23.py) computes the symmetric Bezout matrix of the two extremes, using the coefficient identity
\[
 B(x,y)=(g(x)f(y)-f(x)g(y))/(x-y).
\]
As proved in the [extreme-word note](extreme-interlacing-agent23.md#4-exact-counterexample-and-finite-compatibility-boundary), positive definiteness is equivalent to strict ordered interlacing here, by congruence with evaluations at the roots of f. Bareiss elimination has positive leading principal minors for each k=4..27; k=3 has only one summand. At k=28 the 30th pivot is negative. In addition the polynomial P=273 H_{28,{1,2,3}}+H_{28,{26,27,28}} has P'^2-P P''<0 at x=-87983/100000, exactly by rational Horner evaluation. This violates the necessary Laguerre inequality for real-rooted polynomials and proves incompatibility directly. Hence the first failure is exactly k=28.

The checker passes 24 strict Bezout tests and the k=28 negative-pivot and Laguerre witnesses, 27 exact Poisson moment evaluations of (6), and 1,113 exact power-sum update tests (1), with Python standard-library integer/rational arithmetic only. The asymptotic theorems are analytic, not inferred from a finite scan.

## 7. Status and next obligations

This proves the sharp complementary fixed-retained-count obstruction to unrestricted nonnegative weights. It also proves actual endpoint roots for the equal-weight conjecture in a regime not covered by the earlier i=o(log k), critical, and slowly supercritical deletion theorems. The original GLZ equal-weight real-rootedness conjecture is still open; a global common-interlacer proof of summands is now ruled out asymptotically at both boundaries. The aggregate-specific adjacent-count interlacing route remains a possible approach. Ma–Wang's five families and the current open status were reconfirmed on the public arXiv abstract and the living SymCat problem index on 2026-12-01; full recent paper retrieval failed. No claim of independent verification, external novelty, or new original-unit count.

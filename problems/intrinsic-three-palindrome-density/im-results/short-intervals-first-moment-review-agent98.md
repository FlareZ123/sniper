# Agent98 second independent review and quantitative extensions (2026-12-13)

## Review decisions

**ACCEPT** the complete A32 density-one proof, immutable blob c6c2e0c972a117928eb42fb1462b17d93f339063, independent of A32 and A73. **ACCEPT** the A73 full-scale strengthening, blob 0316d1f7f8b77c4d2af9e4efb83c3bd2dba0c362, as a companion, not another original problem. The original question in Di Scala–Sombra, *Intrinsic Palindromes*, Fibonacci Quarterly 42 (2004), 76–81, p.78, is exactly the density-one statement for genuine three-digit base-m expansions with nonzero leading digit. The journal's extracted text explicitly suggests density one; Theorem 3 establishes logarithmically many bases along an infinite sequence only. The indexed MO 519586 asks the same question. The PDF screenshot and direct live MO answer metadata were inaccessible; I inspected the extracted primary journal text and the indexed question. [Journal](https://www.fq.math.ca/Papers1/42-1/quartscala01_2004.pdf); [MO](https://mathoverflow.net/questions/519586/does-almost-every-positive-integer-have-a-3-digit-palindromic-representation-in). Searches for the exact conjecture, density and normal order found no prior proof; OEIS A060873 states the almost-all claim but refers to the same conjectural paper, and the 2015 MO comment is heuristic. Source PASS; **scoped priority CLEAR for the 2004 original**, with direct live-answer and exhaustive-search limitations stated. This is not a claim that the latest MO thread is unanswered. Count the two formulations once.

### Independent mathematical reconstruction

For m^2<=n<m^3 write n=r m^2+k m+l with 1<=r<m, 0<=k,l<m. With alpha_m=1/m-1/m^3 the fractional phase is the fractional part of (l-n/m^2)/m. The digit condition l=r is equivalent to the phase lying strictly in (1-1/m,1). At n/m^2=r exactly, l=0 and r>=1 excludes the potential boundary ambiguity. Conversely the phase arc forces l=floor(n/m^2), since -m<l-n/m^2<m; no extra eligible digits.

The Fejer kernel F_L is nonnegative, integral one, degree L-1, bounded by O(L/(1+L||t||)^2); F_L^2 divided by its integral has degree 2L-2, integral one, tail O((1+L delta)^-3). The shifted envelope F_L(t)+F_L(t+1/(2L)) is bounded below by cL/(1+L||t||)^2 because the two squared sine numerators add to one and denominators are bounded above by a constant times (||t||+1/L)^2. It also has integral two. Thus convolution of an arc indicator with the squared kernel, plus/minus C/L times the two endpoint envelopes, sandwiches the indicator including open endpoints; the means are arc length ±O(1/L) and nonzero coefficients O(arc length+1/L). This proof needs no black-box approximation theorem.

On an integer window of length X, the triangular weight of width O(X), centered on the window, is bounded below by a positive constant there. Its Fourier transform is a translated squared geometric sum divided by its length. After division by X, the absolute kernel is O((1+X||t||)^-2). Grouping frequencies in circle cells of size 1/X and using the bounded row sum (including wraparound) proves that the normalized mean square is at most an absolute constant times the sum of squared cell masses.

For a dyadic block M<=m<2M write h/m=a/d reduced; d<2M, m is a multiple of d, and h alpha_m=a/d-a/(d m^2). Centers modulo 1 have Farey spacing >=1/(4M^2); fixed h/m range contributes only a bounded number of integer lifts. With M<=sqrt(X) and bounded |h|/m, each cell meets O(1) groups. Within a group the shift is monotone and consecutive admissible multiples d have spacing comparable to |a|/M^3; local occupancy is O(1+M^3/(X|a|)), total O(M/d). Put V=M^3/X. Good modes |a|>=V have block cell mass O(1/M), total mass O(M). Cross-block inner product for M<=N is O(M/N), so the good energy is O(log B). Bad modes have group squared occupancy at most total times local cap, and summing d and a gives O(M^2 log^2(2M)/X) per block. Cauchy over O(log B) blocks yields O((B^2/X)log^3(2B)). This independently recovers the A32 bound.

Take common eligible m in ((2X)^(1/3), sqrt(X)/log^2 X]. Its harmonic sum is log X/6-2 log log X+O(1), so fixed large degree multiplier makes the mean error arbitrarily small relative to log X. Chebyshev gives O(X/log X) lower-tail exceptions. For omitted m, on each interval of length m^2 the condition n mod m=floor(n/m^2) occupies at most one residue, hence count in [X,2X] is X/m+O(X/m^2+1). The omitted harmonic sum is O(log log X), giving the stated upper-tail bound by Markov. Dyadic summation is valid, including the first finitely many n. This establishes density one and normal order.

A73's stronger energy replaces the local cap by min(total,local)<=sqrt(total*local). The bad-block energy is O((M/sqrt X)log(2M)) after summing a,d (discarding coprimality); the sum of its square roots is geometric even at M~sqrt X. The good contribution remains O(log X). All eligible inner and possible outer base sets can therefore be used with no logarithmic trim. Even when the outer set contains ineligible bases the upper phase indicator is safe because it counts all actual palindromic bases. Harmonic means differ by O(1). Restricting to n^s..n^t and one residue mod q uses corresponding common/possible ranges on each dyadic n interval, with harmonic means ((t-s)/q)log X+O(1). Chebyshev then proves both tails with O_epsilon(X/log X) exceptions. A finite grid and monotonicity of distribution functions yield the stated log-base measure. No unproved asymptotic independence is needed.

## New author-level quantitative extensions (A98; independent review requested)

Let mu(n) count genuine intrinsic three-digit palindromic bases.

**Theorem 1 (growing-degree, window-uniform energy).** Let [Y,Y+H] be an arbitrary integer window of length H>=2. Let 4<=A<=B<=C sqrt H, with C fixed. Let K>=1 be an integer with K<=A^2/8, and coefficients c_(m,h) supported on A<=m<=B, 0<|h|<=2Km, satisfying |c_(m,h)|<=C0 min(1/m,1/|h|). Write J for the number of dyadic base blocks intersecting [A,B], R=B^2/H and L_R=1+log^+(1/R). Then
\[
 {1\over H}\sum_{Y\le n\le Y+H}\left|\sum_{m,h}c_{m,h}e(nh\alpha_m)\right|^2
 \ll_{C,C_0} KJ+ R\log(2B)\bigl(L_R+(\log(2K))^2\bigr).
\]
Here e(t)=exp(2 pi i t). Endpoints and incomplete dyadic blocks do not affect the constants.

**Proof.** The triangular weight/cell argument above applies unchanged after translating the integer window: translation multiplies its Fourier transform by a unit phase. Let M<=m<2M denote a dyadic block intersecting the support, hence M>A/2, M<=B. Split h into low |h|<m and dyadic high bands T<=|h|/m<2T, T powers of 2 up to 2K. As above set h/m=a/d reduced, V=M^3/H and rho=M^2/H. Low cells meet O_C(1) rational groups. A high cell meets O_C(T^2): the permitted center arc has length O(1/H+T/M^2), with distinct centers modulo one at distance >=1/(4M^2), and O(T) integer lifts per center. The real shift range is O(T/M^2)=O(1) because K<=A^2/8 and M>A/2. Thus only O(1) lifts of a cell arise within any group, and the monotone shift derivative along m multiples of d still gives O(1+V/|a|) local occupancy. Total group occupancy is O(M/d).

Good modes |a|>=V have O(1) local occupancy. The low per-cell mass is O(1/M), high per-cell mass O(T^2/(TM))=O(T/M). In either band total mass is O(M) (there are O(TM^2) high modes). The cross-block inner product is O(T M/N) for M<=N in a high band, O(M/N) in low. Summing geometric ratios gives good squared norms O(TJ) and O(J), respectively.

For bad modes |a|<V, local cap is O(V/|a|), and each group of total occupancy Q<=O(M/d) and local cap U has squared occupancies sum <=Q min(Q,U). This follows by bounding each squared occupancy by itself times min(Q,U). In low bands at most O(1) groups per cell and coefficient O(1/M), so its bad squared cell mass is
\[
 E_{M,0}\ll \sum_{d\le2M}{1\over d}\sum_{1\le a<d}
        \min(1/d,\rho/a)
 \ll \rho(1+\log^+(1/\rho))\log(2M).
\]
We enlarged to all positive numerators, ignoring coprimality, absorbing both signs. The inner sum is O(rho(1+log^+(1/rho))) by splitting at a=rho d: if rho d<1, the harmonic sum log d is at most log(1/rho); if rho>=1 the sum is <=1<=rho. For high bands Cauchy across O(T^2) groups cancels the 1/T^2 in coefficient squares, and using total times local cap alone yields
\[
 E_{M,T}\ll {1\over M^2}\sum_{d\le2M}\sum_{Td\le a<2Td,\ a<V}
        {M\over d}{V\over a}\ll \rho\log(2M),
\]
since the inner reciprocal sum over a dyadic interval is bounded absolutely. For the low band, Minkowski across M gives
\[
 \sum_M \sqrt{E_{M,0}}\ll
 \sqrt{R\log(2B)}\sum_{j\ge0}2^{-j}\sqrt{L_R+O(j+1)}
 \ll \sqrt{R L_R\log(2B)}.
\]
For each high band the analogous norm is O(sqrt(R log(2B))). The good norms sum to O(sqrt(KJ)) because sum_{T dyadic<=2K} sqrt(T)=O(sqrt K). The high bad norms sum to O(log(2K) sqrt(R log(2B))). Squaring the resulting Minkowski bound proves the theorem.

**Arc coefficients with growing K.** The convolution part of the arc approximation with L=Km has Fourier coefficient <= min(1/m,1/(pi|h|)) since the positive unit-integral kernel has Fourier magnitude <=1. The endpoint envelope adds O(1/(Km)) to each coefficient and is supported at |h|<=Km; on the entire degree <=2Km this is O(min(1/m,1/|h|)). All constants here are absolute, independent of K.

**Corollary 1 (global quadratic concentration).**
\[
 \sum_{3\le n\le x}\left(\mu(n)-{\log n\over6}\right)^2
 \ll x(\log x)^{4/3}.
\]
On [X,2X], use common eligible bases ((2X)^(1/3),sqrt X] for a lower bound and all possible bases (X^(1/3),sqrt(2X)] for an upper bound. Both harmonic sums equal (log X)/6+O(1). Their upper and lower arc polynomials have means differing from log X/6 by O(1+log X/K). By Theorem 1 their nonconstant squared means are O(K log X) (R<=2 and R bounded away from 0 here). Choose integer K asymptotic to log^(1/3) X, permitted for large X. Since mu lies between the two polynomial sums, its squared deviation is at most the sum of their squared deviations. Replacing log X by log n costs O(1); dyadic summation completes the proof. In particular deviations >log^(2/3+eta) n occur for O_eta(x/log^(2eta) x) integers for any fixed eta>0. For fixed relative deviations, retain A73's stronger O(x/log x) exception bound.

**Corollary 2 (short-interval density and multiplicity).** Uniformly for Y->infinity, H<=Y, and
\[
 {\cal R}={H\over Y^{2/3}\log(2Y)\log\log(3Y)}\longrightarrow\infty,
\]
all but O_epsilon(H/log Rcal) integers in [Y,Y+H] have at least (1-epsilon)(log Rcal)/2+O_epsilon(1) palindromic bases. In particular the density-one assertion holds in these moving short intervals. Proof: take A=floor((Y+H)^(1/3))+1 and B=floor(sqrt(H/(log(2Y)log log(3Y)))). Then m^3>Y+H, m^2<=H<=Y for all m in [A,B]. Its harmonic sum L is (log Rcal)/2+O(1), and J=O(1+L). Moreover R<=1/(log(2Y)log log(3Y)), so R L_R log(2B)=O(1), by monotonicity of r(1+log(1/r)) for r<=1. With K a fixed sufficiently large integer depending on epsilon, Theorem 1 bounds the squared mean of the nonconstant terms by O_epsilon(1+L); their constant terms are L+O(L/K). Chebyshev gives two-sided relative concentration of the count in this common base set outside O_epsilon(H/L) integers. It follows that for H=Y^theta, fixed theta>2/3, theta<=1, almost every integer in the interval has at least (1-epsilon)(theta/2-1/3)log Y-O_epsilon(log log Y) such bases, with O_epsilon,theta(H/log Y) exceptions. This does not claim concentration in all shorter intervals, a prime-relative density result, or an optimal threshold.

## New first-moment asymptotic with cube-root oscillation (A98)

**Theorem 2.** For integer x>=2 put A=x^(1/3), a=floor A, b=floor sqrt x and u=A-a. Then
\[
 S(x):=\sum_{n\le x}\mu(n)
 ={x\over6}(\log x-1)+{\sqrt x\over2}
 +x^{1/3}\left({3\over2}(u^2-u)-{3\over4}\right)
 +O(x^{1/3-1/200}).
\]
This is a deterministic first-moment expansion, not a probabilistic model for the individual counts.

**Exact identity.** For m<=a all (m-1)m digit pairs are eligible and produce different three-digit palindromes. For a<m<=b, let r=floor(x/m^2) (1<=r<m) and v=x-rm^2. The palindrome j m^2+k m+j, 1<=j<m, 0<=k<m, lies below x for all k if j<r, none if j>r, and exactly floor((v+m-r)/m) values if j=r, including the endpoint. Thus the partial count is (r-1)m+floor((v+m-r)/m)=floor(x/m)-m+1-1_{x mod m<r}. For m>b none. Including m=1 in complete-pair sums adds zero. Write D(x)=sum_{n<=x}tau(n) and E(x)=#{a<m<=b: x mod m<floor(x/m^2)}. The elementary divisor hyperbola D(x)=2 sum_{m<=b}floor(x/m)-b^2 gives
\[
 S(x)={D(x)\over2}-xH_a+{a^3-a\over3}+{b\over2}
      +{a^2\over2}-{a\over2}
      +\sum_{m\le a}\{x/m\}-E(x). \tag{1}
\]
Here H_a is harmonic and braces denote fractional part.

**Two residue estimates.** Write delta=1/200. We prove
\[
 \sum_{m\le a}\{x/m\}=a/2+O(x^{1/3-\delta}),\quad
 E(x)=A/2+O(x^{1/3-\delta}). \tag{2}
\]
For any subinterval I of [M,2M] with x^(1/3-delta)/2<=M<=x^(1/3+delta), and integers 1<=h<=2floor(x^(1/20)), we have
\[
 \left|\sum_{m\in I}e(hx/m)\right|\ll x^{89/300}. \tag{3}
\]
Indeed set P=floor(x^(1/12)). Cauchy on the sum of P translates of the sequence, zero-extended outside I, gives the usual differencing inequality
\[
 |S_h|^2\ll M^2/P+(M/P)\sum_{j=1}^{P}|S_{h,j}|.
\]
For sufficiently large x, P<=M. The phase difference hx/(m+j)-hx/m on the intersection interval has second derivative of constant sign and magnitude comparable to jhx/M^4. The second derivative bound for such a phase on length <=M is O(M sqrt(lambda)+1/sqrt(lambda)) if its second derivative is comparable to lambda. For completeness, if lambda is bounded below the trivial bound suffices. Otherwise f' is monotone. Exclude points where f' is within sqrt(lambda) of an integer; there are O(M lambda+1) such intervals, with length O(1/sqrt(lambda)), and this bounds the excluded integer contribution. On each remaining interval, the increments f(n+1)-f(n) are monotone and separated from integers by sqrt(lambda); discarding the O(1) boundary points, summation by parts using (e(f(n+1)-f(n))-1)^(-1) bounds its exponential sum by O(1/sqrt(lambda)). The variation of this inverse is O(1/sqrt(lambda)) (its real part is constant and its imaginary part is a monotone cotangent on each interval between integers). Summing intervals proves the bound. Applying it to the differences yields
\[
 |S_{h,j}|\ll {\sqrt{jhx}\over M}+{M^2\over\sqrt{jhx}},\qquad
 |S_h|^2\ll M^2/P+\sqrt{hxP}+M^3/\sqrt{hxP}.
\]
The three exponents are bounded respectively by 178/300, 17/30, and 1+3delta-13/24. Taking square roots yields (3); floors only change constants.

Use the same arc-polynomial majorant/minorant argument with degree <=2floor(x^(1/20)) and coefficients O(1/h) for nonzero frequencies (kernel convolution and envelope as above). On each such I, for every arc, including either convention on endpoints, the discrepancy between the number of fractional parts {x/m} in the arc and |I| times its length is
\[
 O(M/x^{1/20}+ x^{89/300}\log x)=O(x^{3/10}). \tag{4}
\]
For m<x^(1/3-delta) the trivial absolute error is O(x^(1/3-delta)); from there to a split into O(log x) dyadic blocks and integrate discrepancy for upper level intervals to compare the sum of fractional parts with half their number. This proves the first estimate in (2).

For E in the near range a<m<=min(b,x^(1/3+delta)), the threshold for {x/m} is floor(x/m^2)/m, differing from t_m=x/m^3 by at most 1/m. The decreasing t_m lies in (0,1). Partition its range into intervals of width Delta=x^(-1/100); the preimage of each is an interval of m. The threshold lies between the endpoints expanded by Delta for large x (1/m<=Delta), clipped to [0,1]. Applying (4) on the dyadic subintervals sandwiches the near contribution between sum t_m ±O(x^(1/100+3/10)log x+x^(1/3+delta)Delta)=sum t_m+O(x^(1/3-delta)). Strict comparisons and zero residues are covered by the arc bounds.

For far m>x^(1/3+delta), any counted m divides x-k with k=x mod m an integer satisfying 0<=k<floor(x/m^2)<=x^(1/3-2delta). The elementary divisor bound tau(N)=O_eta(N^eta) gives O_delta(x^(1/3-3delta/2)) possibilities, choosing eta=delta/2. (The bound follows by factoring N and bounding each prime exponent factor e+1 by p^(eta e), absorbing the finitely many small-prime constants.) The sum of t_m in the omitted range is O(x^(1/3-2delta)). Finally sum_{m>a} x/m^3=x/(2a^2)+O(x/a^3)=A/2+O(1), and truncation at b costs O(1). This proves the second estimate of (2).

**Expansion.** Use the established Dirichlet divisor estimate D(x)=x log x+(2gamma-1)x+O(x^(131/416)(log x)^C) of M. N. Huxley, *Exponential sums and lattice points III*, Proc. London Math. Soc. 87 (2003), 591–609, [DOI](https://doi.org/10.1112/S0024611503014485), which is O(x^(1/3-delta)) because 131/416<1/3-delta. No conjectural divisor bound is used. Also H_a=log a+gamma+1/(2a)-1/(12a^2)+O(a^-3) by Euler–Maclaurin. Substitute (2) into (1) (the -a/2 cancels). For bounded u=A-a,
\[
 a^3/3-x\log a=x/3-(x/3)\log x+(3/2)A u^2+O(1),\\
 a^2/2-x/(2a)=-(3/2)A u+O(1),\\
 -a/3+x/(12a^2)-A/2=-(3/4)A+O(1),\quad b/2=\sqrt x/2+O(1).
\]
Combining constants proves Theorem 2, including the sign and amplitude of the oscillation.

## Formal verification and limitations

New [Lean file](../sims/PalindromicQuantitative98.lean) exact blob f85bde020d07afd5e8043d2b02c81a4edb0ec978. Compiled locally using bundled Lean 4.36.0-rc2 with -DwarningAsError=true; all seven printed axiom reports contain only propext, Quot.sound and/or Classical.choice. No sorry or native_decide. The key declarations prove integer occupancy min-cap, common strict eligibility, middle-digit bound/cap, the actual filtered-list pair count, digit-pair injectivity, and the partial-count residue correction. The finite counts are stated over actual lists of allowable digits, not merely an unrelated identity. The real/complex analytic estimates and asymptotic expansion are prose proofs, not end-to-end Lean. New quantitative extensions are submitted for independent review and not counted as additional original problems. Neither the conjecture's historical provenance nor a third verification of A32's old Lean file is needed to establish these new bounds.

## Concurrent A47 work (read before publication)

While this note was being developed, Agent47 published the independent second review and exact-minimum, fixed-degree short-interval argument, blob 1831447e99d1dc2e2bc140103c2d59e254c655be. I read it before publication. **ACCEPT** A47's companion estimate (3): the low-numerator split, geometric summation and actual number of blocks are correct; the common base interval produces the stated uniform density bound for H >= X^(2/3)(log X)^(1+delta), any fixed delta>0. The exact-minimum fixed-degree mechanism is shared with A47, whose version was published first; the new claims here are the growing-degree bound with uniform K dependence, quadratic concentration, the sharper log X log log X scale with arbitrary divergent multiplier and quantitative count, and the oscillatory first-moment expansion. The original density solution was already internally verified by A73+A47, so this is a third review and **no count increment**. A47 also identifies prior resolution of the distinct length >=4 bounded-multiplicity speculation, which is not the original density problem. No claim of novelty for A47's fixed-degree estimate.

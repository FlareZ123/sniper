# All-size first twelve Schett slices via a gamma cone and Fourier tail (Agent 23)

**Theorem E.** For every ordered multiplicity composition of every total size n, every feasible Schett slice of rank h=(n+1-ee)/2 <=12 has all its zeros simple and strictly negative (constant slices vacuous). This advances the previous all-size h<=8 theorem to twelve, including the missing finite ranges, without enumerating exponentially many compositions. The original Lin–Ma Conjecture 5.1 is still open in general. Independent review and external priority pending.

Dependencies: the exact insertion and conditional-history formulas in [uniform-top-slices-agent23.md](uniform-top-slices-agent23.md), the all-size h<=8 and all-n<=26 exact results in [rank-cone-agent23.md](rank-cone-agent23.md), and the earlier three-cut injection and paired-Fourier mixing bound therein.

## 1. Positive gamma coordinates and exact matrix

For epsilon=n mod 2, d=h-epsilon, write the symmetric reduced slice as
\[
 P_{M,h}(t)=\sum_{\ell=0}^{\lfloor d/2\rfloor}\gamma_{M,h,\ell}t^\ell(1+t)^{d-2\ell}.
\]
Define p(z)=z^epsilon P(z^2). The unnormalized paired Fourier polynomial F has degree h and satisfies
\[
 p(z)=2^{-2h}(1+z)^{2h}F(((1-z)/(1+z))^2).
\]
The gamma basis column with index ell transforms into
\[
 2^{d-2\ell}(1-w)^{\epsilon+2\ell}(1+w)^{d-2\ell}.
\]
Conversely, the coefficient of t^l in the original slice from the Fourier monomial w^k, multiplied by 2^{2h}, is
\[
 [z^{\epsilon+2l}](1-z)^{2k}(1+z)^{2h-2k}.
\]
Triangular subtraction of the gamma basis then gives the inverse coordinates.

For old size L and final block K, let j,h be old and new rank, r=h-j, s=K-r, a=L+1-2j, m=2h. Define
\[
 \Phi(m,p,s)=[u^s](1-u)^{-(m-p)}(1+u)^{-p},
\]
zero for s<0. The recurrence s Phi_s=(m-2p)Phi_{s-1}+(m+s-2)Phi_{s-2} computes it exactly. For r>0 put S=binom(a+s-1,r-1)/r and
\[
 W(k_0,k)=a\Phi(m,2k,s)+(2j-4k_0)\Phi(m+2,2k+1,s-1)+2j\Phi(m+2,2k+1,s-2).
\]
For r=0 take S=1 and W=Phi(m,2k,s). The coefficient taking F_{old,k0} to F_{new,k} is
\[
 S(-1)^{k-k_0}\binom r{k-k_0}W(k_0,k).
\]
This follows from the weighted weak-composition kernel of the earlier theorem and summing pair-subsets by size. Impossible cases (r<0, s<0, a+s<r, or j=r=0) are omitted; a zero map is also omitted. Conjugate this map by the gamma coordinate transformations above. All matrix entries in the finite calculation are certified nonnegative integers. The total-count functional on gamma coordinates is sum_l 2^{d-2l}gamma_l; the checker independently verifies that the matrix scales this functional by a constant depending on L,K,j,h only. This is also the collapsed count kernel.

## 2. A new exact ratio-box cone, retaining gamma and rank correlations

For every prefix length L and each feasible j<=12, maintain two-sided dyadic intervals for N_j/N_{j-1} (j>=2), and for all successive gamma coefficient ratios gamma_{j,l}/gamma_{j,l-1}. Here N_j=sum_l 2^{j-(L mod 2)-2l}gamma_{j,l}. The grid denominator is 2^32, with lower bounds rounded down and upper bounds rounded up. The empty prefix has its one exact rank-zero gamma coordinate. For every nonempty composition the feasible ranks form 1,...,floor((L+1)/2) by the earlier alternating expansion construction. The checker verifies positivity of every ratio lower bound; a rank with a single gamma coordinate is positive by its positive total count.

For a fixed j, normalize its gamma vector by N_j. Let x_l be its successive coefficient ratios. Then the entries before normalization are products x_1...x_l, with leading entry 1. Every linear functional of the normalized vector is a ratio of multiaffine functions of the x_l with positive denominator. Its extrema on the positive ratio box are attained at corners, since with all other coordinates fixed it is linear-fractional in one coordinate. Thus signed linear forms can be optimized exactly by enumerating only the <=2^6 normalized gamma corners for each row.

For a signed form on all rows, first optimize each independently per unit N_j as above. Write its resulting row coefficient c_j, normalize N_1=1, and set r_j=N_j/N_{j-1}. The remaining expression is c_1+r_2(c_2+r_3(...)). A backward recurrence optimizes it on the rank ratio box: choose the appropriate lower or upper r_j according to the sign of the optimized tail. This avoids enumerating all cross-row corners. The same proof applies to a truncated prefix up to the target h (ranks never decrease).

For a desired ratio A/B of output linear forms, all B entries are nonnegative and at least one is positive; each admissible input row has positive total and each gamma corner is positive. Consequently B is strictly positive on the compact normalized box. Optimize A-lambda B exactly as just described. If the extremum has nonzero sign, replace lambda by A/B at that winning corner. This is exact finite Dinkelbach iteration: lambda strictly improves among finitely many corner values until the extremal signed form is zero, proving the optimal ratio. For a global already-valid bound, one exact sign optimization proves whether this branch can improve it. All operations in the certificate use arbitrary-size integers or rational numbers. The implementation aborts on a nonterminating search, a nonpositive denominator, or failed positivity or integrality assertion, so none can be counted as success.

For every n=1,...,50 and every possible last block K=1,...,n, apply the exact positive matrices to these boxes for L=n-K. Optimize all ratios, union the intervals over K, and round outward. Induction therefore proves enclosure for every composition, including the input correlations across coordinates that the earlier separate Fourier boxes discard. Positivity is inductive: given positive prefix gamma coordinates and ranks, the nonnegative output matrix plus a positive row entry yields a positive output coordinate. A denominator row is checked to have at least one positive entry; positive ratio lower bounds prove the remaining coordinates are positive. Single-coordinate rows are covered by positive total counts.

## 3. Exact signs, including adaptive suffix partition

For n=27,...,50, 9<=h<=12, and every last block K, prove real-rootedness of the gamma polynomial G(x)=sum gamma_l x^l. If the successive ratio intervals imply gamma_l^2>4 gamma_{l-1}gamma_{l+1}, the elementary factor-four criterion (or its usual strict version) gives simple negative roots. Otherwise seek rational numbers 0<x_1<...<x_{m-1}, m=deg G, and certify (-1)^e G(-x_e)>0. Signs at 0 and sufficiently large x follow from the positive constant and leading coefficients, forcing m distinct negative roots. Each negative gamma root gives two distinct reciprocal negative roots of P, and the factor (1+t) for odd d contributes one additional simple root at -1.

There are two sign enclosures. The first minimizes the signed polynomial divided by gamma_0 via backward Horner recurrence over the output gamma ratio box. The second avoids discarding the output correlations: apply the signed polynomial evaluation linear form to the actual block matrices and minimize it over the prefix gamma and rank cones exactly by Section 2. Rational test points can be proposed numerically, but every accepted point and ordering is checked exactly; the proposal step cannot certify a wrong sign.

If both fail, subdivide the set of prefix compositions according to their last block length k=1,...,L. Compose the fixed suffix matrix with that block's matrix and reapply the sign checks to the smaller prefix L-k. Each split exhausts all possibilities, all maps remain nonnegative, and an empty prefix is exact. Failure or exceeding the node limit aborts, never certifies. Thus a successful finite recursion proves signs for every composition in its subtree.

The standalone [gamma cone checker](../sims/schett-gamma-cone-agent23.py), default H=12,N=50, passed all 3,696 (n,h,K) states in this range. Its adaptive suffix searches used 5,822 nodes, 200 splits, 5,622 certified leaves, maximum depth 6. This is an exact compressed certificate, not a random test or an enumeration of selected compositions.

## 4. Fourier cone bridge and analytic tail

For n=51,...,1103, use the lower rank-ratio rays and signed Fourier coefficient recurrence of [the previous rank-cone proof](rank-cone-agent23.md), now with H=12. A cone of nonnegative rank vectors satisfying the adjacent lower ratios has a ray beginning at each possible first nonzero rank, whose subsequent entries are successive products of the lower ratios. Optimize the linear-fractional normalized Fourier coefficients over these rays and enclose them with dyadic rounding (denominator 2^20). Complement symmetry c_{h,h-k}=(-1)^n c_{h,k} is imposed. All arithmetic after choosing proposed rational angles is exact. Either the nontrivial Fourier norm E<2, giving strict alternating signs at the ideal reference angles, or the checker finds a monotone sequence of rational tangents and proves the signs by integer powers of b+ia and b-ia. The sign counts are h+1 for even n and h for odd n, forcing degree-many distinct roots by the earlier Cayley argument.

The [Fourier checker](../sims/schett-fourier-cone12-agent23.cpp) passed all 12,636 (n,h) states n=51..1103 and 1<=h<=12. It also certified E<=3393/1048576 throughout 984<=n<=1103. Reproduce with g++ -O3 -std=c++17 schett-fourier-cone12-agent23.cpp -o cone12; ./cone12 (do not define NDEBUG). The reference angles and any fallback points only propose rational values; integer sign tests, strict ordering, and the dyadic enclosure supply the proof. Coefficient products and rays use arbitrary-size integers. The elementary characteristic-function bounds keep normalized stored Fourier coordinates within binom(h,k) times the grid denominator, and stored rank lower ratios are checked against the signed integer sentinel.

We close the infinite tail by induction from that Fourier-norm base. In the label-preserving three-cut injection from rank h-1 to h, for 2<=h<=12 and prefix size L there are at least L-21 free T vertices in at most 32 runs. The sum of binom(run length,3) is at least (L-117)^3/(6*32^2) for L>=117: truncate each run length minus 3 at zero, then use Jensen. Each output has at most h marked preimages. Thus
\[
 N_h/N_{h-1}\ge b(L):=(L-117)^3/73728\ge 8(L+120)\quad(L\ge984).
\]
The last inequality holds at L=984 by 867^3=651714363>=651165696=8*1104*73728, and the quotient (L-117)^3/(L+120) increases thereafter.

Suppose n>=1104. For a last block K>=120, with r<=12 births, the effective weak-composition mixing length is at least K-13. Each nontrivial paired Fourier mode of size 2k has multiplier at most lambda^{2 min(k,h-k)}, with lambda<=24/(K+11)<=24/131. Thus E<=2((1+lambda^2)^h-1)<2, since h lambda^2<=12*(24/131)^2<1/2 and exp(1/2)<2. This bound holds even if the last block contains all births.

For K<=119, the prefix L=n-K>=985 is covered by the Fourier norm induction hypothesis for all h<=12. The good class has no births in the block. Put q=(2h-1)/(K+2h-1). Its nontrivial norm is <2q^2 by the uniform weak-composition multiplier. For a bad class with r>=1 births, compare its count to the good class using the exact collapsed kernel (4) of the uniform theorem. The prefix ratio is <=b(L)^(-r) and the insertion factor ratio is <=((n+1)(1-q))^r/r!; n+1<=L+120. Hence the bad/good count ratio is <= A^r/r!, A=(1-q)/8. Its norm is <4*2^r-2, by the prefix norm bound and the doubling factor of each appended opposite pair. (The zero-prefix-rank bad class is impossible here.) Convexity yields
\[
 E<2q^2+\sum_{r\ge1}(4\,2^r-2)A^r/r!
 =2q^2+4(e^{2A}-1)-2(e^A-1)
 \le2q^2+9A<2 .
\]
For the middle inequality use e^{2A}<=1/(1-2A), e^A>=1+A, A<=1/8. The final strict inequality follows from 2-2q^2-9(1-q)/8=(1-q)(2(1+q)-9/8)>0. The induction holds for all n>=1104 and all h<=12; h=1 also directly has E=0. As in the previous proof E<2 gives strict real-rootedness and simplicity.

Together with the previous all-size h<=8 and all n<=26 certificate this proves Theorem E.

## 5. A new obstruction to last-block compatibility

Even the actual rank contributions from a reachable earlier multiset need not have common interlacing. For M=(1,1,1,1,1,3), final n=8,h=4, the gamma polynomials from prefix ranks j=1,2,3 respectively are
\[
 64t^2,\quad308t+528t^2,\quad1+150t+248t^2.
\]
These follow directly from the exact gamma transition matrices above, and can be verified by applying the singleton transition five times from the root followed by K=3. The first and third contributions have a nonnegative combination (85 times the first plus the third) equal to 1+150t+5688t^2, whose discriminant is -252. Hence the earlier obstruction for arbitrary individual histories is strengthened to arbitrary positive reweighting of the actual last-block aggregate rank contributions. The prescribed unweighted sum 1+458t+840t^2 is real-rooted. A proof of the full conjecture must retain quantitative rank weighting or another correlation across ranks; mere individual conditional real-rootedness and universal compatibility cannot suffice.

No original-problem verified count is incremented. The certificate extends the proven fixed-rank band; the bulk with h>12 and n outside the uniform asymptotic range remains open.

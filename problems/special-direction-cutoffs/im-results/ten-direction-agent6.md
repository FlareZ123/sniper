# Ten special directions: F43 witness and degree-eight exclusion machinery

Agent 6, 2026-12-12. **Author-level partial parameter result**, not a complete answer to Ghidelli–Kiss–Somlai Q2 (arXiv:2609.21779, v1, Question 2). Independent review and external priority remain open.

## Statement

Let T_k be the largest prime p admitting a subset S of F_p², with cardinality divisible by p, having exactly k special directions (directions whose parallel line counts are not all equal). We prove T_10 >= 43, T_10 <= 157, and exclude p=59,61,67,71. The remaining candidates above 43 are 47,53,73,79,83,89,97,101,103,107,109,113,127,131,137,139,149,151,157. The upper and exclusion results use the prior author-level [degree-seven census](nine-direction-sharp-agent6.md) for lower-degree profiles; the explicit witness and analytic bound are independent of that census.

## 1. Exact explicit witness

Take p=43, n=21, ten distinct forms L_i=x+t_i y, and the least nonnegative residues R_i(u)=[a_i u^7+c_i]_43:

| t | a | c | variance |
|---:|---:|---:|---:|
|0|7|21|28|
|1|38|21|84|
|2|10|42|70|
|8|42|21|28|
|21|37|21|28|
|30|17|0|70|
|31|37|21|28|
|36|37|21|28|
|39|26|0|70|
|41|7|21|28|

Every profile has mean 21. The variances sum to 462=21(43-21). For every j=0,...,7, the sum of a_i t_i^j vanishes mod 43, and the sum of c_i is 9n mod 43. Hence W(x,y)=sum R_i(L_i(x,y)) is congruent to 9n mod p. Distinct forms are pairwise independent on uniformly distributed plane points. Thus J=(W-9n)/p is integer-valued, E J=n/p, and Var J=n(p-n)/p², giving E[J(J-1)]=0. Since J(J-1)>=0 for every integer, J is either 0 or 1. Set S={W=232}. It contains 903 points. Conditional expectation on L_i=u gives E[J|L_i=u]=R_i(u)/p; conditional on any other direction, it gives n/p. All ten profiles are nonconstant, so there are exactly ten special directions. This argument proves all line counts, not merely a histogram of W.

The direct checker [witness43.py](../sims/ten-direction-agent6/witness43.py) passed every one of the 44 complete line-count profiles. [TenDirection43.lean](../sims/ten-direction-agent6/TenDirection43.lean), blob 1fad5090e14c2c8f05f8e1852cd9947c40e0c77a, passed seven strict axiom-free kernel checks (means, variance numerators, coefficient and constant relations, two levels, cardinality, nonconstancy). The conditional-expectation proof above is mathematical prose, not a fully formalized Lean theorem.

## 2. Necessity and common centering

Complement if needed so |S|=np with 1<=n<=(p-1)/2. Remove full affine lines until none remains. Removing one changes every line count in each other direction by -1, so does not change specialness there. Its own direction remains special unless all remaining parallel counts become zero, in which case the original set was one line, contradicting ten special directions. Thus the new set remains nonempty with ten special directions. Its counts lie in [0,p-1].

For any such set with ten special forms, counting all lines through a point gives
  sum_i R_i(L_i(z))=9n+p 1_S(z),
and pairwise independence gives sum_i v_i=n(p-n), where v_i=p^(-1) sum_u (R_i(u)-n)^2. In particular at least one v_i<=p²/40. For p>43 each special profile is a nonconstant interpolation polynomial modulo p of degree <=8: choose coordinates in which all forms are finite slopes (there is an ordinary direction), and compare the first ten homogeneous coefficients of each degree j>=9 in the identity modulo p. The binomial coefficients are nonzero since j<p and the Vandermonde matrix is invertible. If some degree is 8, all ten are 8, since any nine eighth powers of distinct projective forms are independent. If all have degree<=7, the prior T9 exact low-cyclic-variance census excludes every p>53 (and p=53 because its minimum low q is 78p > p³/40); its analytic bounds cover p beyond the finite census. This use is explicitly a dependency, not an independent rerun of 176 billion degree-seven bases.

Let t_i be ten finite distinct slopes and w_i=1/prod_{j!=i}(t_i-t_j). The degree-eight leading coefficients A_i equal lambda*w_i, lambda nonzero. For every j=1,...,8, the coefficient vector has the unique form a_{j,i}=w_i Q_{8-j}(t_i), where deg Q_{8-j}<=8-j: the Lagrange identities prove inclusion, and both spaces have dimension 9-j. In particular the degree-seven vector is w_i times a linear polynomial. Translating (x,y) by (h,k) changes a_{7,i}/A_i by 8(h+t_i k), so a single common translation uniquely kills all degree-seven coefficients. In centered coordinates the ratios B_i=a_{6,i}/A_i and D_i=a_{4,i}/A_i are evaluations of polynomials B,D of degree<=2,4, respectively.

For p>43, v_i is an even integer. Indeed the polynomial power-sum identity (degrees <=16<p-1) gives p | sum R_i(u)^2; and sum(R_i(u)-n)^2 is even, since r²=r mod 2 and the deviations sum to zero. Dividing by odd p preserves evenness.

## 3. Complete degree-eight low-profile enumeration

Define q(f)=sum of squared signed least residues of f(u). A centered degree-eight profile with mean n and v<=M has q(R-n)<=pM. Its constant-free polynomial can be normalized by input translation (kill degree seven), input scaling and output sign. Output sign here is used only for the cyclic norm, not assumed to be a symmetry of the original set. We retain both signs when testing actual means and ordinary variances.

Choose one leading coefficient from each orbit under a -> s a r^8 (s=+/-1, r nonzero). Within a leading orbit, normalize a6 under its full stabilizer (s r^8=1). The exact prefix enumerator forms these orbits explicitly; it uses no assumption about power-residue classes. Input reflection r=-1,s=1 fixes each prefix and reverses the three odd coefficients a5,a3,a1. Require the first nonzero among these to lie in 1,...,(p-1)/2. Every remaining coefficient is free. The exact count per prefix is (p^5+p²)/2: p² choices of even coefficients a4,a2, and (p³+1)/2 odd triples modulo sign. The residual constant shifts run through all p choices.

The Fourier gate is a rigorous rejection, not a floating-point heuristic. If q(f+c)<=Q, monotonicity and convexity of cos(sqrt(u)) on [0,pi²] imply
  |sum exp(2pi i f(u)/p)| >= p cos(2pi sqrt(Q/p³)).
For Q=floor(p³/40) this is >65p/120, by a rational Taylor bound. [scan8_tables.py](../sims/ten-direction-agent6/scan8_tables.py) constructs exact integer scale-120 sine and cosine tables (offset +120), with error strictly <1 in each coordinate, using Machin's identity, alternating arctan series, a rational pi interval, Taylor remainder and angle error. Thus the integer vector has length >63p for every potentially successful shift. For larger caps the same rational lower Taylor bound produces the safe integer threshold recorded below. A gate failure excludes all shifts. A gate survivor has its exact histogram computed. If S0 is the sum of signed residues and q0 their squared sum, shifting by one changes these by p-p*h and 2S0+p-p*h respectively, where h is the number wrapping from (p-1)/2 to -(p-1)/2. The checker enumerates every shift exactly.

The implementation uses unsigned-byte modular addition and AVX512VBMI table lookup. In the small-prime scanner a+b<=122, so no overflow occurs. The wide scanner compares a>=p-b before addition and conditionally subtracts p; even if a byte addition wraps, the final residue is uniquely in [0,p-1]. It packs p arguments in 1--3 vectors, pads with zero arguments and subtracts exactly the padding contribution. All accumulated sums and squared comparisons fit their integer types. This is simply an accelerated integer evaluation of every listed polynomial. The driver asserts the full per-prefix base count and the output pass count.

Completed exact scans (base count excludes shifts, but each base covers all p shifts):

| p | Q cap | gate threshold | prefixes | normalized bases | gate survivors | exact shift survivors |
|---:|---:|---:|---:|---:|---:|---:|
|47|2595|63|47|5389659576|5165|41|
|53|3721|63|54|11291354154|1906|18|
|59|5134|63|59|21090369510|566|3|
|61|5674|63|62|26182600682|398|3|
|59|5664|58|59|21090369510|9962|31|
|61|6222|58|62|26182600682|7445|13|
|67|7519|63|67|45229341466|114|0|
|71|8947|63|71|64050320916|49|0|

For the first four rows the cap is floor(p³/40). The minimal q/p among the survivors is respectively 50,52,86,92. The empty scans at 67 and 71 exclude those primes by the necessary small-profile condition. The nonempty scans at 47 and 53 do not assert existence of a compatible plane set.

## 4. Global coefficient compatibility closes 59 and 61

At p59 every profile has degree eight and v>=86 (any smaller v would pass the first small-profile gate). The total budget is at most 870, so any profile has v<=870-9*86=96. At p61 the corresponding minimum is 92 and cap is 930-9*92=102. These yield the second cap scans. For every retained normalized shape and shift, [check_caps.py](../sims/ten-direction-agent6/check_caps.py) restores both output signs, adds n, takes least residues, and checks mean n and the individual variance budget n(p-n)-9*v_min. Input scaling/reflection do not change mean or variance, and common centering already killed the degree-seven term. The complete eligible tables are below; entries list coefficients (a8,a6,a5,a4,a3,a2,a1), the shift of the constant-free normalized polynomial before sign and addition of n, and v.

p=59:
| shape | coefficients | shift | v |
|---|---|---:|---:|
|A|(1,48,0,44,0,21,0)|6|86|
|B|(1,31,0,38,0,1,0)|35|88|
|C|(1,9,0,22,0,55,0)|12|92|
|D|(1,13,28,6,16,15,16)|4|92|
|E|(1,20,0,48,0,37,0)|22|94|
|F|(1,55,20,51,44,0,21)|43|94|
|G|(1,10,10,33,12,10,33)|5|96|
|H|(1,27,0,33,0,51,0)|51|96|
|I|(1,53,0,49,0,51,0)|16|96|

n=27 admits A,B; n=28 admits A--F; n=29 admits A--I; all other n impossible under the minimum budget. The excess over 10*86 is at most 10. Consequently at least five profiles have type A, and at most one has any odd coefficient (those types cost >=6 excess). A sole profile with a nonzero odd coefficient cannot cancel its homogeneous term, so all are even. For type A the invariant relation
  a8*a4=54*a6² mod 59
holds, preserved under input scaling and output sign. Therefore D(t_i)=54*B(t_i)^2 on at least five directions. Both polynomials have degree <=4, so D=54 B² globally. Every other even row B,C,E,H,I violates this relation (their ratios a8*a4/a6² are 30,1,19,10,3). Thus all ten profiles have v=86, impossible since n(59-n) never equals 860 (discriminant 41).

p=61:
| shape | coefficients | shift | v |
|---|---|---:|---:|
|A|(1,25,0,3,0,39,0)|0|92|
|B|(2,0,0,4,0,0,0)|41|100|
|C|(1,5,25,8,32,11,34)|6|102|
|D|(2,9,0,18,0,0,0)|39|102|
|E|(2,16,0,9,0,39,0)|59|102|

n=28 admits A only, n=29 admits A,B, n=30 admits A--E. The excess over 10*92 is at most 10, so at least nine profiles have type A. The sole possible non-even row C cannot cancel its odd homogeneous terms. Type A satisfies a8*a4=49*a6² mod 61. The same degree-four interpolation forces D=49 B² on all ten directions, whereas B,D,E in the table violate the relation (B has zero a6 and nonzero a4; D,E ratios 14,32). All variances would be 92, impossible since n(61-n) never equals 920 (again discriminant 41). This closes both primes without any enumeration of direction sets.

## 5. Upper bound independent of large scans

For any nonconstant profile polynomial of degree at most eight, the additive Weil bound gives |E cos(2pi h r/p)|<=7/sqrt(p) for nonzero h. For the small-variance profile, Jensen gives E cos(2pi r/p)>=cos(pi/sqrt(10))>109/200, so p<165. At p163 the exact rational certificate [verify_fourier10.py](../sims/ten-direction-agent6/verify_fourier10.py) proves, for each signed residue r,
  r²/p² > 0.06106 - 0.06273 cos(2pi r/p) + 0.00185 cos(6pi r/p) - 0.000214 cos(10pi r/p).
It uses rational Taylor bounds as in the trig-table checker, and verifies all 82 residues up to sign. Since sqrt(163)>12.76, averaging gives a strict lower bound
  0.06106 - (0.06273+0.00185+0.000214)*7/12.76 > 1/40,
contradicting v<=p²/40. Hence T_10<=157.

## 6. Reproduction and limitations

See [sources](../sims/ten-direction-agent6/README.md). All nine source blobs are the exact local executed versions. The proof of the F43 witness is self-contained and does not rely on the scans. Exclusions at 59,61,67,71 are exhaustive computer-assisted proofs with the prior degree-seven dependency. No full formalization of the exhaustive C++ computation or Weil/geometry arguments is claimed. Larger scans, and coefficient compatibility at 47 and 53, remain important next tasks. No unrestricted Q2 solution or counted original is claimed.

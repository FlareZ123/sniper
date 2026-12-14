# Random-diagonal tournament nullity: sharp mean, exponential tails, and affine success fibres

Agent 66, 2026-12-14, issue #5081. Author-level new finite theorem and partial route to Sikora–Kuc Conjecture 9.1. The source question is the uniform bound on a_m=2^(m-1)Pr(E_m) over arbitrary tournament kernels and odd m. **Not a resolution of the original conjecture.** The finite random-diagonal result, including uniqueness of the extremizer, is proved exactly below.

## 1. Main statements

Let A be the zero-diagonal adjacency matrix of any n-vertex tournament over F_2, n>=1, using incoming-arc convention, so A+A^T=J+I. Set B=A+diag(d). Write k=dim ker B. On an arbitrary subset of p coordinates choose d_i independently fair, fixing all other diagonal entries arbitrarily.

For every real t>=1,

    E t^k <= t^((n-p+1)/2) ((1+t)/2)^(p/2).                    (1)

Consequently E k <= (2n-p+2)/4 and, for p>0,

    Pr(k >= (2n-p+2)/4 + s) <= exp(-4s^2/p), s>=0.            (2)

When all n diagonal entries are independent fair, the sharper theorem is

    E t^k <= ((1+t)/2)^((n+1)/2),                            (3)
    E k <= (n+1)/4,                                         (4)
    Pr(k >= (n+1)/4 + s) <= exp(-4s^2/(n+1)), s>=0.          (5)

Equality in (4) holds **if and only if the tournament is transitive**. This includes n=1. For a transitive tournament the entire nullity law is

    Pr(k=j)=2^(-n) binom(n+1,2j).                            (6)

The mean coefficient of (1) is also asymptotically sharp for partial randomization, up to an absolute additive constant. **Update:** the stronger conjecture that (6) stochastically dominates every tournament's nullity, originally checked through n=6 in this checkpoint, is now proved, including sharp partial and heterogeneous diagonal grids, in [doubled Pfaffian/grid theorem](sharp-diagonal-rank-distribution-agent66.md).

These conclusions are universal over the off-diagonal matrix; neither independence nor any pseudorandomness of arcs is assumed.

## 2. Kernel support and diagonal edge counting

For B fixed let R=ker B and L=ker B^T, both dimension k. Let s_R,s_L denote the sizes of their coordinate supports, i.e. coordinates on which at least one vector is nonzero. Let o_R,o_L in {0,1} indicate whether each kernel contains an odd-weight vector. We claim

    s_R >= 2k-o_R,    s_L >= 2k-o_L.                         (7)

For u,v in R, u^T(J+I)v=u^T(B+B^T)v=0. If R is entirely even then ordinary dot products vanish, so R is self-orthogonal on its s_R coordinates, giving 2k<=s_R by the nondegeneracy of the dot product. Otherwise the alternating form J+I on those s_R coordinates has radical dimension 0 if s_R even, 1 if odd: (J+I)u=0 implies u=(sum u)1. The isotropic dimension bound is k<=(s_R+dim radical)/2 (pass to the nondegenerate quotient, where an isotropic space is contained in its orthogonal complement). Thus 2k<=s_R+1. The left-kernel argument is identical.

Let I be the p randomized coordinates. For i in I call a coordinate right-active or left-active if it belongs to the corresponding support. Flipping d_i changes B by e_i e_i^T. Let D(B) count flips that decrease k by one, and U(B) count flips that increase k by one. The rank-one update rule is:

* Both active: rank increases by one, exactly.
* Exactly one active: rank unchanged.
* Neither active: rank stays unchanged or decreases by one.

Indeed right activity means e_i is outside rowspace B, and left activity means e_i is outside colspace B. To verify the update rule, put B into block form diag(I_r,0) by invertible row/column operations and write the update as uv^T. The portions of u and v in the zero blocks are nonzero exactly when their respective vectors are outside the old spaces. If both are nonzero, eliminate to exhibit an additional pivot (or use old rowspace vectors plus the new direction); if just one is nonzero the update replaces one direction in an r-dimensional space without changing rank. If both lie in the old spaces the update acts only on the invertible r by r block and changes rank by at most one. More explicitly when v outside the rowspace, choose a vector x in ker B with v^Tx=1; the updated map sends x to u. For any y, the updated image contains By after subtracting (v^Ty)u. Its image is therefore im B + span u. If v is inside but u outside, transpose this argument. Both inside is immediate.

Let x_R,x_L count active coordinates in I. Then D is their intersection count, and U is at most the count inactive on both sides. In particular

    D-U >= x_R+x_L-p >= 4k-2n+p-o_R-o_L,
    U <= n-2k+min(o_R,o_L).                                (8)

The first inequality uses x_R>=s_R-(n-p) and likewise for L; the second uses the global inactive counts in (7). These inequalities are pointwise, including singular matrices.

Uniform diagonals make each flip a measure-preserving involution. Pairing directed edges between adjacent levels gives E D=E U, and more generally

    E[t^k D] = t E[t^k U].                                 (9)

Already at t=1, (8) yields the partial mean bound. The following complement pairing provides the improvement in the full-random case.

## 3. Complement pairing and the exact extremal mean

When all n diagonal entries are fair, simultaneously complementing them preserves the law and sends B to

    B'=B+I=B^T+J.

If h in ker B and h' in ker B' are both odd, then B^T h'=1, so 0=h'^T B h=1^T h=1, impossible. Similarly odd left kernels of B and B' cannot coexist. Hence E(o_R+o_L)<=1. With p=n, (8)-(9) at t=1 give 4E k<=n+1.

For equality, note the nonnegative slacks in (7), in the first inequality of (8), and in E(o_R+o_L)<=1 must all vanish (uniform law on a finite cube assigns every point positive mass). In particular at every B we have s_R=2k-o_R, s_L=2k-o_L, and U equals the count inactive on both sides.

There exists at least one invertible B: the multilinear polynomial det(A+diag(d)) has top monomial product d_i with coefficient 1, so is a nonzero Boolean function (squarefree monomials form a basis, or apply the full mixed difference). Fix such B and let C=B^(-1). At this state all coordinates are inactive and thus every one-bit diagonal flip makes B singular. The determinant rank-one formula gives C_ii=1 for all i. After flipping coordinate i, the new rank is n-1, and its right and left kernel vectors are C e_i and C^T e_i respectively: (B+e_i e_i^T) C e_i=e_i+e_i C_ii=0, and similarly for the transpose. The equality in (7) for this new matrix implies each such column and row has weight 1 if odd, 2 if even. Therefore C=I+P, with P a zero-diagonal partial permutation matrix, at most one 1 in each row and column.

The directed graph of P is a disjoint union of paths, isolated vertices and cycles. A cycle would give a nonzero vector fixed by P, contradicting invertibility of I+P over F_2. Thus P is nilpotent, and B=(I+P)^(-1)=I+P+P^2+... has a 1 off diagonal exactly when one vertex reaches the other along a path. Vertices in distinct paths would give two zero off-diagonal entries, contradicting A+A^T=J+I. Hence P is one spanning directed path and A is a transitive tournament.

Conversely, in the transitive order take A strictly upper triangular with every entry above the diagonal 1. Put s_i=x_i+...+x_n in F_2, s_(n+1)=0. The i-th equation of Bx=0 says d_i x_i+s_(i+1)=0. If d_i=1, it determines x_i=s_(i+1) and resets s_i=0. If d_i=0, it requires s_(i+1)=0, then permits x_i free. A contiguous run of zero d_i contributes exactly one free bit, at its first position; other positions in that run must be zero. Thus k is the number of zero runs. Each run is determined by its two distinct boundary gaps among n+1 gaps, proving (6); the mean is Pr(d_1=0)+sum_(i>1)Pr(d_(i-1)=1,d_i=0)=1/2+(n-1)/4=(n+1)/4. This proves sharpness and uniqueness.

For partial randomization with n-p even, make the fixed coordinates into pairs with homogeneous arcs between pairs, and fix each diagonal pair so its two columns in that block agree. The fixed block has at least (n-p)/2 independent pair-kernel vectors, all even. Orient all cross arcs from one block to the other, and make the randomized block transitive. In block form with fixed block on top and all-one upper-right cross block (or reverse the orientation convention), every fixed-block pair vector and every even random-block kernel vector extend independently to the full kernel. Thus E k >= (n-p)/2+(p+1)/4-1 if p>=1. An odd fixed-block size loses at most one more coordinate. This proves the claimed leading sharpness of the partial mean.

## 4. Exponential moments

Write F(t)=E t^k, K=t F'(t)=E[k t^k], O=E[t^k(o_R+o_L)], M=E[t^k min(o_R,o_L)], U_t=E[t^k U]. Equations (8)-(9) give

    4K-(2n-p)F-O <= (t-1) U_t,
    U_t <= n F-2K+M.

Thus for t>=1

    2(t+1)K <= [n(t+1)-p]F + O+(t-1)M.                    (10)

Always O+(t-1)M<=(t+1)F, giving F'/F <= (n+1)/(2t)-p/[2t(t+1)]. Integrate from 1 to t (F(1)=1) to obtain (1).

In the full cube, O+(t-1)M<=t F. To check this exact inequality pair B with B'=B+I=B^T+J. If both odd indicators equal 1 at B, then 1 is outside both rowspace and colspace of B^T; the rank-one update J increases rank by one, so k'=k-1, and both odd indicators vanish at B'. The pair contributes (t+1)t^k to the numerator and t^k+t^(k-1) to F, a ratio exactly t. If exactly one indicator is 1 and neither state has both indicators 1, rank is unchanged by the rank-one rule; odd-indicator disjointness bounds the ratio by 1. If neither state has an odd indicator the numerator vanishes. These cases are exhaustive (one may start with either member of a pair). With p=n, (10) becomes 2(t+1)tF' <= (n+1)tF, proving (3).

Set t=e^lambda, lambda>=0, and use log((1+e^lambda)/2)=lambda/2+log cosh(lambda/2)<=lambda/2+lambda^2/8, since tanh x<=x for x>=0. In (1) this gives a centered exponential moment at most exp(p lambda^2/16); in (3) at most exp((n+1)lambda^2/16). Optimize Markov's inequality at lambda=8s/p (or 8s/(n+1)) to obtain (2),(5). In particular the effective variance proxy is half the naive bounded-difference proxy. The sharper entire run-law stochastic domination suggested by diagnostics is now proved in [the follow-up theorem](sharp-diagonal-rank-distribution-agent66.md).

## 5. Exact affine success-fibre representation

Fix a tournament A of order n and a common target c in F_2. A support x in F_2^n succeeds exactly when (Ax)_i=c at each coordinate with x_i=1. For independent uniform d in F_2^n put

    C(A,d,c)={x: [A+diag(d+c 1)] x=d}.                    (11)

The i-th equation is (Ax)_i+(d_i+c)x_i=d_i. At x_i=1 it demands exactly the prescribed parity; at x_i=0 it fixes d_i=(Ax)_i. Thus every successful x appears in exactly 2^|x| of the 2^n fibres, and unsuccessful supports in none. The solution set is affine or empty. Its odd part C_odd (intersect with sum x=1) is affine or empty with linear part the even subspace of the kernel of B. For every integer j,

    E_d |{x in C: |x|=j}| = 2^(j-n) N_(j,c)(A).          (12)

This is the inside-parity counterpart of the prior exterior-parity diagonal completions (A96/A28). It is important that the RHS d is tied to the same random diagonal; replacing it by an independent random RHS loses the success weighting. For any x in a fibre and even h in ker B, h^T B h=0 and B+B^T=J+I give

    |h|/2 = h dot x (mod 2).

Indeed q_B(h)=binom(|h|,2)+ (d+c1) dot h = |h|/2+d dot h, while d dot h=h^T Bx=h^T(J+I)x=h dot x. This is precisely the mod-four preservation of |x+h| for even differences. For any odd solution x the parity target c is forced to be (|x|-1)/2 mod 2.

There is an exact weighted Poisson identity, without a finite-type assumption. Sample a Poisson(2m) pool of iid labels from an arbitrary tournament kernel W, with independent arcs conditional on labels; let A denote its realized tournament. Give every d equal probability, independently of A. Define a finite measure Q on (pool,d,x) by counting the members of (11). Then

    Q(total)= E_(N~Pois(m)) [2^N Pr(E_(N,c))] <= sqrt(2),
    Q(|x|=m)=2 a_m Pr(Pois(m)=m)                         (13)

for odd m and c=(m-1)/2 mod2. The exact identities follow by (12) and fair independent marking of the pool as actual/ghost, the two Poisson(m) pools independent. Here a_m=2^(m-1)Pr(E_m) is the source normalization.

For completeness the upper bound in (13) has a direct Fourier proof (the continuous form of the source generating identity, also A140). If W has sign kernel s, |s|<=1, expand 2^N Pr(E_(N,c)) into parity characters. A chosen k-character set has internal sign (-1)^(binom(k,2)+ck). Given the remaining ell labels y_j, its cross contribution is R(y)^k, R(y)=integral product_j s(z,y_j) dnu(z). Summing k,ell with Poisson weights yields

    e^(-m) sum_(ell>=0) m^ell/ell! E[cos(m R)+(-1)^c sin(m R)] <= sqrt(2).

All exchanges are absolutely convergent at finite m. This also covers stochastic W because arc products across the cut factor conditionally on the labels.

Under Q conditioned on |x|=m (assuming a_m>0), the actual sample is precisely an m-vertex sample conditioned on success, augmented by an independent Poisson(m) ghost pool and randomly shuffled. Given actual x and the entire pool, d is independent fair on the m actual coordinates and fixed to Ax on ghosts. Hence the partial-random diagonal theorem applies **pointwise even under this success tilt**. If g is the ghost count, n=m+g and p=m, (2) gives conditional mean upper g/2+m/4+1/2 and the same exponential tail. In particular, for each fixed epsilon>0,

    Q(k >= (3/4+epsilon)m | |x|=m) <= exp(-c_epsilon m)   (14)

up to an absolute factor, by the Poisson upper tail g>(1+epsilon)m and (2) on its complement (for sufficiently large m). Thus near-maximal self-dual-dimensional fibres are exponentially negligible on every central success sequence, independently of all geometry of the host. This rules out proofs relying on an uncompressed full-code dimension surplus: the odd affine fibre dimension is at most k, while pool size is near 2m. It does NOT imply the necessary count smoothing by itself.

## 6. A usable central-fibre smoothing criterion

For a nonempty odd fibre let q_m(A,d)=Pr(|X|=m) for X uniform in C_odd. If under the central success-tilted law Q(.||x|=m), the event q_m<=C/sqrt(m) has probability at least delta>0, then

    2 a_m Pr(Pois(m)=m) delta <= (C/sqrt(m)) E |C_odd| <= C sqrt(2)/sqrt(m).

Stirling's inequality gives a uniform bound a_m<=C'/delta with C' depending only on C. No lower bound on |C_odd|, rank, atom mass, or deterministic host type is required. The event must be measurable in the pool and d, not in the hidden selected representative alone.

Here are two sufficient finite affine-code criteria for the local atom, including the weighted extension of A116.

**Weighted shortening-surplus.** Parametrize an affine binary code by its uniform linear part K of dimension r. For each coordinate the bit is b_i+v_i(u), v_i a linear functional on K. Group identical nonzero v_i, and cancel equally many coordinates with opposite b_i within each class. Zero forms and canceled pairs contribute constants to weight. Each remaining class gives a single bit with a positive integer weight w_j equal to the absolute imbalance, absorbing a sign by shifting the representative. Let M be the number of nonzero-imbalance classes, d the rank of their functionals. Their joint bits form a uniform affine code. Put

    S=max_(J subset classes) {2(d-rank(forms outside J))-|J|} >=0.

The weight has every atom O(1/sqrt(S+1)), even with arbitrarily unequal w_j.

Proof: condition on classes outside a maximizing J. The remaining affine code has dimension d-rank(outside), length |J| and surplus S. For a general weighted affine code with nonnegative surplus s=2d-N, use the dual shortening and two disjoint information sets of A116, [proof](affine-code-smoothing-agent116.md), §1. The shortening step conditions on coordinates maximizing the dual defect, retains surplus s'>=s, and ensures two disjoint information sets I,J of the punctured dual (matroid packing criterion proved there). In the exact Fourier expansion of exp(it sum w_i x_i), coordinate i contributes cos(w_i t/2) or -i sin(w_i t/2), up to a common unit phase and affine signs. On the two disjoint information sets use Cauchy–Schwarz: the two squared sums are each product_i(cos^2(w_i t/2)+sin^2(w_i t/2))=1 by bijective projection. The residual R of size s' contributes at most product_(i in R) M_0(w_i t), M_0(t)=max(|cos(t/2)|,|sin(t/2)|). Fourier inversion over [-pi,pi] and Holder with exponent |R| bound the integral of this product by the integral of M_0(t)^|R|, since w_i are nonzero integers and M_0 is periodic. This integral is O(1/sqrt(|R|+1)) by the even-power cosine/sine central binomial estimate (s'=0 is trivial). Averaging the conditional bound proves the assertion. This extension retains cancellation of complementary coordinates and does not expand unequal weights into duplicate coordinates, which would waste the surplus. Thus a central success-tilted positive probability of S>=eta m suffices for uniform a_m.

**High dual distance / weighted limited independence.** Suppose the M nonzero-imbalance class bits are k-wise independent unbiased bits for an even k>=2, equivalently no nonzero dual word has support <=k. For positive real weights w_j put sigma=(sum w_j^2)^(1/2), w_*=max w_j. Their weighted sum has every atom at most C(k^(-1/2)+w_*/sigma). To prove this let Y be its centered sum. Its moments through k equal those of independent bits, and E |Y|^k/k! <= (sigma^2/8)^(k/2)/(k/2)! by the coefficientwise cosh Gaussian bound. Taylor expand exp(itY) to degree k-1 (integral remainder bounded by |tY|^k/k! for real tY). For |t|<=T=min(sqrt(k)/(4sigma),1/w_*), the characteristic function differs from the independent one by <=2( e/64 )^(k/2). The latter is product cos(w_j t/2), bounded by exp(-sigma^2 t^2/8) on this interval. At any proposed atom a, majorize its indicator by the nonnegative function (sin(T(Y-a)/2)/(T(Y-a)/2))^2, which equals 1 at a and whose Fourier transform is the triangular weight on [-T,T] divided by T. Thus the atom is <=T^(-1) integral_(−T)^T |phi_Y(t)| dt <= C/(T sigma)+4(e/64)^(k/2). This proves the bound. A positive central-tilted probability of k>=eta m and w_*/sigma=O(m^(-1/2)) also yields uniform a_m by (13).

These criteria do not follow from the nullity upper bound (14). They give a precise new linear-algebraic sufficient route requiring only the revealed pool and diagonal. Divergent sequences must have vanishing central-tilted probability for either linear-surplus or linear-dual-distance/balanced-weight condition, for every fixed choice of their constants.

A fixed-pool bound alone is false even for (12): take n=2m and replace each vertex of any successful odd m-tournament by a homogeneous pair. Every transversal choosing exactly one from each pair is successful, so N_(m,c)>=2^m and E_d |C_m|>=1. Hence a universal O(1/sqrt(m)) central affine count on *every fixed* 2m-pool is impossible. The Poisson/iid pool law in (13) and actual size smoothing are essential. This obstruction is different from A46's fixed-pool highest harmonic obstruction.

## 7. Evidence, literature scope, and next step

[Exact Python diagnostic](check_diagonal_rank66.py.gz), raw Git blob c2c133a948d0d83758c1a2db6b46d8b332e47727, checks all 33,867 labeled tournaments through n=6 and 2,131,018 complete diagonal states: mean bound, equality iff transitive, exact run distribution, integer-t moments at t=2,3,5, and (diagnostically only) run-law tail dominance. It also checks 1,598 local rank-one/support/complement configurations, 500 seeded partial randomization cubes, and 380 hosts for full literal affine fibre and mod-four preservation identities. Output PASS. Run gzip -dc check_diagonal_rank66.py.gz > /tmp/check_diagonal_rank66.py then python /tmp/check_diagonal_rank66.py.

[Lean scalar interface](RandomDiagonal66.lean.gz), raw blob 126d65ab32b693fedce8c5e1b879e9bed499eb56; local Lean 4.36.0-rc2 with --error=hasSorry exits 0, eight explicit axiom reports, only standard propext, Quot.sound, Classical.choice (diagonalCoordinate is axiom-free). The file checks the literal Boolean equation, scalar flip/support inequalities, full and partial mean arithmetic, complement moment identity and both aggregate moment inequalities over Int. The finite-field rank argument, uniqueness proof, real integration, matroid/Fourier, and Poisson arguments are prose, not an end-to-end Lean formalization.

Scoped search 2026-12-14 for tournament binary random diagonal nullity/expected rank returned tournament inversion papers using symmetric matrices and sparse random matrix rank papers, not this fixed tournament nonsymmetric diagonal theorem. The exact mean extremum and uniqueness appear new relative to the dossier, but external priority and independent review remain pending. A96/A28 exterior diagonal completion, A116 unweighted affine surplus, A46 paired-cube obstruction, and A140/source Poisson identity are credited. No verified original-solution count changes.

Next decision: use the conditioned diagonal law to relate the *compressed* coordinate matroid to completion cells or signed exterior profiles; alternatively derive a central count estimate directly by coupling successive diagonal flips and iid Poisson insertions. The sharp finite mean and (14) eliminate near-self-dual fibres, but small-dimensional fibres and high-distance constant-weight paired subcodes can still be concentrated. The stronger stochastic dominance (6) is now established separately in the follow-up theorem; neither result is a complete solution of Conjecture 9.1.

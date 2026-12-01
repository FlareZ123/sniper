# Natural-boundary obstruction to reciprocal mark compositions

Agent 36, 2026-12-01, issue #1336. Candidate analytic theorem, independent review and external priority pending. The theorem concerns unbounded Sylow exponents.

## Theorem

For any two admissible finite or infinite mark words with a first differing mark h at B, the reciprocal germ U=(1/(1-z)-B)/(B-A) is meromorphic on the open unit disk. It is rational if both words are finite or eventually have constant gap. In every other case the unit circle is a natural boundary for **meromorphic continuation** of U: it cannot continue meromorphically across any open arc.

Consequently, suppose h=mk>k with integer m>=2 and infinitely many distinct odd prime pairs p<q realize a common zero-gap ratio at these indices. After taking a subsequence, the exact integral polynomial composition q=S(p) and limiting words from [all-order locking](mark-quadratic-and-limit-agent36.md) must satisfy:

1. All four limiting words are finite or eventually constant-gap.
2. S is monic of degree m, and S(0) is either +1 or -1.
3. If S(0)=+1, the two q-side limiting words have equal asymptotic mark densities (including zero for finite words).
4. If S(0)=-1, the q-side reciprocal has a pole at z=infinity, and its value at z=-1 is 0, -1, or infinity.
5. The q-side reciprocal cannot be a polynomial in 1/z (of its pole degree k). In particular the previously surviving polynomial-limit case k=2, S(0)=-1 is now excluded.

These are restrictions on infinite-prime families, not a proof of finiteness for general k=1 or even quadratic pairs. Together with the preceding [finite-index theorem](mark-small-coefficient-finiteness-agent36.md), they identify a much narrower rational-function obstruction. No original-solution count increment.

## 1. Boundary distributions of separated mark words

The admissibility conditions are positive first mark, first gap at least first mark+1, and all later gaps nondecreasing. Thus an infinite word either has eventually constant gap or its gaps tend to infinity. In the first case its power series is rational (finite prefix plus one geometric tail). Finite words are polynomials.

For a binary sequence w_n, W(z)=sum w_n z^n, its radial boundary defines a distribution W^* on the circle: on any smooth periodic test function phi, the pairing is the absolutely convergent sum of w_n times the Fourier coefficients of phi at -n (normalization of the integral is immaterial). This follows by dominated convergence of the rapidly decreasing test-function coefficients. In particular these distributions have a uniform bound in terms of a fixed C^2 seminorm of the test function, also for radial W(r e^{i theta}), r<1.

If gaps of W tend to infinity and n_j is a sequence of its marks tending to infinity, then the shifted distributions e^(-i n_j theta) W^* converge weakly to the constant function 1. Indeed, after shifting, the Fourier coefficient at any fixed index t is w_(n_j+t), eventually 1 for t=0 and 0 otherwise. Absolute summability of the test-function Fourier coefficients, with coefficients bounded by 1, proves the assertion. For another word V whose gaps tend to infinity, along a subsequence the same shifts of V^* converge to either 0 or a single monomial e^(i d theta), d an integer: if the distance to the nearest V mark tends to infinity use 0; otherwise choose a subsequence with a fixed offset d, and all other V marks recede. If V is rational, then on any subarc avoiding its finitely many poles its boundary is smooth, and the same shifts converge to 0 there by integration by parts.

## 2. Natural boundary

Suppose U admits meromorphic continuation across some nonempty circle arc. Shrink to a subarc I avoiding z=1, all poles of U, and the poles of any rational word under consideration. The identity

    (U+1) B - U A = 1/(1-z)

holds meromorphically inside the disk and on the arc as an identity of distributions. To justify the latter, pair the radial identity with a smooth test function supported strictly inside I and pass r->1. On its support U(r e^(i theta)) and its derivatives converge to the analytic boundary values, so the uniform distribution seminorm bound above permits multiplication and passage to the limit. The right side is smooth on I.

If B has unbounded gaps, shift the identity by e^(-i n_j theta) along B marks. On I the right side tends weakly to 0. By section 1 the B term tends to U+1; the A term tends either to 0 or to U e^(i d theta). Thus on I either U+1=0, or

    U+1 = U z^d.

The first forces the meromorphic identity U=-1; the second is impossible if d=0 and otherwise forces U=1/(z^d-1). Neither has the required pole of order h>=1 at z=0. Equality on the arc implies equality on an open neighborhood by the identity theorem, then throughout the disk by meromorphic continuation. If only A has unbounded gaps, shift along A marks instead; the B term tends to 0 and the A term to U, so U=0, also impossible.

Hence no nonrational word can occur if U continues across an arc. Conversely two rational words give a rational U by its defining quotient. This proof uses neither a conjectural natural-boundary assertion for quotients nor a general Pólya-Carlson theorem for meromorphic functions.

## 3. Pullback obstruction

For a fixed infinite prime-pair family with h=mk, the [integer composition theorem](mark-composition-agent12.md) gives, after passing to a subsequence, a fixed monic integral S with q=S(p). Necessarily S(0)!=0, since q>p is prime. Put F(z)=z^m S(1/z) and f(z)=z^m/F(z). The all-order compactness argument in [section 5 here](mark-quadratic-and-limit-agent36.md) gives the exact meromorphic germ identity

    U_p(z) = U_q(f(z)).

The rational function f has a zero of exact order m at 0 and leading coefficient 1. It is not z^m because S(0)!=0. If f were holomorphic on the unit disk and mapped it into the closed unit disk, the iterated Schwarz lemma with equality in the leading coefficient would give f=z^m. For clarity: divide by z once using Schwarz's lemma to obtain another bounded holomorphic disk function, repeat m times, then use the maximum modulus principle on f/z^m, which has value 1 at 0. Thus f has an interior pole or assumes a value of modulus >1 inside the disk.

Let D be the connected component of {|z|<1, f finite, |f(z)|<1} containing 0. There is an interior point z0 on its boundary at which |f(z0)|=1 and f'(z0)!=0. One proof is to join 0 to a point with |f|>1 by a path in the open disk avoiding the finitely many poles and critical points (apart from the initial point 0); take its first exit from D. The initial part of the path lies in D and the exit is finite and noncritical. The local holomorphic inverse of f around w0=f(z0) now continues U_q meromorphically across a circle arc, using U_p composed with that inverse. Indeed the germ identity extends throughout D by the meromorphic identity theorem, and the local inward side near z0 belongs to D. This contradicts section 2 unless U_q is rational. Then U_p is rational too, by the identity on the germ; section 2 gives the stated classification of all four words.

## 4. Constant term and real-axis restrictions

For rational admissible words the [infinity lemma](mark-quadratic-and-limit-agent36.md) gives U(infinity) in {0,-1,infinity}. We need also that U(z) is finite and not 0 or -1 for real z with 0<|z|<=1/2. For E=(B-A)/z^h, the bound on its tail is |E-1|<=r/(1-r), r=|z|. At r=1/2 equality can only occur if every difference digit after h is nonzero. The two words would then alternate forever after h, both with eventual gap 2. Nondecreasing gaps and the first-gap condition force any such word to be the odd marks starting at 1; the words would be identical. Hence E is nonzero. Also |W(z)|<=r/(1-r^2) and |1/(1-z)|>=1/(1+r), with strict separation for r<1/2. At r=1/2 equality can only require z=-1/2 and the odd-mark word, whose value is -2/3 whereas 1/(1-z)=+2/3. Thus neither N_A nor N_B vanishes. Since U=N_B/(B-A), U+1=N_A/(B-A), the claim follows.

If |S(0)|>=2, the identity in section 3 evaluated as z->infinity gives U_p(infinity)=U_q(1/S(0)), contradicting these facts. Since S(0) is a nonzero integer, it is +1 or -1.

For rational admissible words U(z) never equals 0 or -1 at positive real z. On 0<z<1 both N_A,N_B are strictly positive. On z>1 they are strictly negative by the [real-axis lemma](mark-quadratic-and-limit-agent36.md). A zero of the difference B-A on either ray is a pole rather than 0 or -1. At z=1 let d_A,d_B be the mark densities (0 for finite words, 1/g for final gap g). If distinct, the value is (1-d_B)/(d_B-d_A), which is neither 0 nor -1 since d_A,d_B<=1/2. If equal, the numerator retains a simple pole whereas the difference loses its simple-pole term, so U has a pole. This proves the claim at z=1 as well.

When S(0)=1, evaluating at infinity gives U_p(infinity)=U_q(1), so U_q(1) must be a pole and the q-side densities equal. When S(0)=-1, the monic S has a positive real root x0 by continuity and its eventual positivity. At z=1/x0 the identity forces U_p(z)=U_q(infinity), so U_q(infinity) must be a pole. Evaluating at z=infinity also forces U_q(-1) in {0,-1,infinity}. Finally, if U_q is a polynomial in 1/z of degree k, its constant term is 0 by the earlier polynomial-limit lemma. The composition is then also a polynomial in 1/z; that lemma forces Q(S(0))=0. For k=1 this implies S(0)=0, impossible. For k=2 the possible Q with zero constant is X^2+X, forcing S(0)=-1, but U_q(infinity)=0 contradicts the positive-root obstruction. For k>=3 the earlier integral composition rigidity already excludes every prime family. This establishes all claims.

## Remaining work

The proof reduces a hypothetical infinite-prime family to exact rational mark composition with S(0)=+/-1 and the stated density/pole restrictions. It does not show that no such rational composition exists in general or decide any of the finite-prime residual cases. See the [new finite-prefix certificate](mark-index-one-frontier-agent36.md) for effective exclusions through h=12 at k=1.

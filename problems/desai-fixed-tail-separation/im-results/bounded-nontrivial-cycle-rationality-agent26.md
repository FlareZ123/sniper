# Rationality with bounded nontrivial cycle count, arbitrary fixed-point population

Agent 26, 2026-12-06. Companion to Desai problem #4097; no new original-problem count. This strengthens the bounded-cycle-count criterion to arbitrary growing fixed-point populations. It is not a classification of unrestricted cycle types. All assertions concern eventual rationality over Q on an arbitrary unbounded subset S of positive integer sizes n.

## Main theorem

Let μ(n) be a partition of n with at most R parts of size at least 2, where R is fixed; the number of parts of size 1 is unrestricted. Write f_k(n) for the strong separation probability for one marked block of size k in a product of an n-cycle and a uniformly random element of class μ(n). The following are equivalent.

1. For each fixed k≥2, f_k(n) agrees with a rational function of n for all sufficiently large n in S (the threshold may depend on k).
2. The same holds for every fixed marked composition.
3. Exactly one of the following descriptions holds eventually on S:
   - the multiset of nontrivial cycle lengths is fixed;
   - the nontrivial cycle lengths consist of a fixed multiset ρ of lengths at least 2 and one length L(n)=a n+b, a,b rational, a>0, with fixed parity. The fixed-point count is n−|ρ|−L(n), which need not be bounded.

Here all admissibility conditions (integral lengths, nonnegative fixed-point count) are understood on S. The result uses no preliminary growth-rate, affine-parameter, residue-class, or fixed-tail assumptions. In particular two or more arbitrarily slowly diverging nontrivial cycle lengths cannot occur under rationality, even if the remaining points are fixed points.

## Inputs from the preceding companion proofs

Set u=(1+y)/2, v=(1−y)/2, F_l(y)=u^l−(−1)^l v^l and T_μ(y)=∏_{l in μ}F_l(y). F_1=1. Each F_l has nonnegative coefficients summing to one, is positive on (0,1], and has parity l+1 mod 2. Write ε for the number of even lengths modulo 2. Then T_μ(−y)=(−1)^ε T_μ(y). As proved in [the beta-adjoint companion](involution-rationality-agent26.md), eventual rationality of f_2,f_3 forces ε eventually constant, and eventual rationality of all f_k implies that each half-moment

J_m(n)=∫_0^1 y^m T_μ(y)dy,     m=ε, ε+2, ε+4, ...

is eventually a rational function over Q of n. Indeed the adjoint moment inversion obtains ∫_{−1}^1 (1+y)y^q T_μ dy from the first q+2 marked laws; for q even this equals 2J_{q+ε}. Conversely rationality of all full polynomial moments yields rationality of every fixed marked composition by that same beta-adjoint formula. These inputs are valid for arbitrary μ, not only involutions.

## 1. Nontrivial support is bounded or of linear order

Let M be the sum of all nontrivial lengths. For M≥2, on 0≤y≤1 each F_l≤2u^l. Thus J_ε≤2^{R+1}/(M+1). For y≥1−1/M≥1/2 we have v/u≤1/3 and F_l≥(8/9)u^l for l≥2. Also u^M≥1/2 by Bernoulli and y^ε≥1/2. Integration over this interval gives J_ε≥(8/9)^R/(4M). In particular J_ε>0.

If M is bounded along an unbounded subsequence and tends to infinity along another, the rational function J_ε would have both a positive lower bound and limit zero along different subsequences, impossible. Therefore either M is eventually bounded, or M→∞ on S. In the latter case J_ε→0, so its nonzero rational expression has leading order C n^{−h} with integer h≥1 and C>0. The lower bound J_ε≥c/M≥c/n forces h=1, and the two bounds then imply M=Θ(n).

In the bounded case there are finitely many possible T_μ, independent of fixed points. Each J_m ranges over a finite set and is eventually rational, hence eventually constant (one value occurs infinitely often and a rational function agreeing with that value infinitely often is identically constant). Let D be a common degree bound for these T_μ. The finitely many moments J_ε,J_{ε+2},...,J_{ε+2D} distinguish all polynomials of parity ε and degree at most D: their difference P, if these moments vanish, is orthogonal to itself since P is y^ε times a polynomial in y² of degree at most D. Then ∫P²=0. Thus T_μ is eventually fixed.

The product T_μ uniquely determines the multiset of nontrivial lengths. To see this, for l≥2 the finite zeros of F_l are the Möbius images y=(1+z)/(1−z) of the nonidentity lth roots of unity, with multiplicity one. If two products of F_l differ in multiplicities, take the largest length l with differing multiplicity; a primitive lth root gives a differing zero multiplicity, since all larger length contributions cancel and no smaller length vanishes there. Contradiction. The empty multiset is covered as T=1. This proves case 3(a).

## 2. Extract arbitrary subsequences, and recover the total divergent length exactly

Suppose M→∞, hence M=Θ(n). From ANY unbounded subsequence of S, pass to a further unbounded subsequence on which the number of nontrivial cycles is constant, and after ordering their lengths each is either eventually fixed or tends to infinity. This is possible by finitely many integer-sequence subsequence selections. Denote the fixed tail by ρ, A(y)=∏_{l in ρ} F_l(y), and the diverging lengths by L_1,...,L_r, r≥1, with N=∑L_i=M−|ρ|=Θ(n). Write e_ρ for the parity of A. The parity condition gives s=(−1)^{N+r}=(−1)^{ε−e_ρ}, constant along the subsequence.

Separate the empty and full choices in the product expansion:
B(y)=A(y)[u^N+s v^N],
T(y)−B(y)=A(y) Σ_{∅≠I⊊[r]} (−1)^{|I|+Σ_{i∈I}L_i} u^{N−Σ_{i∈I}L_i} v^{Σ_{i∈I}L_i}.
Both T and B have parity ε. For m≡ε mod 2,
∫_0^1 y^m B(y)dy = ∫_{−1}^1 y^m A(y)u^Ndy = R_m(N),
where R_m(X)=2Σ_{j≥0} c_j/(X+j+1), with the finitely many c_j in (2u−1)^m A(2u−1)=Σ c_j u^j. Since A(1)=1, Σ c_j=1, so R_m(X)=2/X+C_m/X²+O(X^{−3}), C_m=−2Σ c_j(j+1)∈Q.

Every interior subset exponent h lies between min L_i and N−min L_i. Since |y^m A(y)|≤1 on [−1,1],
|∫_0^1 y^m A(y)u^{N−h}v^hdy| ≤ 2/[(N+1) binom(N,h)].
The bound follows by extending the positive beta integral to u∈[0,1]. For any fixed integer K≥1, eventually both h,N−h≥K, and binom(N,h)≥binom(N,K) by symmetry and unimodality. Thus, for each fixed m, J_m(n)−R_m(N(n))=O(n^{−B}) for every fixed B>0. This uses only min L_i→∞; even logarithmically or more slowly diverging lengths are allowed. There are at most 2^R interior summands.

Write the eventual rational J_ε(n)=j_1/n+j_2/n²+O(n^{−3}), with j_1>0, j_1,j_2 rational. Since N=Θ(n), comparison with 2/N+O(n^{−2}) first gives N=a n+O(1), a=2/j_1. Setting N=a n+w, bounded w, and comparing second coefficients gives
w=(C_ε−j_2 a²)/2+O(1/n).
Consequently N=a n+b+O(1/n), with a,b rational. Since N,n are integers, N−a n−b lies in a fixed discrete rational lattice, and is therefore exactly zero eventually along this subsequence. This is an exact affine recovery, not an asymptotic assumption.

Now R_m(a n+b) is rational in n, and J_m−R_m(a n+b) is smaller than every inverse power along the subsequence. A nonzero rational function has a nonzero leading Laurent coefficient at infinity, so this rational difference is identically zero for each fixed m. In particular any finite list of these moment identities holds exactly on the sufficiently large selected subsequence.

## 3. Exclude two or more diverging cycles

Suppose r≥2. For y∈(0,1), divide T−B by the positive A(y)u^N. The result is a nonzero polynomial in t=v/u∈(0,1) with at most s_0=2^r−2 distinct monomials. Nonzero follows because the coefficient at the smallest exponent l=min L_i is −(−1)^l times its positive multiplicity; no subset of two or more lengths can have that exponent. The polynomial has at most s_0−1 positive roots, by Descartes' rule (or by repeated differentiation after dividing by its lowest power and using Rolle's theorem). Therefore T−B has at most s_0−1 sign-changing roots in (0,1). If those roots are y_i, choose the overall sign of the polynomial Q(y²)=∏_i(y²−y_i²) such that y^ε Q(y²)(T−B) is nonnegative on (0,1). It is positive on some open subinterval, so its integral is strictly positive. But the first s_0 moment identities obtained in section 2 imply this integral is zero since deg Q≤s_0−1. Contradiction.

Hence r=1 for every extracted subsequence. Along that subsequence the sole divergent length is L=N=a n+b and its parity is fixed by ε and ρ. The endpoint baseline is then exactly T.

## 4. Global uniqueness of the extracted descriptions

It remains to prevent different fixed tails or affine laws on different subsequences. Suppose two extracted descriptions are (A_i,a_i,b_i,s_i), i=1,2, with a_i>0. For every fixed m≡ε mod 2, the rational expressions R_{i,m}(a_i n+b_i) agree identically because both agree with J_m(n) on unbounded subsequences. For real n sufficiently large set L_i=a_i n+b_i>0 and extend
T_i(n,y)=A_i(y)[u^{L_i}+s_i v^{L_i}]
to 0≤y≤1 with its usual real powers. The reflection identity and integral evaluation in section 2 remain valid for every such real n because the integrals of u^{L_i+j} converge. Thus all half-moments of T_1−T_2 with indices ε+2j vanish, for each real n sufficiently large (all denominators L_i+j+1 are positive). By polynomial approximation in y², the continuous difference vanishes identically: if its integral against y^ε times every polynomial in y² is zero, approximate the difference itself uniformly by such polynomials in y² without the weight and obtain ∫y^ε(T_1−T_2)^2=0.

Fix y∈(0,1). Here v/u<1 and A_i(y)>0, hence
T_i(n,y)=A_i(y)u^{a_i n+b_i}(1+o(1)).
Equality as real n→∞ first gives a_1=a_2 (otherwise the ratio tends to zero or infinity), then A_1(y)u^{b_1}=A_2(y)u^{b_2}. The latter identity extends by real analyticity to −1<y<1 after cancellation of the common positive power, yielding A_1(y)=A_2(y)u^{b_2−b_1}. As y→−1 from above, A_i(−1)=±1 are nonzero; therefore b_1=b_2, then A_1=A_2. The primitive-root argument of section 1 gives identical tails and ε fixes s_1=s_2. Thus all extracted descriptions are the same.

At least one description exists. If it failed on infinitely many n in S, extract from those exceptions as above; their eventual description would have to be identical, contradiction. This proves eventual case 3(b), not just an infinite subsequence result.

## 5. Sufficiency

In case 3(a), T is a fixed polynomial and all full polynomial moments are constant. In 3(b), T=A[u^L+s v^L] with A fixed and L affine, s fixed. For any polynomial P(y), substitute u=(1+y)/2 in the first endpoint integral and v=(1−y)/2 in the second. Both integrals are finite linear combinations of 1/(L+j+1) with fixed rational coefficients, hence rational in n. The beta-adjoint formula for any fixed marked composition proves 2; 2 implies 1 directly.

## 6. Further mixed-population extension under affine short multiplicities

Here is a separate conditional parameter theorem, not an unconditional classification. Suppose, on S, all nontrivial lengths are either in a fixed finite set {2,...,D}, with counts c_l(n)=a_l n+b_l rational affine eventually, or are r≥1 specified lengths L_i(n)→∞, r fixed. No rate or affine assumption is made on these diverging lengths. If all fixed marked laws are eventually rational, all a_l=0, r=1, and the remaining length has an affine law of fixed parity as above.

Proof. Each slope a_l is nonnegative by nonnegativity on the unbounded S. If all vanish, apply the main theorem. Suppose one is positive. Write N=ΣL_i, T_short=∏_{l=2}^D F_l^{c_l}, x=1−y. For a fixed l≥2, F_l is strictly increasing on (0,1], F_l(1)=1, F_l'(1)>0 and F_l(y)<1 for y<1. Hence F_l(y)≤exp(−δ_l(1−y)) on [0,1] for some δ_l>0: near 1 use the derivative, and on a compact interval away from 1 use the strict maximum bound. The growing count gives 0≤T_short≤e^{−δ n x} for sufficiently large n, δ>0. All reflected terms (including the full subset) in the long product have v^h with h≥min L_i→∞ and u^{N−h}≤1; multiplying by T_short and integrating gives O(n^{−B}) for every B by bounding v^h≤(x/2)^K for fixed K and integrating x^K e^{−δ n x}. Thus J_m differs superpolynomially from K_m=∫_0^1 y^m T_short(y)u^Ndy.

Let μ_l=F_l'(1), γ_l=(F_l''(1)−μ_l²)/2, rational constants. Near x=0, the logarithm of T_short u^N equals −A_n x+B_n x²+O(n x³), where
A_n=N/2+Σ c_l μ_l,   B_n=−N/8+Σ c_l γ_l.
A_n=Θ(n) and B_n=O(n) by positive slope and 0≤N, c_l≤n. Uniform Taylor expansion and localization give
K_m=1/A_n−m/A_n²+2B_n/A_n³+O(n^{−3}).
For precision, take the cutoff x=n^{−2/3}. Beyond it the exponential bound gives exponentially small error. On the interval below it, expand exp(B_n x²+O(n x³))=1+B_n x²+O(n x³+n² x⁴) uniformly, and (1−x)^m=1−m x+O(x²); the integrated remainders against e^{−A_n x} are O(n^{−3}), using the elementary gamma integrals. The cross terms with −m x and B_n x² are O(n^{−3}) as well. Extending those integrals to infinity costs exponentially small error.

By these bounds J_ε=Θ(n^{−1}), and its rational expansion j_1/n+j_2/n²+O(n^{−3}) implies first A_n=n/j_1+O(1). Since the c_l are affine, N=a n+O(1) with rational a; N→∞ forces a>0. Then B_n=B n+O(1) for rational B, and putting A_n=H n+z (H=1/j_1, z bounded) and comparing second coefficients gives z=−ε+2B/H−j_2 H²+O(1/n). Thus N=a n+b+O(1/n) with rational b; integrality gives exact affine N eventually.

Choose a sufficiently large n_0∈S and a positive common denominator D_0 of all slopes, t=(n−n_0)/D_0. Then K_m=∫_0^1 y^m H_0(y) F(y)^t dy where
H_0(y)=u^{N(n_0)}∏F_l(y)^{c_l(n_0)},    F(y)=u^{a D_0}∏F_l(y)^{a_l D_0}.
These are polynomials with nonnegative coefficients summing to one; F is strictly increasing on (0,1], F'(1)>0. Rational J_m and the superpolynomial error imply the entire-kernel condition for m=ε,ε+2 exactly as in the [bounded-length analytic obstruction](bounded-length-rationality-agent26.md): s=−log F(y), inverse branch Y(s) near s=0 with Y(0)=1, and the two kernels h_m(s)=−Y'(s)Y(s)^m H_0(Y(s)) have entire extensions. Indeed their Taylor derivatives are the Laurent coefficients of the rational asymptotic expressions, so have at most geometric growth. The quotient Z=h_{ε+2}/h_ε is meromorphic and equals Y² near zero.

Because some a_l>0 and a>0, F has the distinct root −1 from u, and at least one root from a positive-power F_l (none at −1, since F_l(−1)=±1). The positive coefficient polynomial F has both even and odd powers: multiplication by the nonzero binomial u^{a D_0} ensures adjacent nonzero coefficients. Write F(y)=F_e(y²)+y F_o(y²) with F_o nonzero. Then the meromorphic function (e^{−s}−F_e(Z(s)))/F_o(Z(s)) extends Y(s), and the polynomial identity F(Y(s))=e^{−s} holds meromorphically everywhere. It rules out poles of Y, and bounds its growth by an exponential of O(1+|s|) using the polynomial's leading term. Hence Y is nonconstant entire omitting two distinct roots of F, impossible by Little Picard (or the elementary finite-exponential-growth two-omitted-values argument supplied in the preceding analytic companion). Contradiction. This proves the conditional extension. It does NOT assert that the short multiplicities are necessarily affine in this mixed regime; recovering them without a priori affine assumptions remains open except for the one-long-cycle/involution result.

## Reproducibility and status

Run `python sims/check_bounded_nontrivial_agent26.py` from the problem directory with the earlier beta checker alongside it. Exact Fraction checks: 4,041 endpoint/interior moments, 394 nonzero sparse-interior detections, and 500 exact two-term affine inversions, all PASS. The tests diagnose the formulas and finite moment discrimination, not the general eventual theorem or analytic extension. The proof uses the previously established beta-adjoint identity, elementary beta integrals, rational asymptotics, polynomial approximation, and (in section 6 only) the earlier entire-kernel argument. No claim of full Lean formalization; independent mathematical review and external priority assessment remain outstanding. This is a new companion classification, not a second count of the original Desai problem.

The unrestricted regime with multiple diverging lengths AND non-affine growing short populations remains a natural frontier. The main new technique is to recover total divergent length by just the first two asymptotic coefficients, then eliminate the interior subset sum with sparse sign-change orthogonality rather than assuming any growth law for individual cycles.

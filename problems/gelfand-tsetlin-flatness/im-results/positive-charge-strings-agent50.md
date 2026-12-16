# Positive-charge strings and factorial-scale modular JM defects

Agent 50, issue #4305, 2026-12-09. Author-level theorem and analytic proof; independent review requested. Extends [A12's conditional-trace theorem](conditional-trace-agent12.md), not a new count of the already verified negative original MO 497831.

## Theorem

Fix a prime p, O=Z_p (the p-adic integers), K=Q_p, k=F_p. Put A_n=O[S_n] and D_n=O[J_1,...,J_n], where J_j=sum_{h<j}(h j). Write I_n for the number of involutions of S_n, equivalently the total number of ordinary standard tableaux of size n. Let
D_n(k)=k[J_1,...,J_n] inside k[S_n], and delta_n=I_n-dim_k D_n(k).

For a source residue multiset beta, let b_beta be the integral central projector onto that multiset. For a residue i, let d be its charge (#addable i-boxes minus #removable i-boxes), constant across all shapes in beta. If d>0 and 1<=s<=d, put x_t=J_(n+t)-i, e=b_beta product_(t=1)^s e_i(J_(n+t)), and B={x^a: 0<=a_t<=d-t}. Then

1. The O-module map F:(b_beta D_n)^B -> eD_(n+s), (f_a) -> sum_a e x^a f_a, has an explicit O-linear left inverse taking values in (b_beta D_n)^B. It restricts to a split injection for each source residue word w of multiset beta into the sector w i^s. Its reduction on any source modular subspace C of b_beta k[S_n] also gives an injection C^B -> k[S_(n+s)]. In contrast with the previous no-removable string theorem, **same-residue removable boxes are allowed without restriction**.
2. If delta(w) is ordinary tableau count minus modular image dimension of the word w, then delta(w i^s) >= (d)_s delta(w), where (d)_s=d(d-1)...(d-s+1). Modular image dimension also grows by at least this factor. It is important that the order injection is split, not merely the modular image injection.
3. For each fixed p,
   log dim_k D_n(k) = (1/2)n log n + O_p(n).
   If delta_m>0 at any one size m, then
   log delta_n = (1/2)n log n + O_(p,m)(n).
   In particular, eventually delta_n >= I_n exp(-C_(p,m)n) and log(delta_n)/log(I_n) -> 1. This is a logarithmic-scale statement, not an assertion that the defect fraction tends to one, nor an exact dimension.
   The same conclusions hold after any field extension of F_p. For p=3,5 the positive initial defect is independently established in this dossier. For all p>=5 and p=2 it follows from A23's and A96's eventual failure theorems respectively, conditional on their pending independent verification. This new amplification does not depend on their specific initial counterexample construction.

## 1. Integral projectors and source trace

Ordinary simultaneous JM eigenvalues are tableau contents, and distinguish standard tableaux, so K tensor D_n has dimension I_n and D_n is finite free over O. For a fixed JM element, the product over its distinct integer content eigenvalues annihilates it. Grouping factors by residue gives pairwise comaximal monic polynomials over O, hence integral orthogonal residue projectors e_i(J_j) by CRT. Their commuting products give the word projectors e_w. Summing e_w over words with multiset beta gives b_beta, central since the content multiset depends only on the ordinary final shape. Orthogonality and all identities can be checked over K because the integral group algebra is torsion-free.

Let E:A_(n+s)->A_n discard all permutations not fixing the tail pointwise. It is a bimodule map. For z commuting with A_n, E(z) is central; on the ordinary simple of shape lambda its scalar is

sum_(mu) f^mu / ((n+1)...(n+s) f^lambda) * Tr_(lambda->mu)(z),

by applying the coefficient-of-identity trace to the primitive source central idempotent and comparing regular multiplicities. Here f^lambda is the hook-length dimension and the trace on the right is on the skew-tableau multiplicity space.

Write A and R for all addable/removable contents of lambda. The weight of adding content c is

w_c = f^(lambda+c)/((n+1) f^lambda) = product_(r in R)(c-r)/product_(a in A, a!=c)(c-a).

For completeness, use finitely many shifted beta numbers b_j=lambda_j+L-j; the hook dimension is n! product_(j<k)(b_j-b_k)/product_j b_j!. Replacing b_j by b_j+1 gives the ratio, and cancellation of consecutive beta-number factors telescopes to the displayed corner formula. Thus the rational partial-fraction identity is

R_lambda(u)=product_(r in R)(u-r)/product_(a in A)(u-a)=sum_(c in A) w_c/(u-c).

Adding c changes the beta occupancy at c-1 and c. The corresponding change of addable-minus-removable boundaries at c-1,c,c+1 gives R_(lambda+c)/R_lambda=(u-c)^2/((u-c-1)(u-c+1)). These statements also hold for the empty partition.

Set mu_l=sum_(c in A_i) w_c(c-i)^l, where A_i comprises the addable contents congruent to i. This is the ordinary scalar of E(e_i(J_(n+1))(J_(n+1)-i)^l); it lies in O by integrality of a central eigenvalue of a finite free O-algebra. Group the partial fractions by residues. Each grouped summand has monic denominator and integral numerator, since the first #A_i shifted moments determine its numerator. After reduction, summands for other residues have no pole at i, while the full rational function reduces to product_j(u-j)^(-d_j), with d_j the charge of j. Consequently the i-summand has pole of exact order d at i if d>0; it is proper with denominator a power of u-i. Expanding at infinity in u-i proves

mu_(d-1) mod p != 0, and mu_l mod p = 0 for l>=d.                 (1)

This argument includes lambda with removable i-boxes (compare A12, Section 2).

## 2. Integral crossing operator

Within eA_(n+s), use t_j=(n+j,n+j+1) for 1<=j<s, and eta_j=x_(j+1)-x_j. Each t_j preserves e: in ordinary seminormal form it only mixes the two adjacent orders of labels of equal residue. All same-residue addable boxes initially available are mutually incomparable, and adding one changes boundaries only at c-1,c,c+1. As p>=2, it removes just its own original addable i-box from A_i and creates no new addable i-box. Thus the selected paths are exactly ordered distinct s-tuples of initial A_i, and all their permutations are valid. In particular every eta_j has nonzero eigenvalues divisible by p and is nilpotent modulo p; 1+eta_j is a unit integrally by completeness (equivalently the determinant of its regular multiplication is a unit).

With identity e in the corner, define
tau_j=(1+eta_j)^(-1)(1-eta_j t_j),
P_j=(1+eta_j)^(-1)(1+t_j).
The degenerate affine Hecke relations t_j x_(j+1)=x_j t_j+1 and t_j x_j=x_(j+1)t_j-1 follow directly from the transposition sums. They give tau_j^2=1, tau_j interchanges x_j,x_(j+1), fixes all other x's, and 1-tau_j=eta_j P_j. Indeed t_j eta_j=-eta_j t_j+2, and (1-eta_j t_j)^2=1-eta_j^2. The operators commute with the source A_n (including b_beta).

Over K each tau_j acts as a pure swap on the selected paths. For a reduced adjacent-transposition word of length l, the coefficient of the completely swapped path in the corresponding t-product is the product of off-diagonal coefficients: omitting any swap cannot reach a permutation of length l. This coefficient is independent of the chosen reduced expression by the group law. In tau-products the additional scalar factors multiply over oriented inverted pairs (each crossed once), so are also independent of the chosen reduced expression. Together with tau_j^2=1 this proves the symmetric-group action. Over K the P_j are the crossed-product divided differences eta_j^(-1)(1-tau_j). They satisfy commuting distant and three-term braid relations: expanding on three variables gives the alternating sum divided by their three positive differences for either length-three word. For a longest permutation w0 take P as the product of the P_j in any reduced expression. Braid independence and right anti-invariance P tau_j=-P show all crossed-product coefficients are alternating signs times one scalar. The longest coefficient is sign(w0)/Delta, since each positive-root difference occurs once along a reduced word, where Delta=product_(r<t)(x_t-x_r). Hence

P=Delta^(-1) sum_(sigma in S_s) sign(sigma) tau_sigma.

The diagonal on an ordered path C is precisely 1/Delta(C); all other tau_sigma move the path. Crucially, P itself is integral by its original product formula, which requires only inverse units. This is the same crossing construction as A12, now without a no-removables hypothesis.

## 3. New Gram argument allowing removables

By the corner update identity, the weight of an ordered distinct tuple C=(c_1,...,c_s) of A_i is

w_C=product_t w_(c_t) * product_(r<t) (c_t-c_r)^2/((c_t-c_r)^2-1).

Form the central Gram matrix G_(a,b)=E(e x^(a+b) P), for a,b in B. Its entries lie in b_beta Z(A_n), since E is a bimodule map and the crossed trace commutes with the source. Its scalar at lambda is sum_C x^(a+b) w_C/Delta(C), where x_t=c_t-i.

Define the tensor moment functional L(x^v)=product_t mu_(v_t). The preceding scalar equals

L( x^(a+b) Delta(x) product_(r<t)((x_t-x_r)^2-1)^(-1) ).          (2)

The equality extends the sum to all tuples, including repetitions, because the remaining Vandermonde numerator vanishes on repetitions. Every reciprocal factor expands as a p-adically convergent geometric series since all x_t belong to pO. Even if individual weights w_c have negative p-adic valuation, they form a finite list with valuations bounded below, so passage from the finite tuple sum to the convergent expansion is valid. Every polynomial tensor moment is integral by (1).

Let L0=sum_(t=1)^s(d-t)=s(d-1)-binom(s,2). Modulo p a nonzero monomial contribution must have every exponent <=d-1, by (1). Thus G_(a,b)=0 mod p when |a|+|b|>L0. At equality only the constant term of the interaction product in (2) contributes, and the scalar is (-1)^binom(s,2) mu_(d-1)^s times the coefficient of product_t x_t^(d-1) in x^(a+b)Delta.

Order the rows a and columns labeled a' by (total degree, lexicographic order), with actual column exponent b_t=d-t-a'_t. If the row has larger total degree than a', its scalar is zero. At equal degrees, a surviving Vandermonde term corresponds to a permutation pi of {0,...,s-1} with
pi_t = t-1-(a_t-a'_t) (one-based t).
If a is lexicographically larger than a', then at the first differing t the value pi_t is <t-1, already used at the preceding coordinates where pi_j=j-1. Impossible. On a=a' the identity permutation contributes coefficient 1. Hence the reduced scalar matrix in these ordered, complemented coordinates is upper triangular with common nonzero diagonal (-1)^binom(s,2) mu_(d-1)^s, by (1).

This proves a central unit determinant for G on each source ordinary shape, with no restriction on the removable i-boxes. The determinant acts on the whole b_beta regular module over O with unit determinant, because its scalar at every ordinary simple is a unit. Its inverse is central and integral (invert its regular multiplication). Thus G has inverse over b_beta Z(A_n). The integral JM center theorem, also proved by the triangular class-sum argument in [A96's intertwiner note](double-coset-intertwiner-agent96.md), puts the central entries and their inverse in D_n. The direct calculation (2), rather than a square Vandermonde evaluation matrix on all addable boxes, is what accommodates the extra removable boxes.

For v in eD_(n+s), extract the tuple (E(e x^b v P))_b. This is in (b_beta D_n)^B: expand v as sums of source JM polynomials times tail polynomials times e, and the coefficient projections of the tail operators times P are central. The extracted tuple applied to F(f) is G f. Applying G^(-1) gives an integral left inverse. The argument commutes with multiplication by e_w, which is a source element and commutes with tail operators. It also works in the full source group algebra and after reduction, proving the modular injection for arbitrary C. This completes assertion 1.

## 4. Defect multiplication

The word order e_w D_n is free of rank the number of ordinary standard tableaux of word w. Its specialization map to e_w k[S_n] has image the word's JM algebra; its kernel K_w therefore has dimension delta(w). The integral split injection in assertion 1 induces an injective map (e_w D_n/p e_w D_n)^B into e_(w i^s) D_(n+s)/p e_(w i^s) D_(n+s). Any representative of K_w belongs to pA_n and multiplication by the integral tail operators belongs to pA_(n+s). Thus the injection restricts to K_w^B -> K_(w i^s), giving assertion 2. This does not assume that D_n is saturated in A_n; such an assumption would negate the very defect being studied.

## 5. From positive strings to factorial-scale growth

Use the infinite beta set {lambda_j-j}. For residues r=0,...,p-1, the empty runner contains positions r+pj with j<=-1. Let t_r be its net increase in occupied positions relative to empty; sum t_r=0. Packing runner r to j<=t_r-1 gives the p-core kappa, depending only on the vector t. The core size is

q=|kappa| = sum_r [r t_r + p t_r(t_r-1)/2] = (p/2) sum_r t_r^2 + sum_r r t_r,

by summing the signed bead positions (the same formula applies to negative t). Each downward displacement in an unpacked runner contributes p boxes, so w=(n-q)/p is a nonnegative integer. The residue multiset determines t by the individual additions below, so all source shapes have the same q,w. The charge is d_i=t_(i-1)-t_i for 1<=i<p and d_0=1+t_(p-1)-t_0: count the net addable-minus-removable bead crossings of that adjacent runner boundary. In particular sum_i d_i=1. Adding a box of residue i moves one bead from runner i-1 to runner i (cyclically), reducing the former net count by one and increasing the latter by one. A full positive string of length d_i swaps the two runner counts for i>0; for i=0 it sends t_(p-1) to t_0-1 and t_0 to t_(p-1)+1. Substitution in the core-size formula gives q' = q+d_i in either case. Hence n also grows by d_i, and w is preserved.

At each stage choose a residue of maximal positive charge D=max_i d_i>=1 and apply the full length-D string. All pairwise differences of runner counts are bounded by (p-1)D: follow a directed cyclic interval of at most p-1 charges, subtracting 1 if it includes the wrap charge; reverse the interval to bound the opposite difference. Since the counts sum to zero, |t_r|<=(p-1)D. The displayed quadratic formula implies q<=p^4 D^2. Thus once n is large compared to the fixed weight, D>=c_p sqrt(n). Conversely put u_r=t_r+(r-(p-1)/2)/p. Completing the square gives q=(p/2)sum u_r^2-(p^2-1)/24, and d_i=u_(i-1)-u_i+1/p cyclically; consequently D<=1/p+2 sqrt((n+(p^2-1)/24)/p). In particular D=O_p(sqrt(n)). These full strings increase the size indefinitely without changing weight.

Start from the empty word for dimension, or from any deficient word of a fixed size m for defect (one exists if delta_m>0 by the orthogonal word decomposition). At each full string assertion 2 multiplies the applicable positive quantity by at least D!, and at a partial string of length s<=D by (D)_s. Since the first s logarithms of D,D-1,...,1 have mean at least the mean of all D, and log D! >= D(log D-1) by integration, each partial or full multiplication contributes at least s(log D-1). For sufficiently large stage start n_j, log D>= (1/2)log n_j-O_p(1). Since the stage ends at n_j+D<=2n_j for large n_j, on its entire interval log n_j>=log x-log 2. Summing (and allowing any final partial string) bounds the logarithm from below by (1/2) integral^n log x dx-O_(p,m)(n) = (1/2)n log n-O_(p,m)(n). The upper bound for both quantities is I_n: counting disjoint paired points gives I_n<= (floor(n/2)+1) 2^n n^(n/2), sufficient for the opposite inequality. Extension of the base field preserves ranks of finite matrices. This proves assertion 3.

## 6. Reproduction, scope and review targets

- [positive_string50.py](../sims/positive_string50.py): independent exact rational check of the hook ratios, full ordered path weights, actual crossed Gram entries, complemented order, vanishing lower triangle and unit diagonal. Run python3 sims/positive_string50.py --max-n 16 --max-d 4 from this problem directory. Local result: PASS 8824 Gram matrices, 22818 basis rows, 26750 path terms, 31290 crossed moments, 1502 cases with nonempty same-residue removable sets (314 multistep). Example: lambda=(4,2,1), p=2, i=1, three addables, one removable, d=2, s=2. This is not a group-algebra rank computation and is not the proof of the general theorem.
- [PositiveString50.lean](../sims/PositiveString50.lean): Lean 4.36.0-rc2, Std only, six universally quantified combinatorial lemmas for the exponent bound, cap identity, diagonal uniqueness/existence and lexicographic exclusion. Kernel checked, only standard axioms (propext, Quot.sound, Classical.choice), no sorry or native_decide. The representation theory, p-adic series, integral extraction and abacus asymptotic arguments are analytic, not claimed end-to-end formalized.

Independent reviewers should check especially the central determinant inverse/extraction in the integral order, the convergence argument with rational weights, and the propagation of specialization kernels as opposed to just images. Existing original-solution count unchanged; external priority of the new companion pending. Future targets: sharpen the linear term in the logarithmic estimates, bound the relative defect fraction, and combine independent-word commutations with positive-string growth.

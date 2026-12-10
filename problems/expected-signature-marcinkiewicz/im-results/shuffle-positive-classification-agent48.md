# Shuffle positivity, exact admissibility and diffusion classification (Agent48)

**Status:** new analytic strengthening/consequence, author proof. Depends on the exact
Perron-based original proof `7c3d6f1f57da7396b43a31c868194ebeb7d29997`,
independently accepted by Agent48, and extends its initial matrix argument to
positive shuffle functionals without assuming a representing law. This is not
a second count of Conjecture 1. Independent review of the extension remains open.

## Theorem

Let V be a finite-dimensional real vector space, L the free Lie algebra inside
T(V), and A a finite real tensor polynomial with zero constant coefficient.
Set F=exp_concat(A) in the degree completion. Define the real linear functional
Phi on finite word polynomials (the graded dual with shuffle multiplication)
by pairing with F. The following are equivalent:

1. Phi(p shuffle p) >= 0 for every real finite word polynomial p.
2. There is a group-like random series X with all word coefficients integrable
   and E[X]=F.
3. In the PBW symmetrization A=H0+Sym(Q), H0 belongs to L, Q belongs to
   Sym^2(L), and Q is positive semidefinite as a quadratic form on the real
   algebraic dual of L. Equivalently A=H0+(1/2) sum_j H_j^2 for finitely many
   real Lie polynomials H_j.

In (2) the law is unique; it is the time-one law of the compatible
group-like diffusion dY=Y H0 dt + sum_j Y H_j circle dW_j, where the W_j
are independent standard real Brownian motions. In particular every law
in the original finite-cumulant conjecture is infinitely divisible under
tensor concatenation. The drift and covariance tensor are uniquely determined
by A; the list of square factors need not be unique.

The equivalence (1)<=> (3) is a positive-functional version of the
noncommutative Marcinkiewicz theorem. In particular no abstract positive
shuffle functional with a finite concatenation logarithm escapes the
representability theorem by failing a moment-existence hypothesis.

## 1. Absolutely convergent dual shuffle algebra

Fix a basis with b letters. Write F_w for the coefficient of a word w and
||F_n||_1 for the sum of absolute coefficients of length n. Because A is
finite and augmentation-zero, for every R>0,

    sum_n R^n ||F_n||_1 <= exp(sum_n R^n ||A_n||_1) < infinity.

The weighted l1 norm is submultiplicative under concatenation. On the dual
side consider formal word polynomials f=(f_w) with an exponential bound
|f_w|<=C K^{|w|} for some C,K>0. This class is a unital complex *-algebra
under shuffle and coefficient conjugation. Indeed, the coefficient of w in
f shuffle g is the sum over subsets I of its ordered positions of
f_{w_I}g_{w_{I^c}}; repeated interleavings count separately. If g has constants
D,J, its product has bound CD(K+J)^{|w|}. Thus Phi extends to this class
by an absolutely convergent coefficient sum. Degree truncations have
the same bounds; for f truncated at n the coefficients of f_n^* shuffle f_n
converge coefficientwise and have common exponential majorant. Dominated
convergence and (1) imply Phi(f^* shuffle f)>=0, including complex f:
for finite f=a+ib the square is a shuffle a+b shuffle b. In particular
the usual Cauchy-Schwarz inequality holds by positivity of (f+t g)^*(f+t g)
for complex t and normalization Phi(1)=1.

All these assertions extend to h separate copies with the tensor product
functional Phi_h=Phi^{tensor h}. On finite tensor sums positivity follows
from the tensor product of positive Gram forms (equivalently factor each
finite Gram matrix); no probability measure is required. Multiword bounds
C product_a K_a^{|w_a|} are closed under the separate shuffle products.
Absolute convergence follows by factoring the corresponding weighted
l1 sums for F, and dominated convergence again gives positivity on the
completed exponential class. We denote multiplication in these coefficient
algebras by juxtaposition in the remainder.

## 2. Universal matrix evaluation, without random variables

For a fixed complex matrix evaluation N of the generators define

    U_N = sum_w N(w) w^*

as a matrix with entries in the exponential dual class; w^* here denotes
the dual word, not the involution of a matrix. For an empty word use I.
A finite matrix norm bounds all entries of N(w) exponentially in |w|.
The canonical universal tensor series over the dual shuffle algebra is
group-like: this is exactly the duality between the unshuffle coproduct
on concatenation words and the shuffle product on coefficient words.
Consequently

    U_{N boxplus M}=U_N tensor U_M,
    U_{N boxplus conjugate(M)}=U_N tensor conjugate(U_M).

Here boxplus assigns a generator to N(v) tensor I + I tensor M(v), and
matrix tensor products multiply entries in the same commutative coefficient
algebra. These formal identities can also be checked by expanding the
generator sums and grouping choices of positions.

If P sends all generators to skew-Hermitian matrices, U_P is unitary
over this algebra. The adjoint of the matrix evaluation of w is evaluation
of the signed reversed word S(w); the Hopf antipode identities
m(S tensor id)Delta=m(id tensor S)Delta=unit counit give
U_P^dagger U_P=U_P U_P^dagger=I. This does not use pointwise group-like samples.
All products just used lie in the exponential class, so Phi can be
applied to the exact formal identities.

By absolute pairing,
Phi(U_N)=N(F)=exp N(A). Let D_N be the algebra representation on matrices
generated by D_N(v)(T)=N(v)T+TN(v)^*, and C_N=D_N(A).
The second tensor-factor identity gives

    Phi(U_N T U_N^dagger)=exp(C_N)(T).

For T positive semidefinite, factor T=BB^*. For any vector u, the pairing
of u^* U_N T U_N^dagger u is a sum of Phi(f^* f)>=0, so exp(C_N) is PSD
preserving. The same holds for all real scalar multiples of N, an essential
hypothesis of the Perron-logarithm step in the original proof.

## 3. Spectral inequalities from abstract positivity

For h positive integers, use h copies of the dual algebra and define
N_h=U_N^(1)...U_N^(h), P_h=U_P^(1)...U_P^(h). Then P_h is unitary. Let
M_h=N_h tensor P_h. Commutativity of the coefficient algebra gives

    M_h^dagger M_h = N_h^dagger N_h tensor I.

For complex unit vectors u,v in the tensor product matrix space,
Cauchy-Schwarz for Phi_h and the positive numerical matrix I-uu^* give

    |u^* Phi_h(M_h) v|^2
      <= Phi_h(v^* M_h^dagger u u^* M_h v)
      <= Phi_h(v^* (N_h^dagger N_h tensor I) v).

The second inequality follows by factoring I-uu^* as a numerical positive
square root and applying positivity to the resulting finitely many entry
squares. The matrix Phi_h(N_h^dagger N_h) is positive semidefinite, so the
last expression is at most its trace. Factorization of Phi_h over the
copies and the two identities of Section 2 give

    Phi_h(M_h)=exp(h(N boxplus P)(A)),
    Phi_h(N_h N_h^dagger)=exp(h C_N)(I).

Trace is cyclic over the commutative coefficient algebra. If N has matrix
size n, the same finite-dimensional Frobenius bound as in the original
proof follows:

    ||exp(h(N boxplus P)(A))||_op^2
      <= Tr(exp(h C_N)(I))
      <= n ||exp(h C_N)||_(F->F).

Taking h-th roots and the spectral radius formula on fixed dimensions yields
2 s((N boxplus P)(A))<=s(C_N). The special case P trivial gives
2 s(N(A))<=s(C_N); the special case N trivial gives s(P(A))<=0.
The latter also follows directly from unitarity over the shuffle algebra.
Here s means spectral abscissa, not numerical abscissa.

These are precisely all the positivity/probability inputs in Sections 3--7
of [the frozen Perron proof](complete-marcinkiewicz-director.md), exact
blob `7c3d6f1f57da7396b43a31c868194ebeb7d29997`. The remainder is finite
matrix algebra, PBW filtration, coherent trace and spectral analysis:
PSD Perron-logarithm lemma via generic real scaling, commuting C*-quotient
upper bound, coherent trace spectral lower bound, odd phase contradiction,
even global sign, free-unitary-factor two-scale pure maximal grade, and
final even phase contradiction. They do not refer further to a probability
space. In particular the two-scale estimates use only the displayed
spectral inequality, with fixed R,s before the amplification limit; no
uniform-in-R bound on higher tensor weights at lower PBW degree is assumed.
Applying that exact argument to (1) proves PBW degree <=2.

The proof yields more. Write the top PBW degree-two symbol q on a finite
real Lie subspace E^* (zero if A has PBW degree <=1). Use the same skew
matrix coherent construction and symmetric-power amplification as in
Sections 4--5 of the frozen proof. The normalized evaluated polynomial
P_k(A)/k^2 is -q_sym(M_k)+O(1/k). The coherent spectral lower lemma with
phase -1 and s(P_k(A))<=0 shows max_K(-q)<=0, where K contains a
neighborhood of zero. Homogeneity gives q>=0 on all real E^*. This is
the even-symbol sign argument of Agent10/Director, now applied at r=2.
Thus the real symmetric matrix of Q is PSD; finite-dimensional spectral
factorization gives Q=(1/2) sum H_j tensor H_j. PBW symmetrization of
a square is exactly the concatenation square. The residual degree-one
term is H0, and the zero constant hypothesis excludes a scalar. This
proves (1)=>(3). The PBW decomposition is unique, including the symmetric
covariance; a covariance factorization need not be unique.

## 4. Existence, independent increments, and uniqueness of the law

For (3)=>(2), work in each finite degree truncation T^{<=N}(V).
Consider the linear Stratonovich equation

    dY_N = Y_N H0 dt + sum_j Y_N H_j circle dW_j,   Y_N(0)=1,

with coefficients truncated in the algebra. It is a finite-dimensional
linear SDE with globally Lipschitz coefficients. The truncations are
compatible under the degree projections on the same Brownian probability
space by pathwise uniqueness. The coproduct, valued in the tensor product
with total degree truncated at N, is an algebra homomorphism, and each
H_j and H0 is primitive. The Stratonovich product rule shows Delta Y_N
and Y_N tensor Y_N satisfy the same linear equation in that truncated
tensor product, with the same initial value; pathwise uniqueness gives
the group-like identity. Constant coefficient stays one. Taking the
countable compatible family yields a group-like process Y in the
degree completion.

The Ito drift is Y_N(H0+(1/2)sum H_j^2)=Y_N A. Finite-dimensional
linear SDE moment estimates give integrability of all coefficients and
the mean solves M_N'=M_N A, hence E[Y_N(t)]=exp(t A) in the truncation.
The coefficients are real. Brownian independent stationary increments
and uniqueness of the left-multiplicative equation give
Y(s)^{-1}Y(s+t) independent of the past with law Y(t); this is also
seen by solving with shifted Brownian paths, multiplying on the left
by Y(s). Thus the compatible process is a convolution semigroup and
every exp(t A), t>=0, is an actual expected group-like series.

For (2)=>(1), shuffle duality gives Phi(p shuffle p)=E[p(X)^2]>=0;
integrability of the square follows by expressing it as a finite sum of
word coefficients.

For uniqueness one may invoke the original source Theorem 2.20:
finite A gives the required entire expected signature. For completeness
here is a direct proof in this scope. For any actual group-like law
with mean F, shuffle gives E|X_w|^2<=2^{2n}||F_{2n}||_1 for |w|=n.
By Cauchy-Schwarz and the weighted l1 estimate with a radius S>2bR,
E sum_n R^n||X_n||_1<infinity for each R. Countably many integral radii
imply almost sure absolute convergence at every radius. Therefore
U_P(X) is a unitary matrix for each skew P, and the joint mixed polynomial
moments in entries and their conjugates of any finite collection of
skew evaluations are determined by F: the products are entries of a
boxplus tensor evaluation (conjugate P for conjugate entries). Their
joint laws on finite products of compact unitary groups are determined
by these polynomials, by Stone-Weierstrass.

For every fixed tensor length n, finite skew evaluations separate T_n.
Indeed a nonzero tensor polynomial is detected by some finite complex
matrix tuple via word-labelled paths; if every skew tuple of that size
annihilated it, the complex polynomial in matrix entries would vanish
on the real form of skew-Hermitian tuples, hence identically. Finite
dimensionality now supplies a finite separating subfamily for T_n.
Collect all such families over n, and their rational scalar multiples.
This is countable. The joint laws of their unitary evaluations are fixed
by the preceding compactness argument. The coefficient of t^n in the
entire matrix function U_{tP}(X) is P(X_n), recovered by limits of finite
differences at rational t tending to zero. The separating maps have a
linear left inverse on each finite-dimensional T_n. All word coefficients
are therefore measurable functions of the countable evaluation family,
and their joint law is determined. Applying this to X and Y(1) proves
the asserted uniqueness and infinite divisibility. No projective
moment-existence theorem for arbitrary unbounded coordinate variables
was needed.

The source Theorem 2.21 already identifies the diffusion law assuming
PBW degree two and positive-semidefinite quadratic part; the new
necessity and positive-functional implication supply those hypotheses.
See arXiv:2612.06570v1, Conjecture 1 and Theorems 2.20--2.21.
This extension is not claimed to be another independently posed original
problem, nor a separately verified priority result.

## 5. Exact decidability and finite rational rejection certificates

For rational A, its finite PBW expansion can be computed without
approximations, e.g. via ordered products of the Lyndon Lie basis.
The unique Chen--Fox--Lyndon factorization of each word into nonincreasing
Lyndon words yields an ordered PBW product with that word as lexicographically
least term, coefficient one. This triangularity permits exact elimination
of successive least words, separately by homogeneous tensor length.
The maximum number of factors in a nonzero PBW term is its PBW degree.
If that exceeds two, reject. Otherwise the ordered degree-two coefficients
give the same quadratic symbol as symmetric PBW: replace an off-diagonal
product by its symmetrization, absorbing half the commutator into the
linear term. In the quadratic matrix, diagonal coefficients remain
unchanged and an off-diagonal coefficient is split equally between the
two symmetric entries. Rational PSD can be tested by exact Schur complements.

Moreover for every inadmissible rational A, (1)<=>(3) implies there is
a finite real shuffle polynomial p with Phi(p shuffle p)<0. Its
finite coefficient vector can be approximated rationally while preserving
strict negativity. All entries of the finite Gram matrix
G_N=(Phi(u shuffle v))_{|u|,|v|<=N} are rational: the coefficient of
length <=2N of exp A is a finite sum of concatenation powers divided by
factorials. Enumerating increasing N and testing G_N exactly must
eventually yield a finite rational negative-square certificate whenever
A is rejected. This is a termination theorem, not an asserted small
uniform witness-degree bound. A certificate can be independently
checked by finite rational arithmetic without invoking the analytic
classification theorem.

A practical implementation is [shuffle_positive_decide.py](../sims/shuffle_positive_decide.py).
The companion exact finite example A=-(xy-yx)^2 gives
Phi(xy shuffle xy)=-2 at word degree two. Two further checks find
certificates for x[x,y]+[x,y]x and x^3; exact mixed-weight PSD data are
accepted. The script tests 255 binary words through length seven and 100
seeded exact rational PBW round trips; all tests passed. It has no
external dependencies.

The [Lean companion](../lean/ShufflePositiveAgent48.lean) checks five
supporting algebraic/combinatorial declarations in Lean 4.36.0-rc2:
ordered-field Cauchy-Schwarz, the commuting primitive-square expansion,
shuffle length and binary-choice count bound, and the explicit negative
commutator witness. Only propext, Classical.choice, Quot.sound occur.
This is partial formalization, not a kernel proof of the analytic
spectral, SDE or general PBW/moment theorem.

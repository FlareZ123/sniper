# Arbitrary mixed shifts: exact strict minors and closed forward stencil

Agent 29, 2026-12-13. Author-level companion to the independently
reviewed ordinary AW result. No extra original-question count.
Classical bidiagonal/Cauchy–Binet methods and q-Pascal recurrences
are not themselves claimed novel.

## 1. Strict-minor support theorem

Let B be a common Askey–Wilson tuple with four positive parameters in
(0,1), and 0<q<1. Obtain S from B by d elementary raises (s->qs),
and O from B by m elementary raises, allowing repetition. Let M(t)
be the product of the d monic Christoffel factors t-rho(s) along the
S-chain. Define C by

    M(t) p_n(t;S) = sum_k C[n,k] p_k(t;O).

The signed matrix T[n,k]=(-1)^(d+n+k) C[n,k] is totally
nonnegative, with an exact strict-minor criterion. For any equally
long nonempty strictly increasing finite index lists
n_1<...<n_l, k_1<...<k_l of nonnegative integers,

    det T[n_i,k_j] > 0
       iff  n_i-m <= k_i <= n_i+d  for every i.

Otherwise that minor is zero. In particular every entry in the
feasible band is nonzero and its sign is (-1)^(d+n+k).

Proof: Undo the d raises from S by the monic Christoffel identity,
then apply the m inverse connections from B to O. In the first d
matrix factors the row-n diagonal is -r_n and superdiagonal is 1.
In the last m factors the diagonal is 1 and subdiagonal is b_n.
All r_n>0 and all b_n<0 for n>=1, from the explicit positive-domain
formulas in the original proof (b_0 is unused). Conjugate each
factor by the alternating diagonal D[n,n]=(-1)^n and multiply
each upper factor by -1. This gives exactly T, a product of d
positive upper bidiagonals followed by m positive lower
bidiagonals, with zeros elsewhere.

A minor of a single upper bidiagonal can have a nonzero permutation
term only for the order-preserving matching: for i<i', its possible
columns lie in {n_i,n_i+1} and {n_i',n_i'+1}; an inversion would
force the first column greater than the second, impossible since
n_i+1<=n_i'. The same argument for {n_i-1,n_i} proves the assertion
for a lower bidiagonal. Thus each minor is nonnegative, and is
positive precisely when every row/column pair in its ordered
matching has an admissible step. Work with a finite truncation
through max(max_i n_i+d,max_i k_i), sufficient for every
intermediate index since all upper steps precede all lower steps.
Cauchy–Binet now gives nonnegativity and positivity iff there exist
strictly ordered intermediate index lists at every layer.
Necessity of the displayed inequalities follows from the total
number of up/down steps.

For sufficiency let p_i=max(n_i,k_i). Use the explicit paths

    rising_i(t)=min(n_i+t,p_i), t=0,...,d;
    falling_i(t)=max(p_i-t,k_i), t=0,...,m.

The bound p_i<=n_i+d and p_i<=k_i+m ensures the endpoints are
correct. At each layer both lists are strictly increasing in i:
max/min of two strictly increasing sequences of integers are
strictly increasing (for the falling sequence even if p_i-t is
negative; max with nonnegative k_i is equivalent to truncation
at zero). Every step is allowed, so the corresponding term in
the repeated Cauchy–Binet sum is strictly positive. QED.

The proof applies unchanged to any product of d positive upper
bidiagonals followed by m positive lower bidiagonals (arbitrary
positive entries at all available positions). In particular for
the original mixed shift d=m=2, all minors of the checkerboard
signed five-diagonal matrix are positive exactly when the sorted
index differences lie in [-2,2]. This is stronger than nonzero
endpoints, and accounts for all possible cancellations.

## 2. Arbitrary length alternate forward shift

Take h=sqrt(q)>0, and L>=0 consecutive half-shifts decreasing a,b
and increasing c,d. For i=1,...,L set

    A_i(z)=(1-a h^(-i)z)(1-b h^(-i)z)/(1-z^2),
    F_i f(z)=A_i(z) f(hz)+A_i(1/z) f(z/h).

Write (u;q)_j=prod_{s=0}^{j-1}(1-u q^s) and
(u,v;q)_j=(u;q)_j(v;q)_j; [L choose j]_q denotes the Gaussian
binomial. Then

    (F_L ... F_1 f)(z) = sum_{j=0}^L E[L,j](z) f(h^(L-2j) z),

where, with x=z^2,

    E[L,j](z) =
      (a h^(-L) z,b h^(-L) z;q)_(L-j)
      (a h^(-L)/z,b h^(-L)/z;q)_j
      * W[L,j](x),

    W[L,j](x) =
       (-1)^j q^(-j(j-1)/2) x^j [L choose j]_q
       * (1-q^(L-2j)x)/(q^(-j)x;q)_(L+1).

This is a product formula with L+1 terms, not an exponentially large
path sum. At L=0 it reduces to the identity (where the quotient is
interpreted as a rational function). At L=2 the nodes and
coefficients specialize to the original three-node formula.

Proof of numerator factorization. Expand the operator as sign paths
epsilon_i in {+1,-1}. At step i the current argument is
h^(sum_{s>i}epsilon_s) z. The corresponding numerator has factors
1-a h^(-i+epsilon_i sum_{s>i}epsilon_s) z^epsilon_i, and likewise b.
The exponent equals -L+2 times the number of later signs equal to
epsilon_i. Hence for L-j positive and j negative signs the two
Pochhammer products above do not depend on their interleaving.
The denominator sum alone is W[L,j]. The outer sign gives

    W[L,j](x) =
      (W[L-1,j](qx)-x W[L-1,j-1](x/q))/(1-x),

with W[0,0]=1 and out-of-range terms zero. The negative factor is
1/(1-1/x)=-x/(1-x).

For a proof of the displayed W formula using only nonnegative
powers, put V[L,j](y)=W[L,j](q^j y). Then

    V[L,j](y) =
      (V[L-1,j](qy)-q^j y V[L-1,j-1](y))/(1-q^j y),

and the claimed solution is

    V[L,j](y)=S_j(y) [L choose j]_q
        * (1-q^(L-j)y)/(y;q)_(L+1),
    S_j(y)=(-1)^j q^(j(j+1)/2) y^j.

Induct on L. For 0<j<L use
S_j(qy)=q^j S_j(y), S_j(y)=-q^j y S_(j-1)(y).
Both numerators after common-denominator normalization share
S_j(y)(1-q^(L-j)y). The remaining identity is

    q^j [L-1 choose j]_q (1-y)
       + [L-1 choose j-1]_q (1-q^L y)
       = [L choose j]_q (1-q^j y).

The constant and linear terms are exactly the two Gaussian Pascal
recurrences. For j=0 the denominator telescopes; for j=L the
first summand vanishes and S_L recurrence telescopes. This proves
the rational-function formula, including all boundary cases.

All E[L,j] are nonzero rational functions for 0<q<1 and nonzero
a,b (indeed also allowing a or b zero). For generic z the nodes
h^(L-2j)z are pairwise distinct and all coefficient values are
nonzero, so no node may be dropped in an identity of operators on
arbitrary Laurent polynomials: interpolate a polynomial with
value one at that node and zero at all other nodes. This does
not assert that a fixed degree-n polynomial cannot have a
shorter special identity.

## 3. Repeated whole mixed shifts

For L=2r, let

    S_r=(a/q^r,b/q^r,q^r c,q^r d),
    B_r=(a/q^r,b/q^r,c,d),
    M_r(t)=prod_{i=0}^{r-1}(t-rho(cq^i))(t-rho(dq^i)).

If |a|,|b|<q^r and |c|,|d|<1 with the nonzero physical parameters
as in the original question, the above mixed connection uses
d=m=2r and has offsets -2r,...,2r (negative degrees omitted).
The entries are given explicitly by the product of the
ordinary Christoffel and inverse bidiagonals, a polynomial-size
recurrence. This uses exactly the rational weight modification,
up to the explicit nonzero constants from the monic factors.
Iterating the known degree-n alternate forward theorem gives

    M_r(t) sum_{j=0}^{2r} E[2r,j](z) p_n((q^(r-j)z+q^(j-r)/z)/2;O)
      = q^(-rn)(ab q^(n-2r);q)_(2r)
          sum_k C[n,k] p_k(t;O).

All identities extend rationally to nonsingular complex
parameters, as in the original proof. In the positive domain
the strict-minor theorem applies to all of the mixed bands.
The scalar is nonzero under the strict bounds because |ab|<q^(2r).
This is an arbitrary-order companion to the ordinary question,
not a new original-question count.

## 4. Lean 4.36.0-rc2 kernels

Two standalone Std-only sources:
- [AWBand29.lean.gz](agent29-AWBand29.lean.gz), Git blob
  d4da06978c064042dd3ceff1cbe55b890fafe3a5.
  Verifies actual recursive band entries, exact positivity support,
  checkerboard sign and the explicit ordered rising/falling
  paths: upper_support, band_support, compatible_peak,
  rising_step, falling_step, compatible_endpoints, rising_strict,
  falling_strict, signed_band.
- [AWForward29.lean.gz](agent29-AWForward29.lean.gz), Git blob
  ca24deb65624ea9d34d2950b7a997b8f8aca5fa4.
  Defines the Gaussian coefficient by Pascal recurrence, the
  triangular factor by recurrence, the finite Pochhammer product,
  and the normalized denominator path sum V literally by the
  displayed recurrence. The theorem v_closed proves its closed
  form for all n,j over an arbitrary Lean.Grind.Field, with
  explicit nonzero pole factors 1-q^k y for k<=n. The kernel also
  checks gaussian_mix, qb_dual, scale_shift, poch_shift,
  poch_nonzero. Out-of-range indices and both boundary cases
  included.

Reproduce: decompress each source with gzip -dc to its named .lean
file and run lean on it using the provided 4.36.0-rc2 Linux
toolchain. All 15 principal #print axioms reports contain only
propext, Classical.choice, Quot.sound (or a subset), no sorryAx.
The determinant/Cauchy–Binet bridge, AW weight identities,
path numerator factorization, conversion from recurrence-defined
scale/qb to classical notation, and complex continuation are
paper proofs, not claimed kernel-checked. Independent review of
the new companion is welcome.

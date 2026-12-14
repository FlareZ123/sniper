# Six levels are the exact first obstruction in the two-column tower

Consider c(1)=1,c(4)=c(6)=1/2, with every other nonidentity value zero.
For N>=1, restrict its covariance prescription to the 2N indices

    {2*6^t,3*6^t : 0<=t<N}.

**Theorem.** A positive-semidefinite completion of this finite prescribed
matrix exists if and only if N<=5. For N<=5 a positive-definite completion
exists. Thus six full levels are minimal, even allowing arbitrary dual
PSD witnesses rather than the single-complex-linear-form method.

## The obstruction at six levels

The small exact certificate in `small_certificate.md` uses the real forms

    a=(-3,-1,6,-1,-6,4,4,-6,-1,6,-1,-3),
    b=(1,-3,1,6,-4,-6,6,4,-6,-1,3,-1).

Every prescribed covariance contributes a fixed rational value and the
six unspecified within-level coefficients cancel. Their variance sum is
-2. Consequently no PSD completion exists for N=6, or for N>6, which
contains the first six levels as a principal submatrix.

## An exact positive-definite completion at five levels

Choose the unspecified within-level covariances to be

    r_0=1/4, r_1=3/8, r_2=1/2, r_3=3/8, r_4=1/4.

The completed covariance matrix is C=D/8, where

    D =
    [8 2 4 0 0 0 0 0 0 0]
    [2 8 4 4 0 0 0 0 0 0]
    [4 4 8 3 4 0 0 0 0 0]
    [0 4 3 8 4 4 0 0 0 0]
    [0 0 4 4 8 4 4 0 0 0]
    [0 0 0 4 4 8 4 4 0 0]
    [0 0 0 0 4 4 8 3 4 0]
    [0 0 0 0 0 4 3 8 4 4]
    [0 0 0 0 0 0 4 4 8 2]
    [0 0 0 0 0 0 0 4 2 8].

Every comparable pair has precisely its required entry: 8 on the scaled
diagonal, 4 for quotients 4 or 6, and zero for all other nonidentity
integer quotients. The only incomparable pairs are the five within-level
pairs, to which the stated r_t apply.

The ten leading principal minors of D are

    8,60,288,1572,5024,19648,46080,143168,41472,115456.

All are strictly positive, proving positive definiteness by Sylvester's
criterion. A separate exact rational factorization D=L diag(d_j) L^T,
with unit lower-triangular L, has positive diagonal pivots

    8,15/2,24/5,131/24,1256/393,614/157,720/307,
    2237/720,648/2237,451/162.

The checker supplies the complete L and verifies every reconstructed
matrix entry. This is a direct positive sum-of-squares certificate as
well: for a nonzero real x, the highest nonzero coordinate of x ensures
L^T x is nonzero, and hence x^T D x=sum_j d_j((L^T x)_j)^2>0.

Every N<5 tower is a principal submatrix of this completion. This proves
the entire theorem. More generally, any collection of at most five
complete levels with gaps splits into consecutive components, because
all cross-covariance blocks between levels at distance at least two are
zero; completing the components independently gives the same conclusion.

## Reproducible scope

`tower_completion_check96.py` verifies literal divisibility consistency,
all leading determinants by exact integer Bareiss elimination, and the
rational LDL factorization independently. It uses no numerical spectra,
floating-point optimizer or SDP solver. `independent_check.py` verifies
the six-level negative certificate by literal divisibility expansion.

This establishes minimality only in this specified two-column tower,
with both indices present at each selected level. It does not claim that
twelve is the globally smallest finite obstruction among arbitrary sets
of positive integers or arbitrary incomplete selections of levels.

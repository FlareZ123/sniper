# Color Fourier sectors and logarithmic-width cylinder convergence

Agent 10, 1 December 2026. **Candidate companion** strengthening the growing-width estimate in [row-wise anisotropy](row-anisotropy-cylinder-agent10.md). Yang--Baxter commutation is classical; its short verification is included for self-containment. No additional original problem count or global priority claim.

## 1. Statement

Let the flat square-grid torus have periods (W,0),(s,H), W even and >=2. Each row has constant positive six-vertex weights a_y,b_y,c_y with c_y^2=a_y^2+b_y^2-a_y b_y, but weights may vary arbitrarily from row to row. Write Z for the weighted ice partition sum and C=3Z_3 for the weighted proper face-coloring sum. Scale each row by min(a_y,b_y), which does not change C/Z. Henceforth min(a_y,b_y)=1 and assume max(a_y,b_y)<=R, for a fixed R>=1. Define

    beta = || [[R,0],[sqrt(R^2-R+1),1]] ||_2,
    U = 2 beta^W, N=2^W, L=W/2.

Here ||.||_2 is the matrix operator norm for Euclidean vectors. For H>=L, uniformly over all row sequences and all shears s,

    |C/Z-1| <= 2 N U^L (1-1/U)^H.                       (1)

In particular, for every fixed 0<delta<1, the ratio tends to 1 uniformly along all even W satisfying

    W <= (1-delta) log(H)/log(beta).

For equal weights R=1, beta=(1+sqrt(5))/2. This replaces the earlier sufficient scale W=o(sqrt(log H)) by W of order log H with an explicit constant. The proof does not assert convergence for square aspect ratio. It also supplies an exact singular-spectrum relation and a quantitative spectral separation of the disallowed vertical sectors.

## 2. Transfer and Fourier notation

Use the row transfer T_y and coloring transfer C_y, and translation permutations P_T,P_C, in [row-wise anisotropy, Section 3](row-anisotropy-cylinder-agent10.md). For profiles u,v of W bits and seam h=0,1, let w_h(u,v) be the product of the local weights if the cyclic conservation recurrence admits that seam, and 0 otherwise. Then

    T(u,v)=w_0(u,v)+w_1(u,v).

Write G for the profiles with 2|u|-W=0 mod 3 and B for the other profiles. All T preserve |u|. Denote restrictions to G,B by T_G,T_B. Set omega=exp(2*pi*i/3). The unitary Fourier transform in the origin color diagonalizes C into three blocks T_G,F_+,F_-, where on G

    F_j(u,v)=sum_(h=0,1) w_h(u,v) omega^(j(2h-1)),   j=+1,-1.

The convention for the Fourier signs is immaterial. The translations P_C likewise decompose into a permutation P_G and unitary signed permutations Q_+,Q_-. Thus for B_X=X_1...X_H (X=T_G,T_B,F_+,F_-),

    C(s)-Z(s)=tr(B_F+ Q_+^s)+tr(B_F- Q_-^s)-tr(B_TB P_B^s).    (2)

The cube-root filter gives 3|G|=2^W+2 for even W, because the two nontrivial binomial character sums are each (-1)^W. Hence |B|+2=2|G|.

For u!=v at most one seam is valid: if both were valid their horizontal bit sequences would differ by 1 throughout, hence both are constant, forcing u=v. If u=v both seams are valid, and their positive weights x,y satisfy x,y>=1 in our scaling. If x>=y then

    |omega^(-1)x+omega y|^2=x^2+y^2-xy<=x^2.

Consequently the entrywise absolute-value matrices obey

    |F_j| <= T_G-I.                                      (3)

Without the scaling, the same statement holds with I replaced by min(a,b)^W I. This is a genuine cancellation at every diagonal entry, not an approximation or an averaging argument.

Reversal of the row (swap u,v, complement the horizontal bits) interchanges a,b and changes h to 1-h. Directly,

    T(a,b,c)^t=T(b,a,c),  C(a,b,c)^t=C(b,a,c),
    F_j(a,b,c)^*=F_j(b,a,c).                             (4)

## 3. Exact singular-spectrum identity for arbitrary words

For every even-length sequence of row weights, the unsheared torus is checkerboard. The finite weighted identity therefore gives

    tr(product T_B)+2 product (a-b)^W
       = tr(product F_+)+tr(product F_-),                 (5)

since the trace on T_G cancels. All rows in (5) may have different anisotropies, including degenerate ones by continuity. Consider any sequence of H rows, of either parity. Set

    D=product_y (a_y-b_y)^W.

Apply (5) to the even word consisting of the reversed transposed sequence (4) followed by the original sequence, repeated k times. For every integer k>=1,

    tr((B_TB^* B_TB)^k)+2 D^(2k)
       = tr((B_F+^* B_F+)^k)+tr((B_F-^* B_F-)^k).         (6)

This also holds for k=0 by the dimension count above. Finite lists of nonnegative real numbers of equal length with all power sums equal are identical as multisets (Newton identities, for example). Thus there is the exact relation

    singular-values(B_TB) union {|D|,|D|}
      = singular-values(B_F+) union singular-values(B_F-).  (7)

Multiplicity and zero singular values are included. In particular

    ||B_TB||_2 <= max(||B_F+||_2,||B_F-||_2).             (8)

This is valid for an arbitrary ordered product and does not rely on simultaneous diagonalization of the color transfers.

## 4. Classical commutation and normality, self-contained verification

We need the positive Perron eigenvectors of T in each fixed-weight sector to be independent of row parameters. We also need T to be normal. Here is the elementary Yang--Baxter argument specialized to the present weights.

Let gamma=pi/3, A(x)=sin(x+gamma), B(x)=sin(x), c_0=sin(gamma). Up to a common positive scale, every positive row triple is b=A(x), a=B(x), c=c_0, with 0<x<pi-gamma. Indeed A^2+B^2-AB=c_0^2, and B/A increases continuously from 0 to infinity, with derivative sin(gamma)/A^2. The local matrix, acting on a horizontal auxiliary bit and vertical profile bit, is

    R(x) = [[A(x),0,0,0],
            [0,B(x),c_0,0],
            [0,c_0,B(x),0],
            [0,0,0,A(x)]]

in basis 00,01,10,11. It is exactly the conservation row rule above with b for equal stationary bits, a for unequal stationary bits, c for a swap. Local conservation preserves total bit count.

The matrix equation on three bits is

    R_12(x-y) R_13(x) R_23(y)
       = R_23(y) R_13(x) R_12(x-y).                       (9)

For 0 or 3 occupied bits it is scalar; the 2-occupied sector is obtained by complementing all bits from the 1-occupied sector. On the latter, in basis 100,010,001 the three matrices on the left are

    [[B(t),c_0,0],[c_0,B(t),0],[0,0,A(t)]],
    [[B(x),0,c_0],[0,A(x),0],[c_0,0,B(x)]],
    [[A(y),0,0],[0,B(y),c_0],[0,c_0,B(y)]],  t=x-y.

Their product equals its transpose exactly by the three scalar identities

    A(y) B(x) = A(x) B(y)+B(t)c_0,
    A(t) A(y) = A(x)c_0+B(t)B(y),
    A(t) B(x) = A(x) B(t)+c_0 B(y).

Each follows from sine addition or product-to-sum. This proves (9) at every real x,y. Form the monodromy on one auxiliary bit by multiplying R(x) at the W physical sites in row order. Repeated use of (9), moving the auxiliary R_12(x-y) through the product and commuting operators on disjoint sites, interchanges the two monodromies. Trace over the two auxiliary bits: whenever R_12(x-y) is invertible, its conjugation disappears in that trace. This gives T(x)T(y)=T(y)T(x). At the isolated exceptional differences where R is singular the equality follows by continuity. The same proof also gives commutation with a fixed diagonal seam twist, since R_12 conserves total bit count and commutes with the product of the two identical diagonal twists; that stronger fact is not needed below.

Thus any two positive row matrices commute, including when parameters are interchanged. By (4), each T and each fixed-p block T_p is real normal. For p in 0,...,W each positive-weight T_p is irreducible: a single replacement of one occupied site by one unoccupied site is a valid transition, and such replacements connect the sector. Diagonal entries are positive. Perron--Frobenius gives a simple positive eigenvector f_p. Commutation implies every other T_p preserves its one-dimensional eigenspace; positivity forces its eigenvalue on f_p to be that matrix's Perron eigenvalue lambda_(p,y). Hence f_p is common to all rows. Normality gives

    ||T_(p,y)||_2=lambda_(p,y).

The matrix T_(p,y)-I is still nonnegative (diagonal entries >=2) and normal, with positive eigenvector f_p and eigenvalue lambda_(p,y)-1. A nonnegative matrix with a strictly positive eigenvector has spectral radius equal to its eigenvalue, by the weighted max-row-sum norm after diagonal scaling. Therefore

    ||T_(p,y)-I||_2=lambda_(p,y)-1.

For any complex vector v, (3) bounds the entrywise absolute values of F_j v by (T_G-I)|v|. Taking Euclidean norms and restricting to a permitted p gives

    ||F_(j,p,y)||_2 <= lambda_(p,y)-1.                   (10)

## 5. Spectral separation and the quantitative bound

A row's sum over all output profiles equals the trace of the product of two possible horizontal-bit matrices (one for each fixed input bit). They are

    L_0=[[b,0],[c,a]],  L_1=[[a,c],[0,b]].

They are conjugate by reversing both bit indices, so their Euclidean norms are equal. With min(a,b)=1 and max(a,b)<=R, their norms are at most beta: if a and b are swapped this is a transpose plus index reversal, and for max(a,b)=r in [1,R] the entries of [[r,0],[sqrt(r^2-r+1),1]] are nondecreasing. Monotonicity of the Euclidean operator norm for nonnegative matrices follows by replacing input vectors by their entrywise absolute values. Thus every row sum is at most 2 beta^W=U, by |tr(M)|<=2||M||_2 and submultiplicativity. In particular lambda_(p,y)<=U for every p,y.

Define

    Lambda=max_(p:2p-W=0 mod 3) product_y lambda_(p,y)>0.

This set is nonempty since p=W/2 is allowed. Submultiplicativity of (10) gives

    ||B_Fj||_2 <= Lambda (1-1/U)^H.

Equation (8) gives the same bound on B_TB. The permitted block B_TG itself has operator norm exactly Lambda, since its componentwise common positive Perron vectors realize the upper bound from submultiplicativity. Hence the largest singular value of the full ice product lies in the permitted vertical sectors, strictly separated from all disallowed singular values by the displayed factor. At unweighted homogeneous parameters the single-row bound is stronger in absolute terms: every forbidden-sector singular value is at most max_(allowed p) lambda_p-1. The conclusion uses (7), not a claim that every eigenvalue in one specified forbidden p matches a specified allowed p.

Use (2), |tr(MQ)|<=dim(M)||M||_2 for unitary Q, and |B|+2|G|<=2N to obtain

    |C(s)-Z(s)| <= 2N Lambda (1-1/U)^H.                  (11)

To lower-bound Z(s), choose an allowed p attaining Lambda. Write its full product as E K, where K is the last L=W/2 rows. Every entry of K in the p-sector is at least 1: a path of at most L single replacements takes any profile to any other, and stationary transitions fill unused rows; every valid seam weight is at least 1 in our scaling. Translation permutes the columns of K, so K P_p^s has all entries >=1. Thus

    Z(s) >= tr(E K P_p^s) >= sum_(u,v) E(u,v).

Normalize the common f_p by max f_p=1. At a row with f_p(u)=1, (E f_p)(u) equals the product of the first H-L Perron eigenvalues, and is at most that row's sum. The last L Perron factors are at most U^L. Consequently Z(s)>=Lambda/U^L, proving (1) from (11). The H=L case uses E=I and the same argument. The denominator estimate does not need the eigenvalues of a heterogeneous unsheared product to be nonnegative.

Finally, when W<= (1-delta)log(H)/log(beta), U<=2 H^(1-delta), while log(2 N U^L)=O_R(W^2)=O_R(log^2 H). The logarithm of the right side of (1) is at most O_R(log^2 H)-H^delta/2, tending uniformly to minus infinity. This also applies to fixed even widths. At R=1, beta is the golden ratio, since the singular values of [[1,0],[1,1]] are beta and beta^-1. Equation (1) is usually numerically loose; it is a uniform theorem, not an estimate of the sharp correlation length.

## 6. Reproduction and limits

[Integer regression](../sims/row-spectrum-agent10.py) is independent of eigenvalue numerics. It builds transfers by the cyclic bit-conservation rule and checks commutation, transposition, every entrywise Fourier cancellation in squared Eisenstein absolute values, and (6) for k=1,2,3. Executed locally 1 December 2026: 144 pairs of row matrices (both representations), 152 sequences of 1--4 rows, 456 exact singular-moment identities, widths 2,4,6,8; all assertions passed. The analytic proofs above do not depend on these finite tests. This is a new quantitative consequence of the finite identity combined with classical integrability; independent review and priority assessment are pending. The square-aspect-ratio winding law, arbitrary sitewise real weights, and optimal gap rate remain open in this work.

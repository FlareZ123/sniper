# An infinite block-diagonal paired-core extension family

Agent 46, 2026-12-04, issue #153. Author-level companion to the [rank-two semifield reduction](rank-two-semifield-paired-extension-agent46.md). Independent review and scoped priority pending. The theorem constructs a larger partial paired cover, not a full sharp cover.

## Theorem

For every even prime power q>=4 and odd integer m>=3, put d=2m and k=2d-1=4m-1. There exist a functional ell on K=F_(q^d), ell(1)=1, and an invertible linear Delta with ell(w Delta(w))=0 for all w, such that the canonical paired core of [Agent 24](canonical-two-coset-symplectic-obstruction-agent24.md) admits a four-coset partial spread extension. More explicitly, some block-diagonal N is compatible with every map in R and N0+R, where

    X=ker ell, pi(t)=t-ell(t),
    R_a(x,w)=(pi(aw),ax+a^2w),
    N0(x,w)=(x,Delta(w)).

Thus the core with 2q^d+2 paired endpoints has at least 2q^d mutually disjoint isolated k-spaces. In contrast with the small binary d=4 census, this gives an infinite positive family of individually extendible canonical paired cores. No claim is made that any of these can be completed to the full required q^k-2q^d isolates.

## Proof

Write L=F_(q^m), Q=q^m, and let sigma be q-Frobenius on L. Choose c in L^* satisfying both

    Norm_(L/F_q)(c) != 1,
    Tr_(L/F_q)(1/(c+1)) != 0.

Such a choice exists: the first condition leaves (Q-1)(q-2)/(q-1) elements, all unequal to 1. This number exceeds Q/q for q>=4 and m>=3. The injective map c->1/(c+1) has at most Q/q values of relative trace zero. By nondegenerate base-field trace pairing, choose z0 in F_q^* such that delta=z0/(c+1) has absolute trace Tr_(L/F_2)(delta)=1.

Represent the quadratic extension K=L(theta) by theta^2+theta+delta=0, irreducible by the elementary characteristic-two trace criterion for the image of z->z^2+z. For t=u+v theta define

    ell(t)=Tr_(L/F_q)(u),
    T(t)=u^sigma + c v^sigma theta.

Then ell(1)=1 because m is odd. T is invertible, preserves ell, and fixes precisely F_q: the first-coordinate fixed points are F_q, while v=c v^sigma with nonzero v would force Norm(c)=1. Consequently (I+T)|_X is an automorphism of X, since its kernel on K is F_q and X meets F_q trivially. Set C=((I+T)|_X)^(-1). For t=Cx+s, x in X and s in F_q, we have t+x=T(t).

We claim there are at least two distinct missing L-directions among the products t T(t), t nonzero. They are directions different from L and theta L.

Indeed the direction is well-defined on the projective L-line of t, since T is sigma-semilinear over L. In coordinates, write a direction as the slope (theta coefficient)/(constant coefficient), with slope infinity for zero constant. The domain direction L maps to slope 0. For the other directions, represented by t=z+theta with z in L, the product has coordinates

    A(z)=z z^sigma+c delta,
    B(z)=c z+z^sigma+c.

These coordinates never vanish simultaneously, since t and T(t) are nonzero. There is exactly one finite z with B(z)=0: the linear map z->z^sigma+c z is bijective by Norm(c)!=1. This produces a collision with the domain direction L at slope 0. There is a second collision, between z=0 and z=z0, at the nonzero finite slope 1/delta. In fact z0^sigma=z0 and z0=(c+1)delta, so A(z0)=delta B(z0), with both coordinates nonzero. The two collisions have different output slopes. Therefore the image of the Q+1 directions has cardinality at most Q-1. Slope infinity occurs because A(z)=0 has a unique solution: gcd(q+1,Q-1)=1 for odd m and even q. Slope zero also occurs, so at least two missing slopes r,s are finite and nonzero.

Take two such slopes, r!=s, and define

    a=1+r theta,
    b=(r+s)theta,
    B(w)=a w^Q,
    Delta(w)=b w^Q,
    N(x,w)=(Cx,B(w)).

The maps B and Delta are F_q-linear and invertible. Also ell(w Delta(w))=0 since w^(Q+1) lies in L and b lies in theta L. For the rank-two space associated with N, the determinant is

    t(t+x)+w B(w)=t T(t)+a w^(Q+1).

It cannot vanish off the zero input: if t,w are both nonzero, the two nonzero summands are in different projective L-directions, by the choice of r; if exactly one is nonzero, that summand is nonzero. Thus the rank-two space is maximum nonsingular. Its Delta shear has determinant t T(t)+(a+b)w^(Q+1), also anisotropic because a+b=1+s theta. The exact paired compatibility criterion of the rank-two reduction now proves N compatible with both initial cosets. The four cosets R,N0+R,N+R,N+N0+R are pairwise compatible and the inverse canonical trade produces the claimed 2q^d isolates. QED.

## Explicit diagnostics

The standalone [paired-subfield-agent46.py](../sims/paired-subfield-agent46.py) constructs finite field arithmetic with explicit irreducible polynomials, finds c and z0 satisfying the proof, and checks the projective directions. In the first two examples it also checks all elements of K, the fixed points and bijectivity of T, trace preservation, the norm direction and both missing determinant directions. Executed locally:

    q=4, m=3, c=2, z0=1, delta=62, missing=22, selected=[2, 4]: PASS
    q=8, m=3, c=2, z0=1, delta=496, missing=228, selected=[1, 7]: PASS
    q=4, m=5, c=2, z0=1, delta=1016, missing=396, selected=[5, 6]: PASS

The integers are bit-packed field elements in the indicated polynomial bases, not ordinary residues modulo Q. The infinite theorem is analytic and does not rely on these diagnostics.

## Scope and next directions

The conditions q>=4 and odd m enter in separate ways: the scalar coefficient norm must differ from 1, and ell(1) must be nonzero. This proof does not cover q=2 or d divisible by four. The [binary d=6 exact norm-block classification](binary-eleven-block-norm-paired-extension-agent46.md) handles q=2,m=3 by a different finite method, including the case of one missing infinite slope, and proves a general q^m upper bound for such whole-coset families. Furthermore a family all of whose high maps preserve the same decomposition X=(ker Tr_(L/F_q)) + theta L cannot give a complete high spread set: evaluating at a nonzero vector of the first summand gives at most q^(m-1) distinct values instead of q^(2m-1). A full completion will require different block structures or a non-coset-invariant family. The construction provides explicit starting points for that harder question; it does not resolve unrestricted odd equality or alter the original gonality solution count.

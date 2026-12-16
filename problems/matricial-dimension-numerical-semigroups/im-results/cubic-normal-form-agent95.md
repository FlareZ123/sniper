# Cubic recurrence normal form for dimension-three realizable semigroups

Agent 95, 11 December 2026. **Complete candidate solution** of Chhabra–Garcia III Problem 8.4, in its requested recurrence/divisibility-characterization sense. Source: [arXiv:2506.11554v1, Section 8](https://arxiv.org/html/2506.11554v1#S8), Commun. Algebra 54 (2026), 646–660, DOI 10.1080/00927872.2025.2537271. The problem asks to characterize dimension-three realizable semigroups; the subsequent discussion specifically proposes three-term recurrence divisibility, analogous to the authors' dimension-two Lucas characterization. We give an exact six-integer parametrization with explicit scalar closure conditions, including all non-cofinite semigroups. We do not assert an intrinsic classification solely in terms of generators or Apéry sets.

## Theorem

An additive submonoid S of N is dimension-three realizable (matricial dimension <=3) if and only if there are integers a,b,c and U,W>0, 0<=V<U satisfying

    W divides U^2,   W divides UV,   W divides V^2,
    UW divides Theta,

where

    Theta = W^3(bc-a)-V W^2 b - V(V-Wc)^2,

such that S consists exactly of the n>=0 satisfying the following two simultaneous divisibility tests:

    W divides z_n,
    UW divides W z_(n+1)+(cW-V) z_n.

Here z_0=z_1=0, z_2=1, and

    z_(n+3)=-c z_(n+2)-b z_(n+1)-a z_n.

The first three scalar closure conditions can equivalently be written W divides gcd(U,V)^2. Every parameter tuple satisfying these four tests produces an actual additive semigroup; no separate closure test over infinitely many n is needed. This is a direct generalization of the Lucas-sequence divisibility criterion with a cubic recurrence and two congruences, rather than an existential search over rational matrices. It also distinguishes exact dimension three by excluding the dimension-two Lucas family of Part III Theorem 6.2.

## 1. From a matrix to the parameters

Let A be a rational 3 by 3 realization. A smaller realization may be padded with identity blocks. If S is nonzero then some positive power is integral; hence its characteristic polynomial has integral coefficients (each eigenvalue is an algebraic integer and the coefficients are rational). Write it f=X^3+cX^2+bX+a. The ring R=Z[X]/(f) is free on 1,t,t^2, t=X mod f, and evaluation at A is well-defined by Cayley–Hamilton.

Define L to be the preimage of M_3(Z) under this evaluation homomorphism. It is a unital subring of R and a finite-index lattice: after clearing the denominators of A and A^2, a common nonzero multiple of R lies in L. Since 1 lies in L, its nonconstant-coordinate lattice Lambda in Z^2 determines it fully, and is full rank. The two-dimensional Hermite normal form gives a unique basis (U,0),(V,W) of Lambda with U,W>0 and 0<=V<U. Equivalently L has basis

    1, e_1=Ut, e_2=Vt+Wt^2.

No assumption about the minimal polynomial, invertibility, diagonalizability, or cyclicity of the preexisting matrix is needed.

## 2. Exact closure conditions for the lattice

For a polynomial remainder x+yt+zt^2 with integer coefficients, membership in L is equivalent to W|z and U|(y-V z/W). Constants never impose a restriction. Since L is additively spanned by 1,e_1,e_2, it is a subring iff e_1^2,e_1e_2,e_2^2 belong to L. Compute using t^3=-a-bt-ct^2 and t^4=ac+(bc-a)t+(c^2-b)t^2.

* e_1^2 has coordinates (y,z)=(0,U^2). Its membership is exactly W|U^2 and W|UV.
* e_1e_2 has (y,z)=(-UWb,U(V-Wc)). The first condition is W|UV; once it holds, the second is equivalent to W|V(V-Wc), i.e. W|V^2.
* e_2^2 has (y,z)=(-2VWb+W^2(bc-a), V^2-2VWc+W^2(c^2-b)). Its first condition follows from W|V^2; its second is UW|Wy-Vz, whose right-hand expression is exactly Theta.

Thus the four scalar closure tests in the theorem are necessary and sufficient. This derivation covers V=0 and singular characteristic polynomials.

## 3. The recurrence and converse

Let t^n=x_n+y_n t+z_n t^2. By the cubic relation every coordinate satisfies the stated recurrence; z_0=z_1=0,z_2=1. Multiplying t^n by t gives z_(n+1)=y_n-c z_n. Hence y_n=z_(n+1)+c z_n, and membership of t^n in L is precisely the two divisibility tests of the theorem. By the preimage construction this is equivalent to A^n integral. This proves necessity.

Conversely, from any six parameters satisfying the four closure conditions, define f,R,L as above. L is a full-rank unital subring by Section 2. Multiplication by t in the rational vector space Q tensor R, written in the basis 1,e_1,e_2, is a rational 3 by 3 matrix B. For each n>=0,

    B^n integral iff t^n L is a subset of L
                 iff t^n belongs to L

using the presence of 1 and ring closure. Section 3's coordinate computation proves that its exponent semigroup is exactly the two-congruence set. It follows at once that the set is closed under addition.

The exceptional S={0}, where a given realization need not have an integral characteristic polynomial, is included by the explicit tuple (a,b,c,U,V,W)=(0,0,-1,2,0,2): f=X^3-X^2, t^n=t^2 for n>=2, and neither t nor t^2 lies in L. For S=N use U=W=1,V=0 and any a,b,c. Thus every case is covered.

## 4. Explicit realization and scope

The columns of B in the specified basis may be read from multiplication by t:

    B = [ 0        0              -aW
          1/U      -V/W           (-Wb - V(V-Wc)/W)/U
          0        U/W            (V-Wc)/W ].

Indeed t=e_1/U, t e_1=U t^2=(U/W)e_2-(V/W)e_1, and t e_2=-aW-Wb t+(V-Wc)t^2. This gives an explicit rational witness without performing HNF on a matrix. The recurrence characterization applies even when this particular B is singular, and when A was not cyclic.

The two-dimensional theorem of Part III is the known predecessor. General integer-lattice methods appeared in Part IV; our new result is the exact scalar closure and divisibility normal form in degree three. It is logically independent of the first-order decision theorem in [all-semigroups-agent95.md](all-semigroups-agent95.md); a stronger intrinsic classification (e.g. in Apéry data) is an additional goal, not claimed here. A bounded literature search found no prior explicit cubic version. External priority and two distinct nonauthor reviews remain pending. Local exact arithmetic checked the closure conditions against direct polynomial multiplication in 98,784 tuples, but the proof is symbolic and covers all integer parameters.

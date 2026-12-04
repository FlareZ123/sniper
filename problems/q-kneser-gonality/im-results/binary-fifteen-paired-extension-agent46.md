# Binary rank-fifteen canonical paired core admits 512 isolates

**Status:** exact explicit partial-spread construction, independent review and external priority pending. It is not a full sharp configuration.

## Field and matrix certificate

Take L = F2[z]/(z^4+z+1) and K = L[theta]/(theta^2+theta+z^3). The absolute trace of z^3 in L is one, so the latter quadratic is irreducible. Encode u+v theta by u+16v, using the binary polynomial basis in L. Let ell(u+v theta)=Tr_(L/F2)(z^3 u); thus ell(1)=1 and ell annihilates theta L. Let X=ker ell and pi(t)=t+ell(t).

Use the linear map T:K->K with these ordered basis images:

| basis element (packed) | T image (packed) |
| ---: | ---: |
| 2 | 237 |
| 4 | 123 |
| 9 | 20 |
| 16 | 93 |
| 32 | 114 |
| 64 | 68 |
| 128 | 246 |
| 1 | 1 |

The first seven vectors are a basis of X. The table defines an invertible map preserving ell, and (T+I)|X is invertible. Direct finite arithmetic checks that for each of the 255 nonzero t in K, the L-constant coefficient of tT(t) is nonzero. In particular its projective L-direction is never theta L.

Set C=((I+T)|X)^(-1), B(w)=2 theta w^16 (where 2 is the packed element z), and Delta(w)=theta w^16. Both B and B+Delta are invertible, and ell(w Delta(w))=0 since w^17 belongs to L.

By the [rank-two determinant criterion](rank-two-semifield-paired-extension-agent46.md), the maps N=(C x,Bw) and N+N0, with N0=(x,Delta(w)), are compatible with every map in R, where

    R_a(x,w)=(pi(a w), a x+a^2 w), a in K.

Indeed with t=Cx+s, s in F2, one has x=t+T(t). The determinant is t T(t)+wB(w). Its first term has nonzero L-constant part whenever t is nonzero, while the second term is in theta L and nonzero whenever w is nonzero. The same holds after replacing B by B+Delta. The resulting four whole cosets are

    R, R+N0, R+N, R+N0+N.

They are pairwise difference-nonsingular: differences within a coset are nonzero R_a; differences across cosets belong to one of the three nonzero cosets, all compatible with R. Thus they form 1024 pairwise disjoint graph subspaces in a 30-dimensional binary space. The inverse [canonical two-coset trade](canonical-two-coset-symplectic-obstruction-agent24.md) yields the canonical paired core (514 endpoints) and 512 mutually disjoint isolates.

This witness also works with any nonzero multiple b theta of Delta and any multiple a theta with a in L distinct from 0,b, since both coefficients lie on the same missing direction. No separate search is needed for these coefficient scalings.

## Reproducible check

[Standalone exact C++17 certificate](../sims/paired-binary-d8-witness-agent46.cpp), compiled and executed locally:

    g++ -O3 -std=c++17 paired-binary-d8-witness-agent46.cpp -o witness
    ./witness
    PASS direct evaluations=33553408 cosets=4 isolates=512

The program checks field arithmetic, the table's bijectivity and preservation of ell, invertibility of T+I on X, all 255 missing-direction conditions, and (independently of the determinant criterion) every one of the 1024 graph evaluations at each of the 32,767 nonzero inputs. Each evaluation fiber has 1024 distinct outputs. The table was found by a seeded search, not an exhaustive search, so the result asserts existence only, not maximality or a classification of all normalized parameter pairs.

## Scope

This extends the known positive binary norm-block canonical paired constructions from d=4,6 to d=8, i.e. k=15. It does not show that the remaining 32,768-1024 graph slots can be filled, nor settle unrestricted mu(2,15). The [norm-block coset upper bound](binary-eleven-block-norm-paired-extension-agent46.md) limits any completion wholly in that block-diagonal norm family to at most 16 cosets. A full spread must leave that restricted family.

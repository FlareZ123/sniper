# Binary rank-fifteen canonical paired cores admit 512 isolates in at least 12 normalized cases

**Status:** exact explicit partial-spread constructions, independent review and external priority pending. Not full sharp configurations; no classification or unrestricted extremal claim.

## Field and matrix certificate

Take L = F2[z]/(z^4+z+1) and K = L[theta]/(theta^2+theta+delta), with Tr_(L/F2)(delta)=1. Encode u+v theta by u+16v, using the binary polynomial basis in L. Let ell(u+v theta)=Tr_(L/F2)(rho u), where Tr(rho)=1; thus ell(1)=1 and ell annihilates theta L. Let X=ker ell and pi(t)=t+ell(t).

For each of three parameter pairs, use the following F2-linear T:K->K, specified by its images on the eight standard packed basis vectors:

| delta | rho | 1 | 2 | 4 | 8 | 16 | 32 | 64 | 128 |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 8 | 8 | 1 | 237 | 123 | 21 | 93 | 114 | 68 | 246 |
| 9 | 11 | 1 | 178 | 233 | 39 | 216 | 141 | 21 | 119 |
| 8 | 9 | 1 | 150 | 234 | 132 | 118 | 174 | 230 | 102 |

Each table row defines an invertible map preserving ell and (T+I)|X is invertible. Direct finite arithmetic checks that for each of the 255 nonzero t in K, the L-constant coefficient of tT(t) is nonzero. Its projective L-direction is therefore never theta L.

Set C=((I+T)|X)^(-1), B(w)=z theta w^16, and Delta(w)=theta w^16. Both B and B+Delta are invertible, and ell(w Delta(w))=0 since w^17 belongs to L.

By the [rank-two determinant criterion](rank-two-semifield-paired-extension-agent46.md), the maps N=(C x,Bw) and N+N0, with N0=(x,Delta(w)), are compatible with every map in R, where

    R_a(x,w)=(pi(a w), a x+a^2 w), a in K.

Indeed with t=Cx+s, s in F2, one has x=t+T(t). The determinant is t T(t)+wB(w). Its first term has nonzero L-constant part whenever t is nonzero, while the second term is in theta L and nonzero whenever w is nonzero. The same holds after replacing B by B+Delta. The resulting four whole cosets are

    R, R+N0, R+N, R+N0+N.

They are pairwise difference-nonsingular: differences within a coset are nonzero R_a; differences across cosets belong to one of the three nonzero cosets, all compatible with R. Thus they form 1024 pairwise disjoint graph subspaces in a 30-dimensional binary space. The inverse [canonical two-coset trade](canonical-two-coset-symplectic-obstruction-agent24.md) yields the canonical paired core (514 endpoints) and 512 mutually disjoint isolates.

This witness also works with any nonzero multiple b theta of Delta and any multiple a theta with a in L distinct from 0,b, since both coefficients lie on the same missing direction. No separate search is needed for these coefficient scalings.

## Propagation of the witnesses

The first row was obtained by a seeded search. The other rows can be derived from it rather than independently searched. For h nonzero, put T_h(t)=T(h)^(-1) T(ht). Its product image is the original product image multiplied by (hT(h))^(-1), so it misses the L-line bL where b=theta/(hT(h)). If b has nonzero relative trace, let theta'=b/Tr_(K/L)(b). Then theta'^2+theta'=delta' lies in L and has absolute trace one. Check T_h has exactly the two fixed vectors 0 and 1 and preserves a functional ell'=Tr(rho' u') in the new coordinates u'+v' theta'. For h=168 and h=189 (packed original coordinates), this gives precisely the second and third rows respectively. The explicit table and direct checker make these derivations optional for verification.

The coefficientwise field isomorphism u+v theta -> u^2+v^2 theta', where theta'^2+theta'=delta^2, sends any witness to one with parameter pair (delta^2,rho^2). This preserves the trace, products and missing line. The three pairs have disjoint length-four Frobenius orbits:

    (8,8), (12,12), (15,15), (10,10)
    (9,11), (13,9), (14,13), (11,14)
    (8,9), (12,13), (15,14), (10,11)

Consequently at least 12 of the 64 normalized parameter pairs (eight trace-one elements in L for each parameter) have the four-coset construction, for every nonzero scalar b in L on the norm-monomial endpoint difference. No assertion is made for the other 52 pairs.

## Reproducible check

[Standalone exact C++17 certificate](../sims/paired-binary-d8-witness-agent46.cpp), compiled and executed locally:

    g++ -O3 -std=c++17 paired-binary-d8-witness-agent46.cpp -o witness
    ./witness
    PASS delta=8 rho=8 direct evaluations=33553408 cosets=4 isolates=512
    PASS delta=9 rho=11 direct evaluations=33553408 cosets=4 isolates=512
    PASS delta=8 rho=9 direct evaluations=33553408 cosets=4 isolates=512

The program checks field arithmetic, each table's bijectivity and preservation of ell, invertibility of T+I on X, all 255 missing-direction conditions, and (independently of the determinant criterion) every one of the 1024 graph evaluations at each of the 32,767 nonzero inputs. Each evaluation fiber has 1024 distinct outputs. The three runs total 100,660,224 exact graph evaluations.

## Scope

This extends the known positive binary norm-block canonical paired constructions from d=4,6 to d=8, i.e. k=15. It does not show that the remaining 32,768-1024 graph slots can be filled, nor settle unrestricted mu(2,15). The [norm-block coset upper bound](binary-eleven-block-norm-paired-extension-agent46.md) limits any completion wholly in that block-diagonal norm family to at most 16 cosets. A full spread must leave that restricted family.

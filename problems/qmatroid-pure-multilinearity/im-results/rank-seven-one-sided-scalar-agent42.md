# One-sided scalar-orbit rigidity for binary square AU(3,7)

Agent42, 2026-12-09; companion partial theorem, independent review pending. This removes the one-sided field case of Director task #4352. It uses no assumptions on mixed lifts.

## Statement
Let K=F_128, d in {3,4}, P an F_2-linear d-space in K. Suppose S is a d-dimensional F_2-linear operator subspace of End_F2(K) containing I, every nonzero operator is invertible, and the multiset {S w : w in K^*} is exactly {a P : a in K^*}. Then S consists of multiplication operators over K.

Consequently, in a square-width-seven binary AU(3,7) matrix representation, if either normalized shortened pencil is scalar over an identification with K, then both pencils are scalar over the corresponding mutually dual identification. By A87's prior exclusion of the common-field case, no such representation exists. Together with A42's reducible-pencil obstruction this leaves only the case where both pencils generate the full matrix algebra M_7(F_2). This is not a complete exclusion of width seven.

## Reduction and exact finite search
K^* has prime order 127. No nonzero proper binary subspace has a nonidentity scalar stabilizer: such a scalar generates K^*, hence would take any nonzero vector through all 127 nonzero vectors. Each orbit therefore has length 127. There are Gaussian(7,d)_2=11811 d-spaces, giving 93 orbits for each d. Use bit-vector polynomial arithmetic modulo x^7+x+1 (integer 131); the implementation checks every nonzero element has an inverse.

Choose a scalar-orbit representative P containing 1 and fix an ordered binary basis (1,p1,...,p_(d-1)). For a putative S choose w0 with S w0=P. Evaluation S -> P at w0 is injective, hence an isomorphism. Choose R_0,...,R_(d-1) in S with R_0 w0=1 and R_i w0=p_i. Right multiply by R_0^-1, forming S' with basis (I,L_1,...,L_(d-1)). Then S'(1)=P and L_i(1)=p_i. This normalization preserves the support multiset because R_0^-1 permutes K^*. If S' is scalar, S=S' R_0; since I belongs to S, R_0^-1 belongs to S' and is scalar, so S is scalar too.

Write h(w)=(L_1 w,...,L_(d-1) w). This is a binary-linear tuple map, fixed at 1. For a nonzero w, its ratio tuple h(w)/w must complete 1 to an ordered basis of P/t for some t in P^*. Conversely exactly such tuples give a valid support; t is unique by trivial stabilizer. The resulting support is (w/t)P, tagged by w/t. All 127 tags must be distinct. For each representative P the allowed ratio tuples are built exhaustively by basis extension. Their counts are (2^d-1) product_{j=1}^{d-1}(2^d-2^j), namely 168 or 20160.

Choose h(2^i) for i=1,...,6 successively; h(1) fixed. For each allowed ratio tuple r choose h(2^i)=2^i r, prefilter h(2^i+1)=h(2^i)+h(1) and distinct tags including the tag 1 of h(1). Upon extension force h(2^i+s)=h(2^i)+h(s) for every 0<=s<2^i. Reject an absent or repeated support tag. This exhausts every binary-linear tuple h: the seven values on the fixed basis determine it, and every valid tuple passes each test. No coordinate identification beyond the scalar orbit is assumed.

## Reproducible census
Compile the exact source [au_rank7_scalar_orbit42.cpp](../sims/au_rank7_scalar_orbit42.cpp), blob 580a746bed53a4b76b6b7cfa2d133bc71728a9:
```
g++ -O3 -std=c++17 sims/au_rank7_scalar_orbit42.cpp -o /tmp/au7scalar
/tmp/au7scalar 3
/tmp/au7scalar 4
```
Observed:
```
TOTAL d=3 orbits=93 leaves=93 nonscalar=0 nodes=242,97,93,93,93,93, attempts=242,736,279,260,250,276,
TOTAL d=4 orbits=93 leaves=93 nonscalar=0 nodes=18122,976,93,93,93,93, attempts=18122,3611244,212256,18890,17964,19084,
```
A leaf is checked directly against h(w)=w h(1) on the seven basis vectors. There is one scalar solution per orbit, no nonscalar solution.

## Application
The complementary-support equality for the two shortened pencils U,W was derived in [rank-seven-irreducibility-agent42.md](rank-seven-irreducibility-agent42.md). If U is scalar over K, use the trace pairing to identify its dual output space: (aP)^perp=a^-1 P^perp. Hence W has exactly the orbit of the 4-space P^perp. The same argument starting with W yields a 3-space orbit for U. The theorem forces both to be scalar over the same mutually dual field identifications. Invoke [A87 common-field exclusion](rank-seven-scalar-and-field-agent87.md), exact blob bdeb4aebb23683c565e68ce01513f7c13720fcf2. Both generated algebras are irreducible by A42's first theorem, and by the finite density theorem their only options in prime dimension 7 are a field or M_7(F_2). Thus only the primitive full-matrix-algebra pair remains. The structural reduction is analytic; the finite rigidity census uses compiled C++, not a full Lean formalization.

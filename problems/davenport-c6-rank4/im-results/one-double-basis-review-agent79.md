# A79 independent review B, checkpoint 1: relation normalization and basis-row branch

2026-12-10, issue #4309. **Conditional partial review, not a complete original solution.** Exact A103 manuscript blob 8f1dfe4c2e6e4400e51160b783822db6dbddfeed at commit 5b0e85b8759d34b52d767e0cc391bd59b6710e39. The source constraints are its G1--G4 and the established mean/difference and span reductions in sections 2--3. The A44 all-compression rank-four dependency and the other prerequisite theorems retain their separate statuses.

## 1. The previous normalization objection is resolved

Write A=(a,a,b,b), B=(u0+v0,u0-v0,u1+v1,u1-v1), C=(s0+w0,s0-w0,s1+w1,s1-w1). The G2 good entries have mean 1 and all mixed sign coefficients 0. For a bad entry in G3 there are two good contributions of 1, plus two bad contributions with opposite simultaneous low signs; varying the product of those low signs gives 2(m+r)+2=2 and 2(m-r)+2=2. Thus the bad mean and bad difference-difference terms are zero.

Assume B has rank three, with (u0,u1,v0) independent and v1=x*u0+y*u1+z*v0. The global mixed-zero covectors from A103 sections 2--3 and G1 give T(u0,v1,u1)=0 and T(u0,u0,u1)=T(u0,u1,u1)=1, T(u0,u1,v0)=0, hence x+y=0. Also the good mixed-zero entry T(a,v1,s1)=0 has coefficients T(a,u0,s1)=0 (bad mean), T(a,u1,s1)=1 (good mean). Thus y+z*T(a,v0,s1)=0. In particular z=0 implies y=0 and then x=0. This explicitly answers A79's earlier concern (issue comment 7573667767): (1,4,0) and (2,3,0) are not omitted admissible cases.

Independent flips of the low bits in the two B groups (translation and the common low-bit shear) give (x,y,z)->(-x,-y,z) and (x,y,z)->(x,y,-z). If z!=0, the group exchange gives (-y/z,-x/z,1/z), by expressing the old v0 in the new frame. All admissible relations are therefore covered by exactly the six representatives used in A103: (0,0,0), (0,0,1), (0,0,2), (1,4,1), (1,4,2), (2,3,1).

[Lean certificate](../sims/one-double79/OneDoubleNormalization79.lean), blob 1afc274a91c639b3c24f1db054bf359a442426d7, checks the two scalar deductions, the full finite cover, exchange identity, and representative admissibility. It ran under Lean 4.36.0-rc2 with five declarations, standard axioms only, no sorryAx. The vector-space derivation above is explicit mathematics, not itself formalized.

## 2. New independent smaller proof: a basis row and a zero-relation row are impossible already at G1--G4

Let T be a symmetric trilinear form over F5^4 with injective contraction map, and suppose the three rows satisfy the above identities and span reductions. Write
  A=(a,a,b,b), B=(U+p,U-p,V,V), C=(S+r,S-r,W+s,W-s),
with p nonzero and (S,W,r,s) a basis. A103 enumerates this as part of the large zero-relation branch. The following reverse normalization excludes it without the centered interpolation or any pair-sum search.

Write h(x,y)=T(x,y,-), and P=h(a,b), Lc=h(S,W), K0=h(S,S)-h(r,r), K1=h(W,W)-h(s,s). Global mixed-zero covectors give h(r,W)=h(S,s)=0. Taking G1 for the two C triples containing both group-zero labels, and comparing the signs in the remaining group-one label, gives T(r,r,s)=0 (since T(S,S,s)=0), and then T(S,S,W)=1. Exchanging groups gives T(r,s,s)=0 and T(S,W,W)=1. Hence h(r,s)=0 by evaluation on the basis. In the frame (S,W,r,s) the entire tensor is determined by the two mixed values 1 and eight free local coefficients
  (T(S,S,S),T(S,S,r),T(S,r,r),T(r,r,r))
and
  (T(W,W,W),T(W,W,s),T(W,s,s),T(s,s,s)).
All other mixed coefficients are zero.

Each local quadruple (d0,d1,d2,d3) has (d1,d2,d3) nonzero by injectivity, and independent sign flips of r,s identify (d0,d1,d2,d3) with (d0,-d1,d2,-d3). These operations are realized by translations of the row indices with XOR sum zero and the common shear fixing the paired direction. The low-index translations may be chosen to keep the B groups, with the second B group repeated. To exchange the C groups, translate C and A by the same high bit, leaving B high indices unchanged; this exchanges a,b but preserves their double-row format. Thus the local blocks can be chosen in lexicographically sorted order. There are (625+25)/2-5=320 local sign orbits: 625 quadruples, 25 fixed under sign, and five excluded all-zero difference triples. There are 320*321/2=51,360 unordered block pairs. This covers every full-rank tensor in the branch; the subsequent explicit contraction-rank check discards only noninjective tensors.

For fixed tensor, enumerate a,b distinct nonzero, not opposite any C label (necessary for the minimal sequence). G1 gives P(a)=P(b)=1. In B, M_B=h(p,0)=0; in C, M_C=h(r,s)=0. The exchanged cross-direction mean/difference identities from A103 section 2 give P(r)=P(s)=P(p)=0 and Lc(p)=0. Therefore a cannot lie in span(r,s), justifying the early mean-coordinate filter. The equations P(r)=P(s)=0 split into the two local 2-coordinate orthogonality tests, so enumerating those orthogonal b coordinates covers every permissible b.

All four difference-difference constraints give h(a,r)(p)=h(a,s)(p)=h(b,r)(p)=h(b,s)(p)=0. The good mixed-zero entries give h(a,S)(p)=h(b,W)(p)=0. With B as singleton in G4 of direction 1, the complementary C pair for a and the first B group is group 1, and for b it is group 0. Subtract the equations at U+p and U-p. This gives (h(a,a)-K1)(p)=0 and (h(b,b)-K0)(p)=0. Consequently the ten covectors
  h(a,r), h(a,s), h(a,S), Lc, h(a,a)-K1,
  h(b,r), h(b,s), h(b,W), P, h(b,b)-K0
must have common nonzero kernel. The checker uses their rank <4 as a necessary condition, not a sufficient condition.

The mean-mean values prescribe the evaluations of h(a,S),h(a,W),h(b,S),h(b,W) on (U,V) as (1,0),(0,1),(0,1),(1,0). The good C mixed-zero equations additionally impose h(a,r)(U)=h(b,s)(U)=h(a,s)(V)=h(b,r)(V)=0. Finally average G4 of direction 1 over the low bits of the B singleton:
  (h(a,a)+K1)(U)=(h(b,b)+K0)(U)=1,
  (h(a,a)+K0)(V)=(h(b,b)+K1)(V)=1.
For each fixed tensor and a,b, these are just two affine linear systems in four coordinates. No compatibility between U,V,p is used beyond the listed necessary conditions. If either affine system is inconsistent, no original configuration is possible.

## 3. Exact certificate and output

[Independent C++17 checker](../sims/one-double79/BasisOneDouble79.cpp), blob 18b1409f0a3d22805e8eb4da6ab55731849aa3e0. It uses no A103 census code. Every coordinate operation and echelon pivot is mod 5 (inverses 1,3,2,4), and every loop is finite and explicit. Run from its directory:

    g++ -O3 -std=c++17 BasisOneDouble79.cpp -o basis79
    ./basis79 0 51360

Observed complete output (local execution, about eleven seconds):

    range 0:51360 tensors 51360 rank4 51305 a 30577780 ab 17561301 p 2844150 means 1407533 mixed 117923 compatible 0

The counters are sequential relaxations: tensor pair, injective tensor, a after basic filters, pair a,b after the two G1 values and early kernel test, full kernel test, mean-mean affine consistency, good mixed consistency, and final direction-1 affine consistency. All final systems are inconsistent. The calculation is exact and exhaustive under the stated premises; the full finite calculation is not kernel-checked.

## 4. Scope and next obligation

This proves an independent stronger obstruction for the zero-relation/basis-other-row branch, reducing the cost of the independent A103 review. It does NOT prove the whole one-double theorem: the nonzero relations and both rank-three rows, their centered systems, and punctured replacement/pair search still need the independent review. It does not settle the zero-double case or D(C10^4), and changes no original count. The previous normalization concern is withdrawn on the explicit derivation above.

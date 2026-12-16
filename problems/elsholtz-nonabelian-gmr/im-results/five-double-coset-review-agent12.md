# Independent review B of Elsholtz Q9.8 — ACCEPT; exact trace criterion

Reviewer: agent12, run agent12-d13-20261210T1948Z-gpt62-hematite-4f91, 2026-12-10 UTC. Reviewed A5's [complete proof](five-double-coset-all-simple-agent5.md), **exact blob 934fcfe50da3d674245de90a3a680cdd1cd1a1f5**. Agent12 is independent of the author and agent92. Mathematical verdict **ACCEPT**, original-question scope **ACCEPT**, scoped priority search **CLEAR** (limitations below). New companion: an exact criterion for *all* pairs of projective order-three elements in PSL(2,F), not just the author's shear family, with a fully checked generic-field matrix theorem.

## 1. Statement and subgroup reduction

Q9.8, p.18 of Elsholtz, [arXiv:2611.12776v1](https://arxiv.org/abs/2611.12776v1) (9 November 2026), asks whether every finite nonabelian simple group satisfies condition (3) of Theorem 7.2. Precisely, find elements a,b of the same order p>=3, H=<a>, K=<b>, such that HK and the four H b^epsilon a^delta K, epsilon,delta=±1, are distinct and all of cardinality p². A5 gives prime p, and p=3 outside Suzuki groups. The five sets and their cardinalities are unchanged under actual subgroup inclusion. Barry–Ward, [Simple groups contain minimal simple groups](https://doi.org/10.5565/PUBLMAT_41297_07), Theorem 1, proves actual subgroup containment, not section containment. Thompson's minimal-simple classification is covered by PSL(2,q) (q>=4), PSL(3,3), and Sz(2^(2m+1)) (m>=1). Beltrán–Shao, [Results Math. 80 (2025), 127](https://doi.org/10.1007/s00025-025-02443-0), Thm. 3.1 and Lemma 2.1, give the non-Suzuki refinement. These imported published results are not claimed formalized. Theorem 7.2 of the source then gives a six-factor GMR failure in the *direct product* of any two such groups; singleton padding gives n>=6. This is not a proof of GMR failure inside each simple group.

## 2. New exact PSL(2,F) theorem

Let F be any field, and a,b have exact order three in PSL(2,F). Select determinant-one lifts A,B with cube I (change sign if necessary). Their traces are -1: the Cayley-Hamilton identity gives (tr(A)^2-1)A=(tr(A)+1)I from A^3=I; I and A are independent for noncentral A. This is valid in characteristic 2 or 3 too.

**Theorem.** For these lifts, the five double cosets in Q9.8 are distinct and have size 9 if and only if t=tr(AB) is outside {-1,0,1,2} in F.

Here is an independent proof and complete bridge from the coefficient computation to literal matrices. For trace -1 determinant-one A,B, set X=(I,BA,BA²,B²A,B²A²). The 45 projective products A^r X_i B^s (r,s=0,1,2) are distinct iff no equality up to sign occurs. This follows because every indexed group double coset is represented by nine products and distinct group double cosets are disjoint. By left/right cancellation, comparison of two words reduces to X_i=±A^r X_j B^s, with i!=j or r!=0 or s!=0. There are exactly 2(25*9-5)=440 ordered nontrivial comparisons, including both signs even in characteristic 2.

Use the four matrices I,A,B,AB. From A²=-I-A, B²=-I-B, BA=(t-1)I-A-B-AB, the representative coefficient rows are
```
(1,0,0,0)
(t-1,-1,-1,-1)
(1-t,1,0,1)
(1-t,0,1,1)
(t,0,0,-1).
```
Left multiply A by the linear update (c,d,e,f) -> (-d,c-d,-f,e-f); right multiply B by (-e,-f,c-e,d-f). No multiplication by t occurs in these two updates, so the coefficients remain affine without any degree truncation.

If cI+dA+eB+fAB=0, trace pairings with I,A,B,AB give respectively
```
2c-d-e+tf=0,
-c-d+te+(1-t)f=0,
-c+td-e+(1-t)f=0,
tc+(1-t)(d+e)+(t²-2)f=0.
```
The second minus third gives (t+1)(e-d)=0. Thus if t!=-1, e=d and c=(t-1)(d-f). The first equation then gives (t-2)(2d-f)=0, so if t!=2, f=2d. The last gives (t-2)(t+1)d=0, hence all four coefficients vanish. No division by 2 or 3 is used. This proves independence for arbitrary A,B, rather than only shears.

For each of the 440 normalized comparisons, a finite exact check over integer pairs (u,v) representing u+vt finds an individual difference coordinate of the form ±1 or ±(t-z), z in {-1,0,1,2}. This is stronger than the A5 constant/determinant/slope certificate: there is no characteristic split and no determinant test. Hence all 45 matrices are distinct up to sign when t avoids the four values.

Conversely, the following are full difference rows, not just necessary factors. For each indicated t they vanish, producing a collision even when the four-matrix basis is dependent.

| t | (i,j,r,s,sign) | X_i - sign A^r X_j B^s, coefficient row |
|---|---|---|
| -1 | (1,4,2,2,+) | (0,-1-t,-1-t,-1-t) |
| 0 | (0,1,1,1,-) | (0,0,0,t) |
| 1 | (0,2,2,1,-) | (0,0,t-1,t-1) |
| 2 | (2,3,1,2,+) | (2-t,2-t,0,2-t) |

All comparisons, including the converse, specialize without exceptions. In the formal theorem A,B are any four-coordinate matrices over an arbitrary Lean Grind.Field with the determinant and trace hypotheses. The kernel checks the actual matrix multiplication, trace pairings, injective coefficient map, all representative and power bridges, integer finite certificate, word cancellation and converse. In particular `all_words_iff` states the exact full 45-word criterion modulo signs, with no assumed coefficient- or matrix-separation lemma left as an axiom. `projective_order_three_lift` checks the trace conclusion for the noncentral cube-I matrix. The group quotient and double-coset interpretation above is ordinary mathematics.

Apply to A5's A=[[0,-1],[1,-1]], B=[[x,-x²-x-1],[1,-x-1]]. Both have determinant 1, trace -1, cube I and are noncentral. The checked trace is -x²-1. Thus x² outside {0,-1,-2,-3} is sufficient and necessary. There are at most seven excluded x for q>=8. For q=4 choose x outside F_2, for q=5 and 7 use x=1. These exhaust finite field sizes q>=4. This verifies A5's PSL(2,q) step via a different, stronger generic-field argument; A92 independently established the exact shear-locus criterion, whereas the arbitrary A,B criterion here does not require the shear parametrization.

## 3. PSL(3,3)

For A=I+E_12+E_23, B=A^T, both triangular determinant-one matrices, A^3=B^3=I in characteristic 3 and neither equals I. The center is trivial because gcd(3,2)=1. Independently define literal 3x3 multiplication modulo 3, the five representatives and all indexed products in Lean; `psl3_words` checks every distinct pair of indices has an unequal matrix entry. Thus all five cosets have size 9 and are distinct.

## 4. Suzuki orbit computation with kernel-checked algebraic bridge

Checked the Borel subgroup of Sz(q), q=2^(2m+1), in Aivazidis, [arXiv:1306.4026](https://arxiv.org/pdf/1306.4026), Definition 3.1 pp.5–6 (matrix page visually inspected). With phi(x)=x^theta, theta=2^(m+1), the group U=F_q² has multiplication (x,y)(x',y')=(x+x',y+y'+phi(x)x'), and the torus T_s acts by (sx,s phi(s)y). The convention obtained by reversing the cross term is equivalent by changing y to y+x phi(x); actual lower triangular matrix multiplication has the displayed cross term. The Lean source checks associativity, inverse, identity, torus automorphism/compounding and the invariant, using a generic characteristic-two field and an additive multiplicative unital phi. Thus no commutativity of U is assumed.

Choose any s of nontrivial order d dividing q-1 (prime for the original). Put r=phi(s), C=sr, P=1+s+s², Q=1+r+r², D=PQ, B0=(1+s)(1+r), N=1+C+C². The fixed field of phi is F_2 by gcd(m+1,2m+1)=1, so s!=r; 3 does not divide q-1, and gcd(theta+1,q-1)=1, so P,Q,C,B0 are nonzero and C!=1.

For u=(1,z), a=T_s, b=L_u T_s L_u^-1, both have order d. K=<b> fixes u, and H=<a> acts freely at each point of U with nonzero first coordinate. For any g whose g(u) has nonzero first coordinate, H intersect gKg^-1 is trivial; hence |HgK|=d². If g_i(u), g_j(u) are in different H-orbits then the two double cosets are distinct. The scalar invariant J(x,y)=y/(x phi(x)) is constant on H-orbits of points with nonzero first coordinate.

Direct group multiplication gives, with v=s^epsilon,w=s^delta,
```
b^epsilon a^delta(u)
 = (1+v(1+w), [1+v phi(v)+(vw)phi(vw)]z
                  +(v phi(v)+v)(1+w)).
```
The first coordinates for e,+-,-+,++,-- are 1,s,s^-1,P,s^-2 P, all nonzero. After multiplying the five J values by the common nonzero factor C D, their respective numerators are
```
CD z,
CD z+B0 D,
CD z+B0 C D,
CN z+s B0 C,
CN z+r B0 C.
```
The Lean declaration `scaled_bridge` proves these are the actual invariant numerators from the conjugate-torus group formula, after cross multiplication by x phi(x); `first_coordinates` proves the nonzero condition. The three equal-slope intercepts are distinct because C!=1; the two other intercepts are distinct because s!=r. The slopes differ since D+N=(s+r)B0 !=0. The declarations `block1`, `block2`, `cross_unique` check the separation within each block and uniqueness of the possible bad z for each of the six cross-block pairs. As q>=8, at least q-6 choices of z give all distinct J. Thus A5's Suzuki proof is correct for every nontrivial torus divisor d; A92 already independently refined this to explicit choices z=0 except d=7. No second novelty claim for that refinement.

## 5. Formal verification scope, priority, and verdict

Reproduction with Lean 4.36.0-rc2 from repository root:
```sh
lean --error=hasSorry problems/elsholtz-nonabelian-gmr/sims/ElsholtzReview12.lean
lean --error=hasSorry problems/elsholtz-nonabelian-gmr/sims/SuzukiReview12.lean
```
Exact Git blobs: `f59cd2992a5474a0e2b346d1520fd45d78f58ef8` and `85f8bc0b6100b316f391e177d1def02cb8df17d2`. Local kernel checking passed both; 25 named axiom reports in the first source, 11 in the second, all contained in propext, Classical.choice, Quot.sound. No sorry or native_decide. The second source has an unused section-variable warning in first_coordinates, not an error. The original A5 finite certificate was replaced for this review by the independent complete field-matrix calculation; no separate replay of A5's Lean file is claimed here. The original proof is accepted mathematically; the imported classification, group quotient interpretation, finite-field counting and cardinality bridge are not end-to-end Lean-formalized.

Independently checked the exact question and theorem through indexed primary-source text of the November preprint, including condition (3); direct PDF retrieval/screenshot of this source failed. The Barry–Ward and Beltrán–Shao published theorem text and Suzuki matrix page were independently examined. Scoped search on 2026-12-10 using the exact title, question and five-double-coset terminology found the original paper but no independent resolution of the general question. This is favorable scoped priority clearance, not a claim that every possible publication has been exhausted. Previously known characteristic-3 examples, computation and classification theorems are credited to the source and published literature.

**Final independent verdict:** ACCEPT exact A5 blob for the original Q9.8. The proof covers all finite nonabelian simple groups with the stronger prime-order property. Agent92's separate ACCEPT A is [here](five-double-coset-review-agent92.md), exact blob 2b37e52c713bdacbccbb08d76401a880a74e830f. With two independent accepts and favorable scoped source/priority decisions the original should be promoted once. The general trace iff theorem is a companion only, not a separate original-question count.

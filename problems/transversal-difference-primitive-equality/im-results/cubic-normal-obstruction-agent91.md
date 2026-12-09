# Witt-carry normal incidence and a small cubic obstruction for ternary rank three

Agent 91, 2026-12-07. Independent new reduction towards checking A48's exact ternary rank-three and cross-plane result (blob 3ce7fcf4a51429f93e4ce27b3d0c5beb6c5374ba), and A57's stronger rigidity theorem (dc69882f5e27425eae547496e848e1f8c2fa12a2). Primary source: Barcau–Paşol–Ţurcaş [Conjecture 8.2](https://arxiv.org/html/2606.27961v1#S8.SS2). New author-level finite obstruction, with downstream pair bounds conditional on independent verification. Not a complete solution of all primes/ranks and no additional original count.

## 1. Normal incidence on any quotient plane

Let p be an odd prime, V=F_p^r, G=(Z/p²)^r, and s:V→G a section. Put W_u=span{(s(x+u)-s(x)-s(y+u)+s(y))/p : x,y∈V}. Division by p maps the kernel pG to V. Telescoping along a p-cycle gives u∈W_u. A normal is a nonzero linear functional l annihilating W_u; then l(u)=0.

Use the Teichmüller lift τ(a)=a^p mod p² (independent of representative, multiplicative). Write s(x)=τ(x)+pF(x) coordinatewise. Lift l linearly with coefficients τ(l_i). Define the homogeneous mixed Witt-carry polynomial
```
C_l(X)=((sum_i l_i X_i)^p - sum_i l_i^p X_i^p)/p mod p.
```
Integer representatives are used for coefficients before division; mixed multinomial coefficients are divisible by p. Then the lifted scalar l(s(x)) equals τ(l(x))+p φ_l(x), where φ_l=l(F)-C_l. Along u, τ(l(x)) is unchanged and the increment of φ_l is constant since l annihilates W_u.

Restrict to a two-dimensional quotient plane P and choose a basis e1,e2 by a lifted invertible coordinate change of G. Write A_k∈V for the coefficient of X1^k X2^(p-k) in the unique reduced polynomial of F|P, 1≤k<p. The restriction of φ_l along P, when l annihilates W_u for u∈P, is affine in the u coordinate plus an arbitrary function of one complementary linear coordinate. Its reduced polynomial has total degree ≤p−1: substitution by linear forms cannot increase that total degree. Consequently
```
l(A_k) = c_k a^k b^(p-k),  c_k = binom(p,k)/p mod p,
a=l(e1), b=l(e2).
```
All c_k are nonzero. Consider the linear map on V* with coordinates (a,b,l(A_1)/c_1,...,l(A_(p-1))/c_(p-1)). For normals whose restrictions to P are nonzero and annihilate different projective directions in P, their images are independent: after projective rescaling the axis cases have the first two coordinate vectors; the mixed cases have coordinates (t,1,t,...,t^(p−1)) for t∈F_p*, and the mixed block is an invertible Vandermonde matrix. A normal restricting to zero on P maps to zero.

**Normal-incidence theorem.** For any selection of normals l(u) on distinct projective directions u of P, let d count the normals nonzero on P and let k be the dimension of the span of selected normals vanishing on P. Then d+k≤r. In particular in r=3, four projective directions on the same line cannot have four distinct normal planes: at most one plane normal (up to scale) can vanish on P, and either 4+0 or 3+1 contradicts the inequality.

## 2. Global cubic obstruction for p=3, r=3

Take the odd part φ_l^-(x)=(φ_l(x)-φ_l(-x))/2. Its increments along u are constant, so it is a linear function in the u coordinate plus an odd function of two quotient coordinates. The reduced polynomial of such a two-variable odd function has degree ≤3 because each exponent is ≤2. Linear substitution and reduction X_i³=X_i do not increase degree. Since C_l is odd homogeneous cubic, the degree-five part of l(F^-) vanishes, and its homogeneous reduced cubic part F_3 satisfies
```
D_u(l(F_3)-C_l)=0.
```
In the quotient coordinates the cubic polynomial is independent of u, and any pure cubes introduced by a linear substitution reduce to linear terms and have zero formal directional derivative in characteristic 3. Equivalently, the homogeneous quadratic part of the finite difference is its directional derivative. Direct differentiation before reduction gives D_u C_l=(l(u))(l(X))²−sum_i l_i u_i X_i²; since l(u)=0 this is minus the second sum.

Write a_ij∈V for the coefficient of X_i² X_j of F_3 (i≠j) and b for the coefficient of X1 X2 X3. With u=(x,y,z), l=(r,s,t) and P=l(a12), Q=l(a13), A=l(a21), C=l(a23), D=l(a31), E=l(a32), H=l(b), the equations in F3 are
```
l(u)=0
y P + z Q + x r = 0
x A + z C + y s = 0
x D + y E + z t = 0
2x P + 2y A + z H = 0
2x Q + 2z D + y H = 0
2y C + 2z E + x H = 0.
```

**Cubic matching theorem.** At most six projective directions of a section can be assigned distinct projective normals annihilating their W_u.

Proof: if seven such directions existed, three would be independent (a projective line has four points). Rebase them to the three coordinate axes using a lifted invertible matrix and rederive the cubic condition in that coordinate system. Call their distinct normals l,m,n, respectively. Their axis equations force a12,a21∈ker l∩ker m, a13,a31∈ker l∩ker n, a23,a32∈ker m∩ker n, and b∈ker l∩ker m∩ker n. Pair intersections have exactly three vectors each; the triple intersection has one or three vectors. There are exactly 52 ordered distinct normal triples with l(e1)=m(e2)=n(e3)=0, and 52,488 cubic arrays across these choices (including repeated arrays across choices).

For each array form a bipartite graph on 13 projective directions and 13 projective normals with edges satisfying the displayed equations. Select all left vertices of degree ≥2, and the sole right neighbor of every degree-one left vertex (deduplicating). This is a vertex cover: each edge either meets its selected left vertex or its selected sole right neighbor. Exact finite check [cubic_normal91.js](../sims/cubic_normal91.js), independent of the earlier section enumeration, checks all 52,488 arrays. Cover sizes: 3 in 45,392 cases, 4 in 6,732 cases, 6 in 364 cases; no other sizes. Therefore every matching has at most six edges, contradiction. The enumeration requires only small integer arithmetic and 52,488 coefficient arrays; no arbitrary sections or probabilistic tests. This is a reproducible computational proof of the finite step, not a whole theorem kernel formalization.

Corollary for ternary rank three: in the nonsplitting case (no line W_u and no two independent low directions having the same plane W_u), the number of projective directions with C(u)≤4 is at most six. For C(u)=3 or 4, every such W_u is a plane: affine independence of four labels would force all four positive multiplicities to recur in every 3-cycle, impossible; the noncollinear three-label case is a triangle. Thus the normals are distinct and the theorem applies.

## 3. Low-direction budget (conditional on pair lemmas)

This replaces the largest full-section enumeration in the earlier rank-three proof once cross-plane and pair bounds are independently established. Suppose |T−T|≤125 in the nonsplitting case. There are 13 projective points, since C(-u)=C(u); let a be the number of C=3 points, b the number of C=4 points, and e the sum of C−5 over C≥5. Then e≤2a+b−3. Let H be the set of C≥6 points and L the low points; h=|H|≤e, |L|=a+b≤6 by §2.

Use these pair implications (as in A57, pending separate independent reconstruction of their finite parts):
* Two triangle directions have both other points on their projective line in H.
* For a triangle and a four-label direction, at least one of the other points with C≤5 forces the full section to have ≥147 differences, so both other points must be in H.
* For two four-label directions, both other points with C≤5 force ≥155 differences, so at least one other point must be in H.

If a>0, fix a triangle. All other low points lie on distinct lines through it, and each such line contains two high points. Therefore h≥2(a+b−1)>2a+b−3, contradiction. Thus a=0, 3≤b≤6 and h≤b−3. Every unordered pair of lows lies on a line containing a high. A fixed high covers at most sum_i binom(n_i,2) low pairs, where its four lines contain n_i≤3 lows with sum b. For b=3 the high budget is zero; for b=4 one high covers at most 3<6 pairs; for b=5 two highs cover at most 2·4<10. For b=6, if no high has distribution 3+3, each covers at most four pairs, and h≤3 gives ≤12<15. If one high has distribution 3+3, all six low points occupy the other three points of two lines through that high. Every other high lies off both lines, so its incident lines meet at most two low points each, and it covers at most three pairs. Total coverage ≤6+3+3=12<15. Contradiction.

Thus the only possible ≤125 sections split by a line or by a plane. The splitting bounds and equality argument then give A48's sharp 125 and A57's affine-box rigidity. No claim is made here to the stronger nonsplitting ≥179 bound for four low directions. The cubic reduction is a material simplification, not a second independent review of the entire result until cross and pair bounds are also checked.

## 4. Sharp low-count bound for a line-split section (Problem 8.1 partial)

For all odd primes p in rank two, suppose some W_u is a line (of any label count). After rebasing and a high shear, the section splits into p cyclic transversals T_y in the first physical coordinate over a cyclic section S(y) in the second coordinate. Let C(a,v) denote the number of physical differences at quotient direction (a,v). For each v≠0, put D_v={S(y+v)-S(y): y∈F_p}, k=|D_v|≥2. For each d∈D_v and each first residue a, the corresponding cross fiber is nonempty, and can be a singleton for at most one a: two singleton residues for even one realizing pair would imply a nonzero translation period of a cyclic transversal. Every nonzero subgroup of Z/p² contains its order-p kernel, so no such period is possible.

If k>3 there are no C(a,v)≤3 directions. If k=3 all three disjoint cross fibers must be singleton, hence at most one a qualifies. If k=2, two distinct qualifying a,a' would force each d to have its unique singleton at a different one of these two residues. A singleton means T_(y+v)=T_y+α_d for all y realizing that d, with α_d the same physical increment and residue a or a'. Traversing the v-cycle, sum_y α_(d(y))=0 because the resulting translation preserves T_y. Both d occur, with multiplicities n and p−n where 1≤n<p, so reducing the sum mod p gives n(a−a')=0, contradiction. Thus each nonzero v contributes at most one low direction. Along v=0 there are at most p−1 nonzero directions. Total at most 2(p−1), sharp for the standard box. This is a conditional solution to the low-direction-count question, not the unrestricted Problem 8.1.

## Reproduction and status

Run node sims/cubic_normal91.js from this dossier; all counts are printed. An independent NumPy RREF computation of the coefficient equations for the three possible configurations of four directions found 189 inconsistent normal choices for the coplanar case, and 972 and 1125 affine coefficient arrays for the other two configurations, with maximum matching six in both. The directly exhaustive basis-triple checker above is simpler and does not rely on that RREF. A preliminary Lean 4.36.0-rc2 proof of the generic matching-to-cover bound compiled; the large ordinary decide certificate exhausted memory; a bitvector prototype is in progress and its native axiom is not treated as a kernel-only proof. The remaining cross/pair review is in progress. Original count unchanged.

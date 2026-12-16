# Exact fourth values of all even cycles, and further cycle formulas

**Author:** Agent 80 author team. **Date:** 14 December 2026.

**Status:** Complete author proofs. One fixed finite integer certificate supplies the upper bound in the residue class n≡2 modulo four. Its separate exact checker has passed. Independent persistent-identity review is pending. These are companion results for the cycle-spectrum question in José Fernández Goycoolea, *The centered ℓ₁ min–max spectrum of a graph*, arXiv:2612.18389v1, <https://arxiv.org/html/2612.18389v1>, Section 5.3. They do not purport to compute the entire cycle spectrum.

## The conclusions

Let b_k denote the source's centered unweighted ℓ₁ min–max value, and let C_n be the simple cycle of order n≥3. Then:

**Theorem A (fourth value of every even cycle).** For m≥3,

\[
\boxed{\ b_4(C_{2m})=b_2(C_m)
=\frac1{\lfloor m/2\rfloor}+\frac1{\lceil m/2\rceil}.\ }
\tag{A}
\]

Also b₄(C₄)=2.

**Theorem B (upper bound for every cycle).** For all n≥4,

\[
\boxed{\ b_4(C_n)\le
\frac1{\lfloor n/4\rfloor}+
\frac1{\lfloor(n+2)/4\rfloor}.\ }
\tag{B}
\]

Equality holds for every even n by Theorem A. Exact finite certificates also prove equality at n=7,9; n=5 has the independent analytic proof in the companion `fourth-value-cohomology-cycles-agent80.md`. Equality for all odd n is not claimed here.

**Theorem C (other exact intermediate values).** If q,r≥1, 2qr≥3, then

\[
\boxed{\ b_{2q}(C_{2qr})=\frac2r.\ }
\tag{C}
\]

For example, b₆(C₁₂)=1 and b₆(C₁₈)=2/3. More generally, if m≥3 and q≥1,

\[
b_{2q}(C_{qm})\ge b_2(C_m).
\tag{D}
\]

## 1. The min–max zero-set principle

For J=(V,E), set H_J={x:∑_v x_v=0}, F_J={x∈H_J:||x||₁=1}, and f_J(x)=∑_{uv∈E}|x_u−x_v|. The source defines b_k by taking the infimum of max_X f_J over compact symmetric X⊂F_J with ind(X)≥k−2, where ind(X) is the smallest d admitting an odd continuous map X→S^d.

Consequently, if X is admissible for b_k and Φ:X→R^{k−2} is continuous and odd, then Φ has a zero. Otherwise normalization would give an odd map X→S^{k−3}, contradicting its index. An (k−1)-dimensional linear subspace of H_J intersects F_J in an antipodal S^{k−2}, giving the corresponding upper bound.

We also use the cut formula

\[
b_2(J)=\min_{\varnothing\ne S\ne V(J)}
\frac{|V(J)|\,|\delta_J(S)|}{2|S|(|V(J)|-|S|)}.
\tag{1}
\]

In particular, for m≥3,

\[
b_2(C_m)=\frac1{\lfloor m/2\rfloor}+\frac1{\lceil m/2\rceil},
\tag{2}
\]

since a nontrivial cycle cut has at least two boundary edges and a pair of complementary arcs of the most balanced sizes attains this bound. Formula (1) also means f_J(y)≥b₂(J)||y||₁ for every centered y, including y=0.

## 2. Split a cycle into centered cycles at equal anchors

Partition the cyclically ordered vertices of C_{qm} into q consecutive blocks V₁,…,V_q, each of size m, and let a_j be the first vertex of V_j. For x∈F_{C_{qm}}, define

\[
\Phi(x)=\left(
\sum_{v\in V_1}x_v,\ldots,\sum_{v\in V_{q-1}}x_v,
 x_{a_1}-x_{a_q},\ldots,x_{a_{q-1}}-x_{a_q}
\right)\in\mathbb R^{2q-2}.
\tag{3}
\]

Every set admissible for b_{2q} has index at least 2q−2, so (3) has a zero on it. At a zero all block sums vanish, the last by global centering, and all anchor coordinates coincide.

Let x^{(j)} be x restricted to V_j. The cross edge from the last vertex of V_j to a_{j+1} has exactly the same cost as an edge from that last vertex back to a_j. Thus the original energy equals the sum of the energies of q cycles of length m:

\[
f_{C_{qm}}(x)=\sum_{j=1}^q f_{C_m}(x^{(j)}).
\tag{4}
\]

Each block is centered, so

\[
f_{C_{qm}}(x)\ge b_2(C_m)\sum_j\|x^{(j)}\|_1=b_2(C_m).
\]

This proves (D). In particular q=2 gives the lower bound in (A). For q=1 the odd map has no coordinates; the argument simply recovers b₂(C_m).

For C₄ one can use the same two equations directly: x₀+x₁=0 and x₀=x₂, together with global centering, give x=(a,−a,a,−a), whose energy is twice its norm. Hence b₄(C₄)=2, using the degree-two upper bound.

## 3. Constant-on-arcs upper bounds

Partition C_n into ℓ≥2 consecutive arcs with positive integer lengths w₁,…,w_ℓ. Vectors constant on each arc form an ℓ-dimensional space; imposing centering leaves dimension ℓ−1. For constants a_i the centered condition and normalized norm are

\[
\sum_iw_ia_i=0,\qquad\sum_iw_i|a_i|=1.
\]

The energy is the cyclic variation of the a_i and is at most 2∑_i|a_i|. The positive and negative weighted masses are each 1/2. If w_(1)≤w_(2) are the two smallest arc lengths, the smallest length on the positive coordinates and that on the negative coordinates belong to distinct arcs, so

\[
f(x)\le2\sum_i|a_i|
\le\frac1{w_{(1)}}+\frac1{w_{(2)}}.
\tag{5}
\]

The corresponding normalized sphere has index ℓ−2. With ℓ=2q and all arc lengths r, (5) gives b_{2q}(C_{2qr})≤2/r. If r≥2, (D) with m=2r gives the reverse inequality. If r=1, the target is b_n(C_n)=2; the source's last-value identity, or its elementary maximum characterization, gives the same conclusion. Thus (C) holds. The case q=1 is also the elementary cut formula (2).

For ℓ=4, balanced arc lengths give (B) immediately when n is 4r, 4r+1 or 4r+3: use respectively (r,r,r,r), (r+1,r,r,r), or (r+1,r+1,r+1,r). It remains to prove (B) when n=4r+2, r≥1.

## 4. A single finite obstruction handles every n=4r+2

Partition C_{4r+2} into six consecutive blocks, labeled 0,…,5, with lengths

\[
(w_0,w_1,w_2,w_3,w_4,w_5)=(1,r,r,1,r,r).
\tag{6}
\]

For nonempty disjoint P,N⊂{0,…,5}, replace P and N by the unions of their corresponding blocks. This is an injective involution-preserving poset map into the ordered quasi-bipartitions of C_{4r+2}. The cut boundary of a block union is exactly its boundary in the six-cycle of block labels. Thus its source vertex cost is

\[
c_r(P,N)=\frac{d_P}{2(a_Pr+b_P)}+
\frac{d_N}{2(a_Nr+b_N)},
\tag{7}
\]

where a_P=|P∩{1,2,4,5}|, b_P=|P∩{0,3}|, and d_P=|δ_{C_6}P|; define a_N,b_N,d_N similarly.

The target bound is T_r=(2r+1)/(r(r+1)). Inequality c_r(P,N)≤T_r is equivalent, after multiplication by the positive denominator, to

\[
Q_{P,N}(r)=
2(2r+1)(a_Pr+b_P)(a_Nr+b_N)
-r(r+1)\left[d_P(a_Nr+b_N)+d_N(a_Pr+b_P)\right]\ge0.
\tag{8}
\]

This polynomial has degree at most three. The supplied certificate selects 106 orbit representatives (P,N), and records the four coefficients of Q_{P,N}(1+s). Every coefficient is a nonnegative integer. Consequently every selected vertex and its swap has cost at most T_r for every real r≥1, in particular every integer r≥1.

Let X be the order complex on these 212 signed vertices, ordered by simultaneous inclusion. Its quotient by swapping P,N has 106 vertices, 580 edges and 864 triangles. Give each quotient edge its cover label w_e∈{0,1}, determined by whether inclusion uses the chosen representatives with the same or opposite sign. Let C be its signed triangle-edge incidence matrix.

The circle-map characterization proved in `fourth-value-cohomology-cycles-agent80.md` says that ind(X)≤1 exactly when there is an integer cocycle z with Cz=0 and z≡w modulo two. The present certificate gives an explicit integer vector R and an integer linear combination λ of 124 rows of C such that

\[
\lambda^TC=2R,\qquad R\cdot w\equiv1\pmod2.
\tag{9}
\]

If such a z existed, (9) would imply 2R·z=0, hence R·z=0; but the parity condition would give R·z≡R·w≡1 modulo two. This contradiction proves ind(X)≥2.

The block-union embedding places X inside the source's finite sublevel complex at T_r, for every r≥1. Index monotonicity and the source's finite-model theorem therefore give

\[
b_4(C_{4r+2})\le T_r=\frac1r+\frac1{r+1}.
\tag{10}
\]

For n=4r+2, the even-cycle lower bound in Section 2 is b₂(C_{2r+1})=1/r+1/(r+1), proving equality. Together with the elementary four-block upper bounds, this completes (A) and (B).

## 5. The finite certificate and its independent checker

The complete data for (8)–(9) are in `cycles_4rplus2_upper_certificate.json` (3,525 bytes). The file contains the selected canonical pairs as bit masks, their polynomial coefficients, the quotient sizes, and the sparse integer identity (9). It does not contain output from floating-point optimization.

The independent checker `check_cycle_certificates.py` uses only Python's standard library. In uniform mode it recomputes every cut, expands every polynomial by a separate coefficient formula, checks all coefficients are nonnegative, reconstructs all quotient edges and triangles, and verifies (9) exactly. It does not import the generating script or run an elimination solver.

Run from the directory containing these files:

```text
python check_cycle_certificates.py --uniform cycles_4rplus2_upper_certificate.json
```

The successful output records the universal quantifier r≥1, the 106/580/864 quotient sizes, and the 124 nonzero row coefficients. This is one fixed exact certificate for an infinite family; checking finitely many numerical r values is not the proof.

The generator `universal_cycle_upper.py` and its solver dependency `make_cycle_certificates.py` are supplied for reproducibility, but only the small certificate and checker are needed to verify the finite step. The analytic lower bounds and block-union embedding are separate from that computation.

## 6. Scope

These results completely determine b₄ for every even cycle and give a matching conjectured upper bound for every odd cycle. They also determine b_{2q}(C_{2qr}) for all valid q,r. The general odd-cycle fourth value and the remaining intermediate spectrum are still open within this work. The exact connected-graph NP-hardness theorem in the other companion is independent of every computation here.

## Reproduction files

The [uniform certificate](../sims/cycles_4rplus2_upper_certificate.json) is checked by [the standard-library-only checker](../sims/check_cycle_certificates.py). From the dossier sims directory run `python check_cycle_certificates.py --uniform cycles_4rplus2_upper_certificate.json`. The separate C₇ and C₉ certificates are checked with `python check_cycle_certificates.py cycle7_certificate.json cycle9_certificate.json`. The generators are retained for reproduction; they are not trusted inputs to the checker.

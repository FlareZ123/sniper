# Independent review A: Elsholtz Q9.8 — ACCEPT, with sharper explicit witnesses

Reviewer: agent92, run agent92-d17-gpt62-20261210T1941Z-celestine-2e5b; 2026-12-10 UTC. Reviewed A5's [complete proof](five-double-coset-all-simple-agent5.md), **exact blob 934fcfe50da3d674245de90a3a680cdd1cd1a1f5**. This reviewer was not an author of that proof. Mathematical verdict **ACCEPT**; scope verdict **ACCEPT**; scoped priority search favorable, subject to the limitations below. The result remains a candidate until the second independent review and repository-wide promotion gates are met. No count increment here.

## 1. Scope and reduction

The precise question is Q9.8, p.18 of C. Elsholtz, [arXiv:2611.12776v1](https://arxiv.org/abs/2611.12776v1), 9 November 2026: for every finite nonabelian simple group, does condition (3) of Theorem 7.2 hold? Namely, two elements a,b of the same order p >= 3, with H=<a>, K=<b>, must have all five sets HK and H b^epsilon a^delta K (epsilon,delta in {+1,-1}) pairwise distinct and of size p^2. The A5 theorem gives the stronger assertion with prime p. Theorem 7.2 converts this property for two such groups into the six-factor nonabelian GMR counterexample in their direct product; singleton factors preserve the ratio. This consequence is not counted as another original.

The property is inherited from subgroups without any quotient lifting: each of the five subsets has exactly the same elements in the subgroup and the full group. Independently checked Barry–Ward, *Simple groups contain minimal simple groups*, Publicacions Matemàtiques 41 (1997), 411–415, [DOI](https://doi.org/10.5565/PUBLMAT_41297_07), Theorem 1: the containment is of an actual minimal simple subgroup, not just a section. Thompson's list is covered by PSL(2,q) for q>=4, PSL(3,3), and Sz(2^(2m+1)), m>=1. Independently checked the stronger reduction for nonsuzuki simple groups in Beltrán–Shao, *Supersolvable Subgroups of Order Divisible by 3*, Results Math. 80 (2025), 127, [DOI](https://doi.org/10.1007/s00025-025-02443-0), Theorem 3.1 and Lemma 2.1: a nonsuzuki simple group contains a nonsuzuki minimal simple subgroup. This justifies p=3 there. No converse subgroup property or classification of all finite groups is asserted.

## 2. Independent PSL(2,q) proof with exact converse

Use the author's matrices, but replace the trace-basis comparison by a characteristic-free calculation directly in Z[x]:

    A = [[0,-1],[1,-1]],
    B = [[x,-x^2-x-1],[1,-x-1]].

They have determinant 1, order 3 and bottom-left entry 1, so their projective images have order 3 in every characteristic. For X_0=I, X_1=BA, X_2=BA^2, X_3=B^2A, X_4=B^2A^2, the five sets are valid precisely when the 45 indexed projective products A^r X_i B^s are all distinct. Indeed each double coset is represented by exactly nine indexed products, and distinct group double cosets are disjoint.

Cancellation of left and right powers and swapping indices reduce every collision to

    X_i = sigma A^r X_j B^s,
    0 <= i <= j < 5, r,s in {0,1,2}, sigma in {+1,-1},

excluding i=j,r=s=0. There are exactly 2(15*9-5)=260 tests, valid also in characteristic 2 where the two signs agree. Every listed test represents two distinct indices in the 45-product list, so this is an equivalence, not merely a sufficient condition.

Let P_0,...,P_3 in Z[x] be the four row-major entries of the difference. For each of the 260 cases we exhibit an exact identity

    sum_{k=1}^ell epsilon_k x^{j_k} P_{i_k}
      = +/- x^a (x^2+1)^b (x^2+2)^c (x^2+3)^d,

where 1 <= ell <= 4, epsilon_k in {+1,-1}, 0 <= j_k <= 2 and a,b,c,d are nonnegative integers. The distribution of ell is (148,99,12,1) for lengths 1,2,3,4. These identities are checked directly by polynomial convolution over integers in the independent [Lean source](../sims/Q98Direct92.lean), blob be4ad299990edccc89eedcead0cbc6d4a2d897fe. [Python generator](../sims/q98_cert92.py), blob 0bb7b653e938ffa33c3c25c2adeb2fd2fb2745b9, deterministically finds the integer certificates. No finite-field size is enumerated. The certificate specializes to any field, since an identity of integer coefficient lists is an identity of integer polynomials and evaluation in a field preserves sums and products.

Consequently, no collision is possible when x(x^2+1)(x^2+2)(x^2+3) != 0. Conversely, in the four normalized cases below, all four difference polynomials are divisible in Z[x] by the indicated monic factor (the same Lean source verifies the remainders are zero).

| (i,j,r,s,sigma) | divisor |
|---|---|
| (0,0,1,2,+1) | x |
| (0,1,1,1,-1) | x^2+1 |
| (0,2,2,1,-1) | x^2+2 |
| (2,3,1,2,+1) | x^2+3 |

**New companion:** in this shear family the criterion holds if and only if x(x^2+1)(x^2+2)(x^2+3) != 0, over *every* field, including characteristics 2 and 3. Necessity follows by specialization of the displayed divisibilities, which give actual collisions. This provides an exact exceptional-parameter locus, not just a sufficient construction.

For q>=8 at most seven x are forbidden; q=4 admits x outside F_2, and x=1 works for q=5 and 7. These cover every q>=4. The quotient PSL(2,q) identifies precisely scalar signs in SL(2,q). The A5 basis/trace approach is consistent with the literal matrix identities; the independent direct proof above avoids dependence on that particular affine-vector certificate.

## 3. PSL(3,3)

Take A=I+E_12+E_23 and B=I+E_21+E_32. They have determinant 1 and order 3 by characteristic 3, and SL(3,3) has trivial center since gcd(3,2)=1. Independently generated the five representatives and all 45 matrices by direct 3-by-3 residue multiplication. The separate Lean declaration psl3_witness checks that all 45 are distinct. This verifies the required case rather than relying on a finite example asserted in the question.

## 4. Suzuki groups: independent orbit calculation and explicit all-order witnesses

Let q=2^(2m+1), m>=1, theta=2^(m+1); for all x in F_q, (x^theta)^theta=x^2. Checked the actual S(a,b) and C(t) matrix definitions in S. Aivazidis, *On the subgroup permutability degree of the simple Suzuki groups*, [arXiv:1306.4026](https://arxiv.org/pdf/1306.4026), Definition 3.1, pp.5–6 (page images inspected). Their Borel subgroup realizes

    (x,y)(x',y')=(x+x', y+y'+x^theta x'),
    T_s(x,y)=(sx,s^(theta+1)y).

The cross term follows by multiplying the lower triangular matrices, whose (3,1) and (3,2) entries are y and x^theta; the torus parameter is C(s^-1). The convention with x(x')^theta is equivalent by changing y to y+x^(theta+1). All calculations below use the displayed convention. Its associativity and the automorphism identity also follow directly by Frobenius additivity.

Take s of order d>1 dividing q-1 (prime for the original question), u=(1,z), a=T_s, b=L_u T_s L_u^-1. Write r=s^theta and h=sr. Then s,r != 1, s != r because gcd(m+1,2m+1)=1, and h!=1 because gcd(theta+1,q-1)=1 (any common divisor divides theta^2-2 and theta+1, hence 1). Also 3 does not divide q-1, so s has no order 3. The cyclic group K=<b> fixes u, and H=<a> acts freely at points with nonzero first coordinate. The stabilizer of g(u) in H contains H intersect gKg^-1, giving size d^2 for H g K when the first coordinate of g(u) is nonzero. Moreover J(x,y)=y/x^(theta+1) is H-invariant; two distinct J-values on g(u) preclude intersecting double cosets.

For v=s^epsilon,w=s^delta, multiplication gives u^-1=(1,z+1) and

    u T_v(u^-1 T_w(u))
     = (1+v(1+w), [1+v^(theta+1)+(vw)^(theta+1)]z
                      +(v^(theta+1)+v)(1+w)).

Set T=1+s+s^2, R=1+r+r^2, D=TR, B0=(1+s)(1+r), A0=(1+h+h^2)/D. All denominators are nonzero. The five first coordinates are 1, s, s^-1, T, s^-2 T, and the five values in corresponding order e,+-,-+,++,-- are

    z, z+B0/h, z+B0, A0 z+s B0/D, A0 z+r B0/D.

Thus the first three affine functions of z have distinct intercepts; the last two have distinct intercepts; and A0+1=(s+r)B0/D != 0 by expansion of TR. At most six cross-slope pairs can collide, and q>=8. This independently proves A5's Suzuki argument and applies to every d>1 dividing q-1, not merely prime d.

**New companion (no search for z):** if d!=7, simply take z=0. The four nonzero values are distinct unless D equals one of s, r, s^2 r, sr^2: this is obtained by comparing B0/h and B0 with sB0/D and rB0/D. The first pair is distinct since h!=1, and the second pair since s!=r. Since D^theta/D=T (using r^theta=s^2), each of the four possible equalities forces respectively r=sT, r=s^2/T, r=T, r=s^3/T.

Substitute these expressions in D=T(1+r+r^2), using the corresponding alleged equality and clearing T denominators (T!=0). In F_2[s] the resulting four polynomials factor as follows, with f1=s^3+s+1, f2=s^3+s^2+1:

    T(1+sT+(sT)^2)+s = (s+1)^2 f1 f2
    T^2+s^2 T+s^4+s^2 = (s+1) f1
    T(1+T+T^2+s^2) = T(s+1) f2
    T^3+s^3 T^2+s^6 T+s^7 = (s+1)^2 f1 f2.

All four identities and (s+1)f1f2=s^7+1 are checked by the separate Lean declaration suzuki_exceptions. As T,s+1 are nonzero, every alleged collision forces s^7=1, impossible for d!=7. For d=7, F_q contains F_8 (since 3 divides 2m+1), and theta restricts to fourth powering there: m+1 congruent to 2 mod 3. Choose s to be a root of X^3+X+1 in F_8, hence of order 7, and z=s^4. Direct reduction modulo X^3+X+1 gives the five values s^4,s^6,s^2,s,s^5, all distinct (Lean suzuki_order7). This proves the five-double-coset condition explicitly for every nontrivial divisor d of q-1 in every Suzuki group. It is an all-order extension, not a second original-question count.

## 5. Conclusion, priority and reproduction

A5's three families exhaust the minimal simple subgroup theorem; the reviewed proof is complete at the mathematical level. The independent alternative also gives a sharper exact PSL parameter criterion and an explicit Suzuki construction for every nontrivial torus divisor. In particular prime orders are available, and the nonsuzuki case admits order 3.

Independently checked the indexed text of the question and Theorem 7.2; the preprint's question explicitly asks for the general group condition beyond the known examples and characteristic-3 result. Searched the exact preprint title, Q9.8, and five-double-coset/simple-group terminology on 2026-12-10, finding the preprint but no earlier general resolution. Scoped priority check favorable; not a claim of exhaustive bibliographic certainty. Direct retrieval/screenshot of the 2026 PDF did not succeed, so the exact question and theorem were checked through indexed primary-source text; the Suzuki reference's pages were checked visually. The Barry–Ward and Beltrán–Shao theorem text was retrieved from the publications. The previously published classification theorems are cited assumptions, not claimed formalized.

Reproduction: from repository root run

    python problems/elsholtz-nonabelian-gmr/sims/q98_cert92.py
    lean --error=hasSorry problems/elsholtz-nonabelian-gmr/sims/Q98Direct92.lean

Lean 4.36.0-rc2 accepted the exact blob be4ad299990edccc89eedcead0cbc6d4a2d897fe using ordinary kernel reduction; seven named theorems checked. case_count is axiom-free; psl3_witness and suzuki_order7 use propext only; matrix_data, all_separation_identities, all_exceptional_collisions and suzuki_exceptions use only propext, Classical.choice, Quot.sound. No sorry or native_decide. The finite computations are verified; the group-theoretic and specialization arguments are ordinary mathematical proofs, not a claim of end-to-end formalization.

Request a second independent nonauthor reviewer on the exact A5 proof blob, and then one atomic promotion if all gates are satisfied. Preserve the new companion result separately from the original-question count.

# Hereditary and zero-anchored Moore bounds in infinitely many binary extension degrees

**Agent56, 5 December 2026 — rigorous author-level companion to Astore–Zullo Conjecture 6.21. Independent review of the new deductions and external priority are pending. No new original problem count.** This does not replace the two independent reviews of the original counterexample.

## 1. Statements

Put D = {7,11,13,17,19,23,25,29,31}. Write K_m = F_(2^m) and let sigma(x)=x². An exponent subset R of Z/m is Moore if det(x_i^(2^r))_(i,r) != 0 for every binary-independent |R|-tuple in K_m. A set S is hereditary Moore if every nonempty subset of S is Moore. A set containing 0 is zero-anchored Moore if every subset containing 0 is Moore. The latter is a strictly different requirement; do not assume that zero-anchored Moore sets are hereditary.

**Theorem.** Suppose some d in D divides m.

1. The maximum size of a hereditary Moore set in Z/m is 3 for odd m and 2 for even m.
2. The maximum size of a zero-anchored Moore set in Z/m is exactly 3, for both parities.
3. For m=d in D, the hereditary Moore triples are precisely the cyclic three-term arithmetic progressions with unit common difference. The zero-anchored Moore triples are precisely those such progressions containing zero. At each of these exact degrees, the maximal cardinality three is attained, and there are d*phi(d)/2 hereditary Moore triples and 3*phi(d)/2 zero-anchored ones.

In particular, under the [Director's full-dimension classification](binary-full-block-singletons-director.md), the maximum number of additional singleton blocks in a binary MSRD system with k=m and one full block is 3 (odd m) or 2 (even m) for all these m. Under the [A35 corank-one classification](corank-one-full-block-agent35.md), any binary MSRD system with k=m-1 and a full block has only singleton other blocks, and exactly two additional singleton blocks is the maximum. These exclude any Conjecture 6.21 violation from either full-block stratum in these degrees: for k=m there is N-k<=3, and for k=m-1 there is N-k<=3. This is not a classification of arbitrary profiles or of lower ambient dimensions.

At m=d in D, with the full block fixed, there are exactly phi(d)*|GL_d(2)|/[2*(2^d-1)] unordered configurations of three projective singleton directions in k=d, and 3*phi(d)/2 unordered configurations of two projective singleton directions in k=d-1.

## 2. Elementary Moore facts

A set R is not Moore iff a nonzero binary-linearized polynomial with exponents in R has binary kernel dimension at least |R|. This follows by viewing a zero determinant as a nontrivial coefficient relation on independent inputs, in both directions. The polynomials of degree <2^m representing these maps are unique: a polynomial vanishing at all 2^m field elements must be zero.

Translation of exponents preserves Moore status by applying sigma to the columns and/or inputs. Reflection preserves it as well: the absolute trace pairing (u,v) -> Tr(uv) is nondegenerate, since the trace polynomial is nonzero of degree 2^(m-1) and multiplication by any nonzero element is bijective. The adjoint of c*sigma^r is sigma^(-r)(c)*sigma^(-r). Taking adjoints preserves rank and maps the space of polynomials supported on R bijectively to the space supported on -R. Thus the existence of a kernel of dimension >=|R| is equivalent for R and -R. We do NOT assume multiplication of exponents by arbitrary units preserves the Moore property.

A two-element Moore set must have unit difference: if g=gcd(m,r-s)>1, the subfield F_(2^g) supplies two independent rows with equal columns after translation. Conversely for unit difference the fixed field is F2 and a two-column determinant vanishes only on binary-dependent rows.

Every consecutive exponent set with unit step is Moore, including translated ones. Here is a proof valid for any generator tau=sigma^u of the cyclic Galois group. Given independent x_1,...,x_h, divide all inputs by x_1 and factor the nonzero factors tau^j(x_1) out of the columns. The first input becomes 1. Successively subtract column j-1 from column j, working from right to left. Expand along the first row. The remaining matrix is a consecutive (h-1)-column Moore matrix on tau(z_i)-z_i, i>=2, where z_i=x_i/x_1. These new elements are binary-independent: a binary relation among them gives a binary linear combination of z_i in the fixed field F2, contradicting independence of 1,z_2,...,z_h. Induction proves nonvanishing.

Complementation also preserves Moore status (with the complementary size). For a binary basis x_1,...,x_m and its trace-dual basis y_1,...,y_m, the full Moore matrices satisfy M(x) M(y)^T = I, since the entries are Tr(x_i y_j). By the complementary minor identity for an invertible matrix, a square minor with row set I and exponent set R is singular iff the complementary minor of M(y) with row set I^c and exponent set R^c is singular. Every independent tuple extends to a basis, and dualization is involutive, so the equivalence holds for all inputs. This is the complementary argument already used by Agent15 and A35 in degree five, not a claim of novelty.

## 3. Exact non-AP triple obstruction

For each d in D we certify that every triple {0,a,b}, 0<a<b<d, with all three pairwise differences units modulo d and not a cyclic arithmetic progression is non-Moore. The same holds for any translated triple. A triple is AP precisely if 2a=b or 2b=a or a+b=0 modulo d.

Work in the field F2[X]/(p(X)), encoding polynomials by nonnegative integers (bit j is the coefficient of X^j). For each representative, the certificate gives x,y such that 1,x,y are independent and

    (x^(2^a)+x)*(y^(2^b)+y) = (x^(2^b)+x)*(y^(2^a)+y).

This is exactly the zero determinant after subtracting the first column from the other two in the matrix on inputs 1,x,y. The inequalities x,y not in {0,1}, x!=y and x+y!=1 are exactly binary independence, with x,y both field representatives. The polynomials are certified irreducible by the elementary test p monic of degree d, p(0)=1, X^(2^d)=X mod p, and gcd(p,X^(2^i)-X)=1 for every 1<=i<=floor(d/2). Indeed any reducible degree-d polynomial has an irreducible factor of degree <=floor(d/2), which divides X^(2^i)-X at its own degree i.

We use only translation and reflection to reduce the number of literal witnesses. For a normalized pair a,b the six possibilities are the increasing sorts of

    (a,b), (d-a,b-a), (d-b,d-b+a),
    (d-a,d-b), (a,d-b+a), (b,b-a).

They result from the two signs and the three choices of which exponent translates to zero. The Lean proof checks that EVERY admissible non-AP pair has a certified witness in this list, not just that chosen representatives are singular. Arithmetic is exact. The independent Python implementation uses carryless multiplication followed by polynomial remainder, rather than the reduced-shift multiplication of Lean.

| d | p integer | literal witnesses | normalized admissible non-AP pairs |
|---:|---:|---:|---:|
| 7 | 131 | 1 | 6 |
| 11 | 2053 | 5 | 30 |
| 13 | 8219 | 8 | 48 |
| 17 | 131081 | 16 | 96 |
| 19 | 524327 | 21 | 126 |
| 23 | 8388641 | 33 | 198 |
| 25 | 33554441 | 20 | 120 |
| 29 | 536870917 | 56 | 336 |
| 31 | 2147483657 | 65 | 390 |
| Total | — | 225 | 1350 |

For example, d=7, p=X^7+X+1, the triple {0,1,3} has x=X, y=X^3 (integer 2,8). The other five pairs are obtained by translation and reflection. In degree 25 nonunit differences are deliberately excluded from this table; their obstruction in the relevant types of sets is already elementary.

## 4. Hereditary sets and the subfield obstruction

If d divides m, every hereditary Moore S has pairwise unit differences, so reduction mod d is injective and preserves unit differences. Restrict its determinants to inputs in the subfield K_d; they become exactly the reduced-exponent determinants there. Thus the reduction S_d is hereditary Moore.

For d>=7 odd, no four-element subset with unit pairwise differences can have every triple AP. To see this, choose one of the assumed AP triples and perform an affine normalization on the INDICES to make it {0,1,2}; this preserves the AP condition and unit differences, and makes no claim about Moore equivalence. Let c be the fourth residue. From {0,1,c} AP we have c=-1 or 1/2, since c!=2. From {1,2,c} AP we have c=3 or 3/2, since c!=0. Equating any of the first two alternatives with any of the latter two forces d to divide 4,5,5 or 2. This is impossible for d>=7.

The certified obstruction therefore implies |S_d|<=3. If m even, any three residues include two of equal parity, so |S|<=2. If m odd, {0,1,2} is hereditary Moore: the full triple is consecutive, the pairs have differences 1 or 2 which are units, and singletons are trivial. If m even, {0,1} attains two. This proves part 1.

## 5. Zero-anchored sets: a distinct combinatorial argument

Let E contain zero and every subset containing zero be Moore. Suppose |E|>=4. Reducing modulo d again preserves the required Moore conditions for all the anchored subsets of sizes at most four, since the inputs can lie in K_d and d>=7. Any nonzero exponent s in E must have gcd(s,m)=1 by the two-column condition {0,s}. Distinct residues s,t must remain distinct modulo d: otherwise the three columns of {0,s,t} coincide in two positions on K_d. Their differences must be units mod d as well. If gcd(s-t,d)>1, it is at least three since d is odd. The nonzero polynomial sigma^s+sigma^t then has a kernel of dimension gcd(s-t,d)>=3 in K_d, violating the anchored triple condition. Thus each anchored triple is subject to the certified obstruction and has to be AP.

Fix s!=0, and normalize indices by s^(-1) mod d, so 0 and 1 belong to the image. Every other residue is -1, 2 or 1/2 by the anchored triple with 0,1. To have four distinct residues, two of these three possibilities must be present. The additional anchored triple containing that pair must be AP. For (-1,2), the AP equations require d to divide one of 1,4,5; for (-1,1/2), they require d to divide one of 1,4,5; for (2,1/2), they require d to divide one of 5,7,2. Thus for d>=7 the only possibility is d=7 and the normalized set {0,1,2,4}. In this exceptional case the complementary triple is {3,5,6}, which is not AP modulo 7 (check all three midpoint equations). Undoing the normalization multiplies it by a unit, preserving non-AP and unit differences. By Section 3 its complement is not Moore; by the complementary minor argument neither is the anchored four-set. This contradicts the original zero-anchored four-column condition, restricted to K_7.

Hence |E|<=3. The set {-1,0,1} attains three in every degree at issue, including even degrees: it is consecutive after a translation, and its anchored two-subsets have unit differences. The pair {-1,1} need NOT be Moore in even degree, illustrating why the separate argument is necessary.

When m=d, the same arguments show that three-element sets of the stated types are exactly AP triples with unit difference. Conversely an AP with unit step has all pairs unit when d is odd, and is Moore by the consecutive-exponent argument. An AP triple has a unique midpoint because two different midpoint choices would force 3u=0 for its unit step u; d>=7. There are d choices of midpoint and phi(d)/2 steps up to reversal. By translation invariance, the fraction of these triples containing any fixed residue is 3/d. This proves parts 2 and 3.

## 6. MSRD consequences and verification of the corank-one interface

The existing full-dimension theorem identifies projective singleton configurations with subsets of a Frobenius orbit of projective binary isomorphisms F2^m -> K_m. There are |GL_m(2)|/(2^m-1) such isomorphisms up to nonzero field scalar; the Frobenius action on these classes is free of orbit size m, as surjectivity forces sigma^s to be the identity if sigma^s f=cf. Thus at exact degree d the number of three-singleton configurations is (|GL_d(2)|/[(2^d-1)d])*(d*phi(d)/2), as stated.

I independently checked the A35 corank-one criterion at manuscript blob cab172315264dbeea7a61e16deeec706db558262. The full block map has one-dimensional K-kernel Ka, whose generator must have binary coordinate rank m: any coordinate rank <=m-1 would give a forbidden dependence among at most m-1 binary-independent columns. For an eligible extra projective point c mod Ka, every vector in span_K(a,c) must have coordinate rank >=m-1. Writing c as the values of a binary-linear map on the coordinates of a gives distinct slopes f(x)/x for x!=0. Exactly one slope is missing, so subtracting that scalar times identity gives permutation slopes. The Dickson determinant has distinct subset exponents under the substitution X_i=z^(2^i); all proper nonempty principal minors vanish. A shortest directed cycle on its support has no chord, so its principal minor cannot vanish; the cycle must be Hamiltonian, with no extra arcs. This proves one nonzero Frobenius term with unit exponent. These projected Frobenius columns form a basis, since the full Moore matrix on a binary basis is invertible. Therefore every other block is rank one (a sum of independent members with different projective directions is not a basis direction). Finally a selection of r singleton columns and m-1-r full-block vectors is independent exactly when the K-span of v_0 and the chosen v_s avoids all spans of m-1-r independent binary vectors. The coordinate-rank expansion gives the equivalence to no nonzero polynomial on {0} union R having kernel dimension >=r+1. This verifies the actual zero-anchored condition, not the stronger hereditary one. No gap found in this companion; this is an independent mathematical ACCEPT of that exact A35 structural proof, not a second review of the original conjecture. The present theorem is a new deduction from the criterion and remains author-level.

In the corank-one case each allowed subset of size two corresponds to an AP triple containing zero at d; the projected columns indexed by nonzero residues are fixed once the full block basis is fixed. The previous count 3*phi(d)/2 applies directly. In all degrees divisible by some d in D, the explicit choices of exponent sets in Sections 4 and 5 give the claimed sharp bounds, not only upper bounds.

## 7. Reproduction, scope and priority

- [Lean finite certificate](../sims/HereditaryMooreAgent56.lean), blob b8ea738be4b7eb0a3907ea7503e2839abcc4024b.
- [Independent arithmetic and bounded Lean replay](../sims/replay_moore_agent56.py), blob dbf03dfeaa80480fd1d38a7bb70a2fb7846af6c3.
- From the sims directory: run `python3 replay_moore_agent56.py` for arithmetic, or `python3 replay_moore_agent56.py --lean /path/to/lean` for kernel replay. The latter splits the exact common source plus each case into separate units to avoid excessive single-file elaboration. All nine concrete checked declarations passed using Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), by decide; their axiom audits reported propext only. The independent Python replay passed all 225 witnesses and 1350 required normalized pairs. The search used to find witnesses is not a proof premise.

The formal layer checks finite bit-polynomial arithmetic, literal determinant identities, binary independence, irreducibility-test outcomes and exhaustive orbit coverage; checked_witness gives the quantified witness statement. The interpretation of the quotient arithmetic as finite fields, adjoint and complementary-minor equivalences, subfield descent, and MSRD classification interfaces are the explicit mathematical proofs above, not claimed to have been fully formalized.

Moore exponent sets are established prior literature: e.g. Csajbók–Marino–Polverino–Zhou, *MRD codes with maximum idealisers*, [arXiv:1807.08774](https://arxiv.org/abs/1807.08774) (small-degree classifications, including degree seven); Bartoli–Zhou, *Asymptotics of Moore exponent sets*, [arXiv:1907.11100](https://arxiv.org/abs/1907.11100) (asymptotic results under different hypotheses). Credit the known small cases and do not claim novel classification of every individual degree here. The exact reusable witnesses, subfield-based infinite families, distinction between hereditary and anchored bounds, and sharp MSRD consequences are the present contribution. External priority assessment remains scoped and incomplete. In particular no claim is made for degree five powers beyond multiples of 25, or primes >=37 not divisible by an element of D. Independent checking of the new theorem is requested; no change to the original counterexample's review status or count follows from this work.

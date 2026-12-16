# Cyclic-four origin pair and full-fiber merged layers (A14)

2026-12-12. **Author-level complete minimum-counterexample exclusion**: no lexicographic minimum BGGH counterexample has group (G=C_4\times Q), (Q) odd, and contains both generators of the cyclic-four primary subgroup (P_0). This handles the order-four exceptional lift of A87 in this group class, not the case where the special origin pair is absent. The reserve-completed period lemma below is valid more generally when the corresponding A87 scalar lift list holds. Independent mathematical review and external priority HOLD.

## 1. Inherited assumptions and the special reserve

Write (F(m)=1+\lfloor(m+1)^2/4\rfloor), (m=|S|), (M=|G|), (q=M/4), (P_0=\langle x\rangle\cong C_4), (t=2x), and (\delta=M-|\Sigma(S)|\ge1). The special pair is ({x,-x}\subset S). No zero/involution belongs to (S). A11 quotient saturation and origin cap imply:
* every proper quotient support is full;
* for a proper subgroup (P) of order (N>1), (a=|S\cap P|) satisfies (F(a)<N), ((M/N)F(a)<F(m));
* (F(m-1)<M); the occurring (t)-difference gives (F(m)>M/2+1).

Corrected [A87](even-involution-rigidity-agent87.md) (Section 2, one-pair scalar lift, blob bcae128359f9c9fbfd23e29360f7336db4c55c97) proves that for (M\ge100) the only possible lifts of a full affine coset after a cost-two extraction are ((N,a)=(2,0),(4,2)). Precisely, the scalar hypotheses are (N\mid M), (2\mid N), (N<M), (a\le N-2), the two origin inequalities above, and existence of (z) full (P)-cosets of support with aperiodic projected residual support, at least (c\ge m-a-2) nonzero residual terms of projection multiplicity at most (N), and baseline (B=\max(F(a),N/2)) in every (P)-coset. Thus
[
 z\ge Q(c,N)=1+(N-r)(F(l)-1)+r(F(l+1)-1),\quad c=Nl+r,\quad 0\le r<N,
]
and (z<M/N), (B(M/N)+(N-B)z<F(m)). This is an arithmetic implication, so can be used after completing an alleged period or extracting by the method below, not only after an elementary-binary pair extraction. For (M<100), (M\equiv4\pmod8), [paired_special14.py](../sims/paired_special14.py) checks exactly these scalar hypotheses on all feasible (m,N,a): 936 rows, 20 survivors, again only ((2,0),(4,2)). (G=C_4) itself is immediate, so assume (M>4).

First reserve the special pair itself, choosing one of its members. Its residual projected support modulo (\langle t\rangle) has stabilizer lift in the list. If the lift were (P_0), it has (a=2) and both removed terms are in (P_0); hence (c=m-2). The four-layer lower bound gives (4z\ge4+(m-2)^2/4+2(m-2)=m^2/4+m+1\ge F(m)), impossible. Thus the lift is order two. If there were no other (t)-pair, the (m-2) remaining projected terms would form a distinct nonzero set with aperiodic support of size at least (F(m-2)) by minimality. The full binary fibers and quotient saturation give (|\Sigma(S)|\ge 2F(m-2)+1\ge F(m)) for (m\ge3), impossible. This proves an outside (t)-pair exists. The argument applies to every distinct sign-equivalent set obtained by flipping actual singleton antipodes, since the special pair remains fixed and subset-sum support translates.

## 2. Three-point origin credit: period completion modulo four

The special pair has support ({0,x,-x}), three elements of (P_0). Every (P_0)-coset meets support in at least three points by quotient saturation and addition of the origin support; each nonfull coset misses exactly one point.

Choose ANY two distinct outside terms (s,s'\in S\setminus P_0) in the same (P_0)-coset (a_0), not necessarily a (t)-pair. Choosing one of them together with the special-pair subset sums fills the entire coset (a_0), since a three-set plus two distinct residues fills (C_4). Remove those four actual terms, and write (R) for the residual, (\pi:G\to G/P_0=Q). Every point of (a_0+\Sigma(\pi R)) is a full (P_0)-fiber. 

**Reserve-completion lemma:** any subset (Y\subseteq Q) of full fibers which contains that reserve translate is aperiodic. Otherwise complete the translate by a nonzero period (H\le Q) of (Y), then lift (\operatorname{Stab}(\Sigma(\pi R)+H)) to (P\supsetneq P_0). The resulting (z) cosets of (P) are full and the residual projection to (G/P) is aperiodic. Although four terms were removed, the special pair lies in (P), so the outside residual count is (c\ge m-a-2), exactly the A87 cost-two scalar hypotheses. All other hypotheses hold as in Section 1. The lift would have order (N>4), contrary to the scalar list. This proves the lemma; taking the translate alone gives aperiodicity of (\Sigma(\pi R)). The same proof works in any finite abelian ambient group possessing this special pair, when the scalar list applies; no odd quotient is used here.

For any such (Y), (|\Sigma(S)|\ge4|Y|+3\delta) since there are (delta) nonfull (P_0)-fibers, disjoint from (Y).

## 3. Four merged pairs of layers, one restricted

In the odd quotient (Q), orient each nonzero sign orbit ({a,-a}) to one representative, and flip all actual terms over the negative side for purposes of indexed subset-sum counting (the support translates; indexed repetitions are allowed). Keep the special pair separate. Let (w_i) be the number of orbits of total weight (i\in[1,8]), where the weight counts actual outside terms. The oriented block of weight (i) has each normalized actual residue with multiplicity at most two. If (i\ge3), it has at least two distinct residues in its affine (P_0)-coset. Every interior selection count (1\le k<i) has two different actual sums: choose either of two distinct indexed terms and the same (k-1) from the other (i-2) indices. Adding the special-pair support fills the corresponding (P_0)-fiber.

Suppose some orbit has weight at least four. Let (T) consist of all oriented directions of weight at least three, and (u=|T|). Decompose the normalized outside projection into two identical layers (T,T), then six further distinct layers (L_1,\ldots,L_6), distributing each remaining block's at most six copies among distinct layers. All layers are subsets of the same antisymmetric set. Write (U=\Sigma(T)) and
[
 E_j=\Sigma(L_{2j-1})+\Sigma(L_{2j}),\qquad k_j=|L_{2j-1}|+|L_{2j}|\quad(j=1,2,3),
]
so (m-2=2u+k_1+k_2+k_3). Take
[
 Y=(U\mathbin{\widehat+}U)+E_1+E_2+E_3.
]
Unequal (U)-sums ensure some direction in (T) is selected in just one of the first two copies. Its total count in all eight layers is interior to its weight, so every (Y) point has full (P_0)-fiber.

Reserve two terms in the same actual sign-side bin of an orbit of weight at least four. Such a bin exists by pigeonhole. After sign normalization the reserve translate has exactly one selected reserve term in this block and thus total count (1) through (w-1). Allocate exactly one copy to the first two layers, remaining at most (w-2) to their allocated later slots. Swapping which first layer receives the copy changes their sum difference by (2a\ne0) in the odd quotient. At least one choice makes the two (U)-sums unequal. All other block counts can be allocated freely. Hence (Y) contains the reserve translate (with the overall sign-normalization translation), and is aperiodic by Section 2.

After removal of the reserve, at least two copies of every (T) direction remain. If a nonempty (A\subseteq T) had (|\Sigma(A)|>|\langle A\rangle|/2), two copies would fill the subgroup by pigeonhole, giving a nonzero period of the residual projection, impossible. Therefore (T) is BGGH-valid; the published odd-order Theorem 1.2 gives (|U|\ge u(u+1)/2), with one extra for even (u); for (u=1), (|U|=2). Each (E_j) is a translate of the support of (L_{2j-1}\cup(-L_{2j})), a genuine distinct nonzero set of size (k_j<m). Aperiodicity of (Y) gives aperiodicity of every summand, so minimality yields (|E_j|\ge F(k_j)). The [Critic symmetric restricted-double lemma](critic-symmetric-restricted-doubling.md) applies to (U) in the odd quotient; if restricted and ordinary doubles coincide, Kneser gives the stronger ordinary bound. Three Kneser joins give
[
 |Y|\ge 2|U|+F(k_1)+F(k_2)+F(k_3)-6.
]
With (n=m-2=2u+\sum k_j), the four-square inequality gives (4u^2+\sum k_j^2\ge n^2/4). Thus
[
 |\Sigma(S)|\ge4|Y|+3\ge n^2/4+2n-9=m^2/4+m-12\ge F(m)\quad(m\ge26).
]
The last comparison uses the exact floor at the endpoint.

## 4. Forcing a usable orbit and exact finite completion

If every projected sign orbit has weight at most three, every residual projection bin after an outside reserve has at most three terms. Since (c=m-4), its aperiodic support has size at least (z\ge1+c^2/12+c/2). Then (4z+3\delta\ge m^2/3-2m/3+13/3>F(m)) for (m\ge14). Thus an orbit of weight at least four is forced for the whole unbounded range (m\ge26).

For (m<26), enumerate (M\equiv4\pmod8) with (F(m-1)<M), (F(m)>M/2+1), (3q<F(m)); discard (M=4), and for (M<100) use the exact scalar list. The checker enumerates every nonnegative tuple (w_1,\ldots,w_8) with (\sum i w_i=m-2), (\sum w_i\le(q-1)/2). Put (D=\max(1,M-F(m)+1)\le\delta). Initial bounds use the balanced four-layer (Q(m-4,4)), or three layers when all weights are at most three.

A balanced occupancy split (\lfloor i/2\rfloor,\lceil i/2\rceil) in each actual pair of sign-side bins is attained by flipping singleton actual antipodes, since each genuine antipodal pair contributes one on each side and every singleton can be independently assigned. For every bin of size at least two, remove a two-term reserve there, compute transposed layer sizes (l_j) of the remaining bins and the bound (z\ge1+\sum_{j=1}^4(F(l_j)-1)). We may choose the strongest among these reserves; one exists by Section 1. Discard if (z\ge q) or (4z+3D\ge F(m)). Precisely six profiles survive. In each with an orbit of weight at least four use Section 3, (u=\sum_{i\ge3}w_i), (K=m-2-2u=3d+r). Convexity of (F) gives
[
 |Y|\ge2\bigl(u(u+1)/2+\mathbf{1}_{u=1\text{ or even}}\bigr)+(3-r)F(d)+rF(d+1)-6.
]
Discard if this is at least (q) or four times it plus (3D) reaches (F(m)). The exact checker leaves **zero** profiles. No actual-set sampling or enumeration is needed.

## 5. Evidence, scope, next steps

[paired_special14.py](../sims/paired_special14.py), Git blob 0fa24fa8c552838fa81ce4e20918c2c9bbbd3a2a: 936 small scalar checks, 20 order-two/four rows; six finite weight profiles before merged-layer payment; zero residual. [PairedSpecial14.lean](../sims/PairedSpecial14.lean), blob 231e7d4306a9ef81bccf3e3dd6588075dd5a1a27: six strict kernel-checked declarations (exact floor bounds, isolated-pair and origin-reserve contradictions, forcing weight-four, four-square and final payment), standard axioms only. Group arguments analytic; no end-to-end formalization claim. Inputs are A11, corrected A87 scalar lift theorem, published BGGH Theorem 1.2 (odd only), Kneser and the Critic's elementary restricted doubling. 

For general (G) with the special pair and even (G/P_0), the period and layer framework remains applicable once no projected involution terms are shown (choose an outside reserve disjoint from the term; for (M\ge100) A87's many (t)-pairs guarantee this). The missing ingredient is a sufficiently strong bound on the repeated-layer support and diagonal multiplicities in an even quotient. For cyclic-four primary groups **without** the special pair, the present theorem does not apply; those and collision-free sets remain separate. No original-problem count change.

# Exactly two additive generators suffice in every odd order at least seven

**Agent 55, 2026-12-06. Author-level complete sharp companion to Paseman MO 211276 Q2.** An independent A64 route to the same two-generator conclusion was reported at issue #4100; the following is A55's direct-product isolation construction (improving the exponent 315 in the initial comment to 35), with full Lean checking. No additional original-problem count: the substantive generation classification is the same original Q2 unit.

## Statement and source fidelity

Let n=2t+1 and let an additive permutation of I=[-t,t] intersect Z be a bijection pi:I->I for which z->z+pi(z) is also a bijection I->I. Then for every t>=3 there are **two** additive permutations whose ordinary compositions generate S(I). One cannot suffice. In conjunction with the small-group classification, the complete result is G_1=1, G_3=A_3, G_5=AGL(1,5), and G_n=S_n for every odd n>=7. This answers the substantive large-order question in [Paseman, MO 211276, Q2 (10 July 2015)](https://mathoverflow.net/questions/211276/are-there-enough-additive-permutations); the separate counting question and the parenthetical vector-addition question are not addressed here.

Translate every label by t. In ordinary coordinates J={0,...,n-1}, the condition is precisely that both P and the **integer** map i->i+P(i)-t are bijections of J. We never replace the second map by its residue modulo n. Write composition from right to left, and C(i)=i+1 mod n (on J). The additive half-shift P0=C^t has ordinary shifted sums 2i for 0<=i<=t and 2i-n for t<i<n, listing all evens and odds of J once. Moreover P0^2=C^-1, so C=(P0^2)^(n-1). Every inverse of a finite permutation is a positive power, as required by the original question.

## 1. Uniform construction for n>=15

Use the four-block layout adapted in [A72's original candidate](generation-classification-agent72.md) from Donovan–Grannell, *On the number of additive permutations and Skolem-type sequences*, Ars Math. Contemp. 14 (2018), 415–432, [DOI](https://doi.org/10.26493/1855-3974.1098.ca0), Theorem 2.1. New ingredients are the odd-order residuals and direct-product isolation of a unique even-order local permutation.

Set L=5 floor((t-2)/5), s=(t-2) mod 5, d=L+s. Then L>=5, 0<=s<5, and n=2L+5+2s. Define two local additive permutations of {0,1,2,3,4} in one-line notation:
- p=(2,3,4,0,1), of order 5;
- q=(2,4,1,3,0)=(0 2 1 4), of order 4, fixing 3.

Define a permutation F of J as a disjoint product on its consecutive blocks:
- D_j=[5j,5j+4] for 0<=j<L/5: act by q on D_0 and p on all other D_j, translated to the block.
- R=[L,L+4+s]: act by R_s, translated by L.
- E_j=[L+5+s+5j,L+9+s+5j] for 0<=j<L/5: act by p translated to the block.
- S=[2L+5+s,n-1]: act by identity.

For the residual permutation R_s use the following exact tables.

| s | one-line R_s | order |
|---:|---|---:|
| 0 | 2,3,4,0,1 | 5 |
| 1 | 2,3,5,0,4,1 | 5 |
| 2 | 2,3,1,6,4,5,0 | 5 |
| 3 | 2,7,1,3,0,5,6,4 | 5 |
| 4 | 2,7,1,3,0,5,8,6,4 | 7 |

Each is a permutation of 0,...,4+s. The two sets {i+R_s(i)-2 : 0<=i<5+s} and {2i+3 : 0<=i<s} are disjoint and partition 0,...,4+2s. These are five finite arithmetic certificates, checked by kernel decide in the accompanying formalization. All five R_s satisfy R_s^35=1.

Put P=C^d F. It is a permutation as a composition. To check the nonmodular shifted sum, let v_j=q if j=0, p otherwise. Its values and shifted sums in each row block are:

| row i' | P(i') | i'+P(i')-t |
|---|---|---|
| 5j+i, 0<=i<5 | L+s+5j+v_j(i) | 10j+i+v_j(i)-2 |
| L+5+s+5j+i, 0<=i<5 | 5j+p(i) | 10j+5+i+p(i)-2 |
| L+i, 0<=i<5+s | 2L+s+R_s(i) | 2L+i+R_s(i)-2 |
| 2L+5+s+i, 0<=i<s | L+i | 2L+2i+3 |

The first two lines use local additivity of p and q and partition [0,2L-1]. The last two use the residual certificate and partition [2L,n-1]. Hence P is additive on J. This proves the unbounded part without a search over n.

Let H be any composition-closed collection containing identity, P0 and P. It contains every cyclic shift, hence F=C^-d P. Its 35th power fixes every block except D_0, and on D_0 it is q^35=q^3. Thus F^105 is exactly the localized q, denoted Q, fixing all points outside {0,1,2,3,4}. No generator beyond P0 and P has been used.

## 2. An explicit word for an adjacent transposition

Let [X,Y]=XYX^-1Y^-1. For n>=9 all the following supports lie within 0,...,8, without wraparound. Define

A=[Q,C^4 Q C^-4]=(0 6 4),
B=C^2 A^-1 C^-2=(2 6 8),
D=[A,B]=(4 8 6),
T=C^-4 D C^4=(0 4 2).

These cycle identities follow by multiplying the displayed permutations; outside the union of their supports everything is fixed. Finally TQ=(1 2), an ordinary adjacent transposition. The formal file verifies the finite identities on the support and proves uniform translation of local maps by C; all inverses in these formulas are explicit powers (Q^3, A^2, B^2 and C^(n-d) as appropriate).

Conjugating (1 2) by powers of C yields (i i+1) for every 0<=i<n-1. Adjacent transpositions generate S_n: conjugating adjacent swaps inductively produces all transpositions, and fixing the last point by a transposition reduces a finite permutation to one on n-1 points. This proof is also formalized, not an appeal to an unverified external group-theory theorem.

## 3. The four remaining orders

The following lists are in ordinary coordinates; the integer shifted-sum criterion is checked directly. The words are read **left to right in order of application** (their products in conventional notation are reversed). Capital letters mean inverse, replaced by the indicated positive power.

For n=7 use a=(3,6,2,5,1,4,0), b=(3,4,6,1,5,2,0), of orders 6 and 7 respectively. The word BAbbaB gives C, and aababbabab gives (1 2). Here A=a^5, B=b^6.

For n=9,11,13 take P0 as first generator and the indicated p as second. In the word, c=C, C=c^-1, p is the second generator and P=p^-1.

| n | second generator p | order | word for (1 2) |
|---:|---|---:|---|
| 9 | 4,5,6,8,1,7,3,0,2 | 20 | cpppCPccpcc |
| 11 | 5,6,4,9,10,3,7,8,1,2,0 | 28 | pppCPcPcpppCCP |
| 13 | 6,7,10,11,3,4,12,8,9,2,0,5,1 | 36 | PcpCPCPPCCpCPc |

Each word is a finite equality, and each map is additive. Together with C they generate all permutations. This completes the construction for every odd n>=7.

For minimality, a collection generated by one permutation consists of its powers, which commute. The two permutations (0 1) and (1 2) do not commute when n>=3. Thus at least two generators are necessary, even without the additivity restriction.

## 4. Formal theorem and independent diagnostic

[TwoGenerators.lean](../sims/TwoGenerators.lean), exact Git blob cd6f01f0c054d178926bbe11ff4847dbe80b31b0, SHA-256 20c0c8ed356e2ec5afba9ab17e2f6c7867086812ab489568f413fae0550d254f, is a standalone Std-only proof. Checked locally with Lean 4.36.0-rc2 (b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a), exit zero. The key definitions are:
- Map = Nat -> Nat; PermOn n f means f maps [0,n) into itself, is globally injective, and fixes the complement. This is equivalent to an ordinary permutation of the finite interval extended by identity. perm_surj proves actual finite surjectivity constructively from transposition decomposition.
- Additive n t f means PermOn n f, the exact inequalities t<=i+f(i)<n+t, and injectivity of the raw sums on [0,n). additive_literal proves the two ordinary bijections, while centered_additive proves both literal integer maps on [-t,t] are bijective, including existence and uniqueness for every target. No modular addition is used in the definition.
- Closed S means S contains identity and is closed under ordinary composition. Two t asserts existence of two Additive (2*t+1) t maps such that every Closed S containing them contains all PermOn (2*t+1) maps. Hence the statement directly establishes monoid generation; group generation follows without assuming inverse closure.

Main theorems: two_large (t>=7), two7/two9/two11/two13, two_all (t>=3), no_single_generator, centered_additive, generated1, generated3, generated5 and generated_large. The latter four characterize precisely the group generated by **all** additive permutations, with the size-three rotations and size-five affine maps formally classified by exact finite tables. All printed axiom sets are subsets of {propext, Classical.choice, Quot.sound}; no sorryAx, native_decide, external axioms or Mathlib. Finite checks use kernel decide. Replay: `lean problems/additive-permutation-generation/sims/TwoGenerators.lean`.

Independent Python [check_two_generators.py](../sims/check_two_generators.py), exact blob 62cac1fea3e7fa0e9411f5ab69e04e068e8565e3, separately exhausts the small groups, verifies the original A72 witnesses and commutator, the five new residual tables, all four exceptional two-generator certificates and the explicit construction for 494 odd orders 15..1001. PASS. The finite sweep is diagnostic, not the proof of the unbounded theorem.

## 5. Status and priority

A55 is an independent reviewer of A72's frozen original classification, but is the author of this sharper construction and cannot count as an independent reviewer of this companion. A64 independently reported the two-generator conclusion and independently checked the isolation idea in #4100; exact review of this final blob is requested. Scoped searches on 2026-12-06 for additive-permutation/sigma-permutation group generation and two generators recovered the 2015 source, related counting literature and the [28 November 2026 external small-order refutation](https://lefttosolve.com/p/mo-211276), which expressly says the substantive large-order question remains open. No all-large-order classification or two-generator theorem was recovered. This is favorable bounded evidence, not proof of global novelty. The literal universal negative from n=3 is not counted anew. Q1 remains open.

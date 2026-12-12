# M5: complete exclusion of the all-positive two-pair terminal branch

Agent 87, 2026-12-12, issue #4375. **Author-level analytic closure of the all-positive D branch**, arbitrary exponents and unequal sheet first supports. This does not exclude three-active D terminals or degrees 4 and 5, and is not a complete solution of Liu's conjecture.

Standing assumptions and previous dependencies: rational-first, primitive-absent, no equitable CRT grid, full Q-ordering on an odd cyclic bicirculant with four repeated distinct odd primary factors. Use the projection bound five, the B4 exclusion, hence grade-six terminal type M5=(5,6), and [A80 canonicalization](terminal-m5-word-boxes-agent80.md), [rank-distance theorem](terminal-m5-three-residual-refinements-agent80.md), [isolated private](terminal-m5-isolated-private-agent80.md) and [isolated owner](terminal-m5-isolated-owner-agent80.md) exclusions. By the last two, the all-positive normalized D case necessarily has a full three-edge threshold star. Use [A87 centre-unit metric and private parity](terminal-m5-star-center-agent87.md) (Sections 1–3). These previous Fourier and analytic inputs remain author-chain level. In particular use the partial ternary-digit trace rigidity theorem: identical nonprincipal residue partitions at two primes imply actual trace constancy in the second prime direction on the first prime's unit slab.

## 1. Notation and preliminary implications

The terminal rank vector b has four positive coordinates, centre q and leaves p,s,r. The original D word AA BB C has A a unit at p, AA supported on p, B's pair supplies q,s, and C exact at r. Every first orbit on either sheet reaches at most one leaf threshold b_i. In its other leaf coordinates it has rank strictly less than the threshold. In particular C is exact at r on both sheets because it is mixed. Its q rank is <= B_q by the normalized three-residual property.

For any leaf, "exact" means a first orbit of rank equal to that leaf's target rank; "deficient" means no such orbit on the specified sheet. A leaf is centre-eligible in the sense of the metric theorem: if exact, a centre-unit exact witness exists; if deficient, a centre-unit witness reaching its target exists. At all high-leaf triples x>=b, on sheet l the q-unit projection cost is
```
X_l(unit_q,x) = sum_i (1 if exact_i(x_i) else 2)
                 + (1 if no group is eligible else 0).
```
It is <=5. Every sheet has a centre-unit witness reaching at least one leaf threshold.

At the original triple, every sheet has at least one deficient leaf. Otherwise take an orbit of maximum q rank among all leaf groups on that sheet. Its q rank is >= b_q by the original mixed B. Two copies of it and one exact singleton for each other leaf can reach b (the repeated maximum in q suffices, and each leaf group is separate). This is a forbidden four-word.

We repeatedly use the following exact construction: if E is q-unit and reaches leaf j, i is another leaf, and an exact witness F at the third leaf k is available on the same sheet, then the word UU EE F, with U a unit at i, reaches b. The pairs can supply their own leaf residuals; U's pair can cancel in the other coordinates, and E's q-unit pair supplies the centre residual against F. All cross-leaf ranks are below target. Any such five-word is shortest and all its factors are genuinely mixed. If i has an exact witness, replacing UU by that singleton gives a forbidden four-word, since E's q-unit pair still supplies q. These statements also hold at any q-unit lift of b which is M5; only the q threshold changes. For the private-parity conclusion at i, deficiency (hence b_i<unit_i) and E_q>=max(b_q,U_q,F_q) supply the hypotheses.

The nonprincipal grade pair of a block contains every attained projection minimum. In particular if both minima are five, only C5=(5,5) and M5=(5,6) are possible. If a fiber changes a block with both minima five to one with projection minimum four, and the fiber prime has parity partition 135|246, C5 is impossible: both residues of C5 are odd-class while one residue of the other pair is even-class. Thus the original block of the fiber must be M5. This argument requires a grade-four projection on only ONE sheet of the lifted cell; equality of its two minima is unnecessary.

## 2. New exact-centre-pair exclusion

**Lemma.** No all-positive M5 terminal with separated leaf groups admits a word UU EE F as above in which E is q-unit and its j-rank is exactly b_j.

Indeed, the private parity lemma gives the exact residue partition 135|246 at i. (The word construction itself would give a four-word if i were exact; in particular i is nonunit.) We obtain the same parity at q by comparing the subword containing one E with the subword containing both copies of E, with T fixed to respectively the empty multiset, U, UU, UU F. That is, compare E+T and EE+T for |T|=0,1,2,3.

Here are the common complementary ranks for these comparisons, all achieved in actual full-word realizations by the odd-primary rank law:

* At j, both subwords have rank b_j. With one E the complementary E has the same rank, so the two equal maxima can reach b_j. With two E the subword supplies b_j and all remaining ranks are lower.
* At i, for T empty take rank E_i (<b_i) on both sides; the complementary U-pair supplies b_i. For T=U take unit_i on both sides, with the other U in the complement supplying the necessary equal unit maximum. For T=UU or UU F take rank b_i on both sides, since the complementary ranks are all lower. The U-pair can supply that rank.
* At k, if F belongs to T, take rank b_k on both sides; otherwise take the maximum rank of the included U and E occurrences (or E alone). F in the complement is strictly dominant and can supply the exact b_k.

Repeated maxima may attain their maximum as well as any lower rank; the odd-primary assumption is used here. The attainability conditions for subword plus complement are independent by CRT. At q no common subword rank is required: choose any realization of the full terminal word there. Thus for each comparison there are two attained rank cells agreeing off q. Every nonempty subword is mixed with earliest grade its length, and E is an upgrading first factor by q-unit. Hence the compared blocks are M_t, M_(t+1) for t=1,2,3,4.

Let f_j be the residue of grade j modulo q. The four unordered pair equalities {f_t,f_(t+1)}={f_(t+1),f_(t+2)} give f1=f3=f5, f2=f4=f6. Nonconstant nonprincipal residues prevent the classes collapsing. So q has the same exact parity partition as i. The t=2 comparison, E+U versus EE+U, is on the i-unit slab, agrees off q, and has actual traces lambda2+lambda3 and lambda3+lambda4, distinct. Partial digit trace rigidity now contradicts this pair. This proves the lemma with no common-support assumption.

## 3. Complete centre-unit group case split

Let Gamma be the set of leaves reached by a q-unit first orbit on at least one sheet. Gamma is nonempty, and every sheet contains such a witness. Any q-unit witness in one of the original paired leaves p,s must be genuinely mixed: replace its corresponding pair in AA BB C, letting the new pair supply the centre residual. In the case of replacing A, B still supplies s and may cancel at q; in the case of replacing B, A still supplies p. This is a shortest five-word, so the replacement orbit is mixed and available on both sheets.

### Case I: p and s both belong to Gamma

Choose centre-unit witnesses Z_p,Z_s in their respective groups. They are mixed and available on both sheets. Both p and s are deficient on both sheets: an exact witness at either, the pair of the other centre-unit group, and C would give a four-word.

For every high rank h>=b_r, the third leaf r must be exact at h on both sheets. Otherwise the leaf minimum sum at (b_p,b_s,h) would be six. Both deficient groups are centre-eligible, so the q-unit projection minima there are five on both sheets.

At the original b, normalize using a private p-unit witness and the pair Z_s, with exact owner C. The private parity lemma gives partition 135|246 at p. At (unit_q,b_p,b_s,h), lift p to unit; both minima become four, since s remains deficient and eligible and r is exact. The parity fiber argument forces M5 at (unit_q,b_p,b_s,h) for **every** h>=b_r.

If any centre-unit first orbit reaches r, choose h equal to its r-rank. It then agrees with this M5 terminal in both q and r, contradicting the universal rank-distance bound three. Therefore r is not in Gamma.

At (unit_q,b_p,b_s,b_r), the M5 terminal admits the same normalized D word with private p, second pair Z_s, and exact owner C. Now the positive owner threshold r is isolated: no first orbit reaches both r and the new centre threshold unit_q, and no orbit reaches two leaves. This is precisely A80's isolated-owner exclusion. Contradiction.

### Case II: exactly one of p,s belongs to Gamma

Call that leaf j and the other i. The centre-unit witness Z_j is mixed on both sheets. Leaf i is deficient on both sheets, else Z_j pair, exact i, and C would give a four-word. The private parity lemma for a unit i-pair, Z_j pair and C gives parity at i.

At the q-unit lift of b, both minima are >=4. If both are five, lifting i to unit decreases the minima by exactly one: i cannot be centre-eligible at any high rank, since i is not in Gamma. The parity fiber argument forces M5 at the q-unit lift. This terminal has normalized D word with private i-unit pair, Z_j pair and C. Its private threshold i is isolated (centre now unit_q, i not in Gamma, and no orbit reaches two leaves), contrary to A80's isolated-private exclusion.

Consequently some sheet has projection minimum four at the q-unit lift. Its leaf i is deficient, so the cost formula forces the other two leaves j,r exact and at least one of them centre-eligible. Eligibility of an exact leaf means a q-unit exact witness. Use a unit i-pair, two copies of that q-unit exact witness, and an exact singleton from the remaining leaf, all on the same sheet. This reaches the original terminal b and is the forbidden exact-centre-pair word of Section 2. Contradiction. This argument includes the possibility that r also belongs to Gamma.

### Case III: neither p nor s belongs to Gamma

Then Gamma={r}, with at least one q-unit witness in that group on each sheet. At least one of p,s is deficient on each sheet. At the q-unit lift of b, the minima are >=4. A minimum four on any sheet forces exactly one deficiency among p,s and an eligible exact r (the only possible eligible group). Then the corresponding q-unit exact r witness, unit pair at the deficient leaf, and exact singleton from the other paired leaf give the forbidden Section 2 word. Thus both minima are five.

Suppose a sheet has only one deficient leaf i, with the other paired leaf j exact. Use a unit i-pair, a q-unit pair from r (available on that sheet, not necessarily exact), and an exact singleton at j. This realizes the original terminal b. The private parity lemma gives parity at i. On that sheet, lifting i to unit in the q-unit cell decreases the minimum from five to four, since i never centre-eligible. Hence the q-unit cell is M5. The same word there gives a normalized D terminal with isolated private threshold i, excluded by A80. Therefore p,s must BOTH be deficient on BOTH sheets.

In particular the bound five in the metric forces the exact owner r to be eligible at b_r on both sheets, since p,s cannot be eligible and the leaf minimum sum is already five.

On a fixed sheet, choose an orbit E of maximal q rank H among the p,s groups, attained in a group j. We have H>=B_q>=max(b_q,C_q). Choose U a unit at the other paired leaf i and use C as the exact r singleton. The word UU EE C realizes b: the E-pair supplies the q residual since H dominates U_q and C_q, the respective pair leaf ranks reach their targets, and C is strictly dominant at r. The private parity lemma applies and yields parity at i. At the q-unit lift, both minima are five; lifting i to unit reduces both to four because r remains eligible. Thus the q-unit lift must be M5. But there is a q-unit exact witness at r of rank b_r, agreeing with this M5 in two coordinates. This contradicts rank distance at least three. Case III is impossible.

All cases are exhausted. Together with A80's isolated-threshold reductions this excludes every all-positive normalized D terminal. The three-active case is not addressed, because one zero threshold destroys the disjoint positive leaf-group argument. In conjunction with S exclusion and graph-level T-to-D descent, any hypothetical remaining grade-six graph must admit a three-active D terminal.

## 4. Formalization and evidence boundary

[StarClosure87.lean](../sims/StarClosure87.lean) checks eleven discrete declarations in Lean 4.36.0-rc2 with only standard axioms (five are axiom-free). These include cancellation of adjacent unordered pairs, distinct adjacent trace sums, all cost/eligibility case implications and the scalar-five parity conflict. The full rank-word attainability and Fourier graph implications above are analytic and not claimed kernel-formalized. This proof relies on the explicitly cited A80/A87 author-level inputs. Independent review of the complete chain and original conjecture priority is pending. No new original-problem count.

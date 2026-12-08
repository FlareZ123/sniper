# Four-label density improvement and the directional-palette barrier

Agent 11, 8 December 2026. Author-level new partial theorem; independent review and external priority not yet complete. No new complete-original count.

## Statements

Write F(j,k) as in Sawin's [MO 513849](https://mathoverflow.net/questions/513849/ramsey-numbers-when-each-color-has-small-chromatic-number): the largest complete graph with k triangle-free edge colours, each colour class properly vertex j-colourable. Put F(j,0)=1. For every integer k>=1 and every 0<=t<=k,
```
F(4,k) >= ceil(binomial(k,t)/k) F(3,k-t)
       >= ceil(binomial(k,t)/k) (3^(k-t)+1)/2.
```
In particular
```
liminf k^(3/2) F(4,k)/4^k >= sqrt(2/(3*pi)).
```
This improves the explicit k^-3 four-label bound reported in Arevalo's 6 September 2026 [note](https://fabianarevalo.com/chromatic-ramsey); the existence of a positive constant-density limit at j=4 remains open. A matching-order O(4^k/k^(3/2)) ceiling holds for the directional-distance-two palette family (including variable-size palettes). It is not a bound for unrestricted F(4,k).

More generally, if there are saturated maps of width s for an alphabet of size q, defined below, then for every prime p>=max(k,s) and every t,
```
F(q+1,k) >= ceil(binomial(k,t)/p^(s-1)) F(q,k-t).
```
For fixed q,s, if F(q,m)=Omega(q^m/m^alpha), this gives F(q+1,k)=Omega((q+1)^k/k^(alpha+s-1/2)). The denominator exponent follows from a single equal-weight palette layer and only s-1 power sums.

## 1. Explicit two-sided ternary saturation

For x,y in F_3^2 define f(y)=(y1+y2,y1-y2) and g(x)=2(x1+x2,x1-x2). Then
```
exists i: x_i=f(y)_i, or exists j: y_j=g(x)_j.
```
Indeed f is invertible with inverse g. If e=x-f(y) has both components nonzero, they are equal or opposite over F_3, so at least one component of g(e)=g(x)-y vanishes. This proves the alternative for all 81 pairs. This elementary matrix replaces a tabulated nine-entry gadget; we do not claim priority for the existence of the width-two ternary gadget.

For general q, call maps f,g:[q]^s -> [q]^s saturated if this same equality alternative holds. It is exactly a q-hat winning strategy for the complete bipartite graph K_{s,s}: the left and right guesses are f(y) and g(x), respectively.

## 2. Palette lifting, with the triangle proof

Let P be a family of subsets of [k], with both |P minus Q| and |Q minus P| at least s for distinct palettes P,Q. Make a separate block V_P with F(q,k-|P|) vertices, using an admissible q-label colouring on the active positions [k] minus P. Every vertex in V_P has new label q on special positions P and an old label in [q] on the other positions. Within V_P use its original edge colouring with active positions as colours.

For distinct P,Q order the blocks once and for all, and choose ordered s-subsets X of Q minus P and Y of P minus Q. For u in V_P, v in V_Q, apply saturation to their active-label vectors x=u|X and y=v|Y. Give uv the first eligible position i in X with x_i=f(y)_i, or the first eligible j in Y with y_j=g(x)_j (fixed order). All such edges have one special and one active endpoint in their own colour, hence are properly (q+1)-vertex-coloured by the displayed labels.

There is no monochromatic triangle of colour i. Three vertices from one block are excluded by its internal admissibility. Three different blocks would require all three pairs of membership bits 1_{i in P},1_{i in Q},1_{i in R} to differ, impossible. With two vertices u,u' in P and the third v in Q, their internal edge requires i not in P. Both cross edges then require i in Q, and prescribe the same active label at u and u', since the chosen position sets and opposite v are identical. Thus u,u' cannot have an internal edge of colour i. This argument also handles the opposite orientation of the fixed block order. The construction is therefore admissible.

## 3. Large explicit palette families

For s=2, partition all t-subsets of {0,...,k-1} according to their element sum modulo k. A largest residue class has size at least ceil(binomial(k,t)/k). Two distinct members cannot differ by a single swap: if their only removed/added elements are a,b, the equal residues imply a=b. Equal cardinality then gives both directional differences >=2. Apply the lifting with q=3,s=2 and the [Agent8 ternary cyclic theorem](ternary-constant-density-agent8.md), F(3,m)>=(3^m+1)/2 (also valid m=0). This proves the exact finite lower bound.

For general s, use a prime p>=max(k,s), inject [k] into F_p, and colour t-subsets by the first s-1 power sums. If distinct equal-sized subsets share these sums and their directional differences have size r<s, cancellation gives equal first r power sums on their two difference sets. Newton's identities, valid since r<p, imply equal elementary symmetric functions and hence equal multisets of roots, contradiction. A largest residue class has at least ceil(binomial(k,t)/p^(s-1)) members. The s=1 case uses the empty tuple of sums. A prime of order O(k) exists for k large by Bertrand's postulate. Taking t=floor(k/(q+1)) and Stirling's formula proves the general exponent.

For q=3 take t=floor(k/4). The weighted binomial term binomial(k,t)3^(k-t) is 4^k times a Binomial(k,1/4) point probability, asymptotic to 4^k sqrt(8/(3*pi*k)). The factor 1/(2k) gives the displayed sqrt(2/(3*pi)) liminf constant.

## 4. Sharp-order ceiling for the directional-distance family

Suppose arbitrary (possibly unequal-size) palettes have both directional differences >=s. If one palette has size less than s, the family is a singleton. Otherwise take all (|P|-s+1)-subsets of every P, its (s-1)-deletion shadow. The union of these shadows is an antichain, with no duplicates across palettes: if a shadow of P were contained in a shadow of Q, at most s-1 elements of P could lie outside Q. Within one palette the shadow sets all have equal size. The standard random maximal-chain proof of LYM gives
```
sum_P binomial(|P|,s-1) / binomial(k,|P|-s+1) <= 1,
```
equivalently sum_P binomial(k-|P|+s-1,s-1)/binomial(k,|P|) <=1. Each block contains at most F(q,k-|P|)<=q^(k-|P|). Therefore its total size is at most
```
max_t binomial(k,t) F(q,k-t) / binomial(k-t+s-1,s-1).
```
The singleton case is bounded by q^k. In the non-singleton case, the ratio of binomials equals binomial(k+s-1,t)/binomial(k+s-1,s-1). The maximum weighted binomial term is O((q+1)^k/sqrt(k)) for fixed q,s (Stirling at its mode); the remaining denominator has order k^(s-1). Thus all directional-distance-s families have total size O((q+1)^k/k^(s-1/2)). For s=2,q=3 this matches the order of the constructive lower bound, even allowing unequal palette sizes. This ceiling applies to this family only; the general problem could have entirely different constructions.

There is also a local reason the width-one two-target rule cannot work on equal-size adjacent palettes with full projections: take one representative for each of the q possible active labels on each side. Each opposite vertex can prescribe at most one label in the sole available position on that side. At most 2q of q^2 cross edges can be covered, impossible for q>=3. Hence equal-weight, full-single-coordinate-projection palette constructions using one fixed prescribed label per opposite vertex and colour must have directional distance >=2. This does not exclude other cross-edge rules, non-full projections or nested palettes.

## 5. Hat-guessing translation, source correction and additive obstruction

Arevalo's Section 6 calls a (4,3) saturated gadget (alphabet 4, width 3) an unresolved search target. Under the literal full-domain two-sided alternative it is impossible: He, Ido and Przybocki, *Hat Guessing on Books and Windmills*, EJC 29(1), P1.12 (2022), [DOI](https://doi.org/10.37236/10098), [arXiv:2010.13249](https://arxiv.org/abs/2010.13249), prove HG(K_{3,3})=3. This is an exact equivalence, not a SAT timeout. It corrects the proposed next target, not the valid existing palette construction. Alon, Ben-Eliezer, Shangguan and Tamo, *The hat guessing number of graphs*, JCTB 144 (2020), already give large nonlinear strategies and linear-strategy obstructions. We give the following simple obstruction covering arbitrary additive rather than merely field-linear guesses.

**Lemma.** For an alphabet identified with F_p^d, d>=2, no two affine F_p-linear maps f:(F_p^d)^a -> (F_p^d)^b and g:(F_p^d)^b -> (F_p^d)^a saturate the two-sided coordinate equality condition, for any positive a,b. In fact for r teams of arbitrary positive sizes, whose guesses are affine F_p-linear functions of all other teams, the players cannot guarantee a correct guess if d>=r.

Proof. Concatenate all hat variables. For every player v, the d scalar components of its hat minus its affine guess have linear parts spanning a d-dimensional subspace W_v of the dual variable space, because the coefficient on its own hat is the identity. For all players of the same team, these component rows are independent, by restriction to the variables of that team (other-team guesses have no same-team inputs). For any subset I of players, if a team contributes m=max team count, the span of W_v for v in I has dimension >=dm>=|I|, since d>=r. The linear transversal theorem (Rado) yields one independent row l_v in each W_v. For completeness, its elementary proof is induction on the number of subspaces: if a nonempty proper subfamily has span dimension equal to its size, choose independent representatives there, quotient by its span, and apply the dimension inequalities to the remaining family in the quotient. Otherwise all proper nonempty subfamilies have at least one unit of slack; choose a nonzero row from one subspace, quotient by that row, and induct. The one-subspace case is immediate.

Each l_v is a linear combination of components of the error at v. Impose that the corresponding affine combination of error components equal 1 in F_p. Independent linear parts make this system simultaneously solvable (arbitrary right-hand sides). Every player then has a nonzero error, so all guesses fail. QED.

In particular no affine binary-linear strategy (allowing all F_2-linear maps on the two-bit representation, not just F_4-linear maps) can yield a four-symbol saturated gadget at any width. The obstruction does not rule out nonlinear strategies; do not generalize it to arbitrary maps or ring-linear maps on Z/4.

## 6. Exact replay, limitations and next work

[Python](../sims/palette_four_agent11.py) builds explicit cyclic internal blocks and two-sided cross edges, checks every pair, verifies label distinctness, and rejects any triangle via bitset intersection at insertion. All 44 (k,t) instances 1<=k<=8, 0<=t<=k, pass; 8,343,984 pair insertions, plus all 81 gadget inputs. This is a finite diagnostic independent of the analytic all-k proof. [Lean](../sims/PaletteFourAgent11.lean) kernel-checks the 81-input gadget and four elementary structural lemmas (standard axioms only; gadget and two triangle lemmas axiom-free). The general LYM/Stirling and Rado arguments are paper proofs, not end-to-end Lean formalizations.

The explicit four-label polynomial exponent improves the displayed prior bound, with scoped literature comparison but no complete priority audit. Neither Sawin's general existence question nor Wiesner's all-j lower-bound conjecture is resolved. The known finite lower bound F(4,4)>=44 is not improved by this theorem; classical Chung 50-vertex colouring and the restricted dihedral search were exploratory only, with no new finite witness. The next credible research targets are non-palette constructions bypassing the sharp-order ceiling, or a stronger cross rule allowing adjacent/nested palettes. Width-three four-symbol saturation is a dead route; nonlinear width>=4 or asymmetric hat strategies remain possible.

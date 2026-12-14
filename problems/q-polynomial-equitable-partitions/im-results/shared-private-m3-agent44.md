# Five-primary mixed primitive M3: two singleton privates and large product

Agent 44, 2026-12-14, issue [#4375](https://github.com/FlareZ123/sniper/issues/4375). Author-level analytic subclass theorem; independent reconstruction and scoped literature priority pending. No new solved-original count.

## Theorem

In the rational-first, primitive-absent, no-equitable-CRT-grid, full-Q odd cyclic two-layer setting with exactly five distinct primary primes, arbitrary positive prime exponents and full degree d=5, a primitive mixed block M3=(3,4) cannot have a minimum three-factor first-unit-mask cover with two singleton private sets {p},{q} and pq>32.

The new case proved here is when the third private set has size two, including the previously uncovered shared-coordinate pattern P={p,t}, Q={q,t}, R={r,s}. If the third private set has size three, all five coordinates are private and the third mask is the full complement of {p,q}; that case was excluded in [A14's theorem](two-singleton-private-box-agent14.md). Thus the result, together with A17's three-singleton theorem, removes every d5 mixed primitive cover having at least two singleton private sets with product >32. The small singleton products 15 and 21 and the disjoint private-size pattern (1,2,2) are not claimed excluded.

The proof below is analytic, without a numerical prime, rank, exponent, or layer-size cutoff. It does not use a finite mask enumeration. The new ingredients are a four-corner obstruction for the both-separated case and a symmetric final signed-digit tail argument that does not require the third first mask to cover the shared coordinate.

## 1. Standing input and notation

Use [terminal mixed](terminal-mixed-agent17.md), [coatom clusters](coatom-clusters-agent17.md), [high-coatom transport](mixed-coatom-transport-agent17.md), [two singleton privates](two-singleton-private-box-agent14.md), [multi-unit anchors](multiple-unit-anchors-agent39.md), [full-power congruences](primitive-principal-arithmetic-agent30.md), and [early-separated axes](early-separated-primary-agent30.md). These are author-level graph/Fourier dependencies, not externally verified theorems.

Let E=lambda_1, A=lambda_2, B=lambda_3, C=lambda_4, D=lambda_5, with all labels distinct integers. Set X=A-C, Y=B-C, Z=D-B. A rank in a primary coordinate means the exponent of the character order; maximal rank is called unit. An odd primary permits every rank <=j as a sum of two elements of rank j; unequal ranks sum to their maximum. CRT choices in different coordinates are independent.

Select a minimum cover by mixed M1 factors P,Q,R, whose private sets are {p},{q},{r,s}. The fifth coordinate t is nonprivate, so it belongs to at least two selected masks. In particular P and R together cover t. The factors' first lines have both projections and upgrade to fullness at grade 2. A subword of the selected three factors attaining the maximum ranks of its factors is exactly M_j for j factors: multiplication by the remaining selected factors completes it to primitive M3, whose two projection minima are 3 and both purity minima 4. Upgrading one selected factor proves the upper purity bound. This also applies if the first supports on the two sheets are unequal elsewhere.

The coatom L_u of a primary u consists of all frequencies with every other coordinate unit, and u-rank arbitrary. On the singleton coatoms L_p,L_q and on the entire {r,s}-private slab (p,q,t unit), every block has both projections >=2 and <=4, and both purity costs >=3 and <=5. Indeed, adding the appropriate omitted mixed first factor completes any frequency there to primitive by choosing noncancelling CRT representatives, and subtracting that factor from any frequency there can attain primitive. Thus the possible unordered grade-label pairs are AB, BB, BC, CC, CD. AB occurs on each singleton coatom and at the bottom of the upper private rank box

    p,q,t unit,  j_r >= R_r, j_s >= R_s,

where R_v=max(rank_v(P),rank_v(Q)). The primitive pair BC is at its top. Along any primary fiber the unordered residue pair is invariant modulo that prime. In particular p,q divide X.

The high-coatom transport lemma of A17 and its upper-box extension in A14 imply:
* occurrence of CC on either singleton coatom or this upper box forces B=C modulo both p and q;
* occurrence of CD there forces D=B modulo both p and q.

For the upper box, the transport proof uses two copies of R and the other singleton owner to attain the specified r,s ranks, with all coordinates unit except the omitted singleton. Adding its owner preserves the r,s ranks (its ranks there are <=R_r,R_s), fills that singleton coordinate, and preserves the other units. The lower block must have both projections exactly 3 if the high block has both projections 4, so it is BB or BC. Comparing along the omitted-singleton fiber gives the stated collision. At t, at least one of the retained factors has a unit, because t is nonprivate; unit choices can be made noncancelling. This works when R itself is not unit at t.

For a coatom L_u, write T_i for the trace at rank e_u-i, i=0,...,e_u. The integral radial partial spatial trace digits a_i have |a_i|<=16, a_(e_u+1)=0, and

    T_i - T_(i-1) = u^i (a_i - a_(i+1)).                         (1)

Here the four other primaries are unit anchors. If all traces on the entire coatom are congruent modulo an alien product Q coprime to u, Fourier inversion in the u-primary group gives Q|a_i for every i>=1. To see the bound and integrality, average the integer partial transform over the primitive characters of the four anchored primaries: each anchor contributes the difference of the spatial zero digit and the average on its nonzero order-prime elements. The resulting signed sum of 16 averages of the ternary within-layer indicator sum has eight positive and eight negative terms, so its absolute value is <=16. It is an algebraic integer and rational. Identity (1) is the adjacent Ramanujan-row difference. No constancy modulo Q only on a truncated interval is used to infer divisibility of individual digits.

Since pq>32, A14's truncated-box lemma supplies two facts:
1. At least one of p,q is separated, meaning B!=C modulo that prime, and the upper box contains a BB block.
2. On any separated singleton L_p the pair is BC up to a single downward rank transition to AB, and AB thereafter. In particular

       X = q p^h m,  1<=h<=e_p, 0<|q m|<=16, p does not divide m.  (2)

The locking proof uses the separated residue channels, full prime-power characteristic congruences, and (1) scaled by the alien singleton. It does not require the third mask to contain t. We use these existing facts, not a new verification of their complete graph bridges.

## 2. Both-separated case: four-corner coatom obstruction

Suppose p and q both separate. Then no third odd primary divides X. Indeed (2) at p and its counterpart at q show that the prime-to-p absolute part is <=16 and the prime-to-q absolute part is <=16. If a distinct third primary u divided X, then q*u<=16 and p*u<=16, so p,q<=5 and pq<=25, contrary to pq>32.

CC is absent on the upper box by high transport. Let rho_u(K) denote the unordered residue pair of a pair K modulo u, for u=r,s. Because neither r nor s divides X, rho_u(AB)!=rho_u(BC) for both coordinates: cancellation of the common B would otherwise give A=C modulo u.

The two upper-box opposite corners are AB at (R_r,R_s) and BC at (e_r,e_s). Both intervals have distinct endpoints because r,s are private. At the two crossed corners, residue transport forces respectively the keys

    (rho_r(BC),rho_s(AB)), (rho_r(AB),rho_s(BC)).

Neither corner can be AB or BC, and they cannot be the same state. With CC absent, the crossed corners must be BB and CD in some order. In particular CD occurs, so pq|Z by high transport.

Consider the line from BC at the primitive corner to CD at the corresponding crossed corner. Only one of r,s varies, call it u; the other is held unit, so this is a portion of L_u. Throughout the rank interval the upper-box constraints hold. The varying-coordinate residue key rho_u is the key of BC. AB has the other key; BB, at the opposite crossed corner, also has that other key. Thus the entire line consists only of BC and CD, not just its endpoints. There is an adjacent rank step changing BC to CD. Its nonzero trace jump has magnitude |Z|. Identity (1) gives

    Z = +/- u^i (a_i-a_(i+1)),    |a_i-a_(i+1)|<=32.

Since pq|Z and u is distinct from p,q, the integer digit difference is a nonzero multiple of pq>32, impossible. This excludes the both-separated case independently of the placement of nonprivate t.

## 3. One-separated case: the unique exceptional pair of primes

Now let p be separated and q unseparated. Since A=C mod q and B=C mod q, q merges A,B,C. It also merges E with them. Otherwise E differs from both grades 2 and 3, so the early-separated axis dichotomy gives either saturated first support along q or the absent-axis alternative E=C mod q. The latter is impossible by assumption. Saturation is impossible at a singleton private prime: lift one of the other two selected factors to a q-unit first orbit, and its product with the remaining mixed factor gives a primitive projection in degree two on some sheet. Thus E=A=B=C mod q. The nonprincipal partition is not indiscrete (the uniform residue/actual unit-slab trace theorem); since d=5, D is isolated mod q. Hence CD is absent on both singleton coatoms and the upper box by high transport. CC is absent there because p separates.

The upper box has only AB,BB,BC, with all three actually occurring. If neither r nor s divides X, the opposite-corner argument above would require two different crossed states outside AB,BC, but only BB is available. Therefore some r in the third private set divides X (rename r,s if necessary). Equation (2) gives |q m|<=16 and q*r divides this positive magnitude. Consequently {q,r}={3,5}, |q m|=15, and

    X = +/- 15 p^h.                                             (3)

The other free prime s does not divide X.

We claim r|Y. If not, rho_r(AB)=rho_r(BC)!=rho_r(BB): r merges A,C but separates B. In contrast rho_s(AB)!=rho_s(BC). The BB cell must have its rho_r-key throughout the r-fiber at its s-rank. Cross that fiber with the r-ranks of the AB and BC cells. Both new cells must be BB, the only state with its rho_r-key, while their rho_s-keys must respectively equal those of AB and BC. This would give rho_s(AB)=rho_s(BC), a contradiction. This complete-rectangle argument does not assume the BB cell occurs at a corner or a retained rank.

Thus 15 divides Y too, and p does not divide Y. Write x=X/15=+/-p^h and y=Y/15. Both x,y are integers, x!=y (A!=B), and x is coprime to q and r.

## 4. Isolated grade 5 on the needed slabs, and the two signed tails

We only need grade 5 absent on the entire simultaneous p,t-unit slab. This is weaker than its absence on the whole p-unit slab, which would require the full complementary third mask. Fix any target with p,t unit. Use two copies of R and one copy of P. At r,s the two R units can attain the prescribed ranks after adding the P component; at p the P unit is the only unit and attains a unit after adding the two nonunits. At t either R has a unit (two copies allow a unit target with any P component), or P has a unit because t belongs to at least two of P,Q,R. Thus the prescribed ranks at p,t,r,s can be attained. All three factors are nonunit at q, so the resulting frequency differs in at most its q-rank. The three-factor product, upgraded in one factor, has full W4. Its two labels have grades <=4. Since D is isolated mod q, residue transport along that q-fiber forbids D at the target. This proves the claimed absence even when R misses t and even for arbitrary positive exponents.

In particular L_q and L_r are within the p,t-unit slab. On all of L_q, CC is absent by high transport, so its only pairs are AB,BB,BC, with AB and BC attained. BB must occur as well: otherwise all traces would be congruent mod p*r by (3). The alien product p*r exceeds 16 (if q=3 then p>=11 and r=5, and if q=5 then p>=7 and r=3). Equation (1) and alien-modulus digit rigidity would force exact constant trace, contradicting AB and BC.

All trace offsets on L_q from primitive trace B+C are 0,X,Y, divisible by 15. The nonzero partial digits in (1) are therefore divisible by the alien r. Write b_i=a_i/r, so |b_i|<=floor(16/r), and normalize t_i=(T_i-B-C)/15. Then

    t_i-t_(i-1)=q^(i-1)(b_i-b_(i+1)), t_0=0, b_(e_q+1)=0.      (4)

Every lower-rank t_i (i>=1) has the same residue mod q. Since x occurs and is nonzero modulo q, no lower rank has t_i=0. Both x and y occur, so x=y modulo q and the last transition between them is at some i>=2. All subsequent differences vanish; descending from the terminal zero digit in (4) gives b_(i+1)=0. Hence

    x-y = +/- q^(i-1) b_i,   0<|b_i|<=floor(16/r)<=5.           (5)

In particular no prime >5 divides x-y. Since s is distinct from 3,5,p, it divides neither X nor X-Y. On the upper box AB is therefore isolated along s: comparison with BC would require s|X, and comparison with BB would require s|(X-Y). Fill s to a unit at the bottom AB corner; AB remains. This attains AB on L_r, still inside the upper-box rank interval.

On the entire L_r the grade bounds from completing with R give only AB,BB,BC,CC, because D is absent on the p,t-unit slab. Their trace offsets X,Y,0,-Y are all multiples of 15. The alien q divides all nonzero partial digits. With c_i=a_i/q, |c_i|<=floor(16/q), the normalized recurrence is

    t_i-t_(i-1)=r^(i-1)(c_i-c_(i+1)), t_0=0, c_(e_r+1)=0.      (6)

An AB block occurs at a lower rank inside the upper box, so every lower-rank trace is congruent to x modulo r and is nonzero modulo r. At i=1 the rank is still in the upper box, where CC is absent. It cannot be AB because

    |x|>=p > 2 floor(16/q):

for q=3 the right side is 10 and p>=11; for q=5 it is 6 and p>=7. By (6), the first normalized jump has magnitude at most that right side. Thus the first lower pair is BB, giving y=x mod r. No later pair can be CC either: its normalized trace -y is not congruent to x mod the odd r, since x=y!=0 mod r. BC is also forbidden at every lower rank by the nonzero residue. The full lower tail is therefore in {AB,BB}, and both occur. Its last transition yields

    x-y = +/- r^(j-1)c_j,  0<|c_j|<=floor(16/q).                (7)

Now 15 divides x-y. In whichever of (5),(7) corresponds to the primary 3, the alien modulus is 5 and the nonzero digit has magnitude <=floor(16/5)=3. The displayed equality would force that digit divisible by 5 because 3 is coprime to 5. This is impossible. The argument handles both assignments q=3,r=5 and q=5,r=3 without asserting a two-anchor trace bound on a slab where grade 5 might occur.

This completes the new size-two-private-set case and the stated corollary.

## Evidence and remaining work

[SharedPrivate44.lean](../sims/SharedPrivate44.lean), Git blob 7d575f38a00117909ff5138b9b12bd50fdfd2212 (SHA256 18cbf99ea8a51c57303d5e525af26432f966062fd88777c36428362919bbe3e2), checks the crossed rectangle and line, absence of the third-state rectangle, isolated-BB rectangle, alien jump, both first-jump bounds, negative-offset exclusion, and final 3-adic/5-divisibility contradiction. Strict local Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: nine named declarations PASS using only propext and Quot.sound. The graph/filtration/partial Fourier bridges and the deduction from the previously proved coatom lemmas are handwritten, not fully Lean formalized. An exploratory necessary-condition mask relaxation motivated the four-corner argument, but no output of that computation is needed for this proof.

Next: the d5 M3 residual includes the small products pq=15 or21, disjoint private-size pattern (1,2,2), and possibly covers with fewer singleton privates; larger depths, M2/d5 and C3 remain separate obligations. The original Liu conjecture has not been resolved. Independent review and external novelty assessment are outstanding.

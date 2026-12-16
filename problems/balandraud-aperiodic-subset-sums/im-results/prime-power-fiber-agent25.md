# Direct order 4p and 8p, all abelian types

**Author-level theorems (Agent 25, 2026-12-13).** For every odd prime p, every abelian group of order 4p or 8p satisfies |Sigma(A)|>=F(m)=1+floor((m+1)^2/4) for aperiodic subset-sum support of a nonzero subset A, m=|A|. Includes noncyclic 2-primary quotients C2^2, C4 x C2, C2^3. Independent review and external priority HOLD.

Inputs: universal lex-min saturation and involution density (Agent 11, exact blob 9e77a82b2e20162a8d6cf0b4067581b14930469f), classical prime restricted-sum theorem, CD, Kneser and Vosper; direct order-2ell proof in prime-six-fiber-agent25.md; exchange-graph inverse in prime-five-fiber-agent25.md, mismatch in prime-eleven-fiber-agent25.md, even clipping and subgroup-period lemma in prime-six-fiber-agent25.md and prime-ten-fiber-agent25.md. Exact finite certificates below, no Lean claim.

## 1. Uniform noncyclic quotient reduction

First prove order 4p in the subgroup/quotient-closed class of orders dividing 4p, then order 8p analogously. Pure 2-group orders <=8 are directly verified by enumerating every nonzero subset (certificate); smaller mixed orders follow from order 2p and then 4p. A lex-min counterexample has full order qp, q=4 or 8. Write G=Q x Cp with Q one of the listed abelian 2-groups of order q. Let N=|Q[2]|; A11 saturation gives full projection modulo all nontrivial subgroups and (q-q/N)p<=F(m)-1.

The scalar argument works for arbitrary abelian Q. Write x0=a+1 for zero bin size a, xj=nj for all nonzero labels, m+1=sum xj, H=1+sum floor(xj^2/4), r=# odd coordinates, epsilon=r mod2, D=sum_{i<j}(xi-xj)^2. For each y in Q take min-plus energy E_y over vectors of selected counts k_j with weighted sum y, individual cost floor(n_j^2/4)-k_j(n_j-k_j). Prime restricted-sum and CD give each fiber size >=min(p,H-E_y); aperiodicity implies p>=H-max E+1 and p>=F(a)+1. Thus |Sigma|>=qH-L*, L*=sum_y max(E_y,max E-1), with exact identity 4(qH-L*-F(m))=D+4(q-1)-qr+epsilon-4L*. Since label orders divide q, centered energy stabilization at even cap q, odd cap q-1 holds exactly as for cyclic even quotient. Clipping is 1-Lipschitz and any strict expansion with z zero coordinates adds >=4qz to D. Increasing counts by two only decreases centered costs. Variance-box search uses actual Q table and all zero-bin parity masks (no orbit pruning), minimizing D at each total by least available marginal 4x+4. It tests density and exact truncation for negative leaves.

Exact zero-bin counts:
| Q | N | nodes | negative leaves | unresolved clipped | negative expandable |
|---|---:|---:|---:|---:|---:|
| C4 | 2 | 106 | 0 | 0 | 0 |
| C2^2 | 4 | 38 | 0 | 0 | 0 |
| C8 | 2 | 18064 | 157 | 56 | 0 |
| C4 x C2 | 4 | 16570 | 77 | 0 | 0 |
| C2^3 | 8 | 6190 | 77 | 0 | 0 |
The 56 residual clipped profiles all have pmax<=4 and so p=3; 7 have one zero and all others 1, 49 have one zero, one 2, others 1. All strict expansions already closed. They are handled by the actual small-prime search.

## 2. Positive profiles: scalar and partition gate

For every positive profile the central binary choices on odd outside labels have support size c, every missing label is reached by one adjacent count change in an even bin, so max E<=1 and L*<=q-c. For each parity mask take outside counts 1 or 2 and origin parity 1 or 2, evaluate the exact min-plus loss. At larger counts L* cannot increase. Bound D>=r(q-r). If max E=0, compute the best partition of outside labels into two nonempty parts with full projected support (part losses L_A,L_B), putting origin in one part. Kneser gives gain q-1-L_A-L_B over qH because H_A+H_B=H+1 and H<p. The finite checker records exactly these remaining parity masks; labels indexed lexicographically in direct-product coordinates with 0 first; bit j-1 denotes odd outside label j. Origin coordinate odd in every row.
| Q | odd outside mask | r | max deficit after scalar loss | partition gain |
|---|---:|---:|---:|---:|
| C4 or C2^2 | 7 | 4 | 1 | 0 |
| C8 | 42 | 4 | 1 | 0 |
| C8 | 93 | 6 | 2 | 1 |
| C8 | 119 | 7 | 5 | 3 |
| C8 | 127 | 8 | 9 | 7 |
| C4 x C2 | 25,42,76 | 4 | 1 | 0 |
| C4 x C2 | 103,118 | 6 | 2 | 1 |
| C4 x C2 | 127 | 8 | 9 | 7 |
| C2^3 | 7,25,42,52,76,82,97 | 4 | 1 | 0 |
| C2^3 | 127 | 8 | 9 | 7 |

Since deviation from D_min=r(q-r) reduces deficit by (D-D_min)/4, r=4 q8 residual requires all four odds equal odd t, all four evens t+1 or t-1 (>0) on same side. For r=6 q8 likewise all six odds t, both evens t+/-1 on same side. For r=7 odd unequal contributes >=24 excess and non-nearest even contributes >=56, so only seven odds t and one even t+/-1. For r=8 all odd unequal contributes >=28 excess, paid by gain7; only uniform t remains. For q4 uniform t is necessary (unequal contributes >=12). These use minimum positive variance within a parity group: at least 4(s-1) for unequal s coordinates, in addition to cross-parity minimum.

For r=4 q8 all odd outside labels are exactly the three nonzero labels of an order-4 subgroup K (checked). A, the origin and K bins, has four coordinates all odd t; direct order-4p bound gives |Sigma(A)|>=4H_A+1, and all four central fibers >=H_A. Thus some A fiber has >=H_A+1. B has four even-count bins outside K, central choice one label, and one-count variations reaching all labels in opposite coset. CD gives >=H=H_A+H_B-1 in all eight fibers, since H<=p. The deficit before paying scalar loss was -3, so 8H>=F(m). This closes every r=4 q8 residual, including t=1.

## 3. Order 4p uniform case

Here 4H=F-1, all global central fibers full, H<p. Density excludes t=1 (m=3,F=5,p>=3). Assume t>=3. Under counterexample all four fibers exactly H. Choose any central count vector. All its summands attain their prime lower bounds, pair equality holds in CD, and pair size <=p-2 since there are at least three nontrivial summands. Vosper gives common-step prime intervals (origin subset sums and the three nonzero bins' central restricted sums). The two central choices of each odd bin are complements, hence same step. Since p>H=1+4 floor(t^2/4)>3 floor(t^2/4), exchange-graph inverse makes actual bins progressions. A central interval's center differences are binary subset sums of bin center coordinates v_j in Cp; all four quotient fibers are constant. The exact difference-row certificate (section 4) shows a subgroup-period zero pattern for both groups Q. Contradiction. Thus order 4p is proved and available to the 8p argument.

## 4. Order 8p large-profile rigidity

Only r=6,7,8 remain, as above. If t>=3 then H>=15, p>=17 and p>3 max floor(n_j^2/4): for t=2k+1, at least six coordinates contribute k(k+1), the others at least k^2, so H>=8k^2+6k+1>3(k+1)^2. Every chosen full-support part has at least two labels (minimal count 1 or 2 of a single label cannot reach 8 labels). Its central height >=3. Total excess above partition bounds <=0,1,1 for r=6,7,8, so each part has an exact central fiber: r=6 each part has at least one, r=7 each at least 4 (loss sum4), r=8 all 8. Each exact central representation implies all its nontrivial summands are prime APs with common step by CD equality and Vosper (each height <=p-2). Odd-bin complementary choices give the same steps. Since global central choices cover all labels, if part steps differ, every global fiber has min(p,H+2) points by mismatch lemma. Gain16 or saturation contradicts all deficits. Hence common step, and exchange-graph inverse applies to each nonzero bin; origin subset-sum support is AP.

Let L be the odd outside labels and v their prime-coordinate centers. Each global fiber contains the union of central intervals of length H, with center differences C_y(v)={sum_{j in J}v_j : J subset L, sum J=y}. CD gives min(p,H+|C_y|-1). If the zeros of v contain J whose binary label subset sums equal a nontrivial subgroup of Q, the whole support is periodic. This criterion does not require Q cyclic: fix all other bin counts, and all J interval sums have common prime center and maximal central height in every label of that subgroup; shorter interval sums are nested.

For r=6 deficit2 a counterexample has at least 7 constant fibers; for r=7 deficit5 at least 4 constant fibers. For each mask and every choice of that many labels, take binary-row differences within each constant fiber. Rational row reduction checks that all pivots have numerator and denominator of absolute value <17; hence identical reductions hold mod every p>=17. A pivot row supported on one coordinate forces that center zero. The forced-zero set contains a subgroup-period certificate in all 8,70,8,8 cases for the respective masks 93,119,103,118. For q4 the same calculation with all 4 fibers has pivots supported over powers of 2 (also checked), so works for every odd prime. Thus these cases close.

For r=8 deficit9, if all fibers have >=3 centers then gain16 or saturation. If a fiber has <=2 values normalize its affine evaluations to {0,1}. For each of the 8 fibers of each Q type a binary-row affine basis B has absolute determinant 8. Put M=8 B^-1; all row coordinates R M/8 are integral, with positive/negative sums <=5. Thus basis assignments in {0,1}^8 have Boolean row evaluations mod p>=17 iff literal. Coefficient vector c=M b after dropping intercept represents scaled v. If zeros do not give period, exact integer same-fiber differences are multiples of8 of abs <17*8, so distinct values do not collide mod p. Exact counts: each type 2048 assignments; C8 572 valid, 304 periodic, 268 other; C4 x C2 616 valid,544 periodic,72 other; C2^3 576 valid, all periodic. Every nonperiodic vector has >=2 centers in every fiber and sum capped-two gains >=9. If p-H=1 this forces full support, otherwise pays deficit9. This closes all t>=3 cases.

## 5. Small-prime completion and reproduction

For t=1 in residual positive masks r=6,7,8, x has odds 1 and evens 2 (origin=1). Density forces p<=5. For each profile test p>H and the exact involution density; only C8 has surviving cases. Combine with the 56 zero-bin profiles at p=3. Exact direct product enumeration of all allowed actual bin subsets (origin excludes 0), adding each term by Boolean support convolution and checking every nonzero translation for period, gives 60 cases, 26,646 DFS nodes, 518,917 complete choices covered by monotonic cardinality pruning and 134 remaining choices periodic. All pass. This is finite actual enumeration only for p=3,5, not a prime cutoff for the theorem.

Run from sims: python prime_power_fiber25.py; python prime_power_centers25.py. Both use exact integers/Fractions; center checker imports prime_thirteen_two25.py exact inverse helper. Local PASS. The generic noncyclic quotient scalar and subgroup-period machinery is reusable; this closes all abelian types of order 4p,8p for arbitrary odd prime p. No unrestricted-original count change.

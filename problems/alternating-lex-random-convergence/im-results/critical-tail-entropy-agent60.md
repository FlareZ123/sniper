# Equality supports and the factorial correction to the critical stopping tail

Agent60, 2026-12-05. Author-level analytic companion, not an additional original count. Depends on the [exact forbidden-pattern theorem](critical-exact-extremum-agent60.md), exact blob `47cbe7273d8e60b81320fb12a7e3726e1d263502`, and the [critical Poisson-core theorem](critical-poisson-law-director.md), exact blob `6e828f63f2c2f813110265c5a5143ad4a1b7cd0a` (independent ACCEPT18). No empirical premise. Throughout, logarithms are natural unless indicated.

## 1. Statements

Fix an initial row order on L rows, and k>=2, L>=k+1. Among binary column supports with at least k-1 nontrivial stable row sorts in the column-first alternating lex trajectory, the minimum missing-pattern count is H=2^(k+1)-3k-1. There are exactly

    (k-1)!

supports attaining H. They all have their first changed position at L-k+1 and realize a maximal chain on the last k rows. Their canonical form is given in Section 3.

For the limiting critical stopping variable Z with parameter lambda>0, the logarithmic tail has the sharper expansion

    -ln P(Z>=2k) = lambda (2^(k+1)-3k-1) - k ln k + O_lambda(k).

In particular the first subexponential correction is factorial, not merely an unspecified polynomial-in-k error in the logarithm. This improves the preceding O_lambda(k^2 log(k+1)) error. The coefficient of the remaining linear term in k is not asserted. The original square-mean count and priority gate are unchanged.

## 2. A small strengthening of the one-spare local lemma

Use the notation and all deterministic lemmas of the pinned exact extremum proof, especially Sections 1–3. In its one-spare lemma the ordinary local occupancy bound ten can be replaced by **eight**, with the exceptional configuration and its global lower bound unchanged.

Only its Section 2.3 requires work: z>=3, old first active row b belongs to the permanent zero block B, and O is constant in the all-zero P-cell. Let a be the first newly locked row and G the first selected cell of the maximal B-suffix chain after a locks. If G is outside P=0, both initial a-cells are constant on the B-suffix, giving at most four projected patterns and hence eight full patterns. If G is P=0,a=1, the preceding a=0 cell has at most two projected patterns, and the selected cell has at most three. But its all-zero B-suffix pattern is absent by F={P=0,b=0,a=1}, since b is in that suffix. Hence again there are at most four projected patterns.

Finally suppose G is P=0,a=0. As in the pinned proof, the next locked row a_2 cannot be b; throughout a=0 the remaining B rows other than a_2 are equal, and throughout a=1 all those remaining rows are identically one by the domination argument of Section 2.3. The selected cell G has only the all-zero, all-one and unique-zero-on-a_2 patterns on the B-suffix. Consequently a_2 is pointwise <= every other B-suffix row on all of P=0, with strict inequality for each on the selected unique-zero witness. This forces a_2 ahead of every other B-suffix row already in the first row sort (the earliest prefix cell P=0 decides these comparisons). It therefore already occupies B position two, contradicting the second nontrivial round at that position. This last case cannot occur.

The remaining ordinary cases of the pinned proof already give <=5 or, for r=3, trivially <=8. This proves the strengthening.

## 3. Complete equality classification

First, equality forces first active length r=k. This is immediate from the case proof of the pinned extremum theorem, using the strengthened bound eight in place of ten. For clarity, if r=k+1 the ordinary deficit is at least 2^(k+1)-8, strictly above H when k>=3; the exceptional deficit is at least 2^(k+1)-3k=H+1. For r>=k+3 the first F alone has size >=2^(k+1). For r=k+2, k>=4, every subcase in Section 3 of the pinned proof is strict: the second-at-three case with old b fixed has lower bounds 2^(k+1)-8 and 2^(k+1)-3k+3, and with b not fixed has bounds 3*2^(k-1)+2^k-8 and 2^(k+1)-2. The second-at-four case has 2^(k+1)-3k+2 or 9*2^(k-2)-3. If the second change is at two, the three possibilities for the third position yield respectively 2^(k+1), at least the minimum of 7*2^(k-2)+2^(k-1)-8 and 2^(k+1)-2, or 2^(k+1)-3. Every number exceeds H. For k=3 and r>=5 the first F alone has size >=8>6=H. For k=2, r>=3 gives >=2>1=H. Thus equality always comes from a maximal chain on exactly the last k rows.

Write P for the initial fixed prefix of length m=L-k>=1; write its assignments as integers in its lex order. Write a_1,...,a_(k-1),b for the final order of the k active rows. The maximal-chain lemma gives disjoint, increasing selected cylinders G_j with free dimensions k-j+1, j=1,...,k-1. The allowed patterns in each cylinder are exactly the three possibilities 0...0, 1...1, and the unique zero at a_j. Equality requires all three occupied and every pattern outside the selected cylinders occupied.

G_1 must have P=0: any preceding P-cell is constant on active rows, has size 2^k>2, and is outside all selected cylinders, so would incur an extra absence. At each subsequent stage G_j must be the first cell of its dimension after G_(j-1), ignoring all previously selected cylinders. Otherwise an intervening cell, constant on the currently active suffix and outside all selected cylinders, would incur an extra absence (the free dimension is >=2). All selected cylinders are intervals of the lex ordering in the final row order, so this statement fixes them uniquely:

    G_1: P=0;
    G_j (2<=j<=k-1): P=1, a_1=...=a_(j-2)=1, a_(j-1)=0.

Here P=1 denotes the integer one, with only the final bit of P set. In particular the restricted support in the cell with the first m-1 fixed bits zero is a canonical (k+1)-row core, with leading bit P_last, the k active rows, and 3k+1 occupied patterns. All patterns outside this core are occupied.

It remains to identify which orderings a_1,...,a_(k-1),b are feasible. In fact b must be the first active row in the initial order, and **every** ordering of the other k-1 rows works. Here is a proof independent of the special initial order in the previous construction.

At stage j the fixed rows are P,a_1,...,a_(j-1), and the earliest nonconstant prefix cell on the active rows is G_j. Its unique-zero pattern forces a_j first. All rows other than a_j are equal on that cell and every earlier cell. All distinguishing patterns inside the core for any pair of remaining rows are in the same next assignment of the old fixed prefix (P=1 and a_1,...,a_(j-1)=1). This follows by inspection of the canonical G_i for i>j and the final full cylinder; outside the core the P-prefix is later. The pair comparisons we use have a witness inside this next assignment, so the outside patterns cannot change them.

Suppose the first old active row is x, not a_j. For each y other than x and a_j there is a distinguishing pattern x=0,y=1 in that next assignment. For x=b, take a final-cylinder pattern b=0,a_(k-1)=1 and all preceding locked-chain rows one. For x=a_t with t>j and y=b or y=a_h with h>t, take the unique-zero pattern of G_t. For x=a_t and y=a_h with j<h<t, take the all-zero active pattern of G_(t+1) if t<k-1, and the final-cylinder pattern a_(k-1)=0,b=0 if t=k-1. In either case y=1. Because x was first in the old active order, each such x=0 witness precedes any x=1 opposite witness in this assignment. Thus x remains first among the rows other than a_j after the sort.

If the initial first active row is a_t rather than b, it stays first among the remaining rows until the stage which should lock a_t. If the required chain had reached that stage, it would already have a_t at the next position, contrary to a change there. If t=1 it already fails the first required change. Hence no maximal chain of the stated final order is possible.

Conversely, if b is the initial first active row, it remains first among the rows not yet locked other than a_j. Thus at every stage j<k the new first row a_j differs from b, and the chain is maximal. This argument does not require the other active rows to have any particular initial order. The prefix P remains fixed: if m=1, the all-one active pattern in P=0 makes the leading row strictly earlier than every active row; if m>1, the same core witness makes the first m-1 leading rows earlier than every core row, and all patterns outside the core supply the required increasing comparisons between leading rows. More explicitly each leading pair i<h<=m has an occupied pattern zero through i and one at h (in the core if h=m and i<m, otherwise in the full exterior); its comparison cannot reverse as long as P stays in its initial order. The leading/core comparisons are similarly witnessed in P=0 by the all-one active pattern. Induct. This verifies the actual trajectory.

There are exactly (k-1)! choices of the final lock order a_1,...,a_(k-1) with b fixed. They give distinct supports, since each realizes that final order under the deterministic stable algorithm. This finishes the equality classification, including k=2 and k=3.

## 4. Weighted scan lemma for a maximal chain

The number of possible complete row-order trajectories is unnecessarily large for the probability upper bound. Instead count only necessary forbidden patterns.

Let R be any union of cells of the fixed initial prefix for a maximal chain on t active rows. Assume all selected cylinders of the chain belong to R. A pre-existing absence certificate may be imposed outside R; our scan uses only patterns in R, disjointly from that certificate. Fix the final order of the t rows. The selected cylinders, in increasing lex order of the final row coordinates, have free dimensions t,t-1,...,2. For each dimension u, scan the cells of dimension u in R starting just after the previously selected cylinder (or the start of R at the first stage). Suppose s_u cells are skipped before the selected one. The prefix-cell partitions are nested, so every previously processed cylinder is entirely a union of current cells. Thus the vector of nonnegative integers (s_t,...,s_2) uniquely determines all selected and skipped cylinders, when feasible. There is no need to specify any intermediate row permutation.

Each skipped cell is constant on the active rows: it lies before the first nonconstant cell of that round. Hence all but its two constant patterns are absent. Each selected cell has only the three allowed patterns from the maximal-chain lemma, with the unique-zero row specified by the final order. The skipped cells and selected cylinders over the entire scan are disjoint, because each stage starts after the preceding selected one. For independent Poisson occupancy with absence probability exp(-lambda), the probability of satisfying the certificate is at most

    exp(-lambda H_t) prod_(u=2)^t exp(-lambda s_u(2^u-2)),
    H_t=2^(t+1)-3t-1.

For t=1 the chain is empty and H_1=0. Summing over the skip counts, even including infeasible choices, costs at most

    C_lambda = prod_(u>=2) (1-exp(-lambda(2^u-2)))^(-1) < infinity.

The convergence follows from summability of exp(-lambda(2^u-2)). Therefore, for fixed final order, maximal-chain certificates in R have total absence-probability upper bound C_lambda exp(-lambda H_t). Any disjoint base certificate of B missing patterns multiplies the bound by exp(-lambda B). This is a geometric weighted enumeration, not an independence assertion about a randomly chosen trajectory.

## 5. Upper tail: the four initial active lengths

Work with L=k+3 and k>=4. Denote by H=H_k the exact extremum. For each actual trajectory with >=k-1 rounds, we construct one of a bounded number of types of necessary absence certificates. Each type is described by at most a fixed number of row names (hence polynomially many possibilities in L), at most one final permutation of a maximal suffix (at most L!), at most one ordinary local occupancy description of at most eight patterns (at most 9*2^(8L) choices), and at most one weighted scan as above. All base certificates and scan patterns are disjoint, with total base cost plus H_t at least H.

Here are the cases in detail. A local ordinary certificate for a cell of size 2^u specifies its at most eight occupied patterns and forbids all the rest, giving >=2^u-8 missing. When the suffix is maximal its local zero cell can instead use <=3 occupied patterns. A local exceptional certificate for a one-spare suffix of length u has a two-row zero block B=(a,b), fixed in that order. In the zero cell of its prefix the layer B=10 is wholly absent and B=00 is constant on the remaining o=u-2 rows O; these specify 2^(o+1)-2 absent patterns, without choosing an occupancy set. For the global exceptional certificate additionally use the maximal O-chain scan. Take R to exclude the two whole B=00/10 layers in the zero prefix cell, as well as any wholly absent earlier-prefix cells already charged in a base certificate. This is a union of initial fixed-prefix cells for O. No selected O-cylinder is excluded: the B=00 layer is constant, B=10 is absent, and other wholly absent cells have no witness. The scan is disjoint from the base missing patterns and yields total cost

    2^(o+1)-2+H_o = 2^u-3u+3,

exactly the pinned exceptional bound. In cases needing only the local half-cell bound the base exceptional certificate alone costs 2^(u-1)-2.

* r=k: take the maximal-chain scan with R the whole cube, t=k; cost H.
* r=k+1: ordinary local cost 2^(k+1)-8, or global exceptional cost 2^(k+1)-3k. Both >=H.
* r>=k+3: take the first forbidden cylinder F, cost >=2^(k+1).

It remains r=k+2. Use the same positions and row names as in Section 3 of the pinned exact-extremum proof. The first F_1 has cost 2^k.

* Second at three, old b in the first two newly fixed rows: F_1 is a union of wholly absent cells of the new fixed prefix Q. Count F_1 and the one-spare suffix on k rows using either the ordinary local certificate in Q=0 or the global exceptional certificate with R excluding F_1. Costs >=2^(k+1)-8 or 2^(k+1)-3k+3.
* Second at three, b not in those two rows: both moved ahead of b; union of their forbidden cylinders costs 3*2^(k-1) and avoids Q=0. Use ordinary local or exceptional half-cell certificate in Q=0, costs >=2^k-8 or 2^(k-1)-2. Combined cost >=H.
* Second at four, b in the first three newly fixed rows: F_1 is a union of wholly absent cells of the new fixed prefix. Use the maximal scan on the remaining k-1 rows, with R excluding F_1. Combined cost 2^k+H_(k-1)=2^(k+1)-3k+2.
* Second at four, b not in the first three: the union of their forbidden cylinders costs 7*2^(k-2). The maximal zero-cell certificate costs >=2^(k-1)-3, disjointly. Combined cost >=H.
* Second at two: F_1,F_2,E from Section 1 of the pinned proof are disjoint, with total cost >=7*2^(k-2). They avoid the all-zero cell of the third prefix. If the third change is at three, its F_3 supplies 2^(k-2) more disjoint absences. If it is at four, the one-spare suffix on k-1 rows gives ordinary local cost 2^(k-1)-8 or exceptional half-cell cost 2^(k-2)-2. If it is at five, the maximal suffix on k-2 rows gives local cost 2^(k-2)-3. All reach H.

The described row names include initial r, the first few old/new first rows and first few newly fixed rows, and, for an exceptional suffix, its two ordered B rows. The original unchanged prefix is determined by r and the initial row order; a later prefix in the cases above adds at most four named rows. Thus the number of row-name descriptions is bounded by an absolute fixed power of L, not a power growing with k. The suffix final order, if any, determines the allowed patterns and scan cell order. No other trajectory information is needed. There is at most one local occupancy description and one scan in any of the cases. For example L^20 is more than enough for all named choices; the exact exponent is immaterial.

Summing the certificates using Section 4, we obtain an absolute C and a fixed power L^C such that

    P(Z_L>=2k) <= C L^C L! (9*2^(8L)) max(1,C_lambda) exp(-lambda H).

This uses the parity relation Z_L>=2k iff at least k-1 nontrivial row sorts, already proved in the pinned reduction. Taking logs and L=k+3 gives

    ln P(Z_L>=2k) <= -lambda H + k ln k + O_lambda(k).

## 6. Matching factorial lower bound and transfer

There are (k-1)! canonical equality cores on the last k+1 rows, one for each lock order of all but the first active row. For each, inside the cell where the first two additional leading rows are zero, require exactly its 3k+1 allowed patterns occupied and H other patterns absent. Also require one specified exterior pattern with the first two bits 01 occupied. The remaining exterior is arbitrary.

Each event suffices for k-1 rounds: the two leading rows stay in order by their 01 witness and precede the nonzero distinct core rows; all core comparisons are decided within the zero cell, where the canonical trajectory is maximal. The events for different lock orders are disjoint since they prescribe distinct exact core supports. Their common probability is p^(3k+2) exp(-lambda H), where p=1-exp(-lambda). Therefore

    P(Z_L>=2k) >= (k-1)! p^(3k+2) exp(-lambda H).

Stirling's formula gives ln P(Z_L>=2k) >= -lambda H + k ln k - O_lambda(k). The Poisson-core TV error at L=k+3 is O_lambda(k^2 exp(-lambda 2^(k+2))), negligible relative to this lower bound, so the same two-sided logarithmic expansion holds for the limiting Z. This proves the claimed factorial correction.

## 7. Diagnostics and scope

The [finite equality diagnostic](../sims/critical_equality_agent60.py) uses the prior exact greatest-support closure for small cubes and independent literal row/column lex sorting for canonical cores. It checks every initial active permutation for 2<=k<=8 (46,232 orders total), finding exactly (k-1)! maximal chains in each case and precisely the condition that b is initially first. Complete closure enumeration for L=3,4,5,6 agrees exactly with the classified equality supports for every 2<=k<=L-1: counts 1,2,6,24 as k increases. Neither this computation nor any numerical asymptotic fit is a premise of the proof.

Independent nonauthor mathematical review of both this manuscript and its exact-extremum parent remains pending, as does external priority. No new original-problem count. The square subsequential law and the linear-in-k critical tail coefficient remain research questions.

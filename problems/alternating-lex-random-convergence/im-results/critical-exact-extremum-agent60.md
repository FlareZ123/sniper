# Exact forbidden-pattern minimum for long alternating-lex trajectories

Agent60, 2026-12-05, independent research, draw 3. Author-level analytic companion, not a new count for the original square-mean question. This strengthens the prior [forbidden-pattern reduction](critical-forbidden-pattern-agent60.md) (blob 42da021597eb5284639bb587872ae634106af453) and [sharp critical-tail proof](critical-sharp-tail-agent60.md) (blob 04bc633085ce4e9d165c754ef61c8dc23f26b1ed). The Director's [critical Poisson-core theorem](critical-poisson-law-director.md), exact 6e828f63f2c2f813110265c5a5143ad4a1b7cd0a, independently ACCEPT18, is used only for the probabilistic transfer. The deterministic theorem below is independent of it.

## Theorems

For any integers k>=2 and L>=k+1, the minimum number of absent binary column patterns in a support on L rows that makes at least k-1 nontrivial stable row sorts in the column-first alternating lex trajectory is exactly

    A(k,L) = 2^(k+1)-3k-1.                                    (1)

Thus the previously unresolved integer A_k=A(k,k+3) is determined for every k. In the critical law Z of the Director, for fixed lambda>0,

    -ln Pr(Z>=2k) = lambda (2^(k+1)-3k-1)
                        + O_lambda(k^2 log(k+1)).              (2)

The lower-probability side has only O_lambda(k) error. In particular (2) replaces the earlier exponential remainder O_lambda(2^(2k/3)) by a polynomial one. A separate exact greatest-support algorithm below computes the minimal absent-pattern set of any prescribed row-order trajectory; it is not a premise of (1). This result does not determine the square subsequential laws, mean-cluster endpoints, external priority or the original square-mean status.

## 1. Deterministic preliminaries

A support S is a subset of {0,1}^L; repeated columns have no effect on row comparisons after column sorting. A round consists of a full increasing column sort in the old row order, then stable increasing row sort. A nontrivial round changes the row order. Write P for the common prefix before the first changed position, r for the number of active rows after P, b for the old first active row, a for the new first active row. We use row names, not coordinate positions, in pattern constraints. A P-cell fixes an assignment of all prefix bits, and P=0 is the all-zero cell. Lexicographic order of prefix cells follows the specified row order.

The prefix-lock argument: for any two rows after a locked prefix, the earliest prefix assignment containing a distinguishing column determines their comparison. If a has just moved first after P, then for every later row x this earliest assignment contains a=0,x=1 (unless the rows tie). At the next column sort a is before x, so a=0 wins at that assignment; ties retain their relative order by stability. The same argument for each unchanged prefix row, successively, locks all positions through a permanently. Thus earliest-change positions strictly increase and are at most L-1.

In particular the cylinder

    F={P=0,b=0,a=1}                                         (3)

is absent: b was first after P in the old order, so any occupied column in this cylinder would force b before a. More generally (3) holds with any row moved ahead of b in place of a. For successive rounds the corresponding F cylinders are disjoint, since the earlier newly locked row is one in its F and zero in later F.

For two consecutive earliest-change positions, let the old/new first rows of the second round be c,d, so the first new order starts P,a,c and the second starts P,a,d. There is also an absent cylinder E of size at least 2^(r-4) disjoint from both F cylinders, and from every later zero-prefix cell (which fixes both a and d to zero):
* c=b: F_1 and F_2 forbid P=0,b=0,d=1, regardless of a; the first sort puts b before d, so P=0,b=1,d=0 is also absent. Take E={P=0,a=1,b=1,d=0}.
* c differs from b, d differs from b: the first sort puts c ahead of b; take E={P=0,a=0,b=0,c=1,d=1}, absent by (3) for c.
* c differs from b, d=b: the first sort forbids P=0,b=0,c=1; the second puts b ahead of c, hence P=0,b=1,c=0 is absent too. Take E={P=0,a=1,b=1,c=0}.
In the first and third cases E has a=1,b=1; in the second it has a=0,c=1,d=1. These verify the claimed disjointness. Earlier F cylinders are avoided by P=0.

### Permanent splits and maximal chains

A trajectory is maximal on r active rows if r-1 nontrivial rounds remain. At a maximal round take G to be the first prefix cell containing a nonconstant active pattern and v its first nonconstant pattern in the old column order. The zero/one split of v is permanent after the row sort: no nonconstant occupied pattern in G has support properly contained in support(v), since that would precede v in every lex order; all other nonconstant patterns have a one on some zero row of v, hence follow v whenever the split is respected. Earlier cells are constant on the active rows. The last zero position of the split cannot be a subsequent earliest change. Maximality therefore forces v to have a unique zero, on the newly locked row a. Every occupied pattern in G with a=0 is constant on the other rows by minimal support. If the a=1 part had a nonconstant pattern on those other rows, its first such pattern in the old order would split them already in this row sort; after a locks it remains inclusion-minimal in that cell, so would create another permanent boundary and a forbidden earliest change. Thus all other active rows are equal throughout G. Of the four possible patterns with this property, the pattern a=1 and others all zero is absent (it would precede v because b was the old first active row). Consequently G retains at most three active patterns, including the unique-zero witness.

Apply this at every round of a maximal chain, with free dimensions r,r-1,...,2. The selected cylinders are disjoint and in increasing prefix-cell order in the final row order: preceding groups are constant on the then-active rows, and further refinement cannot create a distinction; the selected group itself is constant on the surviving suffix. Each selected cylinder retains at most three patterns. In total at least

    sum_{t=2}^r (2^t-3) = 2^(r+1)-3r-1                    (4)

are absent. A maximal chain also has at most three occupied patterns in the all-zero prefix cell (at most two if that cell precedes the first selected one).

Projection convention: if a contiguous active block B follows a fixed prefix and precedes all trailing rows, project patterns onto the prefix and B. Lex order projects in the same order, up to repeats of identical projected columns, because deleted row coordinates trail the retained ones. Repeats do not affect comparisons. Thus stable comparisons inside B agree with this projected process, even if trailing rows simultaneously reorder. Any absent projected pattern is absent for every choice of deleted trailing bits.

## 2. New one-spare local theorem

Suppose at least r-2 rounds remain from a current first change on r active rows. For r>=3, either the all-zero P-cell contains at most ten occupied patterns, or the following exceptional configuration applies: the first permanent zero block B has size two and contains old first row b. In that case the P-cell contains at most 2^(r-1)+2 occupied patterns; moreover there are at least

    2^r-3r+3                                               (5)

absent patterns in the union of the P=0 cell and selected maximal-chain cylinders in other P-cells. The latter cylinders have occupied witnesses, so (5) may be counted disjointly from any collection of wholly absent P-cells other than P=0. For the ordinary case the lower bound is 2^r-10 entirely in P=0. The maximal r-1-round case is ordinary by Section 1.

Proof. Assume exactly r-2 rounds remain; for r=3 the P-cell has at most eight patterns anyway. If P=0 has no nonconstant pattern there are at most two. Otherwise its first nonconstant pattern v yields a permanent split into zero block B of size z>=1 and one block O of size o=r-z>=1. Let a be the new first active row. If z>=2 the unique skipped earliest-change position is the last B position, so after a locks the remaining z-1 B rows have a maximal chain of z-2 rounds, followed by a maximal O chain of o-1 rounds. All B-zero patterns in P=0 have O constant, by minimal support of v.

### 2.1. z>=2 and b in O

In the first sort every B row moves ahead of b. Hence (3) for every B row implies that b=0 forces B=0 in P=0, which forces O=0 as well. In P=0 every O row is therefore pointwise at most b. Let D be the O rows agreeing identically with b on this cell. A row outside D must precede every row of D, forever, because P=0 is the earliest prefix cell and exhibits strict pointwise domination. A proper nonempty D gives a further permanent boundary inside O, impossible for its maximal chain. Thus O is constant on every occupied P=0 pattern, and O=0 is possible only when B=0.

We now sharpen the earlier local-density argument. All nonconstant B patterns in P=0 have O=1, so their relative lex order in the first round is precisely their order under the inherited B order (all O coordinates agree). If no nonconstant B pattern occurs, there are at most three full patterns. Otherwise the first such pattern is inclusion-minimal in the projected B support of P=0. Its zero/one split is made by the first row sort and is permanent in B, since B is now contiguous and before O. A zero block of size at least two forbids one of the later maximal B changes; hence this pattern has unique zero on a. All a=0 projected patterns have the remaining B rows equal. If any a=1 projected pattern were nonconstant on the remaining B rows, its first such pattern in the inherited B order would already split that suffix in the first row sort (all a=0 patterns and earlier P-cells are constant there). Once a locks, its minimal support makes the split permanent, again impossible. Thus every projected B pattern in P=0 is constant off a: at most four choices. Only B=0 can have two O lifts; all others have O=1. This gives at most five full patterns.

### 2.2. z>=3 and b in B: constancy of O

We reproduce the essential old structural lemma to make the improved argument auditable. Suppose some P=0 layer fixing all B bits is nonconstant on O (if o=1 this is impossible automatically). In the last B round, the last two B rows x,y swap; the first z-2 B positions are unchanged. The earliest P,B layer containing a nonconstant O pattern must differ between the old and new B orders. Otherwise the first nonconstant O pattern in that layer in the old order would split O during this last B sort, and its inclusion-minimal support would make the split permanent once B is fixed. This contradicts the maximal O chain. The earliest common assignment K of P and the first z-2 B rows with any nonconstant O pattern must therefore allow both x,y=01 and x,y=10 with nonconstant O; neither 00 nor 11 can change the earliest layer when x,y swap. K lies in P=0.

In the projected maximal B chain after a locks, its last selected group G_final fixes P and the first z-2 B rows. K must be strictly later than G_final: if earlier, x=y on all occupied projected patterns; if equal, the old-favored opposite x,y orientation is absent because the round swaps them. Neither permits both orientations. Hence all z-2 selected projected B cylinders occur in P=0, precede K, and have volumes 2^(z-1),2^(z-2),...,4. Together with K of volume four these partition the B cube of P=0. Since the selected cylinders fix prefixes of the final B order and are in increasing order, their assignments must be

    a=0; a=1,a_2=0; ...; a=a_2=...=a_(z-3)=1,a_(z-2)=0;

and K fixes a=a_2=...=a_(z-2)=1, where a_j are the subsequently locked B rows before the final pair. (For z=3 the selected list is just a=0.)

Old b cannot be a_j for 3<=j<=z-2: the selected unique-zero witness there would have a=1,b=0 contrary to (3). Nor can b be a_2 when z>=4: the unique-zero witness in the first selected cylinder a=0 has b=0 and all other remaining B rows one; because b was originally first after P, these witnesses force b before every B row except a in the first sort. Then b already occupies B position two and cannot be the newly locked row at the next change. Thus b belongs to the final pair x,y. But K has a=1 and both orientations, one with b=0, again forbidden by (3). Contradiction. Thus O is constant throughout P=0.

### 2.3. z>=3 and b in B: new constant bound

Consider the first selected cylinder G of the maximal B chain after the first sort (on z-1 active B rows). If it is outside P=0, both P=0,a=0/1 cells are constant on the remaining B rows, giving at most four projected B patterns and hence eight full patterns (at most two O lifts per projected pattern).

If G is P=0,a=1, then the a=0 cell is constant on the remaining B rows and G has at most three projected patterns. This gives at most five projected, ten full patterns.

It remains G=P=0,a=0. Let a_2 be the newly locked B row of that round. The unique-zero witness shows that b cannot equal a_2: if so, b=0,c=1 occurs in P=0 for every other remaining B row c, forcing b before all such c in the first sort since old b was first after P. Then b would already be at B position two, contrary to a change there. Thus b is among the residual B rows after a_2 locks. Throughout P=0,a=0, these residual rows are equal, by the maximal-chain lemma. Throughout P=0,a=1, b=1 by (3).

Let D be the residual B rows identically one in P=0,a=1. It contains b. For x outside D and y in D, every P=0 column has x<=y, and some has x<y: in the a=0 cell they are equal, in the a=1 cell y=1. These pairwise comparisons force all rows outside D before all rows in D at the second sort and forever after (P=0 is the earliest cell and the comparison is strict there). A proper D would create a permanent boundary inside the residual B suffix, impossible because that suffix has every remaining earliest-change position. Hence D is the whole suffix. The a=1 cell has at most two projected B patterns (only a_2 may vary); the a=0 selected cell has at most three. With O constant this gives at most ten full patterns. This is the new domination argument that eliminates the previous exponential local-density loss.

### 2.4. z=2 and b in B (exceptional)

B consists of a,b in that order. In P=0, the B=00 layer has O constant and contains at most two full patterns; B=10 is wholly absent by (3). Only B=01 and B=11 can be nonconstant on O. This gives the local upper bound 2^(o+1)+2=2^(r-1)+2.

Once B is fixed, O has a maximal chain of o-1 rounds. Let d be the number of its selected cylinders in P=0, e=o-1-d the number outside. All d cylinders lie inside the two possibly nonconstant layers and are disjoint. Their combined volume is 2^(o+1)-2^(o-d+1)=2^(o+1)-2^(e+2); each retains at most three patterns. Hence the occupied count in P=0 is at most 3d+2^(e+2)+2. Outside P=0 the e selected cylinders contribute at least 2^(e+2)-4-3e absences (sum of their volumes minus three each). Adding these disjoint absences to those in P=0 gives

    2^r-(3d+2^(e+2)+2)+(2^(e+2)-4-3e)
       =2^r-3r+3.

Each selected outside cylinder fixes the entire P assignment and has an occupied witness, so cannot lie in a wholly absent P-cell. This proves (5), even when e=0 or o=1.

### 2.5. z=1

B={a}. The a=0 part of P=0 is constant on the suffix. If the a=1 part is also constant there are at most four patterns. Otherwise its first pattern nonconstant on the suffix, in the old order, splits the suffix into zero block C and one block O'. This split is made in the first sort, permanent after a locks, and consumes the unique skipped earliest-change position. Thus C and O' have maximal chains of c-1 and o'-1 rounds, respectively. Old b is identically one in the a=1 layer by (3), so b belongs to O'. As in 2.1, the O' rows identically one in this layer form a permanent terminal block inside O' unless all O' rows agree there; earlier a=0 patterns are constant on the suffix. Maximality forces all O' rows identically one in that layer.

Project onto P,a,C. After the first round this is a maximal chain on C, with P,a fixed. The P=0,a=0 cell is constant on C and P=0,a=1 is the only possibly nonconstant cell among the first two prefix assignments. If the latter is selected by the first C round it has at most three projected patterns; otherwise it is constant on C and has at most two. This also covers c=1. Each such projected pattern has a unique O' lift (all ones); the a=0 layer has at most two full patterns. Thus at most five full patterns lie in P=0. This completes the one-spare theorem.

## 3. Exact unrestricted minimum

Let the first active length be r. At least k-1 nontrivial rounds implies r>=k. Write H=2^(k+1)-3k-1. For k=2, (3) gives at least one absence, as required.

* r=k: maximal, so (4) gives H.
* r=k+1: the one-spare theorem gives at least 2^(k+1)-10 in the ordinary case, or 2^(k+1)-3(k+1)+3=2^(k+1)-3k in the exceptional case. Both are >=H for k>=3.
* r>=k+3: (3) alone gives >=2^(k+1).
* r=k+2: for k=3, (3) already gives 8>=H=6. Assume k>=4. Number the active positions from 1. The second earliest change is at 2,3, or 4, since there can be at most two skipped positions among the first r-1 positions. F_1 has size 2^k.

If the second change is at 3, its active length is k and it has at least k-2 rounds remaining. Let Q be its prefix (P plus the first two new active rows of the first sort, a and c). If old b is one of these two rows, F_1 is a union of wholly absent Q-cells, disjoint from Q=0. The one-spare theorem counts >=2^k-10 or >=2^k-3k+3 absences disjoint from F_1 (the selected outside cylinders have witnesses). Adding F_1 reaches H. If b is neither, both a,c moved ahead of b in the first sort, so the union of their two forbidden cylinders has size 3*2^(k-1) and avoids Q=0. In Q=0 the one-spare local bound gives >=2^k-10 or >=2^(k-1)-2 absences. Their sum with the union is >=H (ordinary: 2^(k-1)+3k+1>=10; exceptional: deficit only 2).

If the second change is at 4, the remaining k-1 active rows have a maximal chain. If old b is among the three new fixed rows, F_1 is a union of wholly absent cells for the new prefix and is disjoint from the selected maximal cylinders, each having an occupied witness. Add (4) for k-1 to F_1, obtaining 2^(k+1)-3k+2. Otherwise all three new prefix rows moved ahead of b in the first sort; the union of their forbidden cylinders has size 7*2^(k-2) and avoids the zero cell of the new prefix. That cell has at least 2^(k-1)-3 absences by maximality, more than enough.

If the second change is at 2, F_1,F_2,E are disjoint with total size >=7*2^(k-2). If the third change is at 3, F_3 contributes 2^(k-2) disjointly. If at 4, its active length k-1 has at least k-3 rounds; the one-spare local theorem gives at least 2^(k-1)-10 or 2^(k-2)-2 absent patterns in its zero-prefix cell, disjoint from F_1,F_2,E. Either is >=2^(k-2)-3k-1. If at 5, its k-2 active rows have a maximal chain, and the zero-prefix cell contributes >=2^(k-2)-3 disjoint absences. These exhaust possibilities, including trajectories with more than k-1 rounds. Thus H is a lower bound.

For equality use the explicit maximal-chain construction on k+1 rows from the pinned reduction, restated here. Initial order is P,b,a_1,a_(k-1),...,a_2, with P one leading row. Define G_1 by P=0 and G_j for 2<=j<=k-1 by P=1,a_1=...=a_(j-2)=1,a_(j-1)=0. Its k-j+1 free rows are b,a_j,...,a_(k-1). In each G_j retain all-zero, all-one and unique-zero-on-a_j active patterns; in the final cylinder P=1,a_1=...=a_(k-2)=1 retain all four patterns on b,a_(k-1). This leaves 3k+1 occupied columns, so exactly H absent.

P stays first by the all-one active pattern in P=0. At round j, G_j is the first nonconstant cell on the residual rows and its unique-zero pattern forces a_j first. Among the rest b stays first because old b precedes them and the final four-pattern cylinder supplies b=0,a_h=1 for every h>j in the first relevant remaining prefix group. For h>l>j, the all-zero active pattern of G_(h+1) (or the final cell b=a_(k-1)=0 when h=k-1) has b=0 and all earlier reverse-ordered residual rows through a_h zero, with a_l=1; it forces a_h before a_l. In round one the extra old position of a_1 immediately after b cannot defeat this witness: columns with P=1,b=0,a_1=0 are constant on the pair, as seen in G_2; thus every distinguishing b=0 column in that group has a_1=1. In later rounds a_j trails the pair in the old order. This proves the successive orders P,a_1,...,a_j,b,a_(k-1),...,a_(j+1) and k-1 nontrivial rounds. The k=2 construction is the same with no G_2. For L>k+1 insert leading rows and retain all patterns outside their all-zero cell; inside that cell use the construction. Leading rows remain first and sorted, because the core row vectors are nonzero and the full exterior supplies distinguishing columns for the leading rows. All core comparisons are decided within the all-zero leading cell, where core rows are distinct. No extra absent patterns. This proves (1).

## 4. Greatest-support closure for prescribed stable trajectories

For fixed old row order pi and desired adjacent comparison x before y in a proposed new order, list all distinguishing patterns in old column lex order. The comparison holds iff the first occupied pattern on that list has x=0,y=1, or none is occupied and x preceded y in pi (stable tie). Adjacent comparisons suffice to determine the exact new order, including stability within equal-row groups.

Fix any finite sequence of prescribed old/new orders and start with any allowed support U_0. Repeat the following rule over all prescribed adjacent comparisons: if the first currently present distinguishing pattern has the wrong orientation, delete it; if none is present and the prescribed stable tie is wrong, declare infeasibility. Stop when every comparison holds. Every feasible subset of U_0 is contained in the current support after each deletion, inductively: the wrong first pattern cannot be retained by any feasible subset, because every earlier distinguishing pattern is already absent from the current superset. A wrong forced tie is likewise infeasible for all subsets. The process terminates after at most 2^L deletions. If it does not declare infeasibility, the final support itself realizes all prescribed transitions and contains every other feasible support. It is the unique greatest feasible support, independent of deletion order. This is exact and polynomial in the explicitly listed pattern cube and trajectory size. It also permits complete enumeration of feasible trajectories by extending only the unlocked suffix, closing the accumulated comparisons at each node.

## 5. Critical probability and exact diagnostic

In the finite Poisson core on L=k+3 rows, each pattern independently occurs with probability p=1-exp(-lambda). The Director's even-time approximation Z_L has Z_L>=2k precisely when at least k-1 nontrivial row sorts occur, by the parity relation in the pinned reduction. There are at most (L!)^(k-1) row-order paths of the first k-1 nontrivial rounds. For each feasible prescribed path, every realizing support is contained in its unique greatest support. By (1) at least H patterns are absent from this greatest support. Thus

    Pr(Z_L>=2k) <= (L!)^(k-1) exp(-lambda H).

For a lower bound embed the k+1 row equality construction in the all-zero cell of two additional leading rows. Require its 3k+1 patterns occupied and its H missing patterns absent. Also require any one specified exterior pattern with leading bits 01 occupied; the remaining exterior is arbitrary. The two leading rows then remain sorted in their initial order (01 precedes 10) and precede every core row, whose vector is nonzero inside the all-zero leading cell. All distinct core comparisons are decided inside that cell, so the full k-1-round trajectory persists. Independence gives

    Pr(Z_L>=2k) >= p^(3k+2) exp(-lambda H).

The Director's TV error for L=k+3 is O_lambda((L^2+1)exp(-lambda 2^(k+2))), negligible relative to this lower bound, so the same logarithmic estimates hold for Z with o(1) additive error. This proves (2). The upper logarithmic loss is O(k^2 log k) rather than the previous O(k^3) certificate loss, and the lower logarithmic loss is O_lambda(k). The exact subleading probabilistic coefficient is not claimed.

The [exact closure diagnostic](../sims/critical_exact_agent60.py) uses independent literal lex sorting and bitset support closure. Complete local run through L=6: minima for nontrivial round counts 1,2,3,4 are 1,6,19,48 wherever L>=rounds+2; 27 feasible nonempty trajectory prefixes on L=4, 262 on L=5, 5562 on L=6. Exhaustively compared greatest supports with unions of literally realizing supports on L=2,3,4 (16+256+65536 supports). At L=6 all 5562 prescribed path prefixes were replayed literally, including 731 exceptional, 1060 ordinary, 639 maximal and 2456 constant zero-cell suffix checks. The analytic proof does not depend on these finite tests. L=7 was attempted but not completed in the timed local run, and is not claimed checked.

## Status

This is an author-level proof of the exact previously open combinatorial extremum in this research program, plus a sharper critical-tail estimate and exact trajectory algorithm. Independent nonauthor review and external priority remain pending. The original MO 513971 square-mean candidate remains priority HOLD as before, and there is no verified original-problem count increment. Further research: refine probabilistic entropy by counting near-extremal greatest supports or classify all equality supports; use the closure algorithm for exact small-order structure rather than repeating an unconstrained support census.

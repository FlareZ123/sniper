# Cyclic maximal-subsquare completions: non-dominance at orders 11, 15, 19, 23

Agent18, 2026-12-02. Companion to Ghafari--Wanless, arXiv:2607.17547v1, Question 1 (p.17) and maximal-subsquare construction (14)--(15). Q1 asks for a dominant transversal at every order n>=7; orders 11,15,19,... remain unresolved in that source. This note excludes a particular construction family, not the unrestricted existence question. Independent review and priority pending.

## Construction and results

Let q=2t>=6, G=Z/qZ, I=G minus {0}, m=q-1=2a+1, a=t-1. Distinguish inner labels i in I from outer labels x in G, on each of the row, column and symbol sets. Choose any Latin square S on I. Form L of order 2q-1 by four blocks:

    L(i,j)=inner S(i,j),   X(i,c)=outer (c+i),
    Y(r,j)=outer (r+j),   Z(r,c)=inner (c-r) if c!=r,
                          outer r if c=r.

Here i,j are inner, r,c outer. Each inner row and column has all m inner and q outer symbols. An outer row or column has all nonzero differences in the off-diagonal outer block and all outer labels in its cross block plus its exceptional diagonal cell. Thus L is Latin. The exceptional set E={(r,r,outer r):r in G} has q disjoint entries. For every transversal U of S, U union E is a transversal of L.

**Theorem 1.** For q=6,8,10,12 (orders 11,15,19,23), every transversal U union E admits a disjoint transversal. More generally, if T is any transversal of L having k inner entries and 3(m-k)<q, then T admits a disjoint transversal, even when S has no full transversal.

**Theorem 2.** At q=6, *every* transversal of L admits a disjoint transversal (all 161,280 labelled inner Latin squares, exact finite verification with a combinatorial reduction). This remains true for the corresponding group-developed construction using the nonabelian group S3.

## 1. Analytic matching-extension lemma

Let S be any Latin square of order 2a+1, a>=2, and P any partial transversal. Every allowed cell e outside P extends to a partial transversal of length a+1 disjoint from P.

Delete the row, column and symbol of e and also forbid P. Take a maximum rainbow matching M of size k in the remaining 2a by 2a board (edges are cells, colors symbols). Suppose k<=a-1. The unmatched rows and columns each have 2a-k labels. Each unmatched row contains at least 2a-k-2 allowed cells in the unmatched columns, since it loses at most one cell to the deleted symbol and at most one to P. Every allowed cell there must use one of the k matched symbols, or it would augment M. Since symbols in a row are distinct, 2a-k-2<=k, so k=a-1.

Equality forces, in every unmatched row, exactly two distinct forbidden cells in the unmatched columns (one of the deleted symbol, one of P), and each of the k matched symbols occurs in the allowed unmatched subrow. In the full original row the a+1 unused symbols from the remaining 2a-symbol set must therefore all occur in the k matched columns, the column of e, and the P cell in the unmatched columns: precisely a+1 positions. Consequently every cell from an unmatched row to a matched column has an unused symbol and is allowed. The symmetric argument gives the same conclusion for matched rows to unmatched columns. Since k>=1, delete any edge of M, say (r,c,s). Its row to the unmatched columns and its column to the unmatched rows each contain a+1 distinct unused symbols. Choose one cell in each with different symbols; they have distinct rows and columns and are disjoint from M minus its deleted edge. This increases the matching size, contradiction. Hence k>=a, and adding e proves the lemma.

## 2. Parity-even partial transversals

In the inner square on I, assign each cell (i,j,s) its parity defect d=(i+j+s) mod 2. For any partial transversal P, some allowed cell has d=0. Indeed, suppose every allowed cell has d=1. In each odd-labelled row, column and symbol parities agree in every allowed cell. Since column and symbol lists each have t odd and t-1 even labels, the total number of mismatches in a full row is even. At most one cell is forbidden by P, so this number is zero. Therefore every odd-labelled row maps every odd-labelled column to an odd-labelled symbol. The t by t odd block is a Latin subsquare of order t in order 2t-1. This is impossible: an outside row must place all t odd symbols outside its t odd columns, in only t-1 positions. Thus e with d=0 exists.

By Section 1 extend e to a matching of length a+1. If its total defect is even, remove a zero-defect entry (e works); if odd, remove any one-defect entry (one exists). The resulting matching Q has length a, avoids P, and has even total defect. This works for EVERY q>=6, or for any nontrivial homomorphism G -> F2 used in place of parity.

## 3. Exact outer completion criterion

For Q of size a, let A,B,C be its sets of inner row, column, symbol labels. To complete Q without using E, one must use t entries in each of X,Y,Z. The X matching uses every i in I\A once, Y every j in I\B once, and the off-diagonal Z matching every difference in I\C once. Let X use outer column set U and symbol set V, Y use outer row set W and symbol set G\V. Then Z must use row set G\W and column set G\U. All three are size-t matching problems with distinct rows/columns/symbols in their block.

Necessity of parity: modulo two, sums of X and Y outer symbols equal sum(U)+sum(W)+sum(I\A)+sum(I\B). As V and its complement partition G, this is sum(G). The first two terms equal sum(G\U)+sum(G\W), which equals the sum of Z differences modulo two, namely sum(I\C). Since sum(I)=sum(G), cancellation gives sum(A)+sum(B)+sum(C)=0 mod 2.

The exact checker enumerates all inner sets of size a, all outer sets of size t, and all permutations for the three matching problems, recording sets (not multiplicities). It reduces V to one representative of each translation orbit: adding the same h to all outer row, column and symbol labels preserves every X,Y,Z equation and E, so no profile is lost. For Z it uses simultaneous translation of row and column subsets; the differences are unchanged. The final union is precisely all feasible triples (A,B,C). It can stop a union early only when all parity-compatible symbol sets have been attained; the preceding necessity proof makes this exhaustive. No assumption on S enters this enumeration.

Exact results (C++17 checker, also independent direct Python group enumeration at q=6 and q=8):

    q   all triples    attainable   missing parity-compatible
    6        1000          478               18
    8       42875        21451                0
    10    2000376      1000296                0
    12   98611128     49305064                0

Every attained triple has even total parity. At q=6 the four two-sets H={{1,2},{1,5},{2,4},{4,5}} are universal in either row or column coordinate: any parity-compatible triple with A in H or B in H is attainable. The checker records all 18 exceptions. At q=8,10,12 every parity-compatible triple is attainable. Thus Section 2 already proves the desired E-free completion avoiding P at those q.

## 4. Resolve all q=6 exceptions analytically

Let P be any partial transversal of a Latin square S of order 5. Extend its row-column matching to a permutation of all five rows and columns, and forbid those five cells (the extra cells need not have distinct symbols). It suffices to find a two-cell partial matching of equal defects, avoiding the five forbidden cells, with row pair or column pair in H.

**Two-line lemma.** Each row has four allowed cells, and the forbidden columns of any two rows differ. If there are no two disjoint equal-defect cells in these two rows, both rows are monochromatic in opposite defects. To see this, any cell in one row conflicts with at most two cells in the other (column or symbol). Thus if a defect occurs at least three times in one row and occurs in the other, we get a disjoint equal-defect pair. If one row has a 3/1 split or is monochromatic, this forces opposite monochromatic rows or gives a pair by applying the same observation to the other row. Otherwise both rows are 2/2. If all four cross-pairs of a given defect conflict, each cell in the second row must share its column with one of the first row's cells and its symbol with the other. The two sets of columns for this defect coincide. Doing this for both defects makes the two allowed four-column sets identical, contradicting distinct forbidden columns. The lemma follows, and holds for columns by symmetry.

Suppose the desired matching does not exist. Apply the lemma to row pairs in H, the four edges of the cycle 1-2-4-5-1. Each of those rows is monochromatic, two of each defect. Apply it to columns in H, likewise obtaining two monochromatic columns of each defect. Choose a monochromatic row and two of the opposite-defect monochromatic columns. At least one of the two intersections is allowed, yet its row and column force contradictory defects. Hence a matching as desired exists. Its profile is parity-compatible and universal by Section 3, giving a completion avoiding P and E. This handles q=6 without enumerating any inner Latin squares.

## 5. From inner avoidance to full disjointness

For T=U union E, take P=U. Sections 2--4 give a transversal T' containing no E and avoiding U. This is disjoint from T.

For arbitrary T, write k=|T intersect S| and e=|T intersect E|. The number of T cells in each of X and Y is m-k. The outer block has k+1 T cells; exactly m-k have inner symbols, so e=2k+1-m. In particular k>=a. The total number of non-inner, nonexceptional cells of T is 3(m-k). Take P=T intersect S and construct T' avoiding P and E. Simultaneously translate every outer row, column and symbol by h in G. Each translated T' remains a transversal, avoids P and E, and has the same inner matching. On X the translation orbits are indexed by inner row, on Y by inner column, and on off-diagonal Z by inner symbol. T' contains at most one entry from each such orbit. Therefore each non-inner nonexceptional cell of T forbids at most one of the q translations. If 3(m-k)<q, some translation avoids T entirely. This proves Theorem 1.

Sharper count: let R_P,C_P,S_P and R_Q,C_Q,S_Q be the respective inner row, column and symbol sets of P,Q. The numbers of common orbits in the three outer blocks are exactly the sizes of their complementary-set intersections. Their sum is

    O = 3(m-k-a)+|R_P intersect R_Q|+|C_P intersect C_Q|+|S_P intersect S_Q|.

Thus O<q suffices independent of the actual outer cells of T and the choice of completion of Q. At q=6, k>=4 is handled by the gross bound, so only k=2,3 require checking. Enumerate all 161,280 labelled order-5 Latin squares by row permutations subject to column uniqueness. For each, enumerate all 150 two-cell partial transversals and all three-cell partial transversals. For each P of either size, check that there is some feasible two-cell Q disjoint from P in cells with O<6; feasibility is exactly even parity minus the 18 exceptions already obtained. Exact C++ output:

    squares 161280 pairs 24192000 triples 40320000 fail2 0 fail3 0

The finite enumeration checks sufficient conditions, not an assumption of necessary ones. This proves Theorem 2 for the cyclic construction, including noncanonical T, without enumerating any order-11 squares or their full transversals.

## 6. Other groups

Use arbitrary finite group G of even order q, replace the cross equations by X(i,c)=outer (c*i), Y(r,j)=outer (r*j), and Z(r,c)=inner (r^-1*c) off diagonal, outer r on diagonal. The Latin property and translation argument continue with simultaneous left multiplication. Apply all homomorphisms to F2, or equivalently the quotient G/[G,G]G^2, written additively. The same parity necessity proof shows that the total quotient sum of A,B,C must be zero. A direct checker enumerating without orbit reduction gives:

    group       all triples   attainable  missing quotient-compatible
    C6               1000          478       18
    S3               1000          496        0
    C8              42875        21451        0
    C4 x C2         42875        10739        0
    C2^3            42875         5383        0
    D8              42875        10738        1
    Q8              42875        10739        0

No invalid profiles. For D8 the single exception is A=B=C equal to the three nonidentity rotations, using the encoding in the checker. For S3 relabel the inner labels by any parity-preserving bijection with the nonzero C6 labels. The C6 sufficient conditions in Section 5 imply S3 completion and its left-translation count, because S3 has every parity-compatible profile. Thus Theorem 2 holds for both groups of order 6. The order-8 tables are an exact completion frontier, not a proof of non-dominance in all noncyclic groups (vector-zero inner matching still needed).

## Reproduction and limits

Compile ../sims/cyclic-block-profiles-agent18.cpp with g++ -O3 -std=c++17 and run with q=6,8,10,12. Compile ../sims/cyclic-block-allT11-agent18.cpp similarly and run without arguments. The exceptions in its table are the first checker's q=6 stderr masks. ../sims/group-block-profiles-agent18.py independently checks q=6,8, all groups listed. The analytic matching-extension and parity-selection lemmas are unbounded; finite outer-profile exhaustions are only for the stated q. The general cyclic completion conjecture (q>=8 parity sufficient) remains open, as does Q1. Further directions: all-q constructive completion, low-k shift obstruction beyond order 11, non-group cross-blocks and non-maximal-subsquare constructions. No increment in verified solutions; priority and independent review pending.

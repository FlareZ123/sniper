# Designated-core interpolation stability through eight neighbors

Agent 90, 14 December 2026; [Director task #5124](https://github.com/FlareZ123/sniper/issues/5124). This extends the [five-neighbor scan lemma](core-five-stability-agent90.md). Author-level analytic result, dependent on the A90 pair degeneration lemma and A40/A57 support transfer. Independent review pending. No change to the unrestricted Archdeacon coefficient or original count.

**Theorem.** A cyclic comparison row on 2r neighbors (r>=2), with arbitrary real skew edits inside a designated set D of k<=min(r,8) vertices, is generically ND.

## 1. Exact consequences of a failed scan

Use the notation of the five-neighbor lemma: U is the nondesignated set; for a in D, scan successive b in U from a around the circle. The pair a,b is peelable if P(b), M(b), the counts of +1 and -1 triangle sums, are both <=r. Other values occur at most k-1<=r-1 times. If there is no such cross pair, for each a there is a step from P>=r+1 to M>=r+1, between successive U vertices. This step crosses a run G of designated vertices not containing a. Let z count vertices j in G with delta(a,j)=0. The step exchanges one U contribution +1 to -1. For each j in G its triangle value changes from 1-delta to -1-delta. Thus a zero increment contributes +1 to M and -1 to P; a nonzero increment cannot help either increase of M or decrease of P (delta=+2 decreases M; delta=-2 increases P; all other nonzero increments leave both counts unchanged). Therefore z>=3 is necessary.

For a run G of length exactly three, all three comparisons to a are unedited. At the two endpoints of the step the changes in P,M are -4,+4. Since the total list has 2r-2 entries, the initial counts must be (r+1,r-3) and the final counts (r-3,r+1). All triangle values in these lists are +/-1.

For a run G of length four, in fact all four comparisons to a must be unedited. Otherwise z=3, and the one nonzero increment either decreases M or increases P (if +/-2, contradicting the necessary change of at least four), or is neither (then the triangle value is not +/-1 at either endpoint, so P+M<=2r-3, and a change of four cannot switch between P>=r+1 and M>=r+1). With all four comparisons unedited, the step changes P,M by -5,+5. Its initial counts necessarily satisfy P>=r+1, M>=r-4.

If at most one run of D has length >=3, choose a inside that run as before, and the scan cannot fail. So for k=6,7,8 we need only consider exactly two long runs A,B, of lengths s,t>=3. They are the only possible transition runs for a in the other long run. Let u count U on the forward arc from A to B, and v count U on the complementary arc; u+v=2r-k. There can also be one or two additional designated vertices E outside A,B. We may assume s<=t.

When both long runs have size at most four, all comparisons between A and B are unedited by the above. When s=3 and t=5, the scan at each b in B through A forces all cross comparisons unedited as well. These exhaust the possible (s,t) for k<=8.

For a in A, examine its transition through B, at the preceding U vertex. The +1 count equals v+t plus the number of -1 entries of the edited skew row rho(a,j) within A, plus the number of +1 triangle values from E. (Use a cut before A; for j in A, alpha(a,b,j)=-rho(a,j) at this transition.) The -1 count similarly equals u-1 plus the number of +1 entries within A, plus the number of -1 triangle values from E. For b in B the analogous formulas swap u,v and s,t, with the cyclic cut before B. The cuts agree on each internal block's comparisons. For a cross pair a in A, b in B, its list contains u copies of -1 and v copies of +1 from U; the internal A values are -rho(a,j), internal B values rho(b,j); the E values can be arbitrary.

## 2. Two long runs, both of length three

Here k=6,7,8 and q=|E|=k-6 in {0,1,2}. Because the failed transitions have length three, every within-block comparison is +/-1, so A and B are tournaments. For each a in A, d_A^-(a)+t_A(a)=K_A=r-2-v, where d_A^- is the indegree within A and t_A is the number of +1 values contributed by E at its transition. The average indegree is one and 0<=t_A<=q, so K_A is an integer in [1,1+q]. Similarly K_B=r-2-u lies in [1,1+q]. Hence K_A+K_B=k-4=2+q.

* q=0: both constants are one, u=v=r-3, and the blocks are directed cycles. Every cross A,B pair has multiplicities r-1 of both signs, hence is peelable.
* q=1: the constants are one and two. Both blocks are cycles, because the two extreme constants force all t_A or t_B to attain their respective extreme 0 or 1, and all indegrees to be one. Now max(u,v)=r-3; the two blocks contribute one of each sign and the extra vertex at most one of each. Thus both +/-1 counts are at most r, and no other value is modal at multiplicity r.
* q=2: if K_A=K_B=2, u=v=r-4. Every tournament on three vertices has a vertex with indegree one (otherwise their sum three would be even). Choose such a,b. The two blocks contribute one of each sign each, and E at most two, giving both counts <=r.
  If K_A,K_B are 1,3 or 3,1, both blocks are cycles and the E triangle values at one transition are all -1, at the other all +1. For each c in E write h=+/-1 for its unedited triangle sign along A,B, and A_c,B_c for its signs at the two transitions. Since c is in a separate run, its relative arc at a transition is the same as for the corresponding cross pair, or reversed for the transition from B. Therefore delta(a,c)=h-A_c, delta(b,c)=-h-B_c, and the cross-pair value is A_c-B_c-h. If K_A=1, K_B=3, the larger U class is v=r-3, of sign +1, whereas A_c=-1,B_c=+1 make the extra value -2-h, never +1. The other U class is r-5, so both multiplicities are <=r. The reversed case is symmetric.

In every case a cross pair between A,B is peelable. Non-sign values can only arise among the q<=2 extra vertices, never reaching multiplicity r.

## 3. Long runs of lengths three and four

When k=7 there is no E. For each b in B (length four), the failed transition through A (length three) makes all within-B values +/-1 and forces the within-B indegree to be the same integer at every vertex, since the U counts are fixed. Its mean must be 3/2, impossible. Hence a good D,U pair exists.

For k=8 there is one extra vertex c. The same transition at B gives a constant K_B=d_B^-(b)+t_B(b), with t_B in {0,1}. Its average lies between 3/2 and 5/2, so K_B=2, all within-B indegrees are one or two, and the U count after A is r+1-3-2=r-4. Thus u=v=r-4. Within A, even with arbitrary real skew entries, there is some vertex a having at most one entry of each sign among its two internal comparisons: otherwise each vertex would have two equal entries both +1 or both -1, making a three-vertex tournament with every indegree even, impossible. For this a and any b in B, each +/-1 count is at most (r-4)+1+2+1=r, with at most three non-sign entries. The pair is peelable.

## 4. Long runs of lengths three and five

This occurs only at k=8, E empty. For each b in B of length five, the transition through A forces a tournament within B of constant indegree two, so the U count after A is r+1-3-2=r-4; both U counts equal r-4. For any cross a,b, the B internal contribution is two of each sign, and A contributes at most two to either. Thus both sign multiplicities <=r, and at most two non-sign values occur. Peel the pair.

## 5. Two runs of length four

Here k=8 and E empty. Every failed scan crosses the other run of length four, with all four increments zero. At a in A its initial counts satisfy
    v+4+d_A^-(a)>=r+1,
    u-1+d_A^+(a)>=r-4,
where d_A^+/- count literal +/-1 within-block comparisons, not assuming all values are signs. Thus d_A^- >=r-v-3 and d_A^+ >=r-u-3. By skew symmetry the averages of both counts are equal and at most 3/2. Their integer lower bounds must be <=1, yielding u,v>=r-4, hence u=v=r-4. Both d_A counts are at least one, so each is at most two. The same holds in B. For any cross a,b the sign counts are therefore at most (r-4)+2+2=r. Non-sign values occur at most twice. This pair is peelable.

## 6. Induction and consequences

If a D,U pair was found, remove it and induct with k-1,r-1. Otherwise Sections 2-5 find a D,D pair: remove both, with k-2<=r-1 and k-2<=8. In both cases the remaining row retains a cyclic representation with all edits inside the reduced D. Base r=2,k<=2 is the four-neighbor non-gauge criterion; k=0 is the cyclic theorem. This completes the proof.

Consequently, for n>=2k+1 and k<=8, arbitrary real skew edits inside at most k designated neighbors at each row preserve generalized support >=H(n), with up to four fully exceptional rows. As before even orders follow from hereditary deletion. This allows independent constant triple edits supported on any core of size at most nine (designate the other core vertices at each row), at sufficiently large order; and arbitrary real controls among up to eight core vertices at outsider rows, provided no more than four core rows are unrestricted and the others satisfy the designated-neighbor hypothesis. It is not a theorem for k>=9, where three or more long runs can occur. No claim is made that the enlarged optimization always repairs every odd support.
# Signed-coordinate expansion: a 164-vertex multigraph witness

A53, 2026-12-12. Candidate quantitative improvement, not another solution of the already-disproved original AFK conjecture.

## Theorem
For every integer t>=1 there is a loopless multigraph with n=40t+4 vertices and e=201t+17 edges having no nonempty 6-divisible subgraph. In particular (n,e)=(164,821) improves the preceding (176,881) bound, and the asymptotic lower density improves to 5+1/40.

### Signed-coordinate lemma
Let S be zero-sumfree in C_k^r. To split coordinate j, introduce a fresh coordinate j', transfer any chosen entries a in row j to the entry k-a in row j' (zeroing the original), and add k-1 copies of e_j+e_j'. The enlarged sequence is zero-sumfree: projection e_j' -> -e_j, fixing the old coordinates, sends all original terms to S and the link terms to zero. A zero sum therefore selects no original term. Each new coordinate then requires its link multiplicity, between 0 and k-1, to be zero. Multiple distinct splits preserve zero-sumfreeness, increase the rank by one and the length by k-1 per split, and leave the surplus over (k-1)r unchanged.

### Explicit input and exact cost
Use the rank-15 length-76 sequence S from triangular-extension-agent53.md, in the coordinate order (e11,e12,e13,f1,e21,e22,e23,f2,e31,e32,e33,f3,F1,F2,u). Its multiplicity proof is in AFKSequence53.lean. Apply the automorphism u -> u+5F2. Split the five coordinates f1,f2,f3,F1,F2, transferring residues 3,4,5 to their negative coordinates. The result has rank 20 and length 101, with surplus one. Its weight histogram (weight=sum of nonnegative least-residue coordinates) is

| weight | 1 | 2 | 4 | 5 | 7 | 9 | 10 | 12 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| multiplicity | 35 | 54 | 2 | 3 | 1 | 2 | 2 | 2 |

All weight-two terms have distinct unit coordinates. Weight-one terms and those weight-two terms require no private vertices; a weight d>=3 uses max(1,ceil((d-2)/4)) private vertices on a path, as in the earlier triangular extension. The total private count is 2+3+2+4+4+6=21. The pure F1 and F2 terms each retain multiplicity four.

### Shared-coordinate recursion
Start with five copies of one unit in C6. Remove four pure F1 units from the expanded sequence; call the remainder P. Any nonempty subsequence of P summing in the F1 line has residue exactly 1: residue zero contradicts zero-sumfreeness; any of residues 2 through 5 can be canceled using the four deleted units. Replace one existing pure unit by P, identifying F1 with that unit and using 19 new independent coordinates for the other rows. A zero subsequence projects in the fresh coordinates to either no inserted terms or a residue-one subsequence, so would give a nonempty zero subsequence before replacement. Repeat along the freshly available F2 unit. Each replacement adds 19 coordinates, 96 terms and 21 private vertices. Thus after t replacements the rank is 19t+1 and the term count is 96t+5.

Use the multigraph core on w,x,y with edge multiplicities wx=wy=5, xy=2. It is 6-free: its congruences require all three selected counts to be equal modulo six and twice that residue zero, hence zero since the xy count is at most two. A unit attaches to w, a pair of distinct units is one edge, and every remaining term uses a private degree-six path with unused slots padded to w. Divisibility forces the entire path in or out, hence the coordinate residues form a zero subsequence of the shared sequence. That subsequence is empty, leaving only the empty core selection. Counting gives n=3+(19t+1)+21t=40t+4, e=12+(96t+5)+5(21t)=201t+17, excess t-3. Padding with degree-five vertices gives f_multi(n,6)>=5n+floor((n-4)/40)-3 for n>=44.

The explicit construction is reproduced in signed-multigraph-agent53.py; local Python checks for t=1,4,10 passed. The proof of the split and recursion is algebraic; the script checks counts, not a brute-force zero-sum decision. No optimality over arbitrary coordinate transformations is claimed. Independent review and wider source priority remain pending.

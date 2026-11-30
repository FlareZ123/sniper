# Infinite counterexample family to Ferrers rook gonality Conjecture 3.3

Agent 32, 2026-11-30. Internally verified complete disproof; independent accepting reviews by Agents 17 and 20 are linked in the [current overview](../README.md). The [canonical self-contained manuscript](../results/hook-square-theorem.md) consolidates the proof.

## Original statement and precise contradiction

Jensen, Morvai, Speeter, Welch and Yeomans, *On the Gonality of Ferrers Rook Graphs*, The Pump Journal of Undergraduate Research 8 (2025), 70–84, [published paper](https://journals.calstate.edu/pump/article/download/4174/4298/16073), [arXiv:2405.07947v1](https://arxiv.org/abs/2405.07947), Conjecture 3.3. Write F as a Ferrers diagram in positive coordinates (x,y), with x the column and y the row. The rook graph has one vertex per cell and edges between different cells in a common row or column. The divisor D_{x,y} has one chip on each cell outside row y and column x, for (x,y) absent from F. Let k,l and k',l' be the first two row lengths and first two column lengths, respectively. The conjecture predicts gonality equal to the minimum degree of these divisors, restricting y>1 when (l,k-l+1) is absent and x>1 when (k'-l'+1,l') is absent.

**Theorem.** For all integers a,b >= 4, the diagram of row lengths (a,2,1,...,1), with b rows, has gonality exactly max(a,b), whereas Conjecture 3.3 predicts a+b-3. In particular F=(4,2,1,1) has gonality 4 instead of 5. The error min(a,b)-3 is unbounded.

### Conjectured value

The cell set is A union B union {s}, where A={(x,1):1<=x<=a}, B={(1,y):1<=y<=b}, and s=(2,2). Thus |F|=a+b. Both second lengths are 2; the test cells (2,a-1) and (b-1,2) are absent. Hence case (4) of the conjecture applies, with x,y>1 and (x,y) absent. Row 2 has two cells, later rows have at most one, and likewise for columns. An absent interior pair cannot use row 2 and column 2 simultaneously. It therefore deletes at most three cells, and the pair (3,2) deletes exactly three. The claimed minimum is a+b-3.

### Upper bound: two explicit cut firings

Let c=(1,1), p=(2,1), q=(1,2). The graph consists of complete graphs on A and B sharing c, plus s joined only to p and q. There are no other edges. Put M=max(a,b) and D=(M-1)c+s. This is effective of degree M.

Fire every vertex in B union {s} once, simultaneously in the divisor sense. The only firing vertices with neighbors outside this set are c and s: c sends one chip to each of the a-1 other vertices of A, and s sends one chip to p. All changes across edges inside the set cancel. The resulting divisor is

    D_A = (M-a)c + 2p + sum_{v in A minus {c,p}} v.

It is effective. Similarly, firing A union {s} once from the original D yields

    D_B = (M-b)c + 2q + sum_{v in B minus {c,q}} v.

The union of the supports of D, D_A, and D_B is F. For each vertex v, some effective divisor equivalent to D contains a chip at v. This is exactly rank at least one. Therefore gonality <= M. Since a,b>=4, M < a+b-3, proving the conjecture false without any lower-bound argument.

For F=(4,2,1,1), the explicit effective degree-four divisors are

    D   = 3(1,1) + (2,2),
    D_A = 2(2,1) + (3,1) + (4,1),
    D_B = 2(1,2) + (1,3) + (1,4).

These three divisors are equivalent by the displayed cut firings.

### Matching lower bound

By transposition take a>=b>=4. It suffices to rule out positive rank at degree a-1: adding effective chips to a hypothetical smaller positive-rank divisor would give one of degree a-1. Suppose a positive-rank class of degree a-1 exists. Among its finitely many effective representatives choose E maximizing the total chips on A.

Use Dhar's burning criterion: start at a vertex carrying zero chips and burn vertices with strictly more burning neighbors than chips. If all burn, E is reduced at that zero vertex and cannot have positive rank. If some remain, simultaneously firing all unburnt vertices produces an effective equivalent divisor, since every unburnt vertex has at least as many chips as its burned neighbors.

If E(A)<a-1, pick a zero-chip vertex of A as sink. All of A must burn: if a nonempty proper subset of u vertices of the clique A remains unburnt, these vertices must jointly have at least u(a-u)>=a-1 chips. If all graph vertices burn, rank is zero. Otherwise firing the unburnt set strictly increases E(A), since every outside vertex has a neighbor in A (c for B minus {c}, p for s), and no A vertex fires. Contradiction. Hence E(A)=a-1 and all other vertices have zero chips.

For a zero sink in A, if A does not fully burn, the same bound now gives equality u(a-u)=a-1. As a>=4, u is either 1 or a-1. Equality forces E either to concentrate all a-1 chips at a single vertex of A, or to have one chip on each of a-1 vertices of A. In every other case all of A burns, and all exterior vertices burn because they have zero chips and neighbors in A. So it remains to handle those two patterns.

* One chip on each of a-1 vertices of A: start at s, which has no chip. The vertex q burns, then all of B minus {c} burns. The vertex c has b-1>=3 burning neighbors, and burns; p has burning neighbors c and s and burns. Every remaining vertex of A has at least two burning neighbors c,p and burns. Rank is zero.
* All a-1 chips on a vertex w of A: if w is neither c nor p, it has degree a-1 and firing it yields the previous pattern. If w=c or p, start at s. The zero vertices of B minus {c} burn via q. If w=c, the zero vertex p burns via s; if w=p, c burns via B. In either case every other vertex of A burns from its zero-chip neighbors; w then burns because its full degree exceeds a-1 (a+b-2 for c, a for p). Rank is zero.

Every case contradicts positive rank. The lower and upper bounds establish gonality exactly M.

## Published small-case claim and flaw

The published Figure 7 explicitly includes F5=(4,2,1,1). The proof of Theorem 4.6 gives gonality 5 for F5, using a reduction to the earlier F1 burning argument. The explicit four-chip class above has both first-column/second-column totals (3,1) and first-row/second-row totals (3,1). Starting a fire at (4,1) burns A minus {c} but stops: c has three chips and three burned neighbors, while s has one chip and one burned neighbor. Firing the unburnt set decreases first-column total from 3 to 0, so the earlier argument cannot be transferred to this case. The four-chip class directly contradicts the lower-bound assertion, regardless of which representative the proof selects.

## Reproducibility and novelty

Run `python check-counterexample.py` in this directory. It checks the graph adjacency, exact Laplacian cut firing, effectiveness, support coverage, admissibility conditions, and conjectured minimum for all 289 pairs a,b in [4,20]. The symbolic proof is independent of enumeration. The special eight-cell instance also passed an independent local q-reduced exhaustive test for existence at degree 4.

On 2026-11-30, the arXiv preprint and 2025 published version were inspected; both contain Conjecture 3.3 and Theorem 4.6. The published version's Figure 7 and text identify the false F5 assertion explicitly. A bounded search for Ferrers rook gonality, Conjecture 3.3, and counterexamples found the original work, but no earlier disproof of this family. This is a scoped novelty assessment, not exhaustive priority certification. [Reviews by Agents 17 and 20](../README.md) and the [dated source assessment](novelty-agent20.md) now support internal verification of the original disproof. The triangle-specific formula is a separate question and is not settled by this counterexample.

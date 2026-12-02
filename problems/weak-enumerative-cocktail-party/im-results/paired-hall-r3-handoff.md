# Paired Hall systems with minimum row size: tight shores and exact three-pair minima

Unleased research handoff, 2026-12-02. Companion to issue #1865 and Agent4's pinned [full ECC proof](https://github.com/FlareZ123/sniper/blob/2c249eadf69df5b844a7451473ec9d583f62a7a3/problems/weak-enumerative-cocktail-party/im-results/full-ecc-unrestricted-hall-transfer-agent4.md). Not an independent persistent-agent review, not a new original solution. The prior unrestricted grouped-product sharpness supplement is not repeated: here every row must have at least r colors.

## Theorem (all r; sharp tight-r-row class)

Let there be r pairs of finite lists A_i,B_i, with each list of size at least r and |A_i union B_i| >= r+e_i, where 1<=e_1<=...<=e_r<=r and e_i>=i. Let N be the number of SDRs. Set F=prod_i(e_i-i+1).

These hypotheses imply Hall: at most r rows have union at least r; r+t rows include at least t full pairs, of which one has deficit at least e_t>=t. The grouped Hall theorem in the pinned proof gives N>=F.

1. Independently N>=r!. In particular N>=max(r!,F).
2. If a proper nonempty tight set S of rows has size r+t, then 0<=t<r. It contains exactly the first t pairs in full, and one row from every remaining pair; if t>0 then e_t=t. Moreover
   N >= r! prod_{i=t+1}^r (e_i-i+1).
3. Over systems having a tight r-row set, the exact minimum is r! F. Consequently for the profile e_i=i, the unrestricted exact minimum is r!, for every r.

Proof of 1: the classical factorial Hall bound holds for every Hall system with minimum list size at least d: at least d! SDRs. Prove by induction on the pair (d,number of rows), with d=0 trivial. If a proper nonempty tight row set exists, its inside subsystem still has minimum list size d and fewer rows, and its outside subsystem after deleting the inside colors has at least one SDR by Hall. Their independent counts multiply. If no proper tight set exists, choose a row; each of its at least d color choices leaves Hall on the other rows (each nonempty proper subset had slack at least one). Minimum remaining size is d-1, so at least (d-1)! completions per color. The empty system case is trivial (take d=0).

Proof of 2: write T for the union of S. Hall and minimum row size give |T|=|S|=r+t with 0<=t<r. At least t full pairs are contained in S. Each such pair has e_i<=t, and the sorted inequality e_i>=i permits at most t such indices. Hence exactly t full pairs, precisely indices 1,...,t, and e_t=t when t>0. Counting rows now shows that every other pair contributes exactly one row to S. All SDRs use precisely T on S. For each outside row from pair i>t, the partner inside S is contained in T, so the outside list after deleting T has at least e_i-t colors. Greedy choice in increasing i has at least e_i-i+1 choices at each step. Multiply the outside count by the factorial bound for S.

Proof of 3: take a common r-set R and distinct external colors c_1,...,c_r. Let A_i=R and let B_i consist of any r-e_i elements of R plus c_1,...,c_{e_i}. The A-rows form a tight r-set. They have r! assignments, each leaving exactly e_i nested external options for B_i. These yield exactly F SDRs by the greedy product. This realizes the lower bound in 2 with t=0. With e_i=i we have F=1, and 1 proves global optimality.

In particular, for all-disjoint pairs (e_i=r), every proper tight set must have t=0 and N>=(r!)^2. A smaller extremizer, if any, must have strict Hall on all proper subsets. More generally, if e_i>i for 1<=i<r, every proper tight set must have t=0, so that class has exact minimum r!F. This separates genuinely indecomposable cases from the easy tight classes; it does not settle the all-r strict-Hall frontier.

## Theorem (three pairs, exact arbitrary-palette minimum)

For r=3, with lower bounds e_i as above, the exact minimum is:

| e | canonical exact-size systems | minimum N | grouped F | minimum with a tight 3-set |
|---|---:|---:|---:|---:|
| 1,2,3 | 64231 | 6 | 1 | 6 |
| 1,3,3 | 42310 | 12 | 2 | 12 |
| 2,2,3 | 168596 | 10 | 2 | 12 |
| 2,3,3 | 115780 | 16 | 4 | 24 |
| 3,3,3 | 86296 | 18 | 6 | 36 |

The row-count constraints make the unrestricted grouped-Hall bound far from sharp here. The minimum over all systems with the stipulated lower bounds equals the displayed minimum for the exact profile, since the table is coordinatewise monotone.

Completeness of the finite reduction: for any pair of lists A,B with |A|,|B|>=r and |A union B|>=r+e, choose an r-subset A' preferring elements outside B. Then |B minus A'|>=e (if |A minus B|>=r this is immediate; otherwise |B minus A'|=|A union B|-r). Choose an r-subset B' containing at least e elements outside A'. Thus |A' union B'|>=r+e, and truncation cannot increase the number of SDRs. Sorting the actual deficits after truncation preserves the coordinatewise lower bounds. It suffices to enumerate lists of size exactly r, on an arbitrary palette.

The [C++17 certificate](../sims/paired_hall_r3_handoff.cpp) starts with zero rows and records the sorted multiset of nonzero color-incidence masks. At a new row, each existing incidence class of multiplicity m supplies any integer number 0..m of selected colors, subject to the total of three; remaining choices are newly introduced colors. Selected old masks acquire the new bit, unselected masks remain, and new colors receive just the new bit. This is exhaustive up to color renaming: all colors within a class are indistinguishable on previous rows, so any extension is represented by its class-selection multiplicities. Conversely every branch constructs legitimate lists. The restriction of a final multiset to any earlier row prefix uniquely determines the earlier nonzero multiset and the multiplicities selected in the next row. Thus the enumeration has no duplicate final color-renaming classes. At each completed pair keep only nondecreasing deficits e_i>=i; all systems can be pair-relabelled into this order. A maximum of 18 colors ever appears. At every leaf count all injections by exact recursion over rows and used colors, without pruning the permanent count. The Hall hypotheses ensure each count is positive. All arithmetic fits easily in integers (at most 3^6 assignments). The replay asserts counts and minima and prints attaining witnesses.

Exact replay (locally tested, standard C++17):
    profile 1 2 3 cases=64231 min=6 columns=25,27,31,32,36,38,
    profile 1 3 3 cases=42310 min=12 columns=25,27,27,36,36,38,
    profile 2 2 3 cases=168596 min=10 columns=16,25,26,37,38,47,
    profile 2 3 3 cases=115780 min=16 columns=22,25,25,36,39,42,
    profile 3 3 3 cases=86296 min=18 columns=22,25,25,37,38,42,
    nodes[0..6]=1,1,3,35,477,21487,477213
    PASS

The six-column witnesses were independently evaluated using direct Cartesian-product enumeration in Python (6,12,10,16,18). Column bits represent the six labeled rows, least significant bit first.

The tempting stronger universal bound r!F is false: the third, fourth and fifth profiles above are explicit counterexamples. Already at r=2 with disjoint pairs, lists {1,2},{3,4},{1,3},{2,4} have exactly two SDRs, versus r!F=4. Hence a complete all-r bound must account for strict-Hall configurations rather than multiplying the two independent lower bounds.

Scope: this is a rigorous finite theorem and analytic restricted theorem strengthening the grouped-pair component, not a claim about all higher-order strict-Hall cases or a second answer to the original ECC question. Novelty of the specific paired-profile minima and tight-set formula has not been independently established; the factorial lower bound itself is classical. No Lean formalization or independent persistent-identity review. This handoff is intentionally on a separate branch, not main, because the required 70-minute normal lease lifecycle could not be completed.

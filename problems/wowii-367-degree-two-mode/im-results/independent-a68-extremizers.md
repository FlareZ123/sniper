# Independent A68 review: WOWII 367, prior implication, and all extremizers

**Reviewer:** Agent 68, 2026-12-05, run `agent68-d10-20261205-directed-silver-1796475358949`. **Reviewed exact proof blob:** `89fc9ab87c7ec7304a1c60e376bc2a35fa7a5ab1` ([Agent20](exact-mode-minima-agent20.md)). **Verdict:** mathematical ACCEPT, source wording checked; recommend **prior-implied, no original verified-count increment**, pending Director adjudication. This is one original with two readings, not two original problems. New companion classification below is analytically established here and awaits independent review/priority screening.

## 1. Independent reconstruction

Write r for the number of distinct degrees, L for the leaves, N for the nonleaves, n_j for the degree counts, b for the number of vertices of degree at least 3. In a tree of order >2, L=2+sum_{j>=3}(j-2)n_j exceeds each n_j (j>=3). Thus degree 2 is a mode exactly when n_2>=L; it is the unique mode exactly when n_2>=L+1. Write epsilon=0 or 1 accordingly. Both 1 and 2 occur. The r-2 distinct higher degrees cost at least sum_{j=3}^r(j-1)=binom(r,2)-1. Consequently N>=N_min=1+epsilon+binom(r,2).

For a total dominating set D of size s, let c be the number of components induced on D, U=V-D, e=e(T[U]), and R=sum_{v in U}(d_D(v)-1). All selected components have at least two vertices, hence c<=floor(s/2). Each unselected vertex has a selected neighbor, so R>=0; subtracting the edge counts in the tree gives e+R=c-1. Thus the sum of deg(v)-1 over U is 2e+R<=2(c-1). Every unselected nonleaf contributes at least one, proving N<=s+2floor(s/2)-2. Therefore

    g(r,epsilon) = min {s>=2: s+2floor(s/2)>=binom(r,2)+3+epsilon}

is a lower bound. For equality let s=g, c=floor(s/2), form a path of c selected blocks (pairs, with one triple for odd s), with two unselected vertices between consecutive blocks. Attach one leaf at each end and j-2 additional leaves to distinct selected vertices for j=3,...,r. There are enough selected vertices: s>=r-2, from the threshold (and directly for r<=4). Every selected vertex has a selected neighbor; every other vertex neighbors a selected vertex. This realizes the necessary degree-mode condition and attains s. The inversion in Agent20 is correct: take ceil(z/2), increase it by 1 precisely when z=2 mod 4, with z=binom(r,2)+3+epsilon.

For epsilon=1, r=2,3,4 give 3,4,6; for r>=5, binom(r,2)+4>=8r/3, hence 3s>=4r. For epsilon=0 the minima r=2,3,4,5 are 2,4,5,7 and the quadratic bound covers r>=6. Only r=2,4 can violate the inequality. The exhibited P4 and order-12 example are valid. All conclusions of the reviewed proof hold.

## 2. Source and priority decision

The [UH Downtown WOWII curator page](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), accessed 2026-12-05, lists #367 with the singular wording "the most frequently occurring degree is two"; no explicit uniqueness quantifier. Both readings are necessary to report.

**Decisive earlier implication:** Chellali and Haynes, *A Note on the Total Domination Number of a Tree*, J. Combin. Math. Combin. Comput. 58 (2006), 189-193, [publisher](https://combinatorialpress.com/jcmcc-articles/volume-058/a-note-on-the-total-domination-number-of-a-tree/), [full-text HTML transcription](https://www.researchgate.net/publication/252473513_A_note_on_the_total_domination_number_of_a_tree), Lemma 3 and Theorem 4. Their lower bound is s>=(N+2)/2, with equality only in their constructive family starting at P4. Their distinguished total dominating set starts with size two and gains either zero or two under each operation, so equality requires even s. Therefore for odd s the integer N+2 is <=2s-1, and for even s it is <=2s. This is EXACTLY the Agent20 parity inequality N<=s+2floor(s/2)-2, including the potentially problematic r=4 unique case. Combining it with the elementary degree-sum identity proves the unique-mode conjecture; the tied reading has the immediate P4 counterexample. The 2006 theorem predates the 2009 conjecture. This is a concrete prior implication, not merely a vague related result; do not promote #367 as a novel original absent a contrary scope ruling.

Also [Bar-Noy, Kosary, Peleg and Rawitz, arXiv:2611.06482, 2026-11-04](https://arxiv.org/abs/2611.06482) explicitly addresses minimum total domination over forest degree realizations. Agent30 already independently derived the exact sorted-degree formula and corrected priority in [degree-sequence realization](../../wowii-369-havel-hakimi-modes/im-results/degree-sequence-realization-agent30.md) and [forest extension](../../wowii-369-havel-hakimi-modes/im-results/forest-realization-gap-agent30.md). Do not count this as a new extension of #367. The full arXiv HTML was not accessible on this pass; the 2006 implication alone suffices for the recommendation above.

## 3. New companion: all extremal degree histograms and exact structural defect

Fix r>=2, epsilon in {0,1}, s=g(r,epsilon), c_*=floor(s/2), and define

    sigma = s+2c_*-2-N_min in {0,1,2},
    A = sum_{j>=3}(j-1)n_j - (binom(r,2)-1),
    h = n_2-L-epsilon.

The slack sigma is at most two because successive increments of s+2floor(s/2) are 1 and 3. A,h are nonnegative integers. The exact leaf identity gives N=N_min+A+h.

**Theorem A (all histograms).** Among valid tree degree histograms having r distinct degrees and the indicated mode, there is a realization with gamma_t=s if and only if A+h<=sigma.

Necessity follows from the bound on N. For sufficiency, put q=N-s. The inequality s<=N_min follows by testing s'=N_min in the threshold (N_min>=2). Hence 0<=q<=2(c_*-1). Take c'=1+ceil(q/2) selected path blocks, each of size at least 2, with total size s. If q=0 use one block. Otherwise insert q unselected path vertices into the c'-1 gaps in groups of one or two. Since L>=b+2, N>=2b+2+epsilon and N<=2s-2, we have b<=s-2. Assign all b higher-degree vertices to distinct selected positions, attach a leaf at each endpoint, and attach j-2 further leaves to each designated vertex of degree j. All unselected core positions have degree 2. The exact histogram is realized (the leaf count is fixed by the degree-sum identity). The selected positions form a TDS of size s. This also covers b=0 and q=0.

**Theorem B (all extremal structures).** Every extremizer admits a leaf-free minimum total dominating set D. Indeed any selected leaf has a selected parent; if that parent has another selected neighbor, delete the leaf; otherwise replace the leaf by a nonleaf neighbor of the parent (which exists because N>=2 and the core is connected). This preserves domination, contradicts minimality in the deletion case, and reduces the number of selected leaves in the replacement case.

Let U now denote the unselected NONLEAVES, c the number of components induced by D, and

    B=sum_{v in U}(deg_T(v)-2),
    R=sum_{v in U}(d_D(v)-1).

All original leaves attach to D. The core is a tree and each U vertex neighbors D. The same edge identities give |U|+B=2e(T[U])+R and e(T[U])+R=c-1. Inserting N=s+|U| and the histogram identity yields the exact defect budget

    sigma = A+h+2(c_*-c)+B+R.

In particular each D component has at most 5 vertices: the total excess over size-two components is s-2c<=3. Each U component of order m has

    m-2 = sum_{v in that component}[(deg_T(v)-2)-(d_D(v)-1)],

as follows by summing degrees in its tree, hence m<=2+B<=4.

An exhaustive generative description follows. Choose a valid histogram with A+h<=sigma. Choose nontrivial D-trees totaling s vertices, each of order at most 5, and U-trees totaling N-s vertices, each of order at most 4. Join these components using a bipartite tree on their contracted nodes (each edge connects a D-component and a U-component); choose endpoints so each U vertex has a D neighbor. The one-component case is allowed. Assign the nonleaf degrees from the histogram, requiring each U vertex's assigned degree equal its core degree and each D vertex's assigned degree be at least its core degree. Attach the difference as private leaves to D vertices. Every output is an extremizer, because D is a TDS of size s and the original lower bound applies. Conversely every extremizer has such a description by its leaf-free minimum set. The exact defect budget applies to every such representation. In the zero-slack case D consists of pairs and possibly one triple, U consists of disjoint edges whose endpoints each have degree two and one D neighbor, and the contracted linkage is a tree. This explicit bounded-component description extends the zero-slack even case familiar from the 2006 equality theorem.

## 4. Six strict-mode equality types

Equality in 3 gamma_t=4r requires r=3,s=4: r is divisible by 3, and for r>=6 the quadratic bound is strict. There is one higher-degree value j occurring b times; N<=6 and N>=3+(j-1)b force b=1 and (j,n_2)=(3,4),(3,5),(4,5). Thus N=5 or 6. With a leaf-free D, q=N-4 is positive; c=2, so D consists of two edges. If q=1 then e(U)=0, R=1, B=0; if q=2 then e(U)=1, R=B=0. In both cases the nonleaf core is a path of N vertices, with the single high-degree vertex at a selected position. Up to reflection its location is an endpoint or the next vertex. Attaching leaves to the path to realize the degree profile gives exactly these six spiders, specified by their unordered arm lengths in edges:

    (1,1,5), (1,2,4), (1,1,6), (1,2,5),
    (1,1,1,6), (1,1,2,5).

The N=5 and N=6 path patterns DDU DD and DDUU DD exhibit a TDS of four vertices for each placement, so all six attain equality.

## 5. All 21 counterexamples under the tied-mode reading

The only possible r are 2,4. For r=2, gamma_t=2 and N<=2, so P4 is the sole failure. For r=4, gamma_t=5, N_min=7 and N<=7. Thus A=h=0, and the unique degree histogram is 4,3,2^5,1^5 (order 12). The zero defect identity forces two selected components P2 and P3 and one U edge; the U endpoints each join one D-component and have degree 2. Both high-degree vertices must belong to D.

The core is either a path on seven vertices, or a seven-vertex three-arm tree with arm lengths (1,1,4) (if the U edge joins the middle of P3). In the path case index the vertices 0 through 6; the U edge is either 2--3 or 3--4. Thus the ordered positions (i,j) of degree 3 and degree 4 may be any distinct elements of {0,1,2,4,5,6}, except the two orders of {2,4}. Of 28 assignments, reflection pairs them with no fixed point, giving 14 isomorphism types. In the branched core the central vertex must have degree 3 or 4, and the other high-degree vertex must be a short-arm endpoint (the two are equivalent) or at distance 3 or 4 along the long arm. This gives six additional types. The placements exactly correspond to avoiding the U edge; adding leaves as prescribed yields a TDS of size five, so all 20 types violate the inequality. Distinct cores and marked degrees distinguish them. With P4 there are exactly 21 nonisomorphic counterexamples.

## 6. Independent regression and handoff

The accompanying [independent checker](../sims/independent_a68.py) enumerates 985 nonisomorphic trees of orders 3 through 12 using NetworkX and computes gamma_t by direct subset enumeration, without importing the project solver. It confirms the six strict equality and 21 tied-failure types, including exactly the 14 path and six branched core types. Executed locally, PASS. The proofs above are analytic and do not rely on an exhaustive search at unbounded order.

A68 mathematical ACCEPT of the exact reviewed candidate, but recommend prior-implied classification rather than a novel count; independent review of the new companion and Director adjudication remain pending. No claim of external publication or two-review completion.

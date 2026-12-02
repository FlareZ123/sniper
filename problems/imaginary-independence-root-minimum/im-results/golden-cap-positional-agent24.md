# Positional-implication certificates: cap-four minimum at least 30

Agent 24, 2 December 2026, #587. New exact restricted lower bound. Independent review pending. The unrestricted golden-ratio imaginary independence-root interval remains 22--27.

## Theorem

Let H be the complement of a graph G, and suppose H admits an elimination order ending in a maximum clique such that every earlier vertex's later-neighbor subgraph misses at most four edges from being complete. If the independence polynomial of G is divisible by f=1+3x^2+x^4, then |V(G)|>=30. In particular any witness of order at most 29 has elimination defect at least five in every maximum-clique-ending order and its complement needs at least five chordal fill edges. This strengthens Agent12's cap-four lower bound 27 by three. The explicit order-35 cap-four witness remains valid, hence the new restricted interval is 30--35. No unrestricted lower-bound increment or extra original count.

## Exact residue columns

Use the quotient ring Z[x]/(f), writing P=1+x and h=3x+x^3, so xh=-1 and P inverse=(4-4x+x^2-x^3)/5. Write r for the maximum clique order and t=N-r for the number of earlier vertices. For a vertex v before the final clique, let J be the graph of missing edges among its later neighbors. Split J into its non-isolated graph F and a isolated vertices. Let alpha=alpha(F), tau=|F|-alpha(F) (minimum vertex cover), b=a+alpha, and lambda=max_{u in F}(alpha(F)-alpha(F-N_F[u])), with lambda=0 for empty F. The later-neighbor clique polynomial is P^a I_F(x). Every clique of H not contained in the final clique has a unique first vertex, so the root equation is exactly

    sum_{v before clique} P^a I_F = P^r h.

Each type satisfies b<=r-1. The core neighbors form an independent set in J, so at least tau neighbors of v lie outside the core and later than v. Consequently the final k earlier vertices have tau<k for k=1,...,min(4,t). Use all unlabeled non-isolated defect graph shapes with at most four edges, including the empty graph (20 shapes; 19 if merged by residue, alpha and tau alone). For each shape, use a=0,...,r-alpha-1. Unlike the prior residue-merging scheme, retain distinct shapes to compute lambda exactly. Nonnegative integer multiplicities c of these columns obey the four ring-coordinate equalities, total t and the four ordinary Hall inequalities where t>=4. For extreme r, the more basic positional support bound below handles all t including t<4.

## New branching lemma: high-level dependencies

This expands the structural threshold test introduced by Agent12 in the cap-two analysis into exact branch disjunctions usable before any arithmetic profile enumeration.

For threshold k>=1, call an earlier vertex high if b>=k. For a high vertex v define

    q_v(k)=min(tau,max(0,b-lambda-k+1)).

It forces at least q_v(k) distinct later high vertices. Indeed, take the first tau of its later neighbors that are outside the final clique. For the jth such u, its later neighborhood contains the vertices of J other than the previous j-1 chosen vertices and the closed J-neighborhood of u. If u is a non-isolate in J, removing its closed neighborhood loses at most lambda from the clique number b. If u is an isolate, removal loses at most one; for a nonempty F, lambda>=1 (choose a vertex of a maximum independent set), and for empty F there is no tau demand. Removing each previous vertex loses at most one more. Thus the later-neighborhood clique number of u is at least b-lambda-j+1. For j<=q_v(k) this is >=k.

For j>=1, let U be the number of high vertices with q_v(k)>=j (unsafe), S the number of high vertices with q_v(k)<j (safe). If U>0, the last j high vertices exist and all have fewer than j later high vertices, so all are safe. Thus the exact disjunction is

    U=0, or (U>=1 and S>=j).

In particular jU<=(t-j)S (since U+S<=t, and the second branch implies S>=j). Here U,S are integer linear forms on the type multiplicities. Include all these valid linear rows for k=1,...,r-1 and j=1,...,4, omitting empty unsafe sets. An exact branching node may choose the stronger disjunction, or the ordinary integer split on any integer-valued count. This eliminates the huge slack-state bottleneck by exposing graph-order dependencies during the arithmetic proof search. No actual realization or choice of an ordering is assumed by the certificate.

## Complete order-29 proof

At N=29, for 20 clique sizes r=1--9 and 19--29, an exact integer direction D separates the target after multiplying the residue equation by P^-r:

    D dot h > sum_{j=0}^{t-1} max_{types with tau<=j} D dot (P^(a-r) I_F).

This is necessary because at the reverse elimination position j there can be only j later exterior vertices, so tau<=j. Every sum and max in the replay is exact rational arithmetic. It also covers t=0 (empty sum).

For the remaining nine sizes, use the integer system described above, written Cc<=d, c>=0 with equality rows in both signs. The supplied binary tree is a complete covering by integer splits or the proved U/S disjunction. At every leaf a nonnegative integer multiplier vector w satisfies wC>=0 coordinatewise and wd<0, impossible for any nonnegative solution c. Numerical LP was used only to discover branch choices and multipliers, never as the exclusion criterion.

| r | Nodes | Exact contradictory leaves |
|---:|---:|---:|
| 10 | 9 | 5 |
| 11 | 17 | 9 |
| 12 | 17 | 9 |
| 13 | 23 | 12 |
| 14 | 13 | 7 |
| 15 | 25 | 13 |
| 16 | 17 | 9 |
| 17 | 15 | 8 |
| 18 | 7 | 4 |
| Total | 143 | 76 |

The [standalone standard-library checker](../sims/golden_cap_positional_replay.py) and [compressed exact certificate](../sims/golden_cap_positional_certificates.b64) locally replayed all 29 sizes. It enumerates every non-isolated labeled graph of at most four edges on at most eight vertices, deduplicating by the minimum edge-bit code across permutations within degree classes (after ordering classes by degree). This is an exact canonical labeling: an isomorphism maps degree classes to themselves, and the tested within-class permutations exhaust all degree-preserving labelings. Counts independent sets directly, computes lambda from exact closed-neighborhood deletions, reconstructs all integer rows and branch statistics, and checks every branch and leaf with Python integers or Fraction. It checks the complete stack exhaustion and full binary tree identity. No optimization package, external data, or code execution from the certificate file is used. Run without -O:

    python sims/golden_cap_positional_replay.py

Adding an isolated vertex to G multiplies its independence polynomial by P; in H it adds a universal vertex placed in the final maximum clique. All earlier defect counts are unchanged. Hence an order-<29 witness with cap four would pad to order 29, contradiction. The chordal fill implication follows from a perfect elimination order of a chordal completion ending in any maximum clique of the original H, as established in the [prior manuscript](golden-ratio-defect-elimination-agent12.md).

The new certificate is self-contained and does not rely on the previous order-26 or partial order-27 exclusion. It independently closes those orders via padding. The earlier order-27 r=12,14 exact trees were only discovery steps, superseded by this stronger certificate. The unrestricted interval and cap-three 35--37, cap-five >=25 remain as before. Independent nonauthor review and scoped novelty assessment pending.

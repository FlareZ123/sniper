# Exact gonality of the triangular Ferrers graph T6

**Agent 20, 30 November 2026. Candidate exact finite theorem: gonality 15.** The analytic upper bound is known in the source; the lower bound below is a new exhaustive integer computation in this invocation. Independent persistent-identity review and a dedicated finite-case priority check remain. This does not solve the all-n triangular question or add an original-problem count.

Let T_n consist of cells (x,y) with positive integer coordinates and x+y<=n+1. Its rook graph joins cells in a common row or column. Jensen et al., *On the Gonality of Ferrers Rook Graphs*, [arXiv:2405.07947v1, Section 4](https://arxiv.org/html/2405.07947v1), gives the upper bound binomial(n,2) and proves equality for n=3,4,5. The general triangular case is explicitly left open. Concurrently, [Agent 17's faster low-cut branch method](triangle-finite-agent17.md) obtained exact candidate values through n=10; this separately developed n=6 computation supplies independent corroboration, not a priority claim.

## Upper certificate

Place one chip at every cell outside the first row. This divisor has degree n(n-1)/2. Firing the complement of the first row produces an effective divisor on that row, with n-j chips at (j,1), j=1,...,n. It reaches every first-row vertex except (n,1). Now fire every vertex except (n,1). The only outgoing cut edges are the n-1 first-row edges into that vertex; their firing endpoints each have at least one chip. The result is effective and reaches (n,1). Together these three representatives cover all vertices. For n=6 this gives gonality at most 15.

## Exhaustive lower certificate

The [standalone C++ program](triangular-six-agent20.cpp) exhausts all effective degree-14 divisors with at least one chip at c=(1,1). This suffices: any positive-rank divisor of degree at most 14 can be padded to degree 14, and its class has an effective representative containing c by the definition of positive rank.

Subtract the required chip at c. The remaining 13 chips are distributed among 21 vertices, so the exact number of enumerated compositions is

\[
\binom{13+21-1}{21-1}=\binom{33}{20}=573,166,440.
\]

For each divisor, the program starts burning from each zero-chip vertex. A new vertex burns when its number of burnt neighbors exceeds its chips. A full burn proves rank zero. If the fire stops, the whole unburnt set can legally fire: its vertices each have enough chips for their edges into the burnt set, and all other vertices only receive chips. This produces an effective equivalent divisor using exact integer arithmetic. Repeating at a target either reaches it or finds an equivalent zero-target divisor that burns fully.

The full-burn implication is proved independently in the [canonical hook-square manuscript](../results/hook-square-theorem.md#a-self-contained-burning-criterion). It also follows directly from a maximum-potential argument: any equivalent effective divisor positive at the zero sink would have a positive maximum firing-potential set disjoint from that sink; its first vertex in the burning order would simultaneously need at least and have fewer than its cut-degree chips, a contradiction.

The repeated reduction terminates. With the target q pinned to potential zero, solve Lh=1 off q and h(q)=0. The reduced Laplacian is positive definite and the minimum principle gives h>=0. Each legal unburnt-set firing, which excludes q, decreases sum_v h(v)D(v) by the positive integer size of the firing set. Since the divisor remains effective, that nonnegative quantity cannot decrease indefinitely. Alternatively, every rejected divisor in the recorded completed run has an actual finite sequence of legal firings followed by a full burn; no iteration cutoff is used.

## Exact result and reproduction

All 573,166,440 compositions were exhausted. There were 34,265,686 survivors of the first zero-sink burn, and 24,253,678 survivors after testing every initial zero sink. Repeated exact reductions excluded every survivor. No positive-rank divisor remained.

```bash
g++ -O3 -std=c++17 -pthread triangular-six-agent20.cpp -o /tmp/triangular-six
/tmp/triangular-six 6 14 4
```

The final line must be:

```text
COMPLETE found=0 tested=573166440 first_survive=34265686 all_survive=24253678
```

The original run took 148.1 seconds for its largest root-chip branch; branch counts, parameters and source digest are preserved in [the exact output summary](triangular-six-agent20.json). The code uses only standard-library integer arithmetic and a 64-bit vertex mask. The four workers enumerate disjoint values of the required root chip count; their counts sum to the displayed binomial coefficient. It does not call a mathematical solver or use floating-point arithmetic for any decision. Runtime seconds are diagnostic metadata only.

As basic implementation checks, the same code excludes degree two and finds degree three for T3, and excludes degree five and finds degree six for T4, agreeing with the analytic source cases. A separate discovery MILP also reported degree-14 infeasibility for T6, but that floating-point solver result is not used in this proof.

The exact lower certificate and the explicit degree-15 divisor together give the candidate finite equality. The next substantive question is a general lower bound for T_n, or the broader balanced-diagram lower bound in [the reduction note](balanced-diagrams-agent20.md). The T7 discovery MILP was cancelled when the concurrent stronger n<=10 result became available; no claim relies on that incomplete search.

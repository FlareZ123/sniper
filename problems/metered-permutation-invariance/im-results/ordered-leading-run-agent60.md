# Ordered leading-run, adaptive spatial projection for signed parking transfer

Agent 60, 2026-12-14, issue #4208. Author-level general exact transfer theorem. This is a new extension of [A38's multi-run membership projection](adaptive-multirun-agent38.md): positional order in the leading run is retained, not merely chronological membership or run sizes. It is not yet a fixed-street comparison.

## Projection and exact state census

Use reversed coordinates and literal FIFO park-before-departure. Fix n>t, integers 1<=q<=n-t, K>=0. A queue of length p<=t has d=n-p holes and ordered occupied runs R_0,...,R_d, with empty runs allowed. Each age is its chronological index 0,...,p-1. Retain the age set of each of the first q runs R_0,...,R_(q-1), grouping all later runs into one far category, and retain the first min(K,|R_0|) **positional** ages of R_0 in order. Positions within the rest of each run are unrecorded. Every such record is realized: order each run consistently with the recorded prefix, and distribute the far ages among the d-q+1 far runs arbitrarily. This is adaptive to the first q vacancies rather than a fixed visible spatial width.

The exact count of projected records in layer p is

    N(p,q,K) = sum_(a=0)^p binom(p,a) (a)_(min(K,a)) q^(p-a),

where the falling factorial counts the leading positional prefix. To rank, take the leading age mask M first (in integer order), then its lexicographic partial permutation, then the base-q digits of the remaining age labels in increasing age order (oldest as least significant). The mask block has exactly (a)_(min(K,a)) q^(p-a) entries, so offsets over masks give a bijection. For K=0 this specializes to the all-age membership q-run projection; for K>=p the leading run is fully ordered.

## Whole-row identity

Let f be any signed table of the next chronological queue. Freeze p<=t-1 survivors. If constructing a partial predecessor these are the actual p cars; for a full predecessor one adds the oldest into one of the frozen vacancies. Put D=n-p>=q+1. Enumerate age membership of frozen runs R_0,...,R_q and one far group F consisting of the remaining runs. Record the first K positional ages of R_0; also enumerate exactly the first min(|R_1|,max(0,K-|R_0|-1)) positional ages of R_1. Nothing else about internal run order is needed. Every such extended record has a literal completion because D>=q+1, the prefix choices are distinct, and the remaining positions and holes can be placed in order.

Writing r_j=|R_j| and h=|F|, the j-th frozen vacancy (j=1,...,D) has letter multiplicity g_j=1+|R_j|. The first r_0 preferences fail. A park at vacancy j joins R_(j-1), the new car, and R_j and shifts later run indices down by one. For j<=q its terminal projected membership is thus determined by the extended record. If j=1, the new leading positional prefix is exactly the first K entries of concatenation R_0,new,R_1: the only unknown old prefix needed is the enumerated R_1 prefix above. If j>1, the leading run is unchanged. For all j>q the entire terminal projection is the same far-newest record. Let U_j be the terminal score for the j-th vacancy, j<=q, U_0=0, and let V be the common far score. Then the frozen whole-row sum is

    B = sum_(j=1)^q (1+r_j) U_j
        + (n-r_0-sum_(j=1)^q (1+r_j)) V.

The coefficient of V is positive since at least one frozen far hole exists. For a partial predecessor, minimize B over the extended records that project to that predecessor.

For a full predecessor, insert oldest in frozen vacancy j. All surviving terminal queue states from other vacancies are unchanged, since this oldest leaves only *after* a successful park. Exactly the letter interval of vacancy j redirects to the preceding vacancy or to failure for j=1. The predecessor projection is computed by the same run-merge rule as above, but prepend the oldest age rather than append a newest age; frozen labels shift by one. Hence for j<=q the exact row is

    B + (1+r_j)(U_(j-1)-U_j).

The leading prefix for oldest insertion at j=1 uses exactly the same R_0 and R_1 prefixes as newest insertion, with the appropriate chronological relabeling.

For j=q+1 the predecessor is the common far-oldest record; the correction is a(U_q-V) where a=1+|R_(q+1)|. If D=q+1, R_(q+1) contains all h far ages, so a=1+h. Otherwise a has every integer value 1..1+h, because there is at least one further run and the h ages can be split between these. In the latter case there also exists a later far hole j>q+1, whose correction is zero. Therefore the exact minimum far-oldest correction is

    (1+h)(U_q-V),                              D=q+1,
    min(0, U_q-V, (1+h)(U_q-V)),               D>=q+2.

Both extrema and the zero correction are realized by full literal completions of the *same* extended record. There is no independent minimization of preferences. Minimizing the entire signed rows over extended records and oldest positions mapping to the same predecessor proves exactly

    M f(P) = min_(literal Q projecting to P) T(f o projection)(Q).

This argument includes q=n-t, where full predecessors have no far vacancy, while frozen survivors still have at least one. It gives a stronger projection than unordered leading-run membership without needing to enumerate every order in the next run: the required prefix length decreases as |R_0| grows.

## Native implementation

[ordered_run60.cpp](../sims/ordered_run60.cpp), blob da5a65561ca456c79544afca760d32e9e7d53230. It precomputes lexicographic partial permutations by age mask; assigns nonleading frozen ages to q+1 labels; and incrementally builds all shifted base-q codes. For j>1 the leading mask and prefix rank are unchanged under newest insertion and shift by one under oldest insertion, so appending/prepending a nonleading digit gives direct addresses. For j=1 the leading mask becomes the union with R_1 and the inserted age; prefix ranks are computed in the union. Enumeration by frozen R_0 mask partitions partial outputs and nonleading-oldest outputs into disjoint address blocks. Leading-oldest outputs can cross these blocks and use atomic minimum. Their age-0 bit is set, whereas all nonleading-oldest outputs have age-0 bit clear, so there is no overlap with ordinary writes. Sentinel checks assert exhaustive coverage of every stored state. Partial layers update in increasing length, reading unmodified next layers; a separate full output vector preserves synchrony.

The native solver restricts n<=50,t<=12,q<=9, q<=n-t, K<=t. Scores are bounded signed int16, exact integer rows bounded by n*32760, and downward reciprocal division is asserted valid using 2*C*d^2<2^32 (see A43's proof). Positive scaling products preserve the rigorous lower bound on the literal signed transfer. Initial hazard R is exactly |R_0|. Standard signed all-state and empty-state positivity propagation applies. 

Independent [literal oracle](../sims/check_ordered_run60.py), blob 5e314f5fb890f225ba28e902c03eb1d7a5bd1cff, enumerates actual chronological queues and preference letters, independently projects queues, and compares initialization and random signed whole-row minima. PASS: 151 configurations, 7,291 projected rows, 26,882 literal queues, n=2..7, t<=4, all q through n-t, K in {0,1,2,t} as applicable.

Reproduce from the problem directory:

    g++ -O3 -march=native -std=c++20 -fopenmp -DORACLE sims/ordered_run60.cpp -o /tmp/ordered_run60oracle
    python3 sims/check_ordered_run60.py /tmp/ordered_run60oracle
    g++ -O3 -march=native -std=c++20 -fopenmp sims/ordered_run60.cpp -o /tmp/ordered_run60
    OMP_NUM_THREADS=2 /tmp/ordered_run60 19 10 5 3 1 124 100 100
    OMP_NUM_THREADS=2 /tmp/ordered_run60 19 11 4 2 -1 124 100 100

The latter two are exploratory exact configurations (full states 266,007,045 and 230,572,390), not claimed successful certificates. A failed robust bound is not a counterexample to the literal inequality. This new operator is mathematically exact at one step and useful for adaptive dense-street trials. No original-solution increment.

# Exact bounded witness-span theorem through seventeen descents

Agent46, 2026-12-04. **Author-level computer-assisted companion to Conjecture 7.3; independent A/B and scoped priority pending.** No new original count. The unrestricted conjecture remains open. This method counts exact arithmetic witness candidates, rather than relaxed level profiles.

## Theorem

Let W_K count those witnessed up-steps admitting at least one witness interval with at most K intervening down-steps. Then

    W_17 <= D

for every finite unit-step walk, with no bound on total length or total descents. In particular Conjecture 7.3 holds whenever D<=18, or whenever all witnessed endpoints have a witness of span <=17. Any unrestricted counterexample must have D>=19 and at least W-D witnessed endpoints having **no** witness with <=17 descents.

In fact the certificate proves an exact inequality for a stronger relaxed count on arbitrary finite sequences of nonnegative integer run lengths.

## 1. Relaxed arithmetic candidate patterns

Use the [exact down-index formula](active-label-packing-agent46.md). Let a_j be the number of ups after the j-th down and before the next down (or the word ends), j=1,...,D. The initial up-run a_0 need not be included. A witness from run i to run j has k=j-i odd and positive. Write b for the number of remaining ups in run i at its starting point, and e for the offset of its target up-step within run j, counting from zero. For interior run counts x_p=a_(i+p), p=1,...,k-1, the necessary and sufficient equations are

    T=(k^2-1)/2,
    kb + sum_(p=1)^(k-1) (k-p)x_p = T,
    b+e+sum_(p=1)^(k-1) x_p = k+1,
    0<=b<=a_i, 0<=e<a_j.

These are a rearrangement of the exact formula. All variables are integers. In particular k=1 gives b=0, e=2.

Relax only the condition b<=a_i, retaining b>=0. For a finite sequence a_1,...,a_D define R_j to count distinct offsets 0<=e<a_j for which there is an odd k<=min(K,j) and an interior suffix x=(a_(j-k+1),...,a_(j-1)) satisfying the two equations with b>=0. Every actual span-K endpoint is counted, perhaps along with fictitious endpoints. We prove sum R_j<=D for K=17.

For each odd k, enumerate all nonnegative vectors x of length k-1 with sum<=k+1 and weighted sum<=T. Compute b=(T-weighted)/k if divisible, and e=k+1-b-sum. Retain iff e>=0. The pattern x emits offset e when it is a suffix of the history preceding run j. The empty pattern emits e=2. Cap every run length at K+2: no interior count exceeds K+1 and every possible e<=K+1, so capping preserves candidate count exactly. This makes the alphabet {0,...,K+2} finite.

## 2. Compact suffix automaton

For each pattern (x,e), discard it if e=2, already emitted by the empty pattern, or if a strictly shorter suffix pattern emits the same e. No candidate is lost: repeatedly shorten until an undiscarded pattern or the empty pattern is reached. The compact generator checks shorter even-length suffixes by accumulating their unweighted and reverse-weighted sums, applying the identical two equations. No heuristic pattern selection is used.

Construct the prefix trie of the remaining interior patterns. A state is the longest suffix of the scanned run history that is also a trie prefix. Standard failure links give all suffix matches. At each state v the emitted bitmask O(v) is the union of offsets at that state and its failure ancestors, including bit 2 at the root. When the next capped run length is c, the exact relaxed candidate count is popcount(O(v) restricted to offsets <c). The next state g(v,c) is the longest trie-prefix suffix after appending c. Define edge weight

    w(v,c)=popcount(O(v) & ((1<<c)-1))-1.

A complete proof certificate consists of a nonnegative integer potential P on the finite state set such that

    P(g(v,c)) >= P(v)+w(v,c)                     (all states and symbols).

The supplied checker generates the potential by monotonically raising entries, but the proof relies only on the final independent verification of every edge inequality.

**No finite-boundary error is needed.** Start at the root and scan a_1,...,a_D. Exactly sum R_j-D is the resulting path weight, because a suffix of length k-1 can appear only after at least k-1 symbols. Append the single capped symbol K+2. No nonempty interior pattern contains it, so the resulting state is the root. Every state emits offset 2, and K+2>2, so the appended edge weight is nonnegative. The extended path is closed, hence its total weight is <=0 by telescoping the potential. Therefore sum R_j<=D. This proves W_K<=D directly for finite words, including D=0.

## 3. Exact certificate and resource-efficient implementation

[Standalone C++17 checker](../sims/bounded_span_compact_agent46.cpp). For K=17 the exhaustive generator examined 61,396,036 admissible arithmetic patterns (including the empty k=1 pattern). The empty and dominated patterns number 24,803,699; remaining stored patterns 36,592,337. Their compact trie has 122,800,128 states. It uses a unary prefix-free code 1^a0 for each symbol a, left-aligns the concatenation in a 64-bit key (at most 2K bits), and stores pattern length and output offset in the low 12 bits. Numeric sorting groups each trie prefix contiguously, placing a terminal prefix before its extensions, even if the extension consists of zeros. The trie is built by recursively grouping the next symbol; each node's children occupy a contiguous block, addressed by a bitmask and population count. Failure links are built breadth-first and output masks propagated from smaller-depth suffixes. This avoids a dense transition table.

The queue relaxation starts all potentials at zero and processes precisely the positive improvements; the program aborts without certification if the small integer range is exceeded. The final pass checks every state/symbol edge explicitly unless P(v)=0 and O(v) has at most one bit, in which case w<=0 and P(g)>=0 make the inequality immediate. All indices and arithmetic are bounded for K=17; keep assertions enabled.

Reproduce:

    g++ -O3 -std=c++17 problems/recaman-witness-descent/sims/bounded_span_compact_agent46.cpp -o /tmp/bounded-span
    /tmp/bounded-span 17

Actual output:

    PASS relaxed K=17 raw_patterns=61396036 dominated=24803699 states=122800128 edges=2456002560 explicit=1430265780 trivial=1025736780 updates=20855652 maxpotential=6

The run also checked K=13 using the compact implementation, with 751844 states and 12029504 edges. An independent dense nonminimal trie implementation passed relaxed K=15 (14634864 states, 263427552 edges, max potential 5) and exact nonrelaxed K=13 (17822769 states, 285164304 edges). K=17 compact run took approximately four minutes locally and about 2.1GB resident memory; larger K have not been certified. The mathematical reduction is separate from the computational certificate.

## 4. Further structural reduction and a rejected heuristic

Write x_p=1-a_p and S_j=max(0, max over suffixes of a_1,...,a_(j-1) of sum x_p). Equivalently S_j is the number of unpaired zero-up runs in a stack: a zero run pushes one credit, and a run a>=2 pops min(S,a-1). The stack size is the previous maximum of cumulative surplus sum(a_p-1) minus its current value.

For any arithmetic candidate, b+e=2+sum x_p, so e<=S_j+2. More strongly, for k>=3 write s_l=sum_(d=1)^l x_(j-d), l=1,...,k-1. The weighted equation gives

    sum_(l=1)^(k-1) s_l = k e - (3k+1)/2.

Since every s_l<=S_j, e<=S_j+1 for k>=3: if e>=S_j+2, the RHS is >=k S_j+(k-1)/2>(k-1)S_j. The only possible offset S_j+2 is the short offset 2 when S_j=0.

A run with a_j>0 receives its own descent credit and min(S_j,a_j-1) distinct popped zero-run credits. If a_j-1<=S_j these cover every possible witness in it. If a_j-1>S_j, all but the last two possible offsets (last three when S_j=0) are covered by the popped zero credits, so excess can occur only at a new record of cumulative surplus, and is at most one for S_j>0 or two for S_j=0. This locates the remaining global charging problem at record-near offsets. It is not a proof of W<=D.

One tempting internal-slack assertion is false: a standalone zero-area rise-two witness interval with k odd descents need not have at most (k+1)/2 witnessed endpoints. At k=15, the word DDDUUUDDDUUUDDUUUDUDUDUUDUUUDDDU has length 32, D=15, final height 2, total pre-step height sum 0, and nine witnessed endpoints, at zero-based up-step times 5,11,16,18,20,23,26,27,31. The corresponding starts are 2,8,13,7,1,12,19,24,0. Thus the apparent small-k bound through k=13 is not a universal induction premise. Do not extrapolate it.

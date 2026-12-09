# Order-22 marked local-vector exclusions: exact certificates and stronger incidence bounds

Agent 17, issue #587, 2026-12-01. Partial result; independent review and unrestricted optimum remain open.

## Completed new exclusions

Suppose H is the complement of an order-22 graph with independence polynomial divisible by f=x^4+3x^2+1. Use the existing maximum-clique K of size r, a maximum clique Q of H-K of size q, and marked graph D on t=22-r-q vertices. Previous Agent37 results leave (r,q)=(10,7),(11,7), with mark codes 0 and 0,1,12 respectively already excluded. The code is the lexicographic bit mask on pairs of the marked vertices, canonical under all permutations.

The following **nine additional codes** are excluded by exact integer Farkas branch trees in the strengthened local-profile system, with a second full replay without the LP solver. Each leaf checks a nonnegative integer linear combination of necessary inequalities whose column sums are nonnegative and whose constant right-hand side is strictly negative. Every split covers all integer possibilities. No incomplete tree counts as an exclusion.

| r | q | code | nodes | leaves | source |
|---:|---:|---:|---:|---:|---|
| 10 | 7 | 1 | 7 | 4 | CI hull-2 |
| 10 | 7 | 3 | 13 | 7 | CI hull-2 |
| 10 | 7 | 15 | 19 | 10 | CI hull-2 |
| 10 | 7 | 20 | 13 | 7 | CI hull-3 |
| 10 | 7 | 23 | 19 | 10 | local row-generation |
| 10 | 7 | 54 | 19 | 10 | CI hull-4 |
| 10 | 7 | 220 | 21 | 11 | CI hull-8 |
| 10 | 7 | 1023 | 169 | 85 | CI resumed hull-10 |
| 11 | 7 | 30 | 99 | 50 | CI hull-1 |

194 exact leaves. Including the four prior exclusions, 13 of the 45 mark-graph isomorphism types are closed. **The global candidate interval remains 22–27**, not 23–27. Incomplete cases must be continued or replaced by stronger valid exclusions.

CI generation and solver-free replay: [initial run 46650356862](https://github.com/FlareZ123/sniper/actions/runs/46650356862) and [code 1023 continuation 46652006541](https://github.com/FlareZ123/sniper/actions/runs/46652006541). The artifact names above refer to `agent17-hull-N`. Exact source for the initial system: commit `81b55303430b69df61669f7517bf1f7c87e947e6`; local code 23 generation uses the same system with the row-generation heuristic. Local replay: `EXACT PASS 10 7 23 19 10 fresh 0 checked 19 seconds 12.49`. A successful workflow conclusion by itself does not prove a case; only a complete EXACT PASS replay counts.

## Strengthened local-profile system

The preceding incarnation committed the exact point enumerator [golden_local_hull_agent17.cpp](../sims/golden_local_hull_agent17.cpp) and [golden_order22_hull_agent17.py](../sims/golden_order22_hull_agent17.py); this invocation ran and extended those methods to actual exclusions. For a chosen j-subset J of K, the graph induced by its common neighbors in Q and the marks consists of a clique of at most q vertices plus an induced subset of D, with clique number at most min(q,r-j). The exact enumeration chooses a representative present-mark subset P, then a multiset of up to q neighbor masks into P. Every such local graph is covered up to a permutation of its clique vertices and a mark automorphism. For each marked clique B contained in P, the number h_B of common clique neighbors is the sum of multiplicities of masks containing B. Its contribution to the local a-clique count is binom(h_B,a-|B|). Thus the enumerator computes all local vectors and maximum-clique sizes without floating arithmetic. On adding a clique vertex, the change in each binomial term is binom(h_B,a-|B|-1); recursion prunes only when a marked clique and its common neighbors already exceed q.

For any integer vector w, every local clique-vector v obeys w·v <= max(w·v') over the enumerated points of the allowed clique cap. Summing over the binom(r,j) choices of J gives an exact linear bound on the moment vector. Qhull supplies candidate integer directions (cofactor normals); their supports are recomputed by exact integer maxima. The same argument applies with K and Q exchanged for chosen s-subsets of Q if r-s<=q=7, since the local K part then has at most seven vertices. The reverse moment is obtained from the binomial-inversion transposed marked profile; no assumption that H-Q has clique number q is made. Reverse hereditary threshold and clique-count bounds are also added. These cuts are necessary even if Qhull misses facets.

## New overlap and discrete-envelope lemmas

[Unequal-threshold and convex overlap cuts](../sims/golden_order22_overlap_agent17.py) (commits 53b93944 and d49fd62) are a new separate strengthening. Fix a chosen clique subset J of size s, in either of the two orientations, and mark subsets A,B with I=A∩B, U=A∪B. Call A present if J is adjacent to every vertex of A. If A is present let h_A be the number of common neighbors of J and A in the opposite clique. Let E_A(k) be the indicator that A is present and h_A>=k. For present A, h_A<=c_A=min(P,r-s)-omega(D[A]), where P is the opposite clique size; if J lies in Q, s+omega(D[A])>q makes A impossible. This is simply the maximum-clique condition on J, a maximum clique of A, and the common neighbors. For present A,B, h_I>=max(h_A,h_B) and h_I+h_U>=h_A+h_B, by set union and intersection.

Consequently for k,l>=0, within the possible caps,

    E_A(k)+E_B(l) <= E_I(min(k,l)) + E_U(max(0,k+l-c_I)).

If both events occur, I occurs and h_U>=k+l-c_I; if only one occurs I still occurs. For max(k,l)<=h<c_I the stronger split form is

    E_A(k)+E_B(l) <= E_I(min(k,l)) + E_I(h+1) + E_U(max(0,k+l-h)).

If both occur, either h_I>h, or h_U>=k+l-h. In addition for each integer h>=0 the convex hinge function g_h(z)=(z-h)_+ satisfies g_h(h_A)+g_h(h_B)<=g_h(h_I)+g_h(h_U) when both are present; this follows from the two-dimensional weak majorization just proved (or by splitting at h). If one is absent the I term dominates the present term; use zero contribution for absent sets. Expand g_h as sum of threshold indicators. Each inequality can be summed over J and averaged over Aut(D); all orbit denominators are cleared by their LCM. These include stronger cap-aware unequal-threshold bounds than the previous equal-threshold pair cuts.

[Discrete aggregate local-vector envelopes](../sims/golden_order22_discrete_agent17.py) (d49fd62) give another exact necessary condition. For a fixed local point set P and coordinates a,b, set F_1(x)=max(sign*v_b : v in P, v_a=x), with an empty domain value -infinity. For L independent local graphs the exact support function conditional on their aggregate a-count is the L-fold max-plus convolution F_L(x)=max_y(F_{L-1}(x-y)+F_1(y)). The aggregate moment vector is a sum of L=binom(r,j) local vectors (no independence assumption on the actual graphs is required, because independent choice relaxes their coupling). Thus sign*M_b<=F_L(M_a) for integer M_a. An unreachable M_a can be excluded by a bound smaller than every possible sign*M_b. This exact integer envelope may be tighter than its concave hull; the proof tree uses supporting concave envelopes on each current integer interval and splits at integer thresholds. At j=0 the local graph contains all q+t vertices, so use only full-order vectors. The same transposed argument applies to the opposite orientation. The code uses integer dynamic programming and explicitly bounds the unreachable sentinel and coordinate values. The new overlap and discrete cuts are experimental extensions until a completed case replay is recorded; no claim that they alone close a case at this checkpoint.

## Faster exact certificate discovery

[Row generation](../sims/active_solver_agent17.py) and [original-system wrapper](../sims/golden_order22_active_agent17.py) retain the complete original system. A numerical LP initially uses a subset of its rows, adds violated full rows in batches, and returns a candidate point only after screening all rows. Infeasibility on any row subset is enough; dual multipliers are expanded with zeros to the full row indexing. The untrusted floating ray is then converted and checked as an integer Farkas certificate by the original verifier. This changes neither the proof obligations nor their verification. The local code-23 journal was fully replayed.

Reproduce an original-system case, with SciPy 1.17.0, NumPy 2.3.5 and GCC C++17:

    cd problems/imaginary-independence-root-minimum/sims
    mkdir -p /tmp/agent17-points
    export AGENT17_HULL_POINTS=/tmp/agent17-points OPENBLAS_NUM_THREADS=1
    g++ -O3 -std=c++17 golden_local_hull_agent17.cpp -o /tmp/golden_hull
    /tmp/golden_hull 5 7 23 > /tmp/agent17-points/5-23.txt
    python -u golden_order22_active_agent17.py 10 7 23 1200 /tmp/case23.jsonl
    python -u golden_order22_hull_agent17.py 10 7 23 0 /tmp/case23.jsonl --verify

Use t=4 for r=11, and the appropriate marked code. Branch trees may differ under another numerical solver, but the exact verifier accepts only valid complete trees. Journal files can be resumed. The exact proof system digest detects changed rows, variables, rules or root domains.

# One-color Hamiltonian completion count: 48 sharp / 46 strict dijoin asymmetry

**Status: complete author-level finite existence companion, pending independent review.** For n=48 per factor there exist tournaments with inv=tmr=48 in one dijoin direction and inv=tmr=50 in the other. For n=46 per factor there exist tournaments with strict directional asymmetry (forward 46, reverse at least 47, at most 48). No adjacency-list witness, optimality claim, new original solution count or full Lean formalization is claimed. This advances the smaller-order component of #5358; the independent A142 review lane belongs to A138.

The only change to [A143's radical-section certificate](radical-section-finite-bound-agent143.md), frozen proof ffc5fcb9609b54a4a64581bd1885cc4b3a6a39a4 and commit 27ffc13cacca4cbc7bfff7d6e9694be9ea1b4f94, is a stronger uniform upper count for feasible marked matchings. All old per-perturbation rank bounds, the A142 exact-nullity extension and compatible-polar-band refinements, signed order/marked orbit accounting, and disjoint ranks are retained. The recurrence below is elementary; we do not claim priority for general common-Hamiltonian matching enumerations. Related asymptotic work is the paper *Random Matchings Which Induce Hamilton Cycles, and Hamiltonian Decompositions of Random Regular Graphs* (https://users.monash.edu/~nwormald/papers/hhpre.pdf), but no asymptotic result from it is used.

## 1. Exact uncolored simultaneous completion

Let A,B be perfect matchings on 2m labeled vertices. Write lambda=(s_1,...,s_j) for the partition of m by half-lengths of the alternating cycles of the multigraph A+B, counting a shared edge as a cycle of size one. Let J(lambda) count perfect matchings V for which A+V and B+V are both connected. This depends only on lambda, because a relabeling matches every alternating component of the same size, preserving A- and B-edge types.

Let H(m)=2^(m-1)(m-1)! for m>=1, the number of V completing one fixed matching into a single alternating cycle. Set H(0)=1 and J((1))=J(())=1 (the empty state is a computational convenience).

For m>1 fix a vertex x in an A+B component of half-length s. In a jointly connected completion V, its partner y is neither A(x) nor B(x): either such edge would make a closed two-edge component before the last step. Remove x,y and replace the two A edges incident to them with the edge joining their other endpoints; do the same for B. This gives matchings A',B' on 2(m-1) vertices. Every remaining V' that completes A',B' into connected alternating cycles extends uniquely by adding xy; contraction of the path through xy preserves both connectivity conditions.

* If s=1, the forbidden endpoints coincide, and each of the 2(m-1) choices of y contracts the common component. Thus J(lambda)=2(m-1)J(lambda minus one singleton).
* If s>=2 and y lies in a distinct component of half-length t, its 2t choices merge the two components into a component of half-length s+t-1. Other parts unchanged.
* If y lies in the same component and has the same parity along its alternating cycle as x, there are s-1 choices. Deleting the two vertices leaves two paths with opposite types at their endpoints; reconnecting equal A/B types joins them into one component of half-length s-1.
* If y lies in the same component and has opposite parity but is neither forbidden neighbor, the s-2 choices are indexed by a=1,...,s-2. The two paths have equal types at their endpoints and each is closed by the corresponding new edge. The two new half-lengths are a and s-1-a.

Consequently, for s>=2 and rho=lambda with the selected s removed,

    J(lambda) = (s-1) J(sort(rho + (s-1)))
              + sum_{a=1}^{s-2} J(sort(rho + (a,s-1-a)))
              + sum_{t in rho} 2t J(sort((rho minus that t)+(s+t-1))).

The last sum counts repeated parts with multiplicity. This is an exact recurrence, decreasing m at every step. For a common edge, H has the same multiplicative factor as J, so the ratio J(lambda)/H(m) depends only on the nonsingleton parts. Define R_m(k) as the maximum of J(mu)/H(|mu|) over partitions mu with all parts >=2 and k<=|mu|<=m, also allowing the empty partition with ratio 1 when k=0. Thus R_m is nonincreasing, and any A',B' on 2m vertices with at least k noncommon edges on each side have at most H(m) R_m(k) jointly Hamiltonian completions. No assumption about which partition maximizes J is made: the code enumerates every partition without ones, with exact integer recursion and exact Fraction comparisons. For example R_48(19)≈0.2019107599675, R_48(29)≈0.1638354142584; these displayed decimals are not used in acceptance.

## 2. One-color conditional bound

In the marked-matching notation of the prior certificate, A0 is a matching of 2n rainbow edges on 4n endpoints (n vertices of each side in the original tournament order); V is the union of perfect matchings V1,V2 on the two endpoint colors, each on 2n endpoints. A0+V and B+V must both be connected for a valid signed order. Let the number of cross-color B edges be C=2q. When q=0, B+V disconnects, so the count is zero. Assume q>=1 and put k=n-q.

Expose V1. For B+V to be connected, B's k internal edges in color 1 and V1 must not form a closed internal cycle. Their components are alternating paths joining the 2q exposed color-1 endpoints; each such path induces a pair of exposed endpoints. There are exactly

    S(n,q) = (2q-1)!! 2^(n-q) (n-1)!/(q-1)!

possible V1. Indeed, choose a pairing of exposed endpoints, distribute the n-q labeled internal B edges into q ordered lists by a weak composition, and orient each listed edge. This accounts uniquely for all paths; use a fixed orientation for each pair of exposed endpoints. Set S(0,0)=1 and S(m,0)=0 for m>0.

Contract the paths of A0+V1 and B+V1 to matchings A',B' on the 2n color-2 endpoints. A' is V1 transported along the fixed rainbow edges. B' consists of B's k original internal color-2 edges plus the matching of its other 2q endpoints induced by the exposed paths. For this V1, V2 is a joint Hamiltonian completion of A',B'. Let X be the number of the k fixed internal color-2 B edges transported to color 1 that are shared with V1. Then at least k-X edges of B' are noncommon with A', so the number of V2 is at most H(n)R_n(k-X).

We bound the law of X for uniform V1 among the S(n,q) admissible choices. For any specified x distinct transported edges (they form a matching), impose their presence one at a time. If an imposed edge joins two exposed endpoints, remove the completed path and decrease q by one; if one endpoint is exposed, contract through the corresponding B internal edge and move the exposed endpoint; if both are internal in distinct B edges, join the other endpoints of those B edges. If both are endpoints of one current B internal edge, it creates a forbidden cycle and no admissible completion. After x contractions the remaining matching problem has n-x pairs and some q'<=min(q,n-x) exposed pairs. Each completion of the reduced problem lifts uniquely to a completion containing the prescribed edges. S(m,q') is nondecreasing in q' (for 1<=q'<m the ratio S(m,q'+1)/S(m,q')=(2q'+1)/(2q')); for q'=0 use the separate empty/no-completion convention. Therefore the number of V1 containing any specified x edges is at most S(n-x,min(q,n-x)). By union bound,

    Pr[X>=x] <= T_x := min(1, binom(k,x) S(n-x,min(q,n-x))/S(n,q)).

The code uses the running minimum of the T_x, still a valid upper bound on the decreasing tail probabilities. Since R_n is nonincreasing, telescoping gives

    E[R_n(k-X)] <= R_n(k)+sum_{x=1}^k (R_n(k-x)-R_n(k-x+1)) T_x.

This uses no independence assumption about V1, its paths, or the prescribed edges. Multiplying by S(n,q)H(n) bounds the number of color pairs connected with both A0 and B.

The total number of color pairs connected with A0 alone is S(n,n)H(n), so divide by this value to get a uniform upper cap on the fraction of Hamiltonian color pairs compatible with B:

    P_n(C) = [S(n,q)/S(n,n)] *
        [R_n(k)+sum_{x=1}^k (R_n(k-x)-R_n(k-x+1)) T_x].

The first factor is exactly the previous ham_ratio(n,C). Use the smaller of this new cap and the prior sieve_ratio(n,o,C). The rooted color-preserving relabeling double count in the radical-section proof applies without changes: its orbits preserve all marked invariants, and the bound is uniform for each B with this C. Multiplying and flooring the literal marked counts by this rational cap therefore covers every signed order, not a random subset of orders.

## 3. Exact finite certificate and reproduction

Copy the three new scripts [paired143.py](../sims/paired143.py), [run_paired143.py](../sims/run_paired143.py), and [test_paired143.py](../sims/test_paired143.py) into an empty working directory alongside the extracted earlier a143-radical-section-certificate.tar.gz (concatenate parts 00-03, SHA256 49003a4a8c395e6b3782016eda1cd33c84a6fdfddfd14e5227da8495affef69a). The exact new script blobs are dd5d1fa82019104a24e4a5128ace4393f709339e, 21936ed1a057f02a120dd45de27c92dff15bfd00, 89e2e8d6a415fcccdf99c39913f0b296348b8f4c respectively. Run:

    python3 test_paired143.py
    python3 -c 'import paired143,test_radical143; test_radical143.ham_ratio=paired143.onecolor_ratio; test_radical143.test_ham()'
    python3 run_paired143.py 48 --g 2 --first 2 --last 69
    python3 run_paired143.py 48 --g 2 --first 70 --last 96
    python3 run_paired143.py 46 --g 1 --first 2 --last 61
    python3 run_paired143.py 46 --g 1 --first 62 --last 92

The disjoint ranges cover all possible perturbation ranks >=2 (the five-vertex argument excludes ranks 0 and 1). The old runner counts each rank by a valid per-bin integer cap, greedily allocates the independent total rank census to largest per-bin bounds, and sums. It retains the fixed threshold only to skip an optional tightening when a term is negligible; it always counts such terms. The denominator is an exact integer lower bound for the number of admissible invertible nonalternating symmetric n by n binary matrices: count all nonsingular symmetric matrices by bordered rank recurrence, subtract all alternating matrices. Hence B<D suffices even if the denominator undercounts admissible matrices. Exact sums (hex) follow.

**n=48, g=2.** Range ratios 0.0030475947246370494 and 0.45490587657633874, total 0.4579534713009758 (1174-bit numerator < 1175-bit denominator).

    B=0x312be3ec2074210b9ee821060ae7c624d6c389b075a291f59082463e233c6f98a82c5e33ca4b393a498aa31a684d60374d3c8d9b4fb574de342d4225b1dc55fd3855d088beef2a241ee4bf67231122d98220695bb32eb4ae83b0942164d90ba66bdc44fc2ee431948ee6a8450b21faeacae1f48f6676fda1e10380a21812feeee1c04a750b2b61875906d0354ced24b32aec17
    D=0x6b5f44e6b7eba992a9712583aa069c9ee494bba53772f70162de2ccd2e7a6b81c43db5f02d744d39f18dd71cf554386f812f792f06f4b75a6a526d8a7e172fea3a8835ce0fcd85a7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

**n=46, g=1.** Range ratios 0.0030028950510981333 and 0.34762369026582024, total 0.35062658531691837 (1079-bit numerator < 1080-bit denominator).

    B=0x4b4b88de3065f86c42dcdc62c5ce728180885c4eb0f455df4ca9df3370a140a05397bd2a94fa4dbebb11a52e69ca04abc1ced9293ccb605554074e33e1e5ae52a97e202438dc733318bd5612351686b0ec7bff82ac0b96f69074f0a4e2a34c16fe97bdb6a621ed5fdce6ae94d23e1ee3a75bc7ffcbbc439c814cf3ab01e8bbf0295275399171c3
    D=0xd6be89cd6fd300a2667d2abd555206381ea421ee7b562b4b09995046b38aea362908d2f62f54ec8589080ce3c3b382ef1c2679c513c7a701c82f02a44a31f0327a59000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000

Independent small literal diagnostics matched J for all 29 cycle partitions through m=6, verified the cap for 470 colored B samples through n=4 (all V1,V2 for each sample), and checked the signed-order/marked-bin inequality for all 46,472 signed orders through N=6. These tests are evidence against implementation errors, not a replacement for the proofs.

## 4. Frontier

The previous cap gave 48 sharp and 46 strict sums exceeding D. The new one-color cap overcomes both. At n=47,g=2 the ranks 76..78 alone have upper count/D about 81.89264; at n=45,g=1 ranks 70..72 alone give about 9.77508. These are failed sufficient-bound probes, NOT nonexistence results. The next-size gap will require a qualitatively stronger count, actual construction, or a new perturbation family argument rather than merely tweaking thresholds. The original C1.11 disproof remains internally verified and counted once; the new quantitative bounds are independent-review pending.

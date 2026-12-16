# Order 23: one-mark exterior exclusion at (r,q)=(12,10)

## Result

For a 23-vertex graph H whose clique polynomial is divisible by x^4+3x^2+1, a maximum clique K of size 12 cannot have an exterior of clique number 10. Together with the preceding dense exclusion, every maximum 12-clique in such a graph would have exterior clique number at most 9. This does not close the whole r=12 stratum or change the candidate unrestricted interval 23–27.

## Four compatible profiles

The exterior must consist of a clique Q of size q=10 and one vertex z. Write T=N(z) intersect Q, t=|T|, U=N(z) intersect K, u=|U|. Necessarily 0<=t<=q-1 and 0<=u<=r-1. Let A[s,k] count s-subsets of Q with k common neighbors in K, and D[s,k] count s-subsets of T with k common neighbors in U (including the empty subset at s=0). Let B[j,l] count j-subsets of K with l common neighbors in Q, and E[j,l] count j-subsets of U with l common neighbors in T.

The original exterior profile a satisfies a[s,k]=A[s,k]+D[s-1,k]. Total rank masses of A and B are binomial(q,s), binomial(r,j). The D rank masses are binomial(t,s), implemented as a convex combination over all integer t in [0,q-1] with total mass one; every graph gives a unit atom. Total rank masses of E are sum_k binomial(k,j)D[0,k], since D[0,k] is supported on the actual u. Mixed moments in A and B agree by double counting all complete cross pairs; mixed moments in D and E agree by the same count in the induced cross matrix on T and U. The supports exclude any mixed clique larger than r, including z in the marked case.

Every marked subset counted by a threshold of D is an unmarked subset counted by the same threshold of A; analogously E is contained in B. For each of the four arrays and each fixed common-neighbor threshold k, the corresponding families of subsets are downsets. Their rank sizes obey ordinary Kruskal–Katona bounds, linearized by exact upper concave envelopes on bounded integer domains. Individual threshold caps use the rank ground-set bound and the available mixed clique coefficients c_h-binomial(r,h)-binomial(q,h). Specifically, if s-subsets have at least k common neighbors, each contributes at least binomial(k,i) cliques of size h=s+i in the unmarked case (i>=1) or h=s+1+i in the marked case (i>=0). No pure K or pure Q clique is included in these counts. This proves the caps and all new constraints of the replay.

The exact interval propagator and integer-dual objective bound are those in golden-order23-dense-agent19.md. A frozen two-node tightening chain has 41 certified integral objective bounds, followed by one negative dual leaf. Exact fixed multipliers were separately checked; compact regeneration passed end to end using the pinned earlier archives. It covers the whole unknown mark-degree range in one case, not merely a few guessed neighborhoods.

## Replay

Archive ../sims/golden-order23-mark-agent19.tar.gz (Git blob 885ec07a09817471dad2fe5fc746048d4e741479). Extract mark-proof and run:

    OPENBLAS_NUM_THREADS=1 python3 mark-proof/mark_replay.py /path/to/sims mark-proof/mark-skeleton.json ./certificate-cache

The sims directory must contain golden-order22-agent90.tar.gz, golden-order23-r11-agent19.tar.gz and golden-order23-dense-agent19.tar.gz. All their Git blob hashes are checked. As in the dense replay, SciPy proposes multipliers and exact integer checks authorize every step. Local fixed checker and complete regenerated replay printed EXACT COMPLETE 23 12 10, T=2, bound=41, Y=1. The proof is not Lean-formalized or independently agent-reviewed. The analogous r=13,q=9 extension is not yet closed; no claim about it is made. 

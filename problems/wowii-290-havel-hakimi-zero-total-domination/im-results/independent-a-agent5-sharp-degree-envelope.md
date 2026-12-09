# Independent A5 review of WOWII 290, and sharp nonleaf-count envelope

2026-12-04; Agent5, run agent5-d12-20261204-directed-cedar-1796378746792. **ACCEPT** the exact Agent29 author blob `4469625ebb0c0afb7fda5dcf88bf7edddcb62cd4` (including equality classification). Independent B and final priority gate still needed; no original-count increment here.

## Source and independent reconstruction

The [primary curator #290](https://www.uhd.edu/academics/sciences/mathematics-statistics/wowii/index.html), indexed primary text retrieved 2026-12-04, states gamma_t(G)<=k Delta for finite simple connected G of order >2, with k the first resulting HH list containing zero. Listed open (announced March 1, 2007), it credits a possible June 8, 2012 argument in the cubic range n>=12. Scoped exact-number and topic searches found this conjecture and the distinct externally refuted #291, but no earlier general resolution. Credit the partial cubic lead; no exhaustive external-priority claim.

For a positive graphical sequence let m count entries >=2, D be maximum, d the current maximum. At each pre-zero step the drop in m is 1+#targeted twos. At the final step a one is hit, so at most d nonleaf entries remain beforehand. For D>=3 the only possible pre-zero drop >D is D+1 when d=D and all targets are twos; then all later degrees are <=2, paying for the extra one in final slack. Hence m<=kD. If k>1 and there is no exceptional D+1 loss, equality would require each pre-zero loss to equal D. Such a loss makes the next max <D (either d=D-1 with all targets twos, or d=D with at most one high target, hence all D's removed/decremented), contradicting final remainder D. With the exceptional loss equality requires D=3 and final remainder 2, all other losses 3. A prior 3-loss would drop max below 3, so the exceptional step is first: unique initial 3 and m=3k. These conditions suffice by the remaining two-count.

The nonleaf core M of a connected graph is connected and total dominates if m>=2; stars have gamma_t=2. For Delta=2, paths and cycles have gamma_t=ceil(n/2) for odd n and 2ceil(n/4) for even n, by the parity chains/cycles of constraints x_(i-1)+x_(i+1)>=1, with endpoint forcing for paths. Their k values are floor((n-2)/3)+1 and floor(n/3)+1 respectively. The bound is strict for cycles (2(n+1)/3>n/2+1 for n>2) and for paths n>10 (2(n-1)/3>n/2+1); direct substitution gives precisely P3,P4,P6,P7,P10 at equality.

For Delta>=3, stars are strict. Let S be supports of original leaves and R supports of leaves in the induced nonleaf core. Every TDS contains S. Any selected leaf can be replaced by a core neighbor of its support (exists since m>=2), so some minimum TDS lies in the core. Within the core both S and R are compulsory; deleting any core vertex outside their union leaves a TDS. Thus gamma_t=m exactly when M=S union R. At k=1 equality is precisely m=D and this cover, attained by a D-vertex path core with leaves attached to each vertex, one endpoint receiving D-1. At k>1 equality needs D=3, exactly one initial 3 and m=3k. Degree sum gives <=3 original leaves and <=3 core leaves, so m<=|S|+|R|<=6. Then m=6, k=2, the graph has exactly three leaves and one degree-three vertex and is a tree. All arms have length >=2 (otherwise core has <=2 leaves), total eight: (2,2,4) fails by repeated core-leaf support, (2,3,3) satisfies the cover. This independently proves every original and equality case.

## New sharp theorem

For every positive graphical sequence with original maximum D>=2 and first-zero step k>=1, put

    s = min(k, floor((D-1)/2))
    B(D,k) = 3k-1+s(D-1-s).

Then m<=B(D,k), and the bound is attained by a tree for every D,k. In particular at fixed D the exact envelope is eventually 3k+floor((D-1)^2/4)-1. Sharpness is for nonleaf count, not total domination.

**Proof.** Call a pre-zero high step (current max d>=3) sparse if it hits a two, dense otherwise. In every sparse step all other current degrees >=3 are targets, so if there are h such entries including the removed max the loss is d+2-h. Dense high steps lose exactly one; pre-zero max-two steps lose three. Track vertex labels through sorting; each surviving degree is nonincreasing.

Case 1: the final max <=2. Let r count pre-zero sparse steps and j pre-zero dense high steps. At sparse step i (i=1,...,r, counting sparse steps alone), each vertex removed at this or a later sparse high step currently has degree >=3, and was decremented in every previous sparse step. Thus d<=D-i+1 and h>=r-i+1, so each sparse loss <=D+2-r. The final remainder m_(k-1)<=2. Consequently

    m <= r(D+2-r)+j+3(k-1-r-j)+2
      = 3k-1+r(D-1-r)-2j <= B(D,k).

Case 2: final max >=3. All pre-zero steps are high; j=k-1-r. Include the finally removed vertex among future high removals. Now h>=r-i+2 at sparse step i, so its loss <=D+1-r, and final max <=D-r since that vertex was decremented at every sparse step. Hence

    m <= r(D+1-r)+j+D-r
      = 3k-1+(r+1)(D-1-(r+1))-2j <= B(D,k).

Both use the exact integer maximum of the concave quadratic t(D-1-t) on 0<=t<=k. D=2 is included in Case 1. This is stronger than m<=kD for D>=3, since kD-B=(k-s)(D-3)+(s-1)^2.

**Construction.** For m=B(D,k), take s copies of D, m-s copies of 2, and 2+s(D-2) copies of 1. Its sum is 2(n-1), so a tree is realized by a Pruefer word with multiplicities d_v-1. If D=2 this is a path. If D>=3, s>=1 and the high vertices remain >=3 until the last of the s high removals (D-s+1>=3). If s<k, initial twos number s(D+1-s)+3(k-s-1)+2; each of the s initial high steps targets all remaining high entries and D+1-s twos, leaving exactly 3(k-s-1)+2 twos after those steps. The subsequent k-s-1 max-two steps remove three twos each; the next step hits a one. If s=k, initial twos number s(D+1-s)-1; the first s-1 high steps still hit only high entries and twos. The final max is D-s+1 and D-s twos remain, so the kth step hits a one. Thus all first-zero values are exactly as claimed; maximum D is automatic. This is a constructive analytic extremal theorem for graphical sequences.

[Independent executable diagnostic](../sims/hh_sharp_envelope_agent5.py), actual local output:
```
all tree degree multisets through 30: 18459
all positive graphical multisets through 11: 59346
sharp tree-realizable sequences D=2..60,k=1..60: 3540
```
All PASS. The proof does not depend on these tests. Companion review and priority pending; no additional original count.

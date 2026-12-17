# Forced-low and sparse degree-three extension (Agent13)

Author-level extension of [degree-priority-agent13.md](degree-priority-agent13.md), December 15, 2026. All statements below are for the ceiling quartile q (hence also the original 4-divisible case). No full original problem solution or novelty increment.

## Result

Let b count degree-three vertices, a count vertices of degree at most two, and M denote maximum degree multiplicity. The bound gamma_2+1 <= M(q+a) holds in the following additional regimes:

* a=0, q=4, b<M.
* a=0, q=5,...,18, b<=beta_q M, with beta_q respectively 11/20, 3/10, 3/20, 1/20, 1/100, 1/10000, 1/100, 1/20, 3/25, 1/5, 7/20, 1/2, 13/20, 4/5.
* a=2, M>=11, every q (q<=3 and q>=19 already covered by A89/A8).
* a=1, q=5, M>=9.

These are unbounded-order statements, not sampled graphs. The original a=0,b=M,q=9 obstruction is still open. In particular the sparse-degree-three result for q=10 is a small positive neighborhood of the previous degree-four theorem, not a closure of the entire degree-three case.

## General inequality

Let F be the set of a low-degree vertices and let H=G-F. Throughout, d(v) means the original degree, including neighbors in F. Suppose b/M<=beta<=1 and a/M<=A. For q>=4, at least ceil(n/4) vertices have degree <=q, so
    |H| <= 4M(q-3)+4b+3a <= MN, N=4(q-3)+4beta+3A.
The Tutte-Berge/max-cut construction on H proves gamma_2(G)<=a+nu(H): select F and a Tutte-Berge separator S of H, and in each component of H-S select the smaller side of a maximum cut. Every outside vertex has original degree >=3; if it has 0,1,or >=2 neighbors in F union S, its internal degree is respectively >=3,>=2,or irrelevant, so it has at least 2,1,or 0 selected neighbors across the cut. The size is at most a+|S|+sum floor(|C|/2)=a+nu(H). Thus if nu(H)<M(q+a)-a we are done, and otherwise the number U of unmatched vertices satisfies
    U/M <= K=N-2(q+a-A).
A negative K already proves the desired strict inequality. The case q=4,a=0,b<M is immediate from this matching bound: |H|<=4M+4b<8M.

Fix a maximum matching of H maximizing the sum of the *original* degrees of unmatched vertices, so every mate of a neighbor in H of an unmatched u has original degree <=d(u). Opposite endpoints of a matched edge cannot have distinct unmatched neighbors (length-three augmentation). Sample as in the earlier degree-four proof: p,p,z=1-2p on the two endpoints/neither of each matched edge, and independent Bernoulli p on every unmatched vertex. Also sample *virtual*, independent Bernoulli p indicators on F. Physically include all of F in the eventual set, regardless of those indicators. The virtual sampling allows all neighborhood formulas to use the original degree; F is never a bad endpoint needing repair. The seed cost is at most a+p|H|. Write t=1-p. For a high vertex with r=1 if matched and r=0 otherwise, j complete other matched edges in its neighborhood, and k=d-r-2j singleton neighbors, the probability of being virtually unseeded and having at most one virtual seed neighbor is
    h_r(d,j)=(z if r=1 else t) z^j t^k [1+(2j+r)p/z+kp/t].
Let H_r(d)=max_j h_r(d,j), nonincreasing by the neighbor-deletion argument of the preceding proof.

For each complete matched edge xy in the neighborhood of an unmatched u, the disjoint complete-edge repair works exactly as before. In the union of external neighbors other than u there are L distinct vertices, where 1<=L<=2d(u)-4, and L>=2 unless both endpoints have original degree three. Its probability of no virtual seeds is at least z^(d(u)-2), and that of exactly one is at least L p/t times its zero-seed probability. Conditional on the edge endpoints both absent, either u is the only external seed or exactly one of the other external neighbors is seeded while u is absent. Thus saving >=(1+L)p z^(d(u)-1). Use the old 3p z^(d-1) allowance, but charge back at most p z^2 per complete edge whose endpoints both have degree three. Such edges are disjoint, at most b/2. Total extra cost normalized by M <= beta p z^2/2. These repair events and the unmatched pair events below use disjoint endpoint families; a repair vertex that is already included, including one in F, only reduces the cost.

As before define E(d,j)=h_0(d,j)-H_1(d)-3jp z^(d-1); only positive E types of degree <=D participate in nested unmatched pairing by a common neighbor, with pairing thresholds d=3,...,D. The exact same pair success formula b(i,j,e,k) from degree-priority-agent13.md applies: common neighbors are singleton blocks, and exclusive neighborhoods have no matched edge between them. Forced vertices are virtual singleton blocks. Pair weight is i-2j+e-2k. Choose nonnegative nonincreasing W_d, with W_(D+1)=0, satisfying b(i,j,e,k)>=(i-2j+e-2k)W_max(i,e) on eligible pairs.

The new packing bound is
    L_d-P_d <= b+(d-3)M+2a.
Here L_d=sum_{positive unmatched u, d(u)<=d}(d(u)+1), and P_d is the accumulated pair weight. In the proof of the earlier packing inequality, count unmatched vertices, both endpoints of their complete matched edges, and mates of the remaining unpaired vertices' singleton neighbors *in H*. An unpaired vertex's neighbors in F have no mates and must be omitted. This loses at most sum_{v in F}d(v)<=2a incidences in total. All other counted vertices are distinct by the same augmentation and disjoint-neighborhood arguments. Their degrees are <=d by priority, giving the displayed capacity. Telescoping against W_d-W_(d+1) gives an expected unmatched-pair repair saving at least
    sum_{positive u,d<=D}(d(u)+1)W_d - (b+2a)W_3 - M sum_{d=4}^D W_d.

Choose T>=H_0(D+1) and y_d=max(0,max_{j:E(d,j)>0}[E(d,j)-(d+1)W_d-T]) for 3<=d<=D. For unmatched d>D the entire excess is at most H_0(D+1) by monotonicity (do not claim a complete-edge allowance there). Negative E types contribute at most zero. With U<=KM, at most beta M degree-three and M per other degree, the normalized residual sum is at most KT+beta y_3+sum_{d=4}^D y_d.

The ordinary matched-envelope baseline, filling smallest degrees first under the histogram caps, is
    B=A+Np+beta H_1(3)+sum_{d>=4} max(0,min(1,N-beta-(d-4))) H_1(d).
This follows from monotonicity, even when actual b<beta M. Combining all estimates yields
    gamma_2/M <= B + beta p z^2/2 + (beta+2A)W_3
                 + sum_{d=4}^D W_d + KT + beta y_3 + sum_{d=4}^D y_d.
If the right side is strictly less than q+a, integrality closes the case. Note that A is an upper bound on a/M, not an assumption of equality; for fixed q,a,beta every bound above uses only A.

## Exact certificate

Run python3 sims/check_forced_priority_389a_agent13.py from the problem directory (uses the sibling exact h,H,excess,pair functions). D=36. The script clips proposed nonnegative weights by the exact rational pair constraints and preceding weight; once a weight is zero the remaining pair inequalities are trivial. It computes the threshold/residuals and strict bound using fractions.Fraction only, no optimization solver, floating-point proof decisions or graph search. Proposed weights originated in a numerical LP; the exact checker is the proof certificate.

Local run: PASS 30 exact rational certificates, including the two negative-K matching cases. For a=0,b<=beta_q M, normalized strict bounds for q=5..18 are 4.887501163512, 5.893836344654, 6.937592112354, 7.956193035740, 8.989871688407, 9.999676818148, 10.980056389615, 11.956684728870, 12.937488677497, 13.900737542689, 14.945307672998, 15.962311893686, 16.955049688801, 17.928003539766. For a=2,A=2/11 the tightest certified case is q=9 with bound 10.977328337712<11. For a=1,A=1/9,q=5 it is 5.987582350382<6. All displayed decimals are explanatory approximations only; exact comparisons are in the checker. Independent review remains pending. The broad q=9,a=0,b=M gap remains; further refinements of this bound are not automatically a solution of that gap.

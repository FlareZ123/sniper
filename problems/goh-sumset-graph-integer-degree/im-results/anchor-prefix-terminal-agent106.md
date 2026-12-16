# C106 residual: affine-prefix and joint parity-pool reductions (Agent106)

**Status:** new necessary conditions and exact partial-anchor census, not a proof of the unrestricted maximum. This continues A97's [order-106 checkpoint](exact-order106-agent97.md), issue #4282, without repeating its exact periodic theorem, weighted quotient census or the 10,681 already completed ambient rows. The target is to exclude all 5,306 remaining aperiodic rows at the original 12/13 anchor sizes. No increment to the original-solution count.

## 1. Prefix canonical augmentation

Write G=C2 x F_p, p=53. Normalize a size-m anchor B_i containing a 3-term AP by an affine map taking an ordered AP to 0,1,2. Otherwise normalize any ordered pair to 0,1 and forbid completion of a 3-AP during generation. The same affine map applies in both parity fibres and acts on sumsets by doubling the translation; it preserves all row parameters and graph degrees.

Order bitsets by their smallest differing residue, with membership preferred. Choose the most preferred normalized member of each affine orbit. If the increasing-order generation has selected P and fixed all residues below r, every future candidate F has F intersect [0,r)=P. For any affine map phi taking a selected AP (or pair in the AP-free class) to the normalized seed, if phi(P) intersect [0,r) is preferred to P, phi(F) is still preferred to F: adding points to phi(P) cannot reverse a first winning membership bit, and F's prefix is fixed. Reject this branch. At a complete mask use r=p. Every orbit has a canonical member, and every canonical member survives these prefix tests. There is no assumption that the AP class covers every set.

## 2. Joint capacity of a partial anchor

Let P be a selected subset of the anchor B_i, with k=|P|, S=P+P, s0 the prescribed size of the even forbidden-sum fibre, and h=s0-|S|. For x outside P put M_x=(P+x) minus S. Every actual A_i minus P has a=m+c_i-k points, and each requires M_x subset S0 minus S. Thus the sum of its |M_x| is at most hk, since a new sum has at most k preimages. The a smallest values among possible x give a lower bound.

A future B_i point must additionally have its double in S0, and lie in the unassigned suffix; a future C_i point need not satisfy the double test. Hence let E be the remaining B candidate pool (individual translate and double fit the h slots), and F the C pool (individual translate fits). For each x in actual C_i, b in P, at least d_i=max(0,d-min(c_other,p-s1)) good same-parity partners give |(S0+x-b) minus S0|>=d_i. Therefore remove x from F whenever some b has |S intersect (S+x-b)|>s0-d_i. Necessarily |E|>=m-k, |F|>=c_i, |E union F|>=a.

For any new sum v, let its preimage counts in E,F,E union F be e_v,f_v,g_v. It is forced into S0 if any count exceeds the corresponding slack |E|-(m-k), |F|-c_i, |E union F|-a. The total new representation mass is bounded above by the capacities g_v of all forced sums plus the largest g_v among the other h-minus-forced-count sums. Compare this with the sum of the a smallest |M_x| in E union F. These are exact necessary conditions for every extension, not approximate scoring.

An independent local enumeration with these tests, using all original 5,306 rows before the extra tests below, finished:
 
| Anchor size | Canonical masks retained | AP-free retained | Affine-prefix rejections | Pool rejections |
|---|---:|---:|---:|---:|
| 12 | 1,531,194 | 0 | 54,193,640 | 38,083,920 |
| 13 | 536,678 | 0 | 47,985,748 | 43,369,149 |

This establishes exact coverage of a much smaller candidate list but does not mean these masks are realizable, or that the remaining S0/other-B/C extensions have been exhausted. The executable [ambient_anchor106.cpp](../sims/ambient_anchor106.cpp) uses the same canonical rule and capacity tests within the existing exact A97 completion search. Shards assign the size-seven prefix via a fixed 64-bit hash modulo the shard count. Every branch reaches that depth once and belongs to exactly one shard. The unsharded original-row counts above are reference diagnostics, not completion receipts.

## 3. Parity-resolved terminal capacities

Use B_i,C_i,A_i,S_z,U_z for the two fibres (U is the complement of S), with sizes b_i,c_i,a_i,s_z,u_z. An ordinary degree lower bound d implies each x in C_i has at least D_ij=max(0,d-min(c_(1-j)-[i=1-j],u_(i xor (1-j)))) good neighbours in C_j. All tests below use this ordinary lower bound and are also valid when actual degree is larger.

If B+B and B+C cannot be disjoint by Cauchy-Davenport, there is a nonzero step v of parity e with both a B-to-B and B-to-C forward pair. Let L_i={l in B_i:l+v in B}, P_i={p in B_i:p+v in C}, W_i={w in B_i:w+v not in A}; let T_i={x in A_i:x+v not in A}, Y_i=T_i intersect C_i, R_i=|T_i|. Write l_i,p_i,w_i,y_i for corresponding sizes. B_i partitions into L_i,P_i,W_i; R_i=y_i+w_i. For p in P_i every good neighbour y of p+v lies in Y, since y+v in A would give p+(y+v) in S. And p+y lies in the forward terminal set T_S={z in S:z+v not in S}. Thus |Y|>=d, and Pollard bounds the permitted number of such pairs fibrewise. As in A97's row generator, a lower bound on sum l_i is obtained from the number of ordered B+B=B+C collisions divided by bc, using truncated Pollard representation lower bounds. The choice with that many internal pairs still has P nonempty.

**New fibre cap.** For any l in L_k, A+l and A+l+v both lie in S. Their union in parity z has exact size a_(z xor k)+R_(z xor k xor e). Hence R_j<=s_(j xor k xor e)-a_(j xor e). Also R_j>=a_j-a_(j xor e). These constrain both Y populations, not just |Y|. With h=s-a-d, the total union inequality yields |W|<=h.

The terminal sumset fibre z has upper bound Z_z=min(u_(z xor e),s_z-max(CD(a_0,l_z),CD(a_1,l_(z xor 1)))): the first follows by shifting into U, the second because A+L is disjoint from T_S. For every p in P_i, the D_(i xor e,j) good neighbours in Y_j must sum into T_S in fibre z=i xor j, giving both individual and Pollard mass bounds.

**New popular-difference cap.** T_S is disjoint from A+l and its intersection with A+l+v is contained in T+l+v. Consequently outside T+l+v, its parity-z population is at most K_z=s_z-a_(z xor k)-R_(z xor k xor e). For every w=p-l-v with p in P_i,l in L_k, writing f=i xor k xor e, we obtain
 |(Y_j+w) intersect T_(j xor f)| >= max(0,D_(i xor e,j)-K_(i xor j)).
There are at least n=min(p,|P_i|+|L_k|-1) distinct such w by Cauchy-Davenport (here the first p is the prime). If X,Y have sizes x,y and r_{X-Y} is at least L at n distinct shifts, Pollard gives n(L-k)<=xy-k min(p,x+y-k) for every 0<=k<L<=min(x,y). Apply this to both parity populations, also jointly using k0+k1 thresholds and the total lower bound max(0,d-(s-a-R_0-R_1)) on the sum of the two overlaps.

If f=0 then Y_j subset T_j and these n shifts are in the boundary ball of T_j of radius H=R_j-L. Adding zero and taking repeated sumsets, the ball of radius h contains at least min(p,1+floor(h/H)(n-1)) shifts for H>0. Pollard on T_j-T_j gives sum of the first k ball sizes <=k^2 for k<=min(R_j,p-R_j). H=0 and n>1 is impossible for a nonempty proper prime-fibre set.

The [exact integer filter](../sims/terminal_fiber106.py) enumerates all necessary sizes L,P,W,Y under these inequalities. It rejects a row only when no such tuple exists. On the 5,306 original residual rows the terminal test alone excludes seven.

**Additional degree-mass test.** On parity i let f_i(x)=sum_j |(U_(i xor j)-x) intersect C_j|. This is zero on B_i, and at least d on C_i. Its total representation mass is M=sum_j u_(i xor j)c_j. Therefore its k-truncated mass is at most min(k(p-b_i), M-c_i max(0,d-k)). Pollard applied separately to the two convolutions, with thresholds summing to k, gives a lower bound. The individual j convolution likewise vanishes on B_i and is at least D_ij on C_i. The latter test alone excludes two of the original residual rows. The combined script prints the exact exclusions and survivor counts, so overlap is not double-counted.

## 4. Completion search: propagate both candidate C pools

For each fixed B anchor and S0, the original A97 search builds the other B fibre. At partial B_other, let X subset S1 be the mandatory odd sums already generated. Maintain possible C pools in both fibres. Each anchor C point x requires B_other_partial+x subset S1; each other C point y requires B_anchor+y subset S1. Remove an individually over-budget point. If an odd sum is required by more possible C points than the slack in either pool, it is mandatory in X. Iterate.

For a mixed pair c-b within a parity fibre, its cross good neighbours require the odd sumset boundary in direction c-b to be at least the cross-neighbour lower bound. For a mixed pair c-b of opposite parities, the same-parity good neighbours of c give |(S1+c-b) intersect S0|<=s1-D_same; its cross good neighbours give |(S0+c-b) intersect S1|<=s0-D_cross. Replacing S1 in the intersections by X preserves necessity. Remove C candidates violating any of these bounds for a selected B point. Finally trim each pool by the sum of its maximum ordinary same-fibre degree in U0 and its maximum cross-fibre degree using the possible complement F_p minus X, respecting both C quotas. All actual C points remain throughout. The original exact leaf recomputes S and every vertex's degree; no heuristic rejects a candidate.

The original A97 even-sum recursion also receives the representation-mass cap from section 2, using its current exact possible-C pool and undecided sum positions. These changes do not replace the exact leaf test or weaken its completeness.

## Reproduction and limitations

Run from sims:
 
    python3 rows97.py 53 176 37 ambient > rows53.txt
    python3 near_fiber_bound97.py 53 < rows53.txt > rows53-near.txt
    python3 local_prime97.py 53 < rows53-near.txt > rows53-local.txt
    python3 terminal_fiber106.py 53 176 37 ambient < rows53-local.txt > rows53-res106.txt
    g++ -O3 -std=c++17 -DPRIME=53 ambient_anchor106.cpp -o ambient106
    ./ambient106 12 0 1 < rows53-res106.txt
    ./ambient106 13 0 1 < rows53-res106.txt

The [manual sharded workflow](../../../.github/workflows/goh106-agent106.yml) runs the new search on eight shards per size. Each shard must finish and report zero aperiodic witnesses for every surviving row before the outstanding ambient branch can be claimed closed. The C106 result remains open at this checkpoint. The prefix and pool counts above are local exact computation, not a formal Lean proof. The new analytic bounds are proved here; source modification and CI integration still require compilation and full execution. Novelty is relative to the preceding A97 repository search, not an external priority assertion.

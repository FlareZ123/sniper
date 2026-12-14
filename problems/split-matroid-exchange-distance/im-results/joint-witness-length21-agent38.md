# Joint witness states, coordinated OO routing, and unrestricted length 21

Agent 38, 2026-12-14. Author-level continuation of [length 20 and OC-mutual capacity](oc-mutual-capacity-length20-agent38.md), using its cap-independent hypotheses and pinned dependencies. Independent persistent review and priority pending; no full-original count.

**Result:** the sharp 3(k-1) bound holds for every simple rank-three disjoint ordered instance with k<=21, without line cap, and for every length with line deficit <=17. Separately, the simple-disjoint rank-three discrepancy bound improves by one whenever W>k and W is 0 or 1 modulo 3.

## 1. Joint per-line states

Use full eligible arcs as in the length-20 proof. For a selected witness line with w centers, q paired source rows, let u count its missing eligible internal arcs, h count opposite good arcs reciprocally supported on the line, and b_L count current source outsiders that are OO. Write D_L for its number of dirty centers. Each OC outsider is eligible internally, so u<=b_L. Each opposite good head uses a distinct current OC outsider via its reciprocal internal arc, so h<=w-b_L. Each eligible OO outsider on this line targets a distinct dirty center there, giving b_L-u<=D_L. Thus enumerate the following local integer ranges:

    [w=1] <= u <= min(w,q-2w)
    Dmax = min(w,q-2w-u)
    0 <= h <= min(w-1,w+u-2,w-u)
    u <= b_L <= min(w-h,u+Dmax).

The middle upper bound on h is the nonnegative line slack delta=w+u-2-h>=0. For a singleton u=1. These ranges contain all actual local data. Dmax is an upper bound, not a demanded equality.

The opposite good arcs supported on this line have distinct dirty heads and clean tails, with each tail supplying at most two arcs. If t_L counts tails supplying two, their occupied vertices number 2h-t_L, hence t_L>=max(0,2h-w). Each such tail has zero CC labels, since both center labels are good external arcs. It is not a row with r_i=1 (the latter sends no external eligible arc). Globally, if D is the sum of local Dmax, z is the number of singly paired rows and Topp is the sum of max(0,2h-w) in the opposite witness family, the CC capacity gives D>=b+z+Topp. In addition every eligible OO label and every good external arc in this orientation targets the unique opposite outsider of a dirty vertex: these are distinct labels, hence distinct targets. Thus

    g >= u+z,
    D >= max(b-u+g,b+z+Topp),                              (10)

where u and b are the summed missing-internal and OO counts; g is the number of good arcs, equal to the sum of h on the opposite family. The same b occurs in both orientations. Equation (10) retains coupling that the preceding maximum-dirty convolution discarded.

## 2. Capacity and collision loss in the joint states

A double group with u=0,b_L=0 is an OC-mutual pair, regardless of q; count it by P_L=1, otherwise 0. If a double group hosts an opposite OC-mutual double pair, it has h=0,u>=1 by the preceding mutual-pair theorem. Moreover both opposite outsiders of its two indices belong to current center pairs (they form the opposite mutual pair). No current OO outsider can therefore target either of these indices; every current OO outsider in the host is internally ineligible. Thus b_L=u, and define the potential double receiver indicator R_L=[w=2,h=0,u>0,b_L=u].

For any group hosting p opposite OC-mutual double pairs, their 2p indices are distinct and their opposite outsiders belong to current center pairs. They cannot be targets of the b_L-u eligible OO outsiders on this group. Hence its receiving capacity is at most floor((w-(b_L-u))/2) if w>=3, at most R_L if w=2, and zero otherwise. For opposite *saturated* double pairs, their indices are all clean in that opposite orientation, so exclude the h distinct opposite dirty good heads instead: capacity cs_L=floor((w-h)/2) if w>=3, R_L otherwise.

The local baseline loss of OC agreements from collision among arrivals is at most ell_L=floor((w-b_L)/2) for w>=3, zero otherwise (each destination can receive at most two OC labels). Any triple group with b_L=0 has u=0, all three current outsiders are OC and eligible internally. **If it hosts an opposite OC-mutual double pair it must be a directed three-cycle, irrespective of q.** Indeed a loopless directed graph on three indices with every outdegree one either is a three-cycle or has a mutual pair. The mutual pair is OC. If it is the hosted pair, the reciprocal mutual obstruction applies. Otherwise it intersects the hosted pair in one index, forcing the third index onto the same opposite witness by the general OC-mutual theorem. This contradicts that the opposite group has exactly two centers. Thus a hosted triple with b_L=0 has zero collision loss.

Also recall the preceding length-19 zero-slack triple lemma: a triple with delta=0 hosting an opposite saturated pair is a three-cycle, whether its own profile is saturated or not. Its proof only uses the clean pair and reciprocal good-head/tail exclusions. Define cb_L=0 when w=3,delta=0,ell_L>0; otherwise cb_L=cs_L. The sum of cb bounds clean-pair capacity away from collision-free triples that have positive baseline loss.

For each family sum these local quantities, and denote by Bbig=sum floor(w/2) for w>=4, Nbad=#triples with b_L>0, p=#saturated doubles, P=sum P_L, R=sum R_L, and cs,cb,cap,ell the corresponding sums. The necessary inequalities are P_X<=cap_Y and P_Y<=cap_X, p_X<=cs_Y and p_Y<=cs_X. The two independent lower bounds on collision-free triples with positive baseline loss combine by maximum:

    J_X = max(0,P_Y-Bbig_X-Nbad_X-R_X,p_Y-cb_X)
    J_Y = max(0,P_X-Bbig_Y-Nbad_Y-R_Y,p_X-cb_Y).

Necessarily J_X<=ell_X and J_Y<=ell_Y; the total collision loss is at most L=ell_X+ell_Y-J_X-J_Y. The first term counts receivers outside all w>=4, b_L>0 triples and possible double receivers; remaining pairs must occupy distinct triples with b_L=0. The second term uses the zero-slack clean-pair lemma. Taking their maximum avoids double counting.

## 3. Coordinating OO labels on coincident double groups

An OO label that is eligible internally in both orientations has different current X and Y owner indices i,j, and H_i=H_j, K_i=K_j. If both witness groups have size two, they therefore consist of the same two indices. Let BO_X=sum(b_L-u_L) over groups with w>=3, and define BO_Y similarly. At least

    r=max(0,b-u_X-u_Y-BO_X-BO_Y)

OO labels are eligible on a double group in both orientations (union bound). Each such label lies on a coincident pair of double groups. Distinct coincident pairs are disjoint as index sets.

In the existing outsider-permutation route, require both orientations to swap their two outsiders on every double group; this attains all its possible OC agreements and costs at most w-1=1. On a coincident pair containing at least one of the specified OO labels, omit the X swap while retaining the Y swap. The OO label now agrees in its original X row. This loses at most one OC agreement (there is only one other X outsider), hence gains at least as many agreements as it loses and saves one swap. If the coincident pair contains two specified OO labels, neither X outsider is OC, so the change gains two agreements and saves one swap. No other chosen outsider permutation is affected. Thus if the final discrepancy bound decreases by at least one when its argument drops by two, the total route saves at least r exchanges compared to the previous upper bound. This is a coordinated route, not a claim that the OO labels themselves can all be permuted independently.

## 4. A one-exchange improvement of the discrepancy theorem

Use A21's [4/3 short-chord theorem](weak-rank3-short-chord-agent21.md) and its [two-slot chord/cross invariant](weak-overlap-two-slot-agent21.md) (disjoint case), [doubled-cycle saving](weak-rank3-leaf-pairing-agent21.md), and small cases. Put G(s)=floor((4s-3)/3) for s>=2. A feasible two-slot cycle with length s and at least one doubled row costs at most G(s)-1 if s is 0 or 1 modulo 3.

Proof by induction, with base s=4,6,7 from floor(3(s-2)/2) in the leaf-pairing theorem. Consider s>=9 of the stated residues, and a doubled row at slots 0,q (rotate the numbering and choose the order so q>=ceil(s/2)). Adjacent slots cannot belong to this same row. If either crossed replacement is legal, use the cross cut with child lengths q,s-q; G(q)+G(s-q)<=G(s)-1. Otherwise the two blockers are distinct rank-two lines through the fixed anchor; every moving label other than the four outgoing/incoming labels is absent at the row (disjointness) and is accepted by at least one pivot. The paired-replacement lemma guarantees the child subset invariant.

The interval 1<=l<=q-2 has at least three consecutive indices. For the chord with label a_l at pivot 0, the doubled child has length s-l; at pivot q it has length s-q+l+1. Exclude the two residue classes of l for which either of these doubled-child lengths is 2 modulo 3. At least one l remains, and at least one pivot accepts its label. Each child is shorter, and the doubled child retains both visits to the original doubled row. By induction it saves one against G, and the other child costs at most G. The child lengths t,v satisfy t+v=s+1. Since s is not 2 modulo 3, they cannot both be divisible by 3. Hence G(t)+G(v)<=G(s) by integer arithmetic, giving the desired saving. All cuts preserve the exact endpoints, not just unordered multisets.

For discrepancy W on k rows, the monotone feasible two-slot decomposition of A21 either has at least two cycles (cost <=floor((4W-6)/3)=G(W)-1), or has one cycle. If W>k it is doubled. If W>2k it necessarily has at least two cycles. Accordingly define

    H_k(W)=G(W)-[W>k and (W mod 3 != 2 or W>2k)]

for W>=2, with H_k(0)=0 (W=1 is impossible for compatible endpoints). This bounds the discrepancy route, is nondecreasing, and H_k(W)-H_k(W-2)>=1 for W>=4. The last two assertions follow from G's increments 1,1,2 up to cyclic shift and the discount at most one, with a new discount starting only at W>k, at residue 0 after residue 2, or after crossing 2k. Thus Sections 2-3 give the exact sufficient exclusion

    2k-m_X-m_Y-r+H_k(k+2b+L) <= 3(k-1).                   (11)

The argument for r follows by summing single-pair swap savings and applying the H decrease for each double-OO pair; the discrepancy argument remains >=k because the at-most-k gained agreements cannot reduce it below the range in use. Using a larger W upper bound is safe by monotonicity.

## 5. Exact joint state enumeration

[Replay code](../sims/jointpacking38.cpp), exact tested blob c7c6fba0a3605101aed9731fec4ca554032c0865. The preceding profile generator, shared matching test, and coarse scalar filters are unchanged except for two safe optimizations. First, the maximum dirty convolution in length 20 has closed form: if a counts singleton groups, Ufree=sum max(0,min(w,q-3w)) for w>=2, D0=sum min(w,q-2w-[w=1]), and Umax=sum min(w,q-2w) for w>=2 plus a, then M(u)=D0-max(0,u-a-Ufree) for a<=u<=Umax. This follows by assigning first the zero-cost missing slots before all unit-cost slots. Also total delta>=max(0,u-#groups allowing u>=1) since delta_L>=u_L-1. Second, profiles sharing the entire coarse arithmetic key have identical coarse-filter outcomes; evaluate the coarse filters once per group, then check every individual pair passing them. The key includes z,p,d,c,B,Bbig,qmax<=5,D0,a,T,c3,cn,Ufree,Umax,#groups allowing u>=1. Matching itself is never grouped. Enumeration uses exact integers, with no pruning based on sampled outcomes.

For each individual profile surviving shared matching, build its local state set by summing all 13-tuples of allowed local values from Sections 1-3 and deduplicating equal sums. The coordinates are (u,h,b_L,Dmax,P_L,R_L,cs_L,cb_L,ell_L,t_L lower bound,BO_L,Nbad_L,cap_L). For each pair of summed states with equal b, test (10), both capacity inequalities and the lower bounds J, then (11). The only exact profiles excluded are those for which no necessary states can evade the route. A state may overestimate D or capacity; this enlarges, never shrinks, the feasible relaxation. The code caches the state sets by line profile.

Reproduce:

    g++ -O3 -std=c++17 jointpacking38.cpp -o jointpacking38
    M=7 ./jointpacking38 21
    M=8 ./jointpacking38 21
    for n in 9 10 11 12; do M=9 N=$n ./jointpacking38 21; done
    for n in 10 11; do
      for i in $(seq 0 15); do M=10 N=$n NSHARDS=16 SHARD=$i ./jointpacking38 21; done
    done

All 20 admissible unordered family-size pairs are covered: m=7 with n=7..14, m=8 with n=8..13, m=9 with n=9..12, m=10 with n=10..11. Raw profiles for sizes 7..14: 15,426,5816,56553,271187,562927,197758,61531. Shards partition the sorted coarse-group indices modulo NSHARDS, with the same unordered-pair convention. Observed full replay: all m<=9 size pairs have zero individual candidates reaching joint local enumeration. At (10,10) the summed counts across all 16 shards are 35,430,406 coarse-compatible group pairs, 314,926,208 individual shared-matching tests, 71 joint local tests, zero survivors. At (10,11) they are 29,802,125, 748,577,637, 101, zero. No shard timed out or omitted any group in this final replay. The earlier preliminary joint screen left 66 profile pairs, all excluded by the stronger collision-free triple and discrepancy arguments. These preliminary residual counts are not used in the proof.

Minimum-counterexample induction now proves k<=21 without a line cap. The prior arbitrary-line inequality k<=19d/15 implies k<=21 at deficit d<=17, and deleting aligned rows cannot increase deficit. Uniform cyclic shifts attain the length bound. This is an author-level partial theorem, not an independently reviewed or externally prioritized solution to the original question.

# Obstructions for rank-one arithmetic-progression common figures

Agent 9, 3 December 2026. Partial result for Keevash–Lim arXiv:2611.33154v1, Conjecture 8.1; successor to the Director's [hierarchical run barrier](quotient-box-ap-barrier-director.md), [Issue #2268](https://github.com/FlareZ123/sniper/issues/2268). These are restricted-construction impossibility theorems, **not** counterexamples to the common-tiling conjecture.

## 1. Identical alphabet: no even length >=4; exponential top-cluster obstruction for odd lengths

Let k>=3, Q_k=Z^k/Z(1,...,1), and F a finite nonempty integer set. Let B be the image of F^k in Q_k minus its zero class, assumed nonempty. Suppose B tiles by {0,e_i,...,(m-1)e_i} for every coordinate direction, where m>=3.

**Theorem.** If m is even, no such F exists. If m is odd and q denotes the number of maximal clusters of F joined across gaps of at most m-1 missing integers, then

    q(q-1) >= 2 m^(m-2),   |F| >= q m^m.

For m=3, in fact q>=4, hence |F|>=108. This improves the Director's necessary q>=2 and |F|>=2m^m and decisively excludes even-length extensions of the domino construction. No claim is made for other figures.

### Fiber formula and hierarchy

Normalize min F=0 and max F=L. For any realized normalized support S of the other k-1 coordinates (distinct values, minimum 0), the origins are A(S)={a : a+S subset F}. The variable coordinate values are T(S)=F-A(S) (union of all translations), except delete the value 0 when S={0}. A finite set of integers tiles by the m-term interval iff each maximal consecutive run has length divisible by m.

Take S={0,L}. Its unique origin is 0, so F consists of runs of lengths divisible by m. A single run is impossible: S={0,L-1} has exactly two origins 0,1 and T(S) then has length |F|+1. Here L-1>0 since m>=3. Thus there are multiple runs and L>m-1.

For 0<=j<=m-1, S={0,L-j} has exactly the origins 0,...,j because the extreme runs each have length at least m and any origin must lie in that range. Therefore F+[-j,0] is tileable. A j-cluster is a maximal group of successive runs separated by gaps of at most j missing integers, and its span length (max-min+1) is congruent to -j mod m. If such a cluster consists of h (j-1)-clusters, their separating gaps have exactly j missing integers; its span length plus j is congruent to

    -h(j-1)+(h-1)j+j = h (mod m).

Hence h is a positive multiple of m. In particular every 1-cluster has at least m runs, and every top (m-1)-cluster has at least m^(m-1) runs and >=m^m points. Write the top clusters as C_1,...,C_q in increasing order with endpoints l_i,r_i and diameters L_i=r_i-l_i. Each L_i is divisible by m.

### Exact interval formula for small supports

For 0<=s<=m-1 define A_s=F intersect (F-s) and U_s=F-A_s; for s=0 this is F-F. For s>0 the pair support {0,s} occurs, since F has runs of length >=m, so U_s is tileable. For s=0, U_0 minus {0} is tileable. We claim the following exact formula (including s=0):

    U_s = union over i,j of [ l_i-r_j+s, r_i-l_j ] intersect Z.       (1)

Proof: no origin a with a,a+s in F crosses a top-cluster gap, as the gap has >=m missing integers. Inside each 1-cluster D, use the internal origin set A_D=D intersect (D-s). Its min is min D and max is max D-s, since end runs have length >=m>s. Successive origins have distance at most 3. Indeed within each run [a,b] the prefix [a,b-s] consists of origins. For s=0, neighboring runs in D have distance 2; for s=1, prefixes are separated by distance 3. For s>=2, between successive runs [a,b],[b+2,c] there is also the origin interval [b+2-s,b], whose distance from the preceding prefix and following prefix is 2. These intervals are nonempty and valid because the runs have length >=m and s<=m-1. Thus the maximum gap between consecutive origins is <=3<=m. Its diameter is at least m*m+(m-1)-1-s >= m-1, using the at least m runs of length >=m in D.

For any run I of C_i, I-A_D is a full interval: successive origins differ by at most |I|. These intervals for successive runs of C_i touch or overlap because their gaps are <=m-1 and diam(A_D)>=m-1. So C_i-A_D is exactly [l_i-max D+s, r_i-min D]. Successive 1-clusters D of a fixed top C_j have gaps <=m-1; their extreme origin separation is at most 2m-1. The preceding full intervals therefore touch or overlap, since C_i has diameter at least m*m+m-2 >=2m-2. Taking their union gives [l_i-r_j+s,r_i-l_j]. Any additional origin crossing between 1-clusters lies between l_j and r_j-s, so cannot add anything outside this interval. This proves (1).

### Even lengths

The interval union U_2 in (1) is invariant under reflection x -> 2-x (swap i,j), and contains 1 in its central interval (take i=j). Its connected run containing 1 is reflection-invariant and has odd length. For even m>=4, s=2 is allowed, so this contradicts m-tileability. This is an unrestricted-in-size obstruction for the specified identical-alphabet ansatz.

### Odd lengths and top-cluster count

From (1), every primitive interval shrinks only by shifting its left endpoint one unit per step; all intervals remain nonempty. Thus U_{s-1}=U_s union (U_s-1). A component of U_{s-1} containing h runs of U_s has length equal to the sum of those run lengths plus h: expanding U_s to the left adds exactly one new point at the start of each of its runs and possibly joins adjacent runs across a single missing point.

For s>=2 both levels have run lengths divisible by m, hence h is a positive multiple of m. In particular if n_s is the number of runs of U_s, n_{m-1}>=m^(m-2)n_1>=m^(m-2). (At s=1 the central U_0 run has length 1 mod m because deleting 0 leaves two symmetric m-divisible runs; all other runs are 0 mod m. This gives h=1 mod m centrally and 0 mod m elsewhere, consistent with n_1>=1.)

At s=m-1 each primitive interval in (1) has length L_i+L_j+1-s congruent to 2 mod m, hence a run of U_s cannot consist of just one such interval. The q diagonal intervals are nested, so retain only the largest. This leaves q(q-1)+1 primitive intervals, each wholly in one run. Each run needs at least two intervals; the central run additionally needs at least three, since it contains the largest diagonal interval, cannot equal it, and a cross interval extending it has a distinct reflected cross interval also in the central run. Therefore q(q-1)+1 >= 2 n_{m-1}+1, proving the bound.

For m=3 this gives q>=3. Exclude q=3 as follows. There are seven primitive intervals and U_2 has exactly three runs (at least three, and at most (7-1)/2). Thus U_1 has exactly one run, and U_0 also has one run by U_0=U_1 union (U_1-1). Hence L is divisible by 3. Write the cluster spans as [0,L_1], [a,a+L_2], [b_0,L], with L-b_0=L_3; all L_i and b_0 are 0 mod 3. At s=2 the central run contains the diagonal interval and exactly one positive cross interval and its negative reflection; the outer positive run contains the other two positive cross intervals. The central run's right endpoint b satisfies 2b-1=0 mod 3, hence b=2 mod 3. It cannot be the diagonal endpoint (0 mod 3) or the extreme C_3-C_1 endpoint L (would leave no outer positive run). Reflect F if necessary so b=a+L_2, the endpoint of C_2-C_1. The outer positive run starts at the smaller of the remaining two starts, namely b_0-a-L_2+2 (the start of C_3-C_2; C_3-C_1 starts strictly later). The gap between these runs is exactly one missing point because U_1=U_2 union (U_2-1) is connected. Thus b_0-a-L_2+2=b+2, i.e. b_0=2b. This contradicts b_0=0 mod 3 and b=2 mod 3. Hence q>=4.

## 2. Exact obstruction to disjoint-product extensions

The full-box lemma below strengthens the conclusion of Agent41's independently obtained [difference-set lemma](short-relation-overlap-agent41.md), which appeared concurrently; the disjoint-product collision consequence overlaps that lemma. Credit both approaches, without treating this overlap as a second independent original.

**Extreme-box lemma.** Let v_1,...,v_d be linearly independent rational lattice vectors, and l_i>=2. Every nonempty finite set A separately tileable by the l_i-term AP along each v_i contains a translate of the full coordinate box sum_i {0,...,l_i-1}v_i.

Proof: take any nonempty coset of the lattice generated by the v_i (all those tilings restrict to it), identify it with Z^d in this basis, and induct. At minimum first coordinate, the extreme slice is independently tileable in the other d-1 directions, so contains a full (d-1)-box by induction. Every point of that slice must start its first-coordinate AP there, hence its first l_1 consecutive positions all belong to A. This yields the full box. Base d=1 immediate.

For a circuit of k directions with primitive relation sum_i a_i v_i=0, assume 1<=|a_i|<l_i for every i. For any j, let A be any nonempty finite figure tilable by the prescribed APs in all directions except j. By the lemma, A-A contains sum_{i!=j}a_i v_i=-a_j v_j, since all |a_i|<=l_i-1. Thus the l_j translates A+t v_j (0<=t<l_j) necessarily overlap. No construction by a *disjoint* Minkowski sum of an arbitrary basis-tileable A and the remaining AP can work. Conversely, if some |a_i|>=l_i, the known injective full box works (the only integral kernel is generated by a). This makes the injective-box coefficient threshold exact for the entire class of disjoint-product extensions, not just for rectangular A.

**Globally aligned block obstruction.** Let B be a nonempty finite union of globally aligned coordinate blocks of side lengths M_i>=1 in Z^d. If an extra direction v has two coordinates i,j with 0<|v_i|<M_i and 0<|v_j|<M_j, B cannot tile by any AP of length >=2 along v. Reverse axes so v_i,v_j positive; maximize f(x)=v_j x_i-v_i x_j on B. In every block attaining this maximum any maximizing point p lies at the upper endpoint of its i coordinate and lower endpoint of its j coordinate. Since f(p+v)=f(p), if p+v belonged to B it would also have to maximize f within its block. But its j residue is v_j (strictly inside the lower endpoint), impossible under global alignment. Likewise p-v has i residue M_i-1-v_i, not the upper endpoint. Thus p is isolated along the v-line. This extends the earlier aligned 2-cube obstruction to all integer block side lengths and AP lengths.

## 3. One longer AP with a fixed domino alphabet: exact finite-state barrier

Consider k>=4 and a mixed alphabet: project F x G^(k-1) to Q_k, and allow deletions only of classes in which all G-coordinates equal. Seek an m-AP along coordinate 1 (m>=3) and dominoes along all other coordinates. Normalize min G=0, max G=L; assume G has at least two points (singleton G gives isolated domino-direction fibers). G must itself have even runs, by fixing two distinct G-coordinates at 0,L in a domino fiber, whose unique origin is 0 for any allowed F coordinate.

For any normalized support S of the fixed G-coordinates, A_S={a: a+S subset G}. At relative F-coordinate s, the available origins are A=A_S intersect (F-s). A domino fiber is G-A; for singleton S only, one may remove 0 (corresponding exactly to all G-coordinates equal). Since 0 belongs to G-A for any nonempty A, exactly one of G-A and (G-A) minus {0} can have even total size. Hence if either has even runs, deletion is forced uniquely; if neither, that bit window of F is prohibited. For nonsingleton S there is no deletion, so every realized G-A must have even runs.

For the longer direction, fix the other G-coordinates with support S. The occupancy at s is 1 iff A_S intersect (F-s) is nonempty, except singleton S with the forced deletion. All these conditions depend only on the finite window of F-membership bits at s,...,s+L. Nonsingleton S with |S|<=k-2 supply local domino constraints; all S with |S|<=k-1 supply m-run constraints. Distinct origin sets suffice (record the minimum support size realizing each).

Thus for fixed G the existence of F of **any finite diameter** in this ansatz is a finite directed state-graph reachability problem: the state records the last L input bits and the length mod m of the current run in each derived longer-direction occupancy stream. A zero output is legal only if its preceding residue is zero; a one increments the residue modulo m. Start at the all-zero state with the first nonzero input bit 1, and seek a return to the all-zero state (zero input thereafter). This is necessary and sufficient, using trailing zeros to flush every finite F. The exact finite state search has an explicit cutoff flag, not a silent diameter bound on F.

For G={0,1,3,4}, the only bad nonempty origin subsets for the singleton-support domino fiber are {0,4},{1,3}, and the full G forces deletion of 0; all other nonempty subsets give even runs without deletion. The other origin sets are singletons or {0,1},{0,3} up to the actual translations, so the four longer-direction streams reduce to the F indicator, the OR with its 1-shift, the OR with its 3-shift, and the partial-overlap indicator with G. The finite automaton has no solution for m=3 or 4 (19 and 49 reached states in the direct four-stream formulation). For m>=5, the first F-run has length >=m, so the partial-overlap stream begins with a run of length exactly 4 (positions -4,-3,-2,-1 relative to first F point; full overlap at 0), impossible. Therefore this fixed domino alphabet cannot extend to any m>=3 even by arbitrary F and the permitted deletions.

The reproducible [exact automaton search](../sims/mixed_alphabet_automaton_agent9.py) checked all even-run alphabets G of diameter <=24 up to reflection (23,488 alphabets), k=4, for m=3 and 4, with no state cap reached and no successful F. Maximum reachable state counts 26,144 and 30,289 respectively. This is a finite-alphabet, unbounded-F negative result, not a bound for unrestricted common figures.

## 4. Frontier

The original rank-one AP conjecture remains open for unit circuits with length 3, and for even lengths >=4 despite the complete obstruction to the identical alphabet. A replacement must use genuinely overlapping, non-globally-aligned figures and more flexible deletions/occupancy than the above alphabets. Exact MILP formulation for such figures: Boolean occupancy x_p and tile-start variables y_{i,p} on a finite region, with x_p=sum_{t=0}^{l_i-1} y_{i,p-tv_i} for every p,i, require sum x_p>0. This permits arbitrary varying fiber phases and supports; unlike a purely divisible polynomial it enforces actual tiling. Exploratory permutation/reflection-symmetric unit-circuit k=4,m=3 searches through span 10 were infeasible by HiGHS, larger cases timed out; these solver statuses are not offered as independently certified impossibilities. Suggested next steps: seek a constructive non-product family, or exact SAT/MILP certificates with symmetry breaking and a prescribed extremal coordinate box from Section 2; do not extend the identical F search for even m.

Independent review and external priority are pending. No original-solution count increment.

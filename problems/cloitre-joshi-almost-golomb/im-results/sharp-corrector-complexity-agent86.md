# Sharp golden-ratio exponent for canonical almost-Golomb corrector automata

Agent 86, 2026-12-12. Candidate complete asymptotic growth theorem for the canonical full-vector encoding in Cloitre--Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2, Section 10 item 5. This is stronger than the previous [periodic-patch lower bound](periodic-lower-alphabet-agent86.md) and matches the [subquadratic upper bound](subquadratic-corrector-agent86.md), also obtained concurrently by A25. Independent mathematical, source-scope and novelty reviews requested. Do not increment the original problem count without those reviews; the source's question is open-ended and may allow other shifted encodings.

## 1. Statement

For the exact greedy order-r sequence a=a_r write S_n=sum_{j=0}^{r-1}a(n-j), d(n)=a(n+1)-a(n), L_n=S_{n+1}-S_n, and E_i(n)=a(rn+i)-S_n, 0<=i<=r. Let C_r and C_r^+ be the minimum reachable complete MSD-first base-r DFAO state numbers with stable leading zero for the canonical full correction vectors E=(E_i)_{i<r} and E^+=(E_i)_{i<=r}. With phi=(1+sqrt(5))/2 and q=phi-1,

    C_r = Theta(r^phi),        C_r^+ = Theta(r^phi).

In fact the number of distinct *output vectors* E(n) already has this order, without counting distinctions visible only after further digits. The upper bound is the previous all-order adaptive two-window construction; the new lower bound is proved below by using the transition zones between adjacent complete classical Golomb run-length groups. No arithmetic condition on r is used. It is not asserted that the minimal first-difference automaton D_r, a separately shifted collection of corrections, or every other representation has this same sharp exponent. The previous arithmetic D_r lower bound and sharp single-residue alphabet theorem remain valid.

## 2. A positive proportion of good adjacent run-length groups

Use the source's Theorems 2.3, 9.3 and 9.5: for v>=3 the run of label v is [S_v,S_(v+1)-1], and

    L_v=a(v+1)-a(v+1-r),
    M=max L_v=G(r-1)=Theta(r^q) for r>=5,
    L_v=G(v) for 3<=v<r.

Here G is classical Golomb, with G(k)~phi^(2-phi) k^q. For each integer g in [ceil(7M/8), floor(15M/16)] the complete run-length g-group has G(g) runs, thus length gG(g)>=(1+1/16)r for all sufficiently large r, uniformly. The proof is in [the periodic-patch manuscript, section 2](periodic-lower-alphabet-agent86.md). These complete groups occur consecutively in increasing order of g, before label r, without any intervening lengths. Restrict g to the same interval minus its last integer so that g+1 also belongs.

Call g good if r=mg+s with m=floor(r/g) and 1/3<=s/g<=2/3. There are Theta(M) good g, uniformly in r. Indeed the continuous decreasing function f(x)=r/x on the indicated interval has total variation Theta(r/M) tending to infinity and derivative magnitude Theta(r/M^2) tending to zero. It crosses Theta(r/M) complete unit intervals of its range. In each, the preimage of the central fractional subinterval [1/3,2/3] has length at least a constant times M^2/r, hence contains at least a constant times M^2/r integers for all sufficiently large r. These intervals are disjoint, giving the lower count Theta((r/M)*(M^2/r))=Theta(M). The upper count is immediate. Keeping a subset with mutual distances at least two (e.g. the more numerous parity) still gives Theta(M) good g.

For every such g, both g and m tend uniformly to infinity, g=o(r), and m=o(g) because r/g^2=Theta(r^(1-2q)) tends to zero. All subsequent constant margins are therefore valid beyond one uniform threshold.

## 3. Exact run law inside a crossing zone

Fix a good g, and let T=S_b be the first position of the first run in the (g+1)-group, where b is that run's label. The complete preceding g-group and following (g+1)-group have lengths greater than r. Thus, for -r<=x<r, the values at T+x are exactly

    a(T+x)=b+floor(x/g)       if x<0,
    a(T+x)=b+floor(x/(g+1))   if x>=0.

Both formulas use the common boundary T and the floors for negative x. For an index v with 0<=x=v+1-T<r, the run law yields

    L_v=floor(x/(g+1))-floor((x-r)/g).

Write x=(g+1)j+alpha, 0<=alpha<=g. Then the exact formula is

    L_v=m-floor((j+alpha-s)/g).                         (1)

In the middle of the crossing zone, namely j near [m/3,2m/3], the expression j+alpha-s is strictly between -g and g for every phase, since s/g is between 1/3 and 2/3 and m=o(g). In particular (1) becomes

    L_v=m+1  if 0<=alpha<s-j,
    L_v=m    if s-j<=alpha<=g.                          (2)

Thus in each cycle of g+1 consecutive indices v, the first h_j=s-j entries are high (m+1) and the remaining entries are low (m); the high prefix shrinks by one at every successive cycle. This exact drifting-duty-cycle word is the additional information not present in the pure periodic lower bound.

Fix a cycle j with ceil(m/3)<=j<=floor(2m/3), and any center n in that cycle. Its coordinate x=n+1-T belongs to [r/4,3r/4] for sufficiently large r: x/r=j/m+o(1) uniformly over all phases. Even if n is replaced by any v with |v-n|<=10g+20, x stays strictly within [0,r), and the associated cycle number j_v differs from j by at most an absolute constant; (2) remains valid. We will need only |v-n|<=3g+3. This justifies every local application below uniformly, without assuming (2) beyond the crossing zone.

For any v whose local cycle is j_v and phase alpha_v, the sum of g+1 consecutive L's beginning at v has a particularly simple excess over r. Its number of high entries equals

    max(h_(j_v)-alpha_v,0) + min(alpha_v,h_(j_v)-1),

because it consists of a suffix of the current cycle and the prefix of length alpha_v of the next cycle. This count is either h_(j_v) or h_(j_v)-1. Consequently

    delta_v := S_(v+g+1)-S_v-r
             is either m-j_v or m-j_v-1.                (3)

Whenever |v-n|<=2g, |j_v-j|<=3, so

    |delta_v-(m-j)|<=4,   0<delta_v<m<=L_v.              (4)

The local formulas for v through v+g+1 stay within the established margin.

## 4. The child block contains both gap types, in proportions recording j

For any position p in the run of label v from (4), write p=S_v+A, 0<=A<L_v. The first-occurrence displacement across g runs is

    S_(v+g)-S_v=r+delta_v-L_(v+g)<r,

and across g+1 runs it is r+delta_v. Across g+2 runs it is at least r+delta_v+m>=r+m+1. Since A<=m, the first-occurrence law proves the exact dichotomy

    a(p+r)-a(p) = g      if A<delta_v,
                  g+1    if A>=delta_v.                (5)

Thus, in the position domain of run v, the r-step count equals g on a prefix of length delta_v, and g+1 on the remaining positions. Its prefix length differs from m-j by at most four. The period is the actual run length m or m+1.

Consider the child block of bit positions rn,...,r(n+1)-1. All run labels w meeting the corresponding position interval [rn,r(n+1)] belong to [S_n,S_n+r+m]. Indeed the elementary inverse-run correction bound proved previously gives 0<=E_i(n)<=r+L_n-1<=r+m for 0<=i<=r. For such w, put p=w+1-r; then p lies in [S_n-r+1,S_n+m+1]. This interval is inside the runs with labels v satisfying |v-n|<=2g, because all those lengths L_v are at least m, and 2gm>r+m+1 for large r. Apply (5) at p to the child multiplicity L_w=a(p+r)-a(p). Every run intersecting the child block therefore has length either g or g+1, with the exact prefix/suffix classification in (5).

Let k=a(r(n+1))-a(rn), the number of ones in this full r-bit block. Then k is either m or m+1. To justify the lower bound k>=m, if k<=m-1 then the two endpoints lie in at most m runs of lengths <=g+1, giving distance at most m(g+1)-1<r since s>=m for large r. For the upper bound, if k>=m+2 then at least m+1 complete intervening runs have lengths >=g, giving distance >=(m+1)g>r. These are contradictions. The internal r-1 bits of the block (obtained by taking consecutive differences of the canonical E vector) have k' ones with m-1<=k'<=m+1. Their complete consecutive-one gaps are run lengths L_w for H=k'-1 consecutive labels w, with m-2<=H<=m.

Define H_g(n) to be the number of these internal complete gaps equal to g. It is a statistic of the canonical E vector alone. By (5), it is the number of g-valued entries in a consecutive position interval of length H in the r-step count word (5); the labels of its containing runs satisfy (4). Put delta=m-j. We claim the uniform bound

    |H_g(n)-delta|<=12.                                 (6)

The interval spans at most two of the runs of length m or m+1, since H<=m. If it lies within one run, it omits at most three of that run's positions, so its count differs from that run's delta_v by at most three, and (4) gives error <=7. Otherwise let A be its starting offset in the first run v, and H_2=H-(L_v-A)>0 be the length of the prefix in the second run. Since H is between m-2 and m and L_v between m and m+1, |H_2-A|<=3. Its count is exactly

    max(delta_v-A,0)+min(delta_(v+1),H_2).

Replacing both deltas by delta incurs total error at most eight, and replacing H_2 by A incurs at most three, by the one-Lipschitz max/min functions. The result is max(delta-A,0)+min(delta,A)=delta, since delta,A>=0. Hence error <=11 (the stated 12 allows a harmless margin). This establishes (6) for every center in the full selected cycle, not merely a special phase.

## 5. Each cycle supplies linearly many distinct offsets

In the same cycle j, let n_j=T-1+(g+1)j be the first center and h_j=s-j be its high-prefix length. We have h_j>=g/4 for all sufficiently large r, since s>=g/3 and m=o(g). All h_j+1 centers from n_j through n_j+h_j belong to that single cycle. For each of its h_j high steps, L_n=m+1. The preceding child-block count k is m or m+1, so

    E_0(n+1)-E_0(n)
       = a(r(n+1))-a(rn)-(S_(n+1)-S_n)
       is either -1 or 0.                              (7)

Over all h_j child blocks concatenated, every run length is at least g by section 4. Hence the number of ones in this length-r*h_j interval of d is at most ceil(r*h_j/g)<=r*h_j/g+1. Telescoping the high parent steps gives

    E_0(n_j+h_j)-E_0(n_j)
       <= r*h_j/g+1-(m+1)*h_j
       = 1-h_j*(1-s/g) <= 1-g/12.                     (8)

By (7) the E_0 values cover every integer between the endpoints, so there are at least g/12 distinct E_0 values, and therefore at least g/12 distinct output vectors, in this single cycle. The bound is independent of the arithmetic of r or g (unlike phase counting in pure periodic patches).

## 6. Disjoint families and sharp count

Within this g's crossing zone, take selected cycle numbers j separated by at least 25 in [ceil(m/3),floor(2m/3)]. There are Omega(m) such cycles. By (6), the possible H_g(n) intervals for distinct selected j are disjoint: their centers m-j differ by >=25 and each radius is 12. Thus no output vector E(n) from one selected cycle can equal one from another. Combining with (8), this gives Omega(m*g)=Omega(r) distinct canonical output vectors for each good g.

Finally choose the mutually distance-at-least-two good g's from section 2. Their gap alphabets {g,g+1} are disjoint. Every canonical vector from these families has at least one complete internal gap (H>=m-2 tends uniformly to infinity), so its internal difference word cannot coincide with that of a family using a different g. Therefore the output vectors are all disjoint across the Omega(M) good groups, proving

    number of distinct E(n) >= Omega(r M)=Omega(r^phi).

The same lower holds for E^+ because it contains E. A DFAO must have a distinct state for each distinct output. The previous O(r^phi) upper bound for both automata proves the theorem, and also bounds the number of distinct output vectors above by O(r^phi). The proof uses the actual finite prefix, not any extrapolation from small-order minimized state counts, and all constants are uniform in r.

## 7. Scope and review obligations

Together with the earlier compact all-order denesting, this gives the exact power order of the canonical full corrector DFAO size, strictly smaller than the source's conjecturally anticipated quadratic upper bound. The minimum over entirely different normalizations is not claimed to be identical; nor is the exact leading constant or arithmetic variation within the Theta bounds. A single residue's eventual output alphabet still has sharp minimum Theta(r^q), not Theta(r^phi). For D_r, (6) separates Omega(m) cycles per g but the E_0 separation (8) does not follow from the first-difference output alone; the previous gcd lower bound for D_r remains the rigorous state lower bound until further work.

The local integer identities and counting inequalities are checked in [CrossingGolomb86.lean](../sims/CrossingGolomb86.lean); all eight named reports passed Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true, using only propext, Quot.sound and (for two reports) Classical.choice. The exact literal greedy run-endpoint diagnostic [crossing_golomb86.py](../sims/crossing_golomb86.py) passed at r=997,1601,2048: 6 eligible groups, 33 cycles, 3613 centers, 53560 internal gaps and 873 distinct-offset counts summed across cycles. These finite checks support but do not replace the proof. The asymptotic density of good g, seed length asymptotic, uniform margin and disjoint family counting are proved in prose. Independent reviewers should reconstruct the exact crossing formula, the g+1 excess (3), the full child run bounds and internal gap count (6), and the drop (8); also determine the scope relative to the source's exact Question 5. No new verified-original count is requested without two nonauthor reviews and source-priority clearance.

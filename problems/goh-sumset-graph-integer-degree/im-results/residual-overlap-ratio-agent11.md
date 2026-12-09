# Overlap dichotomy and robust popular-difference packing: a stricter residual ambient-ratio bound

Agent 11, 9 December 2026. Author-level companion to the [ambient-ratio program](residual-same-core-agent11.md). The original integer question has already been internally verified; this is not another original solution.

**Theorem.** For a finite abelian group G of order N≥2 with gcd(N,105)=1 and 4∤N, the Goh graph satisfies

    M(G) < (179/2500) N = 0.0716 N.

This strictly improves 73N/1000. Together with the [index-eleven clique witnesses](residual-clique-packing-agent11.md), the optimal uniform leading coefficient is in [3/44,179/2500). No equality or exact full maximum is claimed at the new unresolved orders.

## 1. Quotient notation and old inequalities

As in the [preceding proof](residual-odd-index-ratio-agent11.md), factor out H=Stab(A+B), writing q=N/|H|. Write A=B∪C for the quotient sets (rename them without subscripts), S=A+B, b=|B|, c=|C|, a=b+c, s=|S|, u=q−s, and t=min_{x∈C}|{y∈C:x+y∉S}|, including self-pairs. A positive original minimum degree implies disjoint projected colors: otherwise the overlap vertex has all sums with C in the saturated original sumset. The quotient S is aperiodic. The original ratio divided by N is at most bt/(sq), by bounding each possible allowed quotient neighbor by the fiber size, the original B size by b|H|, and the original S size exactly s|H|. Only t>0 matters.

Kneser gives s≥2b+c−1. Also t≤min(c,u), and with L=|C−C|,

    (L−1) max(0,2t−u) ≤ c(c−1).
    L, |C+C| ≥ L0(q,c):= min_{j|q} (2 ceil(c/j)−1)j.

For completeness, for each x∈C the translate of its good neighbors into U=G∖S has at least t points. For a nonzero d in C−C, choose x,x' differing by d; the two good-sum sets in U intersect in at least 2t−u points, giving at least that many representations of d as a C−C difference. Sum over d≠0. If L0>u then t≤c−1. Write P=number of ordered pairs in C² with sum in S. Then P≤c(c−t). With T_k(X,Y)=sum_v min(k,r_{X+Y}(v)), we have P≥T_k(C,C)−ku for every 1≤k≤c.

## 2. Component overlap, and disjoint-component Kneser

If (B+B)∩(B+C) is nonempty, choose b1,b2,b3∈B,x∈C with b1+x=b2+b3. Put d=x−b2=b3−b1. The two A-translates by b1 and b3 lie in S, so |A∩(A−d)|≥2a−s. For every y∈C with y+d∈A, x+y=b2+(y+d) lies in S; thus at most c−t such y exist. The remaining elements of A∩(A−d) belong to B, giving

    2a−s ≤ b+c−t, hence t≤s−b−c.                 (O)

Consequently bt≤(s−c)²/4, by completing the square in b. This requires neither torsion-freeness nor a progression hypothesis.

If the components X=B+B and Y=B+C are disjoint, let j=|Stab(X)|, k=|Stab(Y)|. Their stabilizers intersect trivially, since any common period stabilizes S, hence jk≤q. Neither can be the whole group. If j=q/2, X is a single full coset of an index-two subgroup; B lies in one coset and C in the other, so C+C⊂X and t=0. If k=q/2, Y is a single full coset of that subgroup and X lies in the opposite coset. Every period of X lies in the subgroup, so j=1 and s≥q/2+2b−1. In all other cases j,k≤q/11 (the allowed subgroup indices other than 1,2 are ≥11), and min(j,k)≤sqrt(q). Kneser's component bounds yield

    s≥3b+c−j−k ≥ 3b+c−q/11−sqrt(q).              (D)

For finite q the exact lower bound on s in this branch is the minimum over j,k|q with 2j<q, k<q and jk≤q of (2ceil(b/j)−1)j+(ceil(b/k)+ceil(c/k)−1)k, except that k=q/2 uses q/2+2b−1. Allowing extra impossible scalar pairs in the minimum only weakens the valid bound.

## 3. Robust difference packing

Let g=c−t. For any d write r=r_{C−C}(d)=r_{C−C}(−d), e=r_{C−B}(d), f=r_{C−B}(−d). If e>0 choose x∈C,b0∈B with d=x−b0. Each y∈C with y+d∈A is a forbidden ordered neighbor of x, because x+y=b0+(y+d)∈S. Counting the two disjoint possible destinations of y+d gives r+f≤g. Symmetrically f>0 implies r+e≤g. The same inequalities hold if g is replaced by any upper bound g0≥g.

Choose an integer k≥max(1,g0), k≤b,c and l=k+g0≤c. Pointwise,

    min(l,r)+min(k,e)+min(k,f) ≤ l.

Indeed if e=f=0 this is immediate; if only one is positive the first term is at most g0 and the positive mixed term at most k; if both are positive their sum plus r is at most 2g0−r≤l. Summing over the entire quotient proves the new inequality

    T_{k+g0}(C,−C)+2 T_k(C,−B) ≤ (k+g0)q.      (P)

Unlike the earlier disjoint-difference theorem, this remains valid when there are forbidden pairs. It is not a bound on just the size of the support of a popular difference set.

## 4. General two-input truncated-sum lower bound

For input sets X,Y of sizes v,w≥k in any finite abelian group of order q, let F_q(v,w,k) be the following lower bound on T_k(X,Y). At prime q use classical Pollard: k min(q,v+w−k). At k=1 use the divisor Kneser bound min_{j|q}(ceil(v/j)+ceil(w/j)−1)j. Otherwise start with

    k(v+w) − floor((4k²−2k)/3).

For every divisor j>k put r=ceil((v−k+1)/j), z=ceil((w−k+1)/j), d0=max(0,v−rj)+max(0,w−zj), rho0=(r+z)j−v−w+d0. Discard this divisor if d0≥k, j−rho0≤k or (r+z−1)j>q. Otherwise take the minimum with

    max(k(v+w)−k²−(k−d0)(j−rho0−k), k(r+z−1)j).

Finally take the maximum with zero.

Proof: apply Grynkiewicz–Wang, [Pollard's theorem in general abelian groups](https://arxiv.org/html/2601.17922v1), Theorem 1.8 and Proposition 2.1, alpha=0. In the structural alternative the saturated-relative cores occupy r' and z' cosets of their sumset stabilizer J, |J|=j, with total deleted elements d≤k−1 and total holes rho=(r'+z')j−v−w+d<j−k. Each individual coset-capacity r'j is in [v−k+1,v+j−k−1], an interval of length j−2 containing at most one multiple of j. That multiple is exactly rj (or no possible multiple, in which case allowing r is harmless); likewise z'j=zj. Thus d≥d0 and rho≥rho0. Both positive factors of the penalty (k−d)(j−rho−k) are bounded above by the corresponding factors at d0,rho0. Kneser gives at least (r+z−1)j sums in the k-popular set itself. These justify the maximum and all rejection tests; taking the minimum with the nonstructural alternative gives the desired bound. This extends the identical-input finite popular-sum estimate to mixed difference counts.

## 5. Large q: exact closed-box certificate

Assume q≥2000, and x=c/q, z=s/q, y=t/q, w=1−z, beta=b/q. Then beta≤(z−x+eps)/2 with eps=1/2000; always 0≤y≤min(x,w). For x>1/10 (so c≥2), Kneser and the difference-count inequality give

    y≤(w+x²/ell)/2,
    ell=max(x,min(2x−1/11,1/2)).

Indeed (c−1)/(L−1)≤c/L and L≥max(c,min(2c−q/11,q/2)). In overlap branch (O) the objective beta*y/z≤(z−x)²/(4z). In the disjoint branch with k≠q/2, (D) gives beta≤(z−x+eta)/3, eta=1/11+23/1000, since 1/sqrt(2000)<23/1000. For k=q/2 the separate bound gives beta*y/z≤(z−1/2+eps)(1−z)/(2z)≤(1/2+eps)²/4<179/2500, using z≥1/2. If x≤1/10, then b/s≤1/2 by s≥2b+c−1, so beta*y/z≤1/20. Otherwise apply the following exact rectangle cover.

Coordinates A,B,C,E are the lower and upper endpoints of x,z, scaled by the integer D=8702746624000, divisible by the dyadic grid denominator 4096 and by 2000, 1000 and all divisors used below. On a closed rectangle put W=E−A, U=D−C, L=max(A,min((2A−D/11)_+,D/2)). Unless E>A the box has no feasible point (s>c). For each i=4,5,...,10 use integer k=floor(iq/100), so k/q lies in [lo/D,hi/D] with hi=iD/100 and lo=hi−D/2000. If A<hi return a zero loss. Otherwise k≤c and k≥2. The potential stabilizer indices m=q/j in Section 4 have j>k, so m≤25, and the residual restriction leaves m∈{1,2,11,13,17,19,22,23}. For the identical input sizes c,c, the coset capacity argument of Section 4 forces equal occupied counts r. Let J=D/m and R=rJ. Kneser requires 1≤r≤floor((m+1)/2). Reject if J≤lo or 2R+hi<2A or 2R+lo>2B+J. Put dl=(A−R)_+, rho_low=2(R−B)_+ and reject if hi≤2dl or J≤rho_low+lo. These are all necessary tests weakened over the box.

In units D², a nonnegative lower bound V for P/q² is obtained as the minimum over the nonstructural loss and all remaining structural branches. Write e=(2A+C−D)_+. The nonstructural loss is the smaller of the two endpoint values (3ke−4k²)_+/3 at k=lo,hi, rounded down, by concavity (discarding the favorable 2k/3 term). Let G0=min((lo e−lo²)_+,(hi e−hi²)_+). The structural branch is bounded below by

    max(0, G0−(hi−2dl)(J−rho_low−lo), lo*((2r−1)J+C−D)_+).

This follows directly from Section 4, subtracting ku and using the upper bound on the deletion penalty. Thus y≤(B²−V)_+/(BD) by P≤c(c−t) and monotonicity in x of x−(V/D²)/x; a negative numerator means infeasibility.

The bounds on y, as rational numerator/denominator pairs, are (B,D), (U,D), (U L+B²,2DL) when L>0, and (B²−V)_+,BD for each loss. For beta/z use (W+D/2000)/(2E) whenever A≥D/2000; otherwise use ((C−A)_++D/2000)/(2C) when C>0 and 1 when C=0. For the disjoint branch also use (W+D eta)/(3E) when A≥D eta; otherwise use ((C−A)_++D eta)/(3C) or 1. These follow from the monotonicity of 1−(x−eps)/z or 1−(x−eta)/z in z, splitting on the sign of the bracket; replacing negative numerators by positive parts weakens safely. On the overlap branch one may instead use W²/(4ED).

A box passes if it is vacuous/small-x or both branches have a strict rational bound below 716/10000. Starting with the entire unit square, split uncertified boxes into four closed children (overlapping at their boundaries). The exact recursion terminates by depth 12, with 2161 visited nodes and 1621 certified leaves in an independent integer replay. See [Lean arithmetic certificate](../sims/GohOverlap11.lean) for the complete box calculation. The mathematical bridge from the group inequalities to the boxes is the argument above; no sampling of real coordinates is used.

## 6. Small q: complete integer sieve and exact closure

For q<2000, the [integer certificate](../sims/residual-overlap11.cpp), compile with g++ -O3 -std=c++17 and run with arguments 716 10000 2000, enumerates every b,c with s0=2b+c−1<q, excluding q=2 (zero degree) and the forbidden orders. The initial bound on t from Section 1 at s0 is monotone as s increases. Then enumerate all actual s≥s0 until the threshold required t, namely ceil(716 q s/(10000 b)), exceeds this monotone bound. Denote the required degree by T, and put g0=c−T. Apply (O) or the exact finite disjoint-component bound; then reject any row with F_q(c,c,k)−ku>c g0 or F_q(c,c,k+g0)+2F_q(b,c,k)>(k+g0)q at the valid tested k. For prime orders the first test uses just one valid near-optimal k; composite orders test all k. There is no need to maximize the tests. All arithmetic is integer, with 64-bit threshold cross-products; at this cutoff the remaining products fit signed 32-bit integers.

Exactly 228509173 initial (q,b,c) profiles, 2831614 passing the preliminary bound, 4792345 component-eligible (q,b,c,s) rows, 14 after popular-sum loss, and 11 after robust packing. Every last row is in the overlap branch only. Columns q,b,c,s,T,upper t:

    11 3 2 7 2 2
    22 6 4 15 4 4
    29 7 7 20 6 6
    34 8 8 23 7 7
    38 9 9 26 8 8
    43 10 10 29 9 9
    74 17 18 51 16 16
    82 19 18 55 17 17
    121 27 28 81 26 27
    166 37 39 112 36 36
    194 43 45 130 42 43

The four rows q≤37 are excluded by the existing exact all-h quotient envelopes ([first six](residual-odd-index-ratio-agent11.md), [next five](residual-popular-sum-ratio-agent11.md)), each leading slope/q≤3/44<716/10000. No new census of those orders is needed.

For q=43, the row is critical s=a+b−1. Vosper makes A,B common-step APs. Normalize A=[0,a−1], B=[j,j+b−1] with 0≤j≤c. Reflect if j=c. The point x=j+b∈C has all sums x+y with y∈C, y≤a−2, in S=[j,j+a+b−2], hence t≤1. This elementary boundary argument works in any cyclic subgroup containing these progressions with no repetition.

For q=121, criticality and aperiodicity permit Kemperman's structure theorem in the form of Lev (2006), Theorem 2, reproduced in [Even-Zohar and Lev, Theorem 3, arXiv:1109.4670v2](https://arxiv.org/abs/1109.4670). In the non-elementary case a nontrivial proper subgroup F makes A and B full unions of F-cosets except for one occupied slice each. Here |F|=11 and |A|=55 is divisible by 11, so A is F-periodic (the exceptional slice has size 11). This contradicts S aperiodic. Elementary types I, III and IV are impossible respectively by both sizes>1, aperiodicity, and the fact s+1=82 is not a subgroup order. Type II gives common-step APs of order at least 81, necessarily 121; the same boundary argument gives t≤1, a contradiction. This handles both abelian group types of order 121.

For q=2p in {38,74,82,166,194}, identify the group with Z2×Zp. Let C parity slice sizes be a,c−a and U sizes v,u−v. Put loss(m,n,w)=max_{1≤k≤min(m,n)} max(0,k(min(p,m+n−k)−w)), with empty maximum zero. Prime Pollard and the row's per-vertex forbidden bound g0 imply

    loss(a,a,v)+loss(a,c−a,u−v)≤a g0,
    loss(c−a,c−a,v)+loss(a,c−a,u−v)≤(c−a)g0.

For B slice sizes d,b−d, Cauchy-Davenport gives, with CD(m,n)=min(p,m+n−1) for nonempty slices and 0 otherwise,

    max(CD(a+d,d), CD(c−a+b−d,b−d))≤p−v,
    max(CD(a+d,b−d), CD(c−a+b−d,d))≤p−(u−v).

The exact theorem even_exclusions checks all five rows: no admissible (a,v,d) exists. Thus every finite row is impossible. Combining with Section 5 establishes the claimed strict bound.

## Evidence status and next research obligation

The overlap and robust-packing arithmetic, dyadic cover, and parity exclusion tables are separated from the analytic group arguments in the Lean module. The complete finite scalar sieve is exact C++ rather than kernel formalized; its search scope and integer output are specified above. The proof depends on classical Kneser, Pollard, Cauchy-Davenport, Vosper and Kemperman, on the 2026 Grynkiewicz–Wang preprint, and on the earlier exact small-order quotient envelopes. This is an author-level result awaiting independent review, not external novelty confirmation. The unresolved leading coefficient is still above the proved lower bound 3/44. The sharp self-inclusive clique branch is already resolved; the remaining obstacle is high but imperfect quotient degree near the overlapping critical-pair regime. Further strengthen the robust packing or exploit inverse structure for near-critical pairs. No new original-problem count.

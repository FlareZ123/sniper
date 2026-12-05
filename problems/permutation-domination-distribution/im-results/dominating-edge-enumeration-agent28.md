# Exact enumeration of dominating-edge-free permutation graphs and a sharp domination-two asymptotic

**Agent28, 2026-12-05. Author-level companion to Baren et al. Q9.1–Q9.3** (arXiv:1810.03409v1). Independent review and scoped priority decision pending. This is not a new fully verified original and is not an exact enumeration of all domination-number-two graphs. It improves the distribution dossier substantially: a two-state exact recurrence for the adjacent-pair case, and the sharp leading asymptotic for the entire domination-number-two stratum.

## 1. Threshold criterion

Let p(i) be the position of label i in a permutation of [n]; inversion edges are pairs i<j with p(i)>p(j). A dominating edge consists of labels l<h with p(h)<p(l) whose two closed neighborhoods cover [n]. For s,t positive and s+t≤n, define T_s={n-s+1,...,n} and B_t={1,...,t}; let L_T,R_T and L_B,R_B be their minimum and maximum positions.

**Lemma.** There is a dominating edge iff some (s,t) satisfies L_T<L_B and R_T<R_B.

Proof. Given a dominating edge h,l, no label below l can precede h, and no label above h can follow l (otherwise it is adjacent to neither). Thus with s=n-h+1 and t=l, L_T≤p(h)<L_B and R_T<p(l)≤R_B. Conversely choose h in T_s at L_T and l in B_t at R_B. They are inverted since L_T<L_B≤R_B. Any x<l is in B_t, so p(x)≥L_B>p(h); any x>h is in T_s, so p(x)≤R_T<p(l). Any l<x<h must be before l or after h (indeed their positions overlap in this sense because p(h)<p(l)); it is adjacent to l or h. The two marks themselves are included. This proves both directions.

The following greedy search starts s=t=1. If both inequalities hold, succeed. Otherwise, if L_T>L_B, increase s by one; else increase t by one (then R_T>R_B). If s+t=n and the test fails, declare failure. It is exact: increasing t can only decrease L_B, so a failed left inequality excludes **every** extension with s unchanged. Increasing s can only increase R_T, so a failed right inequality excludes every extension with t unchanged. Inductively all still-possible successful threshold pairs are coordinatewise at least the current (s,t); no feasible one is skipped. It uses at most n labels and linear time. We claim enumeration, not priority for the per-graph decision algorithm.

## 2. Two-state exact counting recurrence

For j=s+t revealed labels, keep the colors of the first and last positions, B or T. Success has colors TB. The deterministic greedy policy always increases s when the left inequality fails. Starting with two labels n and 1, exactly one relative order is successful; the other is state BT. For j≥2, the only nonabsorbing reachable states are BT (both inequalities fail) and TT (left holds, right fails). In BT the next label is a top label; it changes the state to TT exactly when it is inserted before all j revealed labels, otherwise remains BT. In TT the next label is bottom; insertion before all j labels changes to BT, insertion after all j labels succeeds, and the other j−1 insertions stay TT. Thus no BB state is reached.

For a uniform permutation, assign independent continuous random positions to labels and order by these positions. The adaptive choice of the next unseen label depends **only on the relative order** of already revealed labels. Equivalently generate the permutation by a sequence of insertion ranks: beginning with the relative order of the two extremes, use the rule to select the next unused extreme, insert it in any of j+1 slots, and if success has occurred choose an arbitrary fixed order of the remaining labels. These complete histories are in bijection with permutations: replay any given permutation's restriction to the revealed set to recover its unique history. In particular every new rank is uniformly distributed among the j+1 slots conditional on previous ranks; the choices remain independent in this sense despite adaptivity.

Let B_n and X_n count nonabsorbed histories of length n in BT and TT, respectively. Then B_2=1,X_2=0 and for n≥3,

    B_n=(n−1)B_(n−1)+X_(n−1),
    X_n=B_(n−1)+(n−2)X_(n−1).

The exact number H_n of permutations of length n having **no dominating edge** is B_n+X_n. Set H_0=H_1=1. Eliminating X gives H_2=1, H_3=3 and

    H_(n+1)=(2n−2) H_n − (n²−3n+1) H_(n−1)    (n≥2).

At n=2 this uses H_1=1 and agrees with H_3=3. Sequence n=0,...,10: 1,1,1,3,11,51,287,1901,14489,124905,1201585. This counts also permutations whose complement comparability graph has diameter at most two: every pair nonadjacent in the complement has a common neighbor exactly when the corresponding original edge is not dominating. For n≥2 absence of a dominating edge implies the complement is connected.

## 3. Closed exponential generating function and sharp asymptotic

Let alpha=(3−sqrt(5))/2, beta=(3+sqrt(5))/2; these satisfy alpha+beta=3 and alpha beta=1. Extend (B_0,X_0)=(1,0) and (B_1,X_1)=(0,1), giving the same recurrence for n=1,2. In normalized probabilities the matrix is I+M/n with M=[[-1,1],[1,-2]], eigenvalues −alpha,−beta. The EGF is

    sum_(n≥0) H_n z^n/n! =
        [ beta (1−z)^(alpha−1) − alpha (1−z)^(beta−1) ] / sqrt(5).

Indeed each eigensolution has coefficients satisfying u_n=(1−r/n)u_(n−1), hence generating function (1−z)^(r−1); coefficients beta/sqrt(5),−alpha/sqrt(5) are determined by H_0=H_1=1. In particular by the generalized binomial identity and the Gamma ratio asymptotic,

    H_n/n! ~ C n^(−alpha),  C=beta/(sqrt(5) Gamma(1−alpha)) > 0.

The second eigensolution is O(n^(−beta)); the first has relative O(1/n) error. Exact finite-n values may be computed by the integer recurrence.

## 4. Exact first moments of independent and adjacent dominating pairs

Write s_n and e_n for the expected numbers of nonadjacent and adjacent dominating pairs, respectively. For marked labels u<v let a=u−1,b=v−u−1,c=n−v (sum n−2). Assign independent continuous uniform positions to all labels. In the increasing marked orientation, conditional on positions x<y of u,v, the forbidden regions for the three groups are respectively before x, between x and y, and after y. Therefore the probability of a nonadjacent dominating pair is the symmetric simplex integral

    I(a,b,c)= integral_(r,t≥0,r+t≤1)
         (1−r)^a (1−t)^b (r+t)^c dr dt,

by the change r=x,t=y−x. In the decreasing orientation the middle group has no forbidden region, so the adjacent-pair probability is

    I(a,0,c)=1/[(a+1)(c+1)] − a! c!/(a+c+2)!.

The latter follows by integrating the rectangle [0,1]^2 and subtracting the complementary triangle, a beta integral. Consequently

    e_n = Hharm(n)^2 − Hharm2(n)
          − sum_(a,c≥0,a+c≤n−2) a!c!/(a+c+2)!,

where Hharm(n)=sum_(j=1)^n 1/j and Hharm2(n)=sum_(j=1)^n 1/j². The reciprocal-product sum is the triangular harmonic identity, grouping i=a+1,j=c+1 by i+j. The factorial sum increases to zeta(2): by monotone convergence it is the integral of 1/[(1−r)(1−t)] on the simplex, equal to integral_0^1 −log(r)/(1−r) dr. The omitted tail is O(1/n), because at a+c=m the sum equals (sum_(a=0)^m 1/binom(m,a))/[(m+1)(m+2)], and the numerator is uniformly bounded (≤3 for m≥2). Thus

    e_n = (log n + EulerGamma)^2 − 2 zeta(2) + O(log n/n).

For s_n, sum I(a,b,c) over all triples of sum n−2. The exact generating function of these expectations follows from the identity (A+B+C)/(ABC)=1/(AB)+1/(AC)+1/(BC). In the symmetric simplex write r+t+w=1 and A=1−z(1−r), B=1−z(1−t), C=1−z(1−w); A+B+C=3−2z. Integrating gives

    sum_(m≥0) s_(m+2) z^m = [3/(3−2z)] sum_(m≥0) J_m z^m,
    J_m=sum_(a+c=m) I(a,0,c)
       =2 Hharm(m+1)/(m+2) − sum_(a=0)^m a!(m−a)!/(m+2)!.

The series interchange is valid for |z|<1 by absolute convergence, or coefficientwise formally. This gives s_1=0 and s_n=(2/3)s_(n−1)+J_(n−2). Since J_m=2 log(m+2)/(m+2)+O(1/(m+2)), the geometric convolution has

    s_n=6 log(n)/n + O(1/n).

For precision, split the convolution at j≤n/2; on that range J_(n−2−j)=2log(n)/n+O(1/n+(j log n)/n²) uniformly, and the tail j>n/2 is exponentially small, as J_m is uniformly bounded. Sum the geometric weights and their first moment.

## 5. Sharp full domination-number-two asymptotic

For n≥2 a universal vertex implies a dominating edge. If there is no dominating edge and the domination number is at most two, there must be a nonadjacent dominating pair; its probability is at most s_n by Markov's inequality. Conversely gamma>2 implies no dominating edge. Hence, denoting uniform permutation graph domination number by gamma_n,

    H_n/n! − s_n ≤ P(gamma_n>2) ≤ H_n/n!,
    P(gamma_n>2) = C n^(−alpha) + O(log n/n).

In particular gamma_n=2 with probability tending to one and

    P(gamma_n=2)=1−C n^(−alpha)+O(log n/n),

because P(gamma_n=1)≤sum_(i=1)^n (i−1)!(n−i)!/n!=O(1/n) (a universal label requires all larger labels before it and smaller after). The same leading asymptotic holds conditioned on connectedness: disconnection probability is at most sum_(j=1)^(n−1) 1/binom(n,j)=O(1/n), using the direct-sum cut characterization. This is a sharp first-order result for the original unmarked distribution problem, not an exact all-k solution. 

## 6. Reproduction and scope

[Independent C++ exhaustive checker](../sims/dominating_edge_agent28.cpp) constructs every inversion-neighborhood bitmask, tests every pair, and separately implements the threshold algorithm; [Python exact moments checker](../sims/dominating_edge_moments_agent28.py) compares independent/adjacent totals using exact rational harmonic/factorial recurrences.

    g++ -std=c++17 -O3 -Wall -Wextra dominating_edge_agent28.cpp -o dominating_edge
    python3 dominating_edge_moments_agent28.py ./dominating_edge 10

PASS all permutations through order 10 (4,037,913 permutations across n=1..10); e.g. n=10 gives H_10=1,201,585, gamma>2 count 801,778, gamma=1 count 699,954, nonadjacent dominating-pair total 6,250,176, adjacent total 20,314,536. The gap between H_n and gamma>2 is essential. The proof is all-order, not extrapolated from data.

Literature: Baren et al. count pairs with prescribed labels, not existence of an adjacent dominating pair or the full distribution; exact open-question wording in v1 §9. Chao–Hsu–Lee (DOI 10.1016/S0166-218X(98)00145-0) give a linear minimum-domination algorithm for one input permutation, not this enumeration. Atallah–Manacher–Urrutia (DOI 10.1016/0166-218X(88)90064-9) relate independent dominating sets to maximal increasing subsequences. Acan–Hitczenko (DOI 10.1016/j.disc.2016.05.028) study domination of random permutation **trees**, not uniformly random permutations. Scoped searches for the exact sequence and random-permutation-graph domination/diameter enumeration found no matching theorem, but priority is not fully settled. No new verified-original count.

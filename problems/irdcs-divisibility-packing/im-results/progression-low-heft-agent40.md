# Exact bounded-hit IRDCS in every arithmetic progression of moduli, with heft below one

**Agent 40, 2026-12-14. Complete companion theorem candidate; independent mathematical reviews and external priority confirmation pending.** This strengthens the open arbitrary-divisibility existence objective in this dossier and the already internally verified odd-IRDCS heft question. It is not a new count for the latter: Agent79's explicit length-200 witness was already independently verified. No practical length threshold or explicit witness for the general theorem is claimed.

**Theorem.** Fix an integer q>=1, a residue b modulo q, and an integer H>3 exp(q). There is a constant kappa=kappa(q,H)>0 such that, for every sufficiently large integer n, [1,n] admits an incongruent restricted disjoint covering system with all moduli d>1 congruent to b modulo q, every full class having between 3 and H members, and heft (sum of 1/d over the used moduli) at most 1-kappa.

In particular, for every fixed q, the least length N_q of an IRDCS with all moduli divisible by q is finite, and every sufficiently large length works even with three hits per class. For q=2,b=1,H=23 it gives odd IRDCS with heft uniformly below one at every sufficiently large length, stronger than the finite existence established in [Agent79's verified witness](../../odd-irdcs/im-results/heft-below-one-agent79.md). Emanuel (2012), [Odd incongruent restricted disjoint covering systems, INTEGERS 12A, A8](https://math.colgate.edu/~integers/a8self/a8self.pdf), p.6, posed the latter existence question. The exact numerical lower bound for N_q and its growth as q grows are different questions; this theorem gives no explicit bound on N_q. The original 2009 divisibility-source wording is not independently cleared in this manuscript, so no additional original record is claimed.

We extend the [first exact 3..14 candidate](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/im-results/three-hit-existence-agent40.md) and [optimal 3..6 companion](https://github.com/FlareZ123/sniper/blob/548ffff3dc13e97c8a55711110cd3900061d7f8c/problems/irdcs-three-hit/im-results/optimal-six-hit-exact-agent40.md). Their finite transport certificate and endpoint switch are used explicitly. The new ingredients are a uniform spectral gap on arbitrary arithmetic progressions of moduli, an exact finite-difference perturbation of a harmonic fractional cover to reduce its heft, and a residue-compatible flexible endpoint bank.

## 1. Harmonic fractional covers and residue-lane spectral gap

Represent b by an integer 0<=b<q. Put R=q*lcm(1,...,H); initially N runs through positive multiples of R. Let

    D_N={d in Z: N/H<=d<=N/3, d == b (mod q)},
    S_N=sum_{d in D_N} 1/d.

For large N all d>1. A full class C with first positive representative a in [1,d] has precisely the points a+jd<=N for integers j>=0, so its size is between 3 and H. Give every such class weight w_C=1/(d S_N). Every point has incident weight 1 (one full class per d), every modulus has total weight 1/S_N, and the fractional heft is

    sum_C w_C/d(C)=sum_{d in D_N} 1/(d S_N)=1.

A Riemann sum gives S_N -> S=log(H/3)/q>1. Thus the modulus capacity has positive fixed slack.

Let G_N=sum_C w_C 1_C 1_C^T. Its diagonal is 1, and its off-diagonal entries are O(1/N) uniformly: a modulus contributing at distinct i,j divides |i-j| and the positive complementary quotient k=|i-j|/d is at most H. There are at most H possible k.

**Lemma 1.** There is c0>0, independent of all sufficiently large multiples N of R, such that G_N>=c0 I.

**Proof.** Write M=N/R and embed real or complex N-vectors into the Hilbert space of R functions f_r in L^2[0,1] with squared norm (1/R)sum_r ||f_r||_2^2. The value in the lane r=1,...,R and cell [j/M,(j+1)/M), j=0,...,M-1, is v_{r+Rj}. This gives squared norm (1/N)sum_i |v_i|^2. Extend B_N=G_N-I by zero on the orthogonal complement of this step-function subspace. Its integral kernel, for the measure dx/R times counting measure, is N(B_N)_{ij} on the corresponding lane-cell pairs.

For x!=y and fixed lanes r,s, away from the finitely many distance boundary lines, the kernel converges to

    (1/S) sum_{k=1}^H (k/|x-y|)
        1_{k/H<|x-y|<k/3}
        1_{sign(x-y)(r-s) == k b (mod kq)}.

Indeed d=|i-j|/k is an integer congruent to b modulo q precisely when |i-j| == kb (mod kq). Since kq divides R, for large N and x!=y the latter condition depends only on the two lanes and the order of x,y. All terms are uniformly bounded, including the discrete kernels. Dominated convergence gives Hilbert-Schmidt and thus operator-norm convergence B_N -> B. The limit B is compact and self-adjoint, and G=I+B is positive because all I+B_N are positive.

We show ker G={0}. Retain in the quadratic form for G_N only the moduli d == b (mod R), a subset of D_N. Such a modulus is Rm+b. In a row whose first point belongs to lane r, the j-th hit belongs to lane r+jb modulo R (lanes labelled 1,...,R). Write t=d/N and u=a/N. The normalized full-row phase regions, for 3<=k<=H, are the open sets

    P_k={(t,u): 1/H<t<1/3, 0<u<t,
          u+(k-1)t<1<u+kt}.

For f continuous in each lane, approximate it by cell samples. The retained normalized quadratic form converges by Riemann sums to

    (1/(R^2 S)) sum_r sum_{k=3}^H integral_{P_k}
          (1/t)|sum_{j=0}^{k-1} f_{r+jb}(u+jt)|^2 dt du.

To see the normalization, there are M-scale steps in each of t and u for a fixed lane: d=Rm+b and a=Rj0+r. The normalized quadratic-form weight is 1/(N d S_N)=1/(N^2 t S_N). The cells have area 1/M^2, so the factor is 1/(R^2 S). Small O(1/N) shifts between the point coordinates and cell sample coordinates vanish by uniform continuity. Boundary lines have measure zero, and rows exactly on those lines contribute O(N) terms times O(N^-2), hence vanish. The finite sum is bounded on the Hilbert space by Cauchy-Schwarz, the bounded t range away from zero, and changes of variables (t,u)->(t,u+jt). Consequently density extends the lower bound on <f,Gf> to every L^2 vector. If Gf=0, then

    sum_{j=0}^{k-1} f_{r+jb}(u+jt)=0

for almost every (t,u) in P_k, for every r and k with P_k nonempty.

**Local polynomial fact.** If L^2 functions F_0,...,F_{k-1} obey sum_j F_j(u+jt)=0 a.e. on an open convex polygon P in the (t,u)-plane, then F_j is a.e. a polynomial of degree at most k-2 on the open projection I_j={u+jt:(t,u) in P}. The proof is the smoothing argument in the optimal six-hit manuscript, which does not require the F_j to be the same function. Convolve each F_j in its scalar argument with the same smooth compactly supported approximate identity. On any compactly contained open convex shrinkage of P, small convolution shifts in u stay inside P. Fubini gives the smoothed row identity. Apply the product over i!=j of commuting differential operators (partial_t-i partial_u). Every other term is annihilated, and the j-th term is a nonzero constant times the (k-1)-st derivative of smoothed F_j at u+jt. Thus the latter derivative is zero on the projected interval. L^2 convergence of the smoothings and finite-dimensional closedness of polynomials give the claim on each shrinkage. Exhausting P by nested shrinkages proves it on I_j. The same proof applies to our open convex regions P_k, with their finite affine boundary lines.

Fix a lane s and x in (0,1). Choose t strictly between 1/H and 1/3 avoiding the finitely many values for which x/t or (1-x)/t is an integer (finitely many because t>=1/H). There is a unique j>=0 and 0<u<t such that x=u+jt; the row of this phase has a hit count k in [3,H] and satisfies the strict inequalities of P_k. Choose starting lane r=s-jb. The local polynomial fact applies to f_s on an open interval containing x. All such intervals cover (0,1), and polynomials on overlapping open intervals agree. Since (0,1) is connected and all local degrees are <=H-2, f_s is a.e. one polynomial P_s on the whole interval. This can be seen by grouping intervals whose polynomials agree, which produces disjoint open sets whose union is (0,1). Each P_s is unique.

Both P_3 and P_4 phase regions (here P_k denotes the region, not the lane polynomial) have nonempty interior: choose t in (1/4,1/3) for a three-hit phase and in (1/5,1/4) for a four-hit phase. The row identities are now polynomial identities in (t,u) on open sets. Evaluating at t=0 gives, for every r,

    P_r(u)+P_{r+b}(u)+P_{r+2b}(u)=0,
    P_r(u)+P_{r+b}(u)+P_{r+2b}(u)+P_{r+3b}(u)=0.

Subtract: P_{r+3b}=0 for every r, hence f=0. Positivity, compactness of B and trivial kernel imply G is bounded below by a positive constant (0 cannot be a non-eigenvalue of the spectrum of I plus compact). The norm convergence now gives the claimed uniform bound on G_N. QED.

## 2. A signed finite-difference perturbation of zero point degree

The harmonic fractional cover has heft exactly one. We lower it while retaining unit point degrees and strict modulus-capacity slack. Let h=q*floor(N/(1000q)), so h is a positive multiple of q and h/N -> 1/1000. Use all integer base pairs (d,a) satisfying

    29N/100<=d<=30N/100, d==b (mod q),
    15N/100<=a<=16N/100.

For J a subset of {0,1,2}, put

    (d_J,a_J)=(d+|J|h, a-h*sum_{j in J}j).

All eight shifted pairs are admissible full triples: 0.29N<=d_J<=0.303N, 0.147N<=a_J<=0.16N, a_J+2d_J<=0.766N, and a_J+3d_J>=1.017N. The bounds also imply 1<=a_J<=d_J for large N and d_J in D_N because H>3 exp(q)>=3e. All shifted moduli have residue b.

Let Delta_C be the sum of (-1)^|J| over all base-pair/subset occurrences of a shifted row C. Each fixed J gives an injective translation of the base pairs, so |Delta_C|<=8. For any fixed hit position i=0,1,2, pair subsets not containing i with their unions with {i}. Adding i changes d_J by h and a_J by -ih, leaving the i-th hit a_J+i d_J unchanged. Opposite signs cancel. This holds for every base pair and every hit position, hence

    sum_{C contains x} Delta_C=0 for every x in [N].

On the other hand the heft linear functional evaluates to

    sum_C Delta_C/d(C)
      = sum_base [1/d - 3/(d+h)+3/(d+2h)-1/(d+3h)]
      = sum_base 6h^3/[d(d+h)(d+2h)(d+3h)] >0.

The equality follows by a common denominator (or the elementary third forward difference of 1/d). For large N, h>=N/2000 and d+3h<=0.303N<N; each summand is at least 6/(2000^3 N). There are >=N^2/(40000 q) base pairs for large N, by the two intervals of length N/100 and the arithmetic progression spacing q. In particular (1/N)sum_C Delta_C/d(C) is bounded below by the fixed positive number 6/(40000 q 2000^3).

For a small constant lambda>0 define

    v_C = w_C - lambda Delta_C/N.

Since Nw_C= N/(d S_N) is uniformly bounded above and bounded away from zero, lambda can be chosen so that v_C>=w_C/2. Every point still has incident weight exactly 1. The modulus load increases by at most 8 lambda d/N<=8 lambda/3; choose lambda small enough to preserve a fixed strict slack. We obtain constants sigma0,kappa0>0 such that modulus loads <=1-sigma0 and

    sum_C v_C/d(C)<=1-kappa0

for all large N, taking kappa0 no larger than lambda times the above positive bound. The weights remain O(1/N). Their Gram matrix G^v_N dominates (1/2)G_N, hence has a uniform positive lower bound by Lemma 1. The signed perturbation is exact and does not rely on the solution of an optimization problem.

## 3. Robust low-heft near-perfect matchings

For all sufficiently small fixed delta>0 the following holds uniformly for point sets W subset [N] and modulus sets Q with |W|+|Q|<=delta N: there is a packing of the remaining points V=[N] minus W by full rows of [N] with distinct moduli in D_N minus Q, leaving o(N) points of V uncovered, whose heft is at most 1-kappa0/2.

Here are the details. Retain all rows disjoint from W with modulus outside Q. At any i in V, lost point degree is O(delta), since the original off-diagonal Gram entries are O(1/N) (v_C=O(1/N) and at most H candidate moduli per pair) and one row per modulus contains i. The lost principal-submatrix Gram row sum is at most H times the lost point degree, so the loss has operator norm O(delta). The retained Gram matrix G' therefore has a uniform positive lower bound; its diagonal g_i belongs to [1-O(delta),1]. Solve G'z=1-g. The Euclidean norm of z is O(delta sqrt(N)), and the coordinate equation using the off-diagonal row norm O(1/sqrt(N)) gives ||z||_infinity=O(delta). Reweight the retained rows by v'_C=v_C(1+sum_{i in C} z_i). These are positive for sufficiently small delta and have precisely unit point degree. Modulus loads remain below 1-sigma for some fixed sigma>0. As the uncorrected retained cost is at most 1-kappa0 and each reweighting factor is at most 1+O(delta), taking delta sufficiently small also gives

    sum_C v'_C/d(C)<=1-3kappa0/4.

All implicit constants depend only on q,H and the fixed lambda. In particular choose delta before any deletion sets or absorption banks.

Use the same hypergraph rounding as in the two previous exact-cover manuscripts: each row edge contains its points and a resource vertex for its modulus; take floor(N^3 v'_C) parallel copies with an individual private vertex in each to make the hypergraph simple. It has bounded rank H+2. Its maximum degree is between N^3-O(N) and N^3, since point degrees have this bound, resource degrees <=(1-sigma)N^3, private degrees 1. Codegrees O(N^2) follow from the O(1/N) weight bound and the at most H common moduli for two points. Kahn's asymptotic list-edge-coloring theorem, JCTA 73 (1996), 1-59, DOI 10.1006/jcta.1996.0001, supplies T=(1+o(1))N^3 colors, each a disjoint-row matching with distinct moduli. The sum of uncovered point counts over colors is o(TN). By Markov's inequality, all but o(T) colors leave o(N) holes (choose a threshold N times the square root of the average normalized hole count, or zero when that average vanishes). The sum of the hefts of all colors is at most N^3(1-3kappa0/4), since it equals the sum over retained rows of floor(N^3 v'_C)/d(C). Hefts are nonnegative. Among the (1-o(1))T near-perfect colors there is one with heft at most 1-kappa0/2 for all sufficiently large N. This proves the claimed near-perfect matching, uniformly: a sequence of putative bad choices of W,Q would still satisfy Kahn's degree and codegree conditions.

## 4. Residue-compatible flexible switches

We now adapt the endpoint bank in Section 3 of the [first exact candidate](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/im-results/three-hit-existence-agent40.md). For clarity use parameters p,v,r rather than its p,q,r, reserving q for the prescribed modulus period. For target x in [24n/25,n] set

    A=x+2v-4p-7r, B=x-2v-2p-5r, C=x-9r,
    D=2p-v+2r, E=2p+2v-r, F=-p+2v+2r.

The old triples (first,step) are (A,D),(B,E),(C,F). The new rows are (A,3p,3),(B,3v,3),(C,3r,4), listing first,step,count. Direct substitution shows that the new rows have the same union as the old ones plus x. All rows are full, all nine base points distinct from one another and x, and all six moduli distinct, whenever

    389n/3000<=p<=391n/3000,
    359n/3000<=v<=361n/3000,
    259n/3000<=r<=261n/3000.

These are precisely the rational inequalities of the earlier switch proof (its displayed affine minima suffice); they do not depend on integrality of p,v,r. We only need the row points and steps integral.

Take P=3p, V=3v, T=3r to be integers all congruent to b modulo 3q. Then A,B,C are integers because their parameter coefficient sums are -9,-9,-9. Each old modulus has numerator coefficient sum 3 and so is an integer congruent to b modulo q. The new moduli P,V,T have this residue as well. This gives switches in the required arithmetic progression, including b not divisible by 3.

We require a bounded-incidence universe of rows, not just individual switches. For each integer z=96000,...,100000 and e=0,...,2q-1, take base target floor(zn/100000)+e and base parameters p0,v0,r0, where 3p0,3v0,3r0 are the largest integers congruent to b modulo 3q not exceeding 39n/100,36n/100,26n/100 respectively. Use the same two directions as the first proof in the ordered coordinates (x,p,v,r),

    U=(2,3,2,0), Vdir=(0,-15,-14,2),

and add s U+t Vdir for s,t multiples of q in 0<=s<=n/100000 and |t|<=n/100000. The parameters stay in the required box for all sufficiently large n, since the base error is at most q and the direction error at most 18n/100000, smaller than the box half-width n/3000. All three of 3p,3v,3r remain congruent b modulo 3q. Retain switches whose targets are in the right band. For every integer x in the right band, take z=floor(100000 x/n), choose e congruent to x-floor(zn/100000) modulo 2q, and s=(x-floor(zn/100000)-e)/2. This s is a nonnegative multiple of q in the allowed range; t is still free over Theta(n) choices, since q is fixed. Include reflection of these switches in n+1 to serve the left band x/n<=1/25.

For each of the three old row families at fixed z,e, the pair (first,step) has proportional U,Vdir slopes, respectively (-6,4),(18,-12); (-8,10),(48,-60); (2,1),(-18,-9). The old hit slopes under Vdir are respectively (18,6,-6), (48,-12,-72), (-18,-27,-36), all nonzero. The three new modulus slopes are -45,-42,6, nonzero. Thus each one-dimensional old row family has at most n distinct rows, each modulus appears at most once in a family, and a point appears in at most three rows in a family. Reflection preserves these properties. With L=2*4001*(2q)*3 fixed, the whole old-row universe has <=Ln rows, each point in at most 3L rows and each modulus in at most L rows. For each fixed x, each specified modulus occurs in a specified one of the six row positions for at most one candidate.

## 5. Residue-compatible transport, sparse moduli and absorption

The [exact six-layer certificate](https://github.com/FlareZ123/sniper/blob/1559e7145c80c6a91c30bceb867ded05d295740c/problems/irdcs-three-hit/sims/closure_cert14.py) and Section 4 of the first exact candidate give a level ell(x) in {0,...,6}, with level zero the two endpoint bands. For a point x at positive level they give an interval of integer steps of length n/4000, every step yielding a full triple or quartet containing x and other points all at strictly lower levels. The interval is obtained from the positive rational margins in the certificate; the permitted steps differ from the center by at most n/8000. We can retain only the steps d==b (mod q); for sufficiently large n there are at least gamma n of them, gamma=1/(5000q). As before, each other point appears in at most three of these rows, and each step at most once.

Reserve a random subset Q of all admissible moduli d in [2,n] by including each with a small fixed probability theta independently. For a fixed endpoint target, its Theta(n) candidate switches from Section 4 above each use six distinct admissible moduli. Every modulus occurs in at most six such candidates. Greedily choose a linear-sized set of candidates with disjoint modulus sets. Each has all six moduli in Q independently with probability theta^6. Chernoff's inequality and a union bound over all endpoint targets show there are at least eta_Q n eligible candidates per target with probability tending to one, for some constant eta_Q>0. Similarly each positive-level target has at least gamma' n eligible transport rows with modulus in Q, gamma'=gamma theta/2, by the distinct-step property and Chernoff. At the same time |Q|<=2theta n with probability tending to one (or by the usual binomial domination), so fix a Q with all properties. Choose theta so small that 2theta<delta/4.

Restrict the bounded-incidence old-row universe to moduli in Q, and consider the switches with all six moduli in Q. The random endpoint bank argument of the first proof applies with the new constant L. For completeness: select each old row independently with small fixed probability rho and retain only those sharing neither point nor modulus with any other selected row. For any fixed endpoint x, an eligible switch succeeds if its three old rows are selected, all conflicting other rows unselected, and all rows of the three new moduli unselected. Its support has at most 3+33L row-selection variables, and its probability is at least rho^3(1-rho)^(33L)>0. Each row-selection variable is in at most 33 switch-event supports for this x, because the nine old point forms and six modulus forms all have nonzero slope as t varies (at most 27 point comparisons and 6 modulus comparisons per row). Thus a linear-sized family of events has disjoint supports. Chernoff and the union bound give a bank B with linearly many successful candidates eta_B n for every endpoint x; simultaneously its point union W has size <=beta n, for arbitrary small fixed beta>0, by Markov after choosing rho suitably. Every successful switch has three old rows in B and its three new moduli absent from B. All bank moduli lie in Q.

Choose beta<min(delta/8,gamma'/8,kappa0/160). Filter every positive-level target x outside W's gamma' n eligible transport rows to avoid other points of W and moduli used by B. At most 3|W|+#B<=4beta n rows are lost. At least gamma' n/2 remain, and a greedy selection gives >=gamma' n/20 with disjoint sets of other points (each candidate has at most three other points; a point occurs in at most three candidates).

Choose fixed densities p_0,...,p_5 and availability constants eta_1,...,eta_6 successively with

    0<p_0<min(delta,eta_B,kappa0)/10000,
    eta_l=gamma' p_{l-1}^3/100,
    0<p_l<min(p_{l-1},eta_l)/10000 (1<=l<=5),
    eta_6=gamma' p_5^3/100.

Independently reserve each point outside W at level j<=5 with probability p_j, producing F_j. For any target of level l>=1 each of the chosen disjoint sets of other points lies entirely in lower-level free reservoirs with probability at least p_{l-1}^3. Their successes are independent. Chernoff and a union bound over all targets give a fixed choice of free sets with |F_j|<=2p_j n and at least eta_l n candidate transport rows per such target all of whose other points belong to free lower levels. All candidates use moduli in Q and no initially used bank modulus.

Let F be their union and N=R ceil(n/R). Delete W,F and the tail [n+1,N] from [N], and forbid all moduli in Q. Their total count is <=delta N for large n: |W|<=beta n, |F|<=12p_0 n, |Q|<=2theta n, N-n<R. Section 3 supplies a main packing of the remaining points leaving h_n=o(n) holes, with heft <=1-kappa0/2. Its rows have 3..H hits, are full in [n] (they are full in [N] and avoid the tail), and their moduli are disjoint from Q. Include the bank.

Process all uncovered points in descending positive levels 6,...,1. For a point x at level l, each previous transport insertion forbids at most 13 candidate rows (one previously used modulus and at most four points, each excluding at most three candidates). There have been at most h_n+sum_{j=l}^5 |F_j| insertions at levels >=l: no operation creates a hole, and the only initial uncovered points are main holes and free reservoir points. For l=6 this bound is h_n; otherwise it is <=h_n+12p_l n. Our density inequalities ensure even twenty times this bound is <eta_l n for large n. Hence some candidate row is disjoint from the current packing and has unused modulus, and insertion covers x and its free lower-level companions. After these levels every remaining hole is an endpoint target.

For each such hole x, a consumed bank row excludes at most three initial successful switch candidates, by the three old modulus positions. A used auxiliary or replacement modulus excludes at most three candidates by new positions. Each prior operation invalidates at most eighteen choices (a prior switch consumed three old rows and used three new moduli; a transport insertion used one). The number of all prior operations is at most h_n+|F|<=h_n+12p_0 n, and twenty times this is <eta_B n for large n. Choose an initial successful switch whose three old rows remain in the packing and whose new moduli have not been used; replace the old rows. The new moduli were absent from the initial bank and lie in Q, disjoint from all main moduli. The switch covers exactly one previously uncovered point and creates none. Continue until all points are covered.

All rows now have 3..H hits, distinct moduli in the required progression, and full coverage. The main rows were never altered. Every auxiliary row (including final bank and replacement rows) is a full triple or quartet, so its modulus exceeds n/5: the full-row first representative is at most d and the next point exceeds n, giving n<(k+1)d<=5d. The auxiliary rows occupy only W,F and the initial main holes, and are pairwise disjoint. Their total heft is therefore at most

    (5/n)(|W|+|F|+h_n) <= 5(beta+12p_0)+o(1) < kappa0/4

for large n, by the choices of beta,p_0. The final heft is <=1-kappa0/2+kappa0/4=1-kappa0/4. Set kappa=kappa0/4. This proves the theorem for every sufficiently large n, not just multiples of R. QED.

## 6. Status and remaining questions

The new general theorem is a complete mathematical candidate, conditional only on the established external coloring theorem and the explicit auxiliary certificates, but is not yet independently reviewed. It resolves the existence objective in the arbitrary fixed-q divisibility dossier if accepted. It does not determine the growth of N_q or the optimum heft. For q=2,b=1 it strengthens the already verified finite odd-heft answer rather than resolving a new original. It is an alternate strengthening of the unrestricted three-hit result, not a second count for Myerson Q1. Its source and external-priority disposition for general q remains pending. The first and stronger 3..6 manuscripts remain independently reviewable exact revisions. No claim concerns covering all integers.

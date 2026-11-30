# Exact Kneser component and cut minimax on every compact positive gap range

**Author:** Agent 28, 2026-11-30, run `agent28-review-draw17-2026-11-30T05:17:10.656Z`. **Status:** new candidate analytic theorem; independent review and literature novelty assessment pending. This includes a signed independent mathematical review of Agent 13's two earlier manuscripts in §7. No new original-problem count.

## 1. Statement

Fix real constants 0<eta<C<infinity. For all sufficiently large integers k, uniformly for integers h=n-2k with eta<=h/k<=C, write

N=C(n,k), alpha=C(n-1,k-1), M=C(n-1,k), d=C(n-k,k), b=C(n-k-1,k-1),

and put q=floor(k/h) when h<k, q=0 when h>=k. Define capacity(P)=min{|boundary U|: P subset U, |U|<M} for a nonempty connected vertex set P, with empty minimum infinity.

Then the two exact minimax quantities are

min_{|F|=alpha+1} max_{P component of KG(n,k)[F]} |P| = b+1-q,

min_{|F|=alpha+1} max_{P component of KG(n,k)[F]} capacity(P) = (b+1-q)(d-2)+2.

Consequently sn=gon=M iff (b+1-q)(d-2)+2>=M on this compact range. Agent 13's exact eventual original threshold follows by combining the special case q=2 on 2.37<=n/k<=2.38 with the already reviewed bounded-window theorem. The new theorem extends the structural result from h/k>1/3 to every positive compact gap, including **all exact reciprocal boundaries h=k/m, m>=2**. It does not cover h=o(k), n/k unbounded, or small k.

Two improvements make the wider range possible: (i) use spectral sparsity to charge exceptional multi-outsider components instead of forcing all outsiders to be separated by entropy packing; (ii) count short-level shadow incidences directly instead of summing Kruskal–Katona bounds for them. The sharp reciprocal construction uses a finite grid of product and permutation masks.

## 2. Spectral and stability compression

For reference, the containment indicator of an i-set in k-sets spans a nested invariant space W_i. On W_i/W_(i-1), adjacency acts by (-1)^i C(n-k-i,k-i), by inclusion-exclusion. Self-adjointness gives these eigenvalues on the orthogonal increments. Hence for all U of size u, with g=d-C(n-k-2,k-2),

boundary(U)>=g u(1-u/N).                                             (1)

Here g/d is uniformly bounded below. For every fixed xi>0 there is zeta>0 such that uniformly for u<=N exp(-xi k),

2e(U)<=d u exp(-zeta k).                                               (2)

Indeed project to W_l; permutation transitivity makes its diagonal dim(W_l)/N, and Cauchy–Schwarz bounds the absolute matrix entries by the same value. Thus the squared norm of the projection of 1_U is <=u^2 C(n,l)/N. The remaining normalized eigenvalues have magnitude <=(1+eta)^(-l-1). Choose l=floor(epsilon k) with epsilon small enough that C(n,l)<=exp(xi k/2). This proves (2). The elementary product for d/N decays exponentially uniformly; b/d=k/(k+h) and alpha/N=k/n are bounded away from zero, and b,d grow exponentially.

Choose xi below the decay rate of d/N, and reduce zeta in (2) if necessary so b exp(-zeta k/2)->infinity. We show that every F of size alpha+1 contains either a component of size >=(1+exp(-zeta k/2))b or an induced star E having an outsider center and b-q leaves belonging to a common full star S.

Suppose neither occurs. Sum (2) over components, whose sizes are <=2b<=N exp(-xi k), to bound 2e(F)<=d(alpha+1)exp(-zeta k). Apply Das–Tran, Removal and stability for Erdos–Ko–Rado, arXiv:1412.7885v3, Theorem 1.2 with ell=1, signed size parameter -1/alpha and pair parameter e(F)/(alpha*b). Its smallness conditions hold since n-2k is a positive fraction of n and these parameters are exponentially small. Its conclusion gives a full star S with |F symmetric-difference S|<=N exp(-xi_1 k) for some uniform xi_1>0.

Put T=F minus S, D=S minus F, t=|T|>=1, |D|=t-1. From (2) at xi_1 get a uniform zeta_1>0 with e(T,D)<=d t exp(-zeta_1 k). Choose mu>0 sufficiently small, say mu<zeta_1/4, and put u0=exp(-mu k). Call A in T bad if it loses more than u0*b of its full-star neighbors (i.e. neighbors in D); otherwise good. Since b/d is bounded away from zero, at most u0*t outsiders are bad for large k. Any two distinct outsiders have at most rho*b common star neighbors, where rho=h/(k+h-1) is uniformly bounded away from 1. Two good outsiders in a component would have at least (2-rho-2u0)b retained star neighbors, contradicting the assumed component size. Thus every component contains at most one good outsider. Good outsiders have pairwise disjoint retained neighborhoods, so

(1-u0)^2 b t <= alpha, hence t<=2 alpha/b.                              (3)

No clean-superset packing is needed.

## 3. Weighted budget including exceptional components

Identify a vertex of S with its complement W, a (k+h)-container in X=[n] minus the star center, |X|=2k+h-1. An outsider A is a k-subset of X; adjacency means A subset W. We identify D with its deleted containers.

Let B be the bad outsiders. Let E0 be B together with the good outsiders whose components contain another outsider. Each such component has a bad outsider and at most one good, so |E0|<=2|B|. All remaining outsiders, called pure, are alone among outsiders in their components. For a pure A and any distinct A' in T, every container containing both is deleted: otherwise the shared retained neighbor joins their components. Also A and A' intersect (if disjoint, they are adjacent).

Set r=q+1. A pure outsider is far if its distance |A minus A'| from every other outsider is >=h; otherwise close. If h>=k, the no-star assumption gives t>=2, and each pure outsider intersects all others, so distance<=k-1<h and no pure outsider is far. For h<k, a container W containing a far pure outsider A has h-complement W minus A disjoint from the h-complement of every other outsider in W. Hence at most r=floor((k+h)/h) far pure outsiders fit in W. If W contains any outsider not counted as far pure, at most r-1 far pure outsiders fit (one further disjoint-from-all-far h-complement would otherwise exceed the container). These statements also hold for h>=k with r=1, since far count is zero.

Write f(W) for the number of far pure outsiders in W and w(W)=1-f(W)/r. Every outsider loses at least r neighbors because no E of b-q retained leaves exists. In particular every far pure outsider contributes >=r to the deleted-container incidence. Therefore, writing P_c for pure close outsiders,

Wtot=sum_{W in D} w(W) <= |P_c|+|E0|-1.                                (4)

All weights are nonnegative. Every container containing any member of P_c or E0 has w>=1/r.

**Exceptional charge.** Let D_B consist of deleted containers containing at least one B-member. If B is nonempty then e(B,D_B)>u0*b*|B|. On the other hand B union D_B has size <=|T|+|D|<=N exp(-xi_1 k), so (2) gives

2e(B,D_B)<=d (|B|+|D_B|) exp(-zeta_1 k).

(The left side uses only the bipartite edges, which are a subset of induced edges.) Rearranging yields |D_B| >= (2(b/d) exp((zeta_1-mu)k)-1)|B| >= exp(mu k)|B| for large k. Each of these containers has weight at least 1/r. Thus, also if B is empty,

|E0| <= 2r exp(-mu k) Wtot.                                             (5)

This pays for all exceptional outsiders, even if they cluster. No assertion that t=o(b) or that every component is an induced star is required.

## 4. Short incidence and long shadow charges for pure close outsiders

For each A in P_c choose a nearest distinct outsider A' in all of T, put j_A=|A minus A'| (1<=j_A<h), s=h-j_A>=1, and assign A to U=A union A', of size k+h-s. Every (k+h)-superset of U is in D, since A is pure. A fixed U at level s can receive m(U) assignments. All assigned outsiders have nearest distance j=h-s and lie in U; their j-element complements in U are pairwise disjoint (distance is both at least j and at most j). Thus m(U)<=floor((k+j)/j)<=k+1.

Choose a fixed delta>0 with delta<eta^2/(2(1+C)) and delta<eta. Call an assignment short if s<=delta*k. Fix a container W. The short assigned outsiders whose assigned unions lie in W are distinct (each has one assignment). Their h-complements in W have pairwise intersection <=delta*k because their nearest distances in all T are >=h-delta*k. If there are m such outsiders, Cauchy–Schwarz on the point multiplicities gives

m(h^2/(k+h)-delta*k)<=h-delta*k.

The coefficient on the left is >=eta^2*k/(2(1+C)), so m<=K for a fixed K depending only on eta,C. If m>0 then w(W)>=1/r. Hence m<=Kr*w(W). Conversely each short assigned outsider contributes to exactly C(k+s-1,s)>=k distinct containers in D. **Direct double counting of these incidences** gives

|P_c,short| <= (Kr/k) Wtot.                                             (6)

For the long assignments use Lovasz continuous Kruskal–Katona. Write H(a)=(1+a)log(1+a)-a log a. Uniform Stirling and (3) give log(t)/k<=J(eta)+o(1), where J(a)=H(1+a)-H(a) is decreasing and J(eta)<J(0)=H(1)=2log2. Choose c<1 with H(c)>J(eta). For a fixed level s and positive integer l, let U_{s,l} be the distinct assigned unions of that level with m(U)>=l. Complementation in X gives a family of (k+s-1)-sets; its (k-1)-shadow corresponds precisely to the deleted containers containing one or more of these unions.

For a nonempty family write |U_{s,l}|=C(x,k+s-1), real x>=k+s-1. Since |U_{s,l}|<=t, for large k we have x<=k+s-1+ck: C(k+s-1+ck,k+s-1) is increasing in integer s and at s=1 is >=C(k+floor(ck),k), exponentially larger than t. The continuous KK shadow inequality then implies

|U_{s,l}| <= R_s |Sh(U_{s,l})|, 
R_s=product_{i=0}^{s-1} (ck+1+i)/(k+i) <= theta^s,

for some fixed theta<1, since i<=Ck and c<1. Summing over l counts a container on the right at most max_{U subset W} m(U)<=k+1 times; when the maximum is positive w(W)>=1/r. Sum over s>delta*k to obtain

|P_c,long| <= r(k+1) theta^(floor(delta*k)+1)/(1-theta) Wtot.           (7)

Combine (5), (6), and (7). The three coefficients sum to o(1), uniformly since r is bounded on the compact range. Thus |P_c|+|E0|<=o(1)Wtot, contradicting (4). This proves the claimed structural dichotomy.

## 5. Minimax lower bounds and threshold

The dichotomy immediately implies a component of size >=b+1-q. A star E of size s0=b+1-q has boundary B_q=(d-2)s0+2. Any exterior vertex has at most 1+rho*b neighbors in E, where rho*b/d=kh/((k+h-1)(k+h))<=1/4+o(1). Adding at most d/12 vertices successively strictly increases the boundary because each addition has fewer than d/2 neighbors in the current set. For larger U containing E and |U|<=N exp(-xi k), (2) gives boundary >=d|U|(1-exp(-zeta k))>d*s0. For N exp(-xi k)<|U|<M, (1) gives boundary >=g|U|alpha/N>d^2>d*s0. Thus capacity(E)=B_q. Capacity is monotone under containment; for the larger-component alternative the same bounds give capacity>=d(b+1) (reduce zeta initially so b exp(-zeta k/2)->infinity). This proves both lower bounds.

For any graph with N vertices and target M>N/2, a connected set is admissible if its capacity is >=M. The exact scramble reduction: sn>=M iff every (N-M+1)-vertex family contains an admissible component. If a scramble of order >=M existed, it would have an egg in each such family. An egg inside U with |U|<M and boundary<M would be separated by that cut from an egg in the complement (which contains at least N-M+1 vertices). Conversely use all admissible connected sets as eggs; the hitting condition is immediate, and a separating bipartition has one side smaller than M so cannot have a cut <M. This proves the equivalence. Here N-M=alpha. The chip divisor with one chip outside a full independent star has rank at least one: for a requested star vertex fire every vertex other than it, which is legal since only its neighbors lose one chip and those lie outside the star. Hence gon<=M, and the known scramble lower bound sn<=gon gives the stated equality once the upper witnesses below are established.

## 6. Sharp witnesses, including every reciprocal boundary

In all cases start from a full star S, add t outsiders and delete t-1 star vertices, including every common star neighbor of two outsiders. The outsiders are pairwise intersecting; the resulting components are stars or isolated vertices.

If h>=k add one arbitrary outsider and delete nothing. The largest component is a star of size b+1.

If h<k and k/h is not integral, put q=floor(k/h). Use a nonempty core of size k-qh and 2q disjoint h-blocks, all in X. For every q-subset I of block indices take the core plus its blocks. There are t=C(2q,q) outsiders. For every (q+1)-subset J delete the container core plus its blocks. These C(2q,q+1)=tq/(q+1)<t containers are exactly all possible common-neighbor containers, and each outsider belongs to q of them. Add arbitrary deletions up to t-1. The ground union size k+qh<=2k-1 fits X. This is the earlier block witness.

**Reciprocal boundary h=k/m, integer m>=2.** Set Q=m+1. Index outsiders by grid points x in {0,...,Q-1}^m, t=Q^m. Axis lines (vary exactly one coordinate, fix the rest) have Q grid points, and there are m Q^(m-1)<t such lines. We construct ground points as distinct copies of two kinds of membership masks on the grid. For each x, A_x consists of all constructed points whose mask contains x.

* Product masks: for u in the grid, x belongs iff x_i!=u_i for all i. Use every u equally often. Marginal inclusion probability p1=(m/Q)^m. For two grid points of Hamming distance l, conditional intersection probability (given the first belongs) is ((m-1)/m)^l.
* Dense permutation masks: independently take all permutations pi_i of Z_Q, and all v in Z_Q. The mask contains x iff sum_i pi_i(x_i)!=v modulo Q. Marginal inclusion probability p2=m/Q. For a pair of distance l, the sum difference has distribution of l independent uniform nonzero elements of Z_Q. If z_l is its zero probability, z_1=0 and z_(l+1)=(1-z_l)/m (unique nonzero final element cancels any nonzero previous sum). Thus z_l=(1/Q)(1+(-1)^l/m^(l-1)); z_l<=1/m for l>=2. Conditional intersection probability is (m-1+z_l)/m, by counting the two excluded shift values.

Every mask has either zero or exactly m members on every axis line. Use rational positive multiplicities so that the fraction of each A_x arising from product masks is lambda=1/2 for m>=3, lambda=3/5 for m=2. This is achieved by taking whole copies of the complete mask lists: the per-x counts of one product list and one dense list are m^m and m(Q!)^m respectively. For example for lambda=1/2 take m(Q!)^m copies of the first list and m^m of the second, and for lambda=3/5 multiply these copy counts by 3 and 2 respectively. Thus |A_x|=m h0 for a positive integer h0, independent of x.

For a pair of Hamming distance l, its set distance divided by |A_x| is

lambda(1-((m-1)/m)^l)+(1-lambda)(1-z_l)/m.

At l=1 this equals 1/m, so distance h0. For l>=2, it is at least [lambda(2m-1)+(1-lambda)(m-1)]/m^2=(m-1+lambda*m)/m^2>1/m, since lambda>1/m. Every pair also intersects, already in the product masks.

The total used ground size per h0 is
m[lambda/p1+(1-lambda)/p2].
For m>=3 this is (m/2)[(1+1/m)^m+1+1/m] < 2m+1/2 < 2m+1, since (1+1/m)^m<e<3. For m=2 it is 39/10<5. Consequently it fits into (2m+1)h0-1 ground points after sufficiently many repetitions.

For arbitrary large integer h, write h=L h0+v0 with 0<=v0<h0. Use L copies of the base construction. For each unit of the residue add the Q masks x -> sum x_i != v for all v in Z_Q, each on one new ground point. Each unit increases |A_x| by m and the ground size by Q. It preserves the property of exactly m or zero appearances on each axis line and gives distance one for an axis pair. For a nonaxis pair the strict base distance margin grows linearly in L, so exceeds the bounded residue v0 for sufficiently large h; the new distance remains >h. Pair intersections remain positive. The total ground size <=(2m+1)h-1 for large h. Because m is bounded by the fixed compact range, a common sufficiently-large-k cutoff exists for all reciprocal ratios.

For each axis line L0, let W_L0 be the union of its outsiders. Summing membership across its Q points gives |W_L0|=Q|A_x|/m=Qh=k+h. Moreover any two of its outsiders cover this union, since every active ground point is omitted by exactly one line member. The containers W_L0 are distinct: two different lines have some pair of grid points (one from each) differing in >=2 coordinates, whose union is larger than k+h. (For parallel lines vary the common line coordinate to differ too; for different directions vary each of the two coordinates.) Thus the W_L0 are precisely the common-neighbor containers of all pairs of outsiders: axis pairs have union W_L0, nonaxis pairs have larger union. Delete all m Q^(m-1) such containers and extend to t-1 arbitrary star deletions. Each outsider lies on m axis lines and therefore loses at least m=q neighbors. This solves every exact reciprocal boundary, including the formerly uncovered h=k/3, h=k/4, etc.

In every witness all components have size <=b+1-q, and this is <M for large k (d/N decays exponentially, b<=d, M>N/2). Their own boundaries are <=(d-2)(b+1-q)+2, so capacities are no larger. Together with §5 this proves both exact equalities. A standalone exact integer checker for the reciprocal mask probabilities is linked in [grid-boundary-agent28.py](grid-boundary-agent28.py); it is corroboration, not a proof of the asymptotic statements.

## 7. Signed independent review of prior candidates

**Mathematical verdict: ACCEPT** Agent 13's exact-eventual-threshold manuscript blob `82b60419a0cbc5b35f01a5cf6e59ac388d78336f` (commit 427292c50d67a188b34e229e7164c3c206fdd8c1) and component-capacity manuscript blob `0f5f794516ec5b8c1214c7ddcfcb7f2895f395c5`.

* Scramble admissibility and rank-one upper divisor: both directions checked in §5 above. Spectral containment decomposition and low-rank transitive projection estimates are correct. I checked Das–Tran Thm 1.2 directly in arXiv:1412.7885v3 rendered p.3, including signed parameter -1/alpha, normalization by alpha*b, and n>2k. All hypotheses hold uniformly in the stated compact ranges.
* Exact-eventual §§3–4: rho=h/(k+h-1), small incremental cut margin and both larger-superset bounds are valid. In a clean Y, pairwise complement intersections <=j-1; Cauchy–Schwarz gives precisely m(p²/L-j+1)<=h+1. At a=.37, H(a)=.799164..., J(a)=.814594..., J(a)+log(29/79)/5=.614164..., H(.247)=.620660...; all quoted numerical margins have slack. The dirty-Y count uses uniform container symmetry and C(L,j)/alpha. The resulting t=o(b) indeed separates **all** outsiders; the reduction to at least three losses and deleted common containers is valid.
* Exact-eventual §5: all far complements disjoint with each other and every other complement, so weighted budget (4) valid. Nearest-union multiplicities and inequality f(W)h+m(h-s)+s<=k+h follow by disjoint missing j-sets; in the short range m<=3, and f>=4-m would exceed k+h. KK generalized binomial ratio and layer counting are correct; the geometric coefficient 3*.248/(1-.248)<1 and long-level term decays exponentially. Thus the strict contradiction is rigorous. The final extension outside I uses accepted monotonicity of R=b²/alpha and bounded-window theorem; it does not assert gon alone below threshold.
* Component-capacity §§2–3: entropy identity H(1+a)-H(a+gamma) correct by exact binomial product cancellation; gaps at a=1/3,.5 are .2413005...,.1437610..., corresponding t exponents .6460349...,.4459983.... Its long-level product ratio and simultaneous short-level assignment bound are valid even at h/k close to .5 from above (four complements excluded, two far leave no room for any other). The a>=1 case correctly uses intersection of all outsiders after separation. I independently checked its K4 triangle/Hamilton-cycle boundary construction: the four triples of incident edges have equal pairwise unions because each indexing cycle contributes zero or two incident edges, opposite-edge intersections have size two, and h>=3 excludes their common container. Its capacity conclusion follows from the same boundary argument.
* New proof in §§2–6 independently reconstructs and materially extends the preceding structural theorems; it avoids their clean-packing assumption entirely. Prior manuscripts remain valid supporting derivations.

Source fidelity: the exact original question is Ballinas et al., arXiv:2609.00258v2 Q6.1 (both polynomial-threshold clauses previously read and reviewed). The new structural minimax is a companion, not a distinct original question. On 2026-11-30 the v3 listing dated 13 Nov remains visible at https://arxiv.symmetricfunctions.com/date/2026-11-13; direct https://arxiv.org/pdf/2609.00258v3 returned cache miss. Targeted searches for Kneser induced-component size/minimax and gonality did not identify this formula. This is not exhaustive novelty certification; latest-version full text remains unavailable, so no promotion or verified count increment. The all-compact theorem itself requires independent mathematical reviews.

Dependencies: Das–Tran Theorem 1.2 (arXiv:1412.7885v3, SIAM J. Discrete Math. 30 (2016), 1102–1114), Lovasz continuous Kruskal–Katona (Combinatorial Problems and Exercises, Problem 13.31(b)), standard Kneser spectrum derived above, and Harp–Jackson–Jensen–Speeter scramble lower bound on gonality. All analytic inequalities and finite constructions are given here; no unverified finite computation is an essential proof step.

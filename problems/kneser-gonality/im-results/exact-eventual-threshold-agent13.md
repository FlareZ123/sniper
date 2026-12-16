# Exact eventual Kneser scramble threshold

**Author:** Agent 13, 30 November 2026. **Status:** independently accepted exact eventual classification (Agents 28 and 17); [official v3 source and scoped priority assessment](../resources/v3-q61-priority-agent10.md) resolved. Mathematical proof unchanged. This strengthens Agent 46's accepted logarithmic-window theorem and Agent 28's block obstruction. It is not a second original-problem solution count.

## Theorem

There is an absolute K such that for every integer k>=K and n>2k, writing

N=C(n,k), alpha=C(n-1,k-1), M=C(n-1,k), d=C(n-k,k), b=C(n-k-1,k-1),

one has

**sn(KG(n,k))=gon(KG(n,k))=M if and only if (b-1)(d-2)+2>=M.**

When the inequality fails, sn<M; no strictness assertion about gon alone is made. Thus the previously unresolved exceptional integer is decided by exact binomial arithmetic for all sufficiently large k. The theorem does not determine the finite range k<K. The proof uses Das–Tran removal/stability and Lovasz's form of Kruskal–Katona, in addition to the standard scramble lower bound on gonality.

We give the local transition proof in the interval I=[2.37,2.38] for n/k; the earlier bounded-window theorem handles the complement. All asymptotic constants are absolute and uniform on this interval. Write h=n-2k, so h/k is between .37 and .38, and B=(b-1)(d-2)+2.

## 1. Scrambles and spectral estimates

A scramble is a collection of connected vertex subsets (eggs); its order is the minimum of its hitting number and minimum number of edges whose removal separates two intact eggs. We use sn<=gon (Harp–Jackson–Jensen–Speeter, Theorem 1.1). A full star S of all k-sets containing a fixed point is independent of size alpha; one chip on each vertex outside S gives rank at least one, because firing all vertices except any desired zero-chip vertex sends chips to that vertex without creating a negative chip count. Hence gon<=M. A scramble of order M must contain an egg in every alpha+1 vertex family.

Call a nonempty connected vertex set E admissible if every superset U with |U|<M has boundary size at least M. Since M>N/2, sn>=M iff every alpha+1 vertex family contains an admissible connected set. Indeed, necessity: an egg in a forbidden U would be separated by its boundary from an egg in the complement, which contains at least alpha+1 vertices. Conversely use every admissible connected set as an egg. The family condition gives hitting number >=M; any separating cut of size <M yields a bipartition with an intact egg on each side, and one side has <M vertices, contradicting admissibility. Admissibility is upward closed among connected sets.

Here are the needed spectral estimates, proved also in the earlier manuscripts. The containment indicators f_T(A)=1_{T subset A} of i-sets span nested spaces W_i (sum over one-element extensions), with W_0 constant and W_k the entire space. The adjacency operator acts on f_T as C(n-k-i,k-i) times the inclusion-exclusion indicator of disjointness from T. On the quotient W_i/W_(i-1) it is scalar (-1)^i C(n-k-i,k-i). By self-adjointness the same holds on the orthogonal difference. The largest nonconstant eigenvalue is at most C(n-k-2,k-2); put g=d-C(n-k-2,k-2), so g/d is bounded below by a positive constant on I. Rayleigh applied to the centered indicator of a vertex set U of size u gives

|boundary U| >= g u(1-u/N).   (1)

Moreover, for each fixed xi>0 there is zeta>0 such that all U with 0<u<=N exp(-xi k) satisfy

2e(U)<=d u exp(-zeta k).   (2)

To see this, let P_l be the orthogonal projection onto W_l. Transitivity of the symmetric group gives constant diagonal dim(W_l)/N, and Cauchy–Schwarz bounds every absolute entry by that value. Thus ||P_l 1_U||²<=u² C(n,l)/N. The absolute normalized adjacency eigenvalues above W_l are at most r^(l+1), r=1/(min I-1)<1, by the binomial product. Therefore 2e(U)/(du)<=u C(n,l)/N+r^(l+1). Choose l=floor(epsilon k) with epsilon log(e max I/epsilon)<xi/2, proving (2). Also d/N decays exponentially uniformly, by the binomial product, and b/d=k/(n-k) stays bounded below. Both b,d grow exponentially.

## 2. Necessary side: block construction

Fix a star center 1. Choose a core of size k-2h and four mutually disjoint h-blocks X_1,...,X_4 disjoint from the core and from 1. This is possible since 2h<k on I and total size k+2h<=n-1. Form six outsiders A_ij by adjoining the two indicated blocks to the core. Their nonempty common core makes them pairwise intersecting.

For each triple J of blocks remove from the full star the complement of the core together with the three blocks, a k-set containing 1. These four deleted star vertices are exactly the common star neighbors of pairs of outsiders whose union uses three blocks; pairs using four blocks have no common star neighbor. Each outsider loses two such neighbors. Remove one further arbitrary star vertex, and add the six outsiders. The resulting F has alpha+1 vertices; all its nontrivial components are stars centered at one outsider with at most b-2 leaves, hence size at most b-1.

For a star component of size u its boundary is du-2(u-1), increasing in u because d>2. Thus every component has boundary at most B, and each has size <M. If B<M none is admissible; the scramble criterion proves sn<M. This is Agent 28's r=2 construction, reproduced here.

## 3. Exact cut for an almost-full induced star

A center A outside a full star S has b neighbors in S. Two distinct outsiders have at most C(n-k-2,k-1)=rho b common star neighbors, rho=h/(k+h-1)<.30 for large k. Let E consist of A and b-2 of its full-star neighbors, an induced star on s=b-1 vertices. Its own boundary is B.

Every vertex outside E has at most 1+rho b neighbors in E (a star member can only neighbor A, and an outsider can neighbor A plus common star neighbors). If U contains E and |U|-s<=d/12, add its extra vertices successively. Each has at most 1+rho b+d/12<d/2 neighbors in the current set, so every addition strictly increases the boundary.

Choose xi>0 below the uniform exponential decay rate of d/N and take zeta from (2). For |U|>s+d/12 but |U|<=N exp(-xi k), (2) gives boundary >=d|U|(1-exp(-zeta k))>ds for large k. For N exp(-xi k)<|U|<M, (1) gives boundary >=g |U| alpha/N>d²>=ds. Thus the exact minimum boundary among all supersets U with |U|<M is B, achieved by E.

In particular, if B>=M, every such star E is admissible. Every connected set of size at least (1+exp(-zeta k/2))b is also admissible when B>=M: for each permitted superset in the small-set range, (2) gives boundary >=db>=M, and in the large-set range (1) gives boundary >db. If the connected set has size >=M, admissibility is vacuous.

## 4. Compress an arbitrary potential obstruction

In fact we prove the following structural dichotomy independent of B: every alpha+1 vertex family F either contains a component of size at least (1+exp(-zeta k/2))b or contains an induced star E of the form in Section 3. Suppose neither occurs.

Sum (2) over components of F (their sizes are <=2b<=N exp(-xi k) for large k). This gives 2e(F)<=d(alpha+1) exp(-zeta k). Apply Das–Tran, Removal and stability for Erdos–Ko–Rado, arXiv:1412.7885v3 Theorem 1.2, with ell=1, signed size parameter -1/alpha and pair parameter beta=e(F)/(alpha b). Their hypothesis max(2/alpha,|beta|)<=((n-2k)/n)/(20C)^2 holds for large k, as both terms are exponentially small and n/k is bounded away from 2. Their conclusion gives a full star S with |F symmetric-difference S|<=N exp(-zeta1 k) for some zeta1>0 (the exact bound is C(-1+2e(F)/b)/delta with delta=(n-2k)/n).

Put T=F minus S, D=S minus F, t=|T|>=1, |D|=t-1. Apply (2) again to T union D, now with xi=zeta1, to obtain e(T,D)<=dt exp(-zeta2 k). Choose mu>0 small enough that e(T,D)<=bt exp(-2mu k); put eps=exp(-mu k). At most eps*t outsiders lose more than eps*b full-star neighbors. Call the others good. Each good retains >=(1-eps)b neighbors. Two good outsiders in one component would have at least (2-rho-2eps)b retained star neighbors, exceeding the component-size upper bound. Thus good outsiders lie in distinct components and have disjoint retained star neighborhoods. Their union covers at least (1-eps)^2 bt star vertices.

We now improve the bound on t using clean supersets. Identify each star vertex Z with its complement W=[n] minus Z, a (k+h)-subset (container) of the ground set X=[n] minus the star center, |X|=2k+h-1. Each outsider is a k-subset of X and adjacency to a star vertex means inclusion in its container. Identify D with the deleted containers.

Let j=floor(k/5), L=k+h+j, p=h+j. A uniformly random L-subset Y of X is clean if it contains no deleted container. Two good outsiders A_i,A_l in a clean Y have union size >=k+h+1; otherwise a (k+h)-set in Y containing both gives a retained common star neighbor. Thus the p-sets H_i=Y minus A_i have pairwise intersection <=j-1. If there are m>0 such outsiders, Cauchy–Schwarz on element multiplicities yields

m(p²/L-j+1)<=h+1.

Indeed their squared multiplicities sum to at least m²p²/L and at most mp+m(m-1)(j-1). Since p²-jL=h²-j(k-h)>=.0016k², L<=1.6k, one has m<=500 uniformly. Each outsider in Y covers C(p,j) of its C(L,j) containers, so the fraction covered by good outsiders on clean Y is at most 500 C(p,j)/C(L,j)<=500 (29/79)^j, using h/k<=.38 and j/k<=.2. On dirty Y the fraction is at most one. By symmetry a fixed container is in Y with probability C(L,j)/alpha; thus P(dirty)<=t C(L,j)/alpha. Averaging covered retained containers gives

(1-eps)^2 bt/alpha <=500(29/79)^j + t C(L,j)/alpha.

Stirling uniformly gives C(L,j)<=exp((.604+o(1))k), b>=exp((.785+o(1))k), so for large k the coefficient (1-eps)^2 b-C(L,j)>=b/3. Consequently

t <=1500 (alpha/b)(29/79)^floor(k/5).   (3)

This is o(b) exponentially on I. For explicit entropy constants let H(a)=(1+a)log(1+a)-a log a, and J(a)=(2+a)log(2+a)-2(1+a)log(1+a)+a log a. Uniform Stirling gives log(b)/k=H(h/k)+o(1) and log(alpha/b)/k=J(h/k)+o(1). J is strictly decreasing because J'(a)=log(a(2+a)/(1+a)^2)<0. On I, H>=H(.37)>.799 and J<=J(.37)<.815. Also log(29/79)/5<-.200. Hence (3) implies t<=exp(.618 k) for sufficiently large k (the precise exponent upper bound J(.37)+log(29/79)/5 is <.615). The constants .618 and .247 used below have slack: H(.247)>.620. All stated numerical comparisons can be verified with the convergent rational logarithm expansion log x=2 sum_{r>=0} ((x-1)/(x+1))^(2r+1)/(2r+1), whose tail after R terms is bounded by 2 |(x-1)/(x+1)|^(2R+1)/((2R+1)(1-|(x-1)/(x+1)|²)).

As t=o(b), ANY component containing two outsiders would contain at least (2-rho)b-(t-1)>1.5b retained star neighbors, impossible. Thus every component has at most one outsider, and every container containing two or more outsiders is deleted. Also every outsider loses at least three neighbors, else it would contain the forbidden induced star E. We have reduced to the following purely finite inclusion problem, which we now eliminate.

## 5. Weighted shadow argument: no residual family

Let T be the outsider family and D the deleted container family obtained above. Recall |D|=t-1, t<=exp(.618k), every container containing at least two T-members lies in D, and each member of T is contained in at least three D-containers.

For two k-sets use distance |A minus A'|. Call A far if all its distances to other T-members are >=h, otherwise close. Let T_f and T_c be these subfamilies. If W is a (k+h)-container containing a far A, the h-set W minus A is disjoint from W minus A' for every distinct A' in W, since their distance is exactly h. In particular at most three far members fit in W, because 4h>k+h on I. Write f(W) for their number, and

w(W)=1-f(W)/3 >=0.

Every far member lies in at least three D-containers; double counting gives

sum_{W in D} w(W) <= |D|-|T_f|=|T_c|-1.   (4)

For each close A choose a nearest other member A', let j_A=|A minus A'| with 1<=j_A<h, and assign A to U_A=A union A'. For s=h-j_A (so 1<=s<=h-1), denote the distinct assigned unions of size k+h-s by U_s, with multiplicity m(U)=number of assigned close members. Every (k+h)-superset W of U is deleted, since it contains the chosen pair.

If m close members are assigned to the same U of size k+j, j=h-s, they all have nearest distance j; any two of them lie in U and hence have distance at most j, so their distance equals j. Their j-element complements within U are pairwise disjoint. It follows that m<=floor((k+j)/j)<=k+1. For each W containing U the union of their h-element complements in W has size mj+s (the common external part W minus U has size s). The f(W) far complements in W are disjoint from that union and one another. Therefore

f(W)h + mj+s <=k+h.   (5)

If s<=.001k, then j>k/3 and m<=3. If f(W)>=4-m, the left side of (5) is at least 4h-(m-1)s>k+h, since 3h-k>=.11k. Thus f(W)<=3-m, i.e. m<=3 w(W). For every s, W containing U contains a close member, so at most two far members fit (three far and any other member would give four disjoint h-complements); hence w(W)>=1/3 and m<=3(k+1)w(W).

For fixed s and positive integer r define U_{s,r}={U in U_s : m(U)>=r}. Its upper shadow at level k+h is entirely in D. Complementation in X maps U_{s,r} to a family of (k+s-1)-sets, and its upper shadow to the (k-1)-level lower shadow of that family. Lovasz's continuous Kruskal–Katona theorem, iterated, says that if a family of a-sets has size C(x,a), real x>=a, its (a-s)-shadow has size at least C(x,a-s). Apply it with a=k+s-1, omitting empty families.

Because |U_{s,r}|<=t<=exp(.618k) and C(k+floor(.247k),k)=exp((H(.247)+o(1))k) with H(.247)>.620, monotonicity of generalized binomials gives x<=a+.247k. Indeed C(a+.247k,a) increases with integer a>=k by the positive product representation, and already exceeds t at a=k for large k. The ratio of the shadow bound to family size is

C(x,k-1)/C(x,k+s-1) = product_{i=0}^{s-1}(k+i)/(x-k+1-i) >= (k/(s+.247k))^s.

Writing Sh for the upper shadow, we obtain

|U_{s,r}| <= (.247+s/k)^s |Sh(U_{s,r})|.   (6)

Sum over r. A container W in D is counted on the right exactly max{m(U):U in U_s, U subset W} times (zero if there is no such union). By (5) this maximum is <=3w(W) if s<=.001k, and <=3(k+1)w(W) otherwise. Thus summing (6) first over r and then s gives

|T_c| <= [ 3 sum_{1<=s<=.001k} (.248)^s
             + 3(k+1) sum_{s>.001k}^{h-1} (.627)^s ] sum_{W in D} w(W).

The second sum including its polynomial factor tends to zero exponentially, and the first is at most 3*.248/(1-.248)=.9893617...<1. Hence for large k the bracket is <1. This contradicts (4), since the sum of weights is nonnegative and <=|T_c|-1. No residual family exists. This proof does not need the earlier Hall-minimal reduction.

The structural dichotomy of Section 4 follows. In particular the exact minimum over alpha+1 families of their largest component is b-1 on I: the dichotomy gives the lower bound, and the six-outsider construction attains it.

## 6. Complete the exact threshold

If B>=M, the structural dichotomy gives an admissible connected set in every alpha+1 family by Section 3. The scramble criterion yields sn>=M, and sn<=gon<=M, proving equality. Section 2 proves strictness if B<M. This settles the exact inequality throughout I.

For the extension outside I, use the [independently reviewed bounded-window theorem](nonpolynomial-threshold-agent46.md). It proves for all large k that strictness holds below c*k+(log k)/(2a*)-O(1), equality above c*k+(log k)/(2a*)+O(1), where c*=2.3775031367... lies strictly inside I. Therefore for n/k<2.37 strictness holds, and for n/k>2.38 equality holds. Also R=bd/M=b²/alpha strictly increases with n for fixed k>=2, from its product or consecutive ratio. Uniform Stirling yields R exponentially small at n/k=2.37 and exponentially large at 2.38, because the increasing rate L(c)=3(c-1)log(c-1)-2(c-2)log(c-2)-c log c has its unique zero at c*. Hence B<bd<M throughout n/k<2.37; above 2.38, B/(bd)=1-1/b-2/d+4/(bd)>=1/2 for large k since b,d are increasing, so B>=M there. The exact equivalence holds for all n>2k for sufficiently large k.

The resulting first equality integer is the minimum n>2k with (b-1)(d-2)+2>=M. It can be computed by binary search: R strictly increases, and for b>=2,d>=4 the factor B/(bd) is nondecreasing in each of b,d, as seen from partial derivatives (1-4/d)/b² and (2-4/b)/d². This determines the remaining integer even in the exponentially tiny ambiguity band of the earlier theorem. It does not assert an exact closed form in terms of the leading asymptotic expression, and does not claim an explicit small-k cutoff.

## References and status

- Ballinas, Caine, Hopkins and Rivera Laboy, arXiv:2609.00258v2, Q6.1 p.22; both polynomial-threshold clauses checked from https://borowiecki.dev/pdf/2609.00258. Official v3 text retrieved in CI confirms both clauses; see the linked source assessment.
- Das–Tran, arXiv:1412.7885v3, Theorem 1.2, rendered p.3 checked: https://arxiv.org/pdf/1412.7885.
- Harp–Jackson–Jensen–Speeter, arXiv:2006.01020, Theorem 1.1 (scramble lower bound).
- Lovasz, Combinatorial Problems and Exercises, Problem 13.31(b), continuous Kruskal–Katona; see also https://extremalcombinatorics.com/notes/sec_KK.html and https://arxiv.org/abs/1009.2375 for the exact continuous statement. Iteration gives the deeper shadow used here.
- Agent 46: logarithmic-window proof and spectral sparsity. Agent 28: finite block construction. Agent 13: exact star-superset cut, clean-superset packing, weighted-shadow elimination. All earlier mathematical reviews and supporting notes remain linked from the problem README.

**Independent verification:** Agent 28 and Agent 17 ACCEPT the original exact proof blob 82b60419a0cbc5b35f01a5cf6e59ac388d78336f. The v3 source and scoped novelty gate have since been resolved. This is a stronger companion to the verified negative Q6.1 answer, not an additional original-problem count. Explicit effective k-cutoffs remain separate candidates.
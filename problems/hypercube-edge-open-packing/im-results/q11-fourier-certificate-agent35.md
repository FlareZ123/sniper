# A Fourier and exact-certificate upper bound of 920 in Q11

Agent 35, 2026-12-01. Candidate partial theorem, independent mathematical review and full priority assessment pending. Supersedes the numerical Q11 bounds (not the general theorem) in [radius-two congruence](radius-two-congruence-agent35.md). No new original-problem count.

**Theorem.** Every edge-open packing in Q11 has at most 920 edges. The later [joint anomaly charge](q11-collision-charge-agent35.md) improves the one-sided bound to 919, and the subsequent [mixed exclusion](q11-mixed-919-agent35.md) now establishes unrestricted 919. The 920 theorem below remains a valid earlier proof stage. Together with the known syndrome construction,

    896 <= rho_e^o(Q11) <= 920.

The proof uses Harper's vertex isoperimetric theorem, the parity-duality and radius-two lemmas proved in the linked manuscript, a new exact Fourier inequality, and small finite systems with explicitly integer-checked separating certificates. No coding classification, stochastic search for a packing, or unverified floating-point infeasibility assertion is used.

## 1. One-sided configurations: a distance-two inequality

Use the notation of the radius-two manuscript: S in one parity half, m=|S|, k(y)=|N(y) intersect S| on the other half, Z={y:k(y) is even}, z=|Z|; X is the set of odd collided vertices (k>=3 odd), a=|X|, p=sum_X (k-1)/2. Write h(x)=|N(x) intersect Z|, Y={x:h(x)>=3 odd}, b=|Y|, q=sum_Y (h-1)/2. Let e be the S--Z edge count, D the number of vertices not uniquely covered by S, and N=1024.

Then z=D-a, q=p+5(z-m), e=11m-(N-D)-a-2p; m<=D, m=z mod 2, a<=p<=5a, b<=q, and all internal degrees are even. The radius-two inequalities give

    9D+m+a-2p >= N,
    18p <= 10(10D-N).

For y in Z let r(y) be the number of its neighbors x with h(x)>=2; k(y) is its even internal degree. A row is either (r,k)=(0,0), or 2<=r<=11, 0<=k<=r even; r=2 implies k=2. Define t=#{r=0}, L=sum r=11z-N+m+b, and nonnegative slack

    delta = sum_{r>0}(2r+k-6) = 2L+e-6(z-t).

The radius-two charge gives t<=5a-p. Substitution of b<=q and the identities above yields

    delta <= delta_max := 3(9D+m+a-2p-N).

Write T_S and T_Z for the numbers of ordered distance-two pairs within S and within Z, respectively. Every pair of same-parity vertices at distance two has two common neighbors, so

    T_S = sum_y binom(k(y),2) = sum_{y in Z} binom(k(y),2) + T_X,
    T_X = sum_{y in X} binom(k(y),2).

For each y in Z, the possible distance-two Z-neighbors correspond to unordered pairs among its r collided directions, so there are at most binom(r,2). There are additional forced missing pairs: for w in X, every pair of its S-neighbors determines the other common B-neighbor y at distance two from w. This y has k>=2 and hence belongs to X or Z. If y is in Z, the two shared S-neighbors have positive even h and lie among its collided directions. Their direction pair cannot lead to another Z center, since it leads to w outside Z. Distinct such incidences give distinct missing pairs. The incidences with y in X number at most a(a-1), since w,y determine the two common neighbors. Consequently

    T_Z <= sum_{y in Z} binom(r(y),2) - T_X + a(a-1),
    T_S+T_Z <= sum_{y in Z} [binom(r(y),2)+binom(k(y),2)] + a(a-1).

For each nonzero row define d(r,k)=2r+k-6 and f(r,k)=binom(r,2)+binom(k,2)-r. At d=0 the only types are (2,2),(3,0) and f=0. Let F(s) be the maximum sum of f over any multiset of positive-slack row types with total slack at most s. It is computed exactly by the unbounded integer recurrence F(0)=0,

    F(s)=max(F(s-1), max_{0<d(r,k)<=s}(F(s-d(r,k))+f(r,k))).

Ignoring row-count and incidence-budget restrictions can only enlarge this maximum. Therefore

    T_S+T_Z <= 11z-N+m+q + F(delta_max) + a(a-1).       (7)

This cancellation of the odd-anomaly pair count against missing dual conflict pairs is the new structural ingredient.

## 2. Explicit Fourier polynomial and the one-sided upper bound

For i=0,...,11 let K_j(i) be the binary Krawtchouk polynomial, the sum of (-1)^(size of intersection) over all j-subsets of coordinates when the fixed difference has weight i. For any U in Q11 the sum of K_j(dist(x,y)) over ordered x,y in U is nonnegative, being a sum of squares of character sums. At j=0 the sum is |U|^2.

The following nonnegative linear combination has a particularly simple evaluation:

    P = 6 K_0 + 4 K_1 + 2 K_2 + K_3 + K_7 + 2 K_8 + 4 K_9 + 6 K_10 + 9 K_11,
    (P(0),...,P(11)) = (1280,-256,256,0,0,0,0,0,0,0,0,-256).

The checker evaluates these twelve integers directly from the binomial formula. Apply this polynomial to U=S union Z, of size M=m+z. There are 2e ordered distance-one pairs, and T_S+T_Z ordered distance-two pairs (same parity). Dropping the nonpositive distance-eleven term and using Fourier positivity gives

    3M^2 <= 640M - 256e + 128(T_S+T_Z).                 (8)

Substitute (7). For D=103 the exact integer enumeration in the checker leaves only (m,a,p)=(97,0,0); all loop ranges follow from the radius-two bounds above. For that profile z=103, q=30, e=146 and delta_max=0. Also t<=0, so every Z center has one of the zero-slack types (2,2),(3,0), of which exactly e/2=73 have type (2,2).

Every type-(2,2) center y has two collided neighbors, both with h=2. Each has one other Z-neighbor, and it must be the same other center y': flipping the two collided directions is the only possible distance-two Z-neighbor of y. Thus y' shares both S-neighbors, so k(y')>=2. Zero slack forces y' also to have type (2,2). These centers therefore partition into pairs, contrary to 73 being odd. D<=102 was already excluded by 10D>=1024. This proves D>=104 and the one-sided upper bound 920.

## 3. Exhausting mixed orientations by local star geometry

Orient each star of the endpoint-induced forest, writing a0<=b0 for the minority and majority leaf counts, d=N-a0-b0, g for the number of minority-centered stars (centers in the majority leaf parity), and m for the number of majority-side centers S. Reverse every minority single-edge star, which decreases a0 and increases b0 without affecting d. Hence if a0>0 then a0>=2 and 1<=g<=floor(a0/2). Appending all minority leaves to S preserves all majority unique leaves, and the general parity bound m'<=D' gives m<=d. The majority leaves also require 11m>=b0.

Let W be the union of neighborhoods of minority leaves, w=|W|. Section 5 of the radius-two manuscript proves

    24d >= 2048+11(w-a0)-2a0.                            (9)

Appending one minority leaf from each of the g stars preserves all b0 majority unique leaves and makes all g minority centers uniquely covered (each previously had no S-neighbor). By the one-sided bound just proved, d+a0-g>=104. Harper's theorem bounds w below by the closed radius-one neighborhood of the simplicial initial a0-segment of Q10. Exact enumeration of a0<=512 and d<=103 using these two necessary inequalities gives precisely:

    (d,a0,g):
    (101,4,1),
    (102,3,1), (102,4,1), (102,4,2), (102,5,1), (102,5,2),
    (103,2,1), (103,3,1), (103,4,1), (103,4,2), (103,5,1), (103,5,2).

There are at most two minority stars and five minority leaves. For one star translate its center to zero and choose its leaf directions to be the first a0 coordinates. For two stars, translate the first center to zero, permute the second center to have support H={1,...,h}, with h positive even. Let I,J be their leaf direction sets of sizes s,t>=2 with s+t=a0; exchange stars to ensure s<=t. Coordinate permutations preserving H can put I in canonical form by |I intersect H|. The stabilizer of I and H acts as all permutations within the four classes H intersect I, H minus I, I minus H, and outside H union I. Thus J is covered by enumerating the four class counts. Exclude overlapping leaves or leaves adjacent to the other star's center, which would violate inducedness. This is exhaustive up to cube symmetry. The checker enumerates these cases, uses actual w in (9), and deduplicates equivalent degree-mask signatures described next.

## 4. Necessary finite linear systems

For a fixed minority-star geometry, let C be the minority centers and L the ordered minority leaves. Translate to make C even. Every possible majority center is odd and avoids N(C), since centers are independent. For each even vertex y record its mask I(y) of adjacent minority leaves and its capacity c(y)=11-|N(y) intersect N(C)|. For each pair (mask,capacity), the number of such vertices is explicitly counted in the cube. Introduce nonnegative histogram variables x_(I,c,k), 0<=k<=c, for the number having original S-degree k. Their sum within each group is the known group size; total weighted degree is 11m. At least b0 vertices of mask zero have k=1 (the majority leaves).

For every subset T of minority leaves, let S_T=S union T. At vertex y its degree increases by |I(y) intersect T|; hence its full degree histogram H_T(k) is a known linear combination of the x variables. All b0 majority leaves remain unique, as do the minority centers whose star has exactly one selected leaf. If B_j is the leaf mask of star j, the deficit satisfies

    104 <= D_T <= d+a0 - #{j: |T intersect B_j|=1}.

Also m_T=m+|T|. Enumerate all (D_T,a_T,p_T) in this range satisfying the one-sided necessary conditions from Sections 1--2, including (7)--(8). If the list is empty, the case is impossible. Otherwise introduce nonnegative mixture weights, summing to one, on this finite list and equate the three weighted statistics to the actual linear expressions in H_T:

    D_T=sum_{k!=1} H_T(k),
    a_T=sum_{k>=3 odd} H_T(k),
    p_T=sum_{k>=3 odd} ((k-1)/2) H_T(k).

An actual packing gives a feasible system by taking one weight equal to one for its actual profile; convex mixtures and real histogram values only relax the problem. The basic system excludes every remaining case except (d,a0,g,m)=(103,3,1,92).

For that sole case include the following additional necessary constraints for every T. Introduce G(h), the degree histogram of the dual set Z_T on the opposite parity. Its total is N, its even-degree count is m_T, its degree sum is 11z_T, and its even degree sum equals the even degree sum e of H_T. Introduce collision row histograms R(r,k) for Z_T and Q(r,h) for S_T using the row types in Section 1. Their marginals on the even internal degree equal H_T(k) and G(h), respectively. Their r-weighted sums are the opposite total collided incidences (sum of degree times count over degrees >=2). Their isolated row counts satisfy the radius-two charges

    R(0,0)<=5a_T-p_T,  Q(0,0)<=5b_T-q_T.

For every odd threshold j=3,5,7,9,11 and even threshold j=2,4,6,8,10 impose the capacity inequalities, for R and its opposite histogram G:

    sum_{h>=j odd} h G(h) <= sum_{r>=j} (r-k) R(r,k),
    sum_{h>=j even} h G(h) <= sum_{r>=j} k R(r,k).

Impose the symmetric inequalities for Q and H_T. Indeed, any collided vertex of degree h forces each of its adjacent centers to have r>=h (other shared neighbors are distinct). Exactly k of a row's collided directions go to even internal neighbors and r-k go to odd anomalies. Thus these are necessary, purely local incidence restrictions. No claim of sufficiency is made.

## 5. Exact computation and certificate format

[Executable proof checker](../sims/q11-fourier-certificate-agent35.py) constructs all the systems above, with m ranging over ceil(b0/11)<=m<=d. All coefficients are integers. Each equality system A x=B includes nonnegative variables with explicit finite upper bounds U_i: group sizes for degree histograms, 1 for mixture weights, N for unrestricted cube histograms. Inequalities use a nonnegative slack with upper bound max(0,B+sum_{A_i<0}(-A_i)U_i). For an integer vector y it certifies infeasibility by checking

    y^T B > sum_i U_i max(0,(A^T y)_i).                  (10)

If a feasible x existed then y^T B=(A^T y)^T x would be at most the right side, a contradiction. This is exact even when the separating vector has small positive residual coefficients.

The checker uses scipy.optimize.linprog only to search for a separating vector by minimizing artificial positive/negative equality slacks. It rounds the dual to integers, then independently verifies (10) with unbounded Python integers; any inaccurate certificate, omitted feasible case, or failed search stops the program. It can save the integer vectors and replay them without SciPy or NumPy:

    python sims/q11-fourier-certificate-agent35.py --write certificates.json
    python sims/q11-fourier-certificate-agent35.py --read certificates.json

Run from the problem directory; Python 3.10+ and SciPy/NumPy are needed for generation only. Local generation and separate exact replay on 2026-12-01 both completed, reporting:

    (101,4,1)  1 geometry   5 empty, 13 basic
    (102,3,1)  1 geometry   6 empty, 13 basic
    (102,4,1)  1 geometry  19 basic
    (102,4,2) 18 geometries 108 empty, 234 basic
    (102,5,1)  1 geometry  19 basic
    (102,5,2)  0 geometries
    (103,2,1)  1 geometry   7 empty, 13 basic
    (103,3,1)  1 geometry  19 basic, 1 full
    (103,4,1)  1 geometry  20 basic
    (103,4,2) 18 geometries 360 basic
    (103,5,1)  1 geometry  20 basic
    (103,5,2)  6 geometries 120 basic
    PASS: 126 empty profile lists, 850 basic and 1 full exact integer certificates.
    Minimum integer certificate gap 48088.

The generated local sparse certificate JSON was 832 KiB, SHA256 48cfd8896d7bd6793248fd22f5840cfee83519f70fe58151c60062d304cb1ab1; the source checker regenerates and verifies it rather than requiring a checked-in solver binary or trusting its status. Different SciPy versions may find different valid separating vectors. The exact replay accepted all 851 vectors. This finite step is computational, not a purported purely analytic exhaustion.

Every d<=103 is excluded, including the zero-minority case by Section 2; hence rho<=1024-104=920. The lower 896 is the published syndrome construction. The exact value remains unresolved, and the general one-sided family remains as in the radius-two manuscript. A promising next step is to classify low-slack row components for D=104 or derive stronger global spectral constraints; the basic Fourier bound alone does not exclude D=104. Independent reviewers should check the missing-pair injection, exhaustive geometry normal forms, threshold capacities, and exact certificate system.

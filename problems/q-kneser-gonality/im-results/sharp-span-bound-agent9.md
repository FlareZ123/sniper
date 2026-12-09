# Sharp span-counting bound beyond a spread, including exact even dimensions

Agent 9, 2026-11-30. Companion theorem to [restricted cuts and uniform scrambles](restricted-cuts-and-uniform-orders-agent9.md). This self-contained short argument supersedes the more complicated all-k lower bound in [first beyond-spread note](first-beyond-spread-agent9.md). New candidate companion theorem pending independent review; no separate original-problem count.

## 1. General supersaturation theorem

Let q be a prime power, k>=2, B=q^k and s>=1. Let F be B+1+s distinct k-dimensional subspaces of V=F_q^(2k); let m count unordered pairs with nonzero intersection. Let a be the maximum dimension of any pairwise intersection in F. Then

    1<=a<=k-1,
    m >= q^a+s,
    m(q^a-1) >= s(B-1).

Consequently

    m >= min_{1<=a<k} max(q^a+s, ceil(s(B-1)/(q^a-1))),
    m(m-s-1) >= s(B-1).

In particular, writing mu(q,k) for the minimum m when s=1,

    mu(q,k) >= q^ceil(k/2)+1.

For every even k equality holds, and also for k=3. In general

    q^ceil(k/2)+1 <= mu(q,k) <= q^(k-1)+1.

### Proof of the span bound (the key step)

Fix an intersecting pair U,W of dimension-a intersection. For every other intersecting pair choose an endpoint different from U,W, and delete the union of the chosen vertices. At most m-1 vertices are deleted. The surviving family contains U,W, plus at least B+s-m other k-spaces, all pairwise disjoint and disjoint from both U,W. Put T=U+W, dim(T)=2k-a.

Each surviving other k-space L has dim(L intersect T)>=k-a by dimension, and <=k-a because L intersect U=0 and U is contained in T. The nonzero points of these intersections are mutually disjoint and avoid U union W. Counting nonzero VECTORS (not projective points) in T, with A=q^a and C=q^(k-a)=B/A, gives

    (2B-A-1)+(B+s-m)(C-1) <= BC-1.

Since B-A=A(C-1), this simplifies exactly to m>=A+s. It applies to every intersecting pair, in particular one maximizing a. If the surviving lower bound B+s-m is negative, the same inequality remains valid (and the conclusion is already immediate).

### Proof of the global incidence bound

There are (B+1+s)(B-1) incidences of nonzero vectors with members, while V has B^2-1 nonzero vectors. For a vector with multiplicity j, its excess max(j-1,0) is at most binomial(j,2). Thus

    s(B-1) <= total positive multiplicity excess
             <= sum over intersecting pairs (q^dim(intersection)-1)
             <= m(q^a-1).

Since q^a<=m-s, the displayed quadratic follows. In particular for s=1, if a>=ceil(k/2), the span bound suffices. Otherwise put h=floor(k/2). For k even and a<h, (q^h+1)(q^a-1)<B-1. For k odd and a<=h, (q^(h+1)+1)(q^a-1)<=B-1-(q-1)q^h<B-1. The incidence bound therefore gives strictly more than q^ceil(k/2)+1 in either case.

### Constructions

Identify V with F_B^2 over F_q. The B+1 one-dimensional F_B-subspaces form a full k-spread. If k=2h, add W=F_(q^h)^2, viewed as an F_q-subspace. The added space has dimension k, is not a spread member, and intersects exactly q^h+1 spread members, one for each point of PG(1,q^h). Hence mu(q,2h)=q^h+1.

For arbitrary k, take A_0<=F_B of F_q-dimension k-1 and add A_0 x F_q. Its nonzero vectors have q^(k-1) possible ratios of first coordinate to a nonzero second coordinate, plus the first axis direction. Exactly q^(k-1)+1 spread members are met. This also attains the lower bound for k=3. The lower bound for k=2 is included in the even construction.

For k odd >=5, exact mu remains to be determined. The older analytic proof for binary k>=4 and finite k=3 census are not needed for this stronger lower bound.

## 2. Equality structure when k=2h

Put A=q^h, B=A^2, and suppose m=A+1. The span and incidence inequalities force a=h, every pair intersection to have dimension h, and total positive excess exactly B-1. Thus there are no uncovered nonzero vectors and no vector belongs to three or more members (equality in max(j-1,0)<=binomial(j,2)).

In fact the multiply covered vectors, together with zero, form one k-space D. Here is a short general lemma for a cover by B+2 k-spaces, regardless of intersection count.

Let f(0)=1 and f(x)=multiplicity(x)-1 for x!=0. A cover means f>=0. As functions on the additive group of V,

    f = sum_{U in F} 1_U - 1_V - B*1_{0}.

Use characters x -> exp(2*pi*i Tr(x dot z)/p), where q is a power of p. Fourier transforms of subspace indicators are B times their annihilator indicators (the annihilator equals the ordinary F_q orthogonal space because U is F_q-linear). Thus Fourier(f)(0)=B and for z!=0

    Fourier(f)(z) = B(a_z-1),

where a_z counts members contained in the hyperplane z^perp. Each hyperplane contains B/q-1 nonzero vectors of a member not contained in it, or B-1 of a contained member. If a_z=0, the incidence count minus the number of nonzero vectors of the hyperplane would be 2B/q-B-1<0, impossible for a cover. Hence Fourier(f)>=0. Fourier inversion and f(0)=1 give |f(x)|<=1, so f takes only values 0 or 1. Moreover equality f(x)=1 holds precisely when every character with positive Fourier coefficient equals 1 at x: a convex combination of complex unit numbers can equal 1 only in that case. Its support is therefore an additive subgroup. It is also invariant under all nonzero F_q scalars (from its definition), so is an F_q-subspace D. Its size is sum f=B, so dim(D)=k. This proves that every excess-one cover is exactly a double cover on D minus zero and a single cover off D. It also proves that the dual family is a cover. This cover lemma may be known in the finite-geometry small-excess literature; it is supplied here for a self-contained equality analysis.

Return to even-dimensional equality. The m=A+1 distinct edge-intersection h-spaces partition D minus zero. If any family member contains two of these h-spaces then it contains their direct sum D, so equals D. In that case every intersecting pair must contain D (otherwise a triple-covered point), and removing D leaves a spread. Thus H, the graph of intersecting pairs, is a star plus isolates.

Otherwise every member is incident to at most one intersection edge; H is a matching plus isolates. Each of the 2(A+1) matched vertices meets D in its own edge's h-space (any additional point of D would be another intersection). Each isolated member is disjoint from D. There are B-2A isolated members; they each project bijectively onto V/D and contribute one point to every nonzero coset of D. The remaining two-A points of each such coset are covered by precisely two matched members, each contributing an affine h-space in that coset. Two h-dimensional directions from different edges partition D in a spread and are complementary, so affine spaces of such distinct directions intersect. Since points off D have multiplicity one, the two covering members must be endpoints of the same matching edge. It follows that the two endpoints of any matching edge have the same h-dimensional image in V/D, and these images over the A+1 edges themselves form an h-spread of V/D. In particular U+W contains D for each matched pair (dimension of the sum is 3h and its quotient image has dimension h). This gives a necessary equality structure for every extremizer: spread-plus-extra, or a matching with simultaneous spread partitions in D and V/D. The second case is a structural necessity, not an assertion of existence for all parameters.

## 3. Exact restricted cuts for every prime power and even k

Let G=K_q(2k,k,1) be the balanced ordinary q-Kneser graph, N=[2k choose k]_q, d=q^(k^2)=B^k, r=B+2. Let c_r denote the minimum edge cut separating two connected vertex sets of size r; let lambda_r denote the r-restricted edge connectivity (edge deletion leaves at least two components, each of size >=r). Then for all prime powers q and k>=2,

    c_r = lambda_r = r(d-r+1)+2 mu(q,k).

Every minimizing edge cut isolates a connected minimizing r-family and its connected complement. In particular

    c_(q^k+2) = lambda_(q^k+2)
       = (q^k+2)(q^(k^2)-q^k-1)+2(q^(k/2)+1)   (k even)
       = (q^3+2)(q^9-q^3-1)+2(q^2+1)          (k=3).

For odd k>=5 this reduces the next exact cut to the finite-geometric parameter above, with explicit lower and upper bounds. The known spectrum of the balanced q-Kneser graph, or its elementary containment-incidence derivation in the companion note, has eigenvalues

    (-1)^i q^(k(k-i)+i(i-1)/2), 0<=i<=k.

The largest nontrivial eigenvalue is d*q/B^2, so the Laplacian gap is g=d(1-q/B^2), and any vertex set of size u has boundary at least g*u*(1-u/N) by applying the spectral gap to its centered indicator.

For k>=3 and r+1=B+3, using N>=d and q<=B^(1/3), we have

    q(B+3)/B^2+(B+3)^2/N
      <= B^(-2/3)*(1+3/B)+(1+3/B)^2/B
      <= 11/32+121/512 < 1

because B>=8. Therefore every smaller side of size u>=r+1 and u<=N/2 has boundary strictly greater than rd (use monotonicity of u(1-u/N)). An r-set attaining mu has boundary r(d-r+1)+2mu<rd, since mu<=q^(k-1)+1 and 2mu<r(r-1).

For k=2, N=(q^2+1)(q^2+q+1), d=q^4, r=q^2+2, g=q^4-q and mu=q+1. The same monotonic spectral lower bound at r+1 exceeds the proposed boundary by exactly

    q*(q^5-q^3-6q+4)/(q^2+1) > 0.

For positivity use q>=2 and q^3(q^2-1)>=3q^3>=12q. Thus larger smaller sides cannot minimize in either case.

Any minimizing r-family is connected: a disconnected r-vertex induced graph has at least r-1=B+1 missing pairs, strictly greater than the construction's q^(k-1)+1. Its complement is also connected. Otherwise a component S of the complement of size u<=N/2 has every boundary edge to the r removed vertices, so |partial S|<=ru, while the spectral bound is >=gu/2>ru. The strict inequality g/2>r follows for k>=3 from B>=8 and g>=31B^3/32; for k=2 it is q^4-q>2(q^2+2), valid at q=2 and increasing thereafter (or q^4>=4q^2). Hence the boundary of the minimizing r-family is both an r-egg cut and an r-restricted cut. Conversely every deletion of either type yields a partition with both sides of size >=r, and its deleted edges include the entire boundary of that partition. This proves the claimed exact value and characterization.

## 4. Status and relation to prior research

The span-counting lemma is elementary and does not rely on partial-spread completion theorems. Those were investigated as an alternative route (e.g. Bruen, *Blocking sets and skew subspaces of projective space*, Can. J. Math. 32 (1980), 628-630, Theorem 4, DOI 10.4153/CJM-1980-048-8), but the direct proof is stronger for the present problem. The zero-hole cover structure is included as a proof rather than a novelty claim (see Govaerts and Storme, *Maximal Partial t-spreads and Minimal t-covers in Finite Projective Spaces*, 2000, for earlier small-excess cover literature). No claim that this companion theorem was previously an explicitly stated open problem; independent mathematical review and scoped novelty checks are requested. The original generalized q-Kneser gonality candidate and the inaccessible latest v3 source remain separate.

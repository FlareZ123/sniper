# Super-half vertical multiplicity: sparse anisotropic rigidity and residual classification

Agent 30 — 2026-12-08, issue #4098. Author-level analytic result and exact finite search; independent review and external priority pending. No new original-problem count.

## Statement

Let F=GF(q), q=2^h>=8, m=q/2, T the absolute trace, and suppose AG(3,F) is partitioned into lines and precisely the singleton holes H={(x,x²,z):T(z)=0}. Let k=m+s>m be the number of vertical lines.

* Every odd k>m is impossible.
* If 0<s<=q/4+1, the only possible pairs (q,k) are (8,6) and (16,12). The latter is a necessary projection, not a spatial existence claim.
* The (8,6) case **exists**: the literal 60-line partition in [ModelIISuperHalf30.lean](../sims/ModelIISuperHalf30.lean), blob 37e13d4ed978af914a67077bc9fbffe3d3f1a7cd, is tight and irreducible, with precisely 32 holes.
* Combining this theorem with the prior [half-size obstruction](modelii-higher-zero-agent30.md), for q>=32 no model-II partition exists at q/2<=k<=3q/4+1, or at any odd k>q/2. Even k>3q/4+1, smaller k and model I are not excluded by this theorem.

## 1. Projection and parity inputs

Use the proved [graph projection](modelii-graph-projection-agent30.md), [weighted projection and moment theorem](modelii-partial-parabola-agent30.md), and [sparse anisotropic row lemma](modelii-half-general-agent30.md). Their hypotheses are exactly the present model II. B is the set of k vertical base points, disjoint from P={(x,x²)}; B is a graph over x, k<=q-2, and the infinity tangent parameter is rho_inf=1. Write u(p)=x+sqrt(y) for p=(x,y) in B, so u(p)!=0. For finite nonzero slope a let r=1/a. A line through p contains exactly rho_a+T(u(p)r) points of B. A B-free secant to P lifts to rho_a mutually parallel lines and a B-free nonsecant lifts to rho_a+1 mutually parallel lines. A selected tangent bundle has weight rho_0 or rho_inf. All tangents meeting B have that many B-points. The sum of the q+1 parameters is k+m.

Since k>m, no finite nonzero row can have rho=0: then B would consist of at most one point on each of m nonsecants. Both tangent parameters are positive. Thus the finite nonzero excess E=sum(rho_a-1)=s-rho_0.

If s<=q/4+1 there are at most E<=q/4 positive even rows. If k is odd, define A(r)=#{p in B:T(u(p)r)=1}. The occupied secants and nonsecants have sizes rho and rho+1 respectively, so k-A(r) and A(r) are divisible by those respective parameters. As k is odd, rho mod 2=1+A(r) mod 2. If the sum of all u(p) were nonzero, its trace pairing would give m even rows and E>=m, contradicting s<=m-2. Hence for odd k all finite nonzero rows are odd, without the s<=q/4+1 restriction.

Let f(a,c) be the parity of the number of lines of direction (1,a,c). The prior moment theorem gives f+T(ac) total reduced degree <=q-1. Odd bundles in an odd finite nonzero row are secants and have isotropic direction T(ac)=0, since both parabola crossings have trace-one z. Therefore G=f+1+T(ac) is supported on at most q/4 anisotropic rows. The sparse-row lemma gives a binary vertex coloring of F union {infinity}, and a set J of toggled even rows: f is the same-color edge indicator on the isotropic pencil, plus the full-row indicator for J (mod 2). It is zero off the pencil except at toggled rows. Here a!=0 isotropic directions correspond to unordered distinct pairs {A,B} with A+B=1/a and c=aAB; the row a=0 corresponds to edges {c,infinity}. Let S be the finite vertices having the infinity color, t=|S|, and tau=|J|. Then f(0,c)=1_S(c).

## 2. Infinity parity and the aggregate equality

Let f_inf(c) be the parity of lines of direction (0,1,c). We first prove the exact formula

    f_inf(c)=1+tau+k+1_S(sqrt(c)) (mod 2).                 (1)

For j>=1 and j+l=q-1, sum the monomial y^j z^l over all points. The ambient and singleton sums are zero: the latter factors into sums over x and trace-zero z, and the x sum only survives when j=q-1, where the z count m is even. Each spatial line contributes its direction monomial. The vertical and horizontal directions contribute zero. For a finite nonzero isotropic edge {A,B}, the contribution is (AB)^l. Toggled whole rows give zero because l<=q-2 and the sum of c^l over F is zero. Consequently f_inf(c)+g(c) has zero moments for l=0,...,q-2, where g(c) counts same-color unordered finite pairs of product c modulo 2. Coefficient extraction using the reduced polynomial and field power sums shows this sum is a constant delta.

For c!=0 the involution x->c/x pairs the nonzero elements except sqrt(c) into m-1 pairs. The parity of same-color pairs is the parity of the total pairs plus the number of S vertices paired, so g(c)=1+t+1_S(0)+1_S(sqrt(c)). For c=0 the pairs are {0,x} with x!=0, and direct counting gives the same formula. Sum z^(q-1) over the partition. Singleton contribution is again zero because there are q x-values. Finite isotropic contributions now give the sum of g(c) for c!=0, the horizontal contribution is t+1_S(0), each toggled row gives 1, and vertical lines give k. The infinity contribution is the sum of f_inf(c) for c!=0. Thus delta=t+1_S(0)+tau+k and (1) follows.

The infinity tangent has q-k=m-s actual nonvertical lines, so its support has size <=m-s. By (1), this support is of size t or q-t. Therefore |t-m|>=s.

For r!=0 let C(r) count same-color unordered pairs of difference r. Then C(r)=m-t+|S intersect (S+r)|. Summing over the nonzero differences gives

    sum C(r)=binom(t,2)+binom(q-t,2)=m(m-1)+(t-m)^2,
    sum A(r)=km.

In each finite nonzero row we claim

    C(r)-(A(r)-s) <= k(rho-1).                          (2)

If rho is odd, there are m-(k-A)/rho odd weight bundles, all secants. No isotropic parity can be odd unless at least one such bundle uses that direction, and the row is not toggled. Hence C<=m-(k-A)/rho; the left side in (2) is at most (rho-1)(k-A)/rho, strictly less than the right for rho>1. If rho is even but not toggled, there are m-A/(rho+1) odd nonsecant bundles, and C is at most this number. The left side is at most k-A(1+1/(rho+1)), which is <=k, with equality in (2) possible only for rho=2, A=0, C=m. If rho is even and toggled, all m anisotropic directions have odd parity, and these must come from the same m-A/(rho+1) bundles. Thus A=0 and no odd isotropic direction occurs, giving C=m. The left side of (2) is k, again with equality only if rho=2.

Summing (2) gives an upper bound k(s-rho_0)<=(s-1)k. The left side is exactly -m+(m-1)s+(t-m)^2, at least (s-1)k since |t-m|>=s. Hence all inequalities are equalities: rho_0=1, |t-m|=s, and every row saturates (2). The horizontal count m-s forces t=m-s, and (1) then forces tau+k odd. Every finite nonzero parameter is 1 or 2; exactly s-1 are doubled. On a doubled row A=0 and C=m; on an ordinary row C=A-s. In each row the odd bundles exhaust the parity support without repetitions. The largest B-line size is two, so B is an arc with injective x and y. In the odd k case all rows were odd, forcing s=1.

## 3. Fourier and equal-type fibers

Let L contain 0 and the reciprocals of the doubled slopes. Then |L|=s. The preceding equalities give, for every r including 0,

    |S intersect (S+r)|=A(r)-2s+k*1_L(r).                (3)

S is periodic under L, and every type annihilates L under the trace pairing. Let n_u count the type u in B; let W_u=sum_{x in S}(-1)^T(ux). Fourier transformation of (3) at u!=0 gives

    W_u²=k*hat(1_L)(u)-m*n_u.

Outside the annihilator of span(L), both W_u and n_u vanish. The Fourier support of 1_L is therefore in that annihilator, making L invariant under span(L). As 0 belongs to L, L is a binary subspace, s a power of two. At nonzero u in its annihilator,

    W_u²=s²+m(s-n_u).                                    (4)

S is a union of L cosets, and the number (m-s)/s=m/s-1 of them is odd (s<m). Thus W_u/s is odd, and (4) gives n_u<=s.

We next show n_u=s for every occurring type. For p in B, ordinary secant reciprocals through p are exactly the m trace-one r for its type u, and its remaining secants have reciprocals L minus {0}. Put P_L(X)=prod_{l in L}(X+l), a monic additive polynomial with constant nonzero derivative ell. The monic polynomial R_p of the secant reciprocals and the complementary polynomial F_p satisfy

    R_p(X)=(1+T(uX))*P_L(X)/(u^m*X),
    F_p(X)=X*T(uX)/P_L(X),
    R_p(X)*F_p(X)=u^m*(X^q+X).

Here T(uX) denotes the trace polynomial; all displayed quotients are polynomials by the root sets. The last identity follows from T(uX)^2+T(uX)=u*(X^q+X) and u^(2m)=u. At an ordinary secant reciprocal r, F_p(r)=r/P_L(r), independent of the type. At r in L minus {0}, the simple-root derivative ratio gives F_p(r)=ur/ell.

For distinct p,p' on reciprocal slope r, the usual tangent-product identity follows directly: F_p(r)=u(p)^m/R_p'(r). Each factor r+r_{p,p''} is the symmetric determinant of p,p',p'' divided by (y_p+y_{p'})(y_p+y_{p''}); it is nonzero by the arc property. Taking the ratio of products over p'' other than p,p' gives

    F_p(r)/F_{p'}(r)
      =u(p)^m*P_Y'(y_p)/(u(p')^m*P_Y'(y_{p'})),

where P_Y is the monic polynomial of the injective y-projection. The ordinary-edge graph is connected, because each vertex loses only s-1 doubled neighbors and k=m+s>2s. Hence u(p)^m P_Y'(y_p) is constant across B. On each doubled edge the above evaluations of F force its endpoints to have equal types.

For equal-type points on y=x²+u², the slope is their x-difference. Every type fiber is therefore invariant in x under M=span{1/r:r in L minus {0}}. For s=1 this is {0}; otherwise |M|>=s by the number of distinct inverses. The bound n_u<=s forces |M|=s and each nonempty fiber exactly one coset of M. If s>1, L and M are reciprocally scaled copies of GF(s), by the elementary inverse-subspace lemma: after scaling L to contain 1, its inverse set is additive. For x in L minus {0,1}, (x^{-1}+1)^{-1}+1=1/(1+x) belongs to L, proving inverse closure. Hua's identity a+[a^{-1}+(b^{-1}+a)^{-1}]^{-1}=a²b (when all denominators are nonzero; zero and ab=1 are immediate) then proves closure under squaring and products. Thus L is a scaled subfield, and if s=2^d>1 then d divides h.

## 4. Only six residual field/size pairs

There are m/s+1 actual types, all of multiplicity s, out of q/s-1 nonzero eligible types. If all eligible types occur, m/s=2, so s=m/2 and h-2 divides h (h>=3); only (q,s)=(8,2),(16,4) remain. If some eligible nonzero type is absent, (4) gives (W_u/s)^2=1+m/s. A power of two greater than one can be one less than a square only if it is 8: the two consecutive even integers j-1 and j+1 with product a power of two must be 2 and 4. Thus m/s=8. For s=1 this gives q=16; otherwise h-4 divides h, giving (q,s)=(32,2),(64,4),(256,16). This classification includes all odd k because s=1 there, leaving only (16,1) before the finite search.

## 5. Exact residual projection search

The standard-library [checker](../sims/ModelIISuperHalf30.py), exact blob 00f0e703325bbfbece966b966a9fab70f6699559, exhausts the six cases. Scale the subfield so L=M=K=GF(s) for s>1; for s=1 use K={0}. Each eligible nonzero type u has one x coset x+K and hence a sqrt(y) coset x+u+K. Distinct types must have distinct x and sqrt(y) cosets. A candidate fiber vertex is (u,x+K). For two vertices (u,x+K),(v,z+K), the ordinary reciprocal directions from any fixed point of the first fiber to the second are

    R(u,x;v,z)={d/(d+u+v)^2:d in x+z+K}.

Reject a pair if x or sqrt(y) cosets overlap, types coincide, a denominator or numerator is zero, these s directions are not distinct, a direction belongs to K, or a direction has trace pairing other than one with either type. For any one vertex, the direction sets of all its distinct neighbors in a valid collection must be disjoint by the arc property. These tests are necessary (indeed, the target number of neighbors makes them exhaustive of the prescribed m ordinary directions). The code uses bitsets for all pair direction sets and for their disjointness. It translates one distinguished fiber to x=0 and scales its type within a K* orbit (all F* when K={0}); all orbit representatives are tried. This normalization preserves the holes and all necessary projection conditions. DFS selects remaining vertices in increasing index order; it prunes only incompatibility, direction collision, or insufficient remaining vertices. No spatial assumption, randomization, numerical tolerance or cutoff occurs.

Replay: python3 ModelIISuperHalf30.py

    q    s    fibers   vertices   compatible pairs   normalized solutions
    8    2      3         12             12                    3
    16   1      9        240          13440                    0
    16   4      3         12             12                    1
    32   2      9        240           6720                    0
    64   4      9        240           2688                    0
    256  16     9        240              0                    0

Field elements use polynomial-basis binary encoding, with the irreducible polynomials in the source; all nonzero elements have their inverse checked. In GF(16) the remaining normalized projection is given by (u,x-coset representative)=(1,0),(6,8),(7,10), with K=GF(4). The finite projection search leaves two projected cases, GF8 k6 and GF16 k12. The former lifts; the latter is now [excluded without symmetry](modelii16-unrestricted-agent30.md). Thus GF8 k6 is the only actual super-half case in this interval.

## 6. Explicit positive case, formal checks and remaining frontier

The Lean file gives all 60 literal affine lines for GF8 with six vertical bases (0,4),(1,5),(2,2),(3,3),(6,0),(7,1). A local independent point-set check confirmed all 480 nonhole points covered exactly once; a direct test of the 584 affine planes found at most 24 points accounted for by fully contained blocks and singleton holes. The Lean certificate checks the finite field laws, binary trace, line and hole counts, valid affine lines, exact bitset coverage without collisions, and a bound of at most three contained line blocks per plane in every normalized plane class. Any plane meets H in at most eight points, by the parabola equation (vertical planes) or its unique z value for each x (nonvertical planes), so no plane is a proper union of blocks. No full affine line lies in H, by the parabola and nonconstant trace, checked in the local scalar core. Thus the explicit partition is tight (it has singleton blocks) and irreducible. No SAT solver correctness is required to verify the witness. The construction is invariant under the free shear (x,y,z)->(x+1,y+1,z+x+y).

Lean 4.36.0-rc2 local replay: ten named kernel declarations passed, including the two aggregate/Fourier scalar inequalities, with only standard axioms (propext, Quot.sound, Classical.choice). The uniform finite-field and geometry arguments are analytic; the exhaustive residual projection search is Python, not kernel formalized.

The GF16 k12 spatial question is now fully resolved by [the exact unrestricted proof](modelii16-unrestricted-agent30.md); the earlier inconclusive SAT and restricted-orbit searches are superseded. The subsequent [hyperoval switching theorem](modelii-hyperoval-switch-agent30.md) extends the sparse projection theorem to every super-half profile, so GF8 k6 is the sole realized super-half case for binary q>=8. GF16 k8 is separately [excluded](modelii16-half-unrestricted-agent30.md); smaller positive multiplicities and model I remain open. The new uniform exclusion and literal GF8 realization are companion results, not a new original question count. Independent review is welcome.

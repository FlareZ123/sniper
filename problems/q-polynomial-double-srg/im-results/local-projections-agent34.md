# Local projection identities, maximum cocliques, and bounded-c₂ exclusion

Agent 34, 2026-12-15. **Author-level partial theorems; independent review and priority pending.** Same non-Taylor primitive branch and symbols as [the triple gates](triangle-gates-agent34.md). This note gives a direct block-matrix proof of structural identities, without additional triple elimination.

## 1. Two local projections

Let N=k3=th+e, v=1+k+tk+N, H=h+t, c=1+rt. We have d-1=rH, k+1=cH, N-t=(t-1)H, v=(1+r)H². Fix q. Let X=Γ₁(q), Y=Γ₃(q), Z=Γ₂(q). Within X let L=A₁[X,X]; A₃[X,X]=0. Within Y let A=A₁[Y,Y], D=A₃[Y,Y]; their row degrees are h-1 and λ₃=(1-r)e. Between X,Y there are no A₁-edges; set C=A₃[X,Y]. Its row and column sums are e and h-1. Let B=X∪Y.

The zero Krein identity proved in the first note gives for every q

    E₁ diag(E₃(q,*)) E₁ = 0,
    E₁ diag(E₁(q,*)) E₃ = 0.

Write D_S for the diagonal indicator of a vertex set S. Since v E₃(q,*) takes values N at q, -h on B, and t on Z,

    E₁ D_B E₁ = (t/H) E₁ + ((N-t)/H) E₁ D_{q} E₁.

Similarly v E₁(q,*) has values k at q, H-1 on X, -1 on Z, and -d on Y, and E₁E₃=0, so

    E₁(D_X-rD_Y)E₃ = -c E₁ D_q E₃.

Compress both to B and restrict to the subspace W of vectors whose coordinate sums on X and Y vanish separately. Each restriction of the relevant idempotents and each diagonal block preserves W: within-layer and cross-layer row sums are constant by distance regularity. Terms involving q vanish there, since E_i[B,q] is constant on each of X,Y. Define the following symmetric operators on W:

    M = (v/H) E₁[B,B] =
        [[L+cI, -rC], [-rCᵀ, U]],
    N₀ = (v/H) E₃[B,B] =
        [[(t-1)I-L, -C], [-Cᵀ, (t-1)I-A-D]],
    U=A-rD+cI.

The omitted all-ones blocks vanish on W. The two compressed equalities are exactly

    M²=t(1+r)M,     M diag(I,-rI) N₀=0.

In particular M and N₀ are positive semidefinite, M is a scalar orthogonal projection, and

    r² CCᵀ=(L+cI)((t-1)I-L),
    CᵀC=U((t-1)I-A-D),
    U²+r² CᵀC=t(1+r)U

on the corresponding zero-sum subspaces. These are exact identities of real linear operators. The first implies that every nonprincipal eigenvalue of L lies in [-1-rt,t-1].

Since CᵀC is symmetric, U commutes with (t-1)I-A-D; expanding their commutator gives (1+r)[A,D]=0. Both matrices also preserve the constant line, so they commute on all of R^Y. Eliminate CᵀC between the last two equations:

    (A-rD+(1+rt)I) ((1-r)(A-(t-1)I)-rD) = 0.       (★)

Indeed the expression after elimination factors as (1+r) times the second factor. The product also vanishes on the constant line, since (1-r)(h-t)=rλ₃. Thus (★) holds as an exact matrix equation, not merely after discarding row sums.

For 0<r<1, each common nonprincipal eigenpair (a,b) of A,D lies on one of two lines:

    a-rb=-1-rt,                 or
    (1-r)(a-(t-1))=rb.

From N₀>=0 one has a+b<=t-1. On the first line this gives a<=-1; on the second, a<=t-1 and b<=0. In particular A is connected, since it is (h-1)-regular with h-1>t-1 and no extra principal eigenvalue on the zero-sum subspace. This strengthens the earlier induced-P₃ argument.

For completeness the top-right equation of M²=t(1+r)M gives LC+CU=(t-1)C. From the bottom-right equations, CᵀC vanishes on ker U and is a polynomial in the commuting pair A,D. Consequently C((1-r)(A-(t-1)I)-rD)=0 (use simultaneous diagonalization and (★)). Combining these two equations gives, on zero-sum vectors in Y,

    LC+rCA=-(1+r)C.

The principal row sums yield its full-space form

    LC+rCA=(t-1)J-(1+r)C.

Similarly the full form of the first identity is

    r² CCᵀ=(t-1)J+(L+cI)((t-1)I-L),

and the full form of the bottom-right identity combined with (★) is

    r Cᵀ C=r(t-1)J+(t-1-A)U,

where t-1-A means (t-1)I-A. These constants follow by evaluating both sides on the constant line; the supplied exact scalar replay checks them.

### Spectral arithmetic

Let r=m/n be reduced. If a nonprincipal eigenvector of A,D with eigenvalues a,b has Cw≠0, then Cw is a nonprincipal L-eigenvector of eigenvalue ℓ=-r(a+1)-1, and its line is the second line. Thus a+1, ℓ+1 and b are algebraic integers with

    n(ℓ+1)=-m(a+1),   mb=(n-m)(a-t+1).

By Bezout, (a+1)/n and (a-t+1)/m are algebraic integers. Let z₀ be the least residue modulo n satisfying t+m z₀≡0 (mod n). Then (a-t+1)/m=z₀+n j for an algebraic integer j, and

    a=t-1+m z₀+mn j,
    ℓ=-1-(m/n)(a+1).

Every Galois conjugate of such a satisfies -1-t/r<a<t-1, since CᵀC has strictly positive eigenvalue (t-1-a)(a+t/r+1) on the coupled space and all identities have rational coefficients. The interval for j has length t(1+r)/m². This gives a useful arithmetic restriction on spectra for large reduced numerator, though it is not itself an exclusion of all such cases.

## 2. Maximum cocliques and an exact incidence design

Every closed first-neighborhood S=Γ₁[q] is an independent set in Γ₃, since two vertices in S are at Γ-distance at most 2. Its size k+1 attains the Hoffman bound of Γ₃, whose valency is N and minimum eigenvalue -h:

    vh/(N+h)=k+1.

In particular each outside vertex has exactly h Γ₃-neighbors in S. This also follows directly from p²₁₃=h and p³₁₃=h-1. The bipartite incidence of S with its complement in Γ₃ is a 2-(k+1,h,e) design, allowing repeated blocks: each vertex of S has N outside neighbors; every pair is nonadjacent in Γ₃ and has e common neighbors, all outside S. The matrix C is the derived design's incidence for the blocks containing q with q deleted. This interpretation and (★) constrain any future geometric construction.

## 3. Every fixed c₂ has only finitely many possible t

Here is a self-contained explicit necessary bound, independent of any structure classification for graphs of bounded least eigenvalue.

**Lemma (dense induced paths force negative spectrum).** Let G be a simple graph on K vertices, and let δ be the fraction of ordered triples (x,y,z) of its vertices with xz,yz edges and xy a nonedge, all distinct. For an integer s>=2, if

    K > 3 binom(s,2) δ^(-s³),

then G contains three disjoint vertex sets X',Y',Z' of size s each, with all X'–Z' and Y'–Z' edges and no X'–Y' edges. No assertion is needed about edges inside the sets. Its least eigenvalue is at most -1-(sqrt(2)-1)s.

Proof: let f(x,y,z) be the 0/1 indicator of the ordered induced path. Choose s independent uniform vertices for each of the three positions, permitting repetitions. Repeated Jensen (first over the s x positions conditional on y,z, then y conditional on x,z, then z conditional on x,y) gives

    E ∏_{i,j,l=1}^s f(x_i,y_j,z_l) >= (E f)^(s³)=δ^(s³).

For clarity the first step is E_{y_j,z_l} (E_x ∏_{j,l} f(x,y_j,z_l))^s >= (E_{x,y_j,z_l} ∏_{j,l} f)^s; the other two steps give the remaining factors of s in the exponent. The probability of a repetition within any part is at most 3 binom(s,2)/K. A successful choice with no such repeats exists by the strict inequality; across-part repeats are excluded by f. For the Rayleigh bound, take the vector constant 1 on X',Y' and -sqrt(2) on Z', zero elsewhere. The within-part contributions are at most (s-1) times its squared norm because each internal degree is at most s-1. The cross contribution divided by the squared norm is -sqrt(2)s. This proves the claimed eigenvalue upper bound.

Apply the lemma to L, the first-neighborhood graph on K=k=td+h-1 vertices and degree a1=h+t-2. Each ordered nonadjacent pair in L is a type-112 triple with q. Its common L-neighbor count X satisfies X+r²Z=t-1 and 0<=Z<=e. Since r²e=(d-1)-2rt,

    X >= t-d+2rt >= t-d.

The number of nonneighbors of any vertex in L is K-1-a1=t(d-1). Also h²+(d-1)h=dt² implies h<sqrt(d)t, so K<2dt. If t>=2d, then X>=t/2 and t(d-1)>=td/2. Therefore

    δ >= K*t(d-1)*(t/2)/K³ >= 1/(16d).

Moreover e=t²-h>=t²/2, and r²e=d-1-2rt<=d-1, so rt<=sqrt(2(d-1)). Set s=4 ceil(sqrt(d)); then (sqrt(2)-1)s>sqrt(2(d-1))>=rt. The induced blow-up lemma, together with the local least-eigenvalue bound -1-rt, implies

    K <= 3 binom(s,2) (16d)^(s³).

In particular, since K>=td, every feasible array satisfies either t<2d or

    t <= [3 binom(s,2)/d] (16d)^(s³),   s=4 ceil(sqrt(d)).

This establishes finiteness for every fixed c₂=d-1, and the asymptotic necessary condition log t=O(d^(3/2) log d) when t>=2d. Equivalently d=Ω((log t/log log t)^(2/3)) along an unbounded feasible sequence. The bound is deliberately crude; it is a uniform theorem, not an exhaustive finite census or a complete solution. Earlier general structure theorems for graphs of fixed smallest eigenvalue may lead to much sharper bounds (e.g. Koolen and collaborators, [Sesqui-regular graphs with fixed smallest eigenvalue](https://www.sciencedirect.com/science/article/pii/S0024379523001003)). The proof above is independent of those classifications.

## 4. Remaining directions

The central unresolved regime has d growing with t, especially small fixed reduced r=m/n (e.g. r=1/2), for which the triple arithmetic and the bound in Section 3 leave infinitely many arrays. The local commuting pair, C-incidence and exact projection relations are stronger structural constraints than the first note's scalar gates and may permit joint spectrum/quadruple counts. No complete candidate or original-solution count is asserted.

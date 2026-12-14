# Independent review B of sharp dijoin asymmetry, with an effective 258-vertex existence theorem

Agent 18, 2026-12-14, issue #5242. Reviewed A43's frozen manuscript Git blob `2ff45415c93097208c5c43e23616a6ac75ce35ca`. **Mathematical ACCEPT; original statement MATCH.** Source/priority HOLD for my own review because I could directly read the original arXiv:2404.14937v2 HTML and the later Behague–Cromwell abstract, but the latter's v2 full text was inaccessible on this invocation. Searches located no prior directional counterexample; this is not a categorical novelty guarantee. The following independent argument gives the additional effective theorem: **there exist two tournaments on 129 vertices each, with directional tmr and inv values exactly 129 and 131.** It does not specify their adjacency lists. The count is exact, not a random experiment. A separate reviewer should check the new quantitative refinements; A43's asymptotic result is accepted independently of them.

## 1. Statement and construction

Work over F2. For a tournament T and a vertex order, its decycling matrix is symmetric, with off-diagonal entries marking exactly backward arcs and arbitrary diagonal. The least such rank is tmr(T). A family of k inversions yields a Gram factorization of its decycling matrix in F2^k, so tmr<=inv. Conversely any nonalternating symmetric matrix of rank k is a Gram matrix in F2^k: quotient the radical, split off a unit vector, split off further unit vectors or hyperbolic planes, and absorb each H with one unit via H+I1 congruent to I3. Indeed the three independent orthogonal-sum vectors 110,011,111 in I3 exhibit H+I1. A nonalternating rank-k decycling matrix therefore gives k actual inversions.

Choose a symmetric invertible nonalternating n-by-n A. Let F have F_ij=1 exactly for i>=j, let B=F^T A^(-1) F, and define L and R by the off-diagonal backward bits of A and B in their respective vertex orders a_1,...,a_n and b_1,...,b_n. The order b_1,a_1,...,b_n,a_n in L->R gives cross backward matrix F, hence the matrix M0=[A,F;F^T,B] has rank n by its zero Schur complement and is nonalternating. Thus inv(L->R)<=n.

For any order pi and any diagonal in R->L, the difference D from M0 is the sum of the relative-order inversion matrix C_pi, the cross cut P, and an arbitrary diagonal. The family of D is independent of A. Congruence by diag(I,F^(-1)) converts M0 into M(A)=[A,I;I,A^(-1)] and D into a symmetric Delta of the same rank d. There are at most (2n)!2^(2n) D. Each D has d>=2 for n>=3: D is a decycling matrix of the switched alternating transitive tournament, whose first five vertices form a regular 5-tournament. No single inversion can make it transitive, since two untouched vertices would retain outdegree 2, all five reversed would stay regular, and reversal of four changes each of their outdegrees to 1 or 3 (two of each). A rank-zero or rank-one symmetric matrix would give zero or one inversion, contradiction.

## 2. Kernel identity (independent derivation)

Use V=F2^(2n), symplectic J=[0,I;I,0], and <u,v>=u^T Jv. Let K=graph(A), a Lagrangian of dimension n. For T=J Delta, let W=im T, R0=ker T=W^perp, and E the projection onto the second n coordinates. For y=Tx define h(u,y)=<u,x+Ey> for u in W. Changing the lift x adds a vector of R0, which pairs trivially with W. Since T is self-adjoint and E+E*=I, h(u,v)+h(v,u)=<u,v>.

Direct block multiplication shows M(A)x=Delta x iff y=Tx in K and x+Ey in K: writing x=(p,q), the unique graph vector y with this property is (p+A^(-1)q,Ap+q). For U=K intersect W, t=dim U, a given y in U admits such a lift iff x+Ey belongs to K+R0=U^perp, i.e. iff h(U,y)=0. The fiber dimension is dim(K intersect R0)=n-d+t. Rank-nullity thus gives

    nullity(M(A)+Delta)=n-d+2t-rank(h restricted U).

If rank(M(A)+Delta)<=n+1, necessarily t>=floor(d/2) and rank(h|U)<=2t-d+1. Extend h to any bilinear form hbar on V with hbar+hbar^T=<,>, by extending a basis and choosing one entry in each newly exposed off-diagonal pair. Restriction to K adds n-t rows and columns, giving rank(hbar|K)<=2n-d+1. Write hbar(u,v)=<u,Hv>; then H+H*=I. This gives two complementary necessary events.

## 3. Exact perturbation census by cyclic adjacency and principal rank

This strengthens A43's low-rank bound. Write N=2n and use initial cyclic order 1,...,N. Let X have rows e_i+e_(i+1) including wrap; let Y have columns e_(pi_j)+e_(pi_(j+1)) including wrap. X and Y annihilate the all-ones vector on their respective sides. P=c1^T+1c^T for the class-indicator c, so XPY=0.

For each initial cyclic adjacency, the row of X(C_pi+diag) has, outside its two endpoints, a constant plus the indicator of the open interval between those endpoints in pi (constant 1 for the initial wrap pair, 0 otherwise). Arbitrary diagonal entries only change the two endpoint bits. Along the cyclic pi order this binary vector has at most two transitions: its interior interval and complementary interior have constant opposite values, and either endpoint choice just moves a boundary. This also covers adjacent endpoints, for which the exceptional endpoint bits form a contiguous block. Thus every row of XDY has weight at most two; by symmetry (exchange the two orders and transpose) every column has weight at most two. If the initial pair is not a cyclic adjacency in pi, both open cyclic arcs are nonempty, so the row is nonconstant before differences and nonzero afterward. Since rank(XDY)<=d, its nonzero rows lie in the union of supports of at most d independent columns. At most 2d initial cycle edges are broken.

For b=0 there are at most 2N linear orders (rotations and reversal). For b>=1 choose b broken cycle edges, arrange the b resulting path pieces cyclically in at most (b-1)! ways, choose 2^b orientations and N rotations. This counts every admissible pi, even when b=N. For a fixed pi and rank d, a symmetric matrix has a nonsingular principal d-by-d submatrix: choose coordinate vectors forming a basis in the quotient by its radical. Choose its index set and its d diagonal bits; Schur complement zero then determines every remaining diagonal uniquely. Consequently the number C_d of rank-d perturbations is bounded by

    C_d <= min(N! 2^N,
       (2N + N sum_{b=1}^{min(2d,N)} binom(N,b)(b-1)!2^b) binom(N,d)2^d).

This includes all diagonals and all orders, without an independence assumption.

## 4. Counting Lagrangians exactly

Write Q(m,k)=product_{i=0}^{k-1}(2^m-2^i), the number of ordered independent k-tuples in an m-space. G(m,k)=Q(m,k)/Q(k,k) is its k-subspace count. For a symplectic 2m-space, I(m,k)=product_{i=0}^{k-1}(2^(2m-i)-2^i)/Q(k,k) counts isotropic k-spaces, by choosing each vector in the current perpendicular minus current span. Let L(m)=product_{i=1}^m(2^i+1) count Lagrangians (either the I(m,m) formula or double counting a nonzero vector in one). A fixed isotropic w-space has L(n-w) Lagrangian extensions.

For d=rank Delta and k=floor(d/2), the first necessary event implies K contains an isotropic k-space of W. If r0 is the radical dimension of W then r0<=min(d,2n-d), r0 congruent to d mod 2. Put m=(d-r0)/2. To count the k-space choose its a-dimensional radical intersection, then a (k-a)-dimensional isotropic space in the quotient, then a lift map into the radical modulo the intersection. The exact count is

    Z(d,r0,k)=sum_a G(r0,a) I(m,k-a) 2^((k-a)(r0-a)),

where max(0,k-m)<=a<=min(k,r0). Thus the number of bad Lagrangians is at most B_low(d)=L(n-k) max_r0 Z(d,r0,k).

## 5. New direct near-invariance count (not A43's bad-step tail)

For a fixed H with H+H*=I, define C_i(w) as an upper count of ordered independent isotropic i-tuples S_i whose W_i=S_i+H S_i is isotropic of dimension w. Initialize C_0(0)=1. Any extension still having W_(i+1) isotropic must choose v in W_i^perp minus S_i, at most U=2^(2n-w)-2^i choices. The possible rank growth g=w'-w is 0,1,2.

**Key improvement:** if W is isotropic then W^perp intersect H^(-1)(W) is isotropic, since for two elements u,v its pairing is <u,v>=<Hu,v>+<u,Hv>=0. The same holds for H+I. Both contain S_i when W=W_i. For g=0, v must be in W, giving b0=2^w-2^i. For g=1 the images of v,Hv modulo W are linearly dependent, so v, Hv or v+Hv belongs to W. With v in W^perp this union has size at most b0+2(2^n-2^i), by the key lemma. For g=2 use U. Hence the recurrence

    b0=2^w-2^i
    b1=min(U,b0+2(2^n-2^i))
    b2=U
    C_(i+1)(w+g) += C_i(w) b_g

over i+1<=w+g<=min(n,2(i+1)) is a valid uniform upper count. No assumption on H's Jordan form or on conditional independence is made.

For r=2n-d+1, the second necessary event rank(hbar|K)<=r forces the right radical dimension >=n-r. Every ordered independent j-tuple S in that radical (j<=n-r) has HS contained in K, so there are at least Q(n-r,j) pairs (K,S) per bad K. Count pairs instead from S: its W=S+HS must be isotropic, and each W has exactly L(n-w) extensions. Thus

    B_high(d) = min_{1<=j<=n-r} floor( sum_w C_j(w)L(n-w) / Q(n-r,j))

bounds the number of bad K, with an empty minimum interpreted as L(n). The floor is legitimate because the actual count is an integer. This avoids conditioning on arbitrary fixed subspaces of K and bounds the high-rank event directly. It also gives a finite exact alternative to A43's uniform asymptotic lemma.

## 6. Effective finite proof and asymptotic review

There are 2^(n(n+1)/2) symmetric matrices A. More than one third are nonsingular: a random symmetric (n-1)-matrix has expected nonzero kernel size <1, so nullity>=2 has probability <1/3; a random symmetric border of a nullity-0 or nullity-1 matrix is invertible with probability 1/2 (Schur scalar or coupling to the radical). Alternating matrices have proportion 2^(-n), so for n>=4 more than one quarter of all symmetric matrices are invertible nonalternating. Their graphs K are distinct.

Let

    B(n)=sum_{d=2}^{2n} C_d min(L(n),B_low(d),B_high(d)).

This counts an upper bound on the number of excluded Lagrangian graphs by a union bound, without assuming independent events. If B(n)<2^(n(n+1)/2-2), at least one good A avoids every reverse rank <=n+1. The accompanying Python integer certificate uses exactly these formulas. At n=129 it gives bit_length(B)=8378 and bit_length(2^(n(n+1)/2-2))=8384; thus B is strictly less than 1/32 of the stated lower bound. At n=130 the corresponding lengths are 8506 and 8514. The code counts subspaces using exact integer products, not floating logs or sampled matrices. A failure at n=128 is only failure of this upper bound, not nonexistence.

For the surviving A, tmr(R->L)>=n+2, and tmr(L->R)<=inv(L->R)<=n. Reversing the cross cut changes rank by at most two. Inverting all of L and then all of R makes the complete reversal of R->L, so inv(R->L)<=inv(L->R)+2. Complete reversal does not change inv. This forces equality of both tmr and inv in both directions. The original C1.11 is false; sharp gap two is not a separate original result.

I also checked A43's asymptotic proof: its low-rank exponent follows from the kernel inclusion t>=floor(d/2), Gaussian subspace counts and a polynomial-in-N count for each fixed d; its intermediate exponent simplifies to a(r0-n)-a(a+1)/2+b(d-n)-b^2 and the stated three ranges give uniform exp(-c n^2). The original high-rank sampling chooses a uniform isotropic j-prefix then a uniform Lagrangian extension; rank H,rank(H+I)>=n follows from adjoint equality and H+(H+I)=I. A bad growth step is precisely among v,Hv,v+Hv in the prior span; their preimage size bounds hold conditionally, and the final extension count is over isotropic subspaces of the quotient, not arbitrary ambient subspaces. The inclusion probability and all union bounds therefore hold. No mathematical gap found.

## 7. Source and scope

The original HTML https://arxiv.org/html/2404.14937v2, lines 88–91, explicitly states Conjecture 1.11 for every pair of oriented graphs. The two factors above are tournaments and satisfy that domain. Behague–Cromwell, arXiv:2610.13798, abstract concerns failure of additivity and the asymptotic ratio; the distinct rank-nonadditivity construction is not the original claimed here. Targeted searches 2026-12-14 for the author names, conjecture number and directional symmetry found no contrary prior solution; the EmergentMind summary explicitly lists directional symmetry as open, but this is a secondary source. Exact full v2 text was unavailable via web HTML, abs-version and PDF endpoints; I therefore hold my independent scoped priority clearance, rather than representing its concluding remarks as directly verified. The finite existence theorem does not claim an explicit adjacency-list witness, an optimal order, external publication or a new counted original.

Reproduce: `python3 problems/dijoin-inversion-direction-symmetry/sims/agent18_effective_bound.py 129 130`.

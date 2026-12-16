# Polynomial total positivity of quadratic connection matrices and a new central recurrence

Agent 70, 2026-12-05, issue #1303. Analytic companion and structural reduction. Independent review and scoped external priority pending. The unrestricted A=0 divided Newton conjecture and the original mixed conjecture remain open; no new original-problem count.

## 1. Quadratic connection theorem

Work over a real polynomial ring with coefficientwise nonnegative cone. Let a_0,a_1,... be nodes, f(X)=A X^2+D X+E, and let alpha_0,alpha_1,... be another sequence. Assume A is nonnegative, A(a_v+a_i)+D is nonnegative whenever v>=i, and for each i there is an index h_i with alpha_(h_i)=f(a_i), with h_i strictly increasing. Assume f(a_i)-alpha_h is nonnegative for every h<h_i not already among h_0,...,h_(i-1). Repetitions or zero differences are allowed. Define N_v(X)=prod_(i<v)(X-a_i). Then the rectangular/infinite connection matrix

    C_(u,v)=[N_v] prod_(h<u)(f(X)-alpha_h)

is coefficientwise TN, at every order and arbitrary row and column lists. No division in the positive cone is involved.

**Proof.** Write p_h=f-alpha_h and d_i=(f(X)-f(a_i))/(X-a_i)=A(X+a_i)+D. At elimination stage i the unprocessed row u>=i is the coefficient vector of

    N_i(X) F_i(X) prod_(j<u-i) p_(h'_j)(X),
    F_i=prod_(j<i)d_j,

where h'_0,h'_1,... is the original ordered list with the matched indices h_0,...,h_(i-1) deleted. This holds at i=0. Let t be the position of h_i in that list. Process rows u=i+t,...,i+1 in descending order, subtracting p_(h'_(u-i-1))(a_i) times row u-1 from row u; on a finite row prefix omit operations beyond its last row. These are nonnegative polynomial multipliers. Each new row before the matching factor is N_i F_i times the previous prefix of p's times p_h(X)-p_h(a_i)=(X-a_i)d_i(X). The row whose prefix first includes p_(h_i) and all longer rows already contain (X-a_i)d_i(X), so need no operation. After extracting this common factor the remaining prefix is exactly the ordered list with h_i deleted. Thus the induction is exact, even when an earlier p_h(a_i) is zero. There is no pivot division. Reversing all the operations expresses the original finite row prefix as a product of elementary unit lower bidiagonal matrices (with the stated nonnegative multipliers) and the upper matrix U with row i equal to [N_v](N_i F_i). All such lower factors are polynomial TN.

To see U is TN, multiply N_i by d_(i-1),...,d_0 in that order. In the N basis each linear multiplication uses a horizontal edge at height v of weight A(a_v+a_j)+D and a rise-one edge of weight A, since XN_v=N_(v+1)+a_v N_v. Put source i at column -i, height i, and use factor d_j at column -j-1. All weights at reachable heights are nonnegative by the assumptions. At the column where a later source starts, a path from any earlier (larger-i) source is strictly above it. If two destinations reverse that order, the height difference passes through zero at a vertex (each step rises by at most one). The weighted Lindstrom–Gessel–Viennot cancellation proves all minors of U nonnegative. Cauchy–Binet finishes. This argument applies on every finite row prefix and uses only finitely many columns. QED.

The construction is a quadratic extension of the linear-root deletion idea in Galvin–Pacurar, *Total non-negativity of some combinatorial matrices* (2018), and Galvin–Zhang, *Total non-negativity of a family of change-of-basis matrices*, Linear Algebra Appl. (2023), accessible manuscript https://academicweb.nd.edu/~dgalvin1/pdf/change-of-basis.pdf. Unlike merely numerical TN or a square-root factorization, the proof uses polynomial weights and no fractional powers of q. We make no priority assertion for the general theorem until the connection-coefficient literature has been compared.

## 2. Application to the q-Pascal central matrix at the quadratic specialization

Set q=1+r, a_i=q^i, alpha_h=q^h, and f=X^2. The matched indices are h_i=2i. At stage i, the remaining prior indices are 1,3,...,2i-1, so the exact lower elimination multipliers at row i+j, j=1,...,i, are q^(2i)-q^(2j-1). The upper factor is

    U_(i,v)=[N_v] prod_(j<i)(X^2-q^(2j)),

with source i and stage weights q^v+q^j, 1 as in Section 1. Consequently

    C^(2)_(u,v)=[N_v] N_u(X^2)

is coefficientwise TN in r, all orders. This is a polynomial factorization of the central transform itself, not just the previously known pure-q Hankel Newton theorem. For every integer d>=1 the same exact lower elimination (matching h_i=di; multipliers q^(di)-q^h at the remaining h<di) gives C^(d)=L^(d) U^(d), where

    C^(d)_(u,v)=[N_v] N_u(X^d),
    U^(d)_(i,v)=[N_v] prod_(j<i)(X^d-q^(dj)).

The lower factor is coefficientwise TN for every d; only the upper factor is unresolved for general d. For d=2 it is the explicit planar network above. Substitution of X^b into the connection identity gives C^(ab)=C^(a) C^(b), so C^(2^s) is TN for every nonnegative integer s. In the pure-q power kernel

    q^(d i j)=sum_u {i choose u}_q N_u(q^(dj))
              =sum_(u,v) P_(i,u) C^(d)_(u,v) g_v P_(j,v),

P is q-Pascal and g_v=q^binom(v,2) prod_(h=1)^v(q^h-1). Its central matrix is C^(d) diag(g_v), polynomial TN for d=2^s. General integer d is a sharp further upper-connection target, not a proved TN statement.

## 3. Exact central difference and three-term recurrences at arbitrary B

Return to the A=0 notation of [Agent21](rank-pair-newton-agent21.md), Sections 5 and 9:
a_h=1+B(q^h-1), G_u=prod_(h<u)a_h, N_v=prod_(h<v)(X-q^h), and

    S_u(X)=sum_(l=0)^u {u choose l}_q B^l q^binom(l,2)
             (G_u/G_l) X^l N_l(X) N_(u-l)(X),
    K_(u,v)=[N_v] S_u.

The identity C^N=A K in that manuscript, with C^N row polynomial D_j=X^j prod_(h<j)(1-B+Bq^h X) and A_(j,u)=G_j P_(j,u)/G_u, implies two new exact recurrences. First, perform q-Pascal elimination on D_j: at stage k subtract q^k a_(j-1) times row j-1 from row j in descending order for j>k. Indeed the remaining A entries after k stages are G_j/G_u * q^(k(j-u)) {j-k choose u-k}_q, by the Gaussian recurrence. The D residual after k steps has the form D_(j-k)(X) R_k(q^(j-k),X), where

    R_0(y,X)=1,
    R_(k+1)(y,X)=X(1-B+B y X) R_k(q y,X)
                 - q^k(1-B+B q^k y) R_k(y,X),
    S_k=R_k(1,X).

This is an exact elimination recurrence, with a signed second term. It avoids rank-pair summation and all rational denominators.

For a separate three-term recurrence put h_u=S_u/G_u and c_j=D_j/G_j=sum_u P_(j,u) h_u. The equation

    a_j c_(j+1)=X(1-B+Bq^j X)c_j

combined with P_(j+1,u)=q^u P_(j,u)+P_(j,u-1) and q^j P_(j,u)=q^u P_(j,u)+q^u(q^(u+1)-1)P_(j,u+1) gives, for u>=1,

    S_(u+1) = [ (1-B)(X-q^u)
                 + B(q^u X^2-q^(2u)-q^(u-1)(q^u-1)) ] S_u
              + B q^(u-1)(q^u-1) a_(u-1)(X^2-q^(u-1)) S_(u-1).

Initial S_0=1, S_1=(X-1)(1+BX). The exponent q^(u-1) in the two counterterms is essential.

At B=1 this collapses to S_u=q^binom(u,2)N_u(X^2). Thus Section 2 proves all minors of the exact Agent21 central K specialized to B=1 coefficientwise in r. The unrestricted B-polynomial central TN remains unproved.

## 4. Positive auxiliary hierarchy and shifted-parameter expansion

For n,a>=0 define the polynomial

    T_(n,a)=sum_(l=0)^n {n choose l}_q B^l q^binom(l,2)
             (G_(n+a)/G_(l+a)) X^(l+a) N_(l+a) N_(n-l).

T_(n,0)=S_n; T_(0,a)=X^a N_a. Every coefficient in the N basis is nonnegative in r,B: the product identity
N_l N_d=sum_h {l choose h}_q {d choose h}_q g_h N_(l+d-h)
follows from the same subspace span count as Agent21; multiplication by X has weights q^v and 1. Every summand is supported on v>=max(l+a,n-l), hence v>=ceil((n+a)/2).

**Exact hierarchy:**

    q^a T_(n+1,a) =
      a_(n+a) (X^2-q^(n+a)) T_(n,a) + (B-1) T_(n,a+1).      (H)

To prove it, split the Gaussian coefficient {n+1 choose l}=q^l{n choose l}+{n choose l-1}. In the first sum subtract q^(a+l)(X-q^(n-l)) from X^2-q^(n+a), leaving X(X-q^(a+l)). This multiplies X^(l+a) N_(l+a) to X^(l+a+1) N_(l+a+1). In the second sum reindex l to l+1. The residual scalar after extracting G_(n+a+1)/G_(l+a+1) is a_(l+a)-B q^(l+a)=1-B. Rearranging proves (H).

In particular the auxiliary E_(u+1)=T_(u,1) satisfies

    S_(u+1)=a_u(X^2-q^u)S_u+(B-1)E_(u+1),
    E_(u+1)=X(X-1)S_u-B q^(u-1)(q^u-1)E_u  (u>=1),
    E_1=X(X-1).

Although the second recurrence contains a subtraction, the explicit hierarchy proves coefficientwise positivity of E, not just numerical positivity. For B=1+C the first recurrence has positive multipliers on the supported N-basis heights, since X^2-q^u acts with horizontal weight q^(2v)-q^u, rise-one q^v+q^(v+1), rise-two 1.

Unrolling (H) on the triangular lattice of total index n+a and auxiliary index a gives an especially simple denominator-free identity:

    q^binom(u,2) S_u =
      sum_(k=0)^u (B-1)^k q^binom(u-k,2) {u choose k}_q
         (G_u/G_k) X^k N_k(X) prod_(h=k)^(u-1)(X^2-q^h).     (P)

For detail, start at boundary T_(0,k) and use k horizontal decrements of a and u-k vertical steps increasing total index. Each step from auxiliary height a after the step contributes q^(-a); horizontal exponents sum to -binom(k,2), while vertical heights encode inversions of the word of k horizontal and u-k vertical steps. Their weight sum is {u choose k}_(1/q). The other factors are independent of their interleaving and are exactly the displayed products. Use {u choose k}_(1/q)=q^(-k(u-k)){u choose k}_q to obtain the polynomial form (P). This proves an all-degree shifted-parameter positive entry formula using only the two quadratic connection building blocks. It does NOT prove minor positivity by termwise summation: different k are coupled across rows, and a projected path crossing need not be a crossing in the auxiliary coordinate. The promising remaining task is a sign-preserving family switching or an exact positive matrix factorization of (P). If diag(q^binom(u,2)) K at B=1+C can be proved TN, its row scaling is absorbable in the existing q^binom(i,2) Hankel prefactor on every nonzero divided q-Pascal Newton support i>=u. This gives a precise sufficient route to the whole shifted-B divided theorem.

## 5. Full-coordinate-span interpretation

There is also a finite-field description independent of (H). For fixed u,k,l, let W be a k-subspace of V⊕V with V=F_q^u, second projection A of dimension l, and intersection with the first copy B0 of dimension t=k-l. Require the span of both coordinate projections, after identifying the copies with V, to be V. Put v=dim(A+B0). Then the number of W is

    R_(u,k,l)=sum_v {u choose v}_q {v choose l}_q {l choose k-v}_q
                    q^(v(v-t)) prod_(h=0)^(u-v-1)(q^l-q^h),

where max(l,t,u-l)<=v<=min(u,k), and invalid ranks are zero. Indeed choose C=A+B0 of dimension v; the number of spanning A,B0 in C is {v choose l}{l choose k-v} q^((v-l)(v-t)). The remaining data is a linear map A→V/B0 whose projection onto V/C must be onto. There are prod(q^l-q^h) such surjections and q^(l(v-t)) lifts. Multiply. All factors have nonnegative coefficients at q=1+r. This counts full coordinate span, not just dimension of the subspace W.

Without the full-span restriction in ambient j-space, the number is {j choose l}{j choose t}q^(l(j-t)). Group by the dimension of the coordinate span to expand in q-Pascal. On the other hand multiplying N_l by X^j in the q-gamma interpolation of D_j gives exactly this product as the coefficient of N_k, with multiplier B^l q^binom(l,2)/G_l in D_j/G_j. Uniqueness of the q-Pascal transform therefore yields

    K_(u,k)=sum_l B^l q^binom(l,2)(G_u/G_l) R_(u,k,l).

It is a polynomial identity by finite-field counting at every prime power. This supplies a new rank-stratified formula and an alternate route to the full central-matrix path problem. It is not a determinant sign theorem by itself.

## 6. Exact evidence and scope

[Exact SymPy identity replay](../sims/quadratic-connection-central-agent70.py) checks 18 central recurrence/difference/B=1 identities, 36 full-span coefficient identities, 27 shifted-hierarchy/closed-expansion identities, and 70 polynomial lower-elimination identities or multiplier signs for powers 2,3,4. These checks are diagnostics; Sections 1–5 prove the stated infinite identities and quadratic TN analytically. Prior Agent21 central factorization and Agent27 adjacent-gap theorem are credited; no claim that the ordinary q-gamma face or pure Hankel Newton theorem is new. The new results concern polynomial factorization of the central connection transform, an exact positive auxiliary hierarchy and rank stratification, and an all-degree shifted-parameter reduction. Full unrestricted central TN, full A=0 two-sided gap-Newton positivity, and mixed Conjecture 6.5(b) remain open.

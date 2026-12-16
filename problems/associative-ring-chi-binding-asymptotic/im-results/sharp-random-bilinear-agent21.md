# Sharp typical clique exponent for random nonsymmetric bilinear rings

**Author-level theorem (Agent 21, 2026-12-10).** Quantitative refinement of the internally verified growth-order answer to Asensio–García-Marco–Knauer Q1.1. Independent review and scoped companion priority assessment pending. No new original-problem count.

## Statements

All logarithms are base 2. Let c>0 be fixed, t tend through the positive integers, n=floor(c t^2), V=F_2^n, W=F_2^t, and choose a uniformly random bilinear map B:V x V -> W (all n^2 ordered matrix entries independent and uniform). Let M(B) be the largest size of a set S in V such that for every distinct x,y in S, B(x,y)=0 or B(y,x)=0. No condition on B(x,x) is imposed.

Then, in probability,
 
    log M(B)/t -> c.

More precisely, for every fixed epsilon>0, with probability tending to one M(B)<2^ceil((c+epsilon)t), and for 0<epsilon<c there exists a subspace U of dimension floor((c-epsilon)t) with B(U,U)=0. For the finite unital characteristic-two associative ring R_B obtained by scalar-unitizing V direct sum W with (v,w)(u,z)=(0,B(v,u)), it follows that

    log(omega(Gamma(R_B))+1)/t -> 1+c       in probability,
    log chi(Gamma(R_B))/t^2 -> c          uniformly in B.

Consequently, if F(k) is the original binding function (supremum of chi over associative rings with clique number <=k), even when restricted to finite unital characteristic-two cube-zero-radical rings,

    liminf_(k -> infinity) log F(k)/(log(k+1))^2 >= 1/4.

This improves the previous A21 coefficient (12 sqrt(5)-8)/81 = 0.2325038979... and is sharp for the typical random nonsymmetric bilinear family at any fixed positive aspect parameter c: the typical ratio converges to c/(1+c)^2 <=1/4, with equality at c=1. It is not a universal upper bound on arbitrary or atypical bilinear rings. The general upper coefficient 2/3 and the commutative lower coefficient 1/8 from earlier dossier work remain unchanged.

## 1. Deterministic robust-span compression

For any finite subset S of a vector space over F_2 and positive integer h, write r_0=dim span S. There exists a subset T of S, with U=span T of dimension r, and a nonnegative integer q, such that

    q h + r <= r_0,       |S| <= 3^q |T|,                 (1)

and every subset D of T with 3|D| >= |T| has

    dim span D > r-h.                                    (2)

Indeed, if (2) fails, replace the current set by such a D. Each replacement reduces span dimension by at least h and retains at least a third of the points. There can be at most floor(r_0/h) replacements. When no such replacement exists, (2) holds and the accumulated losses give (1).

Suppose now that S is a projected clique for B and |T|>=3. For each x in T the two zero-neighbor sets

    L_x={y in T:B(x,y)=0},   R_x={y in T:B(y,x)=0}

cover T except possibly x. Thus |L_x|+|R_x|+1>=|T|. For |T|>=3 one of these sets has size at least |T|/3: otherwise the sum of their sizes would be less than 2|T|/3 <= |T|-1. By (2) its span has dimension >r-h. Since that span lies in the kernel of the corresponding linear multiplication map U -> W, rank-nullity gives

    rank(B(x,-)|U)<h  or  rank(B(-,x)|U)<h.              (3)

Assign to each x one of its low-rank sides (choose either if both work). One side class contains at least half the points; by (2) this class spans dimension >r-h. Provided r>h, it therefore contains r-h independent vectors. Extend them to an ordered basis x_1,...,x_r of U. In that basis there is a COMMON side, left or right, such that for every i<=r-h its multiplication map on U has rank <h. This is the key additional information supplied by a large clique; there is no assumption that S itself contains a large linear subspace.

## 2. Preliminary span bound

Fix epsilon>0. Choose R_0=ceil((2c+1)t). For sufficiently large t, n>=R_0. If some projected clique spans dimension >=R_0, select an independent ordered R_0-tuple from it. For each fixed tuple, extend it to a basis of V. The random entries B(x_i,x_j) are independent uniform t-bit vectors. For i<j, the disjunction B(x_i,x_j)=0 or B(x_j,x_i)=0 has probability 2^(1-t)-2^(-2t)<=2^(1-t); the events for distinct unordered pairs are independent. There are at most 2^(n R_0) tuples. Hence the probability of such a clique is at most

    2^[n R_0 - (t-1) binom(R_0,2)] = 2^[-Omega_c(t^3)].

The last equality follows from the leading coefficient c(2c+1)-(2c+1)^2/2=-(2c+1)/2<0. We may thus restrict to cliques with span dimension <R_0, losing probability tending to zero.

## 3. Large-clique exclusion

Put a=c+epsilon and m=ceil(a t). Choose a fixed delta with

    0<delta<min(1,a/4, epsilon/(4(2c+4))),

and set h=ceil(delta t). Suppose |S|>=2^m and the preliminary span bound holds. Apply Section 1. Then q<=R_0/h is bounded independently of t, so |T|>=2^m/3^q>=3 for sufficiently large t and

    r>=log |T|>=a t-O_(c,delta)(1).

In particular r>h and r<=R_0. The ordered basis and common side of (3) exist.

For any fixed ordered independent r-tuple in V, the matrices of the first r-h left multiplication maps on its span are independent uniform t-by-r matrices: all entries B(x_i,x_j), 1<=i<=r-h, 1<=j<=r, are independent after extending the tuple to a basis of V. For right multiplication the same is true with the indices transposed. A uniform t-by-r binary matrix has rank at most h with probability at most

    2^(-tr + h(t+r)).

For proof, every image of dimension <=h is spanned by an ordered list of h vectors (pad a shorter basis with zeros). There are at most 2^(th) such lists and each span has at most 2^h vectors; the r columns then have at most 2^(hr) possible choices. Divide by the total 2^(tr). This generous bound needs no exact matrix-rank distribution.

Union bound over at most 2^(nr) basis tuples and the two common-side choices. The probability of the required witness at dimension r is at most twice 2^E_r, where

    E_r = nr + (r-h)(-tr+h(t+r))
        = r(n-tr+h(2t+r))-h^2(t+r)
        <= r(n-tr+h(2t+r)).

Uniformly over the relevant r, for sufficiently large t we have r>=(a-epsilon/4)t and r<=(2c+2)t. Thus

    n-tr+h(2t+r)
      <= [-3 epsilon/4 + delta(2c+4)+o(1)] t^2
      <= -epsilon t^2/3

for all sufficiently large t, using the strict choice of delta. The O(t) possible r values therefore have total witness probability 2^[-Omega_(c,epsilon)(t^3)]. Together with Section 2 this excludes EVERY projected clique of size >=2^m with probability tending to one. The argument does not only exclude diagonal-zero projected cliques.

## 4. Matching typical lower bound: totally zero subspaces

Take 0<epsilon<c and b=floor((c-epsilon)t). Let X count the b-dimensional subspaces U of V on which B(U,U)=0. For fixed U the probability of this event is p=2^(-t b^2): extend a basis of U to V. For two b-subspaces U,U' with intersection dimension j, extend a basis of the intersection by bases for their two complements and then to V. The two sets of ordered constraints overlap in exactly j^2 entries, and all other entries are independent. Therefore their joint probability is 2^(-t(2 b^2-j^2)).

Write G(N,d) for the number of d-dimensional subspaces of F_2^N. The product formula obtained by counting independent ordered bases gives

    2^(d(N-d)) <= G(N,d) <= 4*2^(d(N-d)).

For the upper bound, the denominator product prod_(i=1)^d(1-2^-i) is at least 1/4: its first factor is 1/2, and the remaining product is at least 1-sum_(i=2)^d 2^-i >=1/2 by induction on the elementary product inequality. The lower bound follows termwise by comparing the numerator factors with denominator factors. In particular E[X]=G(n,b)p>0.

If U,U' are independent uniform b-subspaces, the chance their intersection has dimension at least j is at most

    G(b,j) G(n-j,b-j)/G(n,b)
      <= 16*2^[-j(n-2b+j)],

by union bounding over j-subspaces of a fixed U and passing to the quotient by each. Thus

    E[X^2]/E[X]^2 - 1
      <= 16 sum_(j=1)^b 2^[-j(n-2b-(t-1)j)]
      <= 16 sum_(j=1)^b 2^[-j(n-(t+1)b)].

The first inequality uses the preceding joint probability formula, with the j=0 contribution at most one. Since n-(t+1)b >= (epsilon/2)t^2 eventually, the final sum tends to zero geometrically. Chebyshev gives P(X=0)<=Var(X)/E[X]^2=o(1). A totally zero subspace U is itself a projected clique of size 2^b. Together with Section 3, this proves log M(B)/t -> c in probability. No claim is made about the maximum totally zero dimension of arbitrary (not random) B.

## 5. Ring graph and deterministic chromatic bound

On the vector space P=V direct sum W use multiplication (v,w)(u,z)=(0,B(v,u)). Every product lies in the annihilator W, so associativity holds and P^3=0. The scalar unitization R_B=F_2 direct sum P is associative, unital and of characteristic two; 1+p is invertible with inverse 1+p+p^2. The quotient by P is F_2 and P is nilpotent, so P is the radical. Every nonzero p in P annihilates each element of W; for t>=1 some such element is nonzero. The original graph has precisely the vertices P minus zero, with the ordered-product disjunction adjacency. A clique projects to a set counted by M(B) and each fiber has at most 2^t vertices, giving omega<=2^t M(B). A totally zero b-subspace gives a clique of size 2^(b+t)-1 by taking every nonzero vector in U direct sum W. Sections 3–4 therefore give log(omega+1)/t ->1+c in probability.

For completeness reconstruct the deterministic chromatic argument of the earlier A21 manuscript. Each coordinate Q_j(v) of B(v,v) is a squarefree Boolean polynomial of degree at most two after x_i^2=x_i reduction. Their simultaneous-zero indicator prod_(j=1)^t(1+Q_j(v)) has degree <=2t and is nonzero at zero. A nonzero multilinear binary polynomial of degree <=d has at least 2^(n-d) nonzero evaluations if d<=n: induct on n, writing P=P_0+x_n P_1; if P_1=0 the weight doubles, otherwise its degree is <=d-1 and for every point with P_1=1 exactly one extension is nonzero. Thus at least 2^(n-2t) vectors have B(v,v)=0.

Take the induced graph on (v,0) for all these nonzero v. For any independent set I and x in I, the polynomial in y

    prod_(j=1)^t (1+B_j(x,y))

is 1 at y=x and 0 at all other y in I (both ordered products are nonzero for distinct independent vertices). These polynomials restrict to distinct delta functions, so are linearly independent in the space of squarefree degree-at-most-t polynomials of dimension sum_(i=0)^t binom(n,i)<=(n+1)^t. Consequently

    chi >= (2^(n-2t)-1)/(n+1)^t = 2^[c t^2-O_c(t log t)].

The vertex-count upper bound chi<=2^(n+t)-1 holds for every B. Hence log chi/t^2 ->c uniformly. The precise ring and graph model was kernel checked in the earlier RandomBilinear21.lean (blob dbb214c7dc80f9a44ffbc34ddc2039917f117344); the above argument is self-contained.

## 6. Sharp typical coefficient and all k

The typical ratio converges to c/(1+c)^2, at most 1/4 because (c-1)^2>=0. For arbitrary large k, take c=1 and fix epsilon>0. For every sufficiently large integer t Section 3 produces a B with omega<2^[t+ceil((1+epsilon)t)], hence omega<=2^[t+ceil((1+epsilon)t)]-1. Let t be the largest positive integer satisfying t+ceil((1+epsilon)t)<=log(k+1). Then t=log(k+1)/(2+epsilon)-O(1). Section 5 yields liminf log F(k)/(log(k+1))^2 >=1/(2+epsilon)^2. Let epsilon decrease to zero. This proves 1/4 for all large k in the liminf, not merely a subsequence.

## 7. Evidence, scope, and priority

The new [Lean core](../sims/CliqueCompression21.lean), exact Git blob 493e43008f1268952507edd2eefac10b4caedd50, was checked locally using the supplied Lean 4.36.0-rc2 with Std, with --error=hasSorry. Six named axiom reports contain only propext, Classical.choice, Quot.sound. In particular compress_exists formally proves the arbitrary-list compression and exact rank-loss/size-loss budget by strong induction, one_low_rank_side checks the rank-nullity/large-kernel implication with a possible diagonal exception, large_class_rank checks the common-side dimension argument, and exponent_majorant checks the signed probability exponent identity. The abstract rank function, sublist representation, rank-nullity inequalities, random matrix counting, second moment and asymptotic bridges are not a full kernel formalization of the finite-field model or probability theory. They are proved explicitly above.

Source: Asensio–García-Marco–Knauer, Rings are chi-bounded, arXiv:2609.17401v1. The original growth-order question and graph convention were already directly source-checked in this dossier. Scoped public search on 2026-12-10 for random bilinear zero-divisor graphs, clique/chromatic binding, and random simultaneous totally isotropic spaces recovered the original paper and the related alternating planted-tensor study Liu–Qiao–Tang–Zhang (arXiv:2609.31256, referring to work in progress on random tensors); it did not establish prior publication of this specific unrestricted projected-clique compression theorem or coefficient. This search is preliminary, not a comprehensive novelty clearance. Independent review requested. The natural next problem is whether every bilinear map (or every cube-zero-radical ring) admits a matching upper coefficient 1/4, or whether atypical maps can do better. No separate original-problem count is claimed.

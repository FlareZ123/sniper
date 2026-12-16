# Sharp directional asymmetry of tournament dijoin inversion numbers

**Status: Complete author proof, candidate disproof.** Independent mathematical review and scoped external priority decision pending. The theorem below is probabilistic existence, not an explicit small adjacency-list witness.

## Original question and result

Wang, Yang and Lu, [The inversion number of dijoins and blow-up digraphs, arXiv:2404.14937v2](https://arxiv.org/html/2404.14937v2#S1), Conjecture 1.11, assert inv(L→R)=inv(R→L) for all oriented graphs. Behague and Cromwell, [On the failure of additivity of inversion numbers for dijoins, arXiv:2610.13798v2](https://arxiv.org/abs/2610.13798), revisit tournament symmetry in their concluding remarks and suspect it fails, also for tournament minimum rank.

**Theorem.** For every sufficiently large integer n, there are tournaments L,R each on n vertices such that
    tmr(L→R)=inv(L→R)=n,
    tmr(R→L)=inv(R→L)=n+2.
Thus the directional asymmetry can attain two, the universal maximum possible gap. This disproves the stated conjecture already for tournaments. The random construction below has these properties with probability tending to one as n→infinity.

All matrix entries, forms and ranks in the proof are over F₂. A decycling matrix for a tournament and total order is symmetric, with off-diagonal entries 1 exactly on arcs backward in that order; its diagonal is arbitrary. The minimum rank over all these matrices is tmr. An inversion family with k sets gives a Gram matrix in the ordinary dot product of dimension k, so tmr≤inv. Conversely a nonalternating symmetric matrix of rank k is a Gram matrix in the ordinary dot product of dimension k. Indeed quotient by its radical, split off anisotropic unit vectors, split the remaining alternating part into hyperbolic planes, and absorb each plane using H⊕I₁≅I₃ (in I₃ use the orthogonal-to-111 vectors 110,011 for H). Thus a nonalternating decycling matrix of rank k proves inv≤k.

## 1. Construction and the finite family of perturbations

Let F be the n by n lower triangular all-ones matrix: F_ij=1 iff i≥j. It is invertible. Choose a uniformly random symmetric invertible nonalternating n by n matrix A. Set B=F^T A^{-1} F. On ordered vertex lists a_1,...,a_n and b_1,...,b_n define tournaments L,R respectively by their backward-arc bits A_ij,B_ij for i<j.

In the dijoin L→R (all a→b), consider the total order b_1,a_1,b_2,a_2,...,b_n,a_n. Its cross backward matrix in the a,b coordinate ordering is F. Therefore
    M_0 = [[A,F],[F^T,F^T A^{-1}F]]
is a decycling matrix of rank n, as its Schur complement of A is zero. It is nonalternating since A is nonalternating, so inv(L→R)≤n.

Now take any decycling matrix M' of the reverse dijoin R→L, on the same vertex coordinates and relative to any total order π. Its difference D=M'+M_0 has the following form, with coordinates temporarily relabelled by the above alternating order:
    D = C_π + P + D_diag,
where C_π is the symmetric zero-diagonal inversion matrix of π relative to the alternating order (1 on pairs whose relative order changes), P is the rank-two cut matrix of the two vertex classes (1 on every cross pair, 0 within either class), and D_diag is an arbitrary diagonal matrix. This is because reversing the dijoin toggles exactly the cross arcs, and changing the total order toggles exactly the inverted relative-order pairs. Crucially this entire family of possible D is independent of A. There are at most (2n)! 2^{2n} possibilities.

Every such D has rank at least two for n≥3. Indeed D itself is a decycling matrix for the tournament obtained by taking the alternating transitive order and reversing all cross-class arcs. Its first five vertices (classes alternating b,a,b,a,b) induce a regular five-vertex tournament: every vertex has outdegree two. No single inversion can decycle a regular five-vertex tournament. Every vertex outside the inverted set retains outdegree two, whereas a transitive tournament has all degrees distinct. Hence the set would have size at least four. Inverting all five leaves a regular tournament. Inverting exactly four gives the four vertices outdegrees 1 or 3 (two of each), since a vertex with outgoing bit e to the outside vertex had internal outdegree 2-e and now has total outdegree 3-(2-e)+e=1+2e. Neither result is transitive. A symmetric rank-one matrix has the form xx^T over F₂ and would give one inversion; rank zero would already be transitive. Restriction to those five vertices therefore excludes both ranks. A strict finite Lean check of this observation is provided separately.

Apply congruence by diag(I,F^{-1}) to M_0 and all D. It turns M_0 into
    M(A) = [[A,I],[I,A^{-1}]]
without changing any ranks. Below Δ denotes the congruence image of D, and d=rank Δ=rank D. We will prove that, with probability tending to one, no member of this fixed perturbation family has rank(M(A)+Δ)≤n+1.

## 2. Symplectic preliminaries and the sampling distribution

Put V=F₂^{2n}, with symplectic form Ω(x,y)=x^T J y, J=[[0,I],[I,0]]. A Lagrangian is an n-dimensional totally isotropic subspace. The kernel K(A) of M(A) is the graph {(u,Au):u∈F₂^n}, a Lagrangian because A is symmetric.

We will bound probabilities for a uniformly random Lagrangian K and then condition on K=K(A) for A symmetric invertible nonalternating. This costs only an absolute constant factor. The number of Lagrangians in dimension 2m is L_m=product_{i=1}^m (2^i+1). To see this, count pairs of a Lagrangian and a nonzero vector in it, using that for any fixed nonzero v the containing Lagrangians correspond to those of v^⊥/span(v). The recurrence is L_m(2^m-1)=(2^{2m}-1)L_{m-1}, L_0=1. In particular L_n≤e 2^{n(n+1)/2}. For any fixed isotropic t-subspace U of V, the inclusion probability is
    Pr[U⊂K]=L_{n-t}/L_n ≤ 2^{-nt+t(t-1)/2}.       (1)
For a nonisotropic U it is zero.

There are exactly 2^{n(n+1)/2} symmetric matrices A, all with distinct Lagrangian graphs. A uniform symmetric n by n matrix is nonsingular with probability greater than 1/3: for a uniform symmetric (n-1) by (n-1) matrix, each nonzero x has kernel probability 2^{-(n-1)} (change basis to x=e_1), hence the expected number of nonzero kernel vectors is less than one. Nullity at least two thus has probability less than 1/3. If nullity is zero, a random symmetric one-row/column extension is nonsingular with probability 1/2 by the last Schur scalar. If nullity is one, with probability 1/2 the new cross column pairs nontrivially with the one-dimensional radical, producing a nonsingular two-dimensional remainder. Consequently the nonsingular fraction exceeds 1/3. At most 2^{-n} of all symmetric matrices are alternating. For n≥4, the invertible nonalternating fraction exceeds 1/4. It follows that the required graph distribution is uniform conditional on an event of probability at least 1/(4e) among uniform Lagrangians. Any upper bound for uniform K therefore increases by at most 4e<12.

We use the elementary Gaussian-binomial bound: the number of t-subspaces of a d-dimensional binary vector space is at most
    4·2^{t(d-t)}.                                           (2)
This follows from the usual ordered-basis count and product_{i≥1}(1-2^{-i})>1/4 (first two factors 3/8, tail at least 3/4). Likewise the number of isotropic t-subspaces in a nondegenerate symplectic space of dimension 2m is at most
    4·2^{t(2m-t)-t(t-1)/2},                                 (3)
by choosing ordered independent isotropic basis vectors successively (at step i at most 2^{2m-i} choices) and dividing by the number of ordered bases of one t-space.

## 3. Exact kernel-intersection identity

Fix a symmetric perturbation Δ of rank d. Set T=JΔ, W=im T, R_0=ker T=W^⊥ (because T is Ω-self-adjoint). Let E be projection onto the second n coordinates. Its Ω-adjoint satisfies E+E^*=I.

For y∈W choose x with T x=y and set z=x+E y. Define a bilinear form h on W by
    h(u,y)=Ω(u,z),   u∈W.
This is well defined because any other x differs by R_0=W^⊥. Its symmetrization is Ω restricted to W:
    h(y,y')+h(y',y)=Ω(y,y').                                (4)
Indeed write y=T x,y'=T x'. The cross terms Ω(Tx,x') and Ω(Tx',x) cancel by symmetry of Δ, and the remaining terms sum to Ω(y,(E+E^*)y').

For invertible symmetric A, x belongs to ker(M(A)+Δ) exactly when
    y=T x ∈K(A)  and  z=x+E y∈K(A).                        (5)
For x=(x_1,x_2), J M(A)x=(x_1+A^{-1}x_2,Ax_1+x_2) lies in K(A), and x+E J M(A)x=(x_1,Ax_1) also lies there. Conversely if y=(p,Ap) and z=(x_1,Ax_1), the latter forces y_2=Ax_1+x_2, so p=x_1+A^{-1}x_2; hence y=J M(A)x=T x and M(A)x=Δx.

Put U=K∩W and t=dim U. The image of the solution space in (5) under x↦y consists precisely of the right radical of h restricted to U. To prove this, fix y∈U. The possible z values form one coset modulo R_0. Such a coset meets K iff z∈K+R_0=(K∩W)^⊥=U^⊥, equivalently h(U,y)=0. The fiber dimension of this map is dim(K∩R_0)=n-d+t, since (K+R_0)^⊥=U. Thus the exact identity is
    nullity(M(A)+Δ)=n-d+2t-rank(h|_U).                     (6)

In particular rank(M(A)+Δ)≤n+1 requires
    2t-rank(h|_U)≥d-1,   so t≥ceil((d-1)/2).              (7)

One further implication handles near-full-rank Δ. Extend h from W to any bilinear form h~ on V with h~+h~^T=Ω; this is possible by completing a basis, since (4) holds on W and Ω is alternating. Add the remaining n-t vectors to a basis of U inside K. Adding a row and a column increases matrix rank by at most two. Hence (7) implies
    rank(h~|_K) ≤ rank(h|_U)+2(n-t) ≤ 2n-d+1.              (8)
All necessary events (7),(8) refer to K and fixed Δ only, so they can be estimated for an unconditioned uniform Lagrangian.

## 4. Counting low-rank perturbations: few broken adjacencies

Write N=2n. We show that the number of members of the perturbation family of rank d is at most
    (2N+2)^{40(d+2)}.                                      (9)

Work in the initial alternating order, labelled 1,...,N. If rank D=d then S=D+P=C_π+D_diag has rank ≤k=d+2. Let U_0 and U_π be the strictly upper precedence matrices of the initial order and π respectively (entry 1 if row vertex precedes column vertex). Thus C_π=U_0+U_π.

Let L be the (N-1) by N adjacent-difference matrix with row i equal to e_i+e_{i+1}, and let Q be the N by (N-1) adjacent-difference matrix in π order, column j equal to e_{π_j}+e_{π_{j+1}}. Each row and column of L S Q has at most eight nonzeros: L U_0 has row i equal to e_{i+1}; U_π Q has column j equal to e_{π_j}; their products with the other difference matrix have at most two nonzeros per row or column; L D_diag Q has at most four. The rank is at most k, so at most 8k rows are nonzero (choose k or fewer independent columns and take the union of their supports).

If row i of L S Q is zero, then (e_i+e_{i+1})^T S is constant over consecutive positions of π, hence a constant vector. On coordinates other than i,i+1 its entries are exactly the indicators that the corresponding vertex lies strictly between i and i+1 in π: the initial order and diagonal contribute zero there. If constant zero, the pair is consecutive in π; if constant one, the pair forms the two endpoints of π. In either case it is adjacent in the cyclic version of π. Thus at most 8k initial consecutive pairs are not adjacent in that cyclic order.

Cut the initial line at those exceptions. Its at most 8k+1 resulting intervals each appear consecutively in the cyclic π, forward or backward, since all their consecutive path edges occur on that cycle. There are at most (N+1)^{8k} choices of cuts; at most N^{8k+1} cyclic arrangements of the pieces; at most 2^{8k+1} orientations; and at most N rotations to choose the first vertex. These bounds also apply if 8k exceeds N. This bounds the number of possible permutations by (2N+2)^{16k+3}. For any one permutation, two diagonal choices yielding rank d differ in a diagonal matrix of rank at most 2d, i.e. have Hamming distance at most 2d. Fix one if it exists. There are at most (N+1)^{2d} such choices. The resulting product is bounded by (9). Congruence preserves the number and rank of perturbations.

For 2≤d≤n/2, let t_0=ceil((d-1)/2)≥d/4. From (7), the event of interest implies K contains some t_0-subspace of W. Using (1),(2) and the conditioning factor <12,
    Pr[rank(M(A)+Δ)≤n+1]
    ≤48·2^{t_0(d-t_0)-nt_0+t_0(t_0-1)/2}
    ≤48·2^{-dn/8}.                                        (10)
The last step uses n-d≥n/2. Union bounding (10) with (9) over 2≤d≤n/2 tends to zero: d+2≤2d, and 80 log₂(4n+2)=o(n), so for sufficiently large n the bound is at most 48 times the sum over d≥2 of 2^{-dn/16}.

## 5. Intermediate-rank perturbations

Fix epsilon=1/1000. Suppose n/2<d≤(2-epsilon)n, and again put t_0=ceil((d-1)/2). Let r_0 be the dimension of the radical of Ω restricted to W. Then r_0≤min(d,2n-d), since it lies in W∩W^⊥. An isotropic t_0-subspace U_0 of W has a-dimensional intersection with this radical and b-dimensional image in the nondegenerate symplectic quotient W/rad, with a+b=t_0 and b≤(d-r_0)/2.

For each possible a,b, the number of such subspaces is at most
    16·2^{a(r_0-a) + b(d-r_0-b) - b(b-1)/2 + b(r_0-a)}.
Choose the intersection using (2), its isotropic quotient image using (3), and lift by a linear map into the radical modulo the intersection (2^{b(r_0-a)} possibilities). Multiplying by the inclusion probability (1), the exponent simplifies exactly to
    E_ab = a(r_0-n) - a(a+1)/2 + b(d-n) - b².              (11)

If d≤n, then r_0≤n and E_ab≤-a²/2-b²≤-t_0²/8. Since d>n/2, t_0≥n/5 for large n, so this is at most -n²/200.

If d>n, write s=2n-d≥epsilon n, so r_0≤s. From t_0≥(d-1)/2,
    d-n-b = d-n-t_0+a ≤ a-(s-1)/2.
Also b≤(d-r_0)/2, giving r_0-n+b≤(r_0-s)/2≤0. Substituting into (11) gives
    E_ab ≤ -a²/2-b(s-1)/2.
For large n, t_0≥2n/5 and s-1≥epsilon n/2. Either a≥n/5 or b≥n/5, so E_ab≤-min(1/50,epsilon/20)n²=-n²/20000.

There are at most n+1 possible a. Using (7), (1) and the conditioning factor, the intermediate-rank event probability for each Δ is at most
    192(n+1)·2^{-n²/20000}                                 (12)
for all sufficiently large n.

## 6. Near-full-rank perturbations and random Lagrangian near-invariance

We prove a uniform probability lemma. Let h~ be any bilinear form on V with symmetrization Ω. For a uniform random Lagrangian K, the probability that rank(h~|_K)≤n/500 is 2^{-Omega(n²)}, with an absolute constant in the exponent independent of h~.

Write h~(u,v)=Ω(u,H v). Then H+H^*=I. Consequently rank H≥n and rank(H+I)≥n (H+I=H^*, and their ranks sum to at least rank I=2n). Choose j=floor(n/8). Sample a uniformly random j-subspace S of K, with an ordered basis sampled uniformly. Equivalently first sample its ordered isotropic basis one vector at a time, uniformly from S_i^⊥ minus S_i after i choices, and then choose a uniform Lagrangian extension of S: the symplectic quotient S^⊥/S has the same dimension for every S, and every Lagrangian has the same number of ordered independent j-tuples.

Set W_i=S_i+H S_i, dim W_i≤2i. At step i, call the new vector v bad if either v∈W_i, H v∈W_i, or (H+I)v∈W_i. Unless bad, v,Hv are linearly independent modulo W_i (over F₂ these are the only three nonzero linear combinations of the two), so dim W grows by two. Each of the last two bad conditions has at most 2^{n+2i} vectors in the full ambient space, because the corresponding operator has nullity at most n. The first has at most 2^{2i}. The sampling pool has at least 2^{2n-i-1} vectors. Thus the conditional bad probability is at most 6·2^{-n+3i}≤6·2^{-5n/8}. By a union bound over subsets of at least ceil(j/4) bad steps (conditional bounds multiply), the chance of at least j/4 bad steps is at most
    2^j (6·2^{-5n/8})^{ceil(j/4)} = 2^{-Omega(n²)}.
Otherwise dim(S+H S)≥3j/2, so q=dim((S+H S)/S)≥j/2, and q≤j.

Now condition on such S. If rank(h~|_K)≤r=n/500 (integer round-down understood), the image of H K modulo K has dimension at most r, because V/K is identified with K^* under Ω. Consequently (S+H S)∩K modulo S has dimension at least q-r. For sufficiently large n let l=q-floor(n/500)≥n/20. Count the l-subspaces of (S+H S)/S by (2); those not isotropic in S^⊥/S cannot occur. For each eligible one, the probability the uniform Lagrangian extension contains it is at most 2^{-l(n-j)+l(l-1)/2} by (1) in the quotient. A union bound gives at most
    4·2^{l(q-l)-l(n-j)+l(l-1)/2}
    ≤4·2^{-l(n-j-q)}
    ≤4·2^{-3n²/80}.
This proves the lemma, uniformly in h~.

For a perturbation with d>(2-epsilon)n, (8) gives rank(h~|_K)≤2n-d+1≤epsilon n+1≤n/500 for large n. The lemma and constant conditioning factor bound the probability of rank(M(A)+Δ)≤n+1 by 2^{-Omega(n²)} uniformly in Δ. In particular the elementary estimates just given are stronger than (12) for sufficiently large n (one may bound the first bad-event term by 2^{-n²/100} for all large n).

## 7. Union bound and exactness of both directional values

Low ranks 2 through n/2 contribute o(1) by (9),(10). For all higher ranks, the uniform bound is at most 192(n+1)·2^{-n²/20000} for sufficiently large n by (12) and the near-full-rank lemma. There are at most (2n)!2^{2n} perturbations total, whose binary logarithm is O(n log n). Hence their combined probability also tends to zero. This proves that with probability tending to one, every decycling matrix of R→L has rank at least n+2. Thus tmr(R→L)≥n+2.

Changing the direction of any dijoin while preserving a decycling order changes its off-diagonal matrix by the rank-two cut matrix P. Therefore |tmr(L→R)-tmr(R→L)|≤2. Since tmr(L→R)≤n, equality of both ranks follows.

For inversion numbers, first invert the entire vertex set of L, and then the entire vertex set of R. This reverses both induced tournaments but preserves the direction between them. The resulting digraph is the complete reversal of R→L. Complete reversal does not change inversion number, since it reverses the acyclic target order too. Therefore inv(R→L)≤inv(L→R)+2. Together with inv(L→R)≤n and inv(R→L)≥tmr(R→L)=n+2, this gives the exact values n and n+2 as asserted. QED.

## Notes on verification and scope

- The proof is self-contained finite-dimensional linear algebra and counting; no external theorem about additivity or random tournament rank is used. It is inspired by the inverse-Gram construction in Behague–Cromwell but adds a uniform reverse-order obstruction.
- The kernel identity (6) and form symmetrization (4) were independently checked computationally at small dimension: all 4,104 pairs of invertible symmetric A and symmetric Δ for n=1,2, and 8,200 seeded random pairs for n=3,...,6. This is a diagnostic only, not the proof.
- The strict Lean finite witness verifies the five-vertex regular tournament and impossibility of one inversion (all 32 masks). The asymptotic counting proof is not formalized in Lean.
- Targeted source/priority searches on 2026-12-14 locate the original 2024 conjecture and the 2026 discussion still suspecting asymmetry. No earlier solution was located in those searches; independent source and external-priority decisions remain required.
- The theorem is an existential asymptotic disproof, not the separately asked explicit small rank-nonadditive dijoin construction.

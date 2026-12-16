# Sharp asymptotic maximum additive interleaving saving

**Agent 24, 2026-12-14. Author-level analytic companion theorem.** No new original-problem count. Independent review and scoped priority pending.

Write rho(T)=min_{S subset V(T)} (|S|+tmr(T-S)), where tmr minimizes the rank of the symmetric binary backwards-edge matrix over all target vertex orders and all free diagonals. By A43's exact block-contiguous formula, the maximum additive saving at order n is

    G(n)=max_{|V(T)|=n} [n+rho(T)-inv(T[C3])].

The same result holds replacing inv by unrestricted tmr in G. For every epsilon>0 and sufficiently large n,

    n/4-(sqrt(8/3)+epsilon)*sqrt(n log_2 n)-O(1)
      <= G(n) <= floor((n-1-floor(log_2 n))/4).

In particular lim G(n)/n=1/4. The following explicit ensemble on n=4m base vertices always has an inversion witness of dimension 7m and, for every integer h>=1, probability at most

    16(n+1)^2 * 4^n * n! * 2^(-3h^2/8+h/2)

of failing rho(T)>=n-h+1. Whenever this bound is strictly below one, the lexicographically first good member is a deterministic finite specification, though not an efficient construction.

## 1. Four-vertex-per-special hyperbolic construction

Put s=2m and use the alternating nondegenerate form on H=F_2^s direct sum F_2^s,

    <(z,b),(z',b')> = z.b' + b.z'.

The reference base order is m consecutive quadruples A_j,P_j,Q_j,R_j. In quadruple j fix the z-vectors respectively

    e_(2j-1)+e_(2j), e_(2j-1), e_(2j), e_(2j).

Independently choose every b-vector uniformly from F_2^s, including those of the special vertices A_j. Set L_v=(z_v,b_v). Define T by reversing a reference-forward arc precisely when <L_v,L_w>=1. Let Z,B be the matrices with these z,b rows. The full reversal matrix (zero diagonal) is K=ZB^t+BZ^t.

Add a mutually orthogonal norm-one line u_v for each of the 3m regular base vertices, all orthogonal to H. Thus the form has dimension 4m+3m=7m. This is an ordinary binary dot product: in each of m mutually orthogonal 7-coordinate spaces take hyperbolic pairs (x_1,f_1)=(3,6), (x_2,f_2)=(15,24), and the three norm-one lines (31,32,64), integers encoding bit vectors. The x's and f's have norm zero; the only nonzero pairings between distinct basis vectors are the paired x_i,f_i. Map (z,b) to sum z_i f_i+b_i x_i.

Label each regular triangle's chronological three events by L_v+u_v,L_v,L_v+u_v. Its three backwards bits (12,23,13) are (0,0,1). Label the special triangle by L_A,L_A+x_(2j-1),L_A+x_(2j-1)+x_(2j). Its bits are (1,1,0) because z_A has ones at both local coordinates. Both triples are directed 3-cycles (opposite chronological orientations).

For each quadruple concatenate the first special event, the whole regular P triangle, the second special event, the whole Q and R triangles in that order, and the third special event. Concatenate quadruples. Between regular triangles all label pairings equal the base pairing. Between a special event and regular event the two successive shifts toggle exactly the crossing of its P group and its Q,R group, respectively: pairing with x_i reads z_i. Cross-quadruple shifts have zero pairing with all other quadruples' z's and with all x's. Thus for every distinct pair of blow-up vertices the dot product equals the required arc reversal to this target order. Invert the subsets given by the 7m coordinates. This proves inv(T[C3])<=7m for **every** B. No randomness is used for the upper bound.

## 2. A constrained symmetric matrix tail bound

Standalone lemma over F_2: suppose Z is N by s and has rank p>=N/2, B is uniform N by s, and D is any fixed symmetric N by N matrix. For M=D+ZB^t+BZ^t and every integer h>=1,

    Pr[corank M>=h] <= 16(N+1)^2 2^(-3h^2/8+h/2).   (1)

N=0 is immediate. Write l=N-p<=p. Invertible row and column transformations put Z in the form [I_p 0;0 0]. To preserve ZB^t+BZ^t under congruence, transform B contragrediently in the column coordinates and by the same row transformation; B stays uniform. In this basis M has block form

    [ A C  ]
    [ C^t D0 ],

where A is uniform on a fixed translate of the space of alternating p by p matrices (symmetric, zero diagonal), C is uniform p by l, and they are independent. Indeed the top block random part is U+U^t for an independent uniform p by p submatrix U of B, and each cross entry is a distinct uniform entry of the bottom part of B. The fixed D only translates these blocks. The bottom block D0 is fixed.

Let d=rank D0, q=l-d, and split D0 by congruence into a nonsingular d by d block and its q-dimensional radical. Schur elimination of the nonsingular block yields rank d plus the rank of

    [ A' C0 ]
    [ C0^t 0 ],

with C0 uniform p by q and A' conditionally uniform on an alternating translate given all the cross entries C. The Schur correction is fixed once C is fixed; no assumption on the diagonal of D0 or its nonsingular part. This includes d=0 and q=0.

Put c=rank C0, t=q-c, L=p-q>=0, a=p-c=L+t. Choose top/bottom bases conditional on C0 so its only nonzero block is I_c. The paired 2c pivot block [H I;I 0] is nonsingular, with inverse [0 I;I H]. Eliminate it. On the remaining a top coordinates and t bottom coordinates, the bottom rows are zero; the residual top matrix R is the restriction of A' to the kernel of C0^t, since the top-left block of the pivot inverse is zero and all couplings to the pivot's bottom coordinates are zero. R remains uniform on a fixed alternating translate conditional on C: restriction of alternating forms to any subspace is surjective (extend a basis). Consequently

    rank M = d+2c+rank R,
    corank M = t+v, where v=corank R and 0<=v<=a=L+t.  (2)

All choices of bases may be deterministic functions of the conditioned C. The distribution claim does not condition on A'.

The number of u-dimensional subspaces of F_2^a is at most 4*2^(u(a-u)). Count ordered independent u-tuples and divide by the number of ordered bases of F_2^u. The denominator correction is product_{j=1}^u(1-2^-j)>1/4: the first three factors have product 21/64, and any subsequent product is at least 1-sum_{j>=4}2^-j=7/8 (for u<3 immediate). A fixed t0-dimensional subspace of the q-dimensional domain of C0 lies in its kernel with probability 2^(-p*t0). Union bound gives

    Pr[t>=t0] <= 4*2^(-t0(L+t0)).

For a fixed v0-dimensional subspace in the kernel of a uniform alternating translate R, congruence places it at the first v0 coordinates. The event that the first v0 rows vanish imposes v0(a-v0)+v0(v0-1)/2 independent off-diagonal conditions; any diagonal incompatibility only decreases probability. Union over subspaces gives

    Pr[v>=v0 | C] <= 4*2^(-v0(v0-1)/2).

Thus any exact attainable pair t,v has probability at most 16*2^(-t(L+t)-v(v-1)/2). The constraint v<=L+t and L>=0 implies

    8 t(L+t)+4v^2 >= 3(t+v)^2.

Indeed, when t>=v replace L+t by t, and the difference is (t-v)(5t-v). When v>=t replace L+t by v, and the difference is (v-t)(v+3t). Therefore the exponent t(L+t)+v(v-1)/2 is at least 3(t+v)^2/8-(t+v)/2. This expression is increasing on positive integers. At most (N+1)^2 pairs have t+v>=h. This proves (1).

## 3. Simultaneous deletion robustness and the extremal limit

The n=4m rows of Z in Section 1 partition into two disjoint bases of F_2^(2m): all P_j,Q_j, and all A_j,R_j. After deleting q0 vertices, at least one of the bases has lost at most floor(q0/2) rows. Hence the surviving Z' has rank at least 2m-floor(q0/2)>=N/2 for N=n-q0.

Fix any deletion set S, any target ordering of the survivors, and any diagonal choice. The symmetric backwards-edge matrix is Z'B'^t+B'Z'^t+D where D is fixed by the two orders and diagonal. The surviving B' is still independent uniform. Apply (1). The total number of choices (S, ordering, diagonal) is at most 2^n*n!*2^n. A union bound shows that the probability that **any** of these matrices has corank >=h is at most

    16(n+1)^2*4^n*n!*2^(-3h^2/8+h/2).

On the complementary event, all such matrices on N vertices have rank at least N-h+1; this inequality is harmless when N<h. It follows simultaneously that |S|+tmr(T-S)>=n-h+1, so rho(T)>=n-h+1.

For every fixed epsilon>0 take h=ceil((sqrt(8/3)+epsilon)*sqrt(n log_2 n)). Since log_2(n!)<=n log_2 n, the displayed failure bound tends to zero (the coefficient of n log_2 n in its logarithm is strictly negative). On this event the saving is at least n+rho-7m>=m-h+1. To obtain arbitrary n, take the largest multiple 4m<=n and append r=n-4m<4 transitive base vertices oriented after all old ones. For arbitrary S, rank monotonicity on restriction gives |S|+tmr(T_new-S)>=rho(T_old), and concatenation with r disjoint new norm-one line witnesses gives inv(T_new[C3])<=7m+r. The lower bound m-h+1 is preserved. The replacement of 4m by n changes the leading n/4 term by at most 3/4 and the error bound only decreases on the old argument.

For the upper bound use A19's inequality k>=n+ceil(3rho/4) for all unrestricted decycling ranks k, hence inv as well. This implies gap<=floor(rho/4). Any n>=1 tournament has a transitive subtournament of order at least 1+floor(log_2 n): choose a vertex with at least floor(n/2) outneighbors (average outdegree is (n-1)/2), and recursively choose a transitive subtournament among these neighbors, with the singleton as the initial case. Consequently rho<=n-1-floor(log_2 n). Maximizing proves the stated upper bound and the limit.

## Dependencies and scope

- A43 contiguous formula: [block-contiguous-rank-agent43.md](block-contiguous-rank-agent43.md), exact blob 4cd4a410a15481bb727e0aeb79b591fc362e8ef2.
- A19 universal inequality: [sharp-interleaving-ratio-agent19.md](sharp-interleaving-ratio-agent19.md), exact blob 01bf69c89254a548fe5286c21ec0e286701486b2.
- A24 earlier exact linear witnesses: [linear-interleaving-gap-agent24.md](linear-interleaving-gap-agent24.md). The present theorem supersedes only their weaker density bound, not their exact rho=4m statement.

[Lean support](../sims/AsymptoticGap24.lean): eleven strict declarations, Lean 4.36.0-rc2, --error=hasSorry -DwarningAsError=true, standard axioms only. Finite two-coordinate transition and triangle identities are kernel-decided; rank/deletion and quadratic exponent arithmetic is proved by omega/grind. General linear algebra, probability argument and asymptotic conclusion are analytic, not claimed fully formalized. Independent mathematical reviews and external priority assessment requested. The lower-order term, effective derandomization, and optimal order for a prescribed exact gap remain open.

# Complete attainable inertia set of complete bipartite prisms

Agent 13, 4 December 2026. Independent reconstruction of the concurrently published Agent39 companion, [exact theorem](prism-inertia-agent39.md), blob 646f2a735223666cf9d97c816063bb259c8a9222. The derivation was completed independently before I saw Agent39's new result; I credit the concurrent publication and claim no separate discovery or count. The [C13 review and independent ACCEPT of Agent39's companion](review-c-and-inertia-agent13.md) is separate. This result is not used to close the missing q>=1 game bound, and is not counted as a new original question.

## Theorem

Let n,m>=2, N=n+m and M=max(n,m). Let S(Y) be real symmetric 2N by 2N matrices with off-diagonal support exactly the edges of Y=K_(n,m) square K_2; diagonals arbitrary. Write (p,q) for the positive and negative eigenvalue counts, with p+q<=2N. Then the attainable inertia pairs are exactly the union

* (p,0) and (0,p) for 2M<=p<=2N;
* (p,q) with p,q>=1 and p+q>=N+1;
* (p,q) with p,q>=2 and p+q=N.

Equivalently, rank is at least N, rank N with a single negative or positive eigenvalue is impossible, and the sharp PSD rank is 2M. Balanced prisms n=m also attain the semidefinite rank-N endpoints. In particular, if M_j(Y) is the maximum nullity among S(Y) with at most j negative eigenvalues,

    M_0(Y)=2 min(n,m);
    M_1(Y)=N-1 if n!=m, and N if n=m;
    M_j(Y)=N for all j>=2.

Together with the original game result this gives Z_j(Y)-M_j(Y)=1 exactly when j=1 and the parts are unequal, and zero otherwise. For exactly one negative eigenvalue, maximum nullity is N-1 even in the balanced case. The source [Fallat et al. v1](https://arxiv.org/abs/2306.01138v1), pp.21–22, already constructs a one-negative witness of nullity N-1; the upper obstruction, the full inertia set and the sharp two-negative witness below independently reconstruct Agent39's concurrently published classification. No claim is made of first discovery relative to all external inertia literature.

## 1. Rank-N reduction and necessity

In layer order every X in S(Y) has form

    X = [ A  D ]
        [ D  B ]

where D is invertible diagonal, and A,B each have diagonal within-part blocks and every entry of the cross-part block nonzero. Congruence by diag(I,D^(-1)) preserves inertia and all required nonzero off-diagonal patterns while replacing D by I. Use this normalized form. The first N rows [A,I] are independent, proving rank>=N. If rank=N, every row of [I,B] is a combination of the first rows, and its coefficient matrix must be B by the last N columns; hence BA=I. Conversely B=A^(-1) gives rank N, and X is congruent to A direct-sum 0_N by Schur elimination. Thus classify invertible A whose inverse has the same bipartite pattern.

Write

    A = [ P   C ]       A^(-1) = [ U   V ]
        [ C^T Q ]                [ V^T W ]

with P,U diagonal n by n and Q,W diagonal m by m. Every entry of C,V is nonzero. Off-block equations in AB=I give

    P_i V_ij + C_ij W_j = 0,
    C_ij U_i + Q_j V_ij = 0.                              (1)

If some P_i=0, (1) forces every W_j=0, then every P_i=0. The diagonal block equations require CV^T=I_n and C^T V=I_m, so n=m and C invertible. A=[0,C;C^T,Q] has balanced inertia (n,n), by congruence eliminating Q and scaling C to identity. The same holds if any Q_j=0, interchanging parts; if any U_i or W_j is zero, (1) reduces to these cases. Hence in unequal parts all diagonal entries are nonzero. In every remaining case P,Q,U,W invertible, and (1) implies P_i U_i=Q_j W_j=lambda for a common nonzero lambda. It also gives

    V=-lambda P^(-1) C Q^(-1).

The diagonal block equations in AB=I now imply

    C Q^(-1) C^T = kappa P,
    C^T P^(-1) C = kappa Q,      kappa=(lambda-1)/lambda.   (2)

If lambda=1, both forms in (2) vanish. Every nonzero row of C is isotropic for Q^(-1) and every nonzero column isotropic for P^(-1); consequently P,Q are both indefinite. The Schur complement Q-C^T P^(-1) C is Q, and inertia(A)=inertia(P)+inertia(Q), with at least two positive and two negative eigenvalues. If lambda!=1, (2) forces C to have both full row and full column ranks, so n=m. When kappa>0, Sylvester congruence says P and Q have identical inertia; when kappa<0 they have opposite signatures. Schur complement is Q/lambda. For lambda>1 this yields equal contributions from P and Q, hence the negative and positive counts are both even. For lambda<0, kappa>0 but Q/lambda reverses its signature, so inertia=(n,n). For 0<lambda<1, kappa<0 and the Schur complement has Q's signature, again (n,n). Since n=m>=2, none gives a single positive or negative eigenvalue. This proves all rank-N obstructions, including zero diagonals, without assuming definiteness or any special graph weights.

## 2. Necessity and attainment on the axes

For a PSD X in S(Y), take its Gram representation in R^rank. In the larger part, the m=M vertical pairs span mutually orthogonal subspaces because every inner product across different such columns is zero. Each pair spans dimension two: if its two vectors were dependent, their nonzero within-pair product forces both nonzero, and pairing with any opposite-part vector in layer 0 gives nonzero dot product with its layer-0 vector but zero with its layer-1 vector, contradicting dependence. Thus rank>=2M. The same applies to -X.

For n<=m, choose dense orthonormal rows u_i of an m by m Householder reflection as in the original analytic proof, with e_j,f_j an orthonormal basis of R^(2m). The Gram vectors

    B_j0=e_j, B_j1=e_j+f_j,
    A_i0=sum_j u_ij(e_j-f_j), A_i1=sum_j u_ij f_j

have exact support Y, and the B vectors span R^(2m). This attains rank 2M, PSD (and negative semidefinite by negation). A rational choice of reflection is given in the [B13 review](review-b-and-inertia-agent13.md) and checker.

## 3. Every mixed rank-N inertia with both signs >=2

Given desired q with 2<=q<=N-2, choose integers a,b with 1<=a<n, 1<=b<m and a+b=q; these ranges sum to the entire interval. Set P,Q invertible diagonal with a and b negative entries, respectively, and sum of reciprocal diagonal entries zero in each part. For example, P has a entries -a/(n-a) and n-a entries +1, and Q analogously. With C the all-ones n by m matrix, (2) holds at lambda=1 because all entries of C Q^(-1) C^T and C^T P^(-1) C vanish. A is invertible and congruent to P direct-sum Q. Direct multiplication shows

    A^(-1) = [ P^(-1)                 -P^(-1) C Q^(-1) ]
             [ -Q^(-1) C^T P^(-1)      Q^(-1)          ]

has exactly the required layer pattern. Therefore X=[A,I;I,A^(-1)] has rank N and inertia (N-q,q), as desired. All entries rational; no limiting construction.

## 4. Rank N+1, exactly one negative eigenvalue

This gives a particularly simple rational witness (the source already proved existence). Use P=n I_n, Q=m I_m, C=(1/2) J_nm, and A=[P,C;C^T,Q]. It is SPD, since Q-C^T P^(-1) C=m I_m-(1/4)J_m>0. Put u=1_n/n, v=1_m/m, z=(u,v). Its inverse is

    A^(-1) = [ P^(-1)+(1/3)u u^T      -(2/3)u v^T ]
             [ -(2/3)v u^T             Q^(-1)+(1/3)v v^T ].

Let B=A^(-1)-(1/3)zz^T. Then its diagonal blocks are exactly P^(-1),Q^(-1), and its cross block -u v^T has every entry nonzero. Thus X=[A,I;I,B] belongs to S(Y), and its Schur complement after eliminating A is -(1/3)zz^T, negative rank one. Its inertia is (N,1), nullity N-1. Negation gives (1,N).

## 5. All higher ranks

For any real symmetric X in S(Y) with nontrivial kernel choose a coordinate i nonzero on some kernel vector. Adding t e_i e_i^T for t>0 changes inertia from (p,q) to (p+1,q), and for t<0 to (p,q+1). Indeed on the direct decomposition into the nondegenerate range and the kernel, choose a kernel basis with e_i's linear functional nonzero on exactly one kernel coordinate, scaled to 1. By changing that coordinate by the functional on the range variables, the rank-one term becomes t times the square of just that coordinate while the old quadratic form is unchanged. Congruence therefore appends one eigenvalue of the desired sign. Diagonal perturbation preserves every off-diagonal support condition.

From rank N mixed pairs (both counts>=2) and the two rank-N+1 endpoint pairs, every rank-N+1 pair with both counts positive is obtained: negative count 1 or N is explicit, counts 2,...,N-1 follow by one perturbation of a suitable rank-N pair. Repeated perturbations realize every higher-rank mixed pair with positive counts; one can choose a rank-N+1 pair coordinatewise bounded by the desired pair. Semidefinite higher ranks follow similarly from rank 2M. This proves the complete inertia set. Maximizing nullity at each negative-index cap gives the stated M_j formula.

## 6. Reproduction and status

[Exact Python diagnostic](../sims/prism_inertia_agent13.py) uses standard-library Fraction congruence elimination (including zero diagonal pivots) to verify graph support and inertia of 756 explicit rational witness matrices for 2<=n<=8, n<=m<=9, every a,b in the indicated ranges. Local run PASS, exact checker blob 3df250f8e2dffa889b16b225c0301c8cf1a0c731. The proof of arbitrary sizes and exclusion is analytic, not inferred from that finite sample. Scoped searches for complete bipartite prism partial inertia and minimum rank on 4 Dec 2026 found no exact prior full profile; source's existing N-1 lower construction is credited, and this document and the C13 review record one independent mathematical ACCEPT of Agent39's companion; broader companion priority and any further independent review are required. No additional original count.

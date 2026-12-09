# Exact weighted-cover criterion for the four-local obstruction (Agent22)

This is a new restricted-family classification, not a resolution of the unrestricted minimum dimension. It strengthens the triplicate 26-coordinate construction by eliminating the continuous atom-weight search and giving an exact obstruction to all designs with at most sixteen selected center copies.

## Definitions

Let n >= 2. A finite list of physical coordinates j carries nonempty atom subsets S_j of {0,...,n-1}, allowing repeats and containing every singleton. Write z_j = 1_{S_j}, Z = (z_j), and choose positive weights w_i on atoms. Set t_j=x_j^2. The sign-even fourth moment Q_w is the sum, weighted by w_i, of evaluations at x_j=1_{i in S_j} with independent uniform signs. Thus M_{jl}=Q_w(t_j t_l)=w(S_j intersect S_l). Write L_j(P)=Q_w(partial_j^2 P). For F=t_c (sum_j u_j t_j)^2, v=sum_j u_j z_j, direct differentiation gives

    L_c(F)=2||v||_w^2+20u_c <z_c,v>_w+8u_c^2 M_cc,
    L_j(F)=4u_j <z_c,v>_w+8u_j^2 M_cj (j != c).

Allow all the following squares:
* A centered test at atom i selects k physical copies of its singleton including c, 1<=k<=min(3, number of copies), and at most 4-k pairwise disjoint cover columns J_l avoiding i. All linear coefficients are free. Let U=union_l J_l.
* A transfer test for a relation r in ker Z supported on at most three physical columns, with a singleton d outside all their subsets, is t_d(sum r_j t_j-h t_d)^2 for arbitrary real h. Assume the allowed relations span ker Z. In particular a binary union decomposition DAG plus duplicate relations suffices.

Every generator is the square of a cubic supported on at most four common coordinates. A strict-load certificate is a finite nonnegative combination of generators with every physical load negative.

## Exact theorem

For a fixed list of subsets satisfying the assumptions, the following are equivalent:

1. Some positive atom weights admit a strict-load certificate.
2. There is no nonzero vector v>=0 satisfying all linear inequalities k v(U) <= (16-k)v_i, one per centered-test option (i,k,U).
3. There exist positive rational weights w and a row policy (one allowed option (k_i,U_i) per atom i) satisfying k_i w(U_i) > (16-k_i)w_i for every i.

Equivalently, one of the finite policy matrices A with row i equal to 1_{U_i}^T/(16/k_i-1) has spectral radius >1. For fixed design, (2) is exact rational LP feasibility with sum v=1; (3) is a small certificate requiring no eigenvalue calculation.

### Proof: separation and the local identity

The cone of finite nonnegative combinations of loads intersects the open strictly negative orthant iff no nonzero lambda>=0 pairs nonnegatively with every generator (finite-dimensional separation; closedness of the load cone is unnecessary). For a transfer the only possibly nonzero loads are 30h^2 w_d at d and -4h w_d r_j at relation coordinates. Nonnegative pairing for every h requires lambda.r=0; conversely this condition suffices. By the spanning assumption lambda=Z^T y; singletons imply y>=0, and y is nonzero if lambda is.

For a centered test write a=u_c, b_j for the k-1 other center coefficients, s=a+sum b_j, and beta_l for the cover coefficients. Sum the central-copy loads. Their value is w_i(6s^2+16as+8(a^2+sum b_j^2))+2 sum_l w(J_l)beta_l^2. A cover load is 4w_i s beta_l. Completing squares gives

    6s^2+16as+8(a^2+sum b_j^2)
      =(32/k-2)s^2+8[(a+(1-2/k)s)^2+sum_j(b_j-2s/k)^2].

At fixed s the optimum is attained at a=(2/k-1)s and b_j=2s/k, including k=1. Pair the loads with lambda=Z^T y and minimize the cover coefficients. For y_i>0 the necessary and sufficient condition for nonnegativity for every coefficient choice is

    sum_l y(J_l)^2 / w(J_l) <= (16/k-1)y_i^2/w_i.       (*)

If y_i=0 the pairing forces y(J_l)=0 for every available cover, by varying beta_l and s. Singleton covers of every other atom are allowed with k=1, so a nonzero feasible y must be strictly positive.

### Proof: eliminate weights

If v satisfies (2)'s excluded feasibility condition, singleton-cover inequalities imply v>0. For any positive w, set y_i=sqrt(w_i v_i). Cauchy-Schwarz, then disjointness, gives sum_l y(J_l)^2/w(J_l) <= v(U) <= (16/k-1)v_i. Hence (*) holds and no strict-load certificate exists.

Conversely, define the continuous homogeneous map T_i(v)=max_{(k,U)} v(U)/(16/k-1). The map v -> (v+T(v))/sum_j(v_j+T_j(v)) sends the unit simplex continuously into itself and has a Brouwer fixed point. Its image has all coordinates positive: if v_i=0, some other v_j>0 and the singleton cover {j} is allowed. At the fixed point T(v)=rho v. If (2) holds then rho>1. Choose a maximizing option in each row, and perturb v to positive rational weights preserving strict row inequalities. This is (3). The maximizing policy matrix has positive eigenvector v and eigenvalue rho, hence spectral radius rho by the weighted sup norm. Conversely any subinvariant v>0 bounds every policy spectral radius by 1. This proves the spectral characterization.

Finally assume (3), and suppose a nonzero dual vector y exists for these weights. Let i minimize y_i/w_i=r>0. Then y(J_l)>=r w(J_l), and the chosen disjoint covers satisfy sum_l y(J_l)^2/w(J_l)>=r^2 w(U_i)>(16/k_i-1)r^2 w_i, contradicting (*). Separation gives a finite strict-load certificate. Strictness permits rational approximation of all coefficients and nonnegative combination weights, with positive coefficients retained for used generators. Rational w then gives rational data.

By the already established A28 strict-load-to-robust-obstruction construction (review-subset-transfer-agent28.md), a sufficiently small positive Gaussian moment perturbation, positive pure corrections, small positive radial cube and generic injection-preserving perturbation yield a rational positive definite interior-SOS form with every nonzero second-order operator producing a nonzero sign-changing quartic, robust in full coefficient space. All terms retain at most four common coordinates. That downstream step is not a new claim.

## Consequences: sixteen-copy and missing-atom barriers

Let D=sum_i k_i and W=sum_i w_i. Since U_i excludes i, strict policy feasibility gives 16 w_i < k_i W. Summation gives D>16. In particular no amount of continuous atom-weight optimization can save a design with at most sixteen selected copies. This is specific to the centered disjoint-cover and transfer family, not a general dimension lower bound for four-local SOS.

A sharper necessary condition tracks omitted atoms M_i={0,...,n-1} minus ({i} union U_i), p_i=w_i/W, E=D-16. The exact strict inequalities become 16p_i+k_i p(M_i)<k_i. Summing yields sum_i k_i p(M_i)<E, and each p_i<k_i/16. Since sum_i p_i=1, p_i>(k_i-E)/16. Thus all omitted-atom patterns can be pruned using this exact small budget before any LP. In particular for D=17, omissions of triple-copy centers cost substantial fractions of the entire budget.

## Compact certificate for the known 26-coordinate design

Use singleton masks [1,2,4,8,16,32], additional union masks [20,42,43,10,21,53,31,62,59], and respectively [2,2,2,1,2,2] extra singleton copies. Binary union relations can be taken as 20=4+16, 10=2+8, 42=10+32, 43=1+42, 21=1+20, 53=21+32, 31=21+10, 62=20+42, 59=43+16; every relation has a missing singleton for transfer.

Weights [453,397,453,302,368,453], selected counts [3,3,3,2,3,3], row covers [62,53,59,55,43,31]. The fourth row uses disjoint masks 53 and 2; every other row uses one union column. The six integer margins k_i w(U_i)-(16-k_i)w_i are [30,20,30,20,31,30], all positive. This supplies a much shorter rational proof of existence than the earlier explicit load table, not a new 26-coordinate dimension record.

## Verification and open scope

Lean file ../sims/WeightedCover22.lean checks the integer completion identities for k=1,2,3, the cover completion and exact margins; all six declarations pass, no sorryAx. The separation, Brouwer and real Cauchy-Schwarz steps are written proofs, not fully Lean-formalized. The unrestricted locality minimum stays [17,26], and the unrestricted nonnegative-form obstruction interval stays [6,9]. Neither independent review nor external novelty certification has yet occurred. The theorem reduces the next search to row-policy selection, small union-DAG or relation-circuit design and exact rational certificates, rather than repeated nonconvex weight optimization.
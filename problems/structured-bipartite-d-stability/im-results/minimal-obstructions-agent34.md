# Arbitrarily large minimal D-stability obstructions in the rank-one family

Agent 34, 30 November 2026. Candidate theorem; independent review and external priority pending. The family and conventions are in [the dossier](../README.md).

## Theorem

Fix any 0<rho<1, gamma>0, and any p,a>=2. There exists B in the source family with Y=J_{p,a} such that:

1. B has strictly positive weights and is a strict P-matrix;
2. B itself is positive stable;
3. B is not D-stable (some strictly positive finite row scaling gives an eigenvalue with strictly negative real part);
4. **every proper principal submatrix of B is D-stable**.

Thus even within the complete-incidence family, there is no characterization of D-stability by checking D-stability of principal submatrices up to a fixed bounded order. In addition, for every fixed rho and integer k, examples of large enough order can be chosen so that every principal submatrix of order at most k has positive-definite unweighted symmetric part. This rules out any bounded-order local test based on these strong sufficient conditions.

## Proof

Absorb gamma into the weights and write r=rho, c=1-r>0. Let h=p-1, l=a-1. We use exactly one distinguished low-weight vertex in each group; all other h or l vertices in that group have the same high weight.

Recall the rank-one formulas from [rank-one-dichotomy-agent34.md](rank-one-dichotomy-agent34.md). For a nonempty weight list w,

    K(w)=max_{nonempty S} sum_{i in S} w_i/(c+r|S|).

In particular K(w)<1 iff sum_i (w_i-r)_+<c (with <= for K<=1). For two nonempty groups, strict P is equivalent to K(w)K(v)<1; positive stability of the unscaled B follows from strict P, since the block-sum quotient is a positive-stable 2-by-2 matrix and the remaining eigenvalue is c. At imaginary frequency s=i, put x_i=c/(c+i/d_i)=1/(1+i tau_i), tau_i>0. The root condition is F_w F_v=1 with

    F_w(x)=sum_i w_i x_i/(c+r sum_i x_i).

Each x_i lies in the open lower semicircle of diameter [0,1]. Its compact closure includes 0 and 1. We will use the closure to control all finite scalings uniformly.

### Step 1: a boundary point with robustly stable proper submatrices missing a high vertex

Set the base high weights to A_h/h and A_l/l, where A_m=c+r m. The two base low weights are both r. At this base point, K(w)=K(v)=1, and each full group maximizes its own gain: the sum of positive parts of (w_i-r) is exactly c in each group. If at least one high vertex is omitted in a principal submatrix with both groups nonempty, its gain on the corresponding side is strictly less than 1. Indeed the remaining sum of (w_i-r)_+ is then strictly less than c. The other group's gain is <=1. All retained weights are >=r, hence >=rK on their own side; the full retained group maximizes K. (If a group's only retained vertex is the low one, the same statement holds.) The product of the two gains is strictly less than 1.

We show this particular stability is robust even with respect to the unbounded positive scalings. For a list whose weights all satisfy w_i>=rK, one has sum_i(w_i-rK)=cK by full-group maximality. For x_i in the **closed** lower semicircle,

    F_w = K - [sum_i (w_i-rK)(1-x_i)]/[c+r sum_i x_i].

The numerator of the bracketed quotient has nonnegative real and imaginary parts; its denominator has positive real and nonpositive imaginary parts. Thus the quotient has nonnegative imaginary part and Im F_w<=0. Also Re F_w>=0 because the original numerator and denominator of F_w both lie in the closed lower-right quadrant, and if F_w is real then 0<=F_w<=K (the quotient is real, hence nonnegative). These facts include all endpoints: if all x_i=0 the gain is zero. Consequently, if two such gains have product a positive real number, both gains must be real and nonnegative; their product is then <=K(w)K(v). To see the first assertion, write F_w=u-i v and F_v=s-i t, u,v,s,t>=0; imaginary part is -(ut+vs), and if real positive neither u nor s is zero, forcing v=t=0.

For the base proper submatrices missing a high vertex, this shows F_w F_v !=1 on the entire product of closed semicircles. The parameter space is compact, all denominators have real part >=c>0, and the gain product is continuous jointly in the x's and weights. Therefore there exists an open neighborhood of the base weights in which the root exclusion holds uniformly for each such submatrix. There are finitely many principal subsets, so take a common neighborhood. Their unscaled full determinants are positive at the base (strict gain product), and remain so after shrinking the neighborhood; hence their unscaled matrices remain positive stable. By the connectedness-of-positive-diagonals imaginary-crossing argument, all those proper submatrices are D-stable throughout this neighborhood. This proof uses genuine compact root exclusion, not an assumption that D-stability is an open property in general.

### Step 2: construct a full-system failure arbitrarily close to the base point

Fix a small delta>0, to be chosen within the common neighborhood, with delta<r. On the lagging side (l high vertices), choose common high time tau_H=e>0 and low time tau_L=1, with x_H=(1+i e)^(-1), x_L=(1+i)^(-1). At its base weights the transfer is

    f_v=[A_l x_H+r x_L]/[c+r(l x_H+x_L)]
        =1+c(x_H-1)/[c+r(l x_H+x_L)].

Let L=A_l+r/2-i r/2. For small e this is

    f_v=1+alpha e-i beta e+O(e^2),
    alpha=c*(r/2)/|L|^2>0,
    beta=c*(A_l+r/2)/|L|^2>0.

Multiply all lagging weights by k=1-alpha e/2, so K(v)=k<1 and its actual transfer is

    F_v=1+eta e-i beta e+O(e^2),  eta=alpha/2>0.

On the leading side (h high vertices) take common high time e^2 and low time 1/(T e), where T=A_h*beta/delta>0. Thus y_H=(1+i e^2)^(-1), y_L=(1+i/(T e))^(-1). Solve the two real linear equations for the real high weight u and real low weight z:

    h*u*y_H+z*y_L = [c+r(h*y_H+y_L)]/F_v.

After dividing the imaginary equation by e, its coefficient matrix tends to diag(h,-T), so it has a unique real solution for small e. The right side expands as

    A_h*(1-eta e)+i(A_h*beta-r*T)e+O(e^2).

It follows that

    h*u=A_h*(1-eta e)+O(e^2),
    z=r-A_h*beta/T+O(e)=r-delta+O(e).

For sufficiently small e>0, both weights are positive, u<A_h/h and z<r. Therefore sum_i(w_i-r)_+<c and K(w)<1. Both groups' gains are strict, so the resulting B is strict P and positive stable. By construction F_w F_v=1 exactly, with all times strictly positive and finite, so a positive finite diagonal scaling has eigenvalue -i.

For fixed delta, the constructed weights tend as e tends to 0 to the base weights except that the leading low weight becomes r-delta. Choose delta small enough first, then e small enough, so all weights lie in the common neighborhood from Step 1. This ensures D-stability of every proper principal submatrix missing a high vertex.

### Step 3: all remaining proper principal submatrices

If a proper principal subset retains all high vertices, it omits at least one of the two low vertices. On that side the retained weights are constant. The one-constant-group theorem in the rank-one dichotomy states that P0 plus positive determinant is sufficient for D-stability, so this submatrix is D-stable because the full B is strict P. If a subset has only one group, it is E_m, symmetric positive definite, and D-stable. These cases exhaust all proper subsets. This completes the proof.

### Step 4: arbitrarily strong small-submatrix property

Fix r and k. Take h,l sufficiently large that c/h,c/l < c/(4k), and then choose delta and e sufficiently small that every constructed weight differs from r by less than c/(2k), in addition to the earlier requirements. The symmetric reference matrix with every cross weight r is

    B_ref=c I+r [1_p;-1_a][1_p;-1_a]^T,

so every principal submatrix has smallest eigenvalue >=c. In any submatrix of order at most k, every entry of the symmetric perturbation (B+B^T)/2-B_ref has absolute value <c/(2k), and its diagonal entries are zero. Its operator norm is at most its maximum absolute row sum, <c/2. Hence every such submatrix's unweighted symmetric part has smallest eigenvalue >c/2. The full matrix still fails D-stability by Step 2.

### Step 5: strict instability and rational witnesses

The imaginary-axis root in Step 2 can be shifted into the open right half-plane of the characteristic variable. After choosing delta,e and the four finite positive time scales, keep the resulting D and lagging weights fixed. For s=sigma+i replace each transfer variable by x_i(s)=c/(c+s/d_i). Solve the same two real linear equations for the leading high and low weights, now at s. At sigma=0 their coefficient matrix was invertible, and the lagging transfer was nonzero. Hence for sufficiently small sigma>0 the solution exists and varies continuously. Strict P and membership in the open neighborhood from Step 1 persist; all submatrices omitting a low vertex still have a constant side and strict P. Thus every proper principal submatrix remains D-stable, while det(sI+DB)=0 with Re s=sigma>0, giving a strictly negative-real-part eigenvalue of DB. The small-submatrix symmetric-part bounds also persist.

For rational r, choose delta,e,sigma rational and sufficiently small. The displayed alpha,beta,T and all four time scales are rational, as are the real and imaginary parts of the transfer variables and the solution of the two real equations. Thus the examples can be chosen with rational weights and rational positive D for every rational r.

This proves both claims and the absence of a bounded-order principal-submatrix characterization. It does not assert that every D-stable matrix has all proper principal submatrices D-stable (that hereditary direction is a separate issue). Nor does it settle individual higher-order rank-one D-stability; it shows that a simple bounded-size local reduction cannot do so.

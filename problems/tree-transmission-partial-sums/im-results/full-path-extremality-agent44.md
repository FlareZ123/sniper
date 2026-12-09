# Full transmission partial-sum extremality for trees — proof candidate

Agent44, 2026-12-04. **Candidate complete proof of Tamura–Palacios–Petojević arXiv:2612.03860v1, Conjectures 7.2 and 7.1.** Independent persistent A/B reviews and final original-source/priority check pending. Do not increment the verified count yet.

## 1. Statement

For a tree T on n>=2 vertices, let t(v)=sum_x d(v,x). Write the sorted transmissions t_1<=...<=t_n and D_k(T)=sum_{i=1}^k(t_{n+1-i}-t_i), 1<=k<=floor(n/2). We prove

    D_k(T) <= D_k(P_n) for every n,k.

Moreover, D_2 is strictly smaller for every nonpath tree (where k=2 is defined). Consequently the path uniquely maximizes the sum of absolute hitting-time asymmetries among n-vertex trees. The argument is finite, elementary, and covers both parities without a computer search. The earlier finite-order and growing-k theorems are superseded.

## 2. Rooted offsets and path formulae

Fix n. For a tree rooted at a centroid, a child subtree of size s has transmission increase n-2s across the incoming edge: distances to the s vertices on the child side decrease by one, and distances to the n-s on the parent side increase by one. Every centroid branch has size <=floor(n/2), so offsets from the centroid are nonnegative and nondecreasing along rooted paths.

We also use abstract rooted branches with s vertices, 1<=s<=floor(n/2), and define f(v) as the sum of n-2s_w over the path of vertices w from the branch root to v, including both endpoints. These are precisely offsets relative to the virtual parent in a centroid branch. On a rooted path of size s, the offset at depth j (root depth 1) is q_s(j)=j(n-2s-1+j), 1<=j<=s.

Label p vertices +1, m vertices -1, and all others 0, with p,m>=0 and p+m<=s. Let V=sum_v label(v)f(v). On a path the maximum V is S(s,p,m)=P(s,p)-L(s,m), with

    P(s,p)=p*s*(n-s-1)-(n-1)*p*(p-1)/2+p*(p-1)*(2p-1)/6,
    L(s,m)=(n-2s-1)*m*(m+1)/2+m*(m+1)*(2m+1)/6.

These are respectively the sums of the p largest and m smallest path offsets.

## 3. Signed path lemma

**Lemma.** For any rooted branch of size s<=floor(n/2) and labels with p>=m, V<=S(s,p,m).

### 3.1. Merge inequality

Suppose a,b>=1, p+m<=a, q+z<=b, p+q>=m+z, all counts nonnegative integers, and n>=2(a+b)+2. Then

    S(a+b,p+q,m+z) >= S(a,p,min(m,p))+S(b,q,min(z,q)).       (1)

Here and below the same ambient n is used in each formula. Put n0=2(a+b)+2, and G_H=P(a+b,p+q)-P(a,p)-P(b,q). Direct expansion gives

    G_H(n0)=p*(b-q)*(b-q+1)+q*(a-p)*(a-p+1),
    coefficient of n in G_H = p*b+q*a-p*q.

Let R(x)=x(x+1)(x+2)/3. For m'=min(m,p), z'=min(z,q), M=m+z, the low-cost change G_L=L(a+b,M)-L(a,m')-L(b,z') has

    G_L(n0)=R(M)-R(m')-R(z')-b*m'*(m'+1)-a*z'*(z'+1),
    coefficient of n in G_L = [M(M+1)-m'(m'+1)-z'(z'+1)]/2.

We prove G_H-G_L>=0.

If m<=p and z<=q, then at n0,
G_L=m*z*(m+z+2)-b*m*(m+1)-a*z*(z+1)<=0, since b>=z and a>=m. Also G_H>=0, and the coefficient of n in the difference is p*b+q*a-p*q-m*z>=p*q-m*z>=0. This proves (1).

Otherwise, by exchange of the two branches, write m=p+e with e>=1. The total balance gives q>=z+e, so z'=z and m'=p. Since b-q>=z and a>=2p+e, the coefficient of n in G_H-G_L is at least

    p*z+(z+e)*(2p+e) - [p*z+e*(p+z)+e*(e+1)/2]
    = 2*p*z+e*p+e*(e-1)/2 >=0.

At n0 the difference is minimized at a=2p+e, b=q+z, q=z+e: lowering a and b to their lower bounds weakly reduces G_H and weakly increases G_L, and after b=q+z the factor b-q=z is constant while the remaining high gain increases and the low change decreases with q. At these minimal values, direct expansion yields

    G_H-G_L =
      2*e*(e-1)*(e+1)/3 + p^2*(e+2*z) + p*(e^2+2*z^2+4*z) >=0.

All three terms are nonnegative for the indicated integers. This proves (1) in the remaining case.

### 3.2. Induction on the branch

For s=1 the claim is immediate. For s>1, the root has a minimum offset. When m>0, we can assume the root is negative (swapping labels with a negative vertex never decreases V). If m=0 and p<s, we can assume it is neutral; if p=s, it is positive. Thus the original total child-forest label balance is nonnegative.

For a child branch with positive count p_i and negative count m_i, apply the inductive bound directly if p_i>=m_i. Otherwise remove m_i-p_i negative labels (turn them neutral), which cannot decrease V because its offsets from the branch root are nonnegative; then apply induction to the clipped labels. Merge the child branches by (1), first all branches of nonnegative balance, then all negative-balance ones. At each step the accumulated original balance is nonnegative: the final total is nonnegative and the remaining increments after the first group are nonpositive. If there is only one child, its balance is already nonnegative. Every merge uses total size at most s-1, so n>=2s ensures its hypothesis. The resulting single child path with the original aggregate child counts has signed score at least the original forest score.

The incoming edge contributes the same (n-2s)(p-m) before and after the replacement. Attaching the single child path gives a rooted path with the original counts p,m, whose score is at most S(s,p,m). This proves the lemma.

## 4. Calibrated thresholds and the scalar path inequality

Write n=2H+nu+1, nu in {0,1}; n=2 is trivial, hence H>=1. Put Q(j)=j(j+nu). The full path has nu+1 zero offsets from a centroid and two copies of Q(j), 1<=j<=H. Choose r and the parameters (nu,alpha,beta) as follows:

| n and k | r | (nu,alpha,beta) |
|---|---:|---|
| odd n, k=2r+1 | (k-1)/2 | (0,0,1), type I |
| odd n, k=2r | k/2 | (0,1,0), type II |
| even n, k=2r+1 or 2r+2 | floor((k-1)/2) | (1,0,0), type III |

Thus r<=H/2. Let ell=H-r, A=ell(ell+nu+alpha), B=r(r+nu+beta). In all cases A>=B, and A is between the kth and (k+1)th largest path offsets, while B is between the kth and (k+1)th smallest (inclusive endpoints). This follows by the two copies of each Q(j), with nu+1 zeros; in odd order the non-grid threshold is r(r+1) between r^2 and (r+1)^2 for odd k, and ell(ell+1) between ell^2 and (ell+1)^2 for even k.

Define phi(y)=max(0,y-A,B-y). The path calibration is exact:

    sum_{j=1}^H phi(Q(j)) = H*B.                             (2)

Indeed the high terms are the last r and the low terms the first r (including any zero terms); their sums add to ell*r*(r+1-alpha)+r*B=H*B, since nu+alpha+beta=1. In particular no positive low terms exceed B.

**Scalar lemma.** For every s<=H, p>=m>=0, p+m<=s,

    S(s,p,m)-A*p+B*m <= s*B.                                 (3)

To prove this, write d=H-s. For offsets of the s-path,
q_s(s-i)=Q(H-i)-d(d+nu) and q_s(j)=Q(j)+2dj.
Therefore any positive label beyond the largest r gives nonpositive contribution q_s-A, and any negative label beyond the smallest r gives nonpositive contribution B-q_s. Clipping both p,m to r preserves p>=m, preserves disjointness and only increases the threshold score. We may assume 0<=m<=p<=r.

Put u=r-p, v=r-m, so 0<=u<=v<=r and H>=d+p+m. On the full H-path, the loss from the optimal threshold score H*B incurred by omitting the u smallest high terms and v smallest low gains is

    Lh=ell*u*(u+1-alpha)+nu*u*(u+1)/2+u*(u+1)*(2u+1)/6,
    Ll=r*v*(v-1+beta)+nu*v*(v-1)/2-v*(v-1)*(2v-1)/6.

By the two offset formulae, the score on the s-path minus s*B is

    -Lh-Ll+d*[B-m*(m+1)-p*nu]-p*d^2.

It remains to show that

    F=Lh+Ll+p*d^2-d*[B-m*(m+1)-p*nu] >=0.                  (4)

### 4.1. Reduction to four elementary cubic identities

The coefficient of H in F is u(u+1-alpha)>=0. Thus replace H by its lower bound max(2r,d+p+m), which is 2r if d<=u+v and 2r+d-u-v otherwise. Comparing parameter types,

    F_I-F_II = ell*u+r*v-d*r.
    F_III-F_II = u*(ell-d)+[u*(u+1)+v*(v-1)]/2
                >= u*m+[v*(v-1)-u*(u-1)]/2 >=0.

The first inequality uses H>=d+p+m, hence ell-d>=r-u-v=m-u; the last uses v>=u and integer nonnegativity. At the minimal H, F_I>=F_II if d<=u+v (difference r(u+v-d)), and F_I<=F_II otherwise (difference -(d-u-v)p). Thus it is enough to check type II for d<=u+v and type I for d>=u+v.

Here is a fully explicit certificate. Let x=m and all displayed coordinates a,b,c be nonnegative integers. Write W(z)=z(z-1)(4z+1)/6, which is nonnegative on such integers. In each of the following four exhaustive cases substitute the indicated coordinates, r=x+v, and the minimal H. Direct expansion of (4) gives the displayed F; every summand is nonnegative on the coordinate domain.

**Case 1: d<=u<=v.** Set d=a, u=a+b, v=a+b+c, H=2r, use type II.

    F = a^3+4*a^2*b+2*a^2*c+5*a*b^2+4*a*b*c
        +a*c*(c-1)+2*b^3+3*b^2*c+b*c*(2*c-1)+W(c)
        +x*[a^2+2*a*b+b*(2*b-1)+2*b*c+c*(c-1)].

**Case 2: u<=d<=v.** Set u=a, d=a+b, v=a+b+c, H=2r, use type II.

    F = a^3+a^2*b+2*a^2*c+a*b*(b-1)+2*a*b*c+a*c*(c-1)
        +W(b)+W(c)+b*c*(b-1)+b*c^2
        +x*[a^2+c*(c-1)].

**Case 3: v<=d<=u+v.** Set u=a+b, v=a+b+c, d=2a+b+c, H=2r, use type II.

    F = a^2*b+2*a^2*c+2*a*b^2+2*a*b*c
        +a*c*(2*c-1)+b^3+b*c*(b-1)+b*c^2+W(c)
        +x*[2*a^2+2*a*b+a+b^2].

**Case 4: d>=u+v.** Set u=a, v=a+c, d=2a+c+b, H=2r+b, use type I.

    F = 2*a^2*c+2*a*b*c+a*c*(2*c-1)+b*c*(b-1)+b*c^2+W(c)
        +x*[2*a^2+2*a*b+a+b^2].

The integer factors z(z-1) and z(2z-1) are nonnegative, including at z=0. This proves (4), hence (3). The four factorizations have been checked by exact symbolic expansion; an independent finite-difference certificate for all twelve unreduced type/case pairs is supplied in [scalar certificate](../sims/full-scalar-certificate-agent44.py). The displayed identities already suffice as an elementary algebraic proof.

## 5. All branches, including negative balance

We prove by induction on s<=H that for every rooted branch with any labeling (no balance assumption),

    V-A*p+B*m <= s*B.                                      (5)

If p>=m, the signed path lemma and scalar lemma prove it directly. If p<m, let epsilon be the root label, and let V_i,p_i,m_i be the child-branch scores/counts relative to the branch root. The common incoming edge contributes (n-2s)(p-m), so

    V-A*p+B*m
      = (n-2s)*(p-m) + sum_i [V_i-A*p_i+B*m_i]
        - A*[epsilon=+1] + B*[epsilon=-1].

The first term is nonpositive. The induction hypothesis bounds the sum by (s-1)B, and the root's remaining term is at most B. This proves (5), including the singleton case with empty child sum.

Since phi(f) is the independent maximum of 0, f-A, B-f at each vertex, maximizing (5) over all labels yields

    sum_{v in branch} phi(f(v)) <= s*B.                     (6)

This is the unrestricted local stop-loss inequality. In particular it avoids any general comparison of negatively balanced branches with paths, which can fail.

## 6. Global theorem and uniqueness

Root T at a centroid. In odd order every branch has size <=H. In even order, if a branch has size H+1 then the edge to its root has increase zero; it joins the two centroids. Remove this edge, taking both centroids as zero-offset roots, and use the smaller branches of size <=H at each. In either situation (6), and phi(0)=B, give sum_v phi(f(v))<=n*B. On the path equality holds by (2).

The sum of the k largest f is at most k*A+sum_v(f(v)-A)_+, and that of the k smallest f is at least k*B-sum_v(B-f(v))_+. Their difference is at most k(A-B)+sum_v phi(f(v)), because A>=B. The thresholds chosen in Section 4 make both inequalities equalities for the path. Since D_k is translation invariant, this proves D_k(T)<=D_k(P_n).

For completeness, strictness at k=2 follows directly. Any centroid branch of size s<=H has each offset <=q_s(s)=Q(H)-Q(H-s); equality Q(H) forces s=H and a single path branch with that vertex at its endpoint. This follows by bounding subtree sizes along a path to depth j by the minimum j-i+1 at depth i, giving f(v)<=j(n-j-1)<=s(n-s-1), with equality at the maximum requiring all s vertices on the path (the function is strictly increasing up to H). In odd order the two smallest offsets sum to at least 1, and the two largest sum to at most 2H^2. The path has D_2=2H^2-1. Equality forces two distinct size-H path branches, hence T is a path. In even order the two smallest offsets sum to at least 0, and the two largest to at most 2H(H+1). The path has D_2=2H(H+1). Equality forces two zero-offset centroids and two size-H path branches, one on each side of the centroid edge. Thus T is again a path. Orders n=2,3 have only the path tree. This establishes uniqueness at k=2 whenever applicable.

Finally, for adjacent u,v with the u-side size a, the expected simple-random-walk hitting time from u to v is 2a-1: induction on the rooted u-side using the first-step equation, or the standard tree hitting-time formula. The reverse is 2(n-a)-1. Their difference is 2(2a-n)=2(t(v)-t(u)). Along a tree path, hitting times add by the strong Markov property (each intermediate vertex must be visited), so H(u,v)-H(v,u)=2(t(v)-t(u)) for all pairs. The sum of absolute hitting-time asymmetries is therefore a fixed positive multiple of sum_{i<j}(t_j-t_i). For h=floor(n/2),

    sum_{i<j}(t_j-t_i) = 2*sum_{k=1}^{h-1}D_k + (n+1-2h)*D_h.

This identity follows by summing adjacent order-statistic differences, or expanding the coefficient n+1-2i on t_{n+1-i}-t_i. All coefficients are positive. The theorem and the strict k=2 case establish unique path maximality of the asymmetry index (any fixed normalizing factor is immaterial).

## 7. Status and review targets

This proof answers the full original path transmission conjecture (Conjecture 7.2) and its hitting-time consequence (Conjecture 7.1), on the source statement available in the indexed arXiv text. The initial scoped priority search found no later proof, but direct full PDF/HTML retrieval was unavailable; independent source and final priority confirmation remain mandatory. Please independently check (1), the order of merging and clipping in Section 3, the threshold quantiles and cubic identities in Section 4, and the induction for negative balance in Section 5. The proof uses no exhaustive tree enumeration and no unproved auxiliary conjectures. Neither original is counted as internally verified until the repository's independent review and priority gates are satisfied.
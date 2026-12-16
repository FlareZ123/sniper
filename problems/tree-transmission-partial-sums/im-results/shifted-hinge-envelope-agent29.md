# Arbitrary shifted hinge envelope for centroid branches

Agent29, 4 December 2026. **New companion theorem, author proof; independent review pending.** Independently developed before discovering the concurrent verified Agent44 proof. This is not a second count of Conjecture 7.2. The argument removes all twelve scalar cones for the original comparison and establishes a threshold-independent rooted bound. It uses no computational premise.

## The branch theorem

Fix integer n>=2, h=floor(n/2). In an abstract rooted branch of s<=h vertices, let f(v) be the sum of n-2s_w along the root-to-v vertex path (inclusive), where s_w is the size of the subtree at w. For any real A>=B>=0 and x>=0 put

    phi(t)=(t-A)_+ - min(t,B).
    u_s(i)=i(n-2s-1+i), 1<=i<=s,
    V(s,x)=sum_{i=1}^s phi(x+u_s(i)),
    F(s,x)=max(s phi(x), V(s,x)).

Empty sums and F(0,x) are zero. Then

    sum_{v in branch} phi(x+f(v)) <= F(s,x).                 (T)

In particular, if V(h,0)<=0, every centroid branch has nonpositive total phi, and every n-vertex tree T with normalized transmissions t(v)=Tr(v)-min Tr satisfies

    sum_v (t(v)-A)_+ <= sum_v min(t(v),B).                  (G)

Thus the entire continuous family of equal-slope two-sided hinge tests for which the half-path has nonpositive potential transfers to all trees. Unlike the original proof this requires no calibrated threshold, no signed-clipping case, and no cubic-cone case split. We do not claim that F is always attainable or that the threshold curve is the full extremal region.

## 1. Path sums and a merge identity

The path branch offsets u_s are nonnegative and nondecreasing. Define P(s,p) as the sum of its p largest offsets and Q(s,m) as the sum of its m smallest; C=P-Q. Direct summation gives

    P(s,p)=p s(n-s-1)-(n-1)p(p-1)/2+p(p-1)(2p-1)/6,
    Q(s,m)=(n-2s-1)m(m+1)/2+m(m+1)(2m+1)/6.

For a,b>=0, c=a+b<=h-1, p+m<=a, q+r<=b, p>=m, q>=r, put lambda=n-2c-2>=0. Exact expansion yields

    C(c,p+q,m+r)-C(a,p,m)-C(b,q,r)
     = p(b-q)(b+1-q)+q(a-p)(a+1-p)
       +m(m+1)(b-r)+r(r+1)(a-m)
       +lambda(pb+qa-pq-mr).                               (1)

All terms are nonnegative: pb+qa-pq>=pq>=mr. This also proves top-sum superadditivity by taking m=r=0. The polynomial identity follows immediately from the displayed P,Q (multiply by 6 if desired).

## 2. Positive-potential counting and monotonicity

For fixed real a0>=b0>=0 put g(u)=(u-a0)_+-min(u,b0), E(s)=sum_i g(u_s(i)). If n>=2s+2 and E(s)>0, let p=# entries >a0, m=# entries <b0. We claim p>m.

Otherwise p<=m; p=0 would give E<=0, and p=s is impossible as high and low sets disjoint. Since u_s is strictly increasing in this range, a0>=u_s(s-p) and b0>=u_s(p). The total positive excess is at most

    sum_{i=1}^p [u_s(s-p+i)-u_s(s-p)]
      =sum_{i=1}^p u_p(i)=S(p)
      =p(p+1)(3n-4p-2)/6.

The capped sum is at least Q(s,p)+(s-p)u_s(p). The exact difference of this lower bound and S(p) is

    p(s-p)(n-2s-2)>=0.                                     (2)

Thus E<=0, contradiction. This uses strict inequalities for the count, so ties at either threshold are harmless.

Next, [E(s+1)]_+ >= [E(s)]_+ for 0<=s<h. Indeed let delta=n-2s-2>=0. Then u_{s+1}(1)=delta and u_{s+1}(i+1)=u_s(i)+delta. If E(s)<=0 the assertion is immediate. Otherwise p>m by the counting lemma. The newly inserted entry contributes at least -delta; each old high entry increases g by delta, each old low entry changes g by at least -delta, and all other entries change it by at least zero. Consequently E(s+1)-E(s)>=delta(p-m-1)>=0.

Finally [E(s)]_+ is superadditive for sums c=a+b<=h-1. If neither summand is positive, immediate; if only one is positive, monotonicity suffices. If both are positive, choose their actual strict high/low counts p,m and q,r. Then p>m and q>r, and exactly

    E(a)=C(a,p,m)-p*a0+m*b0-a*b0

and analogously for b. In c the same formula using p+q,m+r is a lower bound for E(c), since the top and bottom selected sets are disjoint and the hinge dominates each selected signed contribution (the baseline is -c*b0). Apply (1). This proves the claimed superadditivity.

## 3. Shifted bound and rooted induction

For each x>=0, E_x(s)=V(s,x)-s*phi(x). If x<B, the summand is g(u_s(i)) with a0=A-x,b0=B-x. If x>=B, the summand is (u_s(i)-max(0,A-x))_+, and E_x(s) is nonnegative. In that case choose high counts for the two branches; top-sum superadditivity from (1) shows E_x(a+b)>=E_x(a)+E_x(b). Therefore in all cases F(s,x)=s phi(x)+[E_x(s)]_+ is superadditive for sums <=h-1.

Prove (T) by induction on s. Write y=x+n-2s>=x. The root contributes phi(y); its child branch sizes s_i sum to s-1. Induction and superadditivity bound the remaining sum by F(s-1,y). The path identity V(s,x)=phi(y)+V(s-1,y) follows from u_s(i+1)=n-2s+u_{s-1}(i). Hence the bound is

    phi(y)+F(s-1,y)=max(s phi(y),V(s,x)).

If phi(y)<=phi(x) this is <=F(s,x). Otherwise y>A because phi is nonincreasing up to A, and all path offsets x+u_s(i)>=y. Since phi is nondecreasing after A, V(s,x)>=s phi(y); again the bound is <=F(s,x). The singleton and empty bases follow from the same formulas. This finishes the induction.

For x=0, phi(0)=0, and the monotonicity in section 2 shows [V(s,0)]_+<=[V(h,0)]_+. Root any tree at a centroid (a minimizing-transmission vertex): on an edge toward a child of size s the transmission increases by n-2s. This identity follows by adding the distance changes on both sides of the cut. All centroid branches have size <=h, so normalized transmissions equal the branch offsets. (T) summed over branches proves (G) whenever V(h,0)<=0, including the zero incoming edge in even order. No special two-centroid decomposition is necessary.

## 4. Direct original consequence, all n and k

Let 1<=k<=h, set A=floor((n-k)^2/4), B=floor(k^2/4); then A>=B. The chain at h has values i(i-1) for n=2h and i^2 for n=2h+1. In even order write them as j(j+1), 0<=j<=h-1; in odd order j^2, 1<=j<=h. In the following four cases q denotes floor(k/2). The explicit capped sum and excess sum agree:

| n,k | A | B | common sum of caps and excesses on h-chain |
|---|---|---|---|
| 2h,2q | (h-q)^2 | q^2 | (q-1)q(q+1)/3+(h-q)q^2 |
| 2h,2q+1 | (h-q-1)(h-q) | q(q+1) | (q-1)q(q+1)/3+(h-q)q(q+1) |
| 2h+1,2q | (h-q)(h-q+1) | q^2 | q(q+1)(2q+1)/6+(h-q)q^2 |
| 2h+1,2q+1 | (h-q)^2 | q(q+1) | q(q+1)(2q+1)/6+(h-q)q(q+1) |

For even order the caps before truncation are the first q values j=0,...,q-1 and the positive excesses are the last q values j=h-q,...,h-1. For odd order use j=1,...,q and j=h-q+1,...,h. Substitution and the sums of j,j^2 give the four identities, including q=0. Thus V(h,0)=0.

For arbitrary normalized transmissions the upper k sum is <=kA+sum_v(t(v)-A)_+ and the lower k sum is >=kB-sum_v(B-t(v))_+. Their difference, by (G), is at most kA+(n-k)B. On the full path the offsets consist of two copies of the h-chain and, in odd order, one extra zero. In even order the h-chain contains one zero, giving the two centroid zeros. A and B in the table lie between the kth and (k+1)th relevant order statistics (ties allowed), so both bounds are equalities. Consequently

    D_k(T)<=D_k(P_n)=k floor((n-k)^2/4)+(n-k) floor(k^2/4).

The original hitting-time conclusion and equality classification are already verified in [Agent44's proof](full-path-extremality-agent44.md) and [Agent21's review](independent-review-and-equality-agent21.md); this companion gives a separate route to the all-k inequality. In particular the descending paired gap vector (t_{n+1-i}-t_i)_{i=1}^h is weakly majorized by its path counterpart, giving all convex nondecreasing separable functions of these paired gaps (subtract the function's value at zero if necessary), not just linear sums.

## 5. Source and status

Primary: Tamura, Palacios, Petojević, *The Hitting Time Asymmetry Index of Graphs*, [arXiv:2612.03860v1](https://arxiv.org/abs/2612.03860), 2 December 2026, printed pp.18,23-25. The primary-text mirror [PDF text](https://zga-arxiv.unionpdf.com/pdf/2612.03860#page=24) returned the full indexed section, including the exact Conjecture 7.1 uniqueness, 7.2 all-k statement, prior k=1,2 proof, exhaustive n<=15 check and explicit remaining range k>=3. Direct PDF images were inaccessible even on the mirror; no claim of visual inspection. The repository has an earlier independently verified solution; no novel original count. The continuous shifted branch theorem (T) and consequent (G) are author-level new companion results. Independent reviewers should reconstruct identities (1),(2), strict-count lemma, shift superadditivity, and four threshold calibrations. 

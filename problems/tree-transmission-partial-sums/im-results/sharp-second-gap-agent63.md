# Sharp second-extremal transmission partial sums for all trees

Agent63, 2026-12-04, issue #3316. Author-level complete companion proof (independent review pending), not an additional original-problem count. The large-order proof is analytic; the finite remainder is certified by an exact integer dynamic program.

## Theorem

For n>=4 and 2<=k<=floor(n/2), let r=floor(k/2) and put

    C = r*r                 (n odd, k even),
        r*(r+2)             (n odd, k odd),
        r*(r+1)             (n even).

Then D_k(P_n)-max_{T nonpath} D_k(T) equals C for k=2, and min(C,n-6) for k>=3. For n>=61, all nonpath maximizers have exactly three arms: if C<n-6, the central-leaf spiders listed below; if C>n-6, the endpoint fork (1,1,n-3); and if equal, the union. For k=2 the central-leaf list applies at every n>=4, with repeated descriptions identified. The central-leaf lists (unordered positive arm lengths) are:
* odd n=2H+1, k even: (1,H-1,H);
* odd n=2H+1, k odd: (1,H-1,H), (1,H-2,H+1) when H>=3;
* even n=2H+2: (1,H,H), (1,H-1,H+1) when H>=2.

The sharp upper witnesses, including the small-order exceptions, follow from [the exact one-leaf insertion theorem](diameter-n-minus-2-gap-agent63.md). We establish the global lower bound and large-order equality here.

## 1. Quantitative local deficit

Use the verified [Agent44 proof](full-path-extremality-agent44.md), exact blob 88135323ef8be777599c81cb83deb9c017317411, Sections 2–5. Write n=2H+nu+1, nu in {0,1}, Q(j)=j(j+nu). Split the two centroids if there are two; let z be the number of centroid roots (1 or 2), with zero offsets. All remaining branches have size s<=H and strictly positive edge increments n-2s. Choose +1 labels at the k largest offsets and -1 at the k smallest, the rest zero, all disjoint. Since offsets strictly increase down every branch, labels are monotone along a root path in the order -1,0,+1. For k>=3 all centroid roots are negative.

Use Agent44's calibrated thresholds, denoting that proof's r by rho:

    type I:  n odd, k=2rho+1,     (nu,alpha,beta)=(0,0,1);
    type II: n odd, k=2rho,       (nu,alpha,beta)=(0,1,0);
    type III:n even, k=2rho+1 or 2rho+2, (nu,alpha,beta)=(1,0,0).
    ell=H-rho, A=ell*(ell+nu+alpha), B=rho*(rho+nu+beta).

Here H>=2rho, B>=2. For a branch with p positive and m negative labels and signed score V relative to its virtual parent define

    delta=s*B - (V-A*p+B*m).

Every delta is nonnegative by the local stop-loss inequality (Agent44 (5)); the total gap g=D_k(P_n)-D_k(T) is exactly the sum of branch deltas, since D_k(P_n)=k(A-B)+nB and each centroid contributes zero deficit. When p<m the root is negative and

    delta=(n-2s)*(m-p)+sum_child delta_child.             (1)

Expand all negatively balanced branches recursively, stopping at balanced branches. All positive labels are in the resulting disjoint balanced terminal components. Every expanded cost and every terminal deficit is nonnegative.

Lemma 1. In a balanced component with p>0, size s=H-d,

    delta >= (max(d-1,0))^2/4.                            (2)

Indeed Agent44's signed path bound V<=S(s,p,m) applies. Clip counts to rho as in its scalar proof; p stays positive and clipping only decreases the path deficit. Write u=rho-p, v=rho-m, x=m after clipping. In the four nonnegative cubic cones of Section 4.1, at the minimal H and type used there, the following summands alone suffice (all omitted terms nonnegative). W(t)=t(t-1)(4t+1)/6 >= max(t-1,0)^2 for integer t>=0.

* Cone 1, d=a: F>=a^3>=a^2.
* Cone 2, d=a+b: F>=a^3+W(b)>=a^2+max(b-1,0)^2.
* Cones 3,4, d=2a+b+c, p=x+c>0: F>=2a^2+b^2+max(c-1,0)^2. In cone 3 the b^3 term gives b^2. In cone 4, if c>=1, the b*c*(b+c-1) term gives b^2, and if c=0 then x>=1 supplies b^2. The 2a^2 term comes from 2a^2*c or 2x*a^2.

Cauchy-Schwarz, with weights 2,1,1 in the last cases, proves (2). The reduction to these cones is a lower bound, so the estimate also holds for actual H and type. Before clipping, the excess-positive cost additionally obeys

    delta >= sum_{i=rho}^{p-1} (A-Q(H-i))                 (3)

if p>rho: the actual s-path high offsets are Q(H-i)-Q(d), and both the clipped scalar deficit and omitted-negative costs are nonnegative.

## 2. Two-component concentration

Assume H>=30 and g<=n-6. Three positive terminal components would have sizes summing to at most 2H+nu. Their d-values sum to at least H-nu. By (2) their deficits sum to at least (H-nu-3)^2/12>n-6 (for H=30 and both nu, and increasing difference thereafter). Likewise any two positive components whose sizes sum to at most H would cost at least (H-2)^2/8>n-6. Thus at most two positive components exist, and two cannot belong to the same centroid branch, or to the same half when z=2.

There cannot be just one, holding all k positives. With ell=H-rho>=H/2, in type I k=3 the i=rho+1 term of (3) is 2H-3>n-6; for rho>=2 the i=rho+1,rho+2 terms total 6ell-5>n-6. In type II k>=4 the i=rho,rho+1 terms total 4ell-1>n-6. In type III k=3 the i=rho+1 term is 2H-2>n-6; otherwise the i=rho+1,rho+2 terms total 6ell-2>n-6. Hence exactly two positive balanced terminal components exist. Also in every type, any p>=rho+3 costs at least 6ell-5 (odd) or 6ell-2 (even), strictly exceeding n-6. Consequently each positive component has p<=rho+2.

## 3. Quantitative signed compression: clipping and forks

For a balanced branch, its deficiency S(s,p,m)-V is nonnegative and at most delta. In Agent44 Section 3.2 the induction writes this deficiency as the sum of nonnegative child deficiencies, clipping costs, merge gains, and any final path-label improvement. The root is already a minimum label for the chosen monotone labeling. We use its exact merge formulas to sharpen two possibilities.

First, a negative-heavy child of size a with p positives and m=p+e negatives (e>=1) must be clipped, removing e negative labels, costing at least e(n-2a). When it is merged with the already accumulated balanced child forest (represented as a path of size b, q positives, z' negatives), q>=z'+e. Write a=2p+e+x, x>=0, lambda=n-2(a+b)-2>=1. The proof of (1) in Agent44 gives a constant gain at n0=2(a+b)+2 of at least

    2e(e-1)(e+1)/3+p^2(e+2z')+p(e^2+2z'^2+4z') >= p^2+p.

Increasing a from 2p+e to 2p+e+x increases this bound by at least 2x, using q(a-p)(a-p+1) and the nonnegative a*z'(z'+1) in the exact constant gain. The slope in n is at least 2pz'+ep+e(e-1)/2>=p. Thus G>=p^2+2p+2x. The clip plus merge cost minus (n-6) is at least

    G+e(2b+2+lambda)-(2a+2b+lambda-4)
    >=G-2a+2e+4 >= p^2-2p+4>=3.

This is impossible under g<=n-6. It applies at every actual descendant of a balanced terminal component: if a first clipping occurs, its positive cost is included in the original deficiency; before that first clip no labels have been removed or rearranged. Thus every child within a balanced component is balanced.

Second, if a node has two positive-bearing children of sizes a=p+x, b=q+y with positive counts p,q>=1 and negative counts m<=p,z'<=q, we can merge these first. Here x>=m, y>=z', lambda=n-2(a+b)-2>=1. The exact gain is

    G=p*y*(y+1)+q*x*(x+1)
      +m*(m+1)*(b-z')+z'*(z'+1)*(a-m)
      +lambda*(p*q+p*y+q*x-m*z').                     (4)

All summands nonnegative. Put P=p+q, S0=x+y, L=p*q+p*y+q*x-m*z'>=pq. If lambda>=2, the constant part is >=2S0, and pq-1>=P-2. Therefore

    G >= 2S0+lambda*L >= lambda+2(a+b-2)=n-6.

Equality requires L=pq (since lambda>0), hence x=y=0: indeed py and qx each >=mz', and if mz'>0 then py+qx-mz'>0; if mz'=0, equality forces x=y=0. For lambda>2 equality further forces L=1 and p=q=1. For lambda=2 equality would give P=a+b=H-1 (even n); but P<=rho+2<=H/2+2, impossible for H>=30. In the remaining lambda=1 case n odd, a+b=H-1. Thus S0>=H-1-(rho+2)>=ceil(H/2)-3>=12, and S0>=P-5. We have L>=pq+max(x,y), because py>=y, qx>=x and each >=mz'. Subtracting n-6 from (4) gives

    G-(n-6) >= x(x-1)+y(y-1)+max(x,y)-(P-2)
            >= S0(S0-1)/2-(P-2)>0,

using P-2<=S0+3 and S0>=12.

So every two-positive-child merge costs at least n-6, with equality only if both children are single positive leaves. If g<n-6 no such merge exists. Even at g=n-6, if a two-positive split occurs, the entire deficit budget is consumed by that one merge; all other losses vanish. Formula (1) then precludes any expanded negative-heavy branch. No extra centroid branch with p=0 can occur (if balanced it has delta=sB>0). The two balanced centroid branches thus each have size H, with z=nu+1; a unique centroid in even order cannot fit all vertices. Inside each branch a merge of a positive-bearing child and a neutral nonempty child also has strictly positive gain by (4) (q=0,z'=0,y=b>=1, p>0). Thus apart from the one fork no off-chain children are possible. One branch is a path, the other a rooted chain ending in two sibling leaves. The resulting tree is exactly the endpoint fork (1,1,n-3). Its gap is n-6 by the diameter theorem.

## 4. Two-chain representation in the remaining case

Suppose no positive-bearing split occurs. The two positive components in distinct centroid branches each have one chain containing all their positives, which form a terminal segment (all descendants of a positive vertex must be positive). Ancestors up to the centroid extend the chain; at a negatively balanced expanded node there is just one child containing positives, since the two components cannot share a centroid branch. Within balanced components every offshoot is balanced and has no positives, hence no negatives. Outside them any offshoot without positives but with at least one negative label would have deficit

    delta=(s-m)*B+sum_negative f(v) >= (n-2s)+2(s-1)=n-2,

provided n-2s>=2: all s contributions are at least 2, and a negative one at least n-2s. The only possible exception n odd, s=H is impossible for such a disjoint offshoot, since the two positive terminal components would then have total size <=H, already excluded. Such an offshoot's total deficit contributes to the nonnegative decomposition (1), contradicting g<=n-6. Consequently all negatives lie on the two chains and the centroid roots. The remaining vertices are neutral.

Let the two chain lengths be L_i, D_i=H-L_i. For each off-chain vertex belonging to the centroid branch of chain i, record the depth a>=1 of its attachment (the last chain vertex on the route from the centroid). Add enough dummy zeros so the multiset M_i has exactly D_i elements: the entire branch has size <=H. Set A_i=sum_{a in M_i} a. The subtree-size identity gives the offset at depth j:

    f_i(j)=Q(j)+2 sum_{a in M_i} max(j-a,0).              (5)

All attachments precede the terminal positive segment, so at j=L_i-h for h=0,...,p_i-1,

    f_i(L_i-h)=Q(H-h)-Q(D_i)-2A_i.

The negative prefix, of length m_i, has sum

    sum_{j=1}^{m_i} Q(j)
       +sum_{a in M_i} max(m_i-a,0)*(max(m_i-a,0)+1).

Here p1+p2=k, both p_i>=1, m1+m2=k-z. Compare with the path: it has two complete Q-chains and z_P=nu+1 zero roots. Define Ctop(p)=sum_{h=0}^{p-1} h(n-1-h), Low(m)=sum_{j=1}^m Q(j). Both have nondecreasing first differences on the relevant domain. Thus the gap is the sum of (i) top imbalance Ctop(p1)+Ctop(p2)-minimum at the balanced split of k; (ii) bottom imbalance Low(m1)+Low(m2)-minimum at the balanced split of k-z_P; (iii) nonnegative defect costs

    sum_i p_i*(Q(D_i)+2A_i)
       +sum_i sum_{a in M_i} max(m_i-a,0)*(max(m_i-a,0)+1).

If z<z_P, necessarily n even, z=1; the extra negative chain label increases the balanced minimum in (ii) by Q(r), r=floor(k/2). Hence g>=Q(r)=C. Equality forces D1=D2=0, so exactly two size-H path chains with one remaining singleton attached to the unique centroid: (1,H,H).

Otherwise z=z_P. Since T is nonpath, some D_i>=1. Select one a in M_i, let p=p_i,m=m_i. Put r=floor(k/2), eps=k-2r, K=k-z, R=floor(K/2), eta=K-2R. The top and bottom imbalances are symmetric under exchanging their counts, so replacing p by min(p,k-p)=r-x and m by min(m,K-m)=R-y can only decrease the selected defect terms and leaves their respective imbalances unchanged. Exact expansion of the cubic sums gives top imbalance (n-k)x(x+eps), bottom imbalance k*y*(y+eta). To see this, the second derivatives of Ctop and Low are n-2p and 2m+nu+1, respectively; evaluating the sum of the two cubic polynomials at counts symmetric around their mean gives these identities.

Since Q(D_i)>=Q(1)=nu+1, retain just the selected defect to obtain

    g >= (n-k)x(x+eps)+k*y*(y+eta)
         +(r-x)*(nu+1+2a)+max(R-y-a,0)*(max(R-y-a,0)+1).

If a>R-y reduce it to R-y, which only lowers the positive term. Now c=nu+1+2a<=nu+1+2R<=k and n-k>=k, so the top imbalance covers c*x. The reduction of the negative penalty when R becomes R-y saves at most 2R*y<=k*y, covered by the bottom imbalance. Consequently

    g >= r*(nu+1+2a)+(R-a)*(R-a+1)
       = C+a*(a-1)  (odd n, odd k),
         C+a*(a+1)  (otherwise)
       >= C.

Combining the two-chain and fork alternatives yields g>=min(C,n-6) for H>=30. Equality in the two-chain case forces g=C, exactly one D_i=1 and the other 0 (else unused positive defect cost or Q(D_i)>Q(1) is strict). If the selected a was reduced, that also strictly lowers the term since p>0. Hence a=0, or a=0 or 1 for odd/odd; these are the central-leaf spiders in the statement, by (5) or by counting the lengths before and after the single attachment. Conversely the diameter theorem gives their gaps when C<=n-6: the uncorrected one-leaf formula gives C, and no insertion correction can drop below the proved bound. This proves the claimed equality list for H>=30.

For k=2 the original strictness proof also gives the exact quantitative lower bound: any offset is <=Q(H), with equality only at the end of a full size-H path branch. In odd order the second minimum is >=1 and, for a nonpath, at most one top offset reaches Q(H), so the gap >=1. In even order all offsets are even: either a unique centroid gives second minimum >=2, or two centroids and at most one maximum give top loss >=2. Equality forces the full size-H paths and a size-(H-1) path where appropriate (maximal offset Q(H)-Q(1)), with the remaining singleton as in the list. A second largest offset in the same full path cannot attain Q(H)-Q(1) for H>=2 since Q(H)-Q(H-1)>Q(1). The order-4 star is immediate.

## 5. Exact finite remainder

[Integer C++17 certificate](../sims/second_gap_dp_agent63.cpp). For fixed n, h=floor(n/2), root at one centroid (zero edge permitted in even order). A rooted branch of size s<=h has offset score V from its virtual parent, for counts p,m. Define P(s,p,m) as the exact path score using q_s(j)=j(n-2s-1+j), N(s,p,m) as the maximum over branches with some vertex having >=2 children, and F=max(P,N). Infeasible states are negative infinity.

For forests of total size s, G2 is exactly two path branches; GB is at least three branches or contains a nonpath rooted branch; GC=max(G2,GB) is the class that creates a nonpath rooted branch when attached to a new root. Thus

    N(s,p,m)=(n-2s)*(p-m)
       +max(GC(s-1,p-1,m), GC(s-1,p,m-1), GC(s-1,p,m)).

Initialize GB from a single N. For every split a+b=s with a<=h, a,b>=1 and every compatible split of p,m, update G2 with P(a)+P(b), GB with N(a)+P(b) (when b<=h), and GB with F(a)+GC(b). These cases exhaust all forests: a pair with a nonpath branch can place that branch first; three or more branches leave a child forest of at least two. Scores add exactly. This is acyclic in increasing s, since children and split parts are strictly smaller. A nonpath tree rooted at a centroid has child forest of class GB; conversely every GB forest of size n-1 with all components <=h gives such a tree. The best nonpath D_k equals

    max(GB(n-1,k-1,k), GB(n-1,k,k-1), GB(n-1,k,k)),

according to the root's label, since maximizing over disjoint signed sets is exactly the top-minus-bottom statistic. No graph enumeration, floating-point argument or heuristic pruning occurs. All integer scores fit signed 64-bit bounds easily for n<=60.

Replay: g++ -std=c++17 -O3 -Wall -Wextra -pedantic second_gap_dp_agent63.cpp -o /tmp/gap63 && /tmp/gap63 4 60. PASS all 841 cases, n=4..60, 2<=k<=floor(n/2). Every computed maximum agrees exactly with the theorem. This covers H<30. The analytic proof handles H>=30, and the witness theorem gives matching lower examples throughout.

## Status

This establishes the unrestricted sharp second-extremal value, using a finite certificate for n<=60 and analytic proof thereafter, and classifies all maximizers in the analytic range. The finite equality classification for k>=3 is now supplied in [the exact equality supplement](second-gap-equality-agent63.md), which excludes all nonspider ties and lists four small exceptional pairs. Independent mathematical and computational review pending. Original path extremality was already verified and counted; this companion adds no original count.

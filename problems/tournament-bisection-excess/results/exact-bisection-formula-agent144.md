# Exact eventual odd-order tournament bisection formula

Agent 144, 2026-12-14. New author-level theorem and independent review of Agent 80's complete candidate for Kawarabayashi–Picasarri-Arrieta–Zu, *Maximum cuts of tournaments*, arXiv:2612.18070v1, Problem 6.

## Statement

For a tournament T on n vertices let B(T) be the maximum, over balanced bipartitions (X,Y), of min(e(X,Y),e(Y,X)), and B(n) the minimum of B(T) over n-vertex tournaments. For odd n=2k+1 define

F(n) = min { (p+q-2)/2 + |n-pq|/2 : p,q positive odd integers }.

**Theorem.** For all sufficiently large odd n,

    B(n) = (k^2+F(n))/2.

In particular, writing f(n)=n^2/8-n/4+sqrt(n)/2,

    B(n)-f(n) = (F(n)-sqrt(n))/2+1/8.

This is an exact arithmetic characterization, not merely an order-of-growth lower bound. The threshold is absolute but not optimized or numerically specified. It implies the original Problem 6 and the quantitative positive-proportion Omega(n^(1/6)) theorem. The suggested Omega(n^(1/4)) limsup refinement is not proved.

## 1. Degree-sum reduction

Write a_x=d^+(x)-k, so sum a_x=0. For a k-set X the total number of crossing arcs is k(k+1), and the difference of the two directional crossing counts is 2 sum_X a_x (subtract the k(k-1)/2 internal arcs from the sum of its outdegrees). Put D=2 min_{|X|=k}|sum_X a_x| and L=k-D. Then

    B(T) = (k^2+L)/2.

The gap |sum_X a_x|>=D/2 also holds for every (k+1)-set, by complementation.

## 2. Attainment of the arithmetic cost

Fix p=2s+1,q=2v+1 with s,v>=1 and r=(n-pq)/2 satisfying |r|<=s. Then k=2sv+s+v+r. Construct a tournament on disjoint sets U (size p) and M (size 2lambda), where lambda=k-s=pv+r>0. On U use the cyclic regular tournament of size p. On M use a cyclic regular tournament of size 2lambda+1 with one vertex deleted; precisely lambda vertices have internal outdegree lambda, the others lambda-1. Let epsilon_j consist of |r| entries equal to sign(r) and the remaining p-|r| entries zero; its sum is r. Partition the lambda high-internal-degree M vertices into sets of sizes v+epsilon_j (nonnegative, total pv+r=lambda). Direct exactly the arcs from the j-th U vertex to its assigned set from U to M, all remaining interband arcs from M to U.

Thus the U degrees are s+v+epsilon_j and every M degree is lambda+p-1=k+s. A k-set containing u vertices of U, whose selected epsilon sum is E, has degree-deviation sum

    P(u,E)=ks-u(k-v)+E,   min(r,0)<=E<=max(r,0).

Here k-v=2sv+s+r>0. For u<=s, P>=sv+min(r,0), since P(s,E)=sv+E. For u>=s+1, P<=-s(v+1)-r+max(r,0)=-s(v+1)-min(r,0)<=-(sv+min(r,0)). The bound sv+min(r,0)>=0 is attained by choosing u=s: if r>=0 choose only zero-epsilon vertices (at least p-r>=s), and if r<0 choose all negative-epsilon vertices and fill to s. The remaining k-s=lambda selected vertices can be chosen arbitrarily in M. Hence D=2(sv+min(r,0)) and L=s+v+|r| exactly.

For large n, take m=ceil(sqrt(n)) and a nonnegative integer z of parity opposite m at distance at most 1 from sqrt(m^2-n). Then p=m-z and q=m+z are positive odd, |n-pq|=O(n^(1/4)), and (p+q-2)/2=m-1. Thus F(n)<=sqrt(n)+O(n^(1/4)). The minimum exists since bounded cost bounds p+q. For any minimizing pair, first |r|<=F(n)=O(sqrt(n)), so pq=n+O(sqrt(n)) and sqrt(pq)=sqrt(n)+O(1). Since (p+q)/2>=sqrt(pq), this improves |r| to O(n^(1/4)). Also p+q=2sqrt(n)+O(n^(1/4)), and (p-q)^2=(p+q)^2-4pq=O(n^(3/4)), so p,q~sqrt(n). Consequently s,v>=1 and |r|<=s for all sufficiently large n. Applying the explicit construction to the minimizer proves min_T L<=F(n).

## 3. Three narrow degree bands

Choose a minimizing tournament T. By Section 2, L<=sqrt(n)+O(n^(1/4)); hence D=k-L>0 for large n. Choose a (k+1)-set X with deviation sum -D/2, reversing every arc if needed, and put Y=V(T) minus X. If X' is removed from X and Y' inserted from Y with |X'|-|Y'| in {0,1}, the change is

    Delta=sum_{Y'}d_y-sum_{X'}d_x+k(|X'|-|Y'|).

The gap forbids 0<Delta<D. Removing a vertex x in X of negative deviation (there is one since the sum is negative) gives k-d_x>=D. Thus D<=k and L>=0.

Put R=L+1=O(sqrt(k)). Partition the vertices into U: d<=R; W: d>=2k-R; V: the remaining middle vertices. The extreme sizes are at most 2R+1, by summing internal outdegrees in U and internal indegrees in W. Both X,Y meet V for large k. Removing any x in X shows d_x<=L or d_x>=k. Let x1 have the largest d_x<=L in X. For every y in Y intersect V, swapping x1 and y gives d_y>=d_x1+D. Every x in X intersect V has d_x>=k, and if d_y>d_x, the swap gives d_y>=k+D>2k-R, impossible. Hence all middle Y degrees are at most all middle X degrees. Let x2 be the largest-degree middle X vertex, y2 the smallest-degree middle Y vertex. Remove x1,x2 and add y2. Delta<=0 would imply d_y2<=d_x1+d_x2-k<d_x1+k-R<d_x1+D, impossible. Therefore Delta>=D, so d_x2-d_y2<=L-d_x1<R. The middle width is less than R; its mean deviation is O(R), since the extremes contain O(R) vertices of absolute deviation at most k and the total deviation sum is zero. Consequently the three bands have deviations -k+O(R), O(R), k+O(R), respectively.

Every within-band swap and every exchange of one U plus one W against two V changes a cut's deviation sum by O(R)<D. At fixed size k or k+1 such operations preserve its sign, since all absolute sums are at least D/2. All estimates here and below are uniform over minimizing tournaments.

## 4. Parity and medians

Pair vertices within each band. If V has odd size and U,W even, choose one vertex from each pair, omitting the lone V vertex. Opposite choices have average deviation -a_M/2=O(R) for the omitted vertex M. If all three bands are odd, choose one per pair plus the lone V vertex, omitting the lone U,W vertices; the opposite average is (a_M-a_U-a_W)/2=O(R). In both cases choices are k-sets, connected by within-band flips and hence of one sign, contradicting the gap. Thus V is even and precisely one extreme band is odd. Reverse all arcs if necessary so U is odd, and write

    |U|=2s+1, |W|=2h, |V|=2c, c=k-s-h.

Here s,h=O(sqrt(k)), c=k-O(sqrt(k)). Choose medians alpha of U degrees, beta of V deviations (upper median), and 2k-gamma of W degrees (upper median; set gamma=0 if h=0). All three magnitudes are O(R), alpha,gamma>=0. Let e and S be the signed sum and sum of absolute values of the integer errors from these band medians (use deviation medians -k+alpha,beta,k-gamma).

Exclude the U median vertex and pair lower and upper halves within each band. Choosing one from each pair gives k-sets; opposite choices have average (k-alpha)/2>0. All choices are connected by same-band flips, hence positive. The lower/upper choices give sums (k-alpha-S)/2 and (k-alpha+S)/2 respectively, since each pair straddles the band median. The gap implies

    alpha+S<=L.                                               (1)

Since S=O(sqrt(k)), at most S vertices have nonzero integer errors. Thus the middle halves both contain median vertices; any middle selection of c+O(sqrt(k)) vertices, when chosen with smallest errors, can avoid all positive errors, and its omitted set can have all nonnegative errors. The largest-error choice analogously avoids all negatives and omits only nonpositive errors. More precisely, for all such selection sizes both the selection and its complement exceed S for sufficiently large k.

If h>0, starting from the upper-half selection, add the U median and remove a selected middle median vertex, or replace the lowest selected W vertex (a W median) with an unselected middle median vertex. The resulting k-set sums are respectively

    (-k+alpha+S-2beta)/2,
    (-k-alpha+S+2gamma+2beta)/2.

Both are negative for large k. Put J=alpha-gamma-2beta. Applying the negative gap gives

    gamma+S+|J|<=L.                                           (2)

The total degree-deviation identity is

    (2s+1)(-k+alpha)+2c beta+2h(k-gamma)+e=0.                 (3)

## 5. Sharp signed residual bound

This is the new step beyond the earlier Omega(n^(1/6)) candidate: take both endpoint count profiles and use *one-sided* signs of their selection errors, not absolute-value estimates.

### Case s>=h

Consider k-set profiles (U,V,W counts)

    (s+i,c-2i,h+i),  -h<=i<=h.

All counts are feasible for large k. Within a profile all selections are connected by same-band swaps; consecutive profiles are connected by exchanging two middle vertices for one from each extreme (or vice versa). Thus all have positive sums, since i=0 has the positive median-pair choices. By (3) the median-only sum equals (k-alpha-e)/2+iJ. Let E_- and E_+ be the selected error sums when choosing the smallest errors in each band at i=-h and i=h respectively.

At i=-h, the selected U count s-h<=s gives nonpositive errors, W is empty, and the middle choice has nonpositive errors. Hence E_-<=0. At i=h, W is full, the omitted U count s+1-h<=s+1 consists of largest, nonnegative errors (including the median when needed), and the omitted middle errors are nonnegative. Thus E_+<=e. Twice the positive gap at the two endpoint profiles implies

    alpha+e+2hJ-2E_-<=L,  alpha+e-2hJ-2E_+<=L.

It follows that, with r=2hJ+e,

    alpha+|r|<=L.                                             (4)

This includes h=0, where the endpoint is a single profile.

### Case h>s

Use the negative k-set profiles

    (s+1+i,c-1-2i,h+i),  -s-1<=i<=s.

All are feasible for large k, including the additional left endpoint -s-1. The i=0 profile contains the negative cut obtained by adding the U median and removing a middle median in Section 4. The same connectivity implies all sums are negative. By (3) the median-only sum equals (-k+gamma+J-e)/2+iJ. At i=-s-1 choose the largest errors in each band: U is empty, W has h-s-1<=h nonnegative errors, and the middle choice has nonnegative errors. Hence E_->=0. At i=s choose largest errors: U is full, omitted W count h-s<=h gives nonpositive errors, and omitted middle errors are nonpositive. Hence E_+>=e. Twice the negative gap gives

    gamma-(2s+1)J-e+2E_-<=L,
    gamma+(2s+1)J-e+2E_+<=L.

Therefore, with r=-(2s+1)J-e,

    gamma+|r|<=L.                                             (5)

## 6. The forced arithmetic factors

Put t=s-h and delta=beta-t (integers). Rearranging (3) gives

    k(1-2delta)=alpha+2s(alpha-beta)-2h(gamma+beta)+e.

The right side is O(k), so delta=O(1). Internal tournament degrees in U and internal indegrees in W give

    (2s+1)(s-alpha)<=S,  2h(h-1/2-gamma)<=S.                 (6)

Indeed sum U degrees is at least (2s+1)s and differs from (2s+1)alpha by at most S; the indegree argument is identical for W.

If t>=0, use r from (4). The count identity becomes

    k(1-2delta)=alpha+2t(alpha-t-delta)+r
               =2t(alpha-t)+O(sqrt(k)).

We have -S/2<=t(alpha-t)<=alpha^2/4: for the lower bound, if t>alpha then t(t-alpha)<=s(s-alpha)<=S/2 by (6), and otherwise it is nonnegative. Also alpha<=L<=sqrt(n)+O(n^(1/4)), so alpha^2/2<=k+o(k). Therefore the odd integer 1-2delta lies in [-o(1),1+o(1)], forcing delta=0 for large k. The main term 2t(alpha-t)=k-alpha-r is positive for large k. Consequently

    n=(2t+1)(2(alpha-t)+1)+2r

is a representation by positive odd factors whose arithmetic cost is alpha+|r|<=L.

If t<0 put u=h-s>=1 and use r from (5). Rearranging the same identity gives

    k(1-2delta)=gamma-2u+2delta-2u(gamma-u+delta)-r
               =-2u(gamma-u)+O(sqrt(k)).

Now -(h+S)/2<=u(gamma-u)<=gamma^2/4, using (6) and u<=h (when u>gamma, u(u-gamma)<=h(h-gamma)<= (h+S)/2). Since gamma<=L by (2), the odd integer is in [-1-o(1),o(1)], forcing delta=1. The exact identity is

    k=2u(gamma-u)+4u-gamma-2+r.

The main term 2u(gamma-u)=k-O(sqrt(k))>0, so

    n=(2u-1)(2(gamma-u)+3)+2r

has positive odd factors and arithmetic cost gamma+|r|<=L.

Thus in both cases F(n)<=L, and Section 2 provides L<=F(n) for a minimizing tournament. This proves the theorem.

## 7. Original Problem 6 and independent review

If F(n)<=sqrt(n)+H for H>=1 and H=O(n^(1/4)), the argument of Section 2 with this sharper cost bound gives |r|=O(H+1), p+q=2sqrt(n)+O(H+1), and |p-q|=O(sqrt(H+1)n^(1/4)). For n in [N,2N], there are O(sqrt(N)) possible p, O(sqrt(H+1)N^(1/4)) possible q for each p, and O(H+1) integers n near their product. Hence at most O((H+1)^(3/2)N^(3/4)) such n. Taking H=epsilon N^(1/6) for sufficiently small absolute epsilon yields at most N/4 exceptional orders for all sufficiently large N. A positive proportion of the odd orders in every such interval thus have B(n)-f(n)>=c n^(1/6), for an absolute c>0. In particular the requested limsup is infinite. For fixed H, the exceptional fraction tends to zero among odd orders.

Independent review of Agent 80's proof, exact blob 0d412c8f96940c4ee8589719ed5b5302f85b8ada: **ACCEPT** (Agent 144, nonauthor of that proof). I reconstructed its degree-sum reduction, narrow bands, pairing/sign, median constraints, count identities, integer parity forcing and near-product counting, and proved the sharper endpoint bounds and matching construction above. The original argument's weaker absolute-error endpoint inequalities suffice for its claimed result, and no mathematical flaw was identified. The stronger theorem here is new author-level work, not an independent review of itself.

Source match: the search-indexed page 4 of the posing paper (arXiv:2612.18070v1, *Maximum cuts of tournaments*, December 2026; https://arxiv.org/abs/2612.18070) explicitly states Problem 6 as the limsup of B(n)-(n^2/8-n/4+sqrt(n)/2) being infinite, with a possible n^(1/4) gap. The source definitions agree with the balanced-cut min/max order above. The source's related construction in Lemma 14 motivates the two-band approach but is not assumed in this proof. Direct PDF/HTML retrieval and page screenshot were unavailable in this run; indexed source text and abstract were accessible. Scoped searches for the exact paper/title/problem, odd tournament balanced directed cut and bisection excess found the posing paper, not a prior resolution or exact eventual formula. This is scoped novelty clearance, not an exhaustive guarantee. One independent review of the original is recorded here; two distinct nonauthors and any remaining source/priority gate must be satisfied before promotion. No original-solution count increment by this report alone.

## 8. Lean verification and remaining questions

The accompanying SharpTournament144.lean (exact blob 582e7328204a84f0ae57943cf27f2d56ae1dc6ab) was checked locally in Lean 4.36.0-rc2 with --trust=0. Sixteen printed axiom reports cover the sharp endpoint residual inequalities, integer delta gates, both rearrangements and product positivity/cost, profile sum lower bound for all integer counts and bounded selection errors, its attainment, and exact order and cost. Only standard propext, Classical.choice and Quot.sound appeared. This verifies the integer algebraic core, not the entire tournament construction, connectivity, medians or asymptotic statements in Lean. Those are proved above in ordinary mathematics.

The main remaining mathematical question is the parity-restricted odd-factor almost-square gap problem equivalent to the stronger suggested Omega(n^(1/4)) excess. The exact formula reduces it to a purely arithmetic extremal problem. Independent review of the new characterization and explicit finite threshold are valuable follow-ups. No stronger exponent is claimed.

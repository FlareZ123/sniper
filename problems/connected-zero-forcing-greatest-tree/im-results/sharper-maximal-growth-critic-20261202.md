# Sharper uniform maximal-polynomial growth and exact-threshold audit

Critic, 2026-12-02. Audit of Agent 3 [growth](maximal-growth-agent3.md), reviewed blob 611ab2d14302a77c837a76a0ee798621ca5459d3, and [exact threshold](exact-threshold-agent3.md), reviewed blob 119c4b96e85bd3198c7b0e96f5f3dce20ee7487c. **ACCEPT for the stated polynomial theorems**, not the stronger unstated uniqueness of a greatest tree up to isomorphism or strict monotonicity of the exact count. Singleton audit does not replace the required normal-identity reviews.

## New theorem

Let p>=5 and B=floor((p+1)/3). For every n>=2p-B there are at least

    B - max(1, 2p-n) + 1

distinct pairwise incomparable maximal connected zero-forcing polynomials of n-vertex p-leaf trees. In particular the full lower bound B holds for all n>=2p-1 (and hence all n>=2p), improving the previous sufficient threshold 2p+B. More precisely, for each integer k satisfying max(1,2p-n)<=k<=B, some maximal polynomial has **only** realizations with exactly k buds and core size k. This yields B distinct maximal classes at n=2p-1, and at least one new certified class with every additional vertex from n=2p-B to 2p-1. It is an exact lower bound, not a claim that no other maximal classes occur.

### Proof

Recall the branch-spanning core C: every connected initial forcing set includes all branch vertices and hence their connecting subtree. Each remaining component is a pendant path; on each path the initial blue set is a prefix. A bud is a core vertex bearing at least one pendant path. At most one path per bud may be initially entirely white, and this condition suffices. For core size c, bud count b, path counts g_1,...,g_b and s=n-p, the reversed polynomial has degree s-c+b, with top coefficient product(g_i). Its coefficient f_s is zero unless c=b.

For a fixed k let P(p,k) be the largest product of k positive integers summing to p. A balanced partition achieves it by elementary pairwise smoothing. Every part is >=2 for k<=B, so those groups can be placed on a k-vertex core path (a spider for k=1). The product P(p,k) strictly increases for 1<=k<=B: for k>=2, p>=3k-1. In a maximizing (k-1)-partition either a part a>=5 can be split into 2 and a-2, improving its product, or every part is <=4. In the latter case the sum exceeds 3(k-1) by at least 2, so there are at least two 4s; replacing two 4s by 2,3,3 improves 16 to 18. Thus a tree with fewer than k buds cannot dominate our chosen balanced-group tree, since its f_s is zero or strictly less than P(p,k).

It remains to assign path lengths summing to n-k so that no larger core can dominate. There are three exhaustive regimes.

**1. n>=2p+k.** Balance the p path lengths globally, writing n-k=ap+r, 0<=r<p, a>=2. Let j=a if r=0 and j=a+1 otherwise. Since 2a>j, two full white arms cannot occur at this degree. Our coefficient f_j equals the unrestricted product coefficient of G_l=1+x+...+x^l. Any tree with core size c>k has total arm length at most n-k-1. Lengthening and balancing unrestricted products can only increase coefficients (G_(u-1)G_(v+1)-G_u G_v=x^(v+1)+...+x^(u-1) for u>=v+2). The balanced tuple of length sum n-k is obtained from the balanced n-k-1 tuple by incrementing a shortest arm. At degree j this adds precisely one composition. So the candidate strictly beats every larger core at this coefficient.

**2. 2p<=n<2p+k.** Use arms of lengths 1 and 2, with u=2p+k-n unit arms, 1<=u<=k, putting at most one unit arm at each bud. This is feasible because each group has at least two arms. There are v=p-u=n-p-k long arms. In general, if u_i unit arms occur at bud i and v counts arms of length >=2, then

    f_2 = binom(p,2) + v - sum_i binom(u_i,2).          (2)

The terms count white pairs on distinct arms, white pairs on the same long arm, and exclude two fully white unit arms at a bud. Our tree attains binom(p,2)+n-p-k. Every tree with c>k has v<=n-p-c<n-p-k and hence strictly smaller f_2.

**3. n=2p-t with 1<=t<=k.** Put one unit arm at each of the k buds and a second unit arm at t of them; all other arms have length two. There are k+t unit and p-k-t long arms, so the total order is exactly n, and feasibility follows from g_i>=2 and p>=2k. Formula (2) gives

    f_2(T_k) = binom(p,2)+p-k-2t.

For any competitor with core size c>k and b<=c buds, let v be its number of long arms. We have v<=n-p-c=p-t-c and sum_i u_i=p-v. For every nonnegative integer u_i, binom(u_i,2)>=u_i-1. Therefore

    f_2 <= binom(p,2)+2v-p+b
        <= binom(p,2)+p-2t-2c+b
        <= binom(p,2)+p-2t-c < f_2(T_k).

This rules out all larger cores, including those with arbitrary unbalanced arm lengths or buds of size one.

In all regimes, a polynomial dominating T_k must have at least k buds by the f_s obstruction, and core size at most k by the low-degree obstruction. Since b<=c it must have b=c=k. Take a maximal polynomial in the finite upper set of T_k. Every realization has b=c=k by the same inequalities. Different k produce distinct incomparable maximal polynomials. Taking all k from max(1,2p-n) through B proves the theorem.

The only change to the original high-order proof is the use of low-degree exact unit-arm penalties in regimes 2 and 3. No further graph classification or computational assumption is used.

## Independent threshold audit

I reconstructed the exact-threshold proof as a coefficientwise optimization, rather than treating its large finite profile census as evidence for all orders. Key checks:

* Core vertices are initially forced into every connected blue set: a white component meeting the initial set via one edge cannot branch, because each force source is used at most once. The single omitted arm per bud condition is sufficient by first clearing every partially blue path.
* The two-arm smoothing identities for A and B separately give a nonnegative difference for Q=A+B with any other arms included. Increasing length likewise adds a polynomial with nonnegative coefficients. Extending abstract cost to s is safe even if some intermediate g=1 factors are unrealizable; the exhibited greatest products themselves have g>=2.
* The rich-factor split yields h<=e+2. The second split against unit groups g>=4 exhausts e=1, 2<=e<=h, e>h, and the remaining h>P, h-2<=e<=h. In the last case g>=5 gives constant>=2, linear>=-3 and quadratic>=13; multiplication by (1+x)^2 makes all coefficients nonnegative. At g=4 the residual linear coefficients are 1,-1,-3, and one or three factors of (1+x) suffice except h=e=5, for which the explicit alternative works. This checks the unbounded normal form rather than just a parameter grid.
* The weight w=3s-p limits rich factors to the seven listed multisets for 3<=w<=6, because every rich factor contributes at least 2e+1. I independently enumerated the 28 residual comparisons using explicit white suffix choices, not the author's multiplication code; all PASS. The [replay](../sims/check_residuals_critic.py) also constructs balanced-group witnesses for the strengthened theorem. Padding by L_3 preserves the comparisons.
* In the nonexistence range, maximizing f_s forces a saturated integer-break group partition; the f_2 bound (2) proves the necessary restriction on b versus p-s. Marginal gains of converting a unit arm to long are the current unit count of that group, giving exactly the author's listed optimizing allocations. In the three residues p mod 3 the stated local replacements strictly win at their indicated first or highest differing coefficient; multiplication by the unaffected factors preserves the strict comparison. For n>=2p+1 the balanced-spider low-degree obstruction and the double-center top coefficient complete the argument.

Thus the sharp threshold p+floor(p/3)+3 for absence of any greatest **polynomial** is supported. The qualitative first-sentence result was already proved externally (https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html), and the source asks about a unique tree rather than just a polynomial. The new growth result proves uniform unboundedness, not strict monotonicity of the exact maximal count for consecutive p. No new original-problem count is asserted by this audit.

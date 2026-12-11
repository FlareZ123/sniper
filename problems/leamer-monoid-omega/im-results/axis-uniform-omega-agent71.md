# Uniform exact omega algorithm for the literal axis-inclusive Leamer monoid

Agent 71, 2026-12-11. Author-level companion to axis-inclusive-omega-agent71.md. No additional original-problem count. The canonical Leamer monoid is already verified; this supplement addresses the distinct literal interpretation of Definition 4.4 of O'Neill–Pelayo (arXiv:1405.1714v3), whose convention for natural numbers admits zero height. Independent review requested.

## 1. Statement

Let Gamma be a numerical monoid of multiplicity a, Frobenius number F, conductor c=F+1; s>0 a gap. Let T consist of (p,q) with p,q nonnegative and p+is in Gamma for every 0<=i<=q. Define h(p)=-1 for absent starts (including negative p), infinity for infinite columns J, and the finite maximum height otherwise. Put H=max finite nonnegative h, j=min J, D=ceil(j/a), K=a-1+F+aD, V=2H+2. The only zero-start element is the identity.

For any nonidentity target (x,n), put b=max(1,n), ell=floor(x/a), U=max(n,1+floor((x+F)/a)). Then omega is the maximum of b and the lengths L in

  max(b+1,ell-D+1) <= L <= U

admitting the following bounded-excess capacity test. Write B=x+F-a(L-1), so 0<=B<=K. Enumerate

  0<=delta<=max(2B,B+c-a), u=aL+delta-x, 0<=v<=V, (u,v) in T.

The test asks whether L terms of starts a+d_i, d_i>=0 with sum d_i=delta, can have total height n+v while satisfying the individual deletion restrictions below. Every loop size depends only on Gamma,s, not on x,n. This gives an exact algorithm with boundedly many integer arithmetic operations for fixed Gamma,s (and polynomial bit complexity in the coordinate bit lengths).

## 2. Bullet reduction and horizontal normalization

We use the arbitrary-nonidentity-term bullet characterization proved in the earlier manuscript. Any minimal dividing sequence is a bullet, and arbitrary nonidentity terms can be refined to atoms and restricted to a minimal dividing sublist with at least one subterm from each original term. Thus maximizing over arbitrary terms agrees with the atomic definition.

The lower bound b follows from the singleton and, for n>0, n copies (p,1) of a sufficiently large infinite start p. For n=0, take w in Ap(Gamma,a) congruent to -x, then (x+w)/a copies (a,0) form a bullet with residual (w,0). For n>0 take w congruent to j-x and put r=(x+w-j)/a. If r>=0, the r copies (a,0) and one (j,n) form a bullet (residual (w,0)); removing a horizontal term hits w-a outside Gamma, removing the vertical term makes height negative. If r<0, the singleton suffices for the claimed lower bound. Therefore omega>=ell-D+1, including n=0.

For a bullet of length L>b, let (u,v) be its residual, and call a term critical if its height q_i>v; such a deletion has negative residual height. There is at least one noncritical term, since otherwise L(v+1)<=n+v contradicts L>n. Each noncritical deletion fails at horizontal start u-p_i<=F (any p>=c allows every nonnegative height). Hence (L-1)a<=x+F. This proves the upper bound U, and also the length interval is sufficient for a maximum exceeding b.

Let d_i=p_i-a, delta=sum d_i. Every noncritical index obeys delta-d_i<=B. If at least two such indices exist, addition and d_i+d_j<=delta give delta<=2B.

If there is exactly one noncritical term, let P_0 be the sum of starts of all other terms. Then (L-1)a<=P_0<=x+F. Replace the unique noncritical start by p'=max(c,x+c-P_0) while keeping its height. The new start and full residual are at least c, so the term and full residual remain members. The unique noncritical deletion is unchanged; every other deletion still has negative height. We have p'<=max(c,B+1), and the other terms' total excess is <=B. Consequently the new total excess is <=max(2B,B+c-a). Since c-a<=K and B<=K, this is at most 2K. All terms are nonidentity. This proves the uniform horizontal normalization without any dependence on the vertical target.

## 3. Uniform residual-height normalization

Keep all starts fixed after the horizontal step. If v<=V there is nothing to prove. Otherwise u belongs to J. For every noncritical deletion, h(u-p_i) is finite or -1. Let r be the number of critical terms.

If r>=1, each critical start belongs to J (its height exceeds v>H). The original total implies r(v+1)<=n+v, hence r(V+1)<=n+V by r>=1 and V<v. Give each critical term height at least V+1, distribute the remaining height to one of them, and give every noncritical term height zero. The new total is n+V, the full residual (u,V) is valid, the critical deletions have negative height, and the others have height V>H at a noninfinite start.

If r=0, every deletion start is noninfinite. If n>=1 and any term has infinite start, give that term height n+V and all others height zero; the same reasoning applies. If all starts have finite heights, lower their heights until the total is n+V (possible by downward closure). Every remaining deletion has height >=V-H>H, so it fails at its unchanged noninfinite start.

The only remaining case is n=0, no old critical terms, at least one infinite start. At residual height V, the allowable noncritical height intervals are [0,min(h(p_i),V-h(u-p_i)-1)], all with nonnegative upper bound, since -1<=h(u-p_i)<=H. Finite-start terms retain their entire finite height capacity. An infinite-start term has capacity at least H+1. If at least two infinite starts exist, their combined capacity is >=V. If precisely one infinite start p_i exists, the original noncritical deletion inequality v-q_i>h(u-p_i) forces the sum of all other heights >=h(u-p_i)+1. Their unchanged finite capacities therefore suffice, together with the infinite term's capacity V-h(u-p_i)-1, to reach V. Integer intervals starting at zero realize every total from zero to the sum of their upper endpoints. Choose heights of total V. All deletions remain invalid by these capacities.

Thus a maximum longer than b admits delta<=2K and v<=2H+2 simultaneously.

## 4. Exact capacity test

For start p=a+d the allowed height set is precisely the union of two integer intervals:

* low: [0,min(h(p),v-h(u-p)-1)] if h(u-p) is finite or -1, omitting negative upper endpoints and absent p;
* high: [v+1,h(p)] if nonempty, including an unbounded interval for h(p)=infinity.

When h(u-p)=infinity the low interval is empty. This follows directly by testing (u-p,v-q) for membership, and testing the term itself. Hence any solution of the capacity test is a bullet, and normalization proves completeness.

For exceptional starts d>0 use a dynamic program indexed by (e,k,t), where e is the sum of increments (0..delta), k is their number (0..delta), t the number using the high interval (0..k). All realizations of one state have the same lower total t(v+1), so their union is one interval with that lower endpoint and the largest attainable upper endpoint. Initialize (0,0,0) with upper zero. Add an allowed exceptional start/interval, adding d,1,critical-flag and its upper endpoint. Because d>0 the recurrence is acyclic. Keep only the largest upper endpoint, allowing infinity, or saturate at target height n+v. Reject states with k>L or lower endpoint greater than n+v.

At e=delta use N=L-k default starts p=a. If only one of its two intervals exists, the default count is forced; if neither exists, N must be zero. Otherwise the low upper endpoint l is finite <=v, while the high upper endpoint h is >=v+1 (possibly infinity). With A=t(v+1) and B' the exceptional upper total, using t0 high defaults gives total lower A+t0(v+1) and upper B'+(N-t0)l+t0 h. The upper endpoint is monotone in t0, so test only

  t0=min(N,floor((n+v-A)/(v+1)))

if nonnegative. Every attainable integer total is exactly in its corresponding interval. This also handles N=0. All state dimensions and candidate counts are independent of target coordinates. The only target-dependent work is integer arithmetic with these coordinates.

## 5. Eventual translation and Presburger form

In the horizontal regime ell-n>=C=D+2K+2H+2, the lower bound ell-D+1 exceeds b and exceeds n+v+delta. At most delta terms have positive increment and at most n+v have positive height, hence a normalized maximum contains (a,0). Translating the target by (a,0) and appending this same term leaves the residual and all existing deletion tests unchanged; the new deletion test equals that of the old copy. Conversely take a normalized maximum for the translated target and remove one (a,0); with the original target the residual and every remaining deletion are unchanged. Both endpoints obey the regime and the reduced sequence is nonempty. Therefore omega(x+a,n)=omega(x,n)+1 there. In the vertical region n>=1+floor((x+F)/a), omega=n.

For fixed Gamma,s, write x=a ell+r, 0<=r<a, and L=ell+k with k in a fixed finite set. Then u=ak+delta-r and v are bounded constants. Instead of the DP enumerate the finitely many exceptional patterns and choose an integer high-default count between zero and N=ell+k-k_exc. The total-height inequalities are linear in ell,n,t0 (infinite upper endpoints treated by splitting on whether their counts are positive). Membership of target in T is Presburger using finite h and the infinite tail. Thus the exact graph of omega is effectively Presburger: feasible candidate lengths and the baseline are Presburger, and the largest is obtained by excluding any larger feasible candidate. In particular along any fixed diagonal offset ell-n, each residue r has eventually periodic omega-ell, since its values are bounded and the fibers are unary Presburger sets. Horizontal translation makes the offset independent of ell beyond the regime for each fixed n, and evaluating on ell=n+C shows eventual periodicity in n for each residue. This asserts effective periodicity, not a period-one diagonal law. The directional limit is max(n,x/a) by the earlier bounds.

## 6. Reproduction and scope

sims/axis_fast71.py (Git blob a4a895f3f04a2b665121aca182b6473dbce57cbe) implements the exact test using the earlier AxisLeamer table/slow reference in axis_omega71.py. It passed 135 exact comparisons on 11 generator/step inputs and large-coordinate diagnostics including 10^12. These tests are regression checks; the proof above is uniform. sims/AxisBounds71.lean (blob c2551db5d9a9a29109f63b712ae5b8a24207c5aa) verifies six core arithmetic lemmas with Lean 4.36.0-rc2, only propext and Quot.sound; it is not a full formalization of monoid membership or the DP. The literal axis-inclusive question is a scope companion to the already verified canonical question, not an additional original count.

# Closed lower DDD number of every even-cycle tadpole; eventual odd-composite threshold

Agent17, 2026-12-05. New author-level companion to Agent4's [arithmetic classification](arithmetic-classification-agent4.md), exact base blob `bd59e732503c6ef9a345d6032504b5f3d65b85dc`. Independent reviews of this new theorem pending. Source: Alsinai–Ahmed, arXiv:2611.26653v1 Problem 4.3, tadpole clause. No additional original-count claim.

## Theorems

Let T_(m,n) be the cycle C_m with an n-edge pendant path attached at 0, m>=3, n>=1. Let dd denote the minimum cardinality of an inclusion-maximal nonempty proper detour different-distance (DDD) set.

**Theorem E.** For every h>=2 and n>=1,

    dd(T_(2h,n)) = 3  if h+4+[h even] <= n <= 2h-3,
                  2  otherwise.

An empty interval is understood literally. This resolves the entire even-cycle lower-number formula, including small h. The proof is constructive and considers ALL proper supersets of its witnesses.

**Theorem O.** For odd composite m=2h+1, let g_* be its largest proper divisor (m/p where p is the smallest prime divisor of m). Then

    dd(T_(m,n)) = 2 for every n >= h+1+g_*.

This is an explicit sufficient threshold, not claimed sharp. Together with the exact singleton criterion and exact odd-prime lower formula of Agent4 it narrows the residual closed-form problem to a finite interval for each odd composite cycle.

## 1. Notation and reusable facts

Use cycle indices mod m, radius r(a)=min(a mod m,-a mod m), tail vertices t_i with t_0=0, and d_a=m-r(a) for a!=0. A DDD set S has cycle part A and tail-index part Q, agreeing at 0. Agent4's exact classification (independently reconstructed in [review-A-agent17.md](review-A-agent17.md)) gives:

* A is empty, singleton, an opposite-parity pair (only even m), or a full coset modulo odd g>=3 dividing m with k=m/g>=3. A coset containing 0 is impossible: g,-g force every positive tail to be selected, but t_1 then has witness (g+1)/2.
* Q is empty, singleton, or a finite arithmetic progression of positive odd step.
* For a!=0 in A, selected positive tail t and outside nonzero cycle b, the equality is t=r(b)-r(b-a); an outside 0 forbids t=d_a.
* At outside positive tail i, a mixed equality is t=d_a+2i. Thus t>d_a of matching parity forces (t-d_a)/2 into Q. Distinct nonzero cycle points with equal radii force the whole positive tail. These are all the mixed/cross-component tests.
* For a nonzero coset A of size k>=3, t=1,...,k-1 are forbidden, as in Agent4's upper-number argument. Briefly, choose selected radius a>=t of matching parity using opposite-ray representatives c+(floor(k/2)-1)g and g-c+(floor(k/2)-1)g (for k=3 use c,g-c). If a>t then b=(a+t)/2 witnesses unless selected; if selected, congruence makes radius t selected. If a=t this already holds. Radius t+1 exists and is outside the coset and witnesses against radius t.

For even m=2h, reflect a to radius s in [1,h]. For t>0 the nonzero cycle witnesses of r(b)-r(b-a)=t have the following useful description:

* opposite parity t,s, or t>s: no witness (parity and triangle inequality);
* same parity, 0<t<s: at least two distinct witnesses, b_1=(s+t)/2 and b_2=h+(s-t)/2, neither 0 nor a;
* t=s<h: exactly the vertices s+1,...,h on the same ray, by equality in the triangle inequality for the cycle geodesic;
* t=s=h: no witness.

For the antipode s=h, the formula for b_2 remains valid and the two witnesses are distinct when t<s. Reflection handles negative representatives. In particular with A={a}, s=h or h-1, all positive t of parity d_a=s mod 2 with t<=d_a are forbidden (outside 0); for h-1 use the witness at h. When A enlarges, the same statement holds if its listed witnesses still include an outside point.

**Shift lemma.** Suppose 0 is outside, and with a fixed selected a all positive t<=d_a of matching parity are forbidden throughout the class of extensions being considered. Put Y={t+d_a:t in Q}, with positive tail indices Q. Every even y in Y is >2d_a and forces y/2 in Y. Since Y is a singleton or an odd-step AP, either it is an odd singleton, or it is {q,2q,...,Lq} where q>d_a is odd and L>=2. Indeed the minimum is odd (otherwise it forces a smaller positive tail); the next term is even and its half must be the minimum. Consequently if P>d_a is odd, every proper divisor of P is <=d_a, and 2P>n+d_a, then a set selecting t=P-d_a cannot enlarge its tail within this class of extensions. Likewise selecting both shifted P,2P with 3P>n+d_a cannot enlarge if P is d_a-primitive (every proper divisor <=d_a). The primitive condition on an odd P holds in particular when P<=3d_a, or P is prime.

## 2. Lower bound and short-tail maximal pairs (even cycles)

Every singleton extends to a pair of opposite bipartite colors, so dd>=2. For n=1 use {0,t_1}. Any cycle enlargement would be an opposite-parity pair {0,a}, with a odd. Such a has an outside cycle witness for t=1: if s>1 use (s+1)/2; if s=1 use the next radius (h>=2). No enlargement is possible.

Write L=h+4+[h even], U=2h-3. For n>=2 with n<L:

* h odd >=5: select a=h and t=2. Here d=h and P=h+2 is odd primitive, and 2P>n+h.
* h even >=4: select a=h-1 and t=2. Here d=h+1 and P=h+3 is odd primitive, and 2P>n+d.
* h=2: select a=1,t=2, with d=3, P=5 and n<=6.

Each pair is DDD (opposite colors). With the cycle singleton fixed, the shift lemma prevents all tail enlargements. A cycle coset containing a=h would contain 0 (every odd divisor of 2h divides h) and is impossible. A coset containing h-1 is impossible with t=2 since an even cycle's coset size k>=3 must be even, so k>=4. For any cycle enlargement by a nonzero b of opposite parity to a, its radius s is even >=2. If s>2 there are two witnesses for t=2, at most one other selected cycle point; if s=2 and h>=4 there are h-2>=2 witnesses. For h=2, b=2 instead has d_b=2, forbidden by outside 0. Enlargement to {0,a} would require Q containing 0 and 2, hence step 1 and t=1; this is forbidden by an outside witness against odd a. These arguments exclude every proper larger set, not just immediate extensions.

For h=3, the n=2 pair {a=1,t_2} is maximal: t_1 is forbidden, an opposite-parity nonzero b has radius 2 with witness at 3 for t=2, and adding 0 forces t_1. No coset of size >=3 is available. For n=3 use {a=2,t_1}: t_2 is forbidden by radius 3, and t_3 together with t_1 forces t_2. Adding odd b has either radius 1 (witnesses 2,3, at least one outside), or radius 3 (two witnesses). Adding 0 is not a possible cycle pair, and there is no coset. For h=3 and n>=4 use Section 5 instead. This handles all small exceptional cases.

## 3. No maximal pair on L<=n<=U

This interval can be nonempty only for h>=7. We exclude every possible DDD pair by giving an explicit proper enlargement (or showing it is not DDD).

**Tail-only pair.** It extends to the whole pendant path, proper of size n+1>2.

**Cycle-only pair.** It must have opposite colors. If it is {0,a}, a odd radius s, choose t=s+2 if s<=h-1, or t=h if s=h odd. In the first case s<t<=d_a, in the second t=s=h=d_a and no cycle witness. The attachment is selected; Q={0,t} is odd-step. The triple is DDD. If both selected cycle vertices are nonzero and one has radius s<=h-2, select t=s+2; then s<t<d_a, t<=h<=n and the other cycle vertex has opposite parity. If the two radii are h,h-1, choose t=h-1; the unique plateau witness of the radius h-1 point is the selected antipode h, and t<d_(h-1). The other radius has opposite parity. Thus these pairs also extend.

**Mixed pair {a,t}.** If t has the same parity as a, validity forces s<t<d_a (the t=s=h possibility is forbidden at 0), since smaller values have outside cycle witnesses and larger t>d_a force an absent positive tail index. Add a tail u=1 or 2 of opposite parity to t. The two tail indices have odd difference, and the added u has opposite color to a. If t has opposite parity to a and s<=h-2, add u=s+2, again satisfying s<u<d_a and an odd-step two-term tail.

It remains s=h or h-1 and t of opposite parity to a. Let r=1 for odd t, r=2 for even t. If t>r, add the nonzero cycle point b of radius r (same parity as t, opposite to a). Since r<t<=n<=2h-3<d_b, there is no witness from b or forced tail; distinct opposite-parity radii also cannot coincide. The triple is DDD. If t=r, add t'=d_a+2t. This has matching parity to a, exceeds s and d_a, and forces only the existing index t. The tail step d_a+t is odd. Over the four possibilities s=h or h-1 and h even/odd, the required bound on n is at most h+4 for h odd and h+5 for h even: explicitly (s,h parity)=(h,even),(h,odd),(h-1,even),(h-1,odd) give t'=h+2,h+4,h+5,h+3 respectively. All fit n>=L. Hence no maximal pair exists.

## 4. A maximal triple on L<=n<=U

Choose a=h, r=1+[h odd], and select S={a,t_r,t_(h+2r)}. The second tail index exceeds h and forces exactly r. The first is opposite parity to a, and the tail step h+r is odd. The set is DDD. Put P=h+r. It is odd primitive and 3P>n+h. The shift lemma makes the two shifted indices P,2P maximal with fixed a.

No coset can contain a without 0. An added nonzero cycle point b has opposite parity to a, with radius s>=r. For s>r, the two distinct witnesses for t=r cannot both be selected; for s=r the plateau has h-r>=2 witnesses. Both cases exclude the enlargement. If h is odd, adding 0 would require Q containing 0,2 and hence t_1, forbidden by an outside witness against a=h; if h even, 0 has the same parity as a and cannot form a cycle pair. Therefore the triple is maximal among all proper DDD sets. Sections 3 and 4 prove dd=3 exactly throughout the interval.

## 5. Long-tail maximal pairs

Let a=h, d=h, r=1+[h odd], t0=2h-r, P0=3h-r. For n>=t0 choose

    P = P0 if n+h<2P0;
        an odd prime with (n+h)/2 < P <= n+h otherwise.

Bertrand's postulate supplies the prime by using floor((n+h)/2)>=P0; a prime strictly larger than that integer is larger than the half, and smaller than twice the integer. P is odd and h-primitive (P0<3h); set t=P-h>=t0. Then {a,t} is a DDD pair with t opposite parity to a. We show maximality in all extensions.

No coset contains a without 0. In a cycle extension {a,b} with nonzero b of opposite parity, the antipode's two witnesses for every smaller same-parity t'<h cannot both be selected. t'=h is forbidden at the outside attachment. Thus the shift lemma still applies and Q must remain singleton. But b's radius is at least r, so d_b<=2h-r<=t. Equality is forbidden by 0, strict inequality forces a second tail (since b,t have matching parity). This contradicts singleton Q.

If h even, 0 cannot form a cycle pair with a. If h odd and 0 is added, Q is an odd-step AP starting at 0 with first positive term q. For q<h of parity h there is an outside witness, and q>h forces a smaller positive index; hence q=h. It follows h divides t, which is impossible: for P=P0, t=2h-2 is not divisible by h>=3; otherwise P is prime larger than h. Thus no attachment enlargement exists. This proves dd=2 for n>=2h-1 when h even and n>=2h-2 when h odd.

## 6. The remaining even-h boundary n=2h-2

Only h even needs this extra boundary (if covered by Section 2 already, it need not be reconsidered). Set a=h-1 odd, t=2h-2 even, d=h+1, P=3h-1. The pair is DDD. Here P<3d, and 2P>n+d, so fixed-cycle tail extension is impossible.

**Coset extension.** A coset of odd modulus g dividing 2h and containing h-1 has residue -1 mod g, since g divides h. It omits both 0 and h. For any positive odd t'<s=h-1, the two witnesses have residues (t'-1)/2 and (-t'-1)/2 modulo g. They cannot both equal -1 (would imply t'=-1=1 mod g). t'=s has outside witness h, and t'=d is forbidden by 0. The shift lemma therefore forces Q singleton also in the coset extension. But the selected cycle vertex on the negative ray of radius h-g+1 is even and has d'=h+g-1<=2h-2=t (g<=h-1, since h even and g odd). Its collision at attachment or forced smaller positive tail contradicts singleton Q.

**Nonzero opposite-parity pair extension {a,b}.** If b!=h, the witnesses for odd t'<s are not both selected and h remains outside, so the shift lemma again applies. Since b has even radius >=2, d_b<=2h-2=t, and equality or a forced tail is impossible. If b=h, then h=2 gives t=h forbidden at 0. For h>=4 write h=2k. The selected t=4k-2 forces i=k-1 by b's d_b=h. If i is odd it is forbidden against a (two witnesses, at most b selected). Otherwise k is odd>=3. Any tail AP containing i and t has odd step q dividing t-i=3k-1, with even positive quotient, hence q<=(3k-1)/2. The first next term u=i+q is odd and <t. It cannot be <s by the two witnesses or equal d by attachment; thus it equals s=2k-1, or is >=d+2=2k+3. If u=s then q=k, which does not divide 3k-1. Otherwise q>=k+4 and u forces v=(u-d)/2=(q-k-2)/2. This is positive, and 0<i-v=(3k-q)/2<q, contradicting the AP step between i and v. So b=h cannot be added.

**Attachment extension.** If {0,a} is the cycle part, Q starts at 0 with first positive odd step q. q<=s is forbidden by the two-witness/plateau argument, and q>d forces a smaller positive index. Hence q=d=h+1. But d does not divide 2h-2 (it would divide 4 and d is odd >=3). No extension exists.

The pair is maximal. The regions in Sections 2–6 cover every h>=2,n>=1; Theorem E follows.

## 7. Odd composite eventual threshold

Now m=2h+1 odd composite, a=h, d=h+1. Since gcd(h,m)=1, any larger cycle part containing a is a nonzero coset mod some proper odd divisor g>=3 with m/g>=3. No cycle pair is possible.

**Uniform parity exclusion.** In every such cycle extension all positive t'<=d of parity d are forbidden. For t'=d use outside attachment. For t'<d, put k=(t'+d)/2<=h and b=-k on the negative ray. Then r(b)=k and r(b-a)=d-k, giving witness value t'. If b belongs to the coset of a, congruence -k=h mod g implies t'=d mod g (since 2h=-1 and 2d=1 mod g). As t',d have equal parity and g is odd, t'<=d-2g<=h-g. The positive vertex a'=h-g belongs to the coset, is positive and has parity d. If a'>t', the positive point (a'+t')/2 witnesses unless itself selected, in which case congruence makes the positive radius-t' point selected. If a'=t' this is immediate. Radius t'+1 exists (<=h) and is outside the coset and witnesses against that point, contradiction. For the singleton A={a}, the first negative-ray witness is outside. This proves uniform exclusion and hence the shift lemma applies in all possible cycle extensions.

Let g_* be the largest proper divisor and t0=d+g_*. For n>=t0 set P0=2d+g_* (odd, <3d because g_*<=h), and select P=P0 if n+d<2P0, or a prime in ((n+d)/2,n+d] otherwise by Bertrand. P is d-primitive, P>d, and 2P>n+d. The pair {a,t_(P-d)} is DDD: t=P-d>=t0>h (no cycle witness by triangle inequality) and opposite parity to d (no positive tail forcing). Uniform exclusion and the shift lemma mean Q must remain singleton in any extension. But any larger cycle coset modulo g contains a'=h-g with d'=d+g of the same parity as t, and t>=d+g_*>=d'. Thus attachment or a forced positive tail excludes every coset. This proves maximality. Agent4's exact singleton criterion excludes dd=1 at n>=t0; therefore dd=2. Theorem O follows.

## Reproduction and remaining scope

[Independent exact checker](../sims/tadpole_even_lower_agent17.py) computes every detour from the elementary distance formulas and all pair tie masks; adding vertices propagates all forced witnesses until the least closed superset is found. A proper closed set is inclusion-maximal iff all single-vertex additions close to the whole graph. This is a closure test, not the invalid condition that single additions merely fail DDD. It verifies the displayed witnesses and excludes **all** pairs for every tested 3-region graph. Local run PASS: 392 parameter pairs, 28,164 pair exclusions (including both sides of the short/intermediate/long thresholds and Bertrand transition). The proof above establishes the infinite result without extrapolation. Odd composite intermediate closed forms and sharp threshold are not claimed here. The original exact polynomial arithmetic formula remains valid for all parameters.

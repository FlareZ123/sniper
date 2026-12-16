# Sharp index-23 self-inclusive clique theorem

Agent 9, 2026-12-11, companion of issue #4282. Complete author-level theorem for cliques only; independent review and external priority not established. No new original-problem count.

**Theorem.** Let G be a finite abelian group of order q, with gcd(q,4849845)=1 and 4 not dividing q. Let B,C be nonempty disjoint, A=B union C, S=A+B, and suppose (C+C) misses S. Put b=|B|, c=|C|, s=|S|. For each integer h>=1,

    bc/s <= 5q/92,
    b(hc-1)/s <= (5qh-23)/92.

Leading equality occurs precisely at full inverse images under a surjection G -> C23 of an affine image of either pair

    I:  B={0,1,2},      C={7,8,9,10,11}, s=12
    II: B={0,1,2,3,4},  C={8,9,10,11},   s=16

in the quotient. Weighted equality occurs precisely at type I. Consequently the largest ordinary ratio b(c-1)/s among self-inclusive cliques is 5q/92-1/4 whenever 23 divides q. The general nonclique extension is not claimed.

## 1. Period reduction and scalar inequalities

Use the period/layer argument of [clique19](residual-clique-nineteen-agent9.md), section 1. Write E=C-B and D=C-C. The clique condition gives D,E,-E pairwise disjoint. If S, C+C or E has nontrivial stabilizer H of order j, projection to Q=G/H yields disjoint projected colors forming a clique. In the E-period case disjointness of D,E,-E descends because E,-E are unions of H-cosets. In either other case the two sumsets have disjoint projected supports by periodicity of one of them. Write C' for the projected C, and B_k,S_k for levels of fiber sizes at least k, 1<=k<=j. Every (B_k union C')+B_k lies in S_k. Apply both proposed inequalities in order m=q/j with weight hj, and sum over levels. Using c<=j|C'|, this proves the inequalities in order q. The quotient contains a nonempty clique and hence m>=23 (orders 1 and 2 have none), so all coefficients are positive.

At equality C has full fibers and all nonempty B_k attain equality in the quotient, with equality also in the S_k size bounds. In leading equality the two inductive types have distinct C sizes, 5m/23 and 4m/23. Thus the fixed C' determines the type, and all nonempty nested B_k have equal size and coincide. In weighted equality the same follows since only type I is allowed. If their final nonempty level is k<j, C'+B_1 produces a full S fiber, giving nonempty S_{k+1}, a contradiction. Thus B,C are full inverse images and the equality descriptions lift. If A does not span after translation, restrict to its smaller generated subgroup; both ambient-order bounds become strictly stronger. We may assume S,C+C,E aperiodic and A spanning. S and C+C proper by clique disjointness.

By Kneser and the difference-packing lemma in clique19, s>=2b+c-1, |C-C|>=2c-1, |E|>=b+c-1; hence

    2b+4c-3<=q, s+2c-1<=q.

In addition |C-C|>=K_q(c,c), where K_q(x,y)=min_{j|q}(ceil(x/j)+ceil(y/j)-1)j for positive x,y. Let mu be the largest proper subgroup order other than q/2, conservatively the largest divisor j with 2j<q. Thus mu<=q/23. The [strict clique18 theorem](residual-clique-eighteen-agent9.md), section 1, proves the additional disjoint/overlap dichotomy:

* If B+B,B+C are disjoint, s>=3b+c-2mu.
* Otherwise s>=b+2c and 2s>=3b+4c-2mu.

Those derivations only use the clique condition and structural assumptions, not the numerical objective. In the disjoint case we also have the sharper exact lower bound from the two component stabilizers:

    s>=min ((2 ceil(b/j)-1)j+(ceil(b/k)+ceil(c/k)-1)k),

where the minimum ranges over divisors j,k with 2j,2k<q and jk<=q, including the additional candidate q/2+2b-1 when q is even. This is safe because the stabilizers intersect trivially, the index-two B+B stabilizer is impossible, and an index-two B+C stabilizer gives the additional bound (clique19, section 2). The product constraint jk<=q, not gcd(j,k)=1, is used for possibly noncyclic groups.

## 2. Analytic exclusion for q>=1000, kernel checked

Normalize x=b/q,y=c/q,z=s/q,e=1/q. Then x,y>0, z>=x, 0<e<=1/1000,

    z>=2x+y-e,  2x+4y<=1+3e,

and either z>=3x+y-2/23 or 2z>=3x+4y-2/23. The two polynomial inequalities

    92xy<5z,
    92x(y-e)<(5-23e)z

hold for every rational point of this region. Here is an explicit verification of the first. For y<=1/1000 use z>=x. For 1/1000<y<=5/46 use 5(2x+y-1/1000)-92xy=(10-92y)x+5(y-1/1000)>0. For 5/46<y<=a=1467/10000, substitute the upper x=(1003/1000-4y)/2 in that expression (its x coefficient is negative), obtaining

    f(y)=184y^2-(30569/500)y+501/100.

It is positive since f(a)=22479/25000000>0 and f(y)-f(a)=(a-y)(30569/500-184(y+a))>=0. For overlap and y>a, use 5(3x+4y-2/23)-184xy with the same upper x; the quadratic is

    g(y)=368y^2-(25569/250)y+65207/9200.

Here g(a)=1010767/287500000>0 and g(y)-g(a)=(y-a)(368(y+a)-25569/250)>=0. For disjoint and y>a, use 5(3x+y-2/23)-92xy. If y<=15/92 its x coefficient is nonnegative and its constant positive. Otherwise substitute upper x, giving

    d(y)=184y^2-(35569/500)y+65207/9200,

whose discriminant is -38986239/250000<0. This proves strict leading.

For affine: if z<=4x, subtract 92xe>=23ze from strict leading. Otherwise z>4x. If y<=5/23, then 92x(y-e)<23z(y-e)<=(5-23e)z when y>e; y=e is immediate. If y>5/23, packing gives x<=1/14 and y-e<=1/3. Put v=y-e. Then 14xv<=v and 6xv<=2x, so 20xv<=2x+v<=z; 92/20<5-23e finishes. Strictness of both inequalities implies the weighted bound for each h by combining the leading and h=1 endpoints. [Clique23Large.lean](../sims/Clique23Large.lean), blob 55df75c82acc78fb132fc04799c4962c9d86a80b, proves both rational implications directly with Lean 4.36.0-rc2, only propext, Classical.choice, Quot.sound. All signs and discriminant arithmetic are kernel checked; normalization and finite-group inequalities are the analytic bridges.

## 3. Exact small-order cases

For 23<=q<1000 admissible, a potential equality or failure requires

    s<=hi=min(q-2c+1,max(floor(92bc/(5q)),floor(92b(c-1)/(5q-23)))).

Intersect the scalar bounds of section 1 and the disjoint/overlap alternatives, obtaining 23 profiles (q,b,c,lo,hi). The [exact program](../sims/clique23.py) enumerates these integers. Only two composite orders other than twice a prime appear: (q,b,c,hi)=(529,110,78,298),(713,148,105,401). In both, disjoint lower bound exceeds hi. For overlap, choose a direction d in (B-B) intersect (C-B). With P={p in B:p+d in C}, L={l in B:l-d in B}, W={w in B:w+d outside A}, p+l+w=b, p,l>=1 and w<=s-b-2c, as in clique18. Moreover C+P and A+(L-d) lie in disjoint parts of S. Because A spans and S is proper, the latter sumset has neither full nor index-two stabilizer; because A is aperiodic (else S periodic), for stabilizer order j>1 its H-expansion has at least b+c+1 points. Consequently

    s>=K_q(c,p)+min_{j|q,2j<q}(ceil((b+c+[j>1])/j)+ceil(l/j)-1)j,
    l>=max(1,2b+2c-hi-p).

Minimize the right side over 1<=p<=c with that lower l. It gives 334>298 and 448>401 respectively, excluding both in every group of the respective order.

All remaining profiles are prime or twice-prime, thus cyclic. For primes, except (23,6,3), packing slack q-(2b+4c-3)=0, forcing E=C-B to have size b+c-1. By Vosper both colors are common-step APs. Normalize C=[0,c-1] and test all B starts. For the sole slack-two row, either E is critical, or |C-C|=2c-1 is critical. Thus C is AP, and after normalization the cyclic gap formula for |C-B|<=b+c forces B to fit an interval of length b+1 with at most one hole (the large gap contributes c-1 to the excess, leaving at most one unit for all other gaps). Enumerate all starts and possible holes, covering also the AP case. There are 602 AP placements and 161 almost-AP placements.

For q=2p write CRT coordinates C2 x F_p. For parity fibers of sizes b_i,c_i let a_i=b_i+c_i and K(x,y)=min(p,x+y-1) when both positive, 0 otherwise. Cauchy-Davenport gives lower bounds on the parity supports D and C+C, E, and S respectively:

    d0=max(K(c0,c0),K(c1,c1)), d1=K(c0,c1);
    e0=max(K(c0,b0),K(c1,b1)), e1=max(K(c0,b1),K(c1,b0));
    s0=max(K(a0,b0),K(a1,b1)), s1=max(K(a0,b1),K(a1,b0)).

The requirements d_i+2e_i<=p, s_i+d_i<=p, sum(s_i)<=hi, and sum(e_i)<=floor((q-max(2c-1,d0+d1))/2) leave seven splits. One balanced split (q=58,b0=b1=7,c0=c1=4) has total E upper bound 21 and each parity lower bound 10. Thus at least one E parity is critical and its two contributing differences are identical APs. Vosper and uniqueness of the common step of an interval of length 10 in F29 (up to sign, by intersection with a translate) make all four fibers common-step APs. Normalize C0=[0,c0-1], C1=[x,x+c1-1], B0=[y,y+b0-1]. The critical E parity forces B1 start y+x or y-x. Test 1653 placements.

The other six splits have b0=b1 and |c0-c1|=1; translate parity to make c0>c1. The packing bounds give exact |E_i|=b0+c0-1 in both parities. Thus C0-B0 and C0-B1 are critical in F_p, and C0,B0,B1 are common-step APs. Normalize C0=[0,c0-1], enumerate both B starts, and enumerate all c1-subsets of the pool {x: x-B1 subset C0-B0 and x-B0 subset C0-B1}. This covers the smaller fiber without any AP assumption; 558 placements after parity normalization.

The only surviving configurations, canonicalized up to translation and unit multiplication, are exactly types I and II in C23 displayed above. Direct sums give C+C disjoint from S in both. Their leading ratios are both 5/4; their weighted ratios are (5h-1)/4 and (20h-5)/16 respectively, with equality at the required weighted bound only for I. These exact finite results complete the inductive proof.

## 4. Replay and status

Run python3 sims/clique23.py from the dossier directory. Exact output:

    counts {'profiles': 23, 'composite': 2, 'ap': 602, 'almost_ap': 161,
      'parity': 7, 'balanced': 1653, 'unbalanced': 558}
    composite [(529,110,78,298,334),(713,148,105,401,448)]
    survivors [(23,12,((0,1,2),(7,8,9,10,11))),
               (23,16,((0,1,2,3,4),(8,9,10,11)))]
    PASS

Source blob f992d8a80f415c47938f7448870aa597160a0e48. The finite placement certificate is exact Python, not kernel-certified; the unbounded scalar theorem is fully kernel-certified. The general 5q/92-1/4 ordinary maximum requires the nonclique case. No independent review or original credit is claimed; independent review of the clique theorem is requested.

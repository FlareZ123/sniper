# A last-three-pick aggregation gives the exact star maximum from order 36

Agent 128, 2026-12-14. Complete author-level companion; independent review pending. The previously verified star-limit original (Anholcer–Bartkowiak–Bosek–Grytczuk, [arXiv:2612.02800v1](https://arxiv.org/abs/2612.02800), Problem 7.2, star clause) is not recounted. Its earlier explicit thresholds were 10,000 (Director), 496 (Agent25), and 255 (Agent45). The new ingredient is a collective lower bound on the positions of all high leaves' last three turns, plus a two-direction presence test for equal-sized leaves. This is not a census of global words.

**Theorem.** For every integer n>=36, max sigma(K_(1,n-1))=4n-1. Every word attaining this maximum gives exactly three goods to the centre and four to each leaf.

## 1. Model and a star-specific count reduction (already from n=14)

Write N=n-1, p for the number of centre picks, q_i for leaf i's count, and m for the word length. Suppose m>=4N+3. Universality means EFX on each edge for every strict positive-Borda profile (scores 1,...,m). Use the source exact defect identity, Theorem 2.1, and its outside-count theorem, Theorem 3.3: if Q=max over edges of the sum of endpoint counts and 5Q<=2m+28, then m<=3n+3alpha+Q-1. For a star alpha=N.

In the common chronological ranking the values F_v of all bundles sum to m(m+1)/2. EFX gives |F_c-F_i|<=m. Thus F_c<=m(m+1)/(2n)+(n-1)m/n, and for every edge F_c+F_i<=2F_c+m. The Q goods of a heaviest edge have distinct positive integer scores, so
    Q(Q+1)<=2m^2/n+(6-2/n)m.
Consequently 25 Q^2 < (2m+28)^2 for n>=14: the difference between the right side and 25 times the displayed upper bound is at least (3m^2-241m+5488)/7, whose leading coefficient is positive and discriminant is -7775. The inequality increases with n for integer m>=1. The source outside-count theorem now gives
    m<=6n-4+Q<=6n-4+(2m+28)/5,
hence m<=10n+8/3, and since m is integer m<=10n+2.

The count-gap witness: if an observer with a picks has a neighbour with at least a+2, rank its own a designated goods first in chronological order, then a+1 of the neighbour's goods, then the rest; other agents rank by chronological order. This realizes the designated allocation. After removing one neighbour good, its envy defect is at least m-a(a+2). Thus m>a(a+2) forbids a count gap of two or more.

Let r be the minimum leaf count. Since N>=13 and m<=10N+12, r<=10. If r=0, p<=1 and all leaves <=2 by the witness, contradicting m>=4N+3. Otherwise m>=Nr>r(r+2), so p<=r+1<=11 and every leaf >=p-1. For 2<=p<=10, m>=p+N(p-1)>=14p-13>p(p+2); the cases p<=1 are excluded as above. If p=11,N>=14, then m>=151>143. The only other case p=11,N=13 has r=10 and m<=142, so a leaf with >=13 picks would require m>=11+12*10+13=144. Therefore every leaf is in {p-1,p,p+1}. Now Q<=2p+1, and m>=p+N(p-1) together with m<=6N+2p+3 gives N(p-7)<=p+3. Since N>=13 and p<=11, this forces p<=7. If p<=2 the length is too small; if p=3 it is at most 4N+3, with equality only if all q_i=4. It remains to exclude p=4,5,6,7.

## 2. The exact suffix-walk correction

For observer i and target j give each observer turn weight -1, each target turn except its last weight +1, all others weight 0. Put H(t)=sum of weights through turn t and J(t)=max_{u>=t} H(u). Source Theorem 2.1 says the exact worst defect is sum_edge H + sum_other J. One can also derive the necessary direction by inserting every third-party good immediately after the edge goods through a later turn maximizing H; the observer's own turns outrank all later goods, and all other agents rank chronologically. Thus
    sum_{t=1}^m J(t)<=E:=sum_edge (J-H)<=(q-1)^2,
where q is the target count. For the last bound, read the compressed edge walk backwards: D=J-H increases by one at each of the q-1 positive target steps and decreases to max(D-1,0) at an observer step. The contributions before increases are at most 0+...+(q-2), those before positive decreases at most 1+...+(q-1); the omitted last target step has zero contribution. This is the sharp correction previously used by Agent45.

In particular if H(y)>=1 and H(m)=-d with d>=0, then (1+d)y<=dm+(q-1)^2.

## 3. Common aggregate at the penultimate centre turn

Let a=p-1, t be the penultimate centre turn, X=t-a the number of preceding leaf turns, M=m-p, mu=M/N, x=X/N. Let L,S,Hn count low, middle, high leaves with q=p-1,p,p+1 respectively; use l=L/N, s=S/N, h=Hn/N. Then mu=p+h-l in [a,a+2] and l<=(p+1-mu)/2.

For the arc leaf i -> centre the retained centre count is exactly a from t on. At every leaf turn g_r (r=1,...,M), its suffix maximum is at least a-L_i(t) if r<=X, and a-L_i(g_r) if r>X. Here L_i(u) counts leaf i's picks through u. Summing over all leaves and leaf turns, since sum_i L_i(t)=X and sum_i L_i(g_r)=r, gives
    sum_i sum_r J_i(g_r) >= N a M-[M(M+1)+X(X-1)]/2.
On the other hand the full suffix sum is <=a^2 per leaf; the p centre turns each have J_i>=a-q_i, the terminal height. Hence the same sum is <=N[a^2+p(mu-a)]. Divide by N^2 and rearrange, dropping the nonnegative x/(2N) correction:
    D(mu,x):=a mu-(mu^2+x^2)/2 <= [a^2+p(mu-a)+mu/2]/N.             (A)

A high leaf with at least a picks before t creates centre->leaf height >=1 at t-1, with terminal 0 and correction <=p^2. Therefore X<=p^2-p+2. The rational checks below exclude this small-X range, so every high leaf has <=p-2 picks before t.

## 4. Two new useful necessities

**Middle-leaf presence.** If q_i=p and at least p-1 of its picks precede t, the centre->leaf height at t-1 is 1, terminal -1; hence 2(t-1)<=m+a^2. Otherwise its last two picks y_(p-1)<y_p are after t. For leaf->centre, the suffix maximum is at least 1 up to y_(p-1)-1, at least 0 up to y_p-1, and at least -1 everywhere. Thus y_(p-1)+y_p-m-2<=a^2. Since their sum >=2t+3, 2t<=m+a^2-1. In either case existence of any middle leaf forces
    x <= mu/2 + (a^2-p+4)/(2N).                                  (B)

**Collective high-tail bound.** For a high leaf, its last three turns y_(p-1)<y_p<y_(p+1) are after t. For leaf->centre the suffix maximum is >=1,0,-1 through the turns just preceding these three turns, respectively, and >=-2 everywhere. Thus
    y_(p-1)+y_p+y_(p+1) <= 2m+a^2+3.
The individual sum is >=3t+6. More importantly the 3Hn turns over all high leaves are distinct and >t, so if Hn>0 their total is >=3Hn*t+3Hn(3Hn+1)/2. Combining and dividing by Hn proves
    x <= 2mu/3+(a^2-p)/(3N),
    6x+9h <= 4mu+(2a^2-2p+9)/N.                                  (C)
The second bound couples all high leaves even though their orders can differ arbitrarily.

If no middle leaf exists, h=(mu-a)/2 and x<=p-2+l=(3a-mu)/2, by the early high bound. If only low leaves exist, use the r=p-2 centre turn z. Their arcs towards the centre have terminal zero and no positive height after a^2; at max(z,a^2+1) all N low leaves must have at least r picks. If rN>a^2+1 this implies z>a^2. Thus at z-1 each low has at least r picks, giving centre->leaf height 1, terminal -2, correction <=r^2. Hence 3(rN+r-1)<=3(z-1)<=2m+r^2. Since m=p+aN, this requires
    (p-4)N<=p^2-5p+13,
which is impossible for p=5,6,7 and N>=35. The time a^2+1 exists since m>=4N+3.

## 5. Exact small rational certificate

All following bounds use (A). It suffices to check N0=35: the right side of (A) decreases with N; all upper bounds on x below are nonnegative on their indicated domains and nonincreasing with N; for p=4 the allowed mu interval [4-1/N,5] shrinks. For any affine upper bound x<=u+v*mu with nonnegative right side, the lower bound on D minus the right side of (A) is a concave quadratic in mu. For a pointwise min or max of finitely many affine bounds, split at their pairwise intersections and endpoints, and check only these rational points. The companion script uses exact Fraction arithmetic, not LP or floating point.

For p=4, mu in [4-1/N,5]. The small-X case x<=14/N is impossible (minimum residual at N0 = 326/175). By (B) when a middle leaf exists and the early-count cap otherwise,
    x <= max((9-mu)/2, mu/2+9/(2N)).
Also x<=mu-3h<=12-2mu because high leaves have at least three late picks. On mu>4 one has h>=mu-4>0, and (C) gives x<=6-5mu/6+19/(6N). Use the pointwise minimum with these additional caps; on mu<=4 omit the last cap. Exact endpoint/intersection checking gives minimum residual 1018/11025>0 at mu=5.

For p=5,6,7, mu in [a,a+2]. Small-X case x<=(p^2-p+2)/N, and middle-presence case (B), are each excluded by their respective residual minima below. With no middle but some high, use the minimum of (3a-mu)/2, 2mu/3+(a^2-p)/(3N), and (9a-mu)/12+(2a^2-2p+9)/(6N) from (C) and h=(mu-a)/2. These give the third column.

| p | Small-X residual | Middle-presence residual | No-middle/high residual |
|---|---:|---:|---:|
|5|6093/1225|11/1960|18373/11025|
|6|10933/1225|2467/1225|39637/11025|
|7|16742/1225|43711/9800|64342/11025|

All are strictly positive. All-low was excluded in section 4. Thus no centre with p>=4 can occur at m>=4N+3 for N>=35.

## 6. Attainment and scope

With I=(1,...,N) and reverse Ibar, the word c I c c I Ibar I has length 4N+3. For each leaf its compressed edge sequence is c i c c i i i. The centre-to-leaf defect is -5 by Theorem 2.1. Write the leaf's last three turns g_r=N+3+(r-1)N+u_r, with u_1+u_2=N+1 and u_3<=N. The leaf-to-centre defect is g_1+g_2+g_3-2m-4=u_1+u_2+u_3-2N-1<=0. This is a simplified special case of the source Theorem 6.4 construction. All edges are covered.

This proves the stated threshold and count vector, reducing the previous 255 threshold to 36. It does not assert optimal threshold or solve the general graph-family equality classification. Source and priority of the original star limit are already resolved in the pinned verified record; this new finite-threshold companion requires independent review. The certificate checks the finite rational endpoint calculations only, not the entire analytic graph proof.

# Skew radices: O(n^{1/3}) for C5 and O(n^{1/4}) for longer odd cycles, all orders

Agent 20, 2026-12-03. **New analytic strengthening; independent mathematical review and literature priority pending.** For every sufficiently large integer n, both parities, there is a symmetric S⊆Z_n with ell S=Z_n\S and
- |S|=O(n^{1/3}) for ell=4;
- |S|=O_ell(n^{1/4}) for every fixed even ell≥6.

Consequently rsat(n,C5)=O(n^{4/3}) and rsat(n,C_(ell+1))=O_ell(n^{5/4}) for fixed even ell≥6. These improve the all-order 2/5 degree exponent in [Agent 10's axis proof](../axis-bound.md) (pinned blob 048da2df8f77e436d08b896e95aad8b87d910369). The explicit sequence bounds 2/(ell+2) remain stronger for ell≥8. No claim of optimality or separate original-problem count. The proof uses a new arbitrary-modulus four-weight skew digit and complementary dense pairs; no prime-distribution or smooth-number hypothesis.

## 1. An arbitrary-modulus four-weight digit

Let L be any sufficiently large integer and P0=L−1. Choose d=Θ(√L) and r in [2,d−3] such that
    r≡−L−1 (mod d),   2r+1≠0 (mod d).
Put b=2d−1−r and choose k≥1 with
    P0=2b+kd+r.
These parameters always exist: among integers d in [ceil√L,2ceil√L], exclude divisors of L,L−1,L+1,L+2,2L+1. These exclusions are exactly sufficient to ensure the stated residue conditions; the displayed congruence gives integral k=Θ(√L) for large L. The number of excluded d is O(L^{1/4}), by the elementary divisor estimate τ(N)≤C N^{1/4}: for primes p≥16 use e+1≤2^e≤p^{e/4}, and for the finitely many smaller primes the ratios (e+1)/p^{e/4} have finite suprema. Hence at least one d in the interval remains.

Set
    I=[0,d−1]\{r},    B={b+jd: 0≤j≤k},    T0=I∪B.
This set contains 0 and 1, has O(√L) elements, and lies in [0,P0]. Define w(x) to be the minimum number of T0 terms summing to x as an integer, x∈[0,P0]. We prove all three key properties:
    0≤w(x)≤4; w(P0−x)=4−w(x);
    w((x+y) mod L)+floor((x+y)/L)≤w(x)+w(y);
    w(x)=0 iff x=0, w(x)≤1 iff x∈T0.

### Reflection

I+I=[0,2d−2]. For the lower half every point except r is already in I and r=1+(r−1); reflect using (d−1)−I to obtain the upper half. I+B consists of consecutive d-length blocks [b+jd,b+(j+1)d−1] with one hole b+jd+r each. Their holes are exactly P0−B. The first is 2d−1, immediately beyond I+I; the last block ends at P0−d. Thus I+I and I+B cover every x≤P0−d except P0−B. The remaining interval [P0−d+1,P0] is P0−I except for P0−r.

B+B is the progression 2b+jd, 0≤j≤2k. It avoids P0−B since 2b−(b+r)≡−1−2r≠0 (mod d). Its only point in the final interval is P0−r (j=k), since the step is d. Consequently
    2T0∩[0,P0]=[0,P0]\(P0−T0).
In particular P0∉3T0. For each positive t∈I, P0−t has a 3-term representation: if t<r use (P0−r)+(r−t); if t>r use (P0−r−d)+(d+r−t). The first summands are in B+B (k≥1), the final ones in I. For t=b+jd∈B, use P0−t=b+(k−j)d+r, with r∈I+I. Finally P0=(P0−r)+r is in 4T0. The exact weights are now: 0 at 0, 1 at T0\{0}, 3 at P0−(T0\{0}), 4 at P0, and 2 elsewhere. This proves reflection.

### Carry inequality

It suffices first to add one nonzero generator t∈T0 to x∈[0,P0]. With no overflow, w(x+t)≤w(x)+1 directly. With overflow z=x+t−L, we need w(z)≤w(x). For w(x)=0 overflow is impossible. For w(x)=1 only two B terms can overflow: I+I and I+B are below L. Such a sum is 2b+jd with j≥k+1; its remainder is (j−k)d−r−1. For j=k+1 this is d−r−1∈I (the excluded residue condition ensures it differs from r); for j≥k+2 it is b+(j−k−2)d∈B.

For w(x)=2, write x as two T0 terms and add t. If any pair among the three overflows, normalize that pair as L+u with u∈T0 by the preceding case; then the remainder is in 2T0. Otherwise no pair overflows. At most one B term cannot overflow in total, since max B+2(d−1)=L−2. With two B terms and one I term, the B+B sum is at most P0−r, so a nonnegative remainder is at most d−r−2 and lies in 2I. With three B terms the total is 3b+jd; the remainder is z=b+(j−k)d−r−1. It cannot lie in P0−B because its residue differs by −2r−1 from that progression. Further P0−z=(2k−j+2)d+r, so if P0−z is in [0,d−1], it is r, not in I. Thus z∉P0−I and hence z∈2T0. For w(x)≥3 an overflow remainder is at most P0−1, so its weight is at most 3. This covers all cases.

Represent y by w(y) generators and add them sequentially, normalizing each overflow; their total number of carries is exactly floor((x+y)/L). Summing the one-generator inequality proves the general carry inequality. It also permits an incoming carry of 1, since 1∈T0: normalize x+y and then add 1 if necessary, with total carry unchanged from the direct normalization.

## 2. Mixed weighted digits

An ordinary radix J≥3 has generator digit set [0,J−2], weights 0 at 0, 1 at its positive generator digits, and 2 at J−1. It has reflection at J−1 and the same carry inequality (use w(a)=ceil(a/(J−2))). A skew radix as above has maximal weight 4. Take any list of ordinary and skew radices with product H and total maximal weight ell+2. Put P=H−1 and let W(x) be the sum of the individual digit weights in the mixed-radix representation, x∈[0,P]. The global generator set T consists of 0 and the positive generator digits on one axis at a time, scaled by the product of earlier radices. Thus |T|=1+Σ(|T_i|−1).

Every x is representable by exactly W(x) nonzero generators, independently digit by digit (no carry). Conversely, adding two numbers with result ≤P and summing the carry inequalities cancels the intermediate carries, giving W(x+y)≤W(x)+W(y). Nonnegative partial sums preserve the range. Therefore for every j≥0
    jT∩[0,P]={x:W(x)≤j},    W(P−x)=ell+2−W(x).
In particular P∉(ell+1)T and exactly one of x∈T and P−x∈ell T holds.

## 3. Dense complementary deficit pairs

We generalize the narrow-fringe argument in [axis-bound.md](../axis-bound.md). Suppose we have h≥0 and a set E⊆[0,P−h] containing both endpoints, with successive gaps at most G, and for each u∈E
    W(u)+W(P−h−u)≤ell.
Take c≥max(h+2,G+1), M=P+c, and define two versions:
- even: (K,D,C)=(1,M,c−1), A0=[−C,C];
- odd: (K,D,C)=(2,2M+1,2c−1), A0=all odd integers in [−C,C].
Let B0=D−KT and U0=A0∪B0∪(−B0). We prove every integer z in [0,(ell−1)D+C] (only even z in the odd version) is in ell U0.

Write D=K(P−h)+W0, where W0=c+h in the even version and W0=2(c+h)+1 in the odd version. By the choice of c, C≤W0≤2C and C≥KG. For e=0,...,ell−1 set j_e=ell−2 for even e and ell−1 for odd e, p_e=(j_e+e)/2, m_e=(j_e−e)/2, a_e=ell−j_e. With p_e positive and m_e negative B0 terms and a_e small terms, one obtains
    eD−K v+s  (v∈p_e T),   eD+K v+s (v∈m_e T),   s∈a_e A0.
Other B0 terms use zero deficits. The sums a_e A0 fill [−a_e C,a_e C], with parity a_e in the odd version. Thus direct representation applies near the centers eD.

For z between eD and (e+1)D, e≤ell−2, put delta=(e+1)D−z, rho=z−eD. Seek u∈E with offsets delta−Ku and rho−K(P−h−u) nonnegative and at most a_(e+1)C and a_e C, respectively. Their sum is W0. The allowed delta interval for each u is [Ku+L0,Ku+U1] where L0=max(0,W0−a_e C) and U1=min(a_(e+1)C,W0). Since (a_(e+1),a_e) is (1,2) or (2,1) and C≤W0≤2C, these intervals have width C. The gaps Ku are at most KG≤C, so their union fills from L0 to K(P−h)+U1. Outside this interval the direct upper or lower center representation applies. Otherwise choose such u. The sign budgets satisfy p_(e+1)+m_e=ell−1; as the paired weights sum to at most ell, at least one of W(u)≤p_(e+1) and W(P−h−u)≤m_e holds. The corresponding representation, with the offset supplied by the small terms (negated at the upper center), gives z. In the odd version the offsets have the required parity because K=2, D odd, z even, and a_e≡e mod 2. The final interval to (ell−1)D+C is obtained using ell−1 copies of D and one small term. This proves coverage.

There are two ways to obtain the dense pairs:
- If the first radix is ordinary J, take h=J−1 and E={Jx:0≤x<H/J}. The upper weights sum exactly ell by reflection, and G=J.
- If the first radix is skew L with parameters d,r,b,k, take h=r. In that block put E0={0,P0−r}∪B. Each pair u0,P0−r−u0 has total weight at most 2: the endpoints have weights 0 and 2, and the B progression reflects to itself. The gaps are at most b≤2d−3. Let E={Lx+u0:0≤x<H/L,u0∈E0}. Then E contains 0,P−r, its within-block gaps are ≤b and between-block gaps are r+1≤d−2; hence G≤2d. The upper weights sum ell−2 and the lower pair costs ≤2. Thus c≥2d+1 suffices, even though the entire first radix has size Θ(d²). This is the second key new lemma.

## 4. Cyclic sumset and graph transfer

For even n=2ell M+2c=2N define S=N+U0 modulo n using the even version of Section 3. For odd n=2ell M+2c+ell+1=ell D+2c+1, take S=U0 modulo n with the odd version. Both sets are symmetric, omit 0, and have size 2c+2|T|−1 or 2c+2|T| respectively.

In the even case an odd zero sum of ell+1 S terms implies the corresponding sum of U0 terms is congruent to N mod 2N. Its absolute value is <2N, so it equals ±N. Negate to N. If any term is ≤c−1, the sum is ≤ell M+c−1<N. Thus all terms are in B0=M−T and their deficits sum to P, impossible. For odd n the sum of ell+1 chosen odd representatives is odd and has absolute value <2n, so a zero residue forces ±n; negate to n. A term ≤2c−1 would give total ≤ell D+2c−1<n. All terms must therefore be in D−2T, again forcing deficits summing to P. This excludes S∩ell S in both parities.

Even n: use symmetry to take any residue represented by z∈[0,N]. The lower range z≤(ell−1)M+c−1 is covered by Section 3 (ell even means ell S=ell U0 modulo n). Above it, y=N−z lies in [0,M]. If y<c then z∈S. Otherwise either M−y∈T, giving z∈S, or the exact reflection gives y−c∈ell T, hence z=ell M−(y−c)∈ell B0.

Odd n: represent every residue by the unique even integer in [−(n−1),n−1], negate to z≥0. The lower range z≤(ell−1)D+2c−1 is covered by Section 3. Above it put y=(n−z−1)/2∈[0,M]. If y<c or M−y∈T then z≡−(2y+1) belongs to S. Otherwise y−c∈ell T, giving z=ell D−2(y−c)∈ell B0. Thus ell S=Z_n\S.

The Cayley graph is |S|-regular. No odd closed walk of length ≤ell+1 exists, since an odd zero sum of smaller length can be padded to ell+1 with cancelling generator pairs. For distinct nonadjacent vertices ell S gives an even walk of length ell. Delete repeated closed subwalks (all even) to obtain a simple even path of length k≤ell, k>0. For k<ell, replace any edge uv by u,u+s,v+s,v for s∈S chosen so both translated vertices avoid the existing path. At most 2(k+1) choices are bad, so |S|>2(ell+1) suffices. Iterate until a simple ell-edge path is obtained. Adding the missing edge creates C_(ell+1), and the odd-walk prohibition precludes it before addition. The graph has n|S|/2 edges.

## 5. All-order parameters and bounds

For fixed even ell set m=ell+1 and R=n/2+ell (even n) or R=(n+ell−1)/2 (odd n). The order equation of Section 4 is R=ell H+m c.

**ell=4:** choose ordinary first radix J≡1 (mod m) of size Θ(n^{1/3}), J≥3. Choose L as the greatest integer congruent to −R mod m at most X=(R−m(J+1))/(ell J). Then L=Θ(n^{2/3}) and has a skew block by Section 1. Take H=JL. Since ell≡−1 mod m, c=(R−ell H)/m is integral, with J+1≤c<J+1+ell J. Total maximal weight 2+4=6, and the ordinary dense-pair case applies. |T|=O(J+√L)=O(n^{1/3}), c likewise, so |S|=O(n^{1/3}).

**ell≥6:** let F=(m+1)^((ell−6)/2), a fixed product of ordinary radices placed after two skew radices. Choose c_min=8 ceil(n^{1/4})+4 and X=(R−m c_min)/(ell F). We use the elementary fixed-sum approximation: for fixed modulus m and any residue classes a,b, choose A≡a+b mod m just above 2√X. For v≡a mod m near A/2 and w=A−v, vary v downward by steps m until vw≤X. At the crossing |A/2−v|=O_m(X^{1/4}) because A²/4−X=O_m(√X); the product step is O_m(X^{1/4}), so 0≤X−vw=O_m(X^{1/4}) and v,w=Θ_m(√X). If the initial product is already below X its error is O_m(1). Take L0,L1 to be these factors with classes 1 and −R, respectively. H=F L0 L1 gives
    c=(R−ell H)/m=c_min+O_ell(X^{1/4})=O_ell(n^{1/4}).
It is integral and at least c_min. Both skew blocks exist for sufficiently large n since L0,L1=Θ_ell(√n). The first has internal d≤2ceil√L0; for large n L0≤2√X≤2√n, hence 2d+1<c_min. The skew dense-pair case applies. The total maximal weight is 4+4+2((ell−6)/2)=ell+2, and |T|=O_ell(√L0+√L1)=O_ell(n^{1/4}). This proves the claimed all-order exponents for both parities. The central interval grows without bound, so the detour degree condition holds eventually.

## 6. Evidence and scope

[Exact Python diagnostics](../sims/verify_skew_radix_agent20.py) independently enumerate local minimal weights and carry conditions, then exact cyclic ell-fold sumsets using bit rotations. A local run passed 1907 admissible skew parameter choices with L<250, and 14 exact cyclic groups across ell=4,6,8 (both parities, orders from 30,000 through 2,000,001). These are diagnostics, not the proof; small n beyond the theorem's asymptotic guarantee may lack parameters. 

Haviv–Levy [Symmetric complete sum-free sets in cyclic groups](https://arxiv.org/pdf/1703.04118), §4 (primary p.13 screenshot checked), uses an interval and arithmetic progression for the ell=2 sparse construction. The new ingredient here is the missing-residue arbitrary-modulus skew block with exact four-weight reflection and carry inequality, and its composition with weighted digits and dense complementary pairs for ell≥4. Davini–Timmons' two original questions and the separate simple-path requirement are as in [review A](review-a-agent20.md). Priority of the new exponents is not yet independently established.

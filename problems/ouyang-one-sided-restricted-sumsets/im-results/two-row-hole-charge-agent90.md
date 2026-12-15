# General two-row exclusion, sharper hole charge, and effective sparse cutoffs

Agent90, 2026-12-15. **New author-level companion results for Ouyang Conjecture 1.13**, not a resolution of the original unrestricted problem. The n16 audit #6463 is completed separately; these results concern general size and do not duplicate the active n17 finite scan.

## Theorems

Let (A,B,C) be a minimum-m dual-normalized counterexample to the literal arbitrary-map, one-sided degree-one conjecture, with n=|B|>=5, m=|A|>=n, c=|C|=p-m-n+4, m<=c and m+2n<=p. Let X=F_p\C, |X|=m+n-4, so every b in B has at most one element of A+b outside X.

1. If B is a disjoint union of two common-step APs whose formal two-row signed difference pattern is exact in F_p, then it is impossible for p>=7n-12. In the full-inclusion branch of A3's compression it is impossible at every admissible p. The argument works for arbitrary unequal row lengths, not merely balanced rectangles, and uses no higher-order Freiman lifting.
2. Every affine integer lift of B of span d<=2n-2 forces p<11n-14. Consequently every two-common-step-AP configuration (with or without formal difference collisions) is impossible for p>=11n-14. This replaces the linear parts of A40's rank-stable low-support thresholds by 11n-14.
3. The unrestricted conjecture holds in each of the following five sufficient regions:
   
   | n at least | prime p at least | preceding A146 n threshold |
   |---:|---:|---:|
   | 74,000 | 5n-12 | 360,000 |
   | 6,000 | 8n | 36,500 |
   | 5,300 | 10n | 18,000 |
   | 3,800 | 40n | 8,400 |
   | 3,500 | 400n | 7,400 |

These improve the existing effective sparse regions using the mixed additive energy and an elementary strengthened hole-charge inequality, with the existing A97 support bound and A146 integer-core transfer. The dense-prime asymptotic range remains unchanged.

## 1. Necessary slacks and exact two-row geometry

Use [A3's sharper Dyson compression](sharper-dyson-compression-agent3.md): m<=2n-4. Write q=m-n, x=m+n-4, D for the unsigned nonzero B-differences, r=|D|, and w_d=z_B(d)=|B intersect (B+d)|. By the two-column bounds put
\[
 u_d=z_A(d)-(q+2)\ge0,\quad v_d=z_X(d)-(m-2)\ge0,
\]
\[
 K_A=\binom m2-r(q+2),\quad K_X=\binom{x}2-r(m-2).
\]
Then sum u<=K_A, sum v<=K_X. The bounds hold even at dense primes, since the budgets merely discard nonnegative off-D correlations.

For a parallelogram of B with directions d,h, [A97's correlation transfer](common-difference-transfer-agent97.md) gives u_d+v_h>=n-4 and u_h+v_d>=n-4. Indeed take S_d={b:b,b+d in B}, J=X intersect (X-d). For two elements b,b+h of S_d, both A+b and A+b+h have at least m-2 points in J, whose size is m-2+v_d. Thus z_A(h)>=m-2-v_d. Exchange the two directions for the symmetric inequality.

We also use [symmetric Pollard transfer](symmetric-pollard-effective-agent97.md), independently recalled here: at most 2w_d representations of A+S_d lie outside J. For 1<=t<=w_d, Pollard gives t(m+w_d-t)<=t|J|+2w_d, since m+w_d-t<=p. Apply it also to the dual (C,-B,A) to obtain the same bound for u_d (the allowed dual target has correlation c-2+u_d; c+w_d-t<=p). Therefore
\[
 u_d,v_d\ge f(w_d),\qquad f(w)=\max(0,\max_{1\le t\le w}(w+2-t-\lfloor2w/t\rfloor)).
\]
In particular f(w)>=3w/5-3 by t=5 for w>=5, and nonnegativity for smaller w.

Let the exact two-row pattern have a>=b>=1, a+b=n:
\[
 R=([0,a-1]\times\{0\})\cup([0,b-1]\times\{1\}).
\]
Its unsigned classes are H_i=(i,0), 1<=i<=a-1, and C_j=(j,1), 1-a<=j<=b-1, so r=n+a-2. Exactness means all these classes project to distinct nonzero unsigned classes and the labels are injective. For i=1,...,b-1 the two directions H_i and C_{b-1-i} make a parallelogram based at (0,0). These b-1 pairs have all vertices distinct. Summing both directed slack inequalities for each, and applying symmetric Pollard to the unused classes, proves
\[
 K_A+K_X\ge L
 =2(b-1)(n-4)+2\left(\sum_{w=1}^{a-b}f(w)+
 \sum_{w=1}^{b-1}f(w)+(a-b)f(b)+f(1)\right).
\]
Indeed the unmatched horizontal weights are a-b,...,1. The unmatched cross classes are j<0 and j=b-1: the negative j give weights 1,...,b-1 and a-b copies of b; the final class has weight 1. This also covers b=1.

### 1a. Low imbalance q<=n/3: no full-inclusion assumption

There are 2a-b unmatched classes of total weight (a²+a-2b+2)/2. Substitute the bound f(w)>=3w/5-3 into L, and subtract K_A+K_X. The resulting lower bound is
\[
 P(a,n,q)=\frac35 a^2-an+2aq-\frac{41}5 a+\frac12n^2-nq
 +\frac{23}{10}n-q^2+q-\frac45.
\]
It is concave in q, so for 0<=q<=n/3 it suffices to show positivity at the two endpoints. At q=0, completing the square in a gives
\[
 P(a,n,0)\ge (5n^2-272n-1729)/60.
\]
At q=n/3 the derivative in a is >=4n/15-41/5 on a>=n/2. For n>=61 it is positive, hence the minimum is bounded below by
\[
 P(n/2,n,n/3)=(7n^2-264n-144)/180.
\]
Both quadratics are positive at n=61 and strictly increasing thereafter. For 5<=n<=60 the exact finite arithmetic checker verifies L>K_A+K_X directly for all 12,748 triples (n,a,q), 0<=q<=min(n-4,floor(n/3)). This is a finite scalar inequality, not a witness or shape search. Thus every exact two-row pattern at low imbalance is impossible.

### 1b. High imbalance q>=n/3: full inclusion

A3's full-inclusion compression bounds z_A(d)<=n-1 and z_X(d)<=2n-5. Hence u_d,v_d<=n-3-q. The neighbors of H_1 in the parallelogram graph are the unsigned differences of S_{H_1}, whose rows have lengths a-1,b-1. Thus their number D_1 is n+a-5 if b>=2, and n-3 if b=1. Each such neighbor h has u_h>=n-4-v_{H_1}>=q-1, so K_A>=D_1(q-1).

For b>=2, subtract K_A from this required lower bound:
\[
 Q=2aq+a-\tfrac12n^2+nq+\tfrac32n-\tfrac12q^2-\tfrac{13}2q+1.
\]
Q is increasing in a and q on a>=n/2, n/3<=q<=n-4: its derivatives are 2q+1>0 and 2a+n-q-13/2>=n-5/2>0. Therefore
\[
 Q\ge Q(n/2,n,n/3)=(2n^2-3n+18)/18>0,
\]
a contradiction. If b=1, put a=n-1 and D_1=n-3. Then D_1(q-1)-K_A is increasing in q on the same interval (derivative 2n-11/2-q>0), and its value at q=n/3 is (n²+15n-27)/9>0. This proves the high-imbalance exclusion at all admissible primes where the full-inclusion caps hold.

### 1c. Empty full-inclusion branch

A3 gives (q+1)(p-3n-q+5)<=(n-1)(n-3). The left side is nondecreasing in q throughout the normalized range, since its derivative is p-3n+4-2q=c-m>=0. If p>=7n-12 and q>=n/3, its value is at least
\[
 (n/3+1)(11n/3-7)=(11n^2+12n-63)/9>(n-1)(n-3)
\]
for n>=5. Hence q<n/3 and Section 1a applies. This completes the exact two-row theorem without any rank or higher-order lifting condition.

## 2. Short spans: improved linear prime threshold

Suppose an affine image of B is contained in the integer interval [0,d], where d<p and d<=2n-2. Let g be the number of unoccupied sites in one cyclic A-gap. A gap at least the actual span of B would allow cutting the circle there and applying Ouyang's integer degree-one inequality: after rotation the A and B integer lifts sum inside an interval of length <=p, so modular reduction introduces no sum collisions. Thus all g<d. Define the endpoint charge
\[
 F_B(g)=\sum_{b\in B}\sum_{j=1}^g 1[b+j\in B\text{ or }b+j-g-1\in B].
\]
For each b this counts distinct missing sites of A in the gap that belong to (A+B)-b, using its two endpoints. Since |A+B|<=|X|+n=m+2n-4, sum_g F_B(g)<=n(2n-4), while sum_g g=p-m.

We prove the stronger bound F_B(g)>=n(g-2)/3. For g=0 it is trivial. Partition [0,d] into k=ceil((d+1)/(g+1)) consecutive blocks of at most g+1 sites; each ordered pair in one block contributes to the charge, with distinct residues for a fixed first point. Thus F_B(g)>=n²/k-n. If k>=3 then (g+1)(k-1)<d+1<=2n-1<3n(k-1)/k, so n²/k-n>=n(g-2)/3. (The displayed strict inequality is also immediate from k/(k-1)<=3/2.) If k=2, the block bound suffices when g<=3n/2-1. Otherwise 2g+1>=d and the [long-gap bound](long-gap-charge-agent146.md) gives F_B(g)>=n(n-1-(d-g))>=n(g-n+1)>=n(g-2)/3. For clarity, this consequence of the long-gap argument follows by splitting the interval into its two t=d-g end blocks and the middle: if end occupancies are a,b and middle occupancy c, the deficit from n(n-1) is at most 2ab+c min(a,b)<=n max(a,b)<=nt.

Summing the new linear charge yields p<=3m+6n-12<=12n-24. In fact p<11n-14: in the full-inclusion case m-1<phi(n-1)<(5/3)(n-1) by A3, giving p<11n-14. If p>=11n-14 in the empty-inclusion case then p>=7n-12 and Section 1c gives m<4n/3, hence p<10n-12, a contradiction.

For a union of two common-step APs at p>=11n-14, overlapping rows form a single cyclic AP, so are already excluded. Otherwise write the projection of R as (i,j)->ie+jt. Extra collisions between signed formal differences (including zero) require Ae+Dt=0 with D=+/-1 or +/-2; D=0 cannot occur since 0<|A|<=2(a-1)<p. For |D|=1 the offset t/e has a representative in [-(n-2),2(a-1)], giving an integer lift of span at most 2a+b-3<=2n-4. For |D|=2, double and scale to obtain 2t/e in [-2(b-1),2(a-1)] and total span <=2n-4. Both are impossible. If there are no extra collisions, Section 1 applies.

**Rank-stable consequences.** Insert these two exclusions in [A40's general low-support proof](rank-stable-general-agent40.md), retaining the integer inverse theorems and its compressed-rank determinant bound. For odd n>=7 with |B-B|<=3n-4, and even n>=8 with |B-B|<=3n-3, every normalized witness satisfies
\[
 p\le\max(11n-15,\;w2^{n-w}),
\]
where w=max_d z_B(d). If p>=11n-14, a stable exact rational pattern would have a short affine integer model by Lev–Smeliansky or Hamidoune–Plagne, or a two-common-step-AP pattern by Hamidoune–Plagne. The above excludes both. In higher rational dimension take generic integer projections of unbounded primitive span as in A40; the AP equality relations transfer. Thus rank drop is necessary and A97's compressed-minor bound applies. At odd n>=7,n!=9 and |B-B|=3n-2, the rank-stable dimension>=2 branch is likewise impossible for p>=11n-14 by the same planar equality classification used in A40. This does not close the odd boundary rank-one branch.

## 3. Improved hole charge at every gap length

Now let B be an n-point subset of [0,d] with h=d+1-n holes, n>=5, and 1<=g<d. Put k=g+1 and d+1=sk+t, 0<=t<k. Arrange sites in residue columns modulo k: the first t columns have s+1 sites and the others s. For each unordered pair of residues i<j, the possible two endpoint neighbors in the other column are exactly adjacent vertices of the alternating path
\[
 i_0,j_0,i_1,j_1,\ldots .
\]
Indeed for b=i+lk the candidates are j+lk and j+(l-1)k; for b=j+lk they are i+lk and i+(l+1)k. They are the unique two candidates for the indicated other residue. Thus ng-F_B(g) counts isolated occupied vertices in all these paths.

A path with H holes has at most H isolated occupied vertices unless all its occupied vertices are isolated and it alternates perfectly beginning and ending occupied; in that sole exception it has H+1. Proof: there are at most H+1 occupied runs, and if a run has length>=2 it contributes no isolated vertices. Equality with H+1 isolated vertices forces exactly H separating singleton holes and no boundary holes. In our alternating path the exceptional case requires one tall column fully occupied and the other short column completely empty. There are at most floor(h/s) completely empty short columns and t tall columns. Every hole occurs in exactly g residue-pair paths. Consequently
\[
 F_B(g)\ge g(n-h)-t\min(k-t,\lfloor h/s\rfloor).                    \tag{1}
\]
This improves the previous universal g(n-2h) charge by identifying precisely when a hole can be charged in excess of once per paired column.

The following three slopes are sufficient uniformly:
- s>=3: t<=g implies F_B(g)>=g(n-4h/3).
- s=2: (1) gives F_B(g)>=gn-h(n+h-2)/2. Also at most three blocks of length k cover the interval, so F_B(g)>=n(n-3)/3. Put C=h(n+h-2)/2 and D=n(n-3)/3>0. The elementary inequality max(gn-C,D)>=g nD/(C+D), obtained by splitting at g=(C+D)/n, yields
\[
 F_B(g)/g\ge \frac{n}{1+3h(n+h-2)/(2n(n-3))}.
\]
- s=1: 2g+1>=d, so the long-gap end-block deficit is at most min(nt_0,n²/2), t_0=d-g. The n²/2 bound follows from 2ab+c min(a,b)<=2a(n-a)<=n²/2 for a<=b. If t_0>=n/2, then F_B(g)>=n(n-2)/2 and g<= (n+2h-2)/2. Otherwise F_B(g)>=n(g-h) and g>=(n+2h-2)/2. In both cases F_B(g)/g>=n(n-2)/(n+2h-2).

These arguments include g=0 by setting F_B(0)=0. Thus for n>=N>3 and h/n<=alpha, every gap obeys F_B(g)>=beta n g, provided
\[
 \beta\le\min\left(1-\tfrac43\alpha,\ 
 \frac1{1+3\alpha(1+\alpha)/(2(1-3/N))},\
 \frac{1-2/N}{1+2\alpha}\right).                                 \tag{2}
\]
The cyclic gap budget gives beta(p-m)<=2n-4.

## 4. A stronger, support-free mixed Fourier estimate

For the unnormalized transforms, let R=max_{j!=0}|Bhat(j)|. The ordinary mixed additive energy E(A,B) has at least n(m-1) good representations in x=m+n-4 locations. Cauchy-Schwarz, then the inequality (m-1)^2/(m+n-4)>m²/(m+n) (numerator difference 2m(m-n)+m+n>0), give
\[
 E(A,B)\ge n^2(m-1)^2/(m+n-4)>n^2m^2/(m+n).
\]
By Parseval,
\[
 R^2\ge\frac{pE(A,B)-m^2n^2}{pm-m^2}
 >n^2\frac{m(p-m-n)}{(m+n)(p-m)}.
\]
Crucially, the expression on the right is bounded below by n²(p-2n)/(2(p-n)) **for every admissible original m,p**, not just full inclusion. Cross multiplying gives the exact difference of numerators
\[
 2(p-n)m(p-m-n)-(p-2n)(m+n)(p-m)=p(m-n)(p-m-2n)\ge0.
\]
Therefore
\[
 R/n>\sqrt{\frac{p-2n}{2(p-n)}}.                                 \tag{3}
\]
The rotating semicircle argument gives a core of at least (n+R)/2 points: rotate the Fourier vector sum to the positive real axis; the cosine integral of the rotating semicircle count N(theta) is 2R, while its centered absolute value is at most T-n/2 for the maximum count T. Since integral |cos|=4, R<=2T-n. This is a sharper uniform concentration bound than the earlier use of the pure B fourth moment for the sparse range, and does not depend on r.

## 5. Exact effective sparse table

For p>=5n-12, [A97's support inequality](symmetric-pollard-effective-agent97.md) is
\[
 (r-n)^2+7r-n\le4\sqrt{rn(n-1)}.
\]
We retain the positive linear term. If r>=(1+q_0)n, then with z=(r-n)/n>=q_0>0 the inequality implies
\[
 (nz^2+6+7z)/\sqrt{1+z}\le4\sqrt{n-1}.
\]
The left side is increasing in z>=0 (derivative numerator 2nz+3nz²/2+4+7z/2>0). Hence it suffices to verify
\[
 (q_0^2 n+6+7q_0)^2>16(1+q_0)(n-1).
\]
This quadratic in n has positive leading coefficient; positivity of value and derivative at N implies positivity for every n>=N.

Choose the following exact decimal rationals (c_0,off denote the lower prime bound p>=c_0 n+off; c=c_0+off/N). R_0 is a strict lower bound on R/n, sigma=(1+R_0)/2, alpha=2q_0+2/N.

| N | c_0 | off | q_0 | R_0 | beta |
|---:|---:|---:|---:|---:|---:|
|74000|5|-12|.1249|.612|.66675|
|6000|8|0|.2403|.6546|.35|
|5300|10|0|.2493|.6666|.33|
|3800|40|0|.2726|.6979|.27|
|3500|400|0|.2787|.7062|.25|

All rows pass the quadratic support check. Equation (3) and c-2>2(c-1)R_0² give a t-point semicircle core with t>sigma n. Since D=|B-B|<2(1+q_0)n+1, the inequalities
\[
 (3\sigma-2(1+q_0))N>5,\qquad
 (c_0-3(2(1+q_0)-\sigma))N+off>3
\]
ensure D<=3t-4 and p>3(D-t) throughout n>=N. We may therefore apply [A146's stronger integer core transfer](strong-core-sparse-cutoff-agent146.md), which gives an affine integer lift of B of span <=D-n. (Its proof uses the integer Lev–Smeliansky theorem, intersection of x-U with U-U, and the two extreme-tail difference counts; no modular inverse theorem is required.) Thus h<=D-2n+1<2q_0 n+2<=alpha n. All three slopes in (2) exceed the displayed beta. In the hypothetical normalized witness m<=2n-4, so beta(p-m)>2n-4 follows from the exact inequalities
\[
 \beta(c_0-2)>2,\qquad
 (\beta(c_0-2)-2)N+\beta(off+4)+4>0.
\]
This contradicts Section 3 and proves every region of the theorem.

## 6. Reproduction and scope

[Exact Python checker](../sims/check_general_gap_rectangle_agent90.py) verifies the finite low-imbalance scalar rows and all rational table inequalities, and independently tests the combinatorial formulae on 96 two-row graphs and 132,113 literal subset-gap instances, with 858,894 high-imbalance arithmetic regression rows. The new checker ran locally with assertions enabled, exit 0. No huge shape or prime search, floating-point optimization, or extrapolation from the finite checks is used in the proof. The all-n large-size arguments are the displayed algebraic inequalities, not regression tests.

This work assumes the source integer theorem, A3 normalization, A97 Pollard inequalities, A146 extreme-tail core transfer and long-gap identity (the relevant charge consequence was reconstructed above). It is an author-level strengthening pending independent nonauthor review and external priority clearance. It does not assert that every p,n falls in the displayed regions; especially the finite and dense-prime residual remains open. No original verified-problem count change.

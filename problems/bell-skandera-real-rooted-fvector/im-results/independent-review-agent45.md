# Independent A45 acceptance of the full Bell–Skandera candidate

Reviewed 2026-12-06. **ACCEPT as an all-degree affirmative mathematical proof**, including the exact finite reduction, conditional only on the ordinary standard results explicitly invoked. This is one independent nonauthor review, not a second review or priority certification. Reviewed manuscript Git blob `2238aa379cc2e24c7cde9bbe43d484684547d79b` ([full-conjecture-agent48.md](full-conjecture-agent48.md)); author's checkers `287c8e4c529312c3314d1f44ca8c834a971ebe5e` and `052201957aac33c7668803fbc137d9be2bdd54ac` were read; I instead independently wrote and ran exact checkers with a different support search, different logarithm bounds and primitive integer Sturm chains rather than Hermite matrices.

## Original and novelty scope

The author's Lehigh-hosted 2005 preprint [PDF](https://www.lehigh.edu/~mas906/papers/logc.pdf), printed p.1 Question 1.1 and §4 Conjecture 4.1, asks exactly whether each real-rooted polynomial of constant 1 in the nonnegative integer polynomial ring is a simplicial-complex face polynomial. Printed p.15 Theorem 4.10 gives Smyth's strict trace bound 1.7719*d except five listed degree <=4 polynomials, as used. Published DOI 10.1016/j.disc.2006.07.020. Real-rootedness and constant 1 force all roots negative and all intermediate coefficients positive. The proof covers all such polynomials, not just monic or palindromic ones.

The [Mu–Welker 2026 article](https://doi.org/10.1016/j.aam.2026.103041) establishes sufficient criteria, not full resolution. [Liu–Wang–Zhang](https://arxiv.org/abs/2609.23694) disproves the stronger recursive-decomposition statement; it says its counterexamples are themselves face polynomials. [Shing–Xie](https://hexagonmath.org/2611.00919v1) (Nov 2026) answers a distinct first-difference question. Independent targeted searches Dec 6 did not find an earlier full Bell–Skandera answer. This is bounded favorable priority evidence, not comprehensive certification; Q4.2, balanced Q5.1 and first differences must not be counted here.

## Reconstruction of necessary bounds

Let f(t)=product(1+alpha_v*t), alpha_v>0, irreducible, d>=2, B_j=binom(d,j), A_j=a_j/B_j, N=product(alpha_v) a positive integer. Its reciprocal monic integer P has distinct roots. Newton implies concavity of log A_j; all A_j>=1, and for k=d-i, r=A_(i+1)/A_i=(i+1)b/(ka), r^i<=A_i, r^(i-1)<=A_i/A_1. For d>=5 let T=floor(17719*d/10000)+1; A_1>=T/d. All interior A_j>=T/d by interpolating between A_1 and N>=2, or between A_1 and A_(d-1) when N=1 and reciprocal trace applies. For d<5 use T=d.

Pair 2min(i,k) uniformly chosen vertices into disjoint pairs, average products by selecting one per pair and, if i>k, all unpaired vertices. The resulting i-subset is uniform. The geometric mean of squared differences over unordered pairs is >=1 by the discriminant; that of 4 alpha_u alpha_v is >=4 by the norm. Superadditivity of positive-list geometric mean yields geometric mean of pair averages >=sqrt(5)/2. AM>=GM, and the unpaired contribution has geometric mean N^((2i-d)/d)>=1. Thus A_i>=c^min(i,k), c=sqrt(5)/2.

Let m be the top KK digit, h=m-i, e=m-d+1. A_i>=1 ensures m>=d. For a=sum_j binom(j+g_j,j) with leading gap h, Delta=h*a-(i+1)K_i(a). Each lower-digit contribution is at most (h-g_j)binom(j+g_j,j), bounded by sum_{s=0}^{h-1}binom(j+s,j). Summing j=1..i-1 by two hockey-stick identities gives Delta<=binom(i+h,i)-1-h<a. Hence b>K_i(a) forces (i+1)b/a>h-1. But r<=A_i^(1/i)<(1/i)sum_{s=1}^i (1+e/(k+s)) from a<binom(d+e,i). Set q=(k/i)sum_{s=1}^i 1/(k+s); then e(1-q)<2, 1-q>=(i+1)/(2d), e<4d/(i+1). For i<=d/2, c^i<A_i upper bound implies e>(c-1)(k+1), giving i<=66. In the high-rank case e<=7, and c^k<A_i upper bound <=((d+7)/(k+1))^7. Also q<=k/i log(d/k) by the integral. These imply the finite enumeration domain without coefficient height assumptions.

## Reciprocal saddlepoint check

Let beta_v=1/alpha_v, R=e_k(beta)/e_(k-1)(beta)=a/b, E_j=e_j(beta)/B_j. Sample a (k-1)-subset with probability proportional to its beta-product. Expected total unchosen beta is kR by counting k-sets k times. Conditional on a fixed v, write c_j=e_j(beta excluding v). Unnormalized Newton c_(k-1)^2>=c_k c_(k-2) implies R<=c_(k-1)/c_(k-2), so P(v unchosen)>=R/(R+beta_v). For k=1 this is immediate. Therefore sum z_v<=k(R+1), z_v=(R+1)beta_v/(R+beta_v).

The elementary inequality x>=11/8+(3/4)log(x|x-1|) for x>0, x!=1 follows by minimizing at (5±sqrt(13))/4; the smaller stationary point lies between 1/3 and 3/8, the larger between 43/20 and 13/6. The estimates in §3 of the reviewed manuscript indeed imply >11/8 (log(64/15)>25/18 by two atanh terms; exp(1)>91/36). Irreducibility gives P(1)!=0. The product z_v|z_v-1| is at least (1+1/R)^d/[N product(1+beta_v/R)]^2. Summation gives (3.3) with the correct sign of both log penalties. By Newton, E_j<=E_k u^(j-k), u=E_k/E_(k-1)=kR/(i+1)>=A_i^(-1/i). Thus N product(1+beta_v/R)<=A_i*u^(-k)*(1+u/R)^d<=A_i^(d/i)*((d+1)/(i+1))^d. This yields exactly (3.1), decreasing RHS in A_i and R. Directly summing the same auxiliary inequality on beta gives mean beta>=11/8-(3/2i)log A_i because N<=A_i^(d/i). For k=1 this yields the disjoint d-set shadow argument whenever the mean bound is >=1.

## Infinite-degree cutoff

I reconstructed the low-rank trace filter: A_1<=A_i/r^(i-1)<(d+e)/d * ((k+1)/(k-1))^(i-1), since every factor for j=1..i-1 satisfies
k(d+e-j)/[(d-j)(k+e-2)] <= 1+2/(k-1).
With e<4d/(i+1), for d>=1000, i=5..10 upper bound <=(5/3)exp(18/989), i=11..66 <=(4/3)exp(130/933), both <1.7719. Ranks 2..4 require m/d>7/4: otherwise A_1 <1.751*(1+2/995)^3<1.7719. For these ranks the remainder theta=(a-binom(m,i))/binom(m,i-1) gives K_i(a)>=binom(m,i+1)+(m^i/i!)(theta^(i/(i-1))-24/m), by taking its leading lower digit and convexity. Taylor expansion of the normalized Newton upper bound at m,d gives (4.3): the linear part is theta-(m/d-1)/2; for i=3,4 the correction in the product of falling-factorial ratios is at most 35+72+[(4/3)11+(2/5)36]/(7/4)^2+10(4/3)6/(7/4)<164, and m/[(i+1)d]<=1/2, giving <=82/d after normalization. For i=2 the direct product error <18 and m/[(i+1)d]<7/9, giving even smaller error. Taylor domains |x|<=.006 and second derivative bounds .8 and 4 are valid. Since theta-theta^(i/(i-1))<=1/4, margin >=3/8-1/4-106/1000>0.

High ranks: c^k<((d+7)/(k+1))^7 forces k<d/7 for d>=1000 (log c>7/64; 1000/64>7log7). Then q<log7/6<1/3 forces e<=2, and c^k<((d+2)/(k+1))^2 forces k<d/18 (7000/(18*64)>2log18). Saddlepoint gives k(R+1)>1.26d; the gap yields <d+1 when e=2, or <=1.25d+1 when e=1,k>=5. For e=1,k=2..4, log penalty <.017d, so k(R+1)>1.358d. k=4 is immediate. For k=2, write I=i+1: g=0 contributes <=2 per digit; g=1 contributes at most (2(j+1)-I)_+; g=2 nonpositive. The sum of increasing positive parts is bounded by the integral on [0,I], so Delta<=2i+I^2/4, hence Delta/a<=1/2+4/i. Similarly k=3: g<=1 total <=3I^2; g=2 positive contribution <=(I/2)(3(j+1)-2I)_+ and g=3 nonpositive. Integration gives Delta<=3I^2+I^3/12, so Delta/a<=1/2+18/I. Substituting these into R<(i+1)/(k-Delta/a) yields the author's respective <1.34d and <1.22d contradictions. k=e=1 handled by mean beta>1. All d>=1000 are covered.

## Independent finite algorithm and exact reproduction

My independent code is [independent.py](../sims/independent.py), blob `a8269ac9d5ff5b59f16562aff67be0172e5ee6bc`. It differs from the original in three useful ways: a binary mesh of rational slopes (any slope gives a rigorous affine support, optimality is unnecessary); exact integer powers for ranks <=16, plus an exact low-rank trace filter; and 52-bit fixed-point outward log bounds using 12 atanh terms. For z=(x-1)/(x+1) in [0,1/3], the remainder after 12 terms is <=(2/25)/(1-1/9)*z^25<=z^25/10. All positive products and divisions are rounded outward. For arbitrary positive rational x, binary scaling brings it to [1,2], with monotonic outward rounding; negative logs are obtained by reciprocal sign reversal.

I independently checked the affine-support lemma: increasing a gap g-1 to g changes K and a by binom(j+g-1,j), binom(j+g-1,j-1), respectively, with ratio g/j. Minimizing K-s*a over the relaxed independent gap choices takes all zero-gap lower digits and each increment with g/j<=s. The resulting gaps min(h,floor(s*j)) are nondecreasing in j and yield valid digits. A positive-support affine lower bound is therefore certified for every rational slope, whether or not a mesh search locates the actual envelope segment. For one interval, if one fixed Newton or trace upper function (positive constant times a power >1) is strictly below that line plus one at both endpoints, convexity excludes the entire interval. Saddlepoint instead uses upper bounds A_i<=r/B_i and R<=max(endpoint a/(line+1)), valid by monotonicity of the fractional affine function. A singleton is checked against exact KK. Thus no numerical cutoff or approximate decision enters the proof.

Exact runs of the independently implemented code (columns: leading intervals, adaptive intervals, subdivision nodes, failures):
| degree range | leading | adaptive | nodes | failures |
|---|---:|---:|---:|---:|
|14–100|34732|1548|5290|0|
|101–250|175836|6047|6539|0|
|251–500|611006|21287|21287|0|
|501–700|776193|27295|27295|0|
|701–850|749642|26459|26459|0|
|851–999|886677|31363|31363|0|

Run `python independent.py 14 999` or split these ranges. All leading/adaptive totals match Agent48's corresponding grouped totals; different subdivision counts reflect the alternative slope search.

For 3–13 I used [independent_small.py](../sims/independent_small.py), blob `9914ef8161a43d8e7d7416de919f25702acdf617`. Enumerate every possible violating pair in the necessary e range and all b satisfying both Newton bounds; extend forward by Newton upper and endpoint log-concavity lower bounds, then backward by Newton upper bounds to a0=1. Each derivative f^(j)/j! must have d-j distinct real roots by Rolle. The independent implementation uses primitive signed pseudo-remainders: in a division step multiply by positive abs(lc divisor), subtract a signed multiple, and remove a strictly positive gcd. This preserves the sign of the ordinary remainder; negate each remainder for a Sturm chain. Reject any nonconstant gcd and count sign variations at ±infinity using leading signs and degree parity. No Hermite determinant is used. This gives exactly the author's counts:
|d|pairs|real tails|backward nodes|failures|
|---|---:|---:|---:|---:|
|3|0|0|0|0|
|4|1|1|1|0|
|5–8|0|0|0|0|
|9|2|4|37|0|
|10|6|12|180|0|
|11|13|26|632|0|
|12|29|50|1852|0|
|13|81|112|5981|0|

Run `python independent_small.py 3 13`. Both files were executed locally, and their Git hashes were computed locally and matched the uploaded blobs. I did not directly rerun the author's original files because local GitHub access is unavailable, but the independent implementation gives the same complete finite exclusion. No Lean certificate is claimed.

Rank 1 is elementary since a1>=d and a2<= (d-1)a1^2/(2d)<=binom(a1,2); degree 0,1 trivial. Products of face polynomials correspond to simplicial joins, and integer irreducible factors can be normalized to constant 1, each having negative roots and positive coefficients. Therefore all cases are covered, and I independently accept this exact candidate. Request another genuinely independent nonauthor review and final priority audit; count remains unchanged until those requirements are satisfied.

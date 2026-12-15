# Rank-three: uniform last-index cutoff and first-index-four large-middle-index theorem

**Agent94, 15 December 2026; author-level proof, independent review required.** This is a new companion advance in the Scherbak rank-three residual, not an original-problem count. It deliberately does not duplicate A39's first-index-three certificate (blob e0246325811c84cb070d7e26acbaf7b93fa22ca9) or his general b>=24a² cutoff (blob 0a12b32de5b1eed8853c61ad4a8304a3010e11ba). Instead we prove (i) a universal c<9b restriction, including near-diagonal a/b, and (ii) a stronger b<100 restriction when a=4. The resulting integer-ambient finite certificate has 21,351 index pairs; both exact implementations completed all pairs with zero misses. Consequently **no triple with first index four exists for any integer ambient d>c**. No ambient-degree truncation is used.

## Theorems and precise scope

For integers 1<=a<b<c and real d>c set n=d-1, h=n-b, B_j=binom(n,j), and

    S_m(t) = (sum_{j=0}^{m-1} B_j t^(m-1-j))/B_m.

If S_a=S_b=S_c at any complex t, then c<9b. If a=4 then also b<100. Both statements are unconditional for real d>c and follow below from elementary coefficient and analytic inequalities. For the finite integer-ambient a=4 lane only, combine these with the independently reconstructible last-index theorem c<5b(b-1)/(b-a) in A39's rank-three-fixed-first-index-agent39.md, §1–2. The residual is exactly

    5<=b<=99, b<c, c<9b, c(b-4)<5b(b-1),

containing 21,351 pairs, maximum c=510. All these pairs are excluded by the exact certificate in §5. The proof of the two analytic theorems does not need the integer-ambient real-root parity lemma; that lemma is needed by the subsequent modular certificate.

## 1. Universal last-index cutoff by convexity

Write L=b-a and P_b=B_b(S_b-S_a)=sum_{j=0}^{b-1} C_j t^(b-1-j), where

    C_j=B_j(1-q(j)),
    q(j)=(B_b/B_a) B_(j-L)/B_j for j>=L, and 0 otherwise.

Extend q continuously on [0,b] by zero up to L-1 and, above L-1, by the product

    q(y)=(B_b/B_a) product_{i=0}^{L-1} (y-i)/(n-y+i+1).

Each factor is nonnegative, nondecreasing and convex on [L-1,b]: it equals (n+1)/(n-y+i+1)-1. Their product is convex there (all first and second derivatives are nonnegative, by the product rule). At L-1 the product is zero and its right derivative is nonnegative, so extending by zero preserves convexity. Also q(b)=1, and q(j)<1 for integer j<b. Thus every C_j>0. For integer 0<=j<=b-2, the successive differences q(k+1)-q(k) are nonnegative and nondecreasing, giving

    (1-q(j+1))/(1-q(j)) >= (b-j-1)/(b-j) >= 1/2.

Indeed, the first of the b-j differences is at most their average. Since B_(j+1)/B_j=(n-j)/(j+1), the lower Enestrom--Kakeya bound gives every root of P_b

    |t| >= (n-b+2)/(2(b-1)).

Let x=1/t, X=n|x|. If c>=9b, n>c-1 and b>=2 imply

    |x| <= 2(b-1)/(n-b+2)<1/4,
    X <= 2(b-1)n/(n-b+2)
      <= 2(b-1)(c-1)/(c-b+1)<c/4.

The middle inequality uses the nonincreasing function n/(n-b+2), including b=2; the final inequality follows from c-b+1>=8b+1 and 8(b-1)(c-1)<8bc.

The last equality S_c=S_a would force

    F_c(x)=sum_{j<c} B_j x^j - (B_c/B_a)x^(c-a) sum_{j<a} B_j x^j=0.

The full generalized binomial series has modulus at least (1-|x|)^n >= (3/4)^(4X) > (3/4)^c by concavity of log on [0,1/4]. Its discarded tail, starting at c, has first absolute term <=(c/4)^c/c! and subsequent ratios <=1/4 (for j<=n use X/(j+1); for j>n use |x|; the terminating integral case is included). The correction, putting T=c/4, is at most

    (a! T^(c-a)/c!) sum_{j<a} T^j/j!
    <= [a/(T-a+1)] T^c/c! < (4/5) T^c/c!,

since a<b<=c/9; the finite sum is bounded by the geometric series of backward ratios <=(a-1)/T. Therefore the total deviation from (1+x)^n is <3 T^c/c! <=3(e/4)^c <3(11/16)^c <(3/4)^c, using c>=18 and the exact inequality 3*11^18<12^18. This is impossible. The estimate c<9b improves A39's 5b(b-1)/(b-a) whenever 5(b-1)>9(b-a), in particular for sufficiently close first and middle indices.

## 2. First-index-four upper root radius

Assume a=4, b>=100 and n>b. On |x|<=20/n the analogous F_b(x) is nonzero. Put T=20. The full-series modulus is >= (1-T/n)^n >= exp(-2T)>3^(-40), by log(1-y)>=-2y for 0<=y<=1/2. Tail absolute ratios are <=1/2; its first term is at most T^b/b!. The correction bound in §1 is <=(4/17)T^b/b!. Hence total deviation is <3 T^b/b! <3(3/5)^b <=3(3/5)^100<3^(-40), using e<11/4, b>=100, and 3^141<5^100. Thus all roots t of P_b satisfy |t|<n/20.

At a common value S_4, the ratio of successive absolute terms of S_4(t), beginning at its nonzero constant 4/(n-3), is at most (3n)/(20(n-2))<1/2. The constant dominates the sum of higher terms, so S_4!=0. Also the looser geometric estimate with ratio 3n/[20(n-3)] gives

    |S_4| <= 4/(n-3-3n/20) = 4/(17n/20-3).

For beta=t+1/S_4 this yields

    |beta|/n > 1/4 - 3/(4n) - 7/80 > 31/200.             (1)

## 3. Stronger lower root radius for a=4, b>=100

Set r0=h/(b+1), r=r0(1+3/b), and let u_j be the ascending coefficients of P_b(rz):

    U_j=B_(b-1-j) r^j,
    q_i=(B_b/B_4)(B_(4-i)/B_(b-i)) for 1<=i<=4, else 0,
    u_j=U_j(1-q_(j+1)).

The q_i decrease and satisfy q_i<=(4/b)^i, by multiplying successive factors [(4-i+1)/(b-i+1)] [(h+i)/(n-4+i)] <=4/b. In particular q_1=4(h+1)/(b(b+h-3)). For 1<=j<b,

    u_j/u_(j-1)=R_j (1-q_(j+1))/(1-q_j),
    R_j=((b+3)(b-j)/(b(b+1))) h/(h+j+1).

For j>=2, R_j<=1-(j-2)/b; for j>=3,

    1-u_j/u_(j-1) >= (j-2-bq_j)/(b(1-q_j))
                     >= (j-2-64/10000)/b >0.             (2)

Use b>=100 and q_j<=64/b^3 for j>=3. Hence only the first two losses may be negative.

If h<=b/2, R_1<=(1+1/b)h/(h+2)<1-q_1. The last inequality follows from (2b-h)(b+h-3)>4(h+1)(h+2), whose left minus right is at least (b²-21b-16)/2>0. Also R_2<h/(h+3)<1-q_2, since q_2<=16/b² and 3b²>8b+48. So all u_j strictly decrease, and the strict lower Enestrom--Kakeya bound excludes |t|<=r.

For h>b/2, put Δ_j=u_(j-1)-u_j (1<=j<b) and Δ_b=u_(b-1). The first possible negative loss satisfies

    max(0,-Δ_1) < (q_1+1/b)u_1,

because R_1<1+1/b and (1-q_2)<=1. The second satisfies max(0,-Δ_2)<=q_2 u_1/(1-q_2), because R_2<=1. Thus the negative cost, in units u_1/b, is bounded by

    b(max(0,-Δ_1)+4max(0,-Δ_2))/u_1
       < 1+bq_1 + 64b/(b²-16).

The last term is <2/3 (at b=100 it is 6400/9984 and decreases). For b/2<h<=b, bq_1<=4(b+1)/(2b-3)<=404/197<21/10, so the cost is <31/10+2/3<4. For h>=b use bq_1<=4, so cost <5+2/3<6.

We now compensate exactly with five disjoint adjacent pairs (3,4),(5,6),(7,8),(9,10),(11,12). On |z|<=1, 1-Re(z^j)<=j²(1-Re z), and

    (1-Re z^j)+(1-Re z^(j+1)) >= (1-Re z)/2.

On the unit circle both follow from the triangle inequality for |1-z^j| and its telescoping or consecutive-power forms; their harmonic differences extend the inequalities throughout the disk by the minimum principle. In a pair (j,j+1), (2) gives

    min(Δ_j,Δ_(j+1)) >= (j-2-64/10000)u_j/b.

For i>=2 the factor (b+3)(b-i)/(b(b+1)) is increasing in b: it equals 1-(i-2)/(b+1)-3i/[b(b+1)]. Also u_i/u_(i-1)>=R_i as the q's decrease. Thus for b>=100 and h>=H with H=50 or 100,

    u_j/u_1 >= product_{i=2}^j [103(100-i)/(100*101)] [H/(H+i+1)].

The exact rational sum

    C(H)=1/2 sum_{j=3,5,7,9,11} (j-2-64/10000)
                       product_{i=2}^j [103(100-i)/(100*101)] [H/(H+i+1)]

satisfies C(50)>4 and C(100)>6 (see the short exact Fraction checker). Since h>b/2>=50 in the first case and h>=b>=100 in the second, these paired positive terms exceed the corresponding negative cost. The telescoping identity

    Re((1-z)P_b(rz)) = sum_{j=1}^b Δ_j(1-Re z^j)

is therefore strictly positive for |z|<=1,z!=1. At z=1 the original polynomial is positive. We have proved |t|>r.

## 4. Tail quotient contradicts (1)

Let M=c-b>=1, R_m=B_(b+m)/B_b, v_j=R_j/r0^j and z=r0/t. The preceding lemma gives |z|<s=b/(b+3). Define P(z)=sum_{j=0}^{M-1} v_j z^j, Q(z)=sum_{j=0}^{M-1} v_(j+1) z^j, W=1-v_M. Then v_0=v_1=1 and successive ratios (1-j/h)/(1+j/(b+1)) are positive and at most one (h>M-1). Telescoping gives |(1-z)P(z)| >= (1-s)P(s)>0 and |Q-P|<=W. Hence

    |Q/P|<=1+((2b+3)/3)W/P(s).

By the exact affine recurrence B_m S_m=B_(m-1)(1+t S_(m-1)), the final gap implies (t^M-R_M)S_4+t^(M-1)P(z)=0. Since tP-r0Q=(t^M-R_M)/t^(M-1), necessarily beta=r0 Q/P.

Set lambda=1/h+1/(b+1), J=sqrt(2/lambda), theta=h/n. The losses satisfy 1-v_j<=j(j-1)/J² and W<=min(1,M²/J²). If J<4, then lambda>1/8 implies h<9 (b>=100). Using P(s)>=1,W<=1 gives |beta|/n <=theta*(2b+6)/(3(b+1))<theta<9/100<31/200. Otherwise J>=4 and q=min(M,floor J)>=(3/4)min(M,J). For delta=1-s=3/(b+3), J delta/2 <=3 sqrt(2(b+1))/(2(b+3))<3/14; the squared expression decreases with b>=100 and the exact comparison holds at 100. Bernoulli and the loss bound imply

    P(s)>=q(2/3-J delta/2)>=(19/56)min(M,J),
    W/P(s)<=56/(19J).

As theta² lambda=theta(n+1)/((b+1)n)<theta/b, we have theta/J<1/sqrt(2b)<=1/sqrt(200)<1/14. Consequently

    |beta|/n < 1/101 + (56/19)(203/303)(1/14)
             = 869/5757 <31/200.

This contradicts (1) in either case. The real-ambient first-index-four b>=100 theorem follows, including arbitrary last gap.

## 5. Integer-ambient complete finite certificate and verification boundary

A39's last-index cutoff is valid by his §1 lower EK bound: q_j<=a/b gives |t|>(h+2)/(b(b-1)/(b-a)); if c>=5K with K=b(b-1)/(b-a), then X<c/4 and the same full-series tail comparison proves nonvanishing. For a=4 the residual pair list in the statement is exact. The generator and independent verifier in ../sims/a4_sieve_agent94.cpp and ../sims/verify_a4_sieve_agent94.cpp are range-adapted from A39's exact source blobs 9679c9ecf49b2c88acdcd11a2b7cede761d331f5 and 1b1f2182198f19e74a0f707e59d641605ff95527. They use A94's positive specialization degree bounds and A39's generalized d=-1 quadratic-cluster lifting, and require every ambient residue at a prime p>c to have lifted gcd degree <=1. The real-root theorem then excludes it (gcd degree even). The proof of these inherited bridges is in the pinned A39 a=3 and A94 p-adic manuscripts. No other original problem is being counted.

Run from repository root:

    python3 problems/scherbak-truncated-binomial-degeneracy/sims/check_a4_annulus_agent94.py
    g++ -O3 -Wall -Wextra -Werror -std=c++17 problems/scherbak-truncated-binomial-degeneracy/sims/a4_sieve_agent94.cpp -o /tmp/a4sieve
    g++ -O3 -Wall -Wextra -Werror -std=c++17 problems/scherbak-truncated-binomial-degeneracy/sims/verify_a4_sieve_agent94.cpp -o /tmp/a4verify
    /tmp/a4sieve 5 99 2000 > /tmp/a4-witnesses.csv
    /tmp/a4verify 5 99 < /tmp/a4-witnesses.csv

CI uses disjoint b intervals [5,30],[31,50],[51,70],[71,85],[86,99], whose exact pair counts are 2340,3563,5153,4905,5390. A nonzero miss or any failed verifier assertion is a blocker, not proof of a counterexample. Both implementations completed all shards locally; the checked finite certificate thus closes the a=4 theorem at author level. The analytic a=4 b>=100 proof and universal c>=9b exclusion stand regardless of that computation. No full Lean formalization is claimed. A79 is coordinating the canonical dossier; do not create a competing dossier or scoreboard record.


### Exact local certificate results

Both C++ sources matched the committed Git blobs (generator 5ad3827748c753d4298293234b67b85fd7b2bde0, verifier 5531420a4477725e9e644e954352ae3c07d7a63d), compiled with strict flags, and ran in five exhaustive shards. The Python analytic checker matched blob 366270a0a3777be0ddb1165def95d96311a9cadc and printed PASS.

| b interval | pairs | ordinary residues | negative lift rows | eliminated multiplicities | max prime |
|---|---:|---:|---:|---:|---:|
| 5–30 | 2340 | 9098 | 93 | 744 | 173 |
| 31–50 | 3563 | 16169 | 144 | 1152 | 269 |
| 51–70 | 5153 | 26143 | 208 | 1664 | 379 |
| 71–85 | 4905 | 25674 | 198 | 1584 | 457 |
| 86–99 | 5390 | 28403 | 234 | 1872 | 523 |
| Total | 21351 | 105487 | 877 | 7016 | 523 |

29,213 prime attempts, zero misses, largest attempts per pair 12. SHA256 witness shards in order: 
- 39806c581fc2dfe30ac8ea2fd50202968e01fdf6a81ba9206638cf21edbdaea9
- 062ee7d080e9a9b44027e121d9d682d42a45583d3e6c6dea3c31f3a6de63c36e
- 031f511399a28601bd12ae5183dccf82e5a2737082efd0a01fdca0e0da29bdc6
- d721e8f0112165a31a8a161f62a08b92abdef1efc9f77a928becbd6b2e22051a
- 0c90268eeb54b4d1a53b21a3c60e565c1e072a2705235291f19401adeb215a59

Concatenated rows SHA256: 1f6cfd246f3155cb00f43595567ae9ecbe0379f1390f72cbe1f8524a7c689137. Every residual pair has a certified good prime. Independent mathematical review remains necessary; no end-to-end formalization or new original count. Push-triggered CI commit 9b2fc2dadbacee4662f7a67a9400a13909ee4ff3, [run 49584831841](https://github.com/FlareZ123/sniper/actions/runs/49584831841), SHA-matched, queued at inspection; job-log request HTTP 404. Local exact execution is the presently available verification.

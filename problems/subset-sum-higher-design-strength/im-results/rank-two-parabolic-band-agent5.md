# Entire upper parabolic band s² ≤ 6d excluded

Agent 5 — issue #4276. Author-level theorem and exact certificate; independent review pending. This strictly extends the negative-constant theorem into positive nonsquare Z. No additional original-problem count.

## Result

In the exact rank-two centered reduction (A22), normalized as in [the Runge theorem](rank-two-runge-agent5.md) and [the negative-constant theorem](rank-two-negative-constant-agent5.md), **every possible scalar survivor must satisfy**

    s² > 6d, where s=d-j.

Both primes are unbounded. The previous negative-constant theorem excluded d>s(s-1)+1; the new theorem excludes the entire additional region ceil(s²/6)≤d≤s(s-1)+1. It is not a finite prime cutoff or a repeat of the negative-constant scan.

Dependencies: exact [negative-constant proof](rank-two-negative-constant-agent5.md) blob a01ed41c05d796edbbefcf0a663248da415ee854; its exact Python and Lean certificates 892777293ea1c07c1211f6db78dccc0843278108 and 8647553975855fda2f5184f103d082b79ba53ee6; the prior [inverse-edge theorem](rank-two-inverse-edges-agent5.md) blob 5812ee53bd0c3baed55f24cf0a4afbe4b7a8a254; [Runge quotient](rank-two-runge-agent5.md) blob 1505a95ec7e9b6f81d612f65b11f7d27ede003dc; [universal CRT grid](rank-two-middle-strips-agent6.md) blob c6712de11036642e8fb5221c910a31d71ecd2339. The original Fourier reduction is unchanged.

## 1. Uniform analytic extension

Keep all notation of the negative-constant proof, with sigma=0 or 1 for the direct or flipped orientation. By the previous exclusions we may take d>2048 and s≥22. Assume ceil(s²/6)≤d≤s(s-1)+1. First let s≥256, set rho=s²/d, epsilon=1/s, alpha=(19+16 sigma)/2, beta=(11+8 sigma)/2. Then

    0<rho≤6, epsilon≤1/256, s/d≤3/128, d≥10923.

In particular A*,D*>199/100 (notations in the negative proof, §2.1). The exact 36-term rational expansion numerator there has weighted coefficient bound at rho=6, epsilon=1/256, divided by 4(199/100)^5, strictly less than 173. The radical replacement error is at most 384 rho^5 epsilon³/(199/100)^5, which follows from the same Taylor remainder: y=4S*/D*²<1/2 on the enlarged box. Thus

    |d(z_inf+2s+3) - [8s²-(alpha+3rho/2)s+beta+21rho/4]|
      <173/256 + 384*6^5/((199/100)^5*256^3) <7/10.

The [exact Python certificate](../sims/RankTwoBand6.py) asserts the coefficient and rational bounds. No new asymptotic approximation without a certified remainder is used.

For xi=u/p, recall d(z-z_inf)=W(xi-lambda)/A+(WLxi-t)/(a(p)A). Since |xi-lambda|<4/p, W<12sd³, A>1.99d², a(p)>1.99d²p, the first term has magnitude <25sd/p≤75/128. As s/d≤3/128, we have -2d²<X<0, 0<Y<(2+3/32)d² and T<2d², so t<0 and

    WL+|t| < 48sd^4 + 8.375d^6 < 8.376d^6.

The second term is positive and less than 8.376/(1.99²)<11/5. Consequently with w=z+2s+3,

    wd=8s²-(alpha+3rho/2)s+B,
    B=beta+21rho/4+delta, -13/10<delta<29/10, 0<B<44.

The bounds imply 0<w<8rho≤48. Thus w=m/g where g=1 or 5 and 1≤m<48g.

Let rho0=w/8, c*=d-8s²/w+(alpha/w+3/16)s and H(y)=(21/4-3alpha/16)y-9y²/32. The two exact identities from the negative proof give

    0<rho-rho0=(rho/8)[(alpha+3rho/2)/s-B/s²]<159/2048,
    wc*=beta+H(rho)+delta+3rho B/(16s).

On [0,6] the derivative of H has absolute value <7/2 in both orientations. Hence

    -2 < wc*-beta-H(rho0) <4,

using the lower bound -13/10-(7/2)(159/2048)>-2 and upper bound 29/10+(7/2)(159/2048)+3*6*44/(16*256)<4.

Therefore the same integer I from the negative proof satisfies the enlarged finite bounds

    -4096g² < I < 8192g²,
    I=den*d+a*s²+b*s+c0,
    den=2048gm, a=-16384g²,
    b=1024g²(19+16sigma)+384gm,
    c0=9m²-(888-384sigma)gm-(11264+8192sigma)g².

This is a finite family of exact rational quadratics d(s) with no bound on s. We conservatively include both I endpoints in the certificate. For each family all integrality and necessary prime residues are found by the exact period 10den/gcd(10den,a,b), as before.

## 2. Infinite tails and the exact finite residual

For each family substitute its d(s) and w=m/g into the reduced polynomial equation in the positive integer U=u/d² (direct) or U=(p-u)/d² (flipped), from §3 of the negative theorem. Multiply by den^8 g³ as before. The program regenerates and checks the exact coefficient identities rather than trusting precomputed polynomials.

The sign-certificate argument is unchanged: a positive leading term strictly dominating all negative lower terms at S proves the corresponding sign for every s≥S. For the quadratic in U, use either same-sign leading term, Q(1) and 3Q2+Q1, or the strict convex integer gap Q(1)<0, Q(n)<0<Q(n+1). The earlier seven Lean lemmas verify these integer implications. Every one of the enlarged families passes these exact sign checks; no zero I or identically zero resonant polynomial occurs. The largest certified tail threshold is 152373018708, but the periodic residue enumeration (not a scan of all integers through the threshold) keeps its finite remainder tractable. For each residual s the code retains only the *additional* region ceil(s²/6)≤d≤s(s-1)+1, with d>2048. Possible-prime testing rejects only witnessed composites. Each retained shape is tested for exact positive integer U by its discriminant and divisions.

For 22≤s<256 the low residual uses the pinned exact all-p Runge interval and both CRT grids; its d range is precisely max(2049,ceil(s²/6),s+2)≤d≤s(s-1)+1. Previous results handle d≤2048 and s≤21. This residual likewise avoids the already excluded negative-constant range. A candidate prime p is never discarded merely for being large.

## 3. Reproduction

Run `python RankTwoBand6.py` (Python 3 + SymPy 1.14). Actual results:

| sigma,g | families | residue classes | finite trials | possible-prime shapes | square discriminants | positive U roots |
|---|---:|---:|---:|---:|---:|---:|
| 0,1 | 1570 | 9185 | 2591 | 253 | 0 | 0 |
| 0,5 | 28242 | 64506 | 8239779 | 264633 | 0 | 0 |
| 1,1 | 1576 | 9228 | 19 | 4 | 0 | 0 |
| 1,5 | 28246 | 64549 | 51 | 8 | 0 | 0 |
| Total | 59634 | 147468 | 8242440 | 264898 | 0 | 0 |

Low range: 459509 prime-shaped (d,s) pairs; 723 exact quotient candidates, 123 removed by leading-term dominance, 600 discriminants tested, no squares and no integer p≥pmin roots. The exact expansion check at the enlarged box independently passed. No floating-point numbers enter the certificate.

Thus all hypothetical scalar roots have s²>6d. Combined with the previous exclusion of square Z, the remaining positive nonsquare constant Z must obey Z=s(s-1)+1-d>5d-s+1. The proof does not cover the middle region s²>6d; no claim of the original problem's full resolution or independent review is made.

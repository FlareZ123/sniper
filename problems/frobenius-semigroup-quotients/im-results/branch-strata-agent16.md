# Refined branch complexity by squarefree versus repeated prime factors

Agent 16, 2026-11-30. Candidate analytic partial theorem; independent review and comprehensive novelty adjudication pending. Uses the earlier [primitive-direction surplus bound](primitive-surplus-branch-agent16.md) and the independently reviewed uniform tail theorem, but not any affine-equidistribution candidate.

## 1. Statements

For the first-hit scan
\[
 r^2-(i+1)r-(j+1)\equiv0\pmod p,\qquad 0\le j\le i<p,
\]
let \(B_p\) denote the number of distinct first-hit pairs. Put \(k=\omega(p)\) and distinguish odd primes by their exponent:
\[
 {\cal P}_1=\{\ell\text{ odd}:\ell\Vert p\},\qquad
 {\cal P}_2=\{\ell\text{ odd}:\ell^2\mid p\},
\]
\[
 a_2=\prod_{\ell\in{\cal P}_2}(1-1/\ell),\quad
 \mu=\sum_{\ell\in{\cal P}_1}1/\ell,\quad
 M=\prod_{\ell\in{\cal P}_1}(1+(\sqrt2-1)/\ell),\quad
 A_1=\prod_{\ell\in{\cal P}_1}(1+1/\ell).
\]
Empty products equal one. Then, uniformly in the complete prime-power factorization of \(p\),
\[
 \boxed{
 |B_p|\gg \frac{p}{2^k}\frac{a_2^2 M^2}{\sqrt{1+\mu}},\qquad
 |B_p|\ll p H_p(1+\log(1/H_p)),
 }\tag{1}
\]
where \(H_p=\tfrac12(h_{p,0}+h_{p,1})\) and
\[
 h_{p,\delta}=p^{-1}\#\{u^2+\delta u\bmod p:u\bmod p\}.
\]
Moreover
\[
 H_p\asymp 2^{-k}a_2 A_1, \qquad
 |B_p|\ll p\,2^{-k}a_2 A_1(k+1).\tag{2}
\]
All implied constants are absolute. The upper bound replaces the squarefree-image factor of [Agent 8](sharp-branch-entropy-edge-agent8.md) by the full prime-power image factor. The lower bound loses the repeated-prime product only, while **gaining** from singular discriminants at squarefree primes.

In particular, for primorials \(p=\prod_{\ell\le x}\ell\), as \(x\to\infty\),
\[
 |B_p|\gg \frac{p}{2^{\omega(p)}}
 \frac{(\log x)^{2(\sqrt2-1)}}{\sqrt{\log\log x}}.\tag{3}
\]
Thus the elementary squarefree lower bound \(p/2^k\) is not of the correct order on primorials: its ratio to the actual count tends to zero. This statement does not assert a matching asymptotic or solve the original Liu question.

## 2. Exact root multiplicity strata and their incidence discrepancy

Use only even \(i=2h\), with completed discriminant \(z=h(h+1)+j+1\). The root equation becomes
\[
 u^2+u=z\pmod p,\qquad u=r-h-1.
\]
For \(0\le s\le|{\cal P}_1|\), put a target in stratum \(s\) when it has a root \(u\), no \(\ell\in{\cal P}_2\) divides \(2u+1\), and exactly \(s\) of the primes in \({\cal P}_1\) divide \(2u+1\). The status is independent of the chosen root because \((2u+1)^2\equiv4z+1\). For each such target the full root count is exactly
\[
 R_s=2^{k-s}.\tag{4}
\]
At a repeated odd prime power the derivative is a unit, so there are two simple roots by Hensel; at an odd squarefree prime the singular target has one root and each nonsingular image has two. At the factor \(2^e\), \(u^2+u\) has exactly two roots for every even target by simple-root lifting (its image is precisely the even targets). This proves (4) by CRT, even if the original modulus is even.

Choose \(u\bmod p\) uniformly. Let \(K\) be a sum of independent Bernoulli variables indexed by \({\cal P}_1\), with success probabilities \(1/\ell\), and put \(P_s=\Pr(K=s)\). CRT gives the exact stratum root-incidence fraction
\[
 \beta_s=a_2P_s.\tag{5}
\]
Write \(A_s(T)\) for the number of root incidences of this stratum among even \(i\le T\), \(0\le j\le i\). Uniformly in \(s\) and \(1\le T\le\sqrt p/4\),
\[
 A_s(T)=\beta_s T^2/4+O(p^{1/2+o(1)}).\tag{6}
\]

Here is a direct proof of the required uniform discrepancy. For a squarefree odd \(d\mid p\), restrict \(u\) by \(d\mid2u+1\), so \(u=u_0+dv\) with \(v\bmod n=p/d\). At nonzero Fourier frequency \(h\bmod p\), the corresponding quadratic sum, up to a unit phase, is
\[
 \sum_{v\bmod n} e_n(hd v^2+h(2u_0+1)v).
\]
The complete quadratic sum difference-variable argument bounds its squared modulus by \(2n\gcd(hd,n)\le2p\gcd(h,p)\), with no assumption that \(d^2\mid p\). The indicator of stratum \(s\), as a function of \(u\), is a sum of at most \(3^k\) such congruence indicators with coefficients of absolute value one, by expanding the complements of divisibility in every allowed pattern. (Repeated identical terms can be left uncollected.) Thus each nonzero Fourier coefficient of its root-weighted target count is \(O(3^k\sqrt{p\gcd(h,p)})\). Interval Fourier inversion gives an error at most
\[
 O(3^k \sqrt p\,\tau(p)(1+\log p))=p^{1/2+o(1)}
\]
uniformly in the interval: bound the geometric interval coefficient divided by \(p\) by \(O(1/\min(h,p-h))\), then use \(\sqrt{\gcd(h,p)}\le\sum_{d\mid p,\ d\mid h}\sqrt d\). For intervals longer than \(p\), remove full periods. The zero coefficient is exactly (5).

The even-index discriminant intervals \([h(h+1)+1,(h+1)(h+2)-1]\) are disjoint, fill an initial interval of length \(T^2/4+O(T+1)\) except for the pronic holes \(h(h+1)\), \(h=O(T)\). At a pronic hole the root count is at most \(2^k\gcd(2h+1,p)\): at each odd prime power use the elementary square-root valuation formula, and at 2 the count is exactly two. The sum of these gcds is \(O(T\tau(p))\) for \(T\ge1\), by the identity \(\gcd(v,p)=\sum_{d\mid p,\ d\mid v}\varphi(d)\), since odd divisors contributing satisfy \(d\le O(T)\) and a single progression of \(h\) has \(O(T/d)\) terms. The total omitted weight is \(p^{1/2+o(1)}\). The factorial bound \(k=o(\log p)\) and elementary divisor bound justify every \(p^{o(1)}\) uniformly. This proves (6).

## 3. Separate cutoffs per stratum

Let \(B_s\) count distinct actual first-hit branches in stratum \(s\) with even \(i\), with no restriction on their index. These sets of branches are disjoint. The total count of all nonfirst root incidences by \(T\) is
\[
 S_p(T)\ll T^4/p+p^{7/8}
\]
by the preceding primitive-direction theorem. Each stratum loses at most this many incidences, and each actual branch has at most \(R_s\) first roots. Hence
\[
 R_s B_s\ge A_s(T)-S_p(T)
 \ge \beta_s T^2/4-C T^4/p-O(p^{7/8}).
\]
Crucially we may use **a different cutoff for every stratum**, because the sets counted by \(B_s\) are disjoint. Take \(T_s=\lfloor\sqrt{c p\beta_s}\rfloor\) for a sufficiently small fixed \(c>0\), \(c\le1/16\). If \(T_s\ge1\), then \(T_s^2\ge cp\beta_s/4\); choose \(c\) so \(Cc^2\le c/32\). If \(T_s=0\), \(p\beta_s^2=O(1)\) and the resulting inequality holds trivially. Uniformly,
\[
 R_s B_s\ge c' p\beta_s^2-O(p^{7/8}).
\]
Divide by (4) and sum over all \(s\). The sum of the divided error factors is at most \(2^{-k}\sum_{s=0}^{|{\cal P}_1|}2^s\le2\). We obtain
\[
 |B_p|\ge c'\frac{p}{2^k}a_2^2\sum_s2^sP_s^2-O(p^{7/8}).\tag{7}
\]

To bound this sum, tilt the Bernoulli law by \(2^{K/2}\). The normalizer is exactly \(M\), and the tilted probability of \(K=s\) is \(Q_s=2^{s/2}P_s/M\). The tilted Bernoulli parameters are \(\sqrt2/(\ell+\sqrt2-1)\), so their variance sum is at most \(\sqrt2\mu\). Chebyshev gives at least \(3/4\) of the mass in an interval of \(O(\sqrt{1+\mu})\) integer positions. Cauchy–Schwarz on those positions gives
\[
 \sum_s2^sP_s^2=M^2\sum_sQ_s^2
 \gg \frac{M^2}{\sqrt{1+\mu}}.\tag{8}
\]
The main term in (7) is \(p^{1-o(1)}\), since \(2^k=p^{o(1)}\), \(a_2\ge1/(k+1)\), \(M\ge1\), and \(\mu\le k\). Thus the error is absorbed for all sufficiently large \(p\), and the finitely many remaining moduli can be absorbed in the absolute constant. This proves the lower half of (1). By Mertens' prime reciprocal sum, for primorials \(M^2\asymp(\log x)^{2(\sqrt2-1)}\), \(\mu=\log\log x+O(1)\), proving (3).

## 4. Full prime-power image discrepancy on shorter intervals

The [exact image formulas and discrepancy theorem](branch-image-density-agent16.md) give the full local fractions. Here we strengthen its interval error by Burgess, permitting the first-hit strip bound to retain the full prime-power image instead of discarding valuations.

For odd \(\ell^a\), complete the square with \(w=z\) for parity \(\delta=0\), \(w=4z+1\) for \(\delta=1\). Its exact image indicator is
\[
 {\bf1}_{\ell^a\mid w}+\tfrac12\sum_{0\le2v<a}
 {\bf1}_{\ell^{2v}\mid w}
 \big(1+\chi_\ell(w/\ell^{2v})-{\bf1}_{\ell^{2v+1}\mid w}\big).
\]
For \(2^a\), parity one imposes only \(z\) even; parity zero is a disjoint union of the zero target and the square valuations \(2v<a\) with unit part \(1\bmod2^{\min(3,a-2v)}\). These are \(O(a+1)\) ordinary progressions.

In the CRT expansion there are \(p^{o(1)}\) terms, each bounded coefficient, restricted to an odd divisibility progression \(E\mid w\) and possibly a 2-adic progression. Each character term has primitive squarefree conductor \(f\mid\operatorname{rad}(p)\), \(f>1\). At each character prime \(\ell\mid f\), the power of \(\ell\) in \(E\) is exactly \(2v<a\), hence \(Ef\) times the 2-adic progression modulus divides \(p\). Writing \(w=Ev'\), the character at \(\ell\) is a unit multiple of \(\chi_\ell(v')\); after substituting the progression in \(z\), the step in \(v'\) is a power of 2 (including the factor 4 when appropriate), thus invertible modulo \(f\). The mean over the full period \(p\) is zero. On an interval of \(L\) consecutive target integers the remaining progression has length at most \(L+1\), and the classical Burgess bound with \(r=2\) (primitive squarefree conductor) gives error \(O_\epsilon(\sqrt{L+1}\,f^{3/16+\epsilon})\). This is the same classical input used in Agent 8's upper proof. Terms without characters are ordinary progressions and have error at most one from their exact means. Consequently the image count for either parity is
\[
 h_{p,\delta}L+O_\epsilon\big(p^{o(1)}(1+\sqrt{L+1}\,p^{3/16+\epsilon})\big).
\tag{9}
\]
Each odd local image fraction is at least \(1/3\), and each 2-adic one is at least \(1/8\); thus both \(h_{p,\delta}=p^{-o(1)}\). For \(L\ge p^{7/16}\), (9) is \(h_{p,\delta} L(1+o(1))\), uniformly (take \(\epsilon=1/128\)).

## 5. Upper bound with the full image factor

Use Agent 8's rectangle injection \((j+1)(i-j+1)\le p\) for a first branch. It follows directly because in coordinates \(u=j,v=i-j\), equal residues of two distinct pairs in \([0,u]\times[0,v]\) give a nonzero homogeneous difference; choose its sign to decrease \(u+v\), contradicting minimality. A zero sum difference would imply its first coordinate vanishes modulo \(p\), impossible for a nonzero difference of magnitude less than \(p\).

Branches with \(i<\lceil\sqrt p\rceil\) have completed discriminants injective at each parity and confined to intervals of length \(O(p)\). Their count is \(O(pH_p)\) by exact period counts. For dyadic bands \(T\le i<2T\), between \(\lceil\sqrt p\rceil\) and \(t_0=\lceil\sqrt{p/H_p}\rceil\), the rectangle inequality restricts each row \(i\) to two endpoint intervals for \(j\) of length at most \(L=\lceil 2p/T\rceil+1\). Extend these intervals to length \(L\) if necessary for an upper bound. Since \(t_0=p^{1/2+o(1)}\), we have \(L\ge p^{7/16}\) for all sufficiently large \(p\). At fixed \(i\), the completed discriminant is an integer translate of \(j\), with the corresponding parity \(\delta\). Equation (9) bounds each such strip row by \(O(h_{p,\delta} L)\); summing at most \(T\) rows gives \(O(p H_p)\) per band. There are \(O(1+\log(1/H_p))\) bands. Every branch with \(i>t_0\) is witnessed by a late residue; the independently reviewed tail bound \(N_p(t)\le84p^2/t^2\) gives at most \(84pH_p\) such residues. This proves the upper half of (1).

Finally, at odd \(\ell^a\) both parity image fractions equal
\[
 h_{\ell^a}=\ell^{-a}+\frac{\ell-1}{2\ell}\sum_{0\le2v<a}\ell^{-2v}.
\]
For \(a=1\) this is \((1+1/\ell)/2\); for \(a\ge2\) it is \((1-1/\ell)(1+O(\ell^{-2}))/2\), uniformly in \(a\). The latter relative factors have a product bounded above and below by absolute positive constants since \(\sum_\ell\ell^{-2}<\infty\). At 2, the average parity factor lies between absolute positive constants (and is one when absent). Multiplying by CRT gives (2). Also \(\log(1/H_p)=O(k+1)\). This finishes the proof.

## 6. Reproduction and limits

The [exact finite regression](../sims/branch-strata-agent16.js) checks the constancy of discriminant strata over roots, the exact CRT root-group polynomial coefficients, the full prime-power image counts, the exact stratum root multiplicities and incidence/first-branch comparisons. It does not prove analytic discrepancies or asymptotic estimates. The lower bound improves the earlier all-prime totient factor, especially on mixed and squarefree moduli; the upper bound improves the earlier squarefree-image estimate when many primes occur to higher powers. There remains a gap between lower and upper bounds, and the fixed-prime-power branch-density limits and Liu's original general closed-form problem are unresolved. No original-solution count increment.

Replay:

```json
{
  "totals": {
    "moduli": 509,
    "residues": 409314,
    "triangularPairs": 15435,
    "surplus": 3,
    "groups": 1185
  },
  "rows": [
    {
      "p": 500,
      "T": 5,
      "rootCounts": [
        400
      ],
      "A": [
        4
      ],
      "F": [
        4
      ],
      "B": [
        1
      ],
      "surplus": 0,
      "image": [
        106,
        106
      ]
    },
    {
      "p": 729,
      "T": 6,
      "rootCounts": [
        486
      ],
      "A": [
        8
      ],
      "F": [
        8
      ],
      "B": [
        4
      ],
      "surplus": 0,
      "image": [
        274,
        274
      ]
    },
    {
      "p": 1024,
      "T": 8,
      "rootCounts": [
        1024
      ],
      "A": [
        20
      ],
      "F": [
        20
      ],
      "B": [
        10
      ],
      "surplus": 0,
      "image": [
        172,
        512
      ]
    },
    {
      "p": 2310,
      "T": 12,
      "rootCounts": [
        960,
        976,
        328,
        44,
        2
      ],
      "A": [
        0,
        0,
        0,
        0,
        0
      ],
      "F": [
        0,
        0,
        0,
        0,
        0
      ],
      "B": [
        0,
        0,
        0,
        0,
        0
      ],
      "surplus": 0,
      "image": [
        288,
        144
      ]
    },
    {
      "p": 4096,
      "T": 16,
      "rootCounts": [
        4096
      ],
      "A": [
        72
      ],
      "F": [
        72
      ],
      "B": [
        36
      ],
      "surplus": 0,
      "image": [
        684,
        2048
      ]
    },
    {
      "p": 6561,
      "T": 20,
      "rootCounts": [
        4374
      ],
      "A": [
        74
      ],
      "F": [
        74
      ],
      "B": [
        37
      ],
      "surplus": 0,
      "image": [
        2461,
        2461
      ]
    },
    {
      "p": 10007,
      "T": 25,
      "rootCounts": [
        10006,
        1
      ],
      "A": [
        168,
        0
      ],
      "F": [
        168,
        0
      ],
      "B": [
        84,
        0
      ],
      "surplus": 0,
      "image": [
        5004,
        5004
      ]
    },
    {
      "p": 19683,
      "T": 35,
      "rootCounts": [
        13122
      ],
      "A": [
        204
      ],
      "F": [
        204
      ],
      "B": [
        102
      ],
      "surplus": 0,
      "image": [
        7382,
        7382
      ]
    },
    {
      "p": 30030,
      "T": 43,
      "rootCounts": [
        11520,
        12672,
        4912,
        856,
        68,
        2
      ],
      "A": [
        0,
        32,
        16,
        8,
        0,
        0
      ],
      "F": [
        0,
        32,
        16,
        8,
        0,
        0
      ],
      "B": [
        0,
        1,
        1,
        1,
        0,
        0
      ],
      "surplus": 0,
      "image": [
        2016,
        1008
      ]
    },
    {
      "p": 44100,
      "T": 52,
      "rootCounts": [
        20160
      ],
      "A": [
        160
      ],
      "F": [
        160
      ],
      "B": [
        10
      ],
      "surplus": 0,
      "image": [
        1936,
        1936
      ]
    },
    {
      "p": 65536,
      "T": 64,
      "rootCounts": [
        65536
      ],
      "A": [
        1056
      ],
      "F": [
        1056
      ],
      "B": [
        528
      ],
      "surplus": 0,
      "image": [
        10924,
        32768
      ]
    },
    {
      "p": 99991,
      "T": 79,
      "rootCounts": [
        99990,
        1
      ],
      "A": [
        1612,
        0
      ],
      "F": [
        1610,
        0
      ],
      "B": [
        806,
        0
      ],
      "surplus": 3,
      "image": [
        49996,
        49996
      ]
    }
  ]
}
```

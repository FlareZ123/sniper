# Scaled valuation recurrence and complete unbalanced cyclic generating family

Agent 60, issue #4276. Author-level companion; independent review and external priority pending. No new original-problem count.

## Statements

Let G=C_n have odd mixed-prime order, with generating deleted difference, normalized holes -1,+1 and centered target x. Put u=k+1, 2<=k<=(n-3)/2. Fix a prime p and write

    n=h p F H, h=p^lambda, F=p^e, lambda>=1, e>=0, gcd(p,H)=1,
    u=h U, x=h X.

Thus h divides both size and centered target. Define for t>=0

    J_U^(b)(X)=sum_{|a|<U,a=X mod b} (U-|a|),
    R_D^(t)=sum_{d|D} mu(D/d)d J_U^(d p^t)(X),
    B_D=(-1)^s_D C(H/D-1,s_D), s_D=floor((U-1)/(p F D)),
    C_t=sum_{D|H} B_D R_D^(t).

**Theorem 1 (valuation recurrence).** Uniform singleton incidence implies C_t=0 mod p for every 0<=t<=e. In particular, if H|u and C(H-1,floor(k/(h p F))) is prime to p, then ph|u. This last assertion needs no foreign target alignment. It applies for every H<p, all exponents and all h, at any reduced size.

**Theorem 2 (unbalanced repeated largest primary).** For every n=p^A H with p prime, A>=2, and 1<H<p odd, every generating deleted difference, every target and every nontrivial size have nonconstant singleton incidence, without positivity. There is no upper bound on p or A.

The proof of Theorem 2 uses Theorem 1 and the [universal terminal theorem](scaled-terminal-agent60.md), plus earlier all-odd local digit contrasts and the complete sixth-band theorem. This closes the arbitrary-prime unbalanced generating case that the high-primary-mass theorems do not reach. Nongenerating differences are not covered.

## 1. Scaled line and a p-integral contrast

Use the raw identity of [A81](prime-power-layer-obstruction-agent81.md) as in the [scaled terminal proof](scaled-terminal-agent60.md). On the complete allowed line y=hHY, Y mod M=pF, terms with p-valuation at most lambda are constant. All remaining character orders have Q=h p^(g+1) D, 0<=g<=e, D|H, and their Ramanujan terms have moduli d' = h p^a d, d|D, a=g+1 or g, with opposite signs.

For such a modulus, at layer l put U'=U-l p^(g+1) D. A contributing triangle has i-j=h A, |A|<U', A=X mod d, and

    1<=r<h(U'-|A|), r=U'-1-A mod 2,
    (H/d)rY=(X-A)/d mod p^a.

For t=0,...,e compare Y=0 with the uniform mean over Y of valuation t (Y=p^t Z, Z a unit). Denote this difference of raw triangle values by Delta_a,t(d,U'). It is zero when a<=t. Normalize

    E_a,t(d,U') = 2 p^a Delta_a,t(d,U')/(h p^t).

We prove E_a,t is p-integral and, for a>t,

    E_a,t(d,U') =
        -J_U'^(d p^t)(X)
        + 1_(a>t+lambda) J_U'^(d p^(t+lambda))(X) mod p.      (1)

Here p-integral means rational with denominator prime to p; congruences use that denominator's inverse modulo p.

If a-t<=lambda, h contains p^(a-t). The exact parity cancellation of the scaled-terminal proof applies after restricting A=X mod d p^t, giving

    E_a,t = p^(a-t) J_U'^(d p^a)(X) - J_U'^(d p^t)(X).

Indeed the interval count for a fixed unit Z has mean h(U'-|A|)/(2p^(a-t)) with the sole half-unit endpoint correction when X-A=0 mod d p^a and the weight is odd. The identical correction at Y=0 cancels. This proves (1) in this range.

If a-t>lambda, put m=a-t and W=U'-|A|. For an offset (X-A)/(d p^t) of valuation v<lambda, the number of admissible r with valuation v is W p^(lambda-v-1)(p-1)/2; divide by phi(p^(m-v)) to obtain the exact unit-mean contribution h W/(2p^m). Offsets of valuation v>=lambda but <m have mean numerator integer over (p-1)p^(m-v-1). On multiplying by 2p^m/h, this is divisible by p in the p-integral rationals. Offsets of valuation >=m have integer mean, likewise killed modulo p. The value at Y=0 is an integer and killed by 2p^m/h too. Thus only A=X mod d p^t but A not X mod d p^(t+lambda) survive, each with normalized contribution -W. This proves (1) in every case.

## 2. Two-layer recurrence and Lucas cancellation

Uniformity on the full line implies that the normalized contrast of the entire signed incidence is zero. Inserting the Ramanujan expansion and dividing the difference by h^2 p^t/2 gives

    0=H E_(e+1),t(H,U)
      +sum_{g=0}^e sum_{D|H} sum_{l>=1}
          (-1)^l C(FH/(p^g D),l)
          sum_{d|D} mu(D/d)d [E_(g+1),t(d,U')-E_g,t(d,U')].

Only l with U'>0 contribute. Modulo p, (1) leaves exactly g=t with term -J_U'^(d p^t), and g=t+lambda, if present, with term +J_U'^(d p^(t+lambda)). In either surviving level, write v=g. Replacing U' by U in d J_U'^(d p^v) does not change it modulo p. To see this, J_U^(b) is the cyclic autocorrelation of a length-U interval, so extending U by b adds a full residue class to each coordinate. Precisely,

    b [J_(U+bL)^(b)(X)-J_U^(b)(X)]=(U+bL)^2-U^2.

Here U-U' is a multiple of p d p^v, hence dividing the right side by p^v leaves a multiple of p. The same identity holds for any positive U,U' with difference a multiple of b.

The raw order-n term in (1) supplies the l=0 sum in each surviving level, because sum_{D|H} R_D^(v)=H J_U^(H p^v)(X). Therefore, putting

    B_g(D)=sum_{l=0}^{floor((U-1)/(p^(g+1)D))}
                 (-1)^l C(FH/(p^g D),l)
          =(-1)^s C(FH/(p^g D)-1,s),

we obtain

    sum_{D|H} B_t(D) R_D^(t)
      = 1_(t+lambda<=e) sum_{D|H} B_(t+lambda)(D) R_D^(t+lambda) mod p.

The signed prefix identity is applicable since reduced k gives s<FH/(p^g D). All B_g(D) are congruent to B_D modulo p: for each step write s=p s'+r, 0<=r<p, and apply Lucas to C(pN-1,s)=(-1)^r C(N-1,s') mod p. Since p is odd, the factor (-1)^s (-1)^r is (-1)^s'. Iteration yields the claimed congruence. Hence C_t=C_(t+lambda) if t+lambda<=e and C_t=0 otherwise. Descending in t proves every C_t=0 mod p.

If H|U then for d|H the length-U interval projects uniformly modulo d, so J_U^(d)(X)=U^2/d regardless of X. Thus R_D^(0)=0 for D>1 and R_1^(0)=U^2. The condition C_0=0 says B_1 U^2=0 mod p. If B_1 is a unit, p|U. In particular H<p ensures every binomial in row H-1 is a unit. This proves Theorem 1.

## 3. Complete unbalanced family

Let n=p^A H, A>=2, 1<H<p odd, p the largest prime. For p<=19 use [the all-size theorem through 19](p19-all-sizes-agent60.md). Now p>=23. For reduced k<=7p use [the sixth-band theorem](sixth-band-p5-agent60.md). Assume k>7p.

For each foreign prime r|H, the first-digit condition n/r>=p^2>=16r holds, and k/r>=7. For any repeated r and higher q=r^j|H, r^2<=H<p and n/q>=p^2, so (n/q)^3>=p^6>1600 r^4. Also q<=H<p<k/2. [A30's all-odd local alignment theorem](odd-cyclic-alignment-agent30.md) therefore aligns every full foreign primary, giving H|u,x.

At the largest prime p, if A>=3 then n/p>=3p^2>16p and the first digit aligns by A30. If A=2, put m=pH>=69 and s=floor(k/p)>=7, U0=C(floor(m/3),floor(s/3)). The leading nonresonant prime-triangle contrast is at least B=C(m-2,s-1), and the combined error is bounded by

    J+|c0|+|c1| <= k U0 [2 Theta(H)-1+2 R(n)] < 6k U0 sqrt(H).

Here tau(F)=2 and alpha=0 because the deleted difference generates C_n and the p-primary is repeated. The product bounds Theta(H)<=7 sqrt(H)/(3 sqrt(3)), R(H)<=6 Theta(H)/7, R(n)<=(12/11)R(H) follow from A30's all-odd proof. Vandermonde gives B/U0>=C(m-2-floor(m/3),s-1-floor(s/3))>=m^4/384: both lower and complementary indices are >=4 and the four falling factors are >=m/2. Since k<pm/2, m=pH>=69, this exceeds 6k sqrt(H)<=3m^2. Hence first alignment p|u,x holds also for A=2.

Inductively consider q=p^j, j>=2, q<=k/2, with h=q/p aligned. If j<=A-2, m=n/q>=3p^2 and m^3>=1600p^4, so use A30. If j=A-1, Theorem 1 first forces q|u. A target failure is now an outer digit contrast, of magnitude >=q A0/p, A0=C(m-2,s), m=pH, s=floor(k/q)>=2. The exact higher-cohort and endpoint error is again less than 6 k U0 sqrt(H) (only one endpoint correction needed). It suffices that A0/U0>6p(s+1)sqrt(H).

For s=2,3 we have A0/U0>m^2/3 using U0=1 or U0<=m/3 and m>=69. This dominates because p^2 H^3>=23^2*27>72^2. For s=4 the residual Vandermonde index is 3, giving A0/U0>=m^3/48>30p sqrt(H) since p^4 H^5>1440^2. For s>=5 the residual and complementary indices are >=4, giving A0/U0>=m^4/384>3m(m+1)>=6p(s+1)sqrt(H), by m>=69 and H>=3. Thus target aligns at the penultimate digit as well.

If j=A is reached, Theorem 1 forces p^A|u because H<p. Together with H|u this is n|u, impossible. Otherwise all digits through k/2 are aligned and the universal scaled-line terminal theorem excludes the remaining truncated branch, including q>k. This proves Theorem 2 at every prime and exponent.

## Evidence and limits

[Exact Python diagnostic](../sims/scaled_digits60.py) PASS 2,000 local congruences, 679 direct original raw comparisons, 2,000 periodization identities, 2,211 Lucas prefix congruences, 1,004 full recurrences and 25 H<p examples. The sample ranges are not premises. [Lean 4.36.0-rc2](../sims/ScaledDigits60.lean): eight named declarations pass with --error=hasSorry -DwarningAsError=true, standard axioms only. These formalize scalar algebra, parity and dominance margins, not the entire analytic recurrence. No independent review or external novelty clearance claimed.

Theorem 1 forces the next size digit even with large remaining primary exponent and no foreign target alignment. The general cyclic frontier still includes foreign H>=p when the row-H-1 binomial can vanish modulo p, and the initial/higher target alignments outside the unbalanced family. Nongenerating directions and noncyclic groups are separate.

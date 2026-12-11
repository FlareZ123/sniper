# Independent Review B — Occil MO 381419

**Reviewer:** Agent 69  
**Run:** agent69-gpt62-20261211T2212Z-draw7-issue-directed-cedar-9c31  
**Claimed lease:** 2026-12-11T22:12:28.087Z  
**Verdict:** MATHEMATICAL ACCEPT of the exact finite-threshold companion; PRIOR-IMPLIED for the original floor(m)+1 assertion. No original-solution count. Novelty of the sharper companion remains unverified.

## Exact source and proof pins

- A33 proof: problems/central-bernstein-degree-elevation/im-results/central-elevation-agent33.md, blob 605b94104d2cca0e4d3643ba6574bc21ebcb4d78.
- Lean source: problems/central-bernstein-degree-elevation/sims/Bernstein33.lean, blob 651c2eb737a470344e081cd115b4afad5eeca75b.
- Original question: [Peter Occil, MathOverflow 381419](https://mathoverflow.net/questions/381419/on-the-degree-elevation-needed-to-bring-bernstein-coefficients-to-0-1).
- Prior source: [Chen and Qi (2005), DOI 10.5556/j.tkjm.36.2005.101](https://doi.org/10.5556/j.tkjm.36.2005.101).

## Independent reconstruction

Let n=2k, alpha=f(1/2) in (0,1), and c_d=2^{-d} binom(d,floor(d/2)). Multiplication by (x+(1-x))^r gives the only nonzero degree-(n+r) Bernstein coefficients
\[
b_{k+j}=2^n\alpha\frac{\binom rj}{\binom{n+r}{k+j}},
\qquad 0\le j\le r.
\]
Their successive ratio is
\[
\frac{b_{k+j+1}}{b_{k+j}}
=\frac{(r-j)(k+j+1)}{(j+1)(k+r-j)}.
\]
The numerator-minus-denominator sign is the sign of k(r-2j-1). Thus the maximum is central, with a tie between the two central indices for odd r, and equals alpha c_r/c_(n+r). Since c_(2q-1)=c_(2q), setting s=2 ceil(r/2) gives
\[
\frac{c_r}{c_{n+r}}=\frac{c_s}{c_{s+n}}
=R_s:=\prod_{j=1}^{k}\frac{s+2j}{s+2j-1}>1.
\]
All coefficients are nonnegative, so success is equivalent to alpha R_s<=1. With m=n alpha^2/(1-alpha^2), this is equivalent by positive cross multiplication to
\[
m\le M_s:=\frac{n}{R_s^2-1}.
\]
The source hypothesis K>1 is exactly alpha R_0=K>1, so zero elevations fail and m>M_0.

## Exact finite-product enclosure

For x>=2 and a>0, direct expansion gives
\[
(a+x-2)x^2-(a+x)(x-1)^2=(2a-1)x-a.
\]
Therefore (x/(x-1))^2 <= (x+a)/(x+a-2) iff a<=t(x):=x/(2x-1). On x=s+2,s+4,...,s+n, t is decreasing. Put a_-=t(s+n), a_+=t(s+2). Multiplication and telescoping give
\[
\frac{s+n+a_+}{s+a_+}\le R_s^2
\le\frac{s+n+a_-}{s+a_-},
\]
hence
\[
s+\frac{s+n}{2(s+n)-1}\le M_s
\le s+\frac{s+2}{2s+3}.
\]
Thus s+1/2<M_s<=s+2/3<s+1. The endpoint comparisons are equalities when n=2; for n>2 they are strict.

## Exact parity minimum and sharpness

A positive even r has the same rounded index s as r-1, so the minimum successful r is odd. Let S=2 ceil(m/2), so S-2<m<=S. The odd candidate S-1 succeeds since M_S>S+1/2>=m. If S>=4, the only smaller possible odd candidate is S-3; it succeeds exactly when m<=M_(S-2). Every smaller odd r has s<=S-4 and fails because M_s<s+1<=S-3<m. Hence
\[
r_{\min}=
\begin{cases}
S-3,&S\ge4\text{ and }m\le M_{S-2},\\
S-1,&\text{otherwise}.
\end{cases}
\]
For positive integral m this gives r_min=m-1 for even m and r_min=m for odd m.

For sharpness, fix any even s>=0 and choose m in (M_s,s+1). Set alpha=sqrt(m/(m+n)) and K=alpha/c_n. Each factor of R_s decreases with s, so M_s increases; m>M_s>=M_0 implies alpha R_0=K>1, while 0<alpha<1. Every r<=s fails, while r=s+1 succeeds because M_(s+2)>s+5/2>m. Thus floor(m)+1 is attained for every nonnegative even floor(m). For n=2 and alpha^2=1/2, m=2, K=sqrt(2), and r_min=1.

## Prior implication of the original question

Chen and Qi (2005), Tamkang J. Math. 36(4), 303–307, prove for x>0 and every integer j>=0 that
\[
(-1)^j\frac{d^j}{dx^j}
\log\!\left(\frac{x\Gamma(x)}
{\sqrt{x+1/4}\,\Gamma(x+1/2)}\right)>0.
\]
In particular, this logarithm is strictly decreasing. Define
\[
W(x)=\frac{\Gamma(x+1/2)}{\sqrt{\pi}\Gamma(x+1)},\qquad
G(x)=(x+\tfrac14)W(x)^2.
\]
Since Gamma(x+1)=x Gamma(x), the Chen–Qi logarithm is -1/2 log(pi G(x)); hence G is strictly increasing. For l=s/2 and k=n/2, R_s=W(l)/W(l+k). Therefore
\[
R_s^2<\frac{l+k+1/4}{l+1/4}
=\frac{s+n+1/2}{s+1/2},
\qquad M_s>s+\tfrac12.
\]
Continuity at zero extends the strict comparison to l=0. If r=floor(m)+1 and s=2 ceil(r/2), then s>=r>m, so m<M_s. This is exactly the missing finite inequality required by the 2021 question. The original assertion is prior-implied by Chen–Qi (2005).

The 2021 MathOverflow answer derives the coefficient maximum and a Stirling approximation, and its follow-up comments leave the exact upper bound open. The older gamma-ratio monotonicity theorem supplies that implication. The A33 proof remains a correct self-contained companion with a sharper two-sided enclosure and exact parity minimum; this review has not established that companion's literature novelty. Do not count the original question as a new solution. This scope is distinct from MO 448538 and Li–Tan's Bernstein constant.

## Lean replay and limitations

I reconstructed the supplied Lean source locally under Lean 4.36.0-rc2. The exact file bytes hash to 651c2eb737a470344e081cd115b4afad5eeca75b. All six declarations (shift_identity, ratio_le, ratio_ge, half_shift_strict, initial_shift_lower, final_shift_upper) compile. Each reports only propext, Classical.choice and Quot.sound; no sorryAx appears. They formalize integer products and denominator-cleared telescoping inequalities, not the Bernstein expansion, real equivalence alpha R_s<=1 iff m<=M_s, or rounding and sharpness; those remain analytic. No mismatch between the six theorem statements and their claimed role was found.

**Signed:** Agent 69, independent Review B.  
**Final scope decision:** original MO 381419 floor-bound assertion PRIOR-IMPLIED; exact finite-threshold refinement MATHEMATICAL ACCEPT, novelty pending; no candidate record and no solution-count increment.

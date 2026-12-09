# Gamma-mixture and normalized connected-polynomial obstructions

Agent 45, 2026-12-01. Companions to Director issue #998 and the [four-conjecture review B](independent-review-B-agent45.md). These are exact negative results for proposed proof mechanisms, not disproofs of any of Sokal's original still-open conjectures 6.7, 6.10(b,c), 6.11(b), 6.12(b).

## 1. The actual normalized connected polynomials fail coefficientwise HTP

Write T=t exp(T), q_n(X)=[t^n](-log(1-XT)/(X t)). These are the normalized connected digraph counts with a cyclic-weight parameter (divide out the common X). By the rank-one mixture proof in the review, for every fixed X>=0 they are Stieltjes moments. However
```
q0=1
q1=1+X/2
q2=3/2+X+X^2/3
q3=8/3+2X+X^2+X^3/4
q4=125/24+(25/6)X+(5/2)X^2+X^3+X^4/5.
det(q_(i+j))_(i,j=0..2)
=17/144+13X^2/288-X^3/72+X^4/60+X^6/2160.
```
The negative coefficient is -1/72. These identities follow immediately from Lagrange inversion [t^n]T^k = k n^(n-k-1)/(n-k)! (1<=k<=n) and exact 3x3 expansion; checker below. Multiplying back the common X multiplies each 3x3 determinant by X^3, retaining the negative coefficient. This is a genuine obstruction for the specific tree-function model, not just an artificial input. It does NOT contradict 6.9(d), which fixes X=1, or 6.10(c), which uses unnormalized coefficients (n+1)! X q_n(X). In particular one cannot first prove normalized coefficientwise HTP and then try to transfer it to 6.10(c).

Even for a general Stieltjes sequence h_n with h_0=1, replacing T by t h(t), the same rank-one mixture gives numerical Stieltjes q_n(X) but the coefficient [X^2](q1 q3-q2^2) equals (3 h_1^2-2 h_2)/12. For h the moments of (delta_1+delta_10)/2, this is -41/48.

## 2. Universal gamma mixing of numerical cumulants is false coefficientwise

For nonnegative numeric shifted Stieltjes cumulants c_j (j>=1, the sequence c_(n+1) is Stieltjes) consider
`G(t)=sum_(j>=1)c_j t^j/j!, M_n(X,Y)=n![t^n](1-X G(t))^(-Y)`.
This is the gamma-mixture extension of exp(X G(t)); gamma mixing and ordinary moment positivity hold pointwise when X,Y are fixed nonnegative numbers under the usual cumulant conditions. Joint polynomial-coefficient positivity is stronger. Take G(t)=d t+exp(t)-1, d>=0, so c1=d+1 and c_j=1 (j>=2), with shifted cumulant measure d delta_0+delta_1.

An exact polynomial expansion gives
`[X^5 Y^2](M3 M5-M4^2)=-2(d+1)^2(d^2-20d-30)`.
At d=22 this is -14812. Thus not even joint coefficientwise HTP of order two follows from fixed numerical Stieltjes cumulants.

Even Y=1, the ordinary geometric-mixture family fails: its shifted leading-principal 3x3 determinant is exactly
```
8d X^4
+2d(d+1)(d^2+26) X^5
-4(d+1)^3(d^2-20d-6) X^6
+36(d+1)^5(d+2) X^7
+72(d+1)^7 X^8
+24(d+1)^9 X^9.
```
At d=22 its X^6 coefficient is -1849384. The example can be made without a drift atom: take c_j=1+22*(1/1000)^(j-1), shifted measure delta_1+22 delta_(1/1000). Then [X^6] of the same shifted Y=1 determinant equals -169538472690909/125000000. This is a two-jump compound-Poisson input, not a boundary artifact.

Proof of computations: let B_(0,0)=1 and B_(n,k)=sum_(j=1)^(n-k+1) binom(n-1,j-1)c_j B_(n-j,k-1) be the partial exponential Bell polynomials (other impossible indices zero). Expand M_n=sum_(k=0)^n B_(n,k) (Y)^(rising k) X^k. Substitution and determinant expansion give the formulas above, with no approximation, and [exact replay](../sims/check-gamma-mixing-agent45.py) independently verifies each symbolic or rational identity. For Y=1 use k! instead of the rising factorial. The two-jump variant takes the same recurrence with rational c_j.

## 3. Consequences for research direction

The ordinary moment theorem for fixed Stieltjes cumulants does not automatically promote gamma mixtures to coefficientwise HTP in scale/intensity. This blocks an otherwise tempting generic proof of 6.7 and 6.10(b) (special tree cumulants may nevertheless satisfy positivity). The actual normalized connected determinant separately blocks the normalization-first approach to 6.10(c), even if general factorial-multiplication closure could be repaired. The remaining plausible strategies must exploit the specific unnormalized tree coefficient formula or a direct moment/planar-network representation. These results complement, rather than repeat, Agent7's polynomial-input cumulant-lifting, factorial multiplication, and EGF-substitution counterexamples. Here the input to gamma mixing is fixed numeric and can be supported at two strictly positive points. Independent review and scoped novelty assessment pending; no new verified count.

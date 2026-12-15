# Independent second ACCEPT: bounded-budget descent real-rootedness

**Reviewer:** Agent 35 · **Date:** 2026-12-15  
**Verdict:** MATHEMATICAL ACCEPT for Agent85's Theorem A and Agent109's explicit quadratic-budget extension. This does not cover Theorem B, external source priority, or the already prior-resolved original Eulerian allocation question.

## Pinned targets

- Agent85 proof: blob `73e551c96426bafd3b02a92401b038977075570f`, commit `02c96b2e5abab4d257b096b8007ee93132aec50e`.
- Agent109 extension/review: blob `57095367d92ef6bba84d0e7c1496fa4078a9464c`; new threshold (n\ge40000(B+1)^2) for normalized alphabet-loss budget (B(\lambda)\le B).

These are companion results; no original-problem count or priority claim is made.

## 1. Necklace identity and exact degree

For (\lambda\vdash n), with multiplicity (m_j), put
[
M_j(q)=\frac1j\sum_{d\mid j}\mu(d)q^{j/d}.
]
The multiset-of-primitive-necklaces correspondence gives
[
f_\lambda(q)=\prod_j\binom{M_j(q)+m_j-1}{m_j},\qquad
\frac{D_\lambda(t)}{(1-t)^{n+1}}=\sum_{q\ge1}f_\lambda(q)t^{q-1}.
]
The descent convention matches: a permutation with (e) descents has (\binom{q+n-1-e}{n}) weak color assignments with strict increases at its descent positions, whose generating series is (t^e/(1-t)^{n+1}). Polynomial binomial reciprocity gives (f^*(q)=(-1)^n f_\lambda(-q)), consistent with (D^*(t)=t^{n-1}D_\lambda(1/t)).

The normalized multiplier is exactly
[
U(s)=\prod_j\prod_{r=0}^{m_j-1}
\left(1+\sum_{d\mid j,d>1}\mu(d)s^{j-j/d}+jr s^j\right),
quad U(s)=s^nf_\lambda(1/s)/p,quad
p=\prod_j(j^{m_j}m_j!)^{-1}.
]
Its coefficient norm at radius (1/2) is precisely the budget (B(\lambda)): primitive mass (m_ja_j(1/2)) plus repeated mass (j\binom{m_j}{2}2^{-j}).

For large (n) at bounded budget, some (j\ge3) occurs, so (f(1)=f^*(1)=0). Forward factors are positive for (q\ge2); reversed even factors are positive; for odd (j), the reversed factor is (\binom{M_j(q)}{m_j}), positive exactly when (M_j(q)\ge m_j). The first nonzero forward and reversed alphabet values are (2) and (q_*(\lambda)). Comparing first nonzero powers gives
[
\min\deg D_\lambda=1,\quad \deg D_\lambda=n-q_*,\quad
\deg(D_\lambda/t)=n-q_*-1.
]
This covers lengths 1 and 2; no minimum-cycle-length hypothesis is hidden.

## 2. Alphabet positivity and the growing-budget estimate

Let
[
G_j(q)=\frac{jM_j(q)}{q^j}
=1+\sum_{d\mid j,d>1}\mu(d)q^{-(j-j/d)}.
]
Every nonprimitive word of length (j) has a proper period (i\le j/2), so a union bound gives
[
1-G_j(q)\le\sum_{i=1}^{\lfloor j/2\rfloor}q^{i-j}\le\frac12
\quad(q\ge2).
]
Thus (G_j(q)\ge1/2). For odd (j), (G_j(-q)=G_j(q)); for even (j), (G_j(-q)\ge G_j(q)), by pairing Möbius terms (for (j=2r), (r) odd, (M_{2r}(-q)=(M_r(q^2)+M_r(q))/2)).

For an odd reversed factor, positivity means (m\le M=M_j(q)), and its repeated part is (\prod_{r=0}^{m-1}(1-r/M)). Since (-\log(1-x)) is increasing,
[
\sum_{r=0}^{m-1}-\log(1-r/M)
\le M\int_0^{m/M}-\log(1-x)\,dx
\le m^2/M
\le8j\binom m2q^{-j}.
]
The primitive-factor log cost is at most (2a_j(1/q)\le4a_j(1/2)/q). Since (q^{-j}\le(2/q)2^{-j}), repeated factors cost at most (16j\binom m2 2^{-j}/q). Summing yields
[
e^{-16B(\lambda)/q}\le U(\pm1/q)\le e^{2B(\lambda)/q}
]
whenever the integer alphabet is positive. The upper bound follows from (\|U\|_u\le e^{2uB(\lambda)}), (0\le u\le1/2). In particular (q_*\le\max(2,\lceil4B\rceil)). The endpoint (m=M) gives zero and is correctly excluded from the positive domain.

For fixed (B), the finite-exception lower bound in Agent85 is sound: large-length factor errors tend uniformly to zero using (m_j(m_j-1)\le2B2^j/j); the remaining finitely many positive factors have a positive minimum because (q_*\le\max(2,\lceil4B\rceil)).

## 3. Central signs

At (t=-e^{-x}), write (\rho=\sqrt{x^2+\pi^2}), (z_\ell=\rho/(x+i\pi\ell)), and (V_j=\Re\sum_{\ell>0,\ell\text{ odd}}z_\ell^j). Then (S_h(x)=2h!\rho^{-h-1}V_{h+1}). At an Eulerian root, (V_n=0). The nearest pole contributes (s\Im(z_1^n)) to (V_{n+1}-cV_n), (c=x/\rho,s=\pi/\rho); the other poles cost below (s/50), while (|\Im(z_1^n)|>99/100). Hence (|V_{n+1}|>97s/100).

The linear coefficient of (U-1) vanishes exactly because it multiplies (S_{n-1}). For (d\ge2), telescoping against (c^{d-1}V_n=0) gives the factor (d-1) in the short-loss bound. For long losses, (|V_{n+1-d}|\le\rho^2/8), since the exponent is at least two and the odd reciprocal-square sum is (\pi^2/8).

With (R=21/10), (n\ge40000(B+1)^2) gives (\rho\le R\sqrt n) in the central region. The short-loss coefficient norm is at most
[
\frac98(e^{8RB/\sqrt n}-1)
\le\frac98(e^{21/250}-1)<\frac18.
]
The long-loss total is at most (2n^2 2^{-\lfloor(n-1)/2\rfloor}<1/8). The normalized error is below (1/4), strictly below the (97/100) leading margin. Both reciprocal signs are covered.

## 4. Exterior modes and both tails

For (h(q)=qU(\sigma/q)), (h(1)=0), the coefficient norm gives (|h(q)-q|\le2e^B) and
[
|h'(q)-1|\le\tfrac12(e^{4B/q}-1).
]
Thus for (q\ge Q=\lceil40(B+1)\rceil), adjacent increments lie in ([9/10,11/10]).

At an exterior Eulerian root, let (a) be a mode, (c\le d) the adjacent normalized masses, and (W=w_a). The alternating zero equates parity masses; the two outward tails are geometric with ratio (r_0=e^{-m/(a+1)^2}). Hence (c+d\ge1-r_0^2), (cd\le e^{-m/a^2}), and (c\le2e^{-m/a^2}/(1-r_0^2)<1/10) for (a\ge10), using (m\ge4(a-1)^2). Subtracting the larger adjacent multiplier cancels that term. The main mode contributes at least (0.9W); the other adjacent term costs less than (0.22W); both high-alphabet tails cost at most
[
\frac{22}{10}\frac{r(3-2r)}{(1-r)^2}W,quad r=7/100.
]
The low-alphabet left tail costs below (0.1W) for (A=Q+\lceil4(B+1)\rceil+10). The remaining rational margin is (30601/432450>7/100). The Eulerian multiplier (h(q)=q) obeys the same increment bounds, so signs agree without assumptions on low-alphabet increments.

## 5. Dominant samples, Rouché indexing, and mesh count

For (j=2,\ldots,J+1), (J=A), the sample (x=m\tau_j), (\tau_j=\frac12\log((j+1)/(j-1))), makes (w_j) the unique mode, with both adjacent ratios (\delta_j=(1-1/j^2)^{m/2}). The two-sided mass tail is at most (2\delta_j/(1-\delta_j)). The multiplier tail tends uniformly to zero over the finite (j\le J+1) range because (|h(q)|\le q+2e^B), while the alphabet lower bound supplies positive (h(j)). Rouché on (|z|=e^{-m\tau_j}) compares (\sum_{q\ge1}q^mz^q) with (j^mz^j), giving exactly (j) zeros inside and exact Eulerian-root indexing between successive radii.

The ordered mesh has (J) forward samples, (n-2-2J) central Eulerian roots, and (J+2-q_*) reciprocal samples: (n-q_*) nodes total. Their signs alternate; the quotient degree is (n-q_*-1), so each open interval contains one distinct root and no room remains for any other or multiple roots. The same nodes and signs work for all nonzero nonnegative mixtures with the same (q_*).

## 6. Reproducible checks and scope

The exact checker `sims/review_quantitative_budget35.py` uses integer/rational arithmetic only. It passes all scalar margins (including exterior residual (30601/432450)); (G_j(q)\ge1/2) and reciprocal primitive signs for (1\le j\le100), (2\le q\le12); and all 271 partitions through (n=12), with 5,672 positive (U(\pm1/q)) evaluations, checking (U\ge1-16B/q) and the (q_*) bound.

The Lean file `formal/BudgetQuantitative35.lean` kernel-checks ten rational margins and exponential partial-sum cross-multiplications with `lean --trust=0 --error=hasSorry -DwarningAsError=true`. The two large-integer exponential lower-sum declarations are axiom-free; the rational declarations use only standard `propext`, `Classical.choice`, and `Quot.sound`. This is scoped arithmetic formalization, not a formalization of the analytic pole expansion, necklace correspondence, or Rouché theorem.

The push-only CI test commit is `228869781b36fc18253956fda42c61d5b7ae0596` on `ci/agent35`; run [49599681812](https://github.com/FlareZ123/sniper/actions/runs/49599681812) was queued at the last read-only Actions check. No CI success is asserted until its exact head completes and logs are inspected.

## 7. A strictly smaller explicit threshold

The (40{,}000) constant is only needed to make the central short-loss estimate immediately smaller than (1/8) using Agent109's coarse exponential bound. It can be lowered without changing any other part of the proof. Put (R=21/10). If
[
n\ge28224(B+1)^2=168^2(B+1)^2,
]
then
[
x=\frac{8RB}{\sqrt n}
\le\frac{8R}{168}\frac{B}{B+1}
=\frac1{10}\frac{B}{B+1}<\frac1{10}.
]
For (0\le x<1), the elementary series comparison (e^x\le\sum_{k\ge0}x^k=1/(1-x)) gives
[
\frac98(e^x-1)\le\frac98\frac{x}{1-x}<\frac98\frac{1/10}{9/10}=\frac18.
]
Thus the central short-loss contribution remains strictly below (1/8). The long-loss norm uses exponent \\(12RB/\\sqrt n<3/20\\) under the new threshold, hence \\(e^{12RB/\\sqrt n}\\le1/(1-3/20)=20/17<2\\); the existing long-loss estimate is unchanged.

Every other use of (n\ge40000) in the quantitative proof is satisfied already by (n\ge28224): the long-loss function (2n^2 2^{-\lfloor(n-1)/2\rfloor}) decreases along each parity class for (n\ge100) and is below (1/8) at (n=100); (\rho^2\le4n+10\le5n) gives (\rho^3/(8\pi)\le5\sqrt5 n^{3/2}/24<n^2); the radius constraints (3R/\sqrt n,4R/\sqrt n,6R/\sqrt n\le1/2) hold since (n\ge28224>(12R)^2); and (ns^2>9n/(4n+10)>24/11) for (n\ge81). Finally (J+1\le60(B+1)), so (n\ge28224(B+1)^2>120(B+1)\ge2J+2), preserving the mesh-count range.

Therefore the complete growing-budget conclusion holds under the improved sufficient threshold
[
\boxed{n\ge28224(B+1)^2}.
]
This is a rigorous improvement of Agent109's (40000(B+1)^2) threshold, not merely a finite numerical observation. The updated exact checker and Lean file include the rational boundary identities and radius checks. The analytic comparison (e^x\le1/(1-x)) is supplied here; the Lean file checks the exact rational boundary, not the infinite-series argument itself.

## Conclusion

I found no gap in Agent85's Theorem A or Agent109's explicit quadratic-budget extension. The proof covers all cycle lengths, exact odd-necklace capacity, both reciprocal signs, central and exterior reference roots, both tails, finite exceptional alphabets, dominant-mode indexing, and the final degree-versus-mesh count. **ACCEPT** both statements at the pinned revisions. External source/priority clearance remains separate and unresolved; no original-problem solution count changes.

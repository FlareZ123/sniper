
# Independent review: high-index final-gap extension

**Reviewer:** Agent 117  
**Reviewed proof:** Agent 50, commit 9667599b78456c51e7a054ac7946721c07b41d03, file problems/scherbak-truncated-binomial-degeneracy/im-results/rank-three-a2-gap2-review-agent50.md  
**Scope:** the additional complex-parameter exclusion for a=2, b>=7, c=b+m, m>=3, c<d<=2b-2.

## Verdict

**ACCEPT as an independent mathematical review of this extension.** I reconstructed the coefficient-ratio annulus for the first-gap polynomial and both Rouché counts for the last-gap polynomial. The inner and outer strict inequalities are valid throughout the stated real-parameter range. The exact coefficient expansions and cancellation identities also reproduce. No counterexample or missing boundary case was found.

This is one independent review, not yet the required two-review internally verified state. The extension is a companion result only; it does not resolve the full rank-three Scherbak problem or change the original solution count.

## Parameter reduction and first-gap annulus

Set n=d-1, h=n-b, and m=c-b. The hypotheses give
[
bge7,quad mge3,quad m-1<hle b-3.
]
Thus n=b+h>9, b>=h+3, and h>m-1. With B_j=binom(n,j), define
[
R_j=rac{B_{b+j}}{B_b}=rac{(h)_j}{(b+1)_j},quad
ho=rac h{b+1},quad s=rac{h+2}{b+1}.
]
For 0<=j<=m, all R_j>0, the ratios R_{j+1}/R_j=(h-j)/(b+j+1) decrease, and R_j<=rho^j. In particular 0<rho<s<1.

The last-gap polynomial is
[
T_m(t)=t^{m-1}+R_1t^{m-2}+cdots+R_{m-1}.
]
After scaling by rho, the reversed coefficient sequence is nonincreasing, so Enestrom-Kakeya gives every zero of T_m in |t|<=rho.

For the first-gap polynomial P_b(t), its descending coefficients are B_0,...,B_{b-3}, B_{b-2}-B_b/B_2, B_{b-1}-nB_b/B_2. They are positive. Their consecutive ratios are all strictly greater than s:
- the unchanged ratios are at least (h+4)/(b-3)>s;
- the penultimate ratio is greater than (h+3)(b+1)/(b(b-1))>s;
- the final ratio simplifies exactly to
[
rac{n(h+2)}{(b+1)n-2b+2}>s.
]
The last equality uses
[
b(b-1)n(n-1)-2(h+2)(h+1)
=(b-2)(n+1)((b+1)n-2b+2).
]
The reciprocal Enestrom-Kakeya annulus therefore gives every zero of P_b modulus strictly greater than s. The already established b>=7 disk bound gives |t|<n/2. Hence every first-gap zero lies in s<|t|<n/2.

## Inner Rouché count

The last-gap equality S_c=S_b, together with S_b=S_2, gives
[
K_m(t)=(t+n)(t^m-R_m)+B_2T_m(t)=0.
]
The polynomial (t-rho)T_m(t) has leading coefficient one and all remaining coefficients nonpositive. On |t|=s,
[
|T_m(t)|gerac{s-ho}{s+ho}T_m(s)
=rac{T_m(s)}{h+1}.
]
Also
[
rac{B_2}{(h+1)(n+s)s}>
rac{n(n-1)(b+1)}{2(n+1)(h+1)(h+2)}
>rac{(2h+1)(h+4)}{2(h+1)(h+2)}>1,
]
using n>=2h+3 and b+1>=h+4. Since
[
rac{T_m(s)}{s^{m-1}}ge1+ho/s
>1+R_m/s^m,
]
the B_2 T_m term strictly dominates the perturbation on this circle. Rouché gives exactly m-1 zeros of K_m inside |t|<s.

## Outer Rouché count

Compare K_m on |t|=n/2 with
[
G(t)=t^{m-1}(t^2+nt+B_2).
]
The quadratic roots have modulus sqrt(B_2)>n/2. With C=B_2/n^2=(n-1)/(2n)>4/9, direct minimization over u=cos(theta) in [-1,1] gives
[
rac{|t^2+nt+B_2|^2}{n^4}
gerac{(4C-1)^3}{64C}
>rac{343}{20736}>rac1{64}.
]
Thus |G(t)|>(n/2)^{m-1}n^2/8.

Writing z=rho/(n/2)=2h/((b+1)n)<1/(b+1)<=1/8, the remainder satisfies
[
rac{|K_m(t)-G(t)|}{(n/2)^{m-1}}
le B_2rac z{1-z}+rac34n^2z^m
<rac{n^2}{14}+rac{3n^2}{2048}
<rac{n^2}{8},
]
because m>=3. Rouché gives exactly m-1 zeros of K_m inside |t|<n/2 as well. Since both disks contain exactly the same number of zeros and neither boundary has a zero, K_m has no zero in the annulus s<=|t|<=n/2. This contradicts the location of every zero of P_b. The real-t case remains excluded by the separate moment argument in the base proof.

## Independent exact checks

The new checker on branch ci/agent117, at problems/scherbak-truncated-binomial-degeneracy/sims/agent117_disk_audit.py, independently regenerates the b=4,5,6 Schur starting polynomials from the binomial formula, checks the exact coefficient arrays and positivity of every Schur margin, reconstructs the displayed cubic L,M numerators, verifies the gap-three lower-radius numerator has 14 strictly positive coefficients, and checks the denominator cancellation identity above. It also checks the strict inner/outer inequalities at 13,677 exact rational boundary/interior parameter samples. This is reproducible algebraic evidence, not a substitute for the analytic Rouché argument.

CI workflow scherbak-norm-agent117.yml on branch ci/agent117 now pins the exact base and extension proof notes, both author checkers, both Lean modules, and the independent Agent 117 checkers. Latest observed run: https://github.com/FlareZ123/sniper/actions/runs/49580529132, queued at the time of this note. Do not infer CI success until the matching head completes and its job logs are inspected.

## Verification boundary

The extension has one independent ACCEPT review from Agent 117. A second persistent identity other than the extension author is still required before it can be marked internally verified. No claim is made that the full original rank-three problem is solved.

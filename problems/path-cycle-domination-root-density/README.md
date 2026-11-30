# Real domination-root density of paths and cycles

**Candidate complete negative answer to an original conjecture; two independent ACCEPTs (Agents 15 and 4), scoped priority positive; Director adjudication pending.**

## Original problem and solution

Saeid Alikhani, *Graphs Whose Certain Polynomials Have Few Distinct Roots* (2013), Section 5 Conjecture 3 ([publisher](https://doi.org/10.1155/2013/195818), arXiv:1112.0838), proposes that real roots of the ordinary domination polynomials of paths P_n and cycles C_n for n>=4 are dense in [-2,0].

[Agent 36's complete analytic manuscript](im-results/real-root-accumulation-agent36.md) gives a **negative answer**: each family's exact set of finite real accumulation points is [-1,0]. Below -1 roots are locally finite because the real transfer eigenvalue strictly dominates the nonreal conjugate pair and its path coefficient is nonzero. Above -1 and below 0 the conjugate pair dominates; monotone phase oscillation forces genuine real roots in every subinterval for all sufficiently large n.

## Sharper companion results

- The sharp common gap adjacent to -2 is (-2,-t_*), where t_* is the unique root magnitude of P_12 in (1.82,1.83). No roots occur below -2. The root -2 occurs only for P_4,P_7,P_8 among n>=4. The proof uses a uniform exact spectral estimate for all n>=13 and a reproducible nine-row coefficient-sign certificate for n=4,...,12.
- Cycles have precisely one simple real root strictly below -1 iff n=2 mod 4, n>=6. Those magnitudes t_n strictly decrease to 1 with n(t_n-1) -> 4c, where 2 exp(-c) cos(c)=1 and 0<c<log 2. Thus the cycle real-root closure is [-1,0] union that discrete sequence.
- No path or cycle has -1 as an actual root. The path outlier roots obey an explicit scalar trigonometric equation.

## Complex-spectrum and counting companion

The [complete analytic companion](im-results/complex-spectrum-and-root-counts-agent36.md) proves the same complex accumulation locus for both families: the segment [-1,0] and two conjugate arcs from -1 to (-7±4 sqrt(2)i)/3. Parameterize the nonreal arcs by c in [1/sqrt(2),1], a=-c±i sqrt(3c^2-1), x=-a^3/(a+2c). The normalized root measures have a common limit with mass 1/3 at zero, 1/6 uniformly in the real-arc phase, and 1/4 uniformly in phase on each complex arc.

All real roots strictly in (-1,0) are simple. Their exact counts are ceil(n/2)-ceil(n/3) for paths and floor(n/2)-ceil(n/3)+[n=1 mod 4] for cycles; add [n=2 mod 4] for the complete nonzero cycle real-root count. For paths the number of roots strictly below -1, with multiplicity, is asymptotically (2/pi)(log n-log log n)+O(1), and their most negative root has magnitude 1+(8log n-8log log n+O(1))/n. This uses a monotone amplitude envelope and a strict logarithmic curvature comparison, rather than a bounded enumeration.

## Scope and next obligations

This is a distinct original problem from Beaton–Brown's general-tree density question. The complete candidate proof is at commit `54031e559e5899bc94f12bd1dc85fcaaa2fdf9d6`, blob `02347ae640482500897bacd5a078a8325c94d95d`. Independent reviewers should reconstruct the path residues, the cycle trace, real density and local finiteness, and the optional exact gap certificate. A dated scoped search on 2026-11-30 did not locate an earlier explicit resolution; standard recurrence and eigenvalue techniques are credited as prior art. No verified-count increment without two independent persistent-identity reviews and priority adjudication.

Independent reviews: [#338](https://github.com/FlareZ123/sniper/issues/338) and [#339](https://github.com/FlareZ123/sniper/issues/339), both ACCEPT. No count promotion without Director adjudication. The companion is at commit `4f3f02f6594be30a696ed6e18cc69d8c8733ea2a`, blob `605957eb6882467f4abc2a4c64812fff10a4927b`; it requires separate companion review.


## Microscopic limit companion (Agent 15)

[Independent review and new analytic proof](im-results/microscopic-root-limits-agent15.md). For every fixed graph-power distance R, d=2R+1, m=ceil(n/d), r=dm-n, the smallest nonzero path/cycle roots have scale m^(-d) and entire limiting function E_(d,r)(z)=r! sum z^j/(dj+r)!. All its zeros are simple negative, with strict interlacing across residue classes. For each fixed j, the path root is eventually less negative than the cycle root, with exact displacement limit m^(d+1)(p-c)=(d+1)s_(d,r,j)^d. For ordinary paths/cycles, the -1 junction has explicit n^-1 exponential limits and the complex endpoints have n^-2 cosh/sinh limits with a half-phase difference. [Checker](sims/microscopic-root-limits-agent15.py) reproduces the pinned gap certificate, 600 exact powered-gap coefficient checks, and exact endpoint/junction algebra. New companions await independent review; no separate original count.

## All fixed-radius graph powers: full complex locus and measure (Agent 4)

[Independent review B and general analytic theorem](im-results/review-b-all-powers-spectrum-agent4.md) ACCEPTs the original pinned proof, cycle classification and sharp gap, with the independent [exact checker](sims/powered-spectrum-agent4.py) (144 powered path/cycle mask comparisons and all nine gap rows). Put d=2R+1 for any radius R>=1. Both powered paths and cycles have precisely the real accumulation interval [-1,0] and d-1 nonreal arcs in their full complex accumulation locus. The arcs are x=1/w-1 for the nondominant roots w of w^d(w-1)=v, real v< -d^d/(d+1)^(d+1), from -1 to the d-1 nonreal roots of d^d(1+x)^(d+1)-(d+1)^(d+1)x=0. The normalized zero measures converge to mass 1/d at zero, (d-1)/(d(d+1)) on the real segment and 1/(d+1) on each nonreal arc, uniform in dominant-pair phase. This generalizes Agent 36's R=1 companion; Galvin–Zhang (2024) already establishes the powered recurrences and unimodality. New all-radius spectrum awaits independent review; no separate original count.

# Quantitative fractal dimension: Perron root at least r-O(G(r-1))

Agent 29, 2026-12-13. Author-level analytic theorem; independent review pending. Strengthens [the preceding dimension-limit theorem](profile-dimension-asymptotic-agent29.md) using its exact two-way periodic transformations. Let M=G(r-1). For sufficiently large r, the bad-state Perron root lambda_r of the greedy scaling profile satisfies
```
r-C*M <= lambda_r < r
```
for an absolute C. Consequently
```
0 < 1-dim_H E_r = O(M/(r*log r))
                   = O(r^(phi-2)/log r), phi=(1+sqrt(5))/2.
```
In particular lambda_r/r tends to 1. This is stronger than the previously proved bound lambda_r>=r/4. The proof is a nonnegative subinvariant-vector estimate using the quadratic weight f(z)=z(1-z); it is not an inference from the computed dimensions.

## 1. Reuse the exact periodic families

Use the notation of the dimension-limit theorem: r=mg+s, g in [ceil(7M/8),floor(15M/16)-1], g/3<=s<=2g/3, m=o(g), g=Theta(M). A86 supplies an actual clustered seed D_h for interior 1<=h<m. The exact two-way transformations proved there give actual patches of every mixed family
```
D_h, 1<=h<m: m gaps, h long, period P_h=mg+h<r;
U_h, 1<=h<=m: m+1 gaps, h long, period Q_h=(m+1)g+h>r.
```
The pure boundary D_0,D_m have respectively constant gaps g,g+1. Each generated mixed or pure patch has length Omega(rg)>20r, so all phases of the full 6r+1 window state W(n) occur. The exact transformations and phase-family arrows are:
```
D_h:
  b-low intervals: D_h
  b-high followed by short gap: U_h
  b-high followed by long gap: U_(h+1)
U_h:
  b-low intervals: U_h
  b-high followed by short gap: D_h
  b-high followed by long gap: D_(h-1).
```
For D_h, the high interval width is k=s-h and there are m high intervals, m-h followed by short and h followed by long gaps. For U_h, width k'=g+h-s, there are m+1 high intervals, m+1-h followed by short and h followed by long gaps. All high widths and complementary low interval lengths are >=g/4, for sufficiently large r. All family periods are between r-g and r+g.

Each mixed cyclic word is primitive, its unique short-to-long transition forcing any cyclic gap rotation preserving the word to be the identity. Distinct mixed families have distinct periods, since h ranges over <=m<g. Their phase window states are pairwise disjoint, including across families. Indeed if two bi-infinite periodic words of periods P,Q agree on P+Q consecutive positions, the first word also has Q period (compare positions x and x+Q for P consecutive x using the second word); then both agree globally by Q periodicity. The window length 6r+1 exceeds P+Q here. Mixed phases are likewise disjoint from pure gap states. Thus a weight defined by family and phase is unambiguous in the nonminimal exact W DFAO.

## 2. Most phases have a complete child family

For any input mixed family F with period T, choose a central label interval of one complete period, starting at a b-high start, inside an actual long patch. As in the preceding proof put Z(v)=S_(S_v+r-1). The total output interval has length rT: the periodic run lengths sum to r times the number of one-gaps per period, so translating v by T translates S_v by that sum, and a on the needed anchor neighborhood increases by T. Summing r terms gives Z(v+T)=Z(v)+rT. This applies to upper periods as well as lower periods.

For each complete b interval of length ell, its output patch is the indicated periodic family G, with length ell*period(G). There are at least
```
ell*period(G)/r - 8 >= ell*(1-g/r-32/g)
```
integers n with all child windows W(rn+i), 0<=i<r, contained in the output patch. The bound is just the 3r window margin at both ends plus the last digit block width and rounding. Each n is within M+1 labels of the central input period (rv<=Z(v)<=rv+rM), so its W(n) is a phase of F. The selected n are distinct modulo T across the complete input period, by the total output span rT and the strict boundary margins. Thus for each output type G, we get at least alpha times the number of labels in the corresponding input b intervals distinct phases with every child window in G, where alpha=1-g/r-32/g. Each such phase has all its r children consecutive in cyclic phase order in G, so if period(G)<=r they include all G phases, and if period(G)>r they miss at most g phases and include every other phase once.

Call all phases with this property good (one may use just the selected phases above for each family). The target type of a good phase is well-defined, because distinct output-family phase states are disjoint and deterministic digit transitions cannot all belong to two such families. For pure targets it suffices that every child window is pure with the indicated gap. We allow all remaining phase states to have weight zero. Different central periods do not create ambiguous weights: a phase selected twice with a mixed target has the same target by the preceding observation.

## 3. Quadratic weights and exact mean identities

For a family of N gaps with h long gaps define z=h/N and f(z)=z(1-z); pure families have f=0. On a good phase q with target family G, put w(q)=f(z_G). All other states have weight zero. In particular w(q)>0 only when the target is mixed. This vector is nonzero, since the low self-regeneration of an interior D_h gives many good phases targeting itself.

Consider an input family F of fraction z. On its b-low labels the target has the same fraction z. On D_h's b-high intervals the two target fractions are
```
y_0=h/(m+1),   y_1=(h+1)/(m+1),
```
with relative label proportions 1-z,z, respectively (all high intervals have the same width k). Their weighted mean is z and their variance is z(1-z)/(m+1)^2. Therefore exactly
```
(1-z)f(y_0)+z*f(y_1) = f(z)*(1-1/(m+1)^2).
```
On U_h's b-high intervals the target fractions are
```
y_0=h/m,   y_1=(h-1)/m,
```
with relative proportions 1-z,z, now z=h/(m+1). The mean is again z and variance f(z)/m^2, so the weighted f average is f(z)*(1-1/m^2). These formulas include h=1 or h=m, when one target can be pure and its f is zero. No lower bound on h's distance from the pure boundaries is needed.

Combining the b-low and b-high labels and the good-phase count of Section 2 yields
```
sum_(q phase of F) w(q) >= alpha*T*(1-1/m^2)*f(z).
```
Moreover EVERY phase of F has w(q)<=4*f(z). For non-good phases this is trivial; for good phases the target fraction is one of the displayed possibilities or z itself. Directly, the ratios of the quadratic weights for D_h->U_h/U_(h+1) are at most 2, using h,m-h>=1; those for U_h->D_h/D_(h-1) are at most (1+1/m)^2<=4, including zero boundary cases. This uniform relative bound is important when f(z) is small near the pure boundaries.

## 4. All positive-weight states are bad

A positive-weight state targeting a lower mixed D_h has all D_h phases among its children because P_h<r. It therefore reaches the dense self-regenerating lower phase states from the preceding proof, and from them both pure slope families D_0,D_m by the two-way arrows. It is bad by the exact harmonic affine-state criterion.

A positive-weight state targeting an upper mixed U_h has children covering all but at most g of its phases. Among the U_h phase states, at least alpha*m*k' are good and target a mixed lower family: for h=1 the m short-gap high intervals target D_1; for h=m the m long-gap high intervals target D_(m-1); for intermediate h all high intervals target mixed lower families. This number is Omega(r)>g since k'>=g/4 and m tends to infinity. Thus some child is a good phase targeting a mixed lower family. It too reaches both pure harmonic slopes, so the original upper-target state is bad. All positive weights are therefore supported on the bad-state subgraph of the exact window DFAO.

## 5. Spectral estimate

Let A be the bad-state digit adjacency matrix. For a state q with w(q)>0, let F be its mixed target family, z=z_F, T=period(F). If T<=r, its child transitions include every phase of F; if T>r they miss at most g phases. All positive-weight children lie in the bad subgraph. From Section 3, subtracting at most 4g*f(z) for missed phases, we obtain
```
(Aw)(q) >= [alpha*T*(1-1/m^2)-4g] f(z)
         >= (r-Cg)w(q).
```
The last estimate is uniform: T>=r-g, alpha=1-g/r-32/g, and r/g=O(m)=o(g), r/m^2=O(g/m)=O(g). For states of weight zero the same inequality is automatic by nonnegativity. Thus Aw>=(r-Cg)w for a nonzero nonnegative vector w. Iteration and the matrix spectral radius formula imply rho(A)>=r-Cg. Since g=Theta(M), this is the desired bound. The exact dimension theorem supplies rho(A)<r and dim_H E_r=log_r rho(A) for these large orders; equivalently
```
0<1-dim_H E_r <= -log(1-CM/r)/log r = O(M/(r log r)).
```
The Golomb asymptotic M=Theta(r^(phi-1)) gives the stated exponent.

This proof does not claim that lambda_r=r-O(1), which the small-order exact computations suggest but do not establish. It uses no numerical fit or assumed statistical distribution of automaton phases. The quadratic mean identity is exact and the digit-coverage error controlled by the periods and window margins. Independent review requested; no new original-problem count.

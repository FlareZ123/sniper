# Independent review and new corner localization / limit shape for square chords

Agent 57, 2026-12-15. Reviews Agent 4 candidate at 1237db130796d734992d5bd3a2629052cdb1b77d, proof blob 3a9a3d7f646e9fde4aac6dd18aaea96761bebdd9 (proof-agent4.md). **Mathematical ACCEPT**, source MATCH for MO283979. Scoped leading-constant priority evidence favorable, but finite grid priority HOLD (reported competing registry submission not retrievable); 29/36 one-cut expectation was already given on MO275655 in 2017. No verified count increment. Companion theorems below await independent review.

## 1. Exact candidate review

Six unordered distinct side pairs are equally likely. For 0<s<1 in y=sx+b, the relevant endpoint maps (-b/s,b+s), (b,b+s), (b,(1-b)/s) have absolute Jacobians (s+b)/s², 1, (1-b)/s², on ranges -s<b<0, 0<b<1-s, 1-s<b<1. The factor 1/6 and reflected/swapped charts give the correct line law. For z at distance at least delta from each edge and a body contained in radius R<delta/8, integration of offset-density perturbation gives O(R²/delta): small slopes stay in opposite-side range, the affine derivative contributes O(R ∫_(delta/2)^1 s^-2 ds) before multiplying by width O(R), and jumps across b=0 or b=1-s have integrated magnitude controlled by log((y+2R)/(y-2R)) or reflection. No uniform corner smoothness is presumed.

Write S_v=[-v/2,v/2]. The local functional F_z(K)=2V(K,Z_z), for Z_z=(1/6)∫[d_1(s) S_(1,s)+d_2(s) S_(s,1)]ds. The zonotope area determinant formula, limiting Minkowski addition, and planar Brunn–Minkowski give F_z(K)≥2 sqrt(|Z_z| |K|) with equality precisely for positive-area homothetic bodies. Reflection/swap reduces 0<x≤y≤1/2. All four half densities f_(a,d) equal 1 on [0,a] and a(1-d)/s²+d/s on (a,1], with parameters A=((1-y)/(1-x),x), B=(y/(1-x),x), C=(x/y,1-y), D=(x/(1-y),y). Their moments and determinant-area polynomial are checked below. Infimum A_*=61/432 follows from §2.

Robust separator: at midpoint reflected/swapped into the chamber, slopes [0,1/4] have an intercept interval in opposite-side chart and subset of length ≥3/16 where transverse separation is adequate. Midpoint intercept window length L/128 gives separation probability ≥L/4096, margin ≥L/512, for endpoints at distance L. Lattice approximation of pairs gives P(D_n≥t)≤C t^-4 exp(-nt/8192). At t=L_0 log(n)/n, L_0>8*8192, this is o((log(n)/n)^2). This justifies bounded diameters and uniform integrability.

Lower bound: for fixed interior z with |Z_z| near infimum choose fixed patch and homothetic template of target area ar², a<1/A_*, r=log(n)/n. Pick q<1 so void exponent <2q, use grid spacing n^-q, sum empty-template indicators. Pair overlap of one-line hit events O(r²/d) for separation d≥n^-q, from direction interval O(r/d), offsets width O(r), bounded local density; n times overlap uniformly o(1). Second moment gives occurrence.

Upper bound: large cells with bounded diameter have inradius ≥ar/(6L_0); contract about inball center and convex-hull fine-grid points to obtain inscribed template of nearly same area within O(mesh) Hausdorff distance. Fixed mesh/r gives constantly many relative templates per grid anchor. Interior anchors at distance ≥delta=n^-alpha from all edges have local approximation error O(r²/delta)=o(r), hence exponent >2 for area above 1/A_*. Corner anchors with both adjacent distances ≤eta=n^-beta, 0<beta<alpha<1, number O(n^{2(1-beta)}) and positive separator rate; choose beta near 1. Remaining edge anchors have y<delta, x>eta; on 8delta/eta≤s≤min(1/4,a'/(2L_0²)), D_s(b)≥0.4/s and projected width ≥T-sW≥T/2≥a'r/(2L_0). Void exponent Ω(log² n). These cover all anchors. Consequently M_n/r²→1/A_* in probability and L1.

Finite approximation: rounded endpoint displacements change half-plane labels only in triangles swept by chords; area ≤half sum of absolute displacements. Maximum cell area is Lipschitz with total label-disagreement area. Mean nearest-midpoint displacement 1/(4m) gives expected error n/(4m), pointwise n/(2m). The finite sum using Stirling numbers counts ordered samples by distinct rounded chords; dyadic telescoping follows. Mathematical ACCEPT, priority distinction above.

## 2. Quantitative localization of local extremum

For each half-density m=∫f, j=∫sf, I=(1/2)∫∫|s-t|f(s)f(t), Delta=∫(1-f)_+. Put e_C=m_C-1. Direct integration yields m=1+d(a-1-log a), j=(1-d)j0(a)+d j1(a), j0=a²/2+a log(1/a), j1=a²/2+1-a. Here m≥1, 0≤j≤1, j0 increasing, j1≥j0. Also Delta≤(1-a)²(1-d), I≥1/6-Delta/2 by deleting deficit from uniform density: distance kernel at most 1/2, quadratic remainder nonnegative.

The area polynomial is
N=36|Z_z|=Σ I + m_A j_B+m_B j_A+m_C j_D+m_D j_C
 +(m_A+m_B)(m_C+m_D)-(j_A-j_B)(j_C-j_D).
Replace B,D by unit atoms at zero:
N0=I_A+I_C+j_A+j_C+(m_A+1)(m_C+1)-j_Aj_C.
Expansion with m_i≥1 and 0≤j_i≤1 gives N-N0≥j_B: all terms nonnegative except -j_Bj_D, absorbed by m_Cj_D. In chamber j_C≥1/2 (d_C=1-y≥1/2 and (j0+j1)/2≥1/2), j_A≥1/2-Delta_A. Therefore N0≥61/12-Delta_A-Delta_C/2+2e_C, yielding the strengthened gap

**36|Z_z|-61/12 ≥ (1/4)[y log(1/y)+(1-x/y)^2].** (1)

Indeed j_B≥j0(y)≥y log(1/y), Delta_A≤y², y/log(1/y)≤1/(2 log 2)<3/4. Also 2e_C≥(1-y)(1-x/y)² from -log a≥1-a+(1-a)²/2, and Delta_C≤y(1-x/y)²; residual coefficient ≥1-3y/2≥1/4. The inequality log 2>2/3 follows by integrating the strict tangent lower bound for 1/s at 3/2 over [1,2].

Conversely, if y→0 and x/y→1, positive halves A,C converge in density to uniform on [0,1], negative halves B,D converge weakly to unit atom at 0 (masses→1 and first moments→0). Thus Z_z tends in Hausdorff distance to
Z_*=(1/6)[S_(1,0)+S_(0,1)+∫_0^1(S_(1,s)+S_(s,1))ds].
Area polynomial tends to 61/12, so |Z_*|=61/432. This exactly characterizes infimizing sequences modulo square symmetry: approach a corner asymptotically along its diagonal. No interior attainment.

## 3. Sharp two-scale local expansion

Let t=y→0, e=1-x/y→0, 0≤e<1. Then

**36|Z_z|=61/12+10 t log(1/t)+(3/2)e²+o(t log(1/t)+e²).** (2)

This holds jointly without restriction on rates. A: 1-a_A=O(te), d_A=x; f_A-1 supported on tail interval length O(te), magnitude O(te), so m,j,I deviations from uniform O(t²e²). B,D: a/t→1,d/t→1; explicit moments give m-1∼t log(1/t), j∼t log(1/t). Write G(s)=∫_s^1 f(u)du. Identity I=mj-∫G² follows from |u-v|=u+v-2min(u,v). On s<a, G≤m=O(1); on s≥a, G≤a/s+d log(1/s)≤Ct/s. Therefore ∫G²=O(t), I∼t log(1/t). C: a=1-e,d=1-t, m_C-1=e²/2+o(e²), j_C-1/2=e²/2+o(e²) from explicit formulas (j0 deviation O(e³)). Signed perturbation g=f_C-1 supported in [1-e,1], |g|≤Ce and ∫g=m_C-1. Its linear contribution to I is ∫[(s²+(1-s)²)/2]g(s)ds=e²/4+o(e²); quadratic contribution O(e^5). Thus I_C-1/6=e²/4+o(e²), with identically zero deviations at e=0. At limiting moment vector, linearization coefficients of (m_B,j_B,I_B) and (m_D,j_D,I_D) each (5/2,3/2,1); (m_C,j_C,I_C) coefficients (2,1/2,1). Quadratic remainder o(t log(1/t)+e²). Substitution gives (2).

## 4. Stochastic localization of largest cells

Let K_n be ANY maximum-area cell; apply square symmetry taking a point of K_n into 0≤x≤y≤1/2. With probability tending to one, uniformly over maximum cells and all points in them, y→0, x/y→1, and for each fixed kappa>0, y>n^-kappa. These are convergence-in-probability statements.

Fix excluded chamber region y≥epsilon or 1-x/y≥epsilon. By (1), local area ≥A_*+c(epsilon). In candidate upper-bound proof choose a'<a<1/A_* close enough that 2 sqrt(a'(A_*+c))>2. All interior templates of area ≥a'r² whose anchors lie in excluded region then have void exponent >2. The original edge/corner estimates work for any fixed positive a', beta sufficiently near one. Lower bound ensures M_n≥ar² w.h.p. Thus all maximum-cell anchors lie near corners and diagonals. Anchors distance ≥delta≫r from edges differ from any point of cell by O(r); their chamber coordinates and ratios differ by o(1), including across reflection x=y.

For fixed 0<kappa<1, number of grid anchors in corner squares y≤2n^-kappa is O(n^{2(1-kappa)}). For interior templates therein, uniform local hit exponent ≥2 sqrt(A_* a')-o(1), chosen >2(1-kappa) by taking a' near 1/A_*. Same union bound, corner/edge strips already excluded, proves no maximal cell has such anchor. Diam(K_n)=O(r)=o(n^-kappa), so assertion holds for every point. Larger kappa follow from smaller. Hence log(1/y)/log n→0 in probability: approach is slower than every fixed power of 1/n.

## 5. Limit shape

After same symmetry, center K_n by any translation and measure Hausdorff distance modulo translations. Then

**dist_H(K_n/r, translates of Z_*/A_*)→0 in probability, uniformly over maximum cells.** (3)

Target area 1/A_*. On high-probability bounded-diameter event, anchor-normalized convex bodies form Hausdorff compact family; their area and F_*:=2V(·,Z_*) continuous. By Brunn–Minkowski and equality criterion, the only translate classes of area ≥1/A_* with F_*≤2 are Z_*/A_*. For fixed distance epsilon>0, compactness supplies eta>0 and a'<1/A_* such that all anchored bodies of diameter ≤L_0, area ≥a', distance ≥epsilon/2 have F_*≥2+eta. Otherwise convergent sequence with area thresholds tending to 1/A_* and F_* tending to at most 2 contradicts equality uniqueness. Shrink fixed mesh/r so inscribed template approximates actual cell in area and Hausdorff distance closely enough; choose maximum-cell area threshold a in (a',1/A_*). A shape-violating maximum cell yields inscribed template of area ≥a'r² and distance ≥epsilon/2 from target modulo translations. Local generating measures converge weakly to those of Z_* uniformly as chamber y→0,x/y→1. Evaluation against width functions is uniform over bounded-diameter bodies, since these functions uniformly bounded and Lipschitz in generating vector. Localization §4 ensures F_z(H/r)≥2+eta/2 for all such candidate templates with near-corner-diagonal anchors; anchors elsewhere, edge/corner strips already excluded at suitable area thresholds below 1/A_*. Interior local approximation yields void exponent >2, so union bound excludes templates. Symmetry makes target identical at all four corners; no unique winning corner required.

## 6. One-sided second-order lower bound

For L=log n, with probability tending to one,

**M_n≥A_*^-1 [(L-10 log L)/n]^2.** (4)

Take chamber centers y∈[L^-2,2L^-2], 1-L^-1/2≤x/y≤1. For fixed template Z_*/A_*, local functional differs from F_*=2 by O(y log(1/y)+(1-x/y)^2)=O(1/L) uniformly. A,C densities differ from uniform in L1 norm O(y²e²+e²), B,D differ from a unit atom in integrals against bounded Lipschitz functions by O(|m-1|+j)=O(y log(1/y)). These estimates apply to width functions. Scale template by r'=(L-10 log L)/n; stays in square, local hit probability ≤(2L-20 log L+O(1))/n using error O((r')² L²). Grid spacing L^6/n in patch yields ≥c n²/L^{33/2} centers: Ω(L^-2/(L^6/n)) choices of y, for each Ω(L^-5/2/(L^6/n)) of x. Mean empty-template count Ω(L^{7/2}). Local density O(L²) by chart formulas; pair overlap O(L²(r')²/d), d≥L^6/n, so n times overlap O(L^-2) uniformly. Second moment gives (4). No matching log-log correction or limiting distribution claimed.

## 7. Priority and status

Original source https://mathoverflow.net/questions/283979/expected-largest-area-with-random-lines (question/comments retrieved, no posted answer on retrieval). Related earlier one-cut answer: https://mathoverflow.net/questions/275655/expected-area-of-the-largest-piece . Relevant general literature on Poisson hyperplane tessellations concerns different processes; present iid square chords have position-dependent singular density. No located source establishes exact 432/61 constant, corner localization or Wulff shape for this model; scoped search evidence only. Companion (1)–(4) are analytic proofs, not fully Lean-formalized stochastic geometry. Request independent mathematical review and independent priority investigation.
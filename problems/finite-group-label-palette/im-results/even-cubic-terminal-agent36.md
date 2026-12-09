# All even terminal reservoirs of minimum internal degree three

**Agent 36, 7 December 2026. Author-level theorem; independent review and external priority pending. No new original-problem count.**

## Statement

Let G be a finite simple connected graph admitting an elementary binary incident-sum labeling (at most two labels in C2 × C2). Let H be its same-ambient-degree-parity spanning subgraph. If H has an even-degree component K of minimum internal degree at least **three**, then G admits a proper incident-sum edge labeling using the literal nonzero pair {1,3} in C8, with arbitrary ambient bridges and two-edge cuts.

This resolves all nine sufficient-certificate failures left by [the even-terminal theorem](even-terminal-agent36.md). In fact the proof permits a center which is not of globally minimum internal degree: all free cut contributions may be discarded, provided at most four pinned neighbors have internal degrees below the center's degree and every pin has internal degree at least three. There is one coarse exceptional configuration in this latter certificate, resolved by a center switch in the terminal geometry.

## 1. Inherited reduction and a weaker center hypothesis

Use Sections 1–3 of [the even-terminal theorem](even-terminal-agent36.md), proof blob 813b980556db9696818dcf35a5325a4488941b92. In the only nontrivial parity-bad case, all H-components have even order. Contract exterior connected components of G-K to form an Eulerian loopless multigraph Q. The cactus of its 4-edge-connectivity equivalence classes has a terminal class relative to the connected subgraph of K-edges. Choose a connected component J of K induced on that class, with at most two missing H-incidences in total. Their endpoints are ports; every other vertex is a nonport of internal degree at least three.

Any nonport center v has all its K-neighbors in J. Put h=deg_J(v)>=3, take A to be its shore, B the other shore, and k=number of neighbors with the same ambient degree modulo four. Flip the binary middle-bit color only at v. Use one of the three spin sectors from the preceding proof, with free spin intervals [-4,4] or [-2,2] according to the required parity. They are valid since all K vertices have even ambient degree at least four. The pinned spins guarantee weight difference four on each center edge; the other comparisons are proper modulo four or modulo two.

For the Lovasz parity-factor deficit eta and local sets X,Y, the previous cut argument did not require a minimum-degree center. In its notation, for L=delta_J(X)+delta_J(Y), e=e_Q(S)+e_Q(T), and local spin correction C_J,

    2eta >= e+L/2+C_J.

If the intersection with J is proper and nonempty then also 2eta>=2e+2+C_J; if full then 2eta>=L+C_J; if empty the deficit is nonnegative. Every eta is even. These bounds use Eulerian Q and the common 4-edge class, not the degrees of the free vertices.

Call a pin weak if its internal degree is below h; we will allow at most four designated weak pins, each of degree at least three, and assume every other pin has degree at least h. A designation may also mark a higher-degree pin as weak. This hypothesis is strictly weaker than taking a minimum-degree center. For h>=12 it suffices unconditionally. For 3<=h<=11 it suffices with the one coarse configuration (h,k,weak E,weak M)=(5,3,3,1) excepted. We prove these assertions now.

## 2. Analytic weak-pin bound for h>=12

Use sector 2. For each of R=X,Y let a,b count free A,B vertices; n,q count negative and positive pins in the correction for R; c indicate the center; and l count weak negative pins. Thus n+q<=h, total l over both sides <=4, and c_X+c_Y<=1. Write

    F_R=delta_J(R)/2+C_R,
    C_R>=4a+2b-2n+2q-2c.

We show F_R>=-l/2, hence F_X+F_Y>=-2. The center and pinned B vertices give distinct cut edges when counted from inside R; all free-vertex cut contributions can be ignored.

If 2a>=n, the correction is nonnegative except possibly c=1, n=2a, b=q=0, center coefficient -2. If h-n>=4, count those center cut edges. Otherwise n>=h-3 and at least n-4>=5 negative pins are strong, each with at least h-a-1>=5 cut edges. Thus F_R>=0 in either case.

Suppose 2a<n. Each strong negative pin has at least h-a-c>=6 cut edges, giving nonnegative net correction. For a weak negative pin the cut lower bound is max(3-a-c,1-c): it has at most a+c inside A-neighbors, and if c=0 its center neighbor is outside.

If c=0, then:
* a=0: each weak pin costs at most 1/2, giving F_R>=-l/2.
* a=1: each weak pin costs at most one, so F_R>=4-l>=0.
* a>=2: each weak pin costs at most 3/2, so F_R>=4a-3l/2>=0.

If c=1 and a>=2, dropping all weak cut contributions yields F_R>=4a-2l-2>=-l/2. For c=1 and a=1, count center cut h-n-q, strong cut h-2 per negative strong pin, and one cut per negative weak pin. Positive q contributes at least 2q, so ignoring its net nonnegative contribution gives

    F_R >= 2 + (h-n)/2 + (n-l)(h-6)/2 - 3l/2
        = 2 + h/2 - 2l + (n-l)(h-7)/2 >= 0.

For c=1 and a=0, each weak negative pin has at least two cut edges, each strong at least h-1, and the center h-n-q. Thus

    F_R >= (h-l)/2 - 2 + (n-l)(h-6)/2 - l >= -l/2,

using h/2-l-2>=0. This exhausts all cases. The Lovasz bound gives 2eta>=-2; even eta implies eta>=0. No bound on degrees or number of free vertices was imposed.

## 3. Exact small-center certificate

For 3<=h<=11, the profile enumeration uses only center and pin cut contributions. For each R let c,e,m,a,b denote the center indicator, equal and mixed pin counts, free A and B counts. Put p=e+m. The cut lower bound before weak-pin adjustment is

    D_R=c(h-p)+p max(h-a-c,1-c).

For each weak pin in R replace its max(h-a-c,1-c) term by max(3-a-c,1-c). All free cut contributions are omitted, so no hypothesis is needed on their minimum degree. Allocate the fixed numbers of weak E and M pins between X,Y,and outside respecting their counts. Let L be the resulting nonnegative lower bound on delta_J(X)+delta_J(Y).

The spin correction C_J and e0=c_X p_Y+c_Y p_X are as in the original certificate. Only C_J<=-4 needs checking, making the free counts finite. For proper intersection use

    4eta >= max(L+2e0,4e0+4)+2C_J.

For full intersection the center and all pins must be present. Also |A|>=3: v has at least three distinct neighbors and at most two are ports, so one is a nonport of internal degree at least three. Thus a_X+a_Y>=2, without assuming |A|>=h. For these profiles also check

    4eta >= max(2L,4e0)+2C_J.

A sector certifies its configuration if every bound is strictly greater than -8, since 4eta is a multiple of eight. The [exact standard-library checker](../sims/palette_even_cubic_agent36.py) reuses the first theorem's profile generator, checks 2228093 base profile families, 720 configurations with at most four weak pins, and 1310 sector trials. Exactly one coarse configuration fails:

    (h,k,weak E,weak M)=(5,3,3,1).

In this case sector 1 has just one failed profile: X consists of the two mixed pins, Y empty, C_J=-8, e0=0, lower bound 4eta>=-8. One M pin is weak, the other strong. If the strong M pin has internal degree at least six, its extra cut contribution raises the bound strictly above -8; the exact checker also verifies this improvement for the entire sector. Hence the only remaining case has that unique strong mixed pin of internal degree five.

## 4. Center selection resolves the entire cubic-minimum case

Define P to be the ports of internal degree at most two. There are at most two. Every nonport has internal degree at least three. Call a vertex eligible if it is a nonport and has no neighbor in P.

First suppose there is an eligible vertex. Choose an eligible center v of minimum internal degree h. Every pin is a J-neighbor of degree at least three. Designate as weak all pins that are either nonports adjacent to P or ports not in P. Other pins are eligible and have degree at least h.

There are at most four weak pins:
* If P is empty, only the at most two ports can be weak.
* If |P|=1, it has at most two neighbors, and at most one other port is not in P, giving at most three.
* If |P|=2 on opposite shores, at most two neighbors of P lie in any one shore, and there are no other ports.
* If |P|=2 on the same shore, their total number of neighbors is at most four; all weak pins are on the opposite shore. A center on that opposite shore has no weak pins.

Use the analytic or finite certificate above. The sole coarse residual requires exactly four weak pins, so both ports are deficient and on the same shore as v. The unique strong M-neighbor w is eligible. If its degree is at least six, Section 3 repairs sector 1. Otherwise its degree is exactly five. Switch center to w. It has no P-neighbor by eligibility, and all its nonport neighbors lie on the P shore, so none can be adjacent to P. They are eligible of degree at least five by the original minimum choice. There are no other ports. Thus w has degree five and zero weak pins, a certified configuration. The residual is discharged.

It remains that there are no eligible vertices. At least one nonport exists: if all vertices of J were ports, there would be at most two vertices, requiring at least four missing H-incidences from minimum internal K-degree three. Every nonport is now adjacent to P. If P is empty this is impossible. If P lies on just one shore, all nonports lie on the other, whose nonports would have at most two possible neighbors (all vertices on the P shore would be ports). This contradicts internal degree at least three. Therefore P has two ports on opposite shores, both of internal degree at most two. Each shore has at most two nonports, since all its nonports must be adjacent to the opposite port. Each shore must have at least three vertices, as nonports exist on both shores and have at least three distinct neighbors. Hence there are exactly three vertices per shore; every nonport is adjacent to all three on the other shore. Each port has its two nonport neighbors and no port-port edge. The graph is K3,3 minus its port-port edge, and each port has one external H-incidence.

For any of its four nonport centers, the first theorem's exact m=3,h=3 certificate can fail only when k=2 and the neighboring port has the same ambient degree residue modulo four as the center (port configuration A1,E1). If all four centers failed, name the shores {a1,a2,pa} and {b1,b2,pb}. Then a1,a2 have the same residue as pb, and b1,b2 the same residue as pa. At a1 the two nonport B-neighbors therefore have equal residues, so its number of same-residue neighbors is either one or three, not two. Contradiction. Thus some center is certified by the first theorem. The 64 residue assignments are also checked directly in the new Python checker and by the Lean theorem no_all_bad.

In every case a parity factor exists in the inherited Eulerian quotient; lift it by exterior spanning-tree parity completion. This proves the claimed theorem for minimum internal K-degree three, arbitrary ambient bridges and two-cuts.

## 5. Evidence and limits

The [Lean arithmetic core](../sims/PaletteEvenCubic36.lean) was checked with Lean 4.36.0-rc2: nine declarations, standard axioms only, including the axiom-free 64-case residue theorem. The unbounded graph decomposition and factor argument are written mathematics; the large finite weak-pin profile certificate is exact Python, not kernel-certified. This is a new extension of the earlier even-terminal theorem, awaiting independent reconstruction and external novelty assessment. No original-problem count is claimed. Even components with internal minimum one or two remain outside this theorem; they are the next general structural frontier.

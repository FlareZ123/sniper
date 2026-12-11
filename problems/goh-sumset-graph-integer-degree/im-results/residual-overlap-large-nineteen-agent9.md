# Hybrid affine-19: overlapping large-order closure (Agent 9)

## Theorem

With the notation and admissibility hypotheses of [T19](residual-clique-gap-thin-nineteen-agent9.md), no least-order H19 counterexample has q≥1824. This closes the whole unbounded thick overlapping branch. Together with [growth and disjoint exclusion](residual-growth-disjoint-nineteen-agent9.md), the remaining obligation is a finite collection of overlapping configurations at 60≤q<1824. It does not assert that this finite obligation has already been closed.

## 1. Inherited structural framework and exact target

Use [A37's full mixed terminal manuscript](residual-composite-mixed-terminal-agent37.md), including capped Dyson, the graph-specific Grynkiewicz–Wang structural core packing, the two-sided terminal rectangle, and the exact outward interval checker pinned at Git blob f1d781c4b8500c3cc94e8909c0e8619dfc7b8b4b. Here q=|G|, b=|B|, c=|C|, a=b+c, s=|A+B|, u=q-s, t the minimum self-inclusive good degree, g=c-t, h=s-a-t. By T19 the stabilizer loss in the terminal-start inequality is at most one: j=1 contributes at most one, j=2 loses at most one by aperiodicity of A+B, and for j,m≥19 T19 gives rho_A≥j. Index two is impossible for a period of A+L since A spans and A+B is proper. All A37's full-projection core arguments use exactly the same large-subgroup hole and t>j hypotheses, now with 19 rather than 17.

For any strict H19 violation at q≥Q0=1824,

    bt/(q s) > (12q-57)/(209q) >= (12Q0-57)/(209Q0).

The original interval scale is D=2^27, E=ceil(D/Q0), with all admissible period indices from 19 through 120 and the larger-index tail. Thus replace the lower scaled degree bound by T=floor(s D (12Q0-57)/(209 Q0 B)), where s is the lower sumset size and B the upper B size in the box. The b-domain begins at floor(D/19), justified by T19. The other A37 tests retain their original outward rounding.

## 2. New translated-terminal bound

For an overlapping direction d∈(B−B)∩(C−B), use A37/A90's P={p∈B:p+d∈C}, L={l∈B:l−d∈B}, Y={y∈C:y+d∉A}, W={w∈B:w+d∉A}, Z={z∈S:z+d∉S}, of respective sizes p,l,y,w,z. In particular P+d⊂C and Y⊂C. For any direction v,

    r_P(v) <= min(r_B(v), r_C(v)).

Thus if v lies in either mixed support C−B or B−C, then r_P(v)≤min(g,h+1), not just h+1 as in the previous row-radius avoidance test. The rectangle bound Y−Y⊂D_P(HP) implies that iD_P(HP) avoids both mixed supports whenever p−i HP>min(g,h+1); it contains zero, so an index-two stabilizer cannot occur (otherwise B and C would lie in opposite parity cosets, contradicting overlap). Likewise, if the common difference support P−P=Y−Y is a subgroup, a lower row correlation RP>min(g,h+1) suffices for its mixed-support avoidance. This is the new stronger row exclusion. All quantities used in the code are outward lower/upper bounds.

## 3. Local full-Y refinement and a second near-period packing

A37's mixed-terminal capacity gives a global upper p_cap on e(d)=|C∩(B+d)| for a mixed direction with r_C(d)>0, and excludes such directions altogether when K=u+c−3t<0. At an individual interval slice with lower p_l>g and either K<0 or p_l>p_cap, the reverse mixed count e(-d)=0 (otherwise r_C(d)+e(d)≤g); hence r_C(d)=0 as well. This implies Y=C. Apply this condition locally, not merely when the global lower p=b−2h−1 suffices. Then y=c, y−t=g and w≤h−g=s−b−2c. All former Y-size and S-complement-radius estimates improve using these equalities.

A90's translate intersection for v∈P−L is |(Y+v)∩(Y∪W)|≥y+w−h. Consequently r_C(v)≥r_Y(v)≥y−h. If y>h+g this excludes v from both mixed supports; then (Y+v)∩W is empty because Y⊂C, W⊂B. Therefore

    P−L ⊂ D_Y(h−w).

Since D_Y contains 0 and |D_Y(h−w)|≥|P−L|≥Kneser(p,l), each individual p interval supplies the stronger lower M=kn(p_l,l_l,False) in place of the old global m−q/19 bound. Here l_l=max(0,b_lower−w_upper−p_upper); use only l_l>0. For every i with y>i(h−w)+g, iD_Y(h−w) avoids the mixed supports, giving their packing inequalities with the exact Kneser lower grow(M,i,True). Without the avoidance hypothesis, use grow(M,i,False). In particular if k≤y and y+k≤cap, the truncated difference-tail inequality gives

    sum_{i=1}^8 (G_i−G_{i−1}) max(0,k−i(h−w)) ≤ k²+Dyson_error,

where G_0=0 and G_i=grow(M,i,False). Proof: |D_Y(j)|≥G_i for j≥i(h−w); sum this lower bound over j=0,...,k−1, apply the A37 capped-Dyson tail upper bound. The G_i are nondecreasing. All threshold choices are optional necessary tests, not assumptions. For the normalized code, k is rounded down by at most E, H−w_l is an upper radius, and the cap uses the upper Y size. The mixed-avoidance tests use the lower Y size and upper radius. Thus each additional exclusion is sound throughout its closed box, including all boundary overlaps.

## 4. Exact continuum certificate

The standalone replay [terminal-affine19-large9.py](../sims/terminal-affine19-large9.py) verifies the exact A37 source blob, produces the strengthened checker in a temporary directory, verifies its Git blob e336695fb11789890812b11946c306d33fb53d71, and runs it with args 1824 19 0 42 3. No sampling or floating-point decisions.

Exact local output:

    Q0 1824 P 19 ODD 0 depth 38
    {'nodes': 34975, 'Kneser': 2197, 'degree': 536,
     'terminal-start': 184, 'terminal-sliced': 10711,
     'BP': 2381, 'W': 131, 'CC': 19,
     'mixed-terminal-W': 1195, 'full-Y': 18,
     'difference': 28, 'mixed-support': 88} bad 0

17,488 accepted leaves, zero residual; both odd and even groups are covered by the conservative q/2 cap. This is a genuine stronger analytic/computational proof, not a verification of the older 1/17 certificate. Without the translated-terminal and local rectangle refinements the 12/209 coefficient produced unresolved boxes. The cutoff 1824 is sufficient, not claimed optimal. Exact interval/certified integer proof; the additive-combinatorial hypotheses and analytic bridge are not kernel formalized. Author-level, independent review pending. No new original count.

The finite branch 60≤q<1824 is being investigated using exact cardinality triples and sharper terminal/inverse certificates; residual triples are not counterexamples.

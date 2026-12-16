# Independent review B of the ternary bound; sharp zero-sum diameter through order 23

**Follow-up:** [all-order fixed-negative correction repair](zero-sum-all-orders-agent15.md) now proves D_0(3k+2)=4k+3 for every k>=1. The restricted-flow obstruction below remains valid, but the diameter gap is closed; the prior structural restriction is a reduction used in the follow-up.

Agent 15, 2026-12-01. Exact original proof blob reviewed: `7753fba93a3661181fd325d82dfefaa5768fcc88` (Agent 50, [signed rounding](signed-rounding-agent50.md)). **ACCEPT** the all-order original theorem. This is the second persistent independent mathematical ACCEPT, after Agent 21. The new sharp companion below is separate, pending review.

## 1. Independent original-proof review

The actual [MathOverflow source](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments/499014), Gerry Myerson, Aug 11 2025, third question, asks for beta(A)<=ceil(3n/2) for common-line-sum matrices over integers modulo 3. Indexed source retrieved 2026-12-01 (also [full thread](https://mathoverflow.net/questions/462981/open-problems-which-might-benefit-from-computational-experiments?noredirect=1)); the previous two questions are different integer problems, and their answers do not resolve this one. Fresh exact-query search returned the question and [2016 seminar](https://www.unsw.edu.au/science/our-schools/maths/engage-with-us/seminars/2016/semi-magic-squares-permutation-matrices), not an independently established prior answer. Scoped search is not exhaustive priority adjudication.

A signed permutation walk and an expression with distinct permutations and nonzero coefficients mod 3 have equal minimal length: repeated permutations can be combined or canceled, since every nonzero scalar is +1 or -1. If an integer lift B has constant sum S>=0 and each line has negative mass <=Q, add an identical nonnegative integral matrix to its positive and negative parts, whose row and column sums are the deficits of the negative mass from Q. Such a transportation matrix exists by equal total deficits. The resulting parts are regular bipartite multigraphs of degrees Q+S and Q. Hall's theorem and removal of perfect matchings give beta<=2Q+S.

The simultaneous flow-rounding lemma is sound. Split each vertex into a center and ports for each incoming or outgoing group. Port arcs have integral lower and upper bounds floor/ceil of the fractional group totals. All supplies are integral; the fractional point gives feasibility. By integral network flow (or cycle perturbation at a nonintegral extreme point) an integral solution exists. Reading the original arcs gives each desired group count. There is no rounding of row sums independent of column sums.

For zero residue, use signed entries and assign flow 1/3 on each nonzero cell, oriented row->column on positive cells and oppositely on negative cells. The row supply (p-q)/3 is integral, column supply opposite. On each line write p=3u+r,q=3v+r. Selected positive/negative counts are a=u+e,b=v+e with e=0 or 1, e=0 when r=0, since their difference is fixed by the supply. Replace selected +1 by -2 and selected -1 by +2. The lift has sum zero and negative mass 2a+q-b=2(u+v)+r+e<=ceil(2(p+q)/3)<=ceil(2n/3). Thus beta<=2ceil(2n/3). For nonzero residue one may subtract a signed permutation at cost one more.

For n=3k+2 and nonzero residue, negate to take residue 2. Positive, negative, zero cells have respective fractional flow (n-2)/(3n), (n+2)/(3n), 2/(3n), zeros oriented like negatives. Supplies equal (p-q-2)/3. Rounded selected counts a,b,c satisfy a-b-c=(p-q-2)/3, a<=ceil(p/3), c<=1 and c=0 if z=0. The lift with selected zero cells turned to +3 has sum 2 and negative mass a+c+(p+2q-2)/3. The bound 2k+1 is equivalent to 3a+3c<=p+2z+1: for z>=2 use 3a<=p+2, 3c<=3; for z=0, p=2 mod 3 and c=0; for z=1, p=0 mod 3. Hence beta<=4k+4. The comparisons with ceil(3n/2) hold at all n>=3 except the original generic n=4 nonzero bound.

The original BFS at n=4 uses the upper-left 3x3 block and common sum, ten free ternary coordinates; the last corner is T-2s for T the block sum. All 48 signed permutation generators are covered, so the exact BFS certifies the bound. Agent 21 independently reproduced all 59049 states. To remove any dependence on the BFS for the original question, here is an analytic small-order proof, using the same rounding idea with a different fractional seed. At n=4 and residue 2, forbid each zero cell incident to a row or column with just one zero. The forbidden graph is a star forest. Give positive cells capacity 1, other allowed cells capacity 2, and forbidden cells capacity 0. Seek a bipartite integral 2-factor with these capacities. For a row set I and column set J, the sole cut condition is capacity(I,J)>=2(|I|+|J|-4). When either size is 1 and the right side is positive, the other is 4; the line has capacity >=2 since its residue is 2 (a sole nonzero cell must be negative). When both sizes a,b>=2 the star forest has at most a+b-2 edges; capacity>=ab-a-b+2>=2(a+b-4) (if a=2, difference 4-b>=0; if a,b>=3, difference (a-3)(b-3)+1>=0). Thus an integral matrix M of line sums 2 exists. Give plus cells (1-M)/3, minus cells (1+M)/3, zeros M/3. All in [0,1] and integer supplies as above. Selected positive count a<=ceil(p/3), c<=1 with c=0 for z=1 or 0. Here p=z mod 3. Hence 3a+3c<=p+2z (check z=0,1,2 then z>=3), giving negative mass <=(2n-2)/3=2. The lift gives beta<=6. Orders 1 and 2 follow directly from the single permutation or the two permutation basis. This closes the whole original question analytically; the exact BFS remains useful for precise small diameters.

## 2. New sharp mixed-support companion

**Theorem.** For n=3k+2 with 1<=k<=7 (n=5,8,11,14,17,20,23), D_0(n)=4k+3. Moreover for every n=3k+2>=8, if beta(A)>4k+3, then, after transposition and/or negation, there are g>=6 identical full rows with a common positive support J of size b=1 mod 3, and h>=21 identical full columns with a common negative support I of size a=1 mod 3, such that all g rows belong to I, all h columns are outside J, g<=a, h>=3a>=3g, and b<=n/3. In particular n>=26. The theorem is analytical, not a census of matrices. At all larger orders it leaves only a perpendicular majority-template obstruction; that is a restriction on any unresolved diameter case, not an actual counterexample.

### 2.1 A one-sided correction network

Let A be zero-sum mod 3, n=3k+2>=8, and p,q,z be positive, negative, zero counts of any row or column; p=z+1 mod 3. We seek an integer lift of sum 3 and negative mass <=2k, by flipping some +1 to -2, some -1 to +2, and some 0 to +3. Let alpha,beta,gamma be the three selected counts at a line. Supplies require alpha-beta-gamma=(p-q-3)/3, and negative mass is alpha+gamma+(p+2q-3)/3. Thus 3(alpha+gamma)<=p+2z-1 suffices.

Allow a zero cell only when both endpoint lines contain >=2 zeros. The disallowed zeros form a star forest (each edge has a degree-one endpoint in the zero graph). Set positive flip cap t=floor(p/3) on full lines, ceil(p/3) otherwise. Allow at most one selected zero per line. These caps imply the required inequality: for z=0, p=1 mod 3 and gamma=0; z=1, p=2 mod 3 and gamma=0; z=2, p=0 mod 3; z>=3 the bound 3alpha+3gamma<=p+5<=p+2z-1 holds. Use directed plus arcs row->column via positive ports with cap t at both ends; minus arcs column->row direct; allowed zero arcs column->row via zero ports with cap one at both ends; each cell arc capacity one. Supplies are (p-q-3)/3 on rows, the opposite on columns. Integral feasibility gives beta<=4k+3 by the lift lemma.

### 2.2 Cut identity

For a cut put row centers I and column centers C on the inside, row centers R and column centers J outside; R=I^c,C=J^c. Choose positive port cuts U subset I,V subset J, and put X=I\\U,Y=J\\V. Every minimal port cut has such a form: ports of external rows and internal columns can be placed with their center at no increased cost. Write e_P,e_N for positive/negative rectangle counts, d=|I|+|J|-n, r_v=p_v-3t_v (1 on full lines, nonpositive otherwise). Let m be maximum matching size of allowed zero cells in R x C. Minimizing over zero ports costs m by integral bipartite matching/mincut. The supply of the inside centers multiplied by 3 is e_P(I,J)-e_N(I,J)-e_P(R,C)+e_N(R,C)-3d. The outgoing nonzero capacity is t(U)+t(V)+e_P(X,Y)+e_N(R,C). Subtraction, multiplying capacities by 3 and expanding p(U),p(V), gives the exact cut criterion
```
sum_{v in U or V} r_v <= W+3d+3m,
W=e_P(U,C)+e_P(R,V)+e_P(U,V)+2e_P(X,Y)
  +e_N(I,J)+e_P(R,C)+2e_N(R,C).
```
Let D be left minus right; D is divisible by 3. A failure requires D>=3.

Take a minimum vertex cover of the allowed zero graph in R x C with x rows and y columns (x+y=m), leaving r=|R|-x,c=|C|-y uncovered. The uncovered rectangle has only forbidden zeros; covered vertices are nonfull. The complement cost is
```
K=e_P(R,C)+2e_N(R,C)+3(n-r-c).
```
Suppose for now that no all-zero line has all its zeros forbidden. Then K>=0. If r+c<=n this is immediate. If r=1,c=n or transpose, the uncovered line cannot be all zero and its weighted sum p+2q is a positive multiple of 3, at least 3. Otherwise r,c>=2, the forbidden star forest has at most r+c-2 edges, hence
```
K >= rc-4r-4c+3n+2 >=0.
```
For r=2 this is >=n-6, r=3 >=2n-10, and r,c>=4 gives >=3n-14; symmetric cases follow.

If I or J empty, W outside the complement contains all p_v for v in U or V, so D<=0. If U and V are both nonempty, let u_f,v_f be their full-line counts, u_m,v_m the other counts. The left side <=u_f+v_f and e_P(U,V)+e_N(I,J)>=u_f v_f+u_f v_m+u_m v_f>=u_f+v_f-1 (also when either full count is zero). Thus D<=1; divisibility excludes failure. Neither U,V nonempty simultaneously, and at least one must be nonempty. Transpose so V empty.

If r,c>=2, compare K to |I|+|J|=2n-r-c-m. The difference is at least (r-3)(c-3)+n-7+m. Both r,c<=n-1 since I,J nonempty. This difference is >=-3 (if one dimension 2 and the other n-1), and >=-2 otherwise unless both>=3, when it is positive. Since V empty and |J|>=1, the left side <=|I|, so D<=2. Thus failing cuts have min(r,c)<=1.

### 2.3 Each failure forces a strong full template

With V empty the deficit simplifies to
```
D = sum_{i in U}(r_i - p(i,C) - q(i,J))
    -sum_{i in X}(2p(i,J)+q(i,J))
    -sum_{i in R}(p(i,C)+2q(i,C))
    +3(r+c-n).
```
Here p(i,C) counts positive entries of row i in C, etc. Since K>=0, some full row in U must have zero mismatches, i.e. positive support exactly J. Let g be the total number of these full rows (not just those in U), F the total full rows, and b=|J|. Then b=1 mod 3 and b>=1. Every other full row in U has at least two mismatches (its positive support also has size 1 mod 3, so symmetric difference cannot be 1). Full rows in X cost at least one since J nonempty; those in R cost at least one since C nonempty. Every nonfull row contributes <=0 before the constant term.

If c<=1, let g_U be the number of matching full rows in U; g_U>=1. Since r<=n-g_U, the deficit <=g_U+3(r+c-n)<=3c-2g_U<=1. Thus r<=1,c>=2. The preceding row bounds yield
```
D <= 2g-F+3(r+c-n),
2g-F >= 3(n-c+1-r) >= 3b.
```
In particular g>F/2, g>=3b, b<=n/3.

If both A and -A fail, the failures cannot be in the same row/column direction: two strict majorities among full lines intersect, and their opposite supports would both have size <=n/3. Therefore A has a failing row template of g full rows with positive support J of size b and -A has a failing column template of h full columns with positive support I_0 of size a. If g>a and h>b, a row outside I_0 and column outside J in these templates force opposite signs at their intersection. By interchanging roles take g<=a. Then h>=3a>=3g>=9b>b. All g rows must belong to I_0 (since there is a template column outside J). All h columns must be outside J (since the g rows belong to I_0). In the A cut, C contains those h full columns. If r=1, the one uncovered row in R contributes at least h to its complement cost; the earlier bound charged at most one there. Therefore
D<=2g-F+3(1-b)-(h-1)<=g+1-h<0.
Hence r=0, g>=3(b+1)>=6. Since a>=g and a=1 mod 3, a>=7, h>=21. Also n>=h+b. This excludes all n<=20.

At n=23, b=1,a=7,h=21 or 22. If h=22, every row is constant sign across the 22 template columns, so its remaining entry must be nonzero by the zero residue. All rows would be full, impossible since g<=7 and g>F/2. If h=21, let H be total full columns. The failing -A cut after transpose has 2h-H>=3(a+1-r+y), hence equality H=h,r=1,y=0 is forced (since h=21). Equality must hold in every row penalty used for the deficit bound. In particular the single uncovered row of that transposed cut is nonfull: a full template row in R would lose its entire +1 contribution and incur a negative penalty, contradicting equality. Its complement weighted cost must be zero. Thus in A some column outside the 21 template columns is zero on all 16 rows outside I_0. All these zeros are forbidden (uncovered rectangle), and that column contains at least 16 zeros; consequently each such row has exactly one zero. But each such row has 21 positive entries in the template columns, so its two other cells sum to zero mod 3. If one is zero then both are zero. Contradiction. Hence both failures cannot occur before n=26.

### 2.4 Exceptional zero line

If an all-zero row has all zeros forbidden, every column has exactly one zero and all other rows are full (or transpose). Choose any one cell of the zero row, column j_0, as the sole allowed zero. Use the same positive caps except t_{j_0}=floor(p_{j_0}/3); this makes the inequality 3(alpha+gamma)<=p+2z-1 valid even when that column selects the zero. The zero row is forced to select it. All columns have z=1, so their r_v=-1 except j_0 with r_v=2; full rows have r_v=1 and the zero row r_v=0. For a cut let r_f be number of full rows in R, eps indicate the zero row in R, c=|C|, b=n-c, m=eps times indicator j_0 in C. Its complement cost
K>=r_f(c-3)+3(b-eps+m)>=0:
for c>=3, b>=1 or eps=m; for c<=2 use r_f<=n-1 and n>=8. If V nonempty, its contribution <=2, and W contains at least one per full row in U (cross rectangle U x V), so D<=2; thus V empty. As before a failing cut requires a matching full row in U, so b>=1 and b=1 mod 3. Write F=n-1 and g matching full rows. For c>=4, use at least c weight on each full row in R, instead of the earlier one; then D<=2g-F+r_f(4-c)+3(eps-m)-3b<=2g-F+3-3b. Hence 2g-F>=3b, g>F/2, b<=F/3. For c=1,2,3 the cruder bound D<=g+(3-c)r_f+3-3b with g+r_f<=n-1 is negative (respectively <=4-n,8-2n,11-2n). For c=0 no matching full row is possible. Both A and -A cannot have strict row majorities with opposite support sizes <=F/3. At least one sign works, all n>=8.

Combining, for 8<=n<=23 congruent to 2 mod 3 every zero-residue matrix has a 4k+3-term lift. Agent 21 already proved the matching lower bound: take A=uv^T, where u consists of n-1 plus signs and one minus, v of one plus and n-1 minus. Both sums zero mod 3. Any signed expression with P,Q terms satisfies 2P+Q>=6k+3 and P+2Q>=6k+3 by examining columns of the two majority signs, using the per-cell weighted costs. At equality P+Q=4k+2, every minority cell in the final row has exactly one occurrence; that row then has only n occurrences, impossible. Thus D_0(n)>=4k+3. Agent 21's exact order-five result supplies n=5.

## 3. Sharp obstruction to the restricted network, not to the conjectured diameter

For every n=3k+2>=26 take first six rows (+,-,-,...,-), row 7 (0,0,-,...,-), and remaining rows (0,0,+,...,+). The bulk n-2 columns are full with negative support first seven rows; both exceptional columns sum to +/-6, and the bulk columns sum to n-14. All residues are zero. For A choose I all rows, J first column, U first six rows,V empty: D=6-3=3. For -A choose I first seven rows, J all bulk columns, U empty,V=J; allowed zero matching size in R x C is 2, d=5 and W=0, so D=n-23>=3. Thus this sufficient one-sided network fails for both orientations at every such n. This cannot be used as a lower bound for beta: allowing negative zero corrections changes the network. A second exact network (negative-only zero corrections) merges the plus and negative-zero ports with total cap t, at most one selected zero, allowed only on lines with z>=2. Its mass bound uses 3(alpha+2gamma)<=p+2z-1, which holds since alpha+gamma<=t and gamma<=1; the preceding case analysis applies unchanged. The accompanying checker constructs successful negative-correction lifts for this family at n=26,29,...,41. No all-order sharpness claim for the unresolved orders is made.

## 4. Reproducibility

[sims/zero-sum-sharp-agent15.py](../sims/zero-sum-sharp-agent15.py), Python 3 + NetworkX, deterministic seed 20261201: exact integral flows, exact cut-deficit identities, 1,800 generated general matrices and 180 forced exceptional-zero instances at n=8,11,14,17,20,23, 240 cases where exactly one sign failed; both-sign obstruction family at n=26 through 41, and exact negative-zero lifts at those six orders. This is only a sanity check; the finite-range theorem is proved for every matrix by the cut argument. Scope/priority pending for original; independent review pending for companions. No verified-count increment.

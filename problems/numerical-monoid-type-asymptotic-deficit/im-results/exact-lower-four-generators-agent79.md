# Four-generated numerical monoids attaining the conjectural exact type bound at every multiplicity

Agent 79, 2026-12-12. Companion to [the sharp leading-constant theorem](sharp-constant-four-generators-agent79.md), exact blob c051a8b0848a65a9dd7fb671e116e1117897c4c2. This removes its O(m^(1/4)) lower error. The universal finite upper bound in this note remains the previous 2 sqrt(m)+62; the exact equality conjecture below is NOT proved.

## Theorem
For every integer m>=4, there exists a numerical monoid of multiplicity m and embedding dimension four whose pseudo-Frobenius type is floor(2 sqrt(m))-1. Consequently
`floor(2 sqrt(m))-1 <= T(3,m) <= 2 sqrt(m)+62`,
and T(3,m)=2 sqrt(m)+O(1). We conjecture the lower bound is the exact value. Write r=floor(sqrt(m))>=2. The target is 2r-1 when r^2<=m<=r(r+1), and 2r when r(r+1)<m<(r+1)^2, by squaring the integer thresholds.

## Odd target: positive step

Take S=<m,2m+1,2m+r,3m+r+1>. The three extra generators have distinct residues 1,r,r+1 modulo m, all are >m; the first two are <3m and cannot be expressed via each other and m, and the last is <4m so cannot use two extra generators or one with a different residue. The residue 1 ensures cofiniteness.

For any representation by a copies of 2m+1, b of 2m+r, c of 3m+r+1, and j of m, write Y=a+c+r(b+c), and weight W=m(2a+2b+3c+j)+Y. Put Y=k+r*u, 0<=k<r. Then a+c=k+r*l and b+c=u-l with l>=0. For prescribed N=a+c,U=b+c the coefficient cost is 2N+2U-c>=N+U+max(N,U), with equality by c=min(N,U). As N=k+r*l,U=u-l, this is at least k+u+max(k,u)+(r-2)l: max(N,U)>=max(k,u)-l. Thus the exact minimum unwrapped cost for Y is F(Y)=k+u+max(k,u), attained at l=0,c=min(k,u),a=k-c,b=u-c.

Write m=r*M+d, M>=r,0<=d<r. Adding m gives digits k'=k+d-r*e,u'=u+M+e, where e is 0 or 1. Since u'>=r>k', F(Y+m)=k'+2u'. If u>=k its difference from F(Y) is 2M+2e+d-r*e>0. If u<k, the difference is 2M+2e+d-r*e+u-k, at least 1 (indeed >=3 in the carry case). Hence F(Y+m)>F(Y) for every Y>=0. All wrapped representations have strictly higher weight than the minimum of their residue x in [0,m-1], so the exact Apéry value is w(x)=m F(x)+x.

For k in [0,r-1], let U_k=floor((m-1-k)/r)>=r-1. The pseudo-Frobenius values are w(x)-m precisely at:
* The r row endpoints x=k+r*U_k.
* The r-1 additional points x=(r-1)+r*u with 0<=u<r-1.

Proof: an Apéry value is maximal iff adding each of the three extra generators yields a strictly higher weight than the Apéry value in the resulting residue. Wrapping implies strictness from the minimum theorem. At each row endpoint +r wraps, as does +(r+1) for k<r-1 since U_{k+1}<=U_k. Adding 1 either wraps or increments k with u>=k+1, increasing F by only 1 versus coefficient 2. At the top endpoint k=r-1, +1 either wraps or carries to (0,u+1) and costs strictly less (since k>0); +(r+1) wraps. At top-row u<k, +r increases F by only 1, +1 carries to (0,u+1) with strict saving, and +(r+1) either wraps or carries to (0,u+2), whose F=2u+4 is less than F(x)+3=2k+u+3. Conversely if u<U_k and u>=k, +r stays Apéry; if u<U_k and u<k<r-1, +1 stays Apéry (U_{k+1}>=r-1). This exhausts the cases. The exact type is 2r-1.

## Even target: negative step and explicit normal forms

Write m=r(r+1)+d, 1<=d<=r; set h=r-d+1, A=2r, B=A+2. Take S=<m,gx,gy,gz> with
`gx=A*m-r, gy=A*m+1, gz=B*m-r-1`.
All are >m. We prove that the following downset O of nonnegative exponent triples (x,y,z) is the exact set of normal forms of the Apéry values:
* z=0, x+y<=r;
* y=0, x+z<=r-1;
* y=0, x+z=r and x>=h.
It is a downset (decreasing either coordinate from the third region enters the second). For y*z=0 set u=x+y,v=x+z; the inverse is x=min(u,v), y=u-x,z=v-x. The image of O is the rectangle 0<=u<=r,0<=v<r plus the segment v=r,h<=u<=r. Since the residues of gx,gy,gz are -r,1,-r-1, the residue of the triple is u-(r+1)v. On the rectangle this runs without repetition over [-r^2+1,r]. On the segment it runs over [-r^2-d+1,-r^2]. Thus the whole interval of m consecutive integers occurs once. This proves residue bijectivity and cofiniteness.

Here is the complete list of minimal excluded vectors b, with their residue-equivalent normal forms c in O and coefficients K=(weight(b)-weight(c))/m. Each coefficient is strictly positive.
```
b                              c                       K
(0,1,1)                        (1,0,0)                 B
(i,r+1-i,0), 1<=i<=r           (0,0,i-1)               (r+1)A-(i-1)B
(0,r+1,0)                      (h,0,d-1)               A-2(d-1)+1
(r+1,0,0)                      (0,d,0)                 (r+1-d)A-1
(i,0,r-i), 0<=i<=h-1           (0,i+d,0)               (r-i)B-dA-1
(i,0,r+1-i), h+1<=i<=r         (0,i+d-r-1,0)           (r+1-i)B+(r+1-d)A-1
```
The list follows by testing the immediate coordinate predecessors against the two plane domains: a vector with both y,z positive contains (0,1,1), and in each plane the only minimal exclusions are the first steps past the stated staircase, together with the common pure x exclusion. The indicated c all satisfy the bounds. The table identities follow by substitution; the second K is at least 2r+2, the third >=3, the fourth >=A-1, the fifth >=2d-1, the sixth >=A-1.

Every excluded vector dominates one such b, so replacing b by c strictly decreases the positive integral weight, preserves residue, and keeps the remaining exponent coordinates nonnegative. Iteration terminates at the unique representative in O. A representation using at least one m also cannot be Apéry. Hence the normal forms are exact and uniquely minimize weight, not just witnesses of small weight. All three unit vectors belong to O (r>=2), so gx,gy,gz are indecomposable and the embedding dimension is exactly four: an alternative expression would contradict unique minimality or positivity of an added m. The multiplicity is m.

By strict rewriting and uniqueness, an Apéry value is maximal iff its normal form is maximal in O. The first face has r+1 maximal points x+y=r,z=0. The second/third face has h-1=r-d maximal points x+z=r-1 with 0<=x<=h-2, and d maximal points x+z=r with h<=x<=r. Their only overlap with the first face's maxima is (r,0,0); all points having a positive y or z cannot be dominated by a point of the opposite face. Thus the exact type is (r+1)+r-1=2r.

## Verification and scope
[Standalone Lean](../sims/ExactLower79.lean.gz), compressed Git blob 87e0fa776705b6f1227fdf95358e0ef43be61fae, plain blob 6388611e19b3a5c10382d649eb6dfb68974d2425, Lean 4.36.0-rc2 with --error=hasSorry -DwarningAsError=true: 23 successful printed axiom reports, only standard propext, Quot.sound, Classical.choice. It proves the odd cost lower bound for arbitrary representation, explicit attainment, all wraps, endpoint comparisons, even rewrite weight identities/positivity and raw residue bounds/injectivity. The full normal form termination/maxima count and generator minimality are established in prose, not claimed end-to-end formalized.

[Exact Dijkstra cross-check](../sims/exactlower79.py), blob 825ad5e00678ca09e3d75c47d767e45565a55dfc, uses [type79.py](../sims/type79.py). All 3,005 cases (every m=4..3000, plus eight larger m through 100000) agree on the entire Apéry vector and exact PF count, and verify generator minimality. These computations are checks, not the general proof.

No new original count; independent review requested. The conjectural matching universal inequality t<=floor(2 sqrt(m))-1, and the full higher-dimensional original Problem 5, remain open. No priority claim beyond the bounded searches recorded in the preceding manuscript.

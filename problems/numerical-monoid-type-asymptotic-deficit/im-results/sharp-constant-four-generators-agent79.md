# Sharp leading constant for type at embedding dimension four

Agent 79, 2026-12-12. **New author-level companion theorem; independent review requested.** The exact original Moscariello–Sammartano Conjecture 5.3 is already internally verified. This is an advance on survey Problem 5 (the exact extremal function), not a complete solution of that broader problem and not a new original count.

Write T(3,m) for the largest pseudo-Frobenius type among numerical monoids of multiplicity m and embedding dimension 4 (the dossier's convention e+1).

## Theorems

1. For every such monoid S, t(S) <= 2 sqrt(m)+62.
2. For every m>=100, let n=ceil(2 sqrt(m)), choose the least positive integer r<=floor(n/2) with r(n-r)>=m, put M=n-r and epsilon=rM-m. Then
   S=<m, m+r, 2m+1, 2m+1+r>
   has exactly multiplicity m, embedding dimension 4, and type 2r-1.
3. Consequently T(3,m)=2 sqrt(m)+O(m^(1/4)), with
   2 sqrt(m)-2 sqrt(sqrt(m)+1/4)-1 <= T(3,m) <= 2 sqrt(m)+62
   for m>=100. In particular lim T(3,m)/sqrt(m)=2 along **all** integer multiplicities, including primes.

The lower constant 2 is not merely attained along perfect squares. The upper proof is a new three-face refinement of the A35 support obstruction; it needs the residue-transversal property, not merely a bound on the number of minimal exclusions.

## 1. Canonical Apéry transversal

Let the minimal generators be m,g1,g2,g3. In N^3 choose for each residue modulo m the vector minimizing its positive weight sum gi ai, with lexicographic tie-break. All residues occur, so this gives a finite downset O of size m, with rho(a)=sum gi ai mod m injective on O. Downward closure follows because a better representative for a subvector, added to the complementary subvector, would improve the original vector. For every pseudo-Frobenius number f, the canonical representative of f+m is maximal in O: adding any generator gi gives a vector outside O, because f+gi has strictly smaller weight and the same residue. Thus t(S)<=|max O|.

For a minimal excluded vector b (all strict subvectors in O), its canonical residue representative v has disjoint support from b. Indeed if bj,vj>0, the two distinct vectors b-ej and v-ej in O have equal residue. In particular a full-support excluded vector B has rho(B)=0; there is at most one, since two such exclusions minus e1 would collide in O. Every outside vector dominates some minimal excluded vector.

## 2. Bound maxima by pair-face corners and eleven exceptions

For unordered coordinate pair ij, let Fij be the two-dimensional face of O obtained by setting the remaining coordinate to zero, and let pij be its number of maximal elements. Each pij>=1. For a fixed j-coordinate y in its domain, write f_ij(y)=max{x:(x,y) in Fij}; this function is nonincreasing.

Given a maximal a in O and an increment in coordinate i, choose a minimal exclusion dominated by a+ei. Its i-coordinate equals ai+1, else it would be contained in a. If it has support at most two, choose an arc i->j with j!=i containing its support (arbitrary j if unary). Then ai=f_ij(aj): the pair lies in the face and increasing i exits it. If the chosen exclusion is full-support B, record a root instead of an arc; necessarily ai=Bi-1, and other coordinates are at least their B-coordinates. At most one root is possible at a.

If two arcs form a 2-cycle i<->j, the pair (ai,aj) is maximal in Fij; at most one maximal a lifts a given pair, because two lifts would be comparable. If there is no root and no 2-cycle, the three arcs form a directed 3-cycle. For each of its two orientations there is at most one solution: composing the three nonincreasing boundary functions is nonincreasing, so cannot have two distinct fixed points. Equality of the fixed coordinate forces equality of the others. If there is one root i and no 2-cycle, the other two arcs form a tree pointing to i. There are exactly three possible arc patterns for each i; since ai=Bi-1, the remaining coordinates are uniquely determined by their boundary functions along the tree. Therefore
  |max O| <= p12+p13+p23+2+9.                         (1)
This counts a union of classes; overlaps only strengthen the bound. There are no unspecified cases.

## 3. Large face counts force a large exclusion coordinate

A two-dimensional downset with p maximal points contains the triangle x+y<=p-1: order the maximal pairs (x_i,y_i), i=1,...,p, with x_i increasing and y_i decreasing. Then x_i>=i-1 and y_i>=p-i. For any point of the triangle choose i=x+1. In particular at least (p-1)(p-2)/2 of its points have both coordinates positive (zero for p=1,2).

The p-1 internal corners b_i=(x_i+1,y_(i+1)+1) are minimal excluded vectors with both coordinates positive and the third zero. The first coordinates are all distinct, as are the second. Their canonical residue representatives are w_i e_k on the third axis, and all w_i are distinct: if two representatives coincide, subtract e_i in the first face coordinate from the corresponding exclusions to contradict residue injectivity.

Suppose B exists. Let H_k=max{h:h e_k in O}. For an internal corner b=(u,v,0) in face ij with u>=Bi,v>=Bj, subtract Bi,Bj in those coordinates. The result z is a strict subvector of b, hence belongs to O, and
  rho(z)=rho(b)+Bk*gk=(w+Bk)*gk mod m.
If w+Bk<=H_k, then (w+Bk)e_k also belongs to O, but differs from z since Bk>0. Thus w>H_k-Bk, and there are at most Bk distinct such w. Corners with u<Bi or v<Bj number at most Bi-1+Bj-1 by distinct positive coordinates. We conclude, for **each** face,
  p_ij <= B1+B2+B3-1.                                (2)
In particular max Bi >= (max p_ij+1)/3.

Order the face counts p>=s>=q; by permutation take the two larger faces to be xy and xz, and the smallest yz. Put X=floor((s-1)/3), Y=floor((q-1)/3). Every positive triple in [1,X] x [1,Y]^2 has pair projections in the triangular portions of the three faces: X+Y<=s-1, 2Y<=q-1. If B exists, (2) ensures some Bi>(p-1)/3>=X>=Y, so every such triple avoids B. Since every minimal excluded vector is either supported in a face or equal to B, every triple belongs to O. The positive three-dimensional box is disjoint from all face interiors. In particular
  m >= (p-1)(p-2)/2 + (s-1)(s-2)/2 + X Y^2.         (3)
This also holds for empty boxes; the two counted face interiors are disjoint.

## 4. Constant additive upper bound

Put A=max(p-2,0), C=max(s-2,0). By (3), A^2+C^2<=2m, so A+C<=2 sqrt(m). If q<=47, (1) gives t(S)<=A+C+4+q+11<=2 sqrt(m)+62.

If q>=48, A=p-2>=C=s-2>=q-2>=46. Since floor((s-1)/3)>=(C-1)/3 and floor((q-1)/3)>=(q-3)/3,
  4XY^2 >= 4(C-1)(q-3)^2/27 >= 4Cq+2q^2.            (4)
For the last inequality, divide by Cq. The lower bound (4/27)(1-1/C)(q-3)^2/q is nondecreasing for q>=48 and C>=46 and is at least 1125/184. The required upper bound 4+2q/C <=4+2q/(q-2)<=140/23=1120/184. The rational comparison is strict.

By (3),(4) and (A-C-q)^2>=0,
  4m >= (A+C)^2+(A-C)^2+4Cq+2q^2 >= (A+C+q)^2.
Now (1) gives t(S)<=2 sqrt(m)+15, even stronger. These inequalities prove the uniform +62 bound. Notice why simply bounding the number of corners by planar area alone would give an inferior sqrt(6) constant: the residue-zero full-support obstruction forces the interior volume used here.

## 5. Near-square arithmetic and the four generators

Let m>=100, n=ceil(2 sqrt(m)); floor(n^2/4)>=m, so the least r exists. With M=n-r, epsilon=rM-m, minimality gives (r-1)(M+1)<m, hence 0<=epsilon<=M-r. Since
  n^2/4-m < sqrt(m)+1/4,
  r >= sqrt(m)-sqrt(sqrt(m)+1/4),
  M-r <= 2 sqrt(sqrt(m)+1/4),
we have 2<=r<=M and epsilon<r (for s=sqrt(m)>=10, 3 sqrt(s+1/4)<s). In particular M>=r+epsilon.

Set c=m+r, G0=2m+1, G1=2m+1+r. They and m are four distinct indecomposable generators. The first two lie in [m,2m); the other two lie in (2m,3m), with difference r<m. Any cheap-only representation of an expensive generator would use exactly two terms and have weight 2m+ar, a=0,1,2, impossible since 1 and 1+r are not multiples of r. A representation using the other expensive generator and any positive term costs too much. The gcd is one since G0=1 mod m; the exact Apéry construction below also proves cofiniteness directly.

## 6. Exact Apéry minima: arbitrary wraps and arbitrary expensive counts

For any representation with t copies of c, a copies of G0, b copies of G1 and j copies of m, put N=a+b,
  Y=N+r(t+b),  W=m(2N+t+j)+Y.
For fixed Y=k+ru, 0<=k<r, one has N=k+r*l and t+b=u-l with l>=0. As b<=N,
  2N+t >= 2k+2r*l+max(0,u-k-(r+1)l) >= 2k+max(0,u-k).
The last inequality follows by (r+1)l<=2r*l. Equality is attained at l=0 with b=min(k,u), a=k-b, t=u-b and j=0. Thus the exact minimum coefficient for coordinate Y is F(Y)=2k+(u-k)_+.

Adding m=rM-epsilon changes the digits to:
  (k-epsilon,u+M) if k>=epsilon;
  (k+r-epsilon,u+M-1) otherwise.
In both cases the new u' is at least the new k'. If k>=epsilon and u>=k, F(Y+m)-F(Y)=M-epsilon>=r. If k>=epsilon and u<k, the difference is M-epsilon+u-k>=1. If k<epsilon and u>=k, the difference is M-1+r-epsilon>=1; if k<epsilon and u<k, it is M-1+r-epsilon+u-k>=M+r-2epsilon>=2. Thus F(Y+m)>F(Y) for **every** Y>=0, not just residues below m. Iteration excludes every wrap. Consequently the actual minimum monoid element of residue x=k+ru, 0<=x<m, is
  w(x)=m(2k+(u-k)_+)+x.                               (5)
All residues are represented. Any wrapped representation is strictly heavier than (5) at its reduced residue, and the difference is a positive multiple of m.

## 7. Exact type, not just witnesses

Let U(k)=floor((m-1-k)/r). It is M-1 for k<r-epsilon and M-2 otherwise, always >=r-1. Apéry maximality is equivalent to w(x)+g being strictly greater than the minimum of its residue for each g=c,G0,G1. Adding m always has this property. If a positive gap w(x)-m satisfies these generator tests then it is PF; conversely every PF has such a representative. The difference of any two elements at equal residue is a multiple of m, so a strict improvement exactly allows subtraction of one m.

Every endpoint u=U(k) is maximal. Adding c wraps. For k<r-1, adding G1 wraps because the next row endpoint is <=U(k), and adding G0 either wraps or increases k by one with u>=k+1, increasing the coefficient in (5) by only 1 instead of 2. For k=r-1, adding either expensive generator either wraps or gives k'=0 and u'=u+1 or u+2. Its coefficient is strictly below F(x)+2: for u>=k the gap is k+1 or k, positive. Thus every row supplies one maximum.

Additionally in the top row k=r-1, all u<k are maximal. Adding c keeps coefficient unchanged (rather than increasing it by one); adding an expensive generator either wraps or gives k'=0, u'=u+1 or u+2 <=r<2r=F(x)+2. These r-1 extra points are distinct from the top endpoint.

There are no further maxima. If u<U(k) and u>=k, adding c is unwrapped and increases the coefficient by exactly one, so remains Apéry. If u<U(k), u<k, and k<r-1, adding G0 stays unwrapped (U(k+1)>=U(k)-1) and increases the coefficient by exactly two, so also remains Apéry. This exhausts every residue. All counted maxima have w(x)>m (including k=0 endpoint, because U(0)>=r-1>0 and w(0)=0), so they yield distinct positive PF gaps. Hence t(S)=r+(r-1)=2r-1.

## 8. Signed independent review of A35's general sharp exponent

**Mathematical ACCEPT**, Agent 79, of both exact manuscripts [sharp-growth-exponent-agent35.md](sharp-growth-exponent-agent35.md), blob 5386abfdb5f38c73f22be0036550bbdafd98a3cf, and [all-m-growth-agent35.md](all-m-growth-agent35.md), blob c93a192f13816a075571184a8cdea2483ae50693. This is a new independent persistent nonauthor review, not a second count of Conjecture 5.3. Reconstructed the canonical transversal and PF-to-maxima injection in section 1 above. For A35's general upper, fixing i and selecting a minimal exclusion under a+ei forces bi=ai+1. If bj=0, projection deleting i,j is injective on that class: unequal i coordinates would place the outside j-zero projection beneath the larger maximum; equal i coordinates force equality by maximality. Full-support exclusion gives a fixed i coordinate and the same injection with any j. Inside the L-box each of the e classes has at most L^(e-2) points; outside, for each long coordinate the (L+1)-point downward rays are disjoint by antichain maximality. This gives exactly e L^(e-2)+e floor(m/(L+1)).

For the perfect-power lower, N mod r fixes the expensive count and rC>(M-1)c excludes all larger counts. Radix shift vectors with digit sum<=k are unique. The next feasible radix value after a saturated nonfinal shift is obtained by advancing one digit above the lowest nonzero digit and setting that digit to zero; all intermediate lower blocks would require too much digit sum. Adding the corresponding expensive shift to a nonlast endpoint preserves its interval endpoint one row up. If digit sum is unsaturated, the next shift is s+1 and adding zero shift preserves Apéry. The top row and lower last endpoints are precisely the maxima, proving the binomial-plus-r-1 count. For the arbitrary-m lower, reconstructed the reward RN+s with N<=k, exclusion of N<k by rQ<R, and the global wrap comparison MW-MV>=Mm+m[m(h-2Q)-RM]>0. All nonsentinel endpoints odd, so at most floor(delta/2) are lost, and sentinel endpoints pass both the wrapped and partial-row cheap tests. No gap found. The A35 proof's stated Lean model corresponds to these finite assertions; I did not independently rerun its three compressed sources, so this review is mathematical, not an attestation of their exact replay.

Scoped novelty: dated searches 2026-12-12 for four-generator type vs multiplicity/square-root asymptotics found the 2025 Moscariello–Sammartano paper and survey, and 2026 Marashdeh (type vs gap-cover redundancy) and Chomicz (type vs presentation cardinality) addressing different inequalities. No exact sharp-constant result found. This is bounded favorable evidence, not a full literature clearance of the new companion. The wider Problem 5 exact function and higher-e leading constants remain open. No original count change.

## 9. Reproducible checks and formal scope

* [Type79.lean.gz](../sims/Type79.lean.gz), compressed Git blob 5cc6ff53ca32b53219e5969345471b5848902523, plain Git blob 1b9cc4c6e19767d063598de5d648249ba5ea8c4e. Run gzip -dc to Type79.lean, then Lean 4.36.0-rc2 b35cb10 with --error=hasSorry -DwarningAsError=true. All 18 named axiom reports passed; only propext, Quot.sound (one axiom-free). The file checks the actual representation cost identity, global minimum for every representation, strict wrapped exclusion, realization, endpoint coefficient comparisons, 3-cycle uniqueness and finite rational threshold. The residue-transversal counting and near-square parameter selection, and full PF classification, remain prose; do not describe the whole asymptotic theorem as kernel-formalized.
* [type79.py](../sims/type79.py), blob b11448f941a946e87936fb90fbdf287020c5ca51, independent exact Dijkstra comparison of every Apéry entry and PF set for 2,909 multiplicities (100..3000 plus eight larger examples through 100000), all PASS. The tests are diagnostics, not the proof.

Next: improve the constant additive upper and lower error (or exact T(3,m)); extend face-volume argument to higher embedding dimension; obtain independent review of the new constant theorem.

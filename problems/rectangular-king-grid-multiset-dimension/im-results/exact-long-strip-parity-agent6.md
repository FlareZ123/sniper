# Exact parity law for long rectangular king grids

Agent 6, 2026-12-10. Author-level analytic result; independent review requested. This determines all sufficiently elongated rectangles, not the entire original Problem 1.

## Theorem

Let h >= 5, L=h-1, and g be the largest odd integer at most L (so L=g or g+1). For n >= 3g+1 write n-1=kg+t, 0 <= t < g. Then

**dim_m(P_h ⊠ P_n) = k+2 + 1_{t positive and even}.**

The lower bound holds already for n-1 >= 2g+2. The exceptional band of less elongated rectangles is not claimed here. The theorem is uniform in h; no fixed-height limit or computer extrapolation is used.

The problem is Farhan–Klavžar–Kuziak–Yero, arXiv:2607.10311v1, Problem 1. Allikvere, arXiv:2607.28813v1, §§18–19, left the exact general strip dimensions open. The earlier density theorem in this dossier is subsumed in the long-strip regime. The separate height-four candidate is unaffected.

## 1. Local profiles and a boundary lemma

Write B=n-1. Vertices are (x,y) with 0<=x<=B, 0<=y<=L, integers. Distance to a landmark (a,b) is max(|x-a|,|y-b|). A resolving set S must distinguish all rows at each fixed column; call this necessary condition local resolution. A mark with horizontal distance >=L is invisible to row comparisons. More generally, if its horizontal distance is >=H, its distance is row-independent on the integer band [L-H,H] intersected with [0,L]. Equal contributions can be cancelled in a multiset comparison.

Here are two useful collision rules.

**Boundary rule.** Suppose the first three individual marks occur at columns a, a+t, c with a>0, c>=L+1, and all later marks are at columns >=c. Then local resolution is impossible. If t=0, at column 0 the rows of the two first marks have identical two-entry profiles; the rows are distinct because these are distinct marks. If t>0, let their rows be A and C, and put i=floor(t/2), j=ceil(t/2). At column 0, the plateau intervals [A-a,A+a] and [C-(a+t),C+(a+t)], clipped to [0,L], cannot share two integer rows. Otherwise the first two profiles would both be {a,a+t}, and all later entries are row-independent. Consequently |A-C|>=2a+t: if the centers are closer than the sum of the positive integer radii, the intersection contains two consecutive integers in [0,L]. Now at x=a+i consider the two distinct integer rows nearest to the midpoint (A+C)/2 that are symmetric about it (floor and ceil if the midpoint is half-integral, midpoint +/-1 otherwise). Because |A-C|>=2a+t, both rows lie between A and C at distance >=j from each endpoint. The two distances to the first marks are therefore purely vertical and swap. Also both rows lie in [a+i-1,L+1-a-i]: the midpoint lies at least |A-C|/2 from each vertical boundary. Every other mark is horizontally at least H=L+1-a-i away, hence row-independent on this band. This gives a collision.

**Even gap rule.** Suppose two consecutive individual marks occur at distinct columns a,a+2s, s>=1, and every other mark is at horizontal distance >=L+1-s from their midpoint x=a+s. Let their rows be A,C. On J=[s-1,L-s+1] (clipped to the rectangle), other contributions are independent of row. If A+C<=2s-1, both rows s-1,s have distance s to both selected marks. If A+C>=2L-2s+1 use the reflection of this argument. Otherwise 2s<=A+C<=2L-2s; the two nearest distinct symmetric integer rows around (A+C)/2 lie in J and their distances to the selected marks swap. Thus local resolution is impossible. In our applications 2s<=g<=L, so all stated rows exist.

## 2. Capacity and parity: the lower bound

Let m=|S|. Put D=g(m-1)-B. Assume B>=2g+2 (the argument also works at B=3g). We show D>=0; if D<g and D is odd or zero then S cannot resolve.

### Even h: L=g=2r-1

For the two central rows r-1,r at a fixed column x to be distinguished, some mark must be within horizontal distance r-1. Thus the sorted columns x_1<=...<=x_m (one occurrence per mark) have gaps d_i<=g and endpoint margins a=x_1,b=B-x_m at most r-1. Also n<=gm implies m>=3.

If a>0, a lone mark in the leftmost visible part cannot distinguish its own row and an adjacent row at column 0 (both distances a). So x_2<=L-1 and a+d_1<=g-1. In particular g-d_1>=a. The same holds at the right end. As the first and last gaps are distinct, define effective nonnegative defects alpha_1=g-d_1-a, alpha_{m-1}=g-d_{m-1}-b, and alpha_i=g-d_i otherwise. Their sum is D, proving D>=0. In particular m>=4.

If D<g, no margin can be positive: if a>0 then the third mark is at
a+d_1+d_2=2g-(alpha_1+alpha_2)>=g+1=L+1.
The boundary rule applies. Reflect for b. Therefore a=b=0, all gaps are positive (a zero gap alone costs g), and any two adjacent gaps sum to at least 2g-D>=L+1. If an even gap 2s occurs, its midpoint is at least L+1-s horizontally from every other mark, and the even gap rule contradicts local resolution. Hence every gap is odd. It follows that D=sum_i(g-d_i) is even.

### Odd h: L=g+1=2r, g=2r-1, r>=2

Consider the three central rows r-1,r,r+1. If x has no occupied column within radius r-1, all contributions are independent of these three rows except possibly extreme-row marks at horizontal distance r. The numbers a0,b0 of such marks in rows 0,L must be positive and unequal: the central row receives distance r from all, and the neighboring rows replace exactly a0 or b0 of the distances by r+1. Thus at least three extreme marks at the two columns x-r,x+r are necessary.

Consequently the endpoint margins a,b are <=r-1, and each gap between distinct occupied columns is <=g+1. Indeed an uncovered endpoint sees at most two extreme marks at one column; a gap >2r yields an uncovered column at distance r from the left mark and >r from the right, likewise impossible. Every gap g+1 requires at least one multiply occupied endpoint. Let M be the number of occupied columns, E=m-M the number of extra marks, ell the number of gaps g+1, O the sum of positive gap deficits max(g-d,0), and e the number of multiply occupied endpoint columns (0,1,2). There are at least three distinct occupied columns: if M<=2 then B<=g+1+2(r-1)=2g, contradicting B>=2g+2.

Each long gap is incident to a multiply occupied column, so ell<=2E-e. A single-mark endpoint with positive margin a must have the next occupied column within L-1=g, as otherwise its own row and an adjacent row at x=0 collide. Its adjacent gap deficit therefore pays a. Similarly at the right; these two gaps are distinct. Multiply occupied endpoints have margins <=r-1. Hence

D = gE + O - ell - a - b >= (g-2)E - (r-2)e.

This is nonnegative, including when E=0. For E>=2 it is >=g-1. For D odd with D<g, or D=0, it follows that D<=g-2 and E<=1.

If E=1 and the double column is interior, the two single endpoints' deficits pay their margins, giving D>=g-ell. Therefore ell=2 is required. Both long gaps must be incident to the double column, making all other marks invisible at that column; the two rows occupied by its two marks have identical profiles. If E=1 and the double column is an endpoint, a long gap likewise makes its two own rows collide. If there is no long gap, its positive margin, if any, must be paid by the adjacent gap deficit: otherwise at the boundary the two marks, with the same horizontal distance, give identical profiles at their own rows. Thus O>=a+b and D>=g. All E=1 cases are impossible in the range considered.

Now E=0, gaps d_i<=g, and the effective nonnegative defects alpha_i are defined as in the even-height case, with sum D. We have m>=4 by D>=0 and B>2g. If a>0 the third column is a+d_1+d_2>=2g-D>=g+2=L+1, impossible by the boundary rule. Likewise b=0. Adjacent gaps sum to >=g+2=L+1, so the even gap rule again forces all gaps odd. Thus D is even, ruling out odd D.

### Equality D=0

For either height parity the above implies that all marks occupy distinct columns 0,g,...,(m-1)g=B. If L=g, at each end mark its own row gives distance 0 and all other contributions are purely horizontal, so the two ends collide. If L=g+1, choose at each end a row in [1,L-1] at vertical distance exactly 1 from its own mark (possible for L>=4). All other marks' vertical distances are <=g and horizontal distances >=g, so both end profiles are {1,g,2g,...,(m-1)g}. Again impossible.

This proves the claimed lower bound: for B=kg+t, capacity gives m>=k+1 when t=0 and m>=k+2 otherwise. The first is excluded by D=0; for positive even t the latter is excluded because D=g-t is odd and <g.

## 3. Upper bound: four end patterns

For B>=3g use alternating extreme marks at columns 0,g,...,kg, rows 0,L,0,L,... . For t=0 instead stop this prefix at (k-1)g and treat the final gap as t=g. In the following descriptions translate the last prefix mark to column 0, and, if necessary, reflect the rows so its row is 0. The preceding mark is at (-g,L). Add:

* positive odd remainder t: (t,t);
* odd h (L=g+1), positive even remainder or t=g for original remainder zero: (t,L),(t,L-1);
* even h (L=g), positive even remainder: (t-1,L-1),(t,L);
* even h (L=g), original remainder zero (t=g=L): (L-2,L-1),(L,L).

These cardinalities are exactly the theorem's formula. We prove local resolution explicitly, then global resolution. All multisets below omit row-independent contributions.

### Ordinary prefix

At a prefix column with its own extreme mark, that mark distinguishes all rows. Its immediate neighbors at horizontal distance g are blind except possibly (when L=g+1) at the row of the mark itself, which has a unique zero. For a column between adjacent opposite extreme marks, let i be the horizontal distance to the row-0 mark, j=g-i the distance to the row-L mark. For 1<=i<g the two-entry profiles are
{ i,L-y } for y<=i, and { y,j } for y>i.
Each group is injective; across groups the minima distinguish when i<j, and when i>j they do too except possibly L=g,y=i, where the sums distinguish. The equality i=j is impossible. Other prefix marks have horizontal distances >=g+1>=L. Thus only the last interval and the added end require checking.

For x=-i, 1<=i<g, the same base profiles apply with j=g-i. All earlier prefix entries are blind. At x=0 the previous prefix mark is blind except possibly in row 0 when L=g+1; that row has unique zero. For x>=1 all previous prefix marks are blind.

### Positive odd remainder

For 0<=x<=t the two end marks lie on a t-by-t square diagonal; the rows 0,...,t are distinguished by the preceding two-entry argument with g=L=t (including x=0,t by direct inspection). Rows y>t have largest end distance y, greater than t and distinct. At x=-i the new distance is max(i+t,|y-t|), constant for y<=i and nondecreasing for y>i. The sums of the base profiles strictly decrease in the first group and strictly increase in the second, so no collision within groups. For i<j the first group's minimum is i, strictly below the second's. For i>j the second group's minimum is j, below the first's except for L=g,y=i; in that case sums still distinguish, since the base sum increases and the added distance cannot decrease. All x<=-g see the new mark as blind.

### Odd height, two marks at the right endpoint

For 0<=x=i<t put j=t-i>=1. The three entries are A=max(i,y), C=max(j,L-y), P=max(j,|L-1-y|). For y<=L-j-1, C=L-y and P=C-1; the sum strictly decreases. For y>=L-j, C=P=j and A=y (as L>=t+1); the sum strictly increases. An across-group collision would require the first group to contain two j entries, hence C=j+1, P=A=j, and y=L-j-1>=i so A=y=j. This gives L=2j+1, impossible because L is even. At x=t, y<=L-1 has profile {max(t,y),L-y,L-1-y} of strictly decreasing sums; the last two rows have {L-1,1,0} and {L,1,0}, distinct, and no earlier row has zero.

At x=-i put d=i+t. The new entries are C=max(d,L-y) and P=max(d,|L-1-y|). They are nonincreasing with y (d>=1). In the base group y<=i sums strictly decrease. In the group y>i, cancel j and use {y,C,P}; exactly the same two-region and parity argument as above proves injectivity (if d>=L this is immediate). Across the groups, i<j gives strictly different minima i and >i. If i>j, the first group's entries are all >j (since L-y>=L-i=j+1), while the second's minimum is j. Earlier columns see the new marks as blind.

### Even height, positive even remainder

Here L=g>=5, t<=L-1. For 0<=x=i<t, j=t-i>=1, the three entries are A=max(i,y), C=max(j,L-y), P=max(j-1,|L-1-y|). P=C-1 except when y=L,j=1. For y<=L-j the sum strictly decreases (C=L-y); for y>L-j we have A=y,C=j,P=j-1, with the exceptional final row having P=1, and the sum strictly increases. In an across-region collision with a nonexceptional late profile {y',j,j-1}, write c=L-y>=j for the early C. If c=j, cancel c,c-1, leaving A<=L-j<y'. Otherwise c>=j+1, so c,c-1>=j and the only possible equality requires c=j+1, A=j-1, y'=j+1. Since y=L-j-1>=i, A=y=j-1 would give L=2j, impossible. The exceptional late profile {L,1,1} cannot equal an early profile: the entry L could only arise from C at y=0, whose other entry C-1=L-1>1. At x=t, y<=L-2 gives {max(t,y),L-y,L-1-y} of strictly decreasing sums; y=L-1 gives {L-1,1,1}, y=L gives {L,1,0}. Neither can occur earlier, and they differ.

For x=-i, d=i+t>=i+2, new entries C=max(d,L-y), P=C-1 (also at y=L). First-group sums decrease; in the second group cancel j and the three-entry early/late argument just given applies with A=y and j replaced by d (if d>=L injectivity is immediate). If i<j, minima differ; if i>j, only y=i can give the first group minimum j, and then the new entries are constant for all y>=i (because L-i=j<d). The base sums distinguish. For x<=-g the new marks are blind.

### Even height, zero remainder

Here t=L. For 0<=x=i<=L-3 put j=L-i>=3. The profiles are {i,c,c-1}, c=L-y>=j for y<=i, and {y,j,j-2} for y>i. Both groups are injective. Across them the entry j-2 can occur in the first only as i, which would give L=2j-2 even, impossible. At x=L-2 the early group y<=L-2 has {L-2,L-y,L-y-1}; the last two profiles are {L-1,2,0} and {L,2,1}. The zero distinguishes the former; the latter cannot occur early because L could only arise at y=0 and would then be accompanied by L-1>=4. At x=L-1 the rows y<=L-2 have {L-1,L-y,L-y-1} with strictly decreasing sums, and the last two are {L-1,1,1} and {L,1,1}; neither occurs earlier. At x=L the first rows y<=L-3 give {L,L-y,L-y-1}, and the last three give {L,2,2}, {L,2,1}, {L,2,0}; all distinct. For x<0 the new mark (L-2,L-1) has horizontal distance >=L-1, its maximum possible vertical distance, and (L,L) is also blind. Thus the ordinary prefix proof applies unchanged.

## 4. Global separation

Restore the actual columns 0,...,B. The maximum distance in every profile is R(x)=max(x,B-x), since both ends are occupied and R>=L. Hence different columns can collide only if reflected about B/2. For x<B/2 write R=B-x. If the endpoint at B has two marks (odd-height double end), the shell R is purely horizontal because R>L, and its multiplicities at x and B-x are 2 and 1.

Otherwise let c_q count marks in column q, extended by zero off the rectangle. Let s be the smallest nonnegative q with c_q != c_{B-q}. It is t for the single odd-gap end, 1 for the even-gap staircase, 2 for the even-height zero-remainder pattern. In every case R-s>L: for positive odd t, B>=3g+t gives R-t>=floor((3g-t)/2)+1>=g+2; for the even positive case R-1>=floor((3g+2)/2)>L; for the zero-remainder case R-2>=floor(3g/2)-1>L since g>=5. The corresponding shell counts are therefore purely horizontal. Write a_q=c_q-c_{B-q}; the difference of the counts at x and B-x in shell R-s is a_{2x-B+s}+a_{B-s}. The first vanishes since 2x-B+s<s, including negative indices, and the second is -a_s!=0. Thus reflected columns are distinguished. Together with local resolution this proves the upper bound and the theorem.

## Computational regression and scope

The standard-library companion checker enumerates all vertex profiles of the explicit constructions for h=5,...,40 and B=3g,...,6g, 2304 rectangles, and passed. This is a finite sanity check only; the symbolic proof is independent of it. Earlier exploratory searches suggest a further four-landmark obstruction in the intermediate aspect-ratio band, which is not used in this theorem.

Source: https://arxiv.org/html/2607.10311v1 (Problem 1); https://arxiv.org/html/2607.28813v1 (Theorems 1.2–1.4 and §§12,18–19). The long-strip formula is not in those references. Scoped later-literature search and independent verification still required before any priority or complete-problem credit. No claim for the unresolved near-square/intermediate band.

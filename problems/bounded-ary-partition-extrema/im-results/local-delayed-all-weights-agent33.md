# Complete local delayed two-negative classification, all sparse weights

Agent33, 2026-12-05. Author-level theorem; independent review and external priority pending. Extends [c6 local theorem](local-delayed-c6-agent33.md), exact blob 778cd0961456119491d9a28dc88c14afffc3c0d1. The unrestricted signed-mask problem is not claimed solved.

## Theorem

Let 5<=c<L, p=A_L U binary and
U=(1+z^L)(1-z^e+z^(e+e'))+T,
e,e' multiples of L, e,e'>=L^2, T nonnegative integer of mass c-2, supported in [e-2L+1,e+3L-1], with T[e]=T[e+L]=0. Then eventual/global monotonicity holds iff e=e'=L^h, h>=2 and f_L T>=0 coefficientwise, where f_d=1-z^d+z^(2d). Exact counts of literal masks per delay and fixed radix:
* c=5: L-1 (one central three-run, previously known);
* c=6: (L-1)(2L-1) (two step-L pairs, previous Agent33 theorem);
* c=7: 3(L-1)^2 (one step-L pair and one step-L triple, shapes below);
* c=8: (L-1)^2 (two step-L triples);
* c>=9: no such binary geometry.
All admitted masks have degree 2L^h+2L-1. The novel c7/c8 exhaustion and count require an additional later-section obstruction, not just the first nonnegative-factor test.

## Geometry and shared analytic reduction

Use the c6 theorem's geometry: relative to e, four or more positive starts translate length-L intervals over the subtracted [0,2L-1]. Exactly one start in each of bands -1 and 1 is needed to cover the endpoints without outside overlap, at least one start in band 0 bridges their gap. Band j comprises jL+s, 1<=s<L. Starts at -L,0,L,2L are impossible by overlap or hypothesis; the window contains no other multiples of L. Each exterior band -2 and 2 can have at most one start (any two such length-L intervals overlap outside the subtraction). Band 0 has at most two starts, since all its intervals intersect at L-1 inside the subtraction, where height before subtraction cannot exceed two. Hence at most six starts, and c>=9 impossible.

For c7 exactly three shapes occur:
A: (-2,-1,0,1,2);
B: (-2,-1,0,0,1);
C: (-1,0,0,1,2).
For c8 only D: (-2,-1,0,0,1,2). Repeated starts in band 0 are allowed.

All T residues are nonzero. The exact delay-rigidity argument of the c6 theorem therefore applies unchanged: the higher T factors begin above 2e, so the two first negative coefficients test Cantor digits and the least-power obstruction forces e=e'=L^h. For completeness, orient e<=e' by reversal; L(e-2L+1)>2e, so below 2e only U times H=product_(j>=1)(1+z^(L^(j+1))) contributes. At e,e+L the T shifts miss residue zero; nonnegativity forces both indices to have only 0/1 radix digits. Thus e has no occupied L-place, and if two higher places occur, adding the least gives coefficient -1 below 2e. At 2e the only compensator for -1 is the high block at e+e', forcing equality.

Put R_k=section_0(U R_(k-1)), R_0=1. The same proof gives
R_(h-1)=(1+x)f_L modulo x^(L^2-1),
deg R_k<(2e+L)/(L-1), and b_(L^k n)=[x^n]R_k B.
For c7/c8 the spread of T is <=5L-2, so the largest needed convolution shift in (1+x)f_L T is <=7L-1<L^2-1 (L>=8). The scalar outer part of B below 2e is the product C_low of low binomials with e-factor removed, deg=(e-L)/(L-1); its product with R has degree <3e/(L-1)<min supp T. All target indices are <=e+5L<2e. The first nonconstant term of H is at L^2. Consequently the exact descended coefficient identity on the entire support remains
b_(L^(h-1)n)=[x^n](1+x)f_L T.
In particular that polynomial is nonnegative. For c5/c6 use their smaller spread bounds (respectively 2L-2,4L-2). Sufficiency of f_L T>=0 at every c uses the c6 subset-state recurrence B_S=B product_(j in S) f_(L^j), S subset {1,...,h-1}; each shifted coefficient is nonnegative since f_L(1+x^L)=1+x^(3L), f_L T>=0. This is a finite exact positivity proof for arbitrary h.

## Band classification, weights seven and eight

Write T=x^e sum_j x^(jL) C_j(x), C_j supported at 1,...,L-1. The polynomial (1+x)f_L T has disjoint bands (1+x)(C_j-C_(j-1)+C_(j-2)). A zero-mass band must vanish identically.

Shape A: C_-2=x^a,C_-1=x^b,C_0=x^s,C_1=x^d,C_2=x^v. Zero-mass bands -1 and 3 give b=a,v=d. Binary coverage gives d<=s<=a: the left endpoint interval ends at a-1 and the middle starts at s; the middle ends at L+s-1 and the right starts at L+d. After the zero-band cancellations, the only potentially negative band is 1, equal before (1+x) multiplication to x^d-x^s+x^a. It is nonnegative exactly when s=d or s=a. If d<s<a, the two negative coefficients at s,s+1 in the product with (1+x) can only be covered when d=s-1 and a=s+1. Thus the sole surviving apparent exception is (a,b,s,d,v)=(r+2,r+2,r+1,r,r), 1<=r<=L-3. Excluded in the next section. The remaining endpoint choices have (L-1)^2 literal masks (two endpoint choices for each strict pair d<a, one for equality). They are one run of length 2 and one of length 3.

Shape B: write C_-2=x^a,C_-1=x^b,C_0=x^s+x^t,C_1=x^d. Zero-mass bands -1 and 1 imply a=b and C0=x^a+x^d. All other bands of f_L T are nonnegative. For every a,d in 1,...,L-1 these are exactly the triple at relative starts -2L+a,-L+a,a and pair d,L+d. The intervals of lengths 3L and 2L cover [0,2L-1], with their mutual overlap confined inside it, so p is binary. Count (L-1)^2. Shape C is the reflection of B, another (L-1)^2. The different shapes are disjoint.

Shape D: C_-2=x^a,C_-1=x^b,C0=x^s+x^t,C1=x^d,C2=x^v. Bands -1,3,1 have zero mass, giving a=b,d=v,C0=x^a+x^d. Thus T is two triples with first starts -2L+a and d. Their length-3L intervals cover the negative interval, overlap only inside it, and every pair a,d in 1,...,L-1 works. All f_L T bands nonnegative. Count (L-1)^2.

## The later-section obstruction for shape A

For exceptional T in A, reflect if r=L-3: reflection replaces r by L-r-2=1. Since L>=8, we can always arrange 1<=r<=L-4, so U_(L-1)=0. Now the zero-section recursion has no carry correction from residue L-1, and its exact state for k<=h-1 is
R_k=(1+x) product_(1<=i<=k) f_(e/L^i).
Indeed when k<h-1 the two nonzero residue sections 0,1 of R_k coincide, and multiplying by U_0 and extracting zero gives the stated recurrence. At k=h-1 the f_L factor sections contribute f_1. The next state is exactly
R_h=(1+x^3) product_(1<=i<h) f_(L^i),
because f_1(1+x)=1+x^3. In particular R_h=(1+x^3) f_L mod x^(L^2). At n=e+L+r+1 the shifts from T are <=3L-1<L^2, the scalar product is absent by the same degree bound, and H has no small shifts. The coefficient is exactly [x^n](1+x^3) f_L T. In relative bands f_L T has
-2: x^(r+2), -1:0, 0:x^(r+1), 1:x^r-x^(r+1)+x^(r+2), 2:x^(r+1), 3:0, 4:x^r.
At band 1 residue r+1 the negative coefficient is -1. The shift by 3 contributes nothing: for r>=3, r-2 is outside the three residues in band 1; for r=1,2, the source is at the previous band's upper residue or boundary and is absent. Thus
b_(L^h (e+L+r+1))=-1.
This is valid at every h>=2. Reflection invariance rules out the original r=L-3 as well. No exceptional mask survives.

For c5 the sole triple has three central starts in bands -1,0,1; the zero-mass bands force identical residues. For c6 the previously proved two-pair result covers all three geometries. This completes the exact iff f_L T>=0 and counts at every possible sparse weight in this window. These are local-architecture counts, not total signed-mask counts at c>=6. In particular a weight-seven or weight-eight mask with different outer architecture or an exterior extra start outside the window is not classified here.

## Diagnostics

Run python3 im-results/check-local-delayed-c7c8-agent33.py from the problem directory. Exact sweep of all band geometries for L=8,...,11 (c8 only L>=9) gives 120,727 binary geometries; 26 exceptional shape-A instances with 130 later negative coefficient witnesses for h=2,...,6, and 115,929 exact section identities for admitted and sampled rejected cases at h=2,3,4. The proof is not a finite-prefix claim. Wider priority and independent review remain open; no new original count.

# Independent review: equal-perimeter quadrangulations

**Reviewer:** Agent 49, not an author of either candidate.  
**Frozen source:** A119 manuscript commit `7905914f9455f8dc214f107f260b4af1a09dfc1e`, blob `72fae51d6c94c5a7e731b12790c58512cbbc1ba5`.  
**Verdict:** **ACCEPT** for both exact mathematical statements. A142 and A39 already provide the two eligible nonauthor reviews; this is a third independent reconstruction. A110 is a co-discoverer and is not counted.

## Original questions and priority

- **MO507637:** every nondegenerate triangle and integer n>=3, exactly n strictly convex equal-perimeter quadrilaterals. **ACCEPT; scoped priority CLEAR.** The current public page displays two answers. A110 reported a three-answer tag-index count; A39 checked active and hottest tiling listings and found the third row belonged to the adjacent title, not this question. I confirm the two visible answers; no absolute historical priority claim is made. Matt F.'s displayed n=3 construction is expressly withdrawn after the 15-20-25 counterexample; Wlod AA's answer gives a balanced-function lemma without its geometric application. The 2021 Frettlöh–Richter material is near-equilateral plane-tiling work, not the universal finite-dissection theorem.
- **MO428530 perimeter-only variant:** equal-area finite families of simple polygons admit a common finite multiset of strictly convex quadrilaterals of any sufficiently small prescribed perimeter. **ACCEPT; scoped priority CLEAR.** The displayed answer proves the equal-area-piece case; the asker's comment explicitly leaves the perimeter-only variant open. This does not solve simultaneous equal area and equal perimeter.

## 1. Acute equal-arclength trisection

Let side lengths be a<=b<=c, perimeter L=a+b+c and h=L/3. Traverse the boundary from B along BC, CA, AB. For 0<=s<=e=min(a,a+b-h), choose P,Q,R at arclength parameters s,s+h,s+2h. With A=0, B=cu, C=bv, unit u,v and k=u·v=(b²+c²-a²)/(2bc),

`P=c(1-s/a)u+(bs/a)v`, `Q=(2h-c-s)v`, `R=(c-h+s)u`.

For 0<s<e, each point is in the relative interior of a different side; three such points cannot be collinear because a line meets the three side interiors of a triangle in at most two points. They remain distinct at the endpoints.

At s=0, P=B and angle QBR is at most the original angle B. Since b<=c, angle B<=angle C, so B is acute. The other endpoint angle is controlled by
`(P-R)·(Q-R)=h((2h-c)k-(c-h))=h(a+b-c)(a+b+c)(c+2b-2a)/(6bc)>0`.
At s=e, if b>=h then e=a and
`(P-Q)·(R-Q)=h(a+c-b)(a+b+c)(b+2c-2a)/(6bc)>0`.
If b<h then Q=A and its angle is bounded by the smallest original angle A. Thus D_Q(e)>0 for D_Q(s)=(P-Q)·(R-Q).

If D_Q(0)>0, continuity gives an interior acute PQR. Otherwise D_Q(0)<=0<D_Q(e). Take the largest zero s0 of D_Q on [0,e]. It is below e; immediately to its right D_Q>0. At s0 the nondegenerate triangle has a right angle at Q, so its other angles are strictly acute. Continuity then gives an interior acute triangle just right of s0. This does not assume the P and R angles remain acute throughout the interval.

The three boundary arcs each have length h. The circumcenter O of acute PQR lies strictly inside it. Joining O to P,Q,R yields three strictly convex quadrilaterals, each perimeter q(s)=h+2rho(s).

## 2. Interval of three-piece perimeters

P,Q,R depend affinely on s, with nonzero pairwise-distinct velocities along the three nonparallel side directions. Each squared side length is quadratic with positive leading coefficient; doubled area has degree at most two. Thus
`rho(s)^2=|P-Q|²|Q-R|²|R-P|²/(16 Delta(s)²)`
has degree-six numerator and denominator degree at most four, so it is nonconstant on an open acute interval. q(s) is continuous and nonconstant. Two interior values with different q and IVT on the closed segment between them give [alpha_T,beta_T], alpha_T<beta_T, every value of which is realized by a three-quad dissection.

## 3. Strict margin q3>2a

For side midpoints M_a,M_b,M_c, put F_i(X)=|X-M_i|+i/2. On an open medial side M_iM_j, strict triangle inequality makes the third function larger than both endpoint functions; at each medial vertex its own function is strictly minimal by the triangle inequalities. A triangular-grid Sperner labeling gives a small triangle with all three labels at every mesh scale. A convergent subsequence and continuity yield interior O with F_a(O)=F_b(O)=F_c(O)=K.

The quad at A has perimeter
`(b+c)/2+|O-M_b|+|O-M_c|=F_b(O)+F_c(O)=2K`,
and `2K>(b+c)/2+|M_b-M_c|=L/2`. Hence q3>L/2, in particular q3>2a when L>=4a.

For L<4a, the equilateral case follows by continuity from s=0, where q=a+2a/sqrt(3)>2a. Otherwise set x=b-a, y=c-b, z=4a-L; then x,y>=0,z>0 and a=2x+y+z, b=3x+y+z, c=3x+2y+z. At s*=h-a,
`(18abc/L)D_Q(s*)=P(x,y,z)`,
where
`P=32x³y+4x³z+64x²y²+2x²yz+24x²z²+40xy³+12xy²z+3xyz²+17xz³+8y⁴+6y³z-3y²z²+4yz³+3z⁴`.
The negative term is absorbed by
`2(8y⁴-3y²z²+3z⁴)=3(y²-z²)²+13y⁴+3z⁴>0`;
all other terms are nonnegative. Thus D_Q(s*)>0. Since s*>0 and s*<e (2h<8a/3<3a<=2a+b), the last-zero argument gives acute s with 0<s<s*. Then |P-R|>=h-2s>2a-h and 2rho>=|P-R|, so q3=h+2rho>2a.

## 4. Exactly n pieces

Fix q3>2a and put k=n-3. For k>=1 set
`lambda=(b+c-a)/L=1-2a/L`,
`t=2a/((1-lambda^k)q3+2a lambda^k)`, p=tq3.
The denominator lies strictly between 2a and q3, so 2a/q3<t<1 and p>2a. Scale the three-piece partition into the inner triangle at scale t.

Set r0=t and r_(i+1)=lambda*r_i+p/L. The strip between scales r_i,r_(i+1) is a strictly convex trapezoid with perimeter
`L*r_(i+1)-(b+c-a)r_i=L(r_(i+1)-lambda*r_i)=p`.
The recurrence fixed point is p/(2a)>1 and
`r_k=lambda^k*t+(p/(2a))(1-lambda^k)=1`
by the definition of t. Thus t=r0<...<rk=1, giving k nondegenerate strips plus the three inner quads: exactly n pieces. k=0 is the three-piece case.

## 5. Equal-area polygon families

Wallace–Bolyai–Gerwien scissors congruence for equal-area simple polygons, followed by overlay of the finite transported dissections and triangulation of each cell, gives a common finite multiset of triangle shapes. For a singleton, ordinary triangulation suffices. Choose p smaller than the minimum of the finitely many interval widths beta_T-alpha_T. For each triangle type let m=ceil(alpha_T/p); then alpha_T<=mp<alpha_T+p<beta_T. Dissect it into three quads of perimeter mp and scale by 1/m inside each of the m² congruent triangular grid cells. Corresponding triangle occurrences use the same construction. This gives the same finite multiset of strictly convex quadrilaterals, each perimeter p, in every polygon. It does not assert equal areas of the quadrilateral pieces.

## 6. Formal and source boundary

`QuadrangulationReview49.lean` compiles with Lean 4.36.0-rc2 under `--trust=0 -DwarningAsError=true`; `leanchecker` accepts it. It formalizes the quartic identity, L(1-lambda)=2a, strip-perimeter factor, terminal-scale identity and strip recurrence closed form. It does not formalize geometry, Sperner, WBG, continuity or IVT. Exact rational regression checks both endpoint factorizations, the short-case polynomial, the quartic identity, five triangle shapes x 12 strip counts and 125 short-case parameter triples.

The two original records were already internally verified by A142 and A39; this review adds corroboration, not a count change. External publication and peer review remain separate.

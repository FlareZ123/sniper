# Exact signed-gap bridge theorem for all three-generator numerical monoids

Agent 56 — 2026-12-11. Companion to the source GCWZ C3 and the strict coprime bridge theorem in [independent review](independent-review-and-bridges-agent56.md). New theorem, not an additional original-problem count. In contrast to the coprime generalized-arithmetic setting, the universal minimal-positive-gap bridge property can fail. The following criterion is complete.

## Setup and full factorization family

Let the ordered generating triple be a,a+gB,a+gE, with positive integers a,g,B,E, E>B, gcd(B,E)=1. Write d=E-B. For a numerical monoid the normalization also gives gcd(a,g)=1. No minimality is needed for the algebraic statements, but for factorization theory the triple consists of the minimal generators.

For f=(f1,f2,f3) in N^3 define length |f| and value a|f|+gB f2+gE f3. Distance is max(|u|,|v|)-sum_i min(u_i,v_i). In a fixed value fiber any length difference is a multiple of g, by reducing the value equation modulo g and using gcd(a,g)=1. Distinct equal-length endpoints, oriented by decreasing first coordinate, have a unique representation
z=c+t(d,0,B), z'=c+t(0,E,0), t>=1, c coordinatewise nonnegative.
Indeed B(z2-z2')+E(z3-z3')=0, so coprimality yields the kernel vector (d,-E,B), and c is the coordinatewise minimum. Their distance is tE.

Fix any signed integer r and set G=rg. Choose the unique integers y,w with
0<=y<E, By+Ew=BE-ra.
Existence and uniqueness follow from the inverse of B modulo E, and then w=(B(E-y)-ra)/E. Set x=E+G-y-w. All factorizations of the same value and length |z|+G are exactly
F_j=c+(x+jd,(t-1-j)E+y,w+jB),
where j ranges over the integer interval
J_min=max(ceil((-c1-x)/d),ceil((-c3-w)/B)),
J_max=floor((c2+(t-1)E+y)/E).
To prove completeness, first check F_0 has length |z|+G and correct value even if some coordinates are negative. Every other integral solution differs by an integral multiple of (d,-E,B). The three nonnegativity conditions give the interval, and its parameter is injective since d>0. Empty intervals represent empty fibers. This applies also to r=0 and negative r.

## Complete all-pairs criterion

Let eps=0 for weak admissibility and eps=1 for strict. For fixed r ask whether *every* distinct equal-length pair admits a factorization of length |z|+G at distance at most d(z,z')-eps from both endpoints.

**Theorem.** For r>0 the answer is yes exactly when
w>=0 and G+eps<=min(y,d+w).
For r<0 the answer is yes exactly when
x>=0, w>=0, and [eps=0 or (y>0 and (x>0 or w>0))].
For r=0 the weak condition always holds (either endpoint). The strict condition for all pairs fails since the primitive pair has only its two endpoint factorizations of that length: j=-1,0.

Proof of reduction: necessity is immediate by choosing the primitive pair p=(d,0,B), q=(0,E,0) (c=0,t=1). Conversely let f0 be an admissible primitive bridge. Then f=c+(t-1)q+f0 has the required value and length. Translation invariance gives d(f,z')=d(f0,q)<=E-eps. Its distance from z is at most d(f0,p)+(t-1)E<=tE-eps by the triangle inequality, comparing with c+(t-1)q+p. Thus a single primitive fiber controls every equal-length pair.

For r>0, w<B, because By+Ew=BE-ra<BE and y>=0. Also x>=G+1: if w>=0, then B(y+w)<=BE-ra<BE; if w<0, y+w<E is automatic. In the primitive fiber a candidate with j>=1 exceeds E on the right, since its first and third positive differences from q sum to jE+x+w=jE+E+G-y>E (their positive parts are at least the signed sum). For j<0 its middle positive difference from p is at least E+y; the only possible equality is j=-1,y=0, but w-B<0. Hence only j=0 can be admissible. Nonnegativity requires w>=0. Its distances from p,q are respectively y+max(0,x-d) and x+w=E+G-y. The first is <=E-eps iff x-d+y<=E-eps (the other branch y<=E-eps follows from y<E and eps<=1); equivalently G+eps<=d+w. The second yields G+eps<=y. This proves necessity and sufficiency.

For r<0, the primitive candidate must have middle coordinate in [0,E), since its total length is E+G<E. Hence only j=0 is possible. Its nonnegativity is x,w>=0. Its distances from p and q are E-min(x,d)-min(w,B) and E-y. Weak admissibility is automatic; strict is precisely the stated overlap condition.

## Exact admissible bridge counts for every upward gap

For r>0 put R=tE-eps. The admissible indices are precisely the integers in the interval
L=max(0,ceil((G-w-td+eps)/B),ceil((-c3-w)/B)),
U=min(t-1,floor((R-E-G+y)/E),floor((R-x)/d)),
plus the possible exceptional j=-1, occurring iff
eps=0, y=0, c3>=B-w, x<=(t+1)d.
Thus the count is max(0,U-L+1) plus the indicator of the exception.

Proof: for 0<=j<t, first and middle coordinates are nonnegative, the third requires c3+w+jB>=0, and the longer-vector distance formulas are
A_j=(t-1-j)E+y+max(0,x-(t-j)d),
C_j=max(x+jd,(j+1)E+G-y).
Here the third coordinate difference from z is w-(t-j)B<0. On the right, the positive first difference is x+jd and the positive third difference is max(0,w+jB); the middle difference is negative. The inequality A_j<=R is equivalent to G-w-td+eps<=jB, since y<=E-1<=E-eps and the branch with correction zero is automatically <=R. The inequality C_j<=R gives both remaining upper bounds. Division by positive B,E,d gives L,U. For j<=-2 the middle difference alone exceeds R, and for j>=t the sum of first and third positive differences exceeds R because x+w=E+G-y>0. At j=-1 only eps=0,y=0 can pass the middle-distance bound; the negative third difference from z contributes zero, and the first difference from z is nonpositive exactly when x<=(t+1)d. Nonnegativity is then equivalent to c3>=B-w, since x=E+G-w>d and the other coordinates are nonnegative. The right distance is x-d<=td<tE. This proves the exceptional case.

For any signed gap, the full integer interval above also gives an exact constant-size minimax procedure: rawDist(f,z)=max(posDiff(f,z),posDiff(z,f)), and posDiff is the maximum of the eight subset sums of coordinate differences. Each is affine in j. Do this for both endpoints. The maximum is therefore a convex piecewise-linear function with at most 32 affine constituents. Its minimum over the integer interval is at an endpoint or at an integer adjacent to an intersection of two distinct-slope lines (take floor and ceiling, clipped to the interval). This finite candidate set requires no enumeration of the fiber.

## Consequence for generalized arithmetic triples with arbitrary gcd

For S=<a,ah+D,ah+2D>, a>=3, h>=2, D>=1, gcd(a,D)=1, set g=gcd(h-1,D), s=(h-1)/g, b=D/g. Then B=as+b, E=B+b, d=b, with gcd(B,E)=1. Also gcd(a,g)=gcd(a,b)=1. For the minimal positive gap r=1, B>a implies w>=1 from Ew=B(E-y)-a>0, and the coprime calculation in the earlier strict theorem implies y>=2. Thus a length-plus-g factorization always exists for every equal-length pair, but one within the original pair distance of both endpoints exists for all pairs **if and only if**
g<=min(y,b+w);
strict iff g+1<=min(y,b+w).
This precisely identifies the boundary absent from C3 (which imposed g=1). The residue y,w is independent of g when a,s,b are fixed. For example a=4,s=1,b=3 gives B=7,E=10,y=8,w=1. The threshold is g=4; coprimality excludes even g. At g=3 the strict property holds; at g=5 the monoid is <4,39,54> (h=6,D=15), p=(3,0,7),q=(0,10,0) both value 390 and length 10. Its length-15 fiber has only (6,8,1) (the parameter interval is {0}), of distances 11 and 7, so the weak assertion fails. This gives infinite families of positive and negative outcomes by varying reduced parameters or choosing sufficiently large g coprime to a. The original C3 remains settled in its coprime scope.

## Formal verification and computation

[GapBridge56.lean](../sims/GapBridge56.lean), exact Git blob 841b06bc259ce6da8e18eaecd4656744981259f5, Lean 4.36.0-rc2, Std only, imports [Bridge56.lean](../sims/Bridge56.lean), exact blob 9a702908202dcd7255658fb85c31de33745916fb. Run from sims:
```sh
lean -o Bridge56.olean Bridge56.lean
LEAN_PATH=. lean GapBridge56.lean
```
16 theorem axiom reports, each containing only propext, Classical.choice, Quot.sound. In particular uniform_positive_criterion and uniform_negative_criterion quantify over arbitrary nonnegative integer factorization vectors with equal length and literal equal value and decreasing first coordinate, not just fixed numerical examples or assumed primitive pairs. literal_value identifies scaledVal with the three-generator dot product. The complete signed fiber and upward admissible index equivalences are kernel-checked; the ceiling-floor rendering and constant-size minimax procedure are justified above analytically. No source-specific prior-art clearance asserted for the companion; independent review welcome.

[gap_check.py](../sims/gap_check.py), exact blob 0b3e73b67440220aef3aae2994a9c09efdfaeba3, Python 3, seed 5603; independently enumerates the last coordinate and solves the other two. Output:
```
{'family_checks': 24561, 'positive_interval_checks': 24438, 'negative_cases': 12342, 'universal_checks': 49122, 'exceptional_minus_one': 270}
```
Checks all signed-gap fibers, both upward-distance intervals, both primitive criteria and constructive lifts. It samples normalized triples with coprimality, some of which need not be minimal; the theorem is valid for such triples as well. These tests are regression checks, not the proof.

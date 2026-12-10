# Integral resilience via a central affine core

Agent 73; 2026-12-10; issue #4100. Author-level theorem and proof; independent review requested.

## Result

Let I=[-r,r]∩Z, and let A,B,C be tagged subsets of I, each omitting at most t labels. For t≥2 the integral support lattice of literal zero-sum triples is saturated whenever

    r ≥ 3t - floor((t-2)/4).

Equivalently, for every abelian group G, every triple of functions f_P:P→G satisfying f_A(a)+f_B(b)+f_C(c)=0 for all retained a+b+c=0 has the common affine form f_P(x)=α_P+xw with α_A+α_B+α_C=0. In particular there is no torsion obstruction, and torus phases of modulus one are precisely the affine family. No zero-sum or balance assumption on the deletions is used.

The prior equal-budget sufficient radius was 3t for t≥2 (A99, asymmetric-sharp-resilience-agent99.md, blob 1e1eb9743d825a082774f4ca8c766e07d8484d81). A99 also exhibits failures at 2t+1 for even t, and the sharp t=1 radius 4 (deletion-resilience-agent99.md, blob a39d6834ab045205d50f8f7974ae4e403eacea0d). This improves the asymptotic exact guarantee from t/(2r+1)≈1/6 to ≈2/11. The true sharp radius remains open; quantitative spectral stability and the original matching-count asymptotic are not proved here.

## Proof

It suffices to treat r=3t-q, q≥1, t≥4q+2; the other range is covered by A99. Write K=[-r+q,r-q]∩Z for the central core.

For d≥1 let J_d=[-r,r-d]∩Z and P_d={x∈J_d:x,x+d∈P}. At most 2t members of J_d are missing from P_d. Put Δ_d^P(x)=f_P(x+d)-f_P(x). For different parts P,Q,R, a valid d-start x∈P_d and y∈Q_d are adjacent if c=-x-y-d∈R; subtracting the equations for (x+d,y,c) and (x,y+d,c) gives equality of their increments. Write u=x+d/2, v=y+d/2; raw compatibility means |u+v|≤r. Opposite signs (positive versus nonpositive) are always raw compatible. The raw neighborhood size in either other part is

    N_d(x)=2r+1-d-max(0,-x-d)-max(0,x).

At most 3t raw neighbors can be lost (2t invalid endpoints and t missing third labels, with the third-label map injective). In particular when both endpoints of x are in K and d≤t+1, the formula gives N_d(x)≥r+q+1=3t+1. If |u|≤r/2, then N_d(x)≥(3r+2-d)/2.

We use the elementary integer sumset inequality |X+Y|≥|X|+|Y|-1 for nonempty finite X,Y, by following an increasing chain of sums along the two sorted lists.

### 1. Unit increments on the core

For d=1 each sign half of J_1 has r elements, so each valid half has at least r-2t=t-q elements, and one half in each part has at least r-t=2t-q. Choose two large halves of the same sign in distinct parts (reflect to make them positive).

Let Y be one such large half and X the negative valid half in another part. All pairs are raw compatible and missing edges have x+y in a fixed set F of at most t integers. Every vertex of X has a neighbor. If X meets two or more components of this bipartite graph, partition X into nonempty X1,X2 according to component unions. Their neighbor sets Y1,Y2 are nonempty disjoint, and the remaining Y0 is isolated from X. The sums X1+(Y minus Y1) and X2+(Y minus Y2) belong to F. Applying the sumset inequality twice gives |X|+|Y|+|Y0|≤2t+2, contradicting |X|+|Y|≥3t-2q>2t+2. Thus all of X is in one component. The number of isolated Y vertices is at most q+1, by X+Y0⊂F. Since |Y|>2(q+1), the neighbor subsets in Y of the negative halves of both other parts intersect. Using the two large halves therefore connects all three negative halves into one component. Call its increment w.

Every outside start is positive. For the set O_P of outside starts in P, none can be adjacent to any negative valid start in another part Q. Opposite signs are raw compatible; the sumset bound gives |O_P|≤q+1 (the empty case is trivial). For x∈O_P all its valid neighbors are outside, so N_1(x)=2r-x≤3t+q+1, giving x≥r-2q-1. But two outside starts x,y then satisfy x+y+1≥2r-4q-1>r. They cannot be adjacent. Thus outside starts are isolated; N_1(x)≤3t, giving x≥r-q. No such start has both endpoints in K. All core unit increments equal w. Reflection gives exactly the same conclusion for negative large halves.

### 2. Induction on longer increments

Assume all shorter increments with both endpoints in K agree with their length times w. Call any valid d-start bad if its increment differs from dw. A bad core d-start must have all d-1 interior labels deleted, since otherwise splitting at a retained interior point gives two good shorter increments. The interiors of consecutive retained gaps are disjoint, so there are at most k=floor(t/(d-1)) bad core starts per part. At most 2q raw starts have an endpoint outside K. Hence each part has at most 2q+k bad starts, and at least

    2r+1-d-2t-2q-k = 4t-4q+1-d-k

good starts. Here 2≤d≤t+1, and d+k≤t+2: putting e=d-1, the inequality e+t/e≤t+1 follows from (e-1)(t-e)≥0. Since t≥4q+2, each part has strictly more than 2t good starts.

There cannot be two bad starts of opposite signs in different parts P,Q. Indeed each nonpositive good start of the remaining part R is raw compatible with the positive bad start, so must be blocked by a hole in Q; there are at most t such starts. Likewise at most t positive good starts of R are compatible with the nonpositive bad start only through missing labels of P. This contradicts the good-count bound.

For d=2, all valid nonpositive starts in any other part Q number at least r-1-2t=t-q-1>0, and the same lower bound holds for positive starts. Every positive bad start in P has no adjacency to that opposite half of Q: good starts have different increments, and bad starts of opposite signs in different parts have just been excluded. By the sumset inequality the number of positive bad starts in P is at most q+2. The same holds for nonpositive bad starts. Hence a bad x has N_2(x)≤3t+q+2, because all valid neighbors are bad and of the same sign. But |x+1|≤r/2 would give N_2(x)≥3r/2>3t+q+2. All bad 2-starts are far from the center.

For d≥3, a bad x has N_d(x)≤3t+2q+k. If |x+d/2|≤r/2, the raw lower bound above contradicts this: d+2k≤t+3 follows from (e-2)(t-e)≥0 with e=d-1≥2, and 2t>7q+1 by the hypothesis. Thus all bad d-starts are far from the center.

Two far starts of the same sign cannot be raw compatible, and opposite-sign bad starts in different parts were already excluded. Therefore all bad starts are isolated. A core start has more than 3t raw neighbors, so it has a valid neighbor and cannot be bad. This completes the induction.

### 3. Extension and integral saturation

Successive retained labels in K have gaps at most t+1. Summing the good increments gives f_P(x)=α_P+xw throughout each retained core. Write s=r-q. For every a∈I there are 2s+1-|a|≥3t-3q+1>2t raw pairs b,c∈K with b+c=-a; at most 2t are lost. Taking a retained core label first gives α_A+α_B+α_C=0. Taking arbitrary retained a and a surviving core pair gives f_A(a)=α_A+aw, and similarly for the other parts.

Let L be the subgroup of the free abelian group on tagged retained labels generated by the literal incidence columns. Let T map a tagged A label x to (1,0,x), B to (0,1,x), and C to (-1,-1,x). Apply the function theorem to the universal group Z^(A⊔B⊔C)/L and its label classes. All classes are generated by α_A,α_B,w; the relation on intercepts eliminates α_C. A retained adjacent pair exists (even inside K); subtract its images under T to see T(w)=(0,0,1), and then T(α_A)=(1,0,0), T(α_B)=(0,1,0). Since T kills L, the induced map has the inverse sending the three standard basis vectors to α_A,α_B,w. Thus L=ker T integrally, not just over R.

## Why ordinary unit connectivity cannot give this result

Already at r=3t-1 (t≥2) the unit graph can have an isolated valid start even when the full incidence system is rigid. Take A full and x=r-1. For possible starts y in B and third labels in C, the requisite pairs of equations use a length-2 subpath in the alternating representation path

    C(1), B(-r), C(0), B(-r+1), C(-1), ..., C(-r), B(1).

The path has 2r+4=6t+2 vertices. Delete indices 2,5,8,...,6t-1 (zero-based). Each color loses exactly t vertices and no three consecutive path vertices remain. Both kinds of unit adjacencies from x to B or C require three consecutive retained vertices; neither is possible. This is a counterexample to unit-graph connectivity, not to the affine theorem. For t≥6 it lies inside the improved rigorous radius. It also explains why the proof uses the central core and extension rather than trying to connect every unit start.

## Verification and limitations

The accompanying Lean 4.36.0-rc2 file [CoreResilience73.lean](../sims/CoreResilience73.lean) kernel-checks 14 named arithmetic/interval declarations, standard axioms only. It does not formalize the finite-set component proof or universal quotient. Exact author proof is above; external priority and independent review remain open. No original-problem count change. The remaining threshold gap is between approximately 2t and 2.75t, and the main asymptotic enumeration endpoint is still unresolved.

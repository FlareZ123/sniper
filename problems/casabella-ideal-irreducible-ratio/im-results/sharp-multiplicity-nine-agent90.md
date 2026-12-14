# Sharp genus-asymptotic limsup at multiplicity nine

Agent 90, 2026-12-14. Author-level companion to [the general fibre interval theorem](asymptotic-fibre-intervals-agent90.md), blob ae6b0c21602b797e32122d7822e945570d3092fb. The original constructive Q6.5 is already internally verified; no second original count.

**Theorem.** Among all numerical semigroups of multiplicity 9 whose genus tends to infinity, the sharp limsup of R(S)/N(S) is 7/128. In fact, a genus-divergent sequence has ratio tending to 7/128 iff eventually S∩3N=3{0,3,4,5,...}. Its high minima must then all diverge. Every fixed nonordinary multiplicity-three low semigroup has limiting density strictly below 7/128, with a uniform gap. The stronger exact outer classification below applies to all low multiplicity-three T.

By the general theorem, every asymptotic limit at m=9 is either 0 (trivial bounded subgroup) or (C_T+O_T)/(2N(T)^3) for fixed low T of multiplicity 3. Here C_T,O_T count central and one outer orientation's irreducible shape triples (A,U1,U2). The exact local factor models and half-area law are as in that proof. We establish the upper bound for every T, and characterize the outer triples exactly.

## 1. Accessibility of a minimal generator

For normalized T-ideals A,U, call a minimal T-generator g of U accessible from A if g=z+a for some z≥0,a∈A with z+A⊆U. Equivalently g∈(U:A)+A. Call U dead relative to A if no minimal generator is accessible. The generator set includes 0.

Central triples can be irreducible only when BOTH high shapes U1,U2 are dead relative to A. Indeed if some minimal g of Uj is accessible, use the low factors A,T, the A-low factor with every high fibre except deletion of g from Uj, and the T-low factor with high offset z+T in fibre j only. Removing a minimal generator preserves T-closure. The product supplies g and all other generators; central cross-high sums are safe by the generic margins. Both factors proper. This argument needs no converse.

For T of multiplicity 3, let its actual residue minima be t_i, i=1,2. A normalized ideal is generated over T by its residue minima plus 0, possibly with redundancies. If U has two nonzero minimal generators x<y, all three residue representatives are ≤y, so [y,infinity)⊆U and y+A⊆U for every A: U is never dead. If U=T, it is dead iff A≠T. The remaining shapes are Q_x=T∪(x+T) for positive gaps x. Fix i=x mod 3 and write t=t_i,d=t_(2i mod 3), e=min(d,x+t). The actual thresholds of Q_x are (x,e) in these two oriented residues. Write (a,b) for A's thresholds in the same orientation. Then

    Q_x dead relative to A  iff  x+a<e and b<e−max(x−a,0).        (1)

Proof: 0 is accessible iff a≥x,b≥e. The generator x is accessible via z=x iff x+a≥e (cross sums in residue zero are multiples of 3). If this fails, e>x. Any z≤x in Q_x either equals x in residue i, or is a multiple of 3; residue 2i is impossible since its minimum is e>x. For a multiple-of-3 z with x−z∈A, the largest possible z is x−a, provided a≤x. This supplies x exactly when x−a+b≥e. Combining the exclusions gives (1), including a=x. In particular for a dead Q_x,

    a<e−x, b<e, b−a<e−x.                                 (2)

Thus a,b are both gaps, and are both independent minimal generators of A: a<t, b<d, a<b+d (as a<e−x≤d), b<a+t (as b−a<e−x≤t).

For the central count this proves the explicit upper bound

    C_T≤ sum_(A in I(T)) D(A)^2,
    D(A)=1_(A≠T)+sum_(x gap of T) 1_[condition (1)] .       (3)

## 2. Exact outer classification

In the orientation 2X≤Y−L of the high minima, the general theorem's outer model is

    B+C=A,   V+C=U1,
    (P+C) ∪ (Q+B) ∪ (V+D)=U2,
    (B,V,P) != (A,U1,U2),

where B,C,V normalized T-ideals, P,Q,D T-closed offset sets, possibly empty. The opposite factor misses the lower high minimum automatically. The equations are exact by the locality lemma.

**Outer lemma.** For T of multiplicity 3 an outer triple is irreducible iff U2=T and A,U1 are incomparable in the divisibility order of the normalized T-ideal monoid.

First if U2=T, supplying its generator 0 requires B=T or C=T or V=T. If C=T alone supplies it via P+C, then B=A,V=U1,P=T, violating properness. Thus a proper decomposition needs B=T or V=T. These cases are precisely A divides U1 or U1 divides A: B=T forces C=A,V+A=U1, and V=T forces C=U1,B+U1=A. Conversely these equations supply the upper principal fibre from Q+B (Q=T) or V+D (D=T), with P empty and the other unused set empty. Both factors proper. This part holds for any T.

For U2≠T, if any minimal generator of U2 is accessible from A or U1, take B=A,C=T,V=U1, P=U2 with that generator deleted, and the appropriate Q or D=z+T. The equations hold and K is proper. Therefore U2 must be dead relative to BOTH A,U1 to have any chance of irreducibility. Section 1 reduces this case to U2=Q_x, with thresholds (x,e). Write (a,b) for A and (r,s) for U1 oriented as before. Both satisfy (2). We now construct B,C,V so that each of 0,x is accessible from at least one of B,C,V, and either B≠A or V≠U1 or C=Q_x. If one of B,V differs, the colons P=U2:C,Q=U2:B,D=U2:V cover the two minimal generators, hence all of U2, and K is proper. If C=Q_x we will instead take P=T,Q=D=empty, also proper. Thus this suffices.

Use Q_i(w) for the normalized principal-gap shape with minimum w in residue i and other threshold min(d,w+t); Q_j(w) for residue j=2i mod 3, with thresholds (min(t,w+d),w). The following facts follow directly from the minimum-product rule (or from generating sums):
- Q_i(w) absorbs into A if w≥a,w+a≥b; Q_j(w') absorbs if w'≥b,w'+b≥a.
- A=Q_i(a)+Q_j(b). If w≥a and b=a+w, also A=Q_i(a)+Q_i(w).
- Q_i(w)⊆Q_x if w≥x, supplying 0; if w≤x then (x−w)+Q_i(w)⊆Q_x and supplies x, as x−w is a nonnegative multiple of 3. Q_j(w') always supplies x via x+Q_j(w')⊆Q_x (x+w' lies in residue zero).
- By (2), Q_i(a) and Q_j(b) are both strict subsets of A (and the same statements for U1).

Put w=max(a,r,b−a,s−r). All four entries have residue i, w>0, and (2) gives w<e−x≤t, so w is a gap. By symmetry between A and U1 in the equations, the maximum can be treated as either a or b−a.

Case 1: w≤x. Both A,U1 absorb Q_x since x≥a,r and x+a≥b,x+r≥s. Set B=A,C=Q_x,V=U1, P=T, Q=D=empty. This directly supplies U2, proper since Q_x≠T.

Case 2: w>x and w=a (or r). Set B=Q_j(b), C=Q_i(a), V=U1. Then B+C=A and V+C=U1 because r≤a,s≤r+a. C supplies 0 and B supplies x. B strict.

Case 3: w>x and w=b−a (or s−r), with a≤x. Set B=Q_i(a), C=Q_i(w), V=U1. The split produces b=a+w and A; U1 absorbs C by definition of w. C supplies 0 and B supplies x by the nonnegative shift. B strict.

Case 4: w=b−a>x and a>x. Put w'=max(b,s), a gap of residue j since b,s<e≤d. If w'=b, use B=Q_i(a), C=Q_j(b), V=U1. The other shape absorbs C since s≤b and r≤w<b, so r≤s+b. B⊆Q_x supplies 0, C supplies x, B strict. If w'=s>b=a+w, then s−r≤w implies r>a>x. Swap the roles of the two shapes and use V=Q_i(r), C=Q_j(s), B=A; A absorbs C since a≤w<s and b≤s. V supplies 0, C supplies x, V strict.

This exhausts the dead/dead case and proves reducibility for every nonprincipal upper fibre. The arithmetic core is kernel checked in [OuterThree90.lean.gz](../sims/OuterThree90.lean.gz), theorem dead_pair_outer_certificate over unbounded integer shape coordinates. The file also checks the correct residue of w and the divisibility criterion below; all three reports use only standard Lean axioms. Actual-set interpretation and the outer model are as in the previous locality proof.

## 3. Counting incomparable pairs

In actual residue minima orientation (1,2), the product of shapes (a,b),(p,q) is

    (min(a,p,b+q), min(b,q,a+p)).

Consequently (a,b) divides (r,s) exactly iff

    a≥r, b≥s,
    (a=r or a+r≥s), (b=s or b+s≥r).                      (4)

Necessity of inclusion is immediate. If r<a and a+r<s, any factor's first threshold must either equal r or the cross sum b+q must equal r. The latter is impossible since b≥s>r; the former causes a+r<s, contradiction. The other residue is symmetric. Sufficiency: use the ideal generated over T by only those target thresholds strictly smaller than the corresponding source thresholds. The two displayed inequalities ensure the new same-residue sums do not go below the opposite target threshold; cross-residue sums go to zero. This supplies every target generator, hence the target exactly. The coordinate version is also kernel checked (divides_iff).

Therefore O_T is exactly the number of ordered pairs of normalized T-ideals for which neither direction of (4) holds. In particular O_T≤N(T)^2.

## 4. Uniform upper bound and equality

Write T Kunz coordinates u,v≥1, v≤2u,u≤2v+1, genus g=u+v. The normalized ideal count is
N=(u+1)(v+1)−(v−u)(v−u+1)/2.
This follows by counting lattice points 0≤i≤u,0≤j≤v,j≤i+u,i≤j+v+1 (the two triangular cuts never overlap). With z=v−u the valid bounds are −(g+2)≤3z≤g. In particular

    12N−2(g+2)(g+3)=(g−3z)(g+2+3z)≥0,

so N≥(g+2)(g+3)/6. Since D(A)≤g+1, (3) and O_T≤N² yield

    (C_T+O_T)/(2N³) ≤ (g+1)²/(2N²)+1/(2N).

For g≥16, both bounds after substitution of N≥(g+2)(g+3)/6 decrease with g. Directly, 17(g+2)(g+3)−342(g+1)=(g−16)(17g+15)≥0. Hence the right side is at most 173/3249<7/128.

The remaining g=3,...,15 have exactly 48 valid integer profiles. Evaluate the sharper upper bound (3) plus the exact incomparable-pair count (4). The complete reproducible finite arithmetic is in [sharp-m9-90.py](../sims/sharp-m9-90.py), standard Python rational arithmetic. It enumerates the explicit finite box of ideal coordinates and all g gap generators, and tests both directions of (4) for all ordered pairs. The maximum upper bound is 11/216, at (u,v)=(2,1), strictly below 7/128. This is a finite exhaustive certificate, not extrapolation. The same script independently checks the dead and divisibility criteria using conductor-truncated masks and exact Minkowski sums in 24 T (g=2,...,10): 10,651 dead decisions, 10,651 divisibility decisions, 20,928 hard outer model decisions PASS.

Finally g=2 has only u=v=1, T={0,3,4,5,...}, normalized shapes T,Q_1,Q_2,N. By (1), the dead lists for A=T,Q_1,Q_2,N are respectively empty, {T}, {T}, {T,Q_1}. For Q_1,Q_2 low and principal high-high, irreducibility follows because one principal high minimum forces opposite low T and both high minima must lie in the same factor; that factor is the whole target. For low N, the dead pairs (T,T),(T,Q_1),(Q_1,T) are irreducible: a principal high fibre forces opposite low T, and then the other high shape's deadness forces the entire shape into the N-low factor. The fourth pair (Q_1,Q_1) is reducible using low Q_1 in both factors (Q_1+Q_1=N) and principal high offsets T, since T+Q_1=Q_1. Thus C_T=5. The only incomparable ordered pairs are (Q_1,Q_2),(Q_2,Q_1), giving O_T=2. Density (5+2)/(2·4³)=7/128, realized by the explicit full-fibre semigroup sequences of the general theorem.

The only other bounded subgroup at m=9 is trivial, with limiting ratio zero. If any genus-divergent sequence with limit 7/128 had infinitely many nonordinary low parts, extract a subsequence of constant-or-divergent Kunz coordinates. Its limit would be zero or a fixed nonordinary T value bounded uniformly strictly below 7/128, contradiction. Thus eventually the low T is ordinary. Conversely with this low T fixed, genus divergence forces every high minimum to diverge (any further bounded coset would generate the entire quotient Z/3), and the half-area law gives the desired limit. This proves sharpness and the stated equality characterization.

## 5. Scope

This resolves the full multiplicity-nine sharp limsup, not a closed elementary formula for every C_T (the earlier finite central model still computes each exactly). The outer classification, dead bound, and divisibility formula are unbounded algebraic statements, not numerical guesses. The finite upper-bound certificate is complete for the remaining genus range. The Lean file checks the difficult coordinate constructions and pair order; no full formalization of the asymptotic volume proof or finite certificate is claimed. Independent companion review/priority pending; no additional original count.

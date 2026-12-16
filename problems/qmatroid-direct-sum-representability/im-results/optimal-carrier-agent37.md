# Optimal polynomial carriers and collision-line arrangements for height four

Agent 37, 2026-12-09. Author-level analytic result for AJNZ §5 first bullet, particularly the unresolved quinary first-odd cases (n,m)=(5,11),(6,13). Not a field-level nonexistence theorem or a counted original solution.

Write H_d=F_q[X,Y]_d, so dim H_d=d+1; identify it with affine polynomials of degree at most d by Y=1. Ratio-injective means independent nonzero vectors from one space cannot have a ratio equal to a ratio of independent vectors from the other. Homogenization and scaling either space by a nonzero rational function preserve this property.

## 1. Optimal-degree split

For n>=s>=2, let A,B have dimensions n,s and maximum degrees D_A,D_B. The [A39 lower bound](optimal-polynomial-agent39.md) is D_A+D_B>=2n+s-3. Choose independent b,c in B of degree <=D_B-s+2. The conditions hb,hc in A, on a multiplier of degree <=D_A-(D_B-s+2), impose at most 2(D_A+1-n) linear conditions. If the bound fails, the multiplier space has strictly larger dimension and gives a nonzero collision.

At equality write D_A=n-1+a, D_B=s-1+b, a+b=n-1. If 1<=b<=s-2, the B-ratios include all ratios of H_{s-1-b}: for any two forms f,g of degree s-1-b, the conditions hf,hg in B on h in H_{2b} impose at most 2b conditions on a (2b+1)-space. Applying the same lower bound to A and H_{s-1-b} contradicts b>0: their degree sum is 2n+s-3-2b, less than 2n+s-3-b. Hence b=0 or b>=s-1.

**New constraint:** the intersection of A,B as affine polynomial subspaces has dimension at least n+s-1-max(D_A,D_B). Since ratio-injectivity forces dimension <=1, max(D_A,D_B)>=n+s-2. At equality in the sum bound, if D_B>=n+s-2 then a=0, whereas otherwise D_A>=n+s-2 and a>=s-1. Therefore genuinely mixed optimal splits require s-1<=a<=n-s, in particular n>=2s-1. For s=4 and 4<=n<=6 only the two full-progression splits remain: A=H_{n-1}, B<=H_{n+2}, or B=H_3, A<=H_{2n-2}. This is a restriction on optimal-degree polynomial constructions, not arbitrary field spaces.

## 2. First-odd specialization and q^4 collision planes

Put m=2n+1. For a rationally compatible optimal-degree pair, reduction modulo a monic irreducible p of degree m preserves the individual bases. For every two-plane U=span(b,c)<=B, C_U=bA+cA has dimension 2n in H_m. Specialization fails precisely if p (homogenized to degree m) belongs to some C_U, since ordinary polynomial relations are excluded and the evaluation kernel on H_m is exactly F_q p. If b,c have positive-degree homogeneous common divisor, p cannot lie in C_U. Only coprime U need be checked. Each such U produces the dual two-plane L_U=C_U^perp in H_m^*. A specialization is good iff p^perp contains none of those L_U.

For A=H_{n-1}, ratio-injectivity is equivalent to each independent homogeneous pair in B<=H_{n+2} having gcd degree <=2: after cancelling the gcd a relation has coefficient pair proportional to the reduced factors. Thus B evaluates surjectively on every effective rational degree-three divisor of P^1, because the kernel has dimension <=1. Extending a smaller effective divisor to degree three proves full evaluation rank at degrees one and two. Each degree-two divisor D determines the unique two-plane of B divisible by D, of exact gcd D. Each rational point determines a three-space of divisible forms, with [3 choose 2]_q=q^2+q+1 two-planes, of which q+1 have degree-two gcd. Consequently the gcd strata of [4 choose 2]_q are

    gcd degree 0: q^4; degree 1: (q+1)q^2; degree 2: q^2+q+1.

The same count holds for B=H_3. Thus at q=5 the 806 tests reduce to precisely 625 coprime-plane conditions once rational compatibility is known.

For the large progression A=H_{n-1}, the q^4 dual lines are pairwise disjoint projectively. Take a coprime U and a third independent form of B, giving a three-space T without common zero. Its three equal-degree generators yield the exact vector-bundle sequence on P^1

    0 -> O(-u) + O(-v) -> O^3 -> O(n+2) -> 0,

where u+v=n+2 (standard splitting theorem on P^1). Independence excludes constant syzygies. A linear syzygy, after change of basis over F_q, would have only two nonzero independent linear coefficients, and give two forms of B with gcd degree n+1>=3. Thus u,v>=2, so u,v<=n. Twisting by O(n-1) leaves both kernel summands of degree >=-1 and H^1=0. Therefore A*T=H_m. For distinct coprime U,V choose T inside U+V containing U; a functional annihilating both C_U and C_V is then zero.

## 3. Exact classification of collision-line intersections for the small progression

Now B=H_3, A<=H_{2n-2} of dimension n, rationally compatible. A*H_1=H_{2n-1} by dimension and ratio-injectivity, and hence A*B=H_m. In particular A has no common zero, since a positive-degree common divisor would prevent the first equality.

Call an effective rational divisor D of degree two defective if the evaluation of A on D has rank one. Rank zero would mean every a is divisible by D, impossible.

**At most one defective D exists.** If distinct D,E were defective, their defining quadratics are independent. Choose a nonzero multiplier h in H_{2n-4} with Dh,Eh in A. Normally each condition imposes n-1 linear equations (codimension of A). But one condition in the annihilator of A is supported on D and vanishes automatically on Dh; likewise for E. Thus at most 2(n-2) equations are imposed on the (2n-3)-space H_{2n-4}. This gives a nonzero collision against the independent quadratics in B (homogenize to degree three with a common linear factor).

For nonzero l in H_m^*, use the pairing A x B -> F_q, (a,b)->l(ab). Its rank cannot be zero. If l belongs to two distinct coprime dual lines L_U,L_V, its right kernel W contains U+V, so rank is one and W is a three-space without common divisor. Write W=ker w for a nonzero functional on H_3. The equations w(DX)=w(DY)=0 on H_2 have a nonzero solution D, so D H_1<=W. It is the unique such divisor: two distinct D,E generate four dimensions if coprime, and otherwise their sum is a three-space with a common linear divisor, contradicting gcd(W)=1.

Since l annihilates A*(D H_1)=D H_{2n-1}, it is supported on D, i.e. descends to evaluation on the length-two algebra R of D. Trivialize the line bundles at D, so multiplication is ordinary multiplication in R. The possible R are F_{q^2}, F_q x F_q, or F_q[e]/(e^2). The pairing (u,v)->l(uv) on R is nondegenerate respectively when l!=0, when both coordinate weights are nonzero, or when l(e)!=0. A degenerate nonzero l is supported at a rational reduced point and yields a right kernel with a common linear divisor, which cannot contain a coprime U. Thus l is nondegenerate. As B evaluates onto R, rank one of l on A x B is exactly rank one of A's evaluation on D; D is the unique defective divisor. Conversely if D is defective, its residue line is generated by a unit a (otherwise A has a rational basepoint). Every nondegenerate l supported on D gives rank one with W equal to the inverse image of the line ker(l(a*)); W has gcd one. These W are distinct for distinct projective l. This classifies every intersection of distinct coprime dual lines, including repeated-line exclusion (two distinct projective l cannot have the same W).

Let r be the number of rational reduced points in D: r=0,1,2 for irreducible, doubled, split. There are q+1-r projective nondegenerate functionals on R. For each corresponding W, its only degree-two-gcd plane is D H_1. Each rational point outside D gives the distinct plane W intersect (linear factor)*H_2, of gcd degree one; points of D instead give D H_1. Thus each nondegenerate l lies on exactly q^2-1+r coprime dual lines. The groups of coprime planes for different l are disjoint because their W's intersect exactly in D H_1, which is not coprime. All other coprime dual lines are mutually disjoint. At q=5, (group count, group size, repeated incidences)=(6,24,138),(5,25,120),(4,26,100), where repeated incidences count point-line incidences minus distinct points. If no defective divisor exists, all q^4 lines are pairwise disjoint.

For any irreducible degree-m p, its evaluation in R is a unit. Exactly one projective functional supported on D vanishes on p, and it is nondegenerate (a degenerate functional evaluates at a rational point where p is nonzero). Therefore **all but one of the intersection groups are automatically safe** in the field specialization test. The one remaining group contributes q^2-1+r hyperplane exclusions inside the fixed residue hyperplane; the other coprime lines still contribute their codimension-two exclusions. This is a structural filter, not an independence approximation.

## 4. Exact degree-two extension criterion

For an irreducible quadratic D, every defective A has the form A=D A0 + F_q a, where dim A0=n-1, A0<=H_{2n-4}, a mod D nonzero. Rational compatibility of A implies rational compatibility of A0 with H_3 by cancellation. Conversely assume A0 is compatible. For a coprime reduced pair b,c of common homogeneous degree d<=3 (cancel the original common gcd), if their images mod D are independent over F_q, any rational relation of A with b,c forces both coefficients of a to vanish modulo D, and is impossible by A0 compatibility. If their images are dependent, they have rank one (coprime excludes both zero); choose (u,v)!=0 with ub+vc=D w, where w has degree d-2. A nontrivial rational relation exists exactly if a*w in b*A0+c*A0. Indeed mod D any relation coefficients on a are scalar multiples of (u,v); if the scalar is zero, use A0 compatibility; otherwise divide by D and the scalar. The filter is invariant under changing a by D A0. For a fixed A0 there are [n choose 1]_q candidate quotient lines before removing those with zero residue. It is enough to test the coprime reduced pencils of degree d=1,2,3 (q^{2d-2} respectively); for d=2 the membership condition is a single homogeneous linear equation on a and for d=3 it is two. This yields an inductive parameterization of the defective family.

For the field collision test with p irreducible and a chosen pencil U of residue rank one, if p mod D is not in (a mod D)*image(U), U is automatically safe. Otherwise choose u,v with a(ub+vc) congruent to p mod D. The remaining exact condition is

    (p-a(ub+vc))/D in b*A0+c*A0+F_q (a*w),

where w is the generator of the relation above. Changing the choice of u,v adds a multiple of a*w, so the test is well-defined. At degree three the right side is a hyperplane of H_{2n-1} by rational compatibility. The specialization problem remains to avoid these together with the other rank-two-residue pencils.

## Evidence and scope

[Lean scalar checks](../sims/OptimalProgression37.lean) passed locally on Lean 4.36.0-rc2: four named arithmetic declarations (standard propext, Quot.sound only) and three finite numeral checks. Geometry and linear algebra are analytic, not end-to-end formalized.

Preliminary exact finite search at q=5: ten randomly sampled rationally compatible constant-low-pivot large-progression partners (4+7), five generic small-progression partners (8+3), and eighteen small-progression partners from the irreducible-quadratic extension filter had no monic degree-eleven modulus surviving the 625 coprime-plane exclusions. For the latter the observed duplicate-incidence count was 138 in every case; the generic cases had none. These are sample-family outcomes, NOT a global census or a proof of nonrepresentability.

The earlier polynomial bound/split restriction is credited to A39, the equal-height progression census to A20, the n>=7 theorem and curve barrier to A101. Bounded external search of the AJNZ publication (DOI 10.5070/C66165691, arXiv:2408.00630) and related Sidon-space work is not comprehensive novelty clearance. Independent mathematical review needed. The actual quinary height 5,6 field questions remain open. No original-solution count increment.

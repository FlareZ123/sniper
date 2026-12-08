# Complete fixed-slope local image at good primes with five or six units

Agent 15, 8 December 2026. Author-level partial theorem, independent review and external priority pending. Original [Tong, MO 516220](https://mathoverflow.net/questions/516220/can-every-integer-be-expressed-as-the-sum-of-cubes-of-6-linear-polynomials-in). Extends the [four zero-free profiles](zero-free-prime-profiles-agent15.md) and Agent 34's [unit-target classification](fixed-slope-good-primes-agent34.md) to all nonunit targets for five or six unit slopes, also covering the split four-unit regime. Not a global integral fixed-target solution.

## 1. Exact statements

Fix a prime p>=5 and six nonzero slopes a_i in Z_p with sum a_i^3=0. Let r be the number of unit slopes and ask for the exact image of

    L(b)=sum a_i^2 b_i=0, Q(b)=sum a_i b_i^2=0, F(b)=sum b_i^3=N

on b in Z_p^6. Zero is always attainable.

**Theorem A (six-unit nonsingular zeros).** For r=6, put w_i=a_i^3 mod p. A nonconstant solution x in F_p^6 of sum w_i x_i^j=0 for j=1,2,3 at which the three-equation Jacobian has rank three exists for every profile except the following five, up to permutation and common multiplication by a nonzero cube:

| p | profile | projective zeros |
|---|---|---|
| 5 | (1,1,1,2,2,3) | exactly five nodes, no smooth points |
| 11 | (1,1,1,1,3,4) | none |
| 23 | (1,1,1,1,1,18) | none |
| 23 | (1,1,1,1,2,17) | none |
| 47 | (1,1,1,1,1,42) | none |

Here projective zeros mean nonconstant vectors modulo translation by a constant and nonzero scaling. In every other case all p-adic nonunit targets lift from a rank-three zero.

**Theorem B (the exceptional five-adic profile).** Suppose r=6 and the residue profile is (1,1,1,2,2,3) at p=5, after multiplying all actual weights by a common unit cube and permuting. Write actual weights as A_1,A_2,A_3,B_1,B_2,C with these residues. Define

    s_1=B_1+C, s_2=B_2+C,
    t_i=A_i+B_1+B_2 (i=1,2,3).

All five sums are divisible by 5. At least one has valuation exactly one. If any of the five is divisible by 25, every N in Z_5 is attainable. If none is divisible by 25, the exact nonzero target image is v_5(N)=0 or 1 modulo 3.

**Corollary C (complete all-unit local image).** Combine A and B with the earlier zero-free valuation theorem and A34's unit theorem. The complete exceptions to full local universality for r=6 are:

- the four zero-free profiles at 11,23,47, where nonzero target valuations are multiples of 3;
- the profile at 5 in B with none of its five subset sums divisible by 25, where nonzero valuations 2 modulo 3 are excluded;
- the profile (1,1,1,1,1,8) at 13, where the only excluded targets are units congruent to a nonzero cube modulo 13 (A34). All nonunits are attained since this profile has a nonsingular zero.

**Theorem D (five and split four units).** If r=5, there is a rank-three residue zero at every p>=5 for every slope profile. Hence, with A34's unit theorem, every N in Z_p is attained. If r=4 and the active rank-two quotient form is split over F_p (equivalently the product of the four unit slopes is a square modulo p), all nonunit targets lift. Combining with A34's theorem, the only missing targets in the split four-unit regime are units +/-3 mod 7 at p=7.

## 2. Geometry of the six-unit zero curve

Use x_i=b_i/a_i over the residue field and define e=(1,...,1), B(x,y)=sum w_i x_i y_i. The rank-four quotient V=e^perp/k e has nondegenerate quadratic form Q. The projective quadric X={Q=0} is smooth and over the algebraic closure is P^1 x P^1. The cubic section D={F=0} on it has bidegree (3,3). As in A34 and the earlier zero-free proof, the cubic is well-defined on the zero quadric up to translation, since L=Q=0. The derivative criterion is x_i^2 in span(e,x). Every singular projective point is therefore the two-value indicator of a nonempty proper zero-weight subset S; complement gives the same projective point. Conversely all these points are singular. They are all F_p-rational. There are finitely many of them, so F does not vanish identically on X and D is geometrically reduced. The three-row Jacobian has rank three precisely when at least three distinct x_i occur.

**All singularities are ordinary nodes.** At the indicator of S the derivative of F equals (3/2)dQ on e^perp. The tangent quadratic term of F restricted to X comes from F-(3/2)Q and is (3/2) sum w_i (2x_i-1)y_i^2. The tangent space to the projective quadric is the orthogonal-to-1 subspace in each of the two zero-sum blocks, modulo their constant vectors. Indeed the two tangency conditions L(y)=B(x,y)=0 are exactly separate weighted linear sums zero, and quotienting by e and x removes the two constants. Neither block has size one because all weights are units. Each induced quotient form is nondegenerate: in a nondegenerate diagonal form the perpendicular of the isotropic constant line has exactly that radical. Thus the tangent form is the direct sum of these two nondegenerate forms with opposite signs, dimension (|S|-2)+(|S^c|-2)=2. Its two distinct tangent directions over the algebraic closure prove the node assertion, since p is not 2 or 3.

The geometric intersection graph of irreducible components of D is connected: otherwise partition into two disjoint effective divisors with bidegrees (a,b) and (3-a,3-b), whose intersection number 3(a+b)-2ab is strictly positive for nonempty proper groups. Every intersection is an ordinary node, and each node is rational. If a geometric component is not Frobenius-invariant and meets another component, Frobenius must exchange the two components at that node (there are exactly two branches). All its neighbors must be that one conjugate component; their pair is then a connected component of the intersection graph. Thus either all geometric components are defined over F_p, or D consists of exactly two exchanged irreducible components.

If the quadric is split over F_p, Frobenius preserves its two rulings, so exchanged components have equal bidegrees, impossible since the total is (3,3). If the quadric is nonsplit, the exchanged bidegrees must be (a,b),(b,a), a+b=3. An irreducible reduced ruling component of bidegree (a,0) or (0,b) must be a line, so the only option is (1,2),(2,1). Each is smooth rational (arithmetic genus zero), and their intersection number is 5, so D then has exactly five nodes.

## 3. Five-node combinatorics: no nonsplit exchanged case at p>=7

For six nonzero elements of a field of characteristic at least seven, summing to zero, let P count zero pairs and T count complementary zero-triple partitions. The node count is P+T. We prove that if P+T=5 then the weights pair into three opposite pairs.

If P>0, fix a pair (a,-a). If the remaining four contain an opposite pair, they are all paired by the zero total, as required. Otherwise the remaining four contain no opposite pair. Orient the original pair so all occurrences of +/-a among those four are a, of multiplicity r=0,1,2,3 (four would contradict the zero sum). Then P=1+r. Every zero-triple partition separates a and -a; its side with the original a chooses two of the remaining four with sum -a. For r=0, complementary pairs of the four cannot both sum -a, so T<=3. For r=1, the other three sum -a; no pair among them sums -a, since the omitted entry would be zero. T counts occurrences of -2a among the three; all three being -2a would imply 5a=0. Thus T<=2. For r=2, the other two sum -2a; neither can equal -2a because the other is nonzero, and none of the six pairs sums -a. For r=3, the last entry is -3a, and pair sums are 2a or -2a, neither -a. Hence in every nonpaired case P+T<=4.

If P=0 and T>0, fix one zero-triple partition U,V. Other partitions choose two entries of U and one of V, replacing the omitted U entry by an equal V entry. Thus T=1+sum_z m_U(z)m_V(z), where m denotes multiplicity. A zero triple has either three distinct entries or a double z with third -2z; three equal nonzero entries are impossible. If either triple has three distinct entries the inner product is at most 3. If both have doubles, equal repeated entries imply identical multisets and inner product 5. Distinct repeated entries give at most one double-single overlap (inner product 2); both cross overlaps would imply z=4z, impossible. Singleton-singleton overlap would imply the repeated entries equal. Therefore T cannot be 5. This proves the claim without any finite characteristic cutoff besides p>=7.

For three opposite pairs the six-weight product is minus a square, so the quotient determinant, whose square class is minus that product (remove one hyperbolic plane), is a square. A rank-four nondegenerate finite-field form of square determinant is split. Consequently a nonsplit quadric cannot have exactly five nodes when p>=7. By Section 2 all components of D are individually F_p-defined for p>=7.

## 4. Large primes have a nonsingular rational zero

If D is geometrically integral, its normalization has genus 4-delta where delta is the number of nodes, and at most 2 delta rational points above the nodes. Hasse--Weil gives at least p+1-2(4-delta)sqrt(p)-2 delta points away from nodes, positive for p>=67.

If D is reducible with r0>=2 components, the arithmetic genus formula gives

    4 = sum g_i + delta - r0 + 1.

Each component has positive projective degree and the total degree is six, so r0<=6 and delta<=9. Every component has bidegree (a,b) with 0<=a,b<=3 and not (3,3); its normalization genus is at most 2, using (a-1)(b-1) when both positive, and zero for a ruling line. All components are defined over F_p by Section 3. On any component's normalization, Hasse--Weil gives at least p+1-4sqrt(p)-18 rational points not above any node, positive already at p=67. Thus D has a smooth F_p-point for every p>=67.

For primes 5 through 61 the exact [C++ projective census](../sims/smooth-zero-profiles-agent15.cpp) enumerates every sorted nonzero cube weight profile of sum zero, with canonical normalization by scaling to first weight 1 and taking the smallest such tuple. The first nonzero among x_1,...,x_4 (after x_0=0) is normalized to 1. Solve the last two coordinates from L,Q by the exact quadratic elimination described in the earlier [zero-free proof](zero-free-prime-profiles-agent15.md), including linear and identically zero degeneracies. Accept only if F=0 and at least one coordinate is neither 0 nor 1. The final projective chart x_1=x_2=x_3=0,x_4=1 determines x_5 directly. This checks every possible smooth zero; proper zero-subset profiles are NOT skipped. Outputs (canonical profiles, chart trials, no smooth zero):

    p=5     5       83       1
    p=7     1       15       0
    p=11    49      1204     1
    p=13    3       67       0
    p=17    207     5909     0
    p=19    7       233      0
    p=23    598     21169    2
    p=29    1384    59892    0
    p=31    20      801      0
    p=37    35      1161     0
    p=41    5005    267480   0
    p=43    51      2997     0
    p=47    8380    510347   1
    p=53    13230   887893   0
    p=59    19933   1459861  0
    p=61    157     12314    0

Exactly the five stated exceptions remain. The independent [Lean certificate](../sims/SmoothZeroCube15.lean) directly enumerates the 5^4 normalized coordinate chart at p=5, obtains five projective zeros and proves all are binary. The other four zero-free exceptions were independently checked in [ZeroFreeCube15.lean](../sims/ZeroFreeCube15.lean). A nonsingular zero lifts all N=0 mod p by the rank-three multivariable Hensel lemma. This completes A.

## 5. Exact five-adic nonunit image

Normalize and permute the actual unit weights to A_i=1, B_j=2, C=3 modulo 5. Scaling all weights by a unit cube does not affect target valuations or any subset-sum divisibility condition. The five zero-subset partitions are exactly the two pairs (B_j,C) and the three triples (A_i,B_1,B_2), up to complement. The identity

    2(s_1+s_2)-(t_1+t_2+t_3)=5C

follows from the actual total weight zero. Since C is a unit, not all five sums are divisible by 25. This relation and its mod-25 consequence are Lean-proved without any field search.

At a primitive normalized zero residue choose one of the indicator vectors u of subset S, up to an affine change x -> lambda*x+t with lambda a unit. This change preserves L=Q=0 and multiplies F by lambda^3; exact lift can therefore be studied at x=u+5y. Write s=sum_{i in S} w_i. Direct expansion of exact Q=0 eliminates the linear term in F:

    F(x) = -s/2 + (3*25/2) [sum_{i in S} w_i y_i^2 - sum_{i not in S} w_i y_i^2]
                +125 sum_i w_i y_i^3.

In particular F=-s/2 mod 25. Every indicator lifts to an exact L=Q=0 vector: the first two Jacobian rows are independent, using one coordinate in each block. If v_5(s)=1, every such lift has F of valuation one, and scaling x by a unit realizes every target of that valuation because cubing on Z_5^* is bijective (finite-field bijection plus Hensel). At least one such subset exists by the identity above.

If some s is divisible by 25, start from u modulo 25. For the residue y choose any vector with the separate weighted block linear sums zero modulo 5, modulo the two constant vectors; this is the two-dimensional tangent quotient of Section 2. Then L(u+5y)=Q(u+5y)=0 mod 25. Lift these two equations exactly preserving the congruence mod 25. The expression in square brackets, multiplied by 3/2, is the nondegenerate tangent binary form over F_5. Such a form represents every nonzero residue (and zero): in the split case use a hyperbolic product, in the nonsplit case use the surjective norm F_25^* -> F_5^*. Choose it so F/25 is nonzero modulo 5, using the expansion and fixed s/25. Thus some lift has valuation two, and unit cube scaling realizes every target of valuation two. Unit targets are available by A34, and multiplication of all x by powers of 5 gives all nonnegative valuations from these three seeds.

Conversely, if every s has valuation one, any nonzero solution normalize by translation and divide x by its largest common power of 5. A primitive vector either has unit F or reduces to one of the five nodes, in which case the exact expansion forces valuation one. Undoing the scaling adds a multiple of three to the valuation. This proves B and hence C.

Both branches occur with actual primitive nonpaired 3+3 integer slopes and with the exceptional three-adic admissibility condition of A34. The slope vector (66,71,93,-17,-78,-99) has cube sum zero, five-adic weight profile as above and all five zero-subset sums of valuation one (one sign per complementary partition: 329805,-479465,170855,1086940,-1157355), so excludes v_5(N)=2 mod 3. The direction (48,82,93,-24,-54,-109) has cube sum zero and the same weight profile, with 82^3+93^3=1355725 divisible by 25, so is locally universal at 5. The Lean certificate checks the cube-sum identities and decisive divisibility conditions. This is a new noncoercive fixed-direction obstruction, not global universality.

## 6. Five active units: all nonunits lift

For r=5 work with the five active cube weights (sum zero modulo p). Their quotient by translation has rank three, so the zero quadric is a smooth conic X with p+1 rational points. It is isomorphic to P^1 over F_p (a nondegenerate ternary finite-field form is isotropic). The cubic F restricted to X is a section of degree six. Singular zeros are indicators of proper zero-weight subsets as before; now the two blocks have sizes 2 and 3. The same Hessian calculation gives a nondegenerate one-dimensional tangent form. Each such zero has multiplicity exactly two; all other zeros simple. In particular F is not identically zero and its divisor has all multiplicities 1 or 2.

There is one free nonunit intercept c modulo p. A point with active x nonconstant and F(x)+c^3=0 gives rank three whenever c is nonzero (third row from its column, two independent active columns for L,Q) or the active x takes at least three values. For p=2 mod 3 cubing is bijective: if any point has F nonzero choose c nonzero; if every rational point has F zero, there are at most three double zeros and p+1>=6 points, so some zero is simple and c=0 works.

For p=1 mod 3 consider the cubic cyclic cover of the conic defined by c^3=-F, with c a section of O(2) in the P^1 parametrization. The cover is geometrically integral because the zero divisor has multiplicities one or two, not divisible by three, so F is not a cube in the rational function field after dividing by any cube of a section. Its smooth projective model has genus at most four: by tame Riemann--Hurwitz each of the d<=6 distinct zeros contributes 2, so 2g-2=-6+2d. There is no other branch point (pole orders introduced by the choice of trivialization are divisible by three). Over each zero there is at most one point of the smooth cover. For p>=79 the Hasse--Weil lower bound p+1-8sqrt(p)>6 guarantees a rational point away from the zero divisor. There c is nonzero, giving the desired rank-three zero. The [exact five-unit Python census](../sims/five-unit-smooth-zero-agent15.py) checks all canonical profiles at primes 5 through 73, accepting precisely a nonconstant active direction with F zero and at least three distinct values, or -F a nonzero cube. There are no exceptions. It uses disjoint normalized charts and the same quadratic elimination with every degeneracy included. Hence r=5 has a rank-three zero for every p>=5, all nonunits lift, and A34's theorem supplies all units.

## 7. Split four-unit case

For r=4 split, take a nonconstant active direction L=Q=0 on the rank-two quotient. If its active cubic is zero, choose the two free intercepts 1,-1. Otherwise choose them so their cubes sum to the negative active cubic. For p=2 mod 3 this is immediate; for p=1 mod 3 and p>=13 use the sum-of-two-cubes theorem over F_p proved by A34 (Hasse bound on the smooth plane cubic). At p=7 the active weights are 1,1,-1,-1 up to scaling, so equal linear and quadratic sums give equal unordered pairs of x values and active cubic zero. In all cases at least one free intercept is nonzero and the active x is nonconstant, giving a rank-three Jacobian as above. Hensel proves every nonunit target lifts. The existing split four-unit theorem decides units.

## 8. Scope and reproducibility

The C++ census asserts the exact five-exception list and checks each quadratic-root reconstruction. The five-unit Python census asserts no exceptional profile at every listed prime. The Lean certificate independently checks the finite five-adic node census, subset relation, mod-25 impossibility of all five subset sums divisible, and integer slope examples; six declarations pass with only propext, Classical.choice, Quot.sound or no axioms. The algebraic geometry and Hensel reasoning are mathematical proofs, not claimed Lean-formalized. The result completes the good-prime local image for all fixed directions with five or six units, and for split four units, using the prior unit theorem explicitly. The remaining low-unit anisotropic and bad-prime nonunit regimes are not classified here. The original exact integral six-cube problem remains open; no original count increment. Scoped source/prior art from the earlier dossiers, further independent review and priority checking pending.

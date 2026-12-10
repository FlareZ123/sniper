# Three odd primary factors: no five-eigenvalue mixed primitive-W2 case

Agent 42, 2026-12-10, #4375. Author-level analytic result with a small kernel-checked finite partition reduction; independent review and external novelty pending. Uses the notation and lemmas of [the two-primary theorem](two-primary-complete-agent42.md), [partial unit-slab rigidity](two-coatom-agent42.md) and [the residue-group theorem](scalar-coatom-residue-groups-agent42.md).

## Result

Let a rational-first full-Q bicirculant have odd layer size n=p^a q^b r^c for distinct primes and positive arbitrary exponents. Suppose no primitive frequency has first support, the primitive W2 block is a mixed line, and there are exactly five adjacency eigenvalues (d=4). Then an equitable singleton CRT grid exists.

Thus for three-primary orders the scalar primitive-W2 branch is excluded at every d>=4 by the previous theorem, and the mixed primitive-W2 branch now has only d=5 left (the general two-orbit product bound d<=5 is recalled below). This is not a closure of the pure or absent primitive-W2 cases, nor a full solution of Liu's conjecture.

## 1. The unique-coatom cube

Assume no grid. Let the four nonprincipal integer eigenvalues in grade order be theta, eta, xi, zeta, numbered 1,2,3,4. A unit mask records the primary coordinates of full additive order. The primitive mixed W2 line is obtained from a nonzero product of two mixed first vectors, because a product with a pure first vector is pure, and a span of pure products alone cannot be a mixed line. The two proper unit masks must cover all three primes. Thus one is a coatom. If two distinct coatom indices occurred, the two-coatom theorem would give a grid or d<=3: indeed any coatom first vector must be mixed since it can be multiplied with a first vector with unit missing coordinate and projection on its nonzero sheet, producing a primitive frequency. A pure product there is impossible. In particular every first coatom orbit is a mixed line, not a full plane.

Consequently rename the primes so A is a first orbit with p,q units and r nonunit, and B is a mixed first orbit with r unit and p,q nonunits. The latter must have only r in its mask, as another coatom is excluded. On both A and B the W2 plane is full: a mixed W1 line still deficient at W2 would balance by odd-order doubling, and its orbit would balance the whole primary axis of any of its unit coordinates, yielding the grid (the earlier balanced-axis lemma).

Hence both pairs are (theta,eta). Every frequency in H_A=<A> is a sum of two A orbit members, by independent odd-primary unit sums in each primary subgroup; one member can supply its full W2 and the other a mixed W1, so W3 is full throughout H_A. Likewise W3 is full on H_B=<B>. The primitive frequency is the sum of an A and a B frequency; upgrading A gives full W3 there, so its pair is (eta,xi). Also every frequency is the sum of two members of A and two of B, since H_A+H_B is the entire group and both have the odd unit-pair sum property. Upgrading one member gives full W5, proving d<=5 even without the present d=4 hypothesis.

Use p,q,r coordinates (u,v,w). Choose actual p,q nonunit coordinates u0,v0 from B and actual r nonunit coordinate w0 from A. For units u1,v1,w1, denote the seven relevant corners as follows (0,1 here mean the chosen lower and unit coordinates, not necessarily zero):

| Corner | Coordinates | Pair |
|---|---|---|
| A | 110 | 12 |
| B | 001 | 12 |
| U | 111 | 23 |
| X | 101 | 22,23,24,33,34 |
| Y | 011 | 22,23,24,33,34 |
| C | 100 | 11,12,13,22,23 |
| D | 010 | 11,12,13,22,23 |

Justification of X,Y: their masks are other coatoms, so W1=0. They are sums of a B frequency (take its r coordinate equal to the target) and two A frequencies (cancel r, attain the target p,q differences). This gives a mixed W3 vector and full W4 by upgrading one A member. Hence their earliest label is eta or xi, yielding the indicated five pairs. For C,D, both belong to H_A, where W3 is full and W2 contains a mixed vector (two A first members), so pair 33 is impossible. All seven corners are nonzero and the same orbit choices can be made independently across coordinates by Galois invariance.

## 2. Finite residue partitions

Let P,Q,R denote the partitions of the four labels by congruence modulo p,q,r. A coordinate change at a nonzero frequency preserves its pair's unordered residues for that prime. A partition refines a second when each of its classes lies in a class of the second.

A versus U gives theta=xi mod r by cancelling eta from the residue multisets. Every nonzero block has its r-residues among the low labels theta,eta,xi: compare to the r=0 plane in H_A unless both other coordinates vanish, in which case it lies on the r-axis in H_B. This also handles label zeta, since W3(0) is full and d=4 means zeta occurs at a nonzero block. If theta and eta were congruent mod r, all nonzero traces would have the same r-residue and the unit-slab rigidity would force exact constant trace on the r-unit slab, contrary to B and U. Thus R is either 0100 or 0101 in the canonical partition notation (equal digits mean same residue class, label order theta,eta,xi,zeta).

P,Q are incomparable: if one refines the other, the two dominated groups {p,q} and {r} with the coarser of p,q as representative and with A,B as covering mixed orbits satisfy the already proved residue-group theorem. Neither P nor Q can be coarsened from R (that is, R cannot refine either P or Q): partial unit-slab rigidity at that representative then makes the trace invariant under changing r on its unit slab, contradicting A versus U. Similarly it is impossible that both P and Q refine R, because on the r-unit slab one could fill the p,q units of B without changing the trace, contrary to U.

The remaining cube constraints are exactly the following residue-pair equalities:

- mod p: B=X, Y=U, D=A;
- mod q: B=Y, X=U, C=A;
- mod r: C=X, D=Y.

Here equality denotes equality of unordered residue pairs, not of integer eigenvalues. All listed tests are necessary conditions only; the unspecified eighth corner is not used. Enumerating all fifteen canonical partitions of four labels and the five possibilities for each edge/corner gives, after possibly interchanging p and q, exactly the following allowed partition patterns (an over-list is sufficient):
 
| Type | P | Q | R |
|---|---|---|---|
| I | 0001 | 0010 or 0011 | 0100 or 0101 |
| IIa | 0001 | 0100 | 0101 |
| IIb | 0001 | 0101 | 0100 |

The exact kernel-checked Boolean certificate is [ThreePrimary42.lean](../sims/ThreePrimary42.lean), blob d5eb75831a27cead1cb07c05ea81ed61e72222ec. Its outer list is the fifteen restricted-growth strings (start 0 and each next digit at most one above the preceding maximum); the two pair lists are those in section 1. The admissibility predicate implements precisely the refinement restrictions and the eight equalities just listed (the A/U r equality is already in R's form). It verifies that every admissible triple satisfies the displayed classification up to the p,q swap. Splitting the outer loop into fifteen closed reductions, all_cube was checked by Lean 4.36.0-rc2 with warningAsError, using only propext and no native_decide.

## 3. Multiplicity functions for an isolated label

All surviving patterns have zeta isolated mod p. Let m_l be the multiplicity of the label l in a nonzero Fourier block, an integer in {0,1,2} with sum 2. Then m_zeta=F(v,w) is independent of u, by residue invariance. The function is well defined also at (v,w)=(0,0) by taking any u nonzero; here it is zero since that axis lies in H_A. It is unit-invariant independently in v,w. The following vanishings follow from the full W3 subgroups and U:
 
- F(v,0)=0 (compare at u arbitrary on the H_A plane);
- F(0,w)=0 (compare to u=0, w nonzero on the H_B axis);
- F(v,w)=0 when v and w are units (compare to U).

If F is identically zero then zeta does not occur in any nonzero block, and cannot occur at zero since W3(0) is full. This contradicts d=4.

### Type II

For IIa, q isolates eta and r identifies eta with zeta while distinguishing their class from theta,xi. Thus m_eta=G(u,w) and m_eta+m_zeta=H(u,v), so

    F(v,w)+G(u,w)=H(u,v)

at every nonzero frequency. The count functions are defined on their full two-coordinate domains using a nonzero omitted coordinate when necessary. Fix u nonzero, compare w with 0, and subtract. Since F(v,0)=0 for all v, it follows that F(v,w)=G(u,0)-G(u,w) is independent of v. Then F(0,w)=0 forces F=0. IIb is identical with the roles of the last two functions interchanged: q preserves eta+zeta and r preserves eta, giving F(v,w)+H(u,v)=G(u,w); fix u nonzero and compare w with 0. Thus both type II patterns are impossible.

### Type I: spectral trace on a spatial plane

Let epsilon_q be 0 for Q=0010 and 1 for Q=0011; let epsilon_r be 0 for R=0100 and 1 for R=0101. Define G(u,w)=m_xi+epsilon_q*m_zeta, independent of v, and H(u,v)=m_eta+epsilon_r*m_zeta, independent of w. With F as above, the nonzero block trace L=hat C for C=1_R+1_S (within-layer indicators, spatial digits 0,1,2) is

    L(u,v,w)=2 theta +(xi-theta) G(u,w)+(eta-theta) H(u,v)+K F(v,w),

where K=zeta-theta-epsilon_q*(xi-theta)-epsilon_r*(eta-theta). Since the low labels are all congruent mod p and zeta is not, K is nonzero (indeed nonzero mod p).

The displayed right-hand side extends to all frequencies by the count definitions, even if it is not the true trace at the single origin. Inverse Fourier transformation therefore gives a spatial constant correction h=(actual trace at origin minus formal trace there)/n. At a spatial point (x,y,z) with all three coordinates nonzero each pairwise term and the constant term vanish under inversion, so C(x,y,z)=h. This shows h belongs to {0,1,2}.

On the spatial plane x=0, y,z nonzero, only the F term survives together with h. Set Q0=q^b,R0=r^c. We obtain

    C(0,y,z)=h+(K/(Q0 R0))*hat F(y,z) in {0,1,2}.

Here the hat is the unnormalized Fourier transform on the two-coordinate frequency group (the choice of sign is immaterial by radial symmetry). We next show these constraints and the three vanishings of F force F=0.

## 4. Two-primary plane-digit lemma

Let q,r be distinct odd primes, Q0=q^b,R0=r^c, b,c positive. Let F on C_Q0 x C_R0 be independently unit-invariant, valued in {0,1,2}, and zero on both coordinate axes and on pairs of units. If for some integer K nonzero and h in {0,1,2},

    h+(K/(Q0 R0))*hat F(y,z) in {0,1,2}

for every y,z nonzero, then F is identically zero.

### Divisibility descent

Every Fourier coefficient is integral by the Ramanujan sum formula. Put D=Q0 R0/gcd(Q0 R0,|K|). The digit condition implies D divides every off-axis coefficient. Since F vanishes on the two axes, the sum of the Fourier coefficients over either whole coordinate (holding the other fixed) is zero. Consequently each one-axis coefficient is the negative sum of the off-axis coefficients on that row or column, and the origin coefficient is the sum of the off-axis coefficients. Thus D divides all coefficients.

We give the ternary extension of the earlier binary Fourier periodicity argument. For a prime s dividing D, split off the full s-primary factor from the cyclic two-primary product. At any spatial s-unit, the partial Fourier transform of F in that coordinate equals F(0,t)-F(a_s,t), where a_s is any frequency of order s: the Ramanujan sums at a spatial unit are 1 for order 1, -1 for order s, and 0 for higher orders. By full coefficient divisibility and inversion over the other primary factor, this difference is divisible by s in the integers (the denominator of the inverse transform is coprime to s, and its numerator is a sum of algebraic integers divisible by s). Its magnitude is at most 2<s, hence it vanishes. Addition of an element of order dividing s preserves each higher-order shell and exchanges only zero and elements of order s in the order-s subgroup; thus F is periodic by that subgroup. It factors through the quotient, which is still independently unit-invariant, and Fourier coefficients on the annihilator are s times the quotient coefficients. All quotient coefficients are divisible by D/s. Iterate.

Hence F descends to a quotient C_Q' x C_R' with N'=Q'R'=gcd(Q0 R0,|K|). Denote the descended function by F'. It is independently unit-invariant, takes values in {0,1,2}, and still vanishes on both axes and at pairs of units (units lift). If Q' or R' is 1, it is already zero. Otherwise the digit condition becomes

    h+k*hat F'(y,z) in {0,1,2}, y,z nonzero,

where k=K/N' is a nonzero integer: lift the spatial characters through the annihilator to the original group to obtain this exact relation. The row/column sum identities hold for F' as well.

### The extremal baselines h=0 or h=2

The off-axis coefficients all have the same weak sign. Their sum is hat F'(0,0)=sum F', so if F' is nonzero their sign must be nonnegative and at least one is positive.

By the row/column identities the inverse Fourier formula can be written

    N' F'(v,w)=sum_{y,z nonzero} hat F'(y,z) (chi_v(y)-1)(chi_w(z)-1).

Average independently over unit v and w. For nonzero y in an odd primary factor, the average of chi_v(y) over units is -1/(q-1) when y has order q and 0 at higher orders (and likewise for r). Therefore every averaged product of the two differences is strictly positive. Nonnegative coefficients with one positive imply the average of F' at pairs of units is positive. This contradicts its vanishing there.

### The central baseline h=1

Now every off-axis coefficient hat F'(y,z) has absolute value at most 1, since |k|>=1. Write Q'=q^B, R'=r^C. Let f_ij be F' on frequency orders q^i,r^j, 0<=i<=B,0<=j<=C. Let b_st be its transform on spatial orders q^s,r^t. For 1<=i<B and 1<=j<C, the adjacent mixed finite difference in the inverse Ramanujan formula is

    f_(i+1,j+1)-f_(i+1,j)-f_(i,j+1)+f_(i,j)
      = [b_(B-i,C-j)-b_(B-i+1,C-j)-b_(B-i,C-j+1)+b_(B-i+1,C-j+1)]/(q^i r^j).

Indeed the change of a frequency from order q^i to q^(i+1) changes the Ramanujan sum over a spatial shell only at s=B-i and s=B-i+1, by -q^(B-i) and +q^(B-i), respectively; the same holds for r. All four entries on the right are off-axis. Its absolute value is at most 4/(q^i r^j)<1. The left side is an integer and must vanish.

Thus the rectangle of nonzero order indices has zero mixed differences, so by telescoping from the corner (B,C), where f_BC=0,

    f_ij=f_iC+f_Bj   for i,j>=1.

This remains valid if one dimension has only one index. Define nonnegative unit-invariant one-coordinate functions f(v)=F'(v,w_unit) and g(w)=F'(v_unit,w). They vanish at zero and at units. The axis vanishings and the rectangle formula give

    F'(v,w)=f(v)*1_{w nonzero}+g(w)*1_{v nonzero}.

For y,z nonzero, the Fourier transforms of the nonzero indicators are -1, so hat F'(y,z)=-hat f(y)-hat g(z). Choose y of order q and z of order r. As f and g are supported on nonunit frequencies, all their support characters evaluate to 1 at these chosen spatial points. Hence

    |hat F'(y,z)|=sum f+sum g.

If either f or g is nonzero, its positive support contains a nonzero primary-order orbit, of size at least q-1 or r-1, respectively, and each positive value is an integer at least 1. The right side is at least 2, contradicting the bound 1. Therefore f=g=0 and F'=0.

This proves the plane-digit lemma in all three baselines and thus eliminates type I. All finite residue patterns are now impossible, proving the claimed arbitrary-exponent three-primary d=4 mixed primitive-W2 theorem.

## 5. Status and reusable consequences

The proof needs no finite bound on the layer order; only the four-label partition table is finite. The new plane-digit lemma is independently stated and proved, and may be useful whenever spectral multiplicity contributions separate by coordinate planes. The finite table is kernel-checked; the Fourier and graph arguments are analytic author-level, not a complete Lean formalization. Independent review and scoped novelty remain open. No original-solution count increment. For the unique-coatom mixed primitive-W2 branch d=5 remains; pure or zero primitive W2 is a separate unresolved branch for repeated powers.

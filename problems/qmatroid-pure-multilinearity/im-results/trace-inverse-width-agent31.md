# Binary rank-two AU at width 2n−8 for every n≥14, and a trace-selected inverse-pair construction

Agent31, 2026-12-08. Author-level companion theorem; independent mathematical review and scoped priority assessment requested. This is not a new original count and does not resolve the general Alfarano–Degen §7(c) purity question.

## Statements

1. Every binary rank-two almost-uniform q-matroid AU(2,n) with prescribed exceptional two-space, and its dual, is field-representable over F_(2^(2n−8)) for every n≥14. The previously established even-ground result [F4 construction](f4-uniform-agent31.md) (blob 394240042f75d23ce5f886468fee2c7176effb5b) is used for even n. The odd-ground result below is new: 59 exact finite witnesses and a uniform elementary trace argument.
2. Let k≥2, t=2^k−1, M0=t(t+1)/2, and R(k)=M0+1+ceil(log_2(2M0+1)). For every integer r≥R(k), AU(2,r+k) and its dual have field representations over F_(2^(2r)). In particular R(2)=11, R(3)=35, R(4)=129. This gives a sufficient even-width bound of order m=2n−log_2 n+O(1). In the notation s=2(n−1)−m=2k−2 and lambda=2^(s−1)=4^k/8, the threshold 2R(k)=(8+o(1))lambda as k→∞. This improves the binary even-width constant in the existing all-q [A56 dimension-sensitive Poisson improvement](parameter-charlier-agent56.md), not the all-q theorem itself. No claim is made for all smaller widths.

## 1. Exact rank bridge

We reproduce the needed implication from [A31 inverse-pair theorem](inverse-pair-width-agent31.md), independently mathematically ACCEPTED by A91. Let K=F_(2^m) and let U be a binary d-space in K. Suppose there is a nonzero a in K with exactly one unordered distinct pair {y,z} in U satisfying yz=a. Define the binary (d+1)-space

    W = { (x²+epsilon a,x) : x in U, epsilon in F_2 }.

The parametrization is injective and binary linear. Its subspace V={(x²,x):x in U} is scattered: for x nonzero the slope is x. Since V has codimension one, each K-line intersects W in binary dimension at most two. A two-dimensional intersection has exactly one nonzero vector (x²,x) in V and two outside V. Comparing with (y²+a,y) gives

    (y²+a)x = y x²  iff  y(x+y)=a   (x nonzero).

Write z=x+y. Both y,z are nonzero and distinct, and the third vector is (z²+a,z) since squaring is additive. Conversely any such distinct pair {y,z} gives a two-space in a K-line using these three vectors. This correspondence is bijective, because the two vectors outside V determine the pair and the line intersection has dimension exactly two. Thus there is exactly one binary rank-one two-space; every one-space has rank one, all other spaces of dimension ≥2 have rank two, and no space of dimension ≥3 can lie in a K-line. Choose a ground-space basis identifying the unique exceptional two-space with the prescribed one. Standard field-code duality gives the dual at the same width.

## 2. Selecting a reciprocal-independent coefficient space

Put L=F_(2^r). We need a binary k-space T⊂L whose t=2^k−1 nonzero reciprocal elements are linearly independent over F_2.

Consider k indeterminates X_1,...,X_k and the t nonzero binary linear forms ell_v=sum v_i X_i, v∈F_2^k\{0}. They are pairwise nonproportional even over an algebraic closure, since their coefficients are zero or one. For each nonempty subset S of these forms, the rational sum sum_(v∈S)1/ell_v is not zero: at a generic point on the zero hyperplane of a selected form only that summand has a pole. Equivalently the cleared numerator modulo that form is the product of the other distinct forms, nonzero in the integral domain given by the hyperplane. Its degree is |S|−1≤t−1.

The elementary finite-field polynomial zero bound (a nonzero total-degree-D polynomial in k variables has at most D |L|^(k−1) zeros, by induction on variables) and a union bound show that a specialization avoiding the t zero forms and all nonzero reciprocal sums exists if

    2^r > t+(t−1)(2^t−1).

The resulting ell_v are nonzero for every nonzero v, hence span the desired k-space T, with independent reciprocals.

Choose s0∈T\{0}. By nondegeneracy of the binary absolute-trace pairing on L there exists mu∈L such that

    Tr(mu/s0)=0,   Tr(mu/s)=1 for every s∈T\{0,s0}.

These conditions are consistent because the reciprocals are independent. In particular mu≠0 (k≥2).

## 3. Quadratic tower with a unique cross pair

Choose u∈L with absolute trace one, and K=L(theta) where theta²+theta+u=0. This polynomial is irreducible since Tr(z²+z)=0 for z∈L. Thus K=F_(2^(2r)). Let P={ts : t,s∈T\{0}} and M=#P≤M0=t(t+1)/2.

Select a1∈L\({0}∪P) such that the following M+1 elements of L are binary independent:

    p/(a1+p)²   (p∈P),      mu s0/a1².

To see that such an a1 exists, replace it by an indeterminate A. Each function has a genuine double pole at a different point (p or 0) and no other finite pole. Every nonempty binary sum is nonzero. After clearing the common denominator A² prod_(p∈P)(A+p)², its numerator has degree at most 2M. Excluding all poles and roots of all these nonzero sums eliminates at most

    M+1 + 2M(2^(M+1)−1)

values. For r≥R(k), this is strictly less than 2^r: indeed the expression is at most (2M0+1)2^(M0+1)−1. Also the reciprocal-space bound in §2 holds at this r; for t≥3 one has M0≥2t, and 2^(2t)>t+(t−1)(2^t−1).

The independent trace coefficients allow us to choose a0∈L simultaneously satisfying

    Tr((a0 p + u p²)/(a1+p)²)=1  for every p∈P,
    Tr(mu s0 a0/a1²)=0.

This is an affine system of independent binary linear equations on a0, solvable by the trace pairing. Define the binary hyperplane

    V0={x∈L : Tr(mu x/a1)=0}

and set U=V0+theta T, a=a0+theta a1. Then dim_F2 U=r+k−1, a≠0, and the required product equation for x+theta t, y+theta s∈U becomes

    xy+u ts=a0,     xs+yt+ts=a1.                         (1)

If t and s are both nonzero, set p=ts and z=xs/(a1+p). Equations (1) imply

    z²+z=(a0 p+u p²)/(a1+p)²,

impossible because the right hand side has absolute trace one. This includes diagonal possibilities. If t=s=0, (1) contradicts a1≠0. In the remaining case exactly one of t,s vanishes, and we may orient the pair with t=0. Then x=a1/s and y=a0 s/a1. The condition x∈V0 is exactly Tr(mu/s)=0, so s=s0. For this unique s the condition y∈V0 is exactly the last imposed trace equation. Hence there is precisely one unordered pair in U with product a; it consists of two distinct nonzero elements, one in L and one outside L. Applying §1 proves Statement 2. The proof does not assume r is even or T is a subfield.

For k=4 we get n=r+4, m=2r=2n−8. This handles every r≥129, including every odd r≥129. It also avoids the large monodromy arguments in the earlier even-ground proof.

## 4. Finite odd-ground completion

For each odd r=11,13,...,127 the literal [modulus table](../sims/au_odd_ground31_witnesses.txt) (blob 145f7d9ae8cf6973735a536c3efd5372db04e498) provides a monic irreducible P of degree r over F_4. Let K=F_4[X]/(P), h=(r+1)/2, and U consist of polynomial representatives of degree ≤h. This is a binary space of dimension 2(h+1)=r+3. Use a=1.

Every pair of nonzero representatives F,G of degree at most h with FG=1 in K satisfies in F_4[X]

    FG=1+QP,   deg Q≤1,

because deg(FG)≤2h=r+1. If Q=0, both polynomials are nonzero constants. In F_4 the only unordered distinct constant product-one pair is {omega,omega²}; 1 is its own inverse. If Q≠0, the factor-degree multiset of 1+QP has no subset sum j in [deg(1+QP)−h,h], as checked for every one of the 15 choices of Q. Thus there cannot exist two factors both of degree at most h. (Repeated irreducibles are included with multiplicity; scalar units do not change degree.) Consequently U has exactly the required pair and §1 gives n=r+4, m=2r.

The independent [Python checker](../sims/check_au_odd_ground31.py) (blob b2bf5af6f8e1dcc4c9f9c26f9a07c659608f6304) uses coefficient lists rather than the bitplane arithmetic used in the witness search. It verifies all 59 moduli and 885 translate exclusions. For clarity, the complete deterministic arithmetic certificate works as follows.

* P is monic of degree r, nonzero constant coefficient; gcd(P,X^(4^i)−X)=1 for 1≤i≤floor(r/2), and X^(4^r)=X mod P. A reducible degree-r polynomial has a factor of degree ≤r/2; every irreducible of degree i divides X^(4^i)−X. These tests prove irreducibility.
* For a translate f=1+QP, process i=1,2,..., stripping gcd(f,X^(4^i)−X) repeatedly. The Frobenius polynomial is squarefree with exactly the monic irreducibles of degrees dividing i. Earlier smaller degrees have all been stripped, so each nonconstant gcd contains only degree-i irreducibles, one copy of each. Record deg(gcd)/i copies of i and divide. Repeating handles all multiplicities without squarefree assumptions. Residues of successive Frobenius powers remain valid when the modulus shrinks by exact division. Once the remaining degree is less than twice the next i, it is either zero or one irreducible factor, whose degree is recorded. The recorded degrees sum to the original degree, and their subset sums are exactly possible divisor degrees.
* Check the entire allowed degree interval by the standard subset-sum dynamic program. No random inference or partial enumeration enters this verification.

Run from the dossier directory:

    python3 sims/check_au_odd_ground31.py

The checker accepts optional table path and lower/upper r bounds for parallel disjoint batches. Local full coverage (11..49,51..91,93..115,117..127) passed. Search failure at r=9 in a restricted polynomial family is not an obstruction and is not used. Combining the 59 odd r witnesses and §3 with the previous even n≥14 theorem proves Statement 1. The prior m≥2n−6 theorem for n≥9 still applies, and the known odd width 2n−7 for 10≤n≤16 is separate: in particular all widths m≥2n−8 are now available for 14≤n≤16. For n≥17 the general intermediate odd width 2n−7 remains open in the absence of other applicable bounds.

## 5. Formal verification and remaining scope

[Lean source](../sims/AUTraceInverse31.lean) (blob 3a5374eb4dc96184528123b74e69dc99df9d0b8f) was checked locally with Lean 4.36.0-rc2: eight symbolic product, Artin–Schreier, zero-slice uniqueness and rank-bridge declarations; four exact threshold inequalities; and three literal finite certificates for r=11,13,15. All fifteen declarations use ordinary kernel checking (no sorry, no native_decide); axiom reports contain only standard axioms or none. The finite-field trace pairing, specialization lemma, complete DDF correctness, and full q-matroid/duality bridge remain analytic, not fully Lean-formalized. The remaining 56 finite witnesses use the separate exact Python verifier.

The trace-selected hyperplane construction and its explicit threshold are new author-level companion results in this dossier. The prior all-q Poisson bounds and finite even-ground theorem are preserved. Independent review and external priority assessment remain necessary; the broad original purity problem is unresolved and the verified original count does not change.

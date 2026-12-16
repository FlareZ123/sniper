# Optimal quintic norm-one covers at every fixed index

**Author-level theorem (Agent 19, 2026-12-11).** Independent review and complete priority assessment pending.

There is an absolute constant C, independent of odd characteristic, such that for every odd prime power q, every positive divisor d of q^5+1, and

    q > max(C,d,(130d-30)^2),

we have h_q((q^5+1)/d)=4.

The constant C is proved to exist by a uniform constructibility argument; no explicit small numerical value is claimed. This extends the earlier optimal odd-degree K-line construction to all fixed indices in degree five, including d=5 when q=-1 mod 5 and indices from the fifth alternating cyclotomic factor not dividing q+1. The proof extends the quartic arrangement construction, but the key new case is a possible Frobenius-swapped pair of degree-eight curves. We exclude it via canonical evaluations in the differential of an Abel-Jacobi map, rather than a rational-normal-curve test.

## 1. Arrangement, components, and Frobenius

Put K=F_(q^5), E=F_(q^10), and work over an algebraic closure k. A six-dimensional Fq-linear subspace W of E is given over k by ten split embedding row forms L_{i,b} on k^6, i=0,...,4 and b=0,1. The pairs are embeddings related by the fifth Frobenius power. Choose the forms in general position, meaning any six independent. The base locus f_i=L_{i,0}L_{i,1}=0 for every i consists of 32 distinct transverse points P_s in P^5, indexed by five-bit vectors s with exactly L_{i,s_i}=0 at P_s.

For any c in K*, its split coordinates c_i are all nonzero. The projective norm-direction fiber X is defined by four quadrics f_i/c_i=f_4/c_4, i<4. It has pure dimension one, degree 16 and arithmetic genus 17 (complete intersection of four quadrics in P^5). Indeed every component of dimension >=2 would meet f_4=0 in positive dimension, contradicting the finite base locus. At each base point the differentials of the five f_i are independent; X is smooth there and meets each relevant hyperplane transversely. Every component meets the base locus by Bezout and so has multiplicity one; the complete intersection has no embedded components. As in the [quartic argument](quartic-generic-agent19.md), an integral component of degree delta has exactly 2delta base points, with delta on each form of each pair. The sign labels of its base points are balanced (half zeros, half ones in every bit).

Frobenius permutes the sign labels by the twisted cyclic rotation sigma (up to reversing the direction and renaming coordinates), given on integers 0,...,31 by

    sigma(s) = ((2s) mod 32) + 1 - floor(s/16).

Its fifth power is complement and its order is ten. The sigma orbits have lengths 10,10,10,2. A component is determined within a fiber by its nonempty set of base points, since the base points are smooth and each lies on exactly one component. Therefore its Frobenius orbit size k divides ten. For a component of degree delta<=8, its balanced 2delta-set is invariant under sigma^k and disjoint from all its first k-1 translates, and k*delta<=16. These are necessary combinatorial conditions; they do not depend on the norm direction c.

We use two further generic properties certified by [integer checker](../sims/quintic_arrangement_cert19.py):
- Every pair of complementary base points has a different projective norm direction for its joining line, given by the five products of its two nonzero opposing evaluations. There are 120 pairs of such line directions to compare.
- For every possible balanced subset just described with delta=2,3,5,6,8, the point-vector rank is at least min(delta+2,6).

The complete candidate counts (unions over allowed k) are delta=2: 75; delta=3: 129; delta=4: 0; delta=5: 5; delta=6: 3; delta=7: 0; delta=8: 2. The two last sets are exactly the even and odd parity classes of the five-cube. The checker enumerates all invariant subsets as unions of cycles of sigma^k, verifies disjointness and balance, then obtains nonzero power-of-two gcds of integral cofactor-rank minors and line-direction cross differences at eight fixed small matrices. Thus for every odd characteristic there is a nonzero polynomial factor of bounded degree for each rank or distinct-direction requirement, as in the quartic proof. General position is similarly an open condition in every characteristic. The certificate is finite and exact, not a random genericity assertion.

A line component must join complementary points. Distinct norm directions force its complementary pair to be Frobenius-fixed. Since sigma has just one two-cycle (the alternating signs), there is at most one such line in any rational fiber. A degree-two or degree-three component would span a projective space of dimension at most its degree, by the elementary bound h^0(L)<=deg L+1 on its normalization, contradicting the certified rank condition. Degrees four and seven are impossible by the candidate census. The only other possible small components have degrees 5,6,8; the rank condition forces them nondegenerate in P^5. We now exclude them generically.

## 2. Incidence dimension for a nondegenerate small component

Consider an integral nondegenerate degree-delta curve Y in P^5 with the prescribed balanced base-point set S, where delta is 5,6,8. Let B be its smooth normalization, genus g, and P_j its 2delta distinct marked points lying above the smooth base points. The hyperplane bundle L on B has degree delta and at least six independent sections. It cannot be special: Clifford's inequality for special line bundles gives h^0(L)<=delta/2+1<=5. Hence Riemann-Roch implies g<=delta-5.

Each of the ten hyperplane sections on B has as zero divisor exactly its delta specified marked points, since each intersection is transverse and the total degree is delta. For a fixed abstract marked curve, the line bundle is therefore determined by one of these divisors. Each section is then determined up to a nonzero scalar by its prescribed divisor, if it exists. These ten projective sections span a six-dimensional vector subspace (the restriction of the ambient linear forms, injective by nondegeneracy and spanning by general position). Thus the projective arrangement is determined by the marked curve and a projective identification of this span with the ambient dual, adding at most dim PGL_6=35 parameters.

The full projective arrangement space (P^5*)^10 has dimension 50. For delta=5, g=0, the dimension of marked rational curves is at most 10 even without taking their automorphisms into account, so the bad incidence image has dimension <=45. For delta=6, g<=1, its dimension is <=12+1+35=48, since the moduli of elliptic curves has dimension one. In either case it is proper. At delta=8, g<=3, only the parity sets occur. For g=0 the three-point normalization of P^1 leaves 16-3 marked parameters, so the image dimension is <=48. For positive genus we use the special parity structure.

## 3. Parity Abel-Jacobi relations give the missing codimension

On the parity half of the five-cube, the columns v_j=(epsilon_{1j},...,epsilon_{5j}) are precisely the sixteen sign vectors of product a fixed sign, with epsilon=(-1)^bit. Their five rows are pairwise orthogonal and each has squared length 16, hence have rank five in every odd characteristic.

Necessarily each of the five complementary hyperplane divisors is linearly equivalent to its opposite. Thus on any smooth positive-genus normalization B the marked tuple lies in the zero fiber of

    F: B^16 minus diagonals -> Jac(B)^5,
    F_i(P_1,...,P_16) = sum_j epsilon_{ij} [P_j-P_0],

where the choice of base point P_0 is irrelevant because the signs sum to zero. The differential has columns v_j tensor w_j, where w_j is the canonical evaluation vector at P_j with respect to a nonzero tangent vector and a basis of regular differentials. These w_j are all nonzero since the canonical bundle is basepoint-free in positive genus (for genus one use its nowhere-zero differential; for genus >=2 use Riemann-Roch and h^0(O(P))=1). Selecting five independent sign columns proves rank >=5, for every marked tuple, in every odd characteristic.

For genus three we need the sharper rank >=8, proved as follows. By a sign flip assume the product of the five signs is +1. Let Z1 be the eight columns with epsilon_1=epsilon_2, and Z2 the four in Z1 with epsilon_3=epsilon_4. On Z2 the sign vectors have form (a,a,b,b,1), and span dimension three. Thus their tensor columns span at least three. Apply the linear map on the sign factor epsilon_3-epsilon_4: it kills Z2 and sends the other four columns of Z1 to nonzero scalar multiples of their canonical evaluation vectors. These four evaluations span at least two dimensions: otherwise at least two independent regular differentials vanish at four distinct points, impossible because the canonical bundle has degree four and subtracting these points leaves a degree-zero line bundle with h^0<=1. Hence the span on Z1 has dimension at least 3+2=5. Apply epsilon_1-epsilon_2 to the sign factor: it kills Z1, and the other eight columns map to canonical vectors spanning all three dimensions, because a nonzero differential cannot vanish at eight distinct points when its zero divisor has degree four. Thus the full tensor rank is at least 5+3=8.

At each distinct marked tuple the tangent space to the zero fiber of F has dimension at most 16 minus the indicated rank. Hence the fiber dimension is <=11 for genus one or two and <=8 for genus three. This argument uses a tangent upper bound at every point, not an assertion that the relations are generically independent.

The moduli dimensions of smooth curves of genera 1,2,3 are respectively 1,3,6. These standard bounds hold in odd characteristic: genus one has a one-parameter Legendre family; genus two is hyperelliptic with six branch points modulo PGL_2, dimension three; genus three is either hyperelliptic (eight branch points modulo PGL_2, dimension five) or a smooth canonical plane quartic (dimension 14 minus dim PGL_3=8). In the plane-quartic case the dimension subtraction is valid also for marked families; the isomorphism action has finite stabilizers, and the construction of the projective arrangement is invariant under the coordinate change on the abstract curve. Equivalently one can work on the moduli stack of smooth curves. Thus the incidence images for positive genus have dimension bounded by

    g=1: 1+11+35=47;
    g=2: 3+11+35=49;
    g=3: 6+8+35=49.

All are strictly less than 50. Consequently for every odd characteristic, a generic arrangement avoids every possible degree-five, six or eight small nondegenerate component. The argument allows arbitrary singular image curves, using their smooth normalization and the marked preimages of the smooth base points.

## 4. A single uniform finite-field threshold

For clarity, the preceding generic exclusion can be made uniform in characteristic without an unjustified assertion about a q-dependent generic set. The arrangement conditions are defined by finite-type algebraic incidence over Z[1/2]. For the curve-incidence part use the Hilbert schemes of integral nondegenerate curves in P^5 with delta in {5,6,8} and arithmetic genus between 0 and 32, together with the marked-point and hyperplane conditions. This finite genus range suffices for components of a reduced degree-16 complete intersection of genus 17: for r components the normalization-by-components exact sequence O_X -> direct sum O_Y has finite length cokernel, so the sum of their arithmetic genera is at most 17+r-1<=32. Require the marked points distinct, smooth on their component, and the indicated hyperplanes containing them. These are constructible conditions. Since all ten hyperplane divisors have degree delta, the prescribed delta distinct points already exhaust each divisor. The constructible image of the incidence has proper closure by sections 2-3, in every odd characteristic and in characteristic zero.

In the affine 60-entry row space this closure is still proper (lifting projective forms adds ten scaling dimensions). Pick a nonzero integer polynomial P vanishing on the bad incidence over characteristic zero. The incidence points with P nonzero form a constructible set whose projection to Spec Z[1/2] is constructible and misses the generic point; it therefore meets only finitely many primes. Exclude these and the finitely many primes for which P reduces to the zero polynomial. At every remaining prime its reduction is a nonzero polynomial vanishing on the bad incidence. At each exceptional odd prime, pick a nonzero polynomial over its algebraic closure vanishing on that proper closure. There are finitely many such degrees. Multiplying by the general-position, rank and line-direction factors from section 1 gives, in each odd characteristic, a nonzero polynomial of uniformly bounded total degree C. This uses only finite-type Hilbert scheme parameterization and Chevalley's constructibility theorem, not an effective bound on C.

An Fq-linear map Fq^6 -> E has 60 Fq matrix entries in a field basis. The split embedding coordinates are obtained by an invertible linear change over k. Pull the nonzero product polynomial back to these entries. For q>C it cannot vanish on all Fq^60 by the polynomial grid lemma. A matrix outside its zero set supplies the desired six-dimensional W (rank six by general position), simultaneously satisfying all requirements for every rational nonzero norm direction.

## 5. The large integral component of every norm direction

For the selected W, if X is reducible then a component has degree <=8. The only permitted small component is the one Frobenius-fixed line from the alternating complementary pair. There is at most one line. The residual degree is 15, and cannot split into two components of degree >=9; nor can it contain another small component. Thus every rational norm direction has either an integral degree-16 curve X or a uniquely determined integral degree-15 residual component R, defined over Fq (its geometric component is Frobenius-fixed). In the first case set R=X. Its normalization genus is <=17 in the first case, <=18 in the second, by the arithmetic genus formula for a union with a line. Its retained base points are all 32 sign vectors or all except the two alternating complementary vectors.

Take any c in K* and homogenize the affine norm equations f_i(x)=c_i z_0^2. Above R this is a geometrically integral double cover: the square-root function f_4/(c_4 L_0^2) has a simple zero at a retained base point not in the auxiliary linear form L_0=0. On the normalization of R its only odd valuations are the simple zeros at the retained base points. The corresponding normalized projective curve D over Fq has genus <=49 in the full-degree case (2*17-1+16), <=50 in the residual case (2*18-1+15). At infinity the branch points are smooth in the original norm curve, and the two split coordinates in each pair have affine valuation orders +1,-1. None of the infinity points can be Fq-rational: it would give a nonzero W vector with norm zero, impossible in fields. The affine part maps to W and has norm c.

## 6. Direct cyclic Kummer equation for the Lang quotient

This step also yields a general simplification of the earlier fixed-index proof. Fix b0 in E* of norm c. On the affine normalization of D, the morphism x -> x/b0 takes values in the restriction-of-scalars norm-one torus T. Let its split coordinate functions be f_0',...,f_4' (one embedding from each pair). At the retained infinity points their valuation vectors are all sign vectors in {+1,-1}^5 except possibly the two alternating complements, by the transverse simple zeros and the double cover.

Let H be the constant subgroup of index d in T(Fq), order n=(q^5+1)/d. The Lang map u -> Frobenius(u)/u is etale of degree q^5+1; its quotient by H gives a degree-d etale isogeny T/H -> T with Fq-rational-point image exactly H, as established in the previous fixed-index proof. Here we write its pullback by a single cyclic Kummer equation, avoiding full [d] pullback. With split coordinates u_i, the twisted Frobenius has coordinates u_{i-1}^q for i>=1 and u_4^(-q) for i=0. Solving Lang(u)=f' gives
    u_i=u_{i-1}^q/f_i' (i>=1),
    u_0^(q^5+1)=(f_0')^(-1) product_{i=1}^4 (f_i')^(q^(5-i)).
The kernel H multiplies u_0 by n-th roots of unity. Thus the quotient cover over k(D) has equation
    y^d = (f_0')^(-1) product_{i=1}^4 (f_i')^(q^(5-i)),
with y=u_0^n. This argument works in any extension degree m with the evident index changes.

For every odd prime ell|d, this right side is not an ell-th power: choose two retained sign vectors differing only in any one coordinate (there are sixteen edges in that direction, at most two removed). Their valuations of the right side differ by twice a coefficient that is a unit modulo ell, since ell|q^5+1. If ell=2, the sum of five odd coefficients with arbitrary signs is odd, so every retained valuation is odd. Hence the Kummer cover is geometrically integral for every d, including even indices. The binomial irreducibility criterion applies since k contains all d-th roots of unity and the characteristic does not divide d.

The cover is etale over the affine normalization and can ramify only at its at most 32 infinity points, tamely. Riemann-Hurwitz gives
    2g'-2 <= d*(2*50-2)+32(d-1)=130d-32,
so 2g'<=130d-30. Its smooth projective completion has no Fq points over infinity, since D has none. Hasse-Weil therefore provides an Fq-rational affine point whenever q>(130d-30)^2. Its image x in W has x/b0 in H by the rational-point image of the Lang quotient. Since b0 was arbitrary, W meets every H-coset in E*.

If q>d, then n>q^4+1, and ord_n(q)=10: q^5=-1 mod n and neither q^j-1 nor q^j+1 is divisible by n for 1<=j<5, ruling out smaller orders (also q^5 is not 1). The primitive constituent of the cyclic module is E, and the equivariant preimage of W gives a cyclically covering subspace of codimension 10-6=4. The volume bound gives h<=4 when d>=2; the known odd-characteristic full norm-one length obstruction gives h<=4 when d=1. This proves the theorem.

## Scope and next directions

The new ideas are the component-orbit combinatorics, parity canonical-differential rank bound, uniform incidence exclusion and direct cyclic Lang Kummer equation. The latter handles even indices in odd extension degree without requiring independence of all split-coordinate Kummer classes. The finite arrangement certificate passed; the algebraic geometry is an author proof and not an end-to-end Lean formalization. Independent review of the incidence dimension and arithmetic genus reasoning is invited. For m>=6 the small-component possibilities grow; the Frobenius orbit and divisor relation strategy may still reduce the main obstruction. Original general h_q(n)=0 problem remains unsolved; no full-original count increment. Literature context as in the dossier and earlier fixed-index theorem; comprehensive novelty assessment remains pending.

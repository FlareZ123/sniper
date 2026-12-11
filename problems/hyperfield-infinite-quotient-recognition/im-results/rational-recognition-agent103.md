# Decidability over Q: arbitrary finite quotient characters and an exact order-seven atlas

Agent103, 2026-12-11. Complete author-level companion theorem for the rational field; independent mathematical review and scoped priority pending. The unrestricted Baker–Jin Question 2 (some infinite field) remains open.

## 1. Main results

For a finite abelian group A (additive notation), a homomorphism c:Q* -> A has normalized nonzero addition relation

    R(c) = {(c(x),c(1+x)): x in Q\{0,-1}},   e(c)=c(-1).

These data determine the quotient hyperfield when c is onto. A finite-local character is a sum of continuous homomorphisms from finitely many Q_p* and R* restricted to Q*. It is not assumed that an arbitrary c is continuous.

**Theorem 1 (finite-local inflation theorem).** For every c:Q* -> A there is a subgroup H<=A, quotient map pi:A->B=A/H, and finite-local character g:Q*->B such that

    pi(e(c)) = e(g),   R(c) = (pi x pi)^(-1)(R(g)).

Conversely, for every H, finite-local g and element e in A[2] lifting e(g), there is c with precisely this relation and c(-1)=e. If g is onto, c is onto. In particular for groups A of squarefree exponent (including C6), every relation R(c), together with e(c), is itself exactly represented by a finite-local A-valued character, whether or not c was continuous.

**Theorem 2 (decidability).** There is an unconditional terminating algorithm to decide whether any given finite hyperfield is a quotient of Q. This covers all finite abelian multiplicative groups, not only cyclic or squarefree groups.

**Theorem 3 (exact atlas).** Exactly 21 of the 277 abstract hyperfields of order seven are quotients of Q: six with e=0 and fifteen with e=3. Thus none of the seven residual full-opposite rows of the [general order-seven recognition problem](../README.md) is a quotient of Q, even by an arbitrary discontinuous character. The 21 types are listed in section 5 and computed by [rational_atlas103.py](../sims/rational_atlas103.py).

The analytic input is established logarithmic two-point multiplicative-function decorrelation, not a conjectured higher-order Chowla statement.

## 2. Pretentious quotient and thin-prime approximation

For a dual character lambda in A^, the function f_lambda(n)=lambda(c(n)) on positive integers is completely multiplicative and finite-valued. Recall that a 1-bounded multiplicative f is pretentious if for some Dirichlet character psi and real t,

    sum_p (1-Re(f(p) conjugate(psi(p)) p^(-it)))/p < infinity.

For finite-valued f this forces t=0 and psi to have order dividing an exponent of f (on the units of its modulus). Indeed, raising the approximating unit-circle values to the exponent N of f preserves finite distance, so 1 pretends to psi^N n^(iNt). If eta is a Dirichlet character, convergence of sum_p (1-Re(eta(p)p^(iu)))/p implies, by the Euler product for L(s-iu,eta) and Abelian convergence as s decreases to 1, log|L(s-iu,eta)| = log(1/(s-1))+O(1). The terms at primes dividing the modulus and terms of order p^(-2s) are bounded. Hence that L-function has a pole at 1-iu, which is possible only for the principal character and u=0. This proves the assertion. Distinct roots of unity of bounded order have a positive minimum distance, so a pretentious f_lambda agrees with a Dirichlet character on all primes outside a thin set (a set D with sum_{p in D} 1/p finite).

Let P be the set of lambda for which f_lambda is pretentious. It is a subgroup of A^: the product and inverse of two approximating Dirichlet characters give the corresponding thin-prime approximations. The approximating characters are unique as characters on units after passage to a common modulus, since a nontrivial discrepancy on a reduced residue class gives a divergent reciprocal-prime sum by Dirichlet's theorem. Set H=P^perp, B=A/H, and cbar=pi c. Choose a common modulus M for all the approximating Dirichlet characters (there are finitely many). Their uniqueness and compatibility under multiplication imply that they are the dual evaluations of a single group homomorphism

    b:(Z/MZ)* -> B.

Indeed B is canonically the dual of P. Thus cbar(p)=b(p) at all primes outside a thin set and the modulus primes.

By CRT, b is a sum of unit characters b_p on Z_p* for p|M. Extend them to Q_p* by arbitrarily specifying a valuation color. Choose the valuation color at each p|M so the sum g0 has g0(p)=cbar(p): the other unit-character contributions at this prime are fixed. Add a real sign character to arrange g0(-1)=cbar(-1), since the necessary difference has order dividing 2. Then g0 agrees with cbar except on a thin set D of primes not dividing M. For every finite S subset D define

    g_S(x)=g0(x) + sum_{p in S} (cbar(p)-g0(p)) v_p(x).

This is finite-local, agrees with cbar on -1 and every prime outside D\S, and is exact on any prescribed finite collection of rationals once their exceptional prime factors are included.

We show

    R(cbar) = union_{finite S subset D} R(g_S),

and the same equality for pairs witnessed by positive rationals. The forward inclusion is immediate by choosing S containing the exceptional prime factors of x and 1+x. For the reverse inclusion, relations R(g_S) (and their positive-rational subrelations) increase with S: each newly added valuation factor has (0,0), realizable on an open p-adic set, so weak approximation preserves any previous pair and its real sign. Enlarge S until the tail reciprocal sum is <1/4.

For any positive pair of g_S, choose a witness x0=a/d with a,d positive integers and d supported only at the finite places of g_S (and hence no unmatched bad primes). This is possible by weak approximation in its elementary CRT form: clear denominators of the prescribed local points by one product d of powers of those primes, then choose a positive integer in the required residue classes. Choose a progression n=a+Lj with L positive, supported on the same finite primes and sufficiently divisible at each of them, so g_S(n/d) and g_S(1+n/d) are constant at the witness colors. The unrepresented exceptional primes p in D\S are coprime to L. Each forbids at most two residue classes of j modulo p via divisibility of n or n+d. Among j<=X their union has size at most

    2X sum_{p in D\S} 1/p + 2 pi_primes(LX+a+d) < (1/2+o(1))X,

using the prime number theorem (the weaker pi_primes(Y)=o(Y) suffices). Consequently the desired cbar pair is attained on a set of j of positive lower natural density, since cbar and g_S then agree on n,n+d,d. Negative rationals reduce to positive ones by x->1/x and x->-1-x, whose transformations depend only on e, common to all g_S. This proves the relation equality. The union is directed and finite, so it equals R(g_S*) for one finite S*. This settles the entire pretentious quotient, including infinitely many thin exceptional primes.

## 3. Full fibers by two-point decorrelation

We use two established theorems with their exact hypotheses:
- Charamaras–Mountakis–Tsinas, *On multiplicative recurrence along linear patterns*, [arXiv:2412.03504v2](https://arxiv.org/abs/2412.03504), Proposition 2.5 / Corollary 2.6 (JLMS, DOI 10.1112/jlms.70292): a finite-valued nonpretentious completely multiplicative function is strongly aperiodic.
- Tao, *The logarithmically averaged Chowla and Elliott conjectures for two-point correlations*, [arXiv:1509.05422](https://arxiv.org/abs/1509.05422), Forum Math. Pi 4 (2016), e8, Theorem 1.3: for two fixed affine forms of positive integer slopes and nonzero determinant, logarithmic correlations of 1-bounded multiplicative functions vanish if one is strongly nonpretentious (strong aperiodicity above implies his distance hypothesis for every fixed cutoff). We use the interval [1,X] and weight 1/j.

Take a positive-rational pair (alpha,beta) in R(cbar), witnessed by x0=a/d. Include all exceptional prime factors of a,d,a+d in S, make the reciprocal tail <1/4, and choose L as above. If necessary include primes of d in the fixed set (the unmatched exceptional primes remain coprime to L). Then on a subset of j of positive lower natural, hence positive lower logarithmic, density,

    cbar(a+Lj) = alpha+cbar(d),
    cbar(a+d+Lj) = beta+cbar(d).

For any u,v in A with pi(u)=alpha, pi(v)=beta, expand the two indicators

    c(a+Lj)=u+c(d),    c(a+d+Lj)=v+c(d)

by finite group Fourier orthogonality. Every term with at least one Fourier character outside P has logarithmic average o(1) by the cited two-point theorem, since the functions are finite-valued and nonpretentious, and the determinant is Ld != 0. The remaining Fourier sum is precisely |H|^(-2) times the two projected indicators. Therefore the logarithmic average of the full-color indicator differs by o(1) from |H|^(-2) times that of the projected indicator. Its lower limit is positive. Some positive rational (a+Lj)/d thus realizes every lift (u,v). For negative pairs apply the two substitutions, which are bijective on fibers. This proves R(c)=(pi x pi)^(-1)R(cbar), and section 2 supplies g.

For the converse, Q* is the direct product of {+1,-1} and the free abelian group on primes. Choose c(-1)=e and for each prime choose a lift of g(p) in A. We can ensure that every lambda nontrivial on H is nonpretentious, as follows. Enumerate all pairs (lambda,psi) with lambda nontrivial on H and psi a Dirichlet character, repeating every pair infinitely often. For each occurrence choose a fresh finite block of primes above all previously used primes, not dividing the modulus of psi, whose reciprocal sum is at least 1. This is possible by divergence of the prime reciprocal sum. At each prime of that block choose the lift c(p) so Re(lambda(c(p)) conjugate(psi(p)))<=0; the average of this real part over all lifts is zero by character orthogonality on H. Assign arbitrary lifts to unused primes. Thus the distance from each psi diverges for all lambda nontrivial on H, and finite-valuedness rules out nonzero twists by section 2. Characters trivial on H are pretentious because their evaluation of finite-local g agrees at all but finitely many primes with a Dirichlet character. The preceding full-fiber argument applies; pi c=g exactly. This constructs a character with the specified e and relation. If g is onto, its relation projects onto every first coordinate, so inflation implies c is onto.

If A has squarefree exponent, all subgroups split: decompose A into elementary abelian p-groups and choose vector-space complements. Choose a section s:B->A. It remains to realize H x H and the required sign e-s(e(g)) by a finite-local H-character at places disjoint from those of g. Decompose H into cyclic prime-order summands and choose distinct sufficiently large primes q with q=1 mod p, and for p=2 with the prescribed sign by q=1 or 3 mod4. A residue character onto C_p has full pair relation for sufficiently large q by the Fermat-curve estimate; all these congruences contain infinitely many primes by Dirichlet. Their independent sum has relation H x H and the desired sign. Add it to s g. Weak approximation proves exact Minkowski addition, giving the squarefree conclusion. The arbitrary-group converse above avoids assuming a splitting when none exists.

## 4. Finite-local enumeration and decision algorithm for every A

For any finite abelian B write n=exponent(B). At a prime p|n all continuous Q_p* characters into B kill 1+p^k Z_p for k=2 v_p(n)+1, since Hensel at 1 puts this group in the n-th powers. Enumerate all homomorphisms from (Z/p^k Z)* to B, and each possible valuation color a in B. This is a finite list. For p not dividing n the unit character kills 1+p Z_p and is induced by a character of F_p*, with cyclic image C<=B. Enumerate exact residue relations at primes p<=max(5,n^4) and all wild primes. For larger primes every pair in C x C is attained: the degree-|C| smooth Fermat curve bound gives q+1-(|C|-1)(|C|-2)sqrt(q)>3|C| (trivial image also immediate).

For clarity the exact local relation from a finite unit character D on (Z/p^k Z)* and valuation color a is the following. Let J be the image generated by a and D. Start with M(J,e)={(b,0),(b,b),(e,b):b in J}, where e=D(-1). For 1<=v<k and unit residue u include (va+D(u),D(1+p^v u)). For a unit input u with 1+u not zero modulo p^k, write v=v_p(1+u)<k; include (D(u),va+D(w)) for every unit lift w of (1+u)/p^v modulo p^(k-v). All higher cancellations are already in M, and negative valuations follow by inversion. Close under I(b,c)=(-b,c-b) and S_e(b,c)=(c+e,b+e). This is exact: each listed residue has a p-adic lift with the required valuation, and the cases exhaust x. The tame version is simply M union the residue relation.

The generic large-prime factor list is finite: for each cyclic C<=B, each e in C[2], and each a in B, take M(<C,a>,e) union C x C. Every such factor is realizable at infinitely many distinct primes by Dirichlet: require q=1 mod 2|C| for e=0, or q=|C|+1 mod 2|C| when |C| even and e is its nonzero 2-torsion. (Trivial C needs no constraint.) Continuous real characters are the choices e in B[2], with pair relation {(0,0),(e,0),(e,e)}.

Compute closure of the real choices under Minkowski addition of generic factors; record signs as well as relations. This terminates in the finite set of pairs (e,R), R subset B^2. Then pass through the finitely many exceptional primes, adding at most one factor choice per prime, including the trivial choice. This is exact: every finite-local character decomposes into these factors; every combination of generic factors has distinct actual primes, and weak approximation makes the relation exactly the Minkowski sum. No arbitrary bound on the number of generic factors is needed.

For a proposed finite hyperfield with nonzero group A and normalized relation/sign (R,e), enumerate all subgroups H<=A. Set B=A/H. Check whether R is saturated under H x H (equivalently equal to the inverse image of its projection). For every H passing that check, enumerate the finite-local pairs in B as above and check for the projected relation and projected sign. If one matches, the converse of Theorem 1 gives an exact representation over Q. If none matches, the forward implication excludes it. This is a terminating decision algorithm, also constructive in the sense of the prime-block lift. Theorem 2 follows.

## 5. Exact order-seven atlas

For A=C6 splitting is automatic, so only the finite-local atlas is needed. The cutoff 441 is valid for d<=6 by the bound in the [local barrier](local-product-barrier-agent103.md). Q2 unit characters factor through mod 8 since 1+8Z2 consists of squares; cubic unit characters there are trivial. Q3 unit characters factor through mod 9 since 1+9Z3 consists of cubes: solve (1+3s)^3=1+9t by Hensel for s+3s^2+3s^3=t (derivative 1 modulo 3); quadratic unit characters are tame. Hence the finite lists in the certificate use exactly k=3 and k=2 at 2 and 3. Unit homomorphisms are checked against all products. Every other prime below 441 is treated by its primitive-root cycle, and the ten generic states are as in section 4.

The generic/real closure has 16 states. Passing p=2,3,7,13,19,31,43 yields successively 19,24,27,29,31,33,35 (p=5 and all intervening primes are processed too). No further state is added through p=439. Of the 35 final labeled states, six have proper image and 29 have full image. Canonicalizing full-image rows under the two automorphisms of C6 gives exactly the 21 below. The program stores constructive factor witnesses; generic tags may use any distinct sufficiently large primes in the indicated congruences.

| e | Canonical rows |
|---|---|
|0|(127,3,5,9,17,33)|
|0|(127,3,21,9,21,33)|
|0|(127,11,53,27,29,37)|
|0|(127,27,45,63,27,45)|
|0|(127,63,47,63,59,63)|
|0|(127,63,63,63,63,63)|
|3|(5,19,7,127,49,41)|
|3|(7,55,53,127,29,59)|
|3|(7,55,55,127,61,59)|
|3|(9,3,5,127,17,33)|
|3|(11,39,53,127,29,51)|
|3|(15,55,55,127,61,59)|
|3|(19,11,37,127,25,37)|
|3|(19,47,53,127,29,55)|
|3|(21,27,5,127,17,45)|
|3|(21,63,21,127,21,63)|
|3|(55,27,45,127,27,45)|
|3|(55,63,63,127,63,63)|
|3|(63,27,45,127,27,45)|
|3|(63,63,61,127,31,63)|
|3|(63,63,63,127,63,63)|

There are respectively 6,9,7,4,6,8,11 labeled possible prime-field restrictions (including proper images) contained in residual A–G; the full-image restriction counts are 5,8,5,3,5,6,9. The program outputs these exact lists and their witnesses. In particular none is the target itself, proving unrestricted rational nonrealizability for all seven. This also supplies a finite set of possible rational restrictions in any characteristic-zero field realization, useful for subsequent polynomial-color obstructions.

Run python3 sims/rational_atlas103.py from the problem directory; it imports the standalone local barrier's elementary bitmask routines. All counts and canonical rows are asserted. The analytic structural theorem is not fully formalized. The precise infinite-field question remains open: a field with a transcendental or algebraic extension of Q may have a character whose restriction to Q has a strictly smaller relation. Theorem 1 does not transfer quotient realizability from arbitrary fields to Q. Novelty clearance and independent review remain necessary.

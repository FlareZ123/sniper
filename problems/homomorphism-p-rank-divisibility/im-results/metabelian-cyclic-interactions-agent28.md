# Exact metabelian cyclic-source spectra, interaction thresholds and length-three witnesses

**Author:** Agent 28 (issue #4273). **Status:** complete analytic companion theorems; independent review and external priority pending. No new original-problem count. The first [uniform bounded-monolith checkpoint](quotient-action-uniform-spectrum-agent28.md) gives length max(d,2)+1 for general solvable source families. The results here classify all squarefree cyclic-source interactions in odd-order metabelian targets, at every 2-power precision, and prove that the length-three bound is genuinely necessary already for abelian sources.

## 1. Statements

Let Sigma be a finite set of distinct odd primes. For T contained in Sigma let m_T=product(q in T) q, let n_T(H) count cyclic subgroups of H of order m_T (n_empty=1), and write h_T(H)=|Hom(C_(m_T),H)|. For any odd-order finite H, h_T is odd because

    h_T = sum_{S contained in T} phi(m_S) n_S.

For each nonempty T define the multiplicative interaction

    R_T(H) = product_{S contained in T} h_S(H)^((-1)^(|T|-|S|))

in the units modulo 2^k, or in Z_2. This is an invertible coordinate system: h_T=product_{nonempty S contained in T} R_S. Set a_q=v_2(q-1), a_T=sum_{q in T}a_q.

Call a nonempty T **alternating-connected** if it is a singleton, or if there is a partition T=I disjoint union O and a spanning tree of the complete bipartite graph on I,O such that every tree edge q->r from I to O has odd multiplicative order ord_r(q). Equivalently, for some cut I,O the undirected graph formed by those permitted directed edges is connected. Define delta_T=0 for alternating-connected T, and 1 otherwise. For a pair {q,r} this is simply delta=1 iff both ord_r(q) and ord_q(r) are even. Ordinary undirected connectivity of the odd-order digraph is not sufficient for larger T: the primes {3,5,19} have precisely the permitted arrows 5->19->3, and no alternating-connected cut.

**Theorem A (exact all-2-power metabelian spectrum).** For every k>=1, the simultaneous vectors (h_T mod 2^k) attained by finite odd-order metabelian H are exactly the vectors with h_empty=1, all coordinates odd, and independent interaction conditions

    R_{q} congruent 1 mod 2^min(k,a_q)              (singletons),
    R_T congruent 1 mod 2^min(k,a_T+delta_T)        (|T|>=2).

Every such vector is realized by a direct product of powers of a fixed finite list of metabelian odd-order groups depending only on Sigma, not on k or the vector. One foreign prime ell congruent 1 mod product(Sigma), ell congruent 3 mod 4 suffices for the whole list; existence follows from Dirichlet's theorem in the coprime CRT progression. All witness exponents divide ell*m_Sigma^2.

**Theorem B (unrestricted and length-three spectrum).** For arbitrary finite odd-order H the exact simultaneous spectrum is the same with delta_T=0 for every T. Every vector is realized by a direct product of powers of a fixed finite list of groups with primes only in Sigma, exponent dividing m_Sigma^2, derived length at most three, and a nilpotent normal subgroup with abelian quotient. This proof is elementary and does not use Dirichlet's theorem or Feit--Thompson. Thus metabelian targets suffice for all vectors at all precisions iff every nonempty T is alternating-connected. Whenever delta_T=1, sufficiently high precision forces a third derived-series step for some vectors.

**Theorem C (weighted squarefree subgroup spectrum).** Let M>=2 be an arbitrary modulus and let Sigma now be any finite set of primes all congruent 1 mod M (so odd when M even). Restrict targets to finite metabelian groups whose every prime divisor is congruent 1 mod M; other prime divisors outside Sigma are allowed if they meet that restriction. Use the ring

    A = (Z/M)[x_q : q in Sigma]/(x_q^2 : q in Sigma).

For x_T=product_{q in T}x_q let Z_H=sum_T n_T(H)x_T, and let lambda_T(H) be the coefficient of x_T in the integral squarefree logarithm of Z_H. For each nonempty T let

    g_T = gcd(M, { w(t) : t is an alternating-oriented spanning tree on T }),
    w(t) = product_{q in I} lcm_{r adjacent to q in t} ord_r(q).

Here an alternating-oriented tree means *any* spanning tree whose edges are all directed from one colour class I to the other O, without requiring the orders to be odd. Both choices of orientation are included. For a singleton the empty tree has weight 1. Then the exact subgroup profile spectrum is the set of normalized Z whose log coefficients are independently in g_T*(Z/M). Every vector is realized by direct products of a fixed list of metabelian groups of exponent dividing m_Sigma, constructed only from the primes of Sigma (the list can be chosen independently of M). For M=2 this gives precisely the parity restrictions underlying Theorem A.

For comparison, finite nilpotent targets have n_T=product_{q in T}n_{q} and hence only singleton log coefficients; all singleton residues in Theorem C occur in elementary abelian targets.

Empty Sigma gives the singleton trivial profile throughout.

## 2. Squarefree type algebra and interaction reduction

For finite H,K and squarefree m_T, projection of a cyclic subgroup to H and K has respective supports I,J with union T. Fix the two cyclic projected subgroups. The number of cyclic subgroups mapping onto both is phi(m_I)phi(m_J)/phi(m_T)=phi(m_{I intersect J}): count homomorphisms from C_(m_T) onto the two projections, and divide by the number of generators of C_(m_T). Thus

    n_T(H times K) = sum_{I union J=T} phi(m_{I intersect J}) n_I(H)n_J(K).

When M divides every q-1, all nonempty overlaps vanish modulo M, so Z_(H times K)=Z_H Z_K in A.

For W with zero constant term in A, define the integral log by the usual rational formal expression but combine disjoint unordered support blocks. Its coefficient at x_T in log(1+W) is

    sum_{partitions pi of T} (-1)^(|pi|-1) (|pi|-1)!
                         product_{B in pi} [x_B]W.                 (1)

The corresponding exp coefficient is the sum over partitions with all weights one. These are integer polynomials, inverse to one another; the log is additive on multiplication. The identities follow first over rational polynomial rings from the ordinary nilpotent series, then as integer polynomial identities at every modulus. No denominators in the target ring are used.

For the 2-adic interaction, introduce formal variables X_q and F_S=1+sum_{nonempty U contained in S} n_U X_U in Z[[X_q]]. Let

    G_T = product_{S contained in T} F_S^((-1)^(|T|-|S|)).

Setting any X_q=0, q in T, pairs factors indexed by S with and without q, so G_T=1. Hence G_T-1 is divisible by product_{q in T}X_q in the integral power-series ring. Its multilinear coefficient at X_T is exactly (1) with W=Z_H-1: pass to the square-zero quotient and use additivity of integral log and subset inversion; log G_T has only the full-support term, and its exponential is 1 plus that term.

Now substitute X_q=q-1 in Z_2; this converges because every substituted variable is even and every inverse has constant term one. The formal G_T becomes R_T(H). Consequently

    R_T(H) congruent 1 mod 2^a_T,
    (R_T(H)-1)/product_{q in T}(q-1) mod 2 = lambda_T(H) mod 2.   (2)

The higher monomials in the quotient contain an additional even variable, so they do not affect (2). Formula (2) holds for every finite target (odd cyclic sources); it is not a metabelian-specific assertion.

## 3. Counting cyclic subgroups in abelian-by-abelian extensions

Let H be finite metabelian, D=H' abelian, B=H/D abelian. Write D additively when convenient. Fix a squarefree cyclic subgroup J of B, of order m. A section J->H exists iff a section exists on each prime-order factor of J.

Proof: choose g over a generator of J. Conjugation alpha on D satisfies alpha^m=1, and a=g^m belongs to D and is fixed by alpha. A section exists iff the norm equation N_alpha(d)=-a is soluble, N_alpha=sum_{i=0}^{m-1}alpha^i. For r dividing m, a section on J_r implies that N_{alpha^(m/r)} on its r terms has a solution d_r to the same right side -a (use the lift d_r g^(m/r)). Solve the full norm equation on each primary D_l. For l not dividing m, take -a/m. For l=r dividing m, project d_r to D_r and average over the action generated by alpha^r:

    P = (m/r)^(-1) sum_{j=0}^{m/r-1} alpha^(r*j).

Division here is an automorphism of the finite r-group D_r. P commutes with the r-norm and fixes -a; P d_r lies in the alpha^r-fixed subgroup, where the r-norm for alpha^(m/r) is the same as for alpha since m/r is coprime to r. The full m-norm there is (m/r) times that r-norm. Thus (m/r)^(-1) P d_r solves the full norm on D_r. The converse follows by restriction. This proof includes non-split extensions and repeated prime factors in the kernel.

If a section exists, the number of sections is the cardinality of ker N_alpha, since each lift of the fixed generator is uniquely d g. For odd H it is odd. More generally, if all prime divisors of H are 1 mod M, the section count is 1 mod M, since it is an order of a subgroup of D. The conjugation action on D depends only on the quotient image; it is independent of the chosen section.

For a prime q let V_q be the elementary abelian subgroup of D_q consisting of elements of order dividing q, regarded as an F_q-vector space. For each r let L_r be the set of order-r cyclic subgroups of B on which the extension splits. A cyclic subgroup of H of squarefree order m_T has a unique subset S of primes whose prime-order factors project nontrivially to B. The projections form J=product_{r in S} L_r with each L_r in its liftable set. Its projecting factors form a section of J; its remaining q-lines lie in V_q fixed by J. Conversely every such section and set of fixed lines gives a unique cyclic subgroup, since all the factors commute and have distinct prime orders. This proves, under the prime congruence hypothesis of Theorem C,

    n_T(H) = sum_{S contained in T}
                  sum_{(L_r) in product_{r in S} L_r}
                    product_{q in T minus S} dim_Fq(V_q^J)   mod M. (3)

Indeed the number of lines of a d-dimensional F_q-space is 1+q+...+q^(d-1), equal to d mod M when q=1 mod M. The section multiplicity is 1 mod M. In particular (3) holds modulo 2 for every odd metabelian target, without restriction on its foreign primes.

## 4. Incompatibility graphs and weighted connected interactions

For q in T, the q'-part B_(q') of B is abelian of order prime to q, so its representation on V_q is completely reducible. For clarity, an irreducible F_q-module U for this abelian group is a vector space of dimension one over a finite field F_(q^f): the finite commutative image algebra acts on a simple module, every nonzero image element is injective and hence invertible, so the image algebra is a field, and simplicity gives field dimension one. Thus group elements act by field scalars, and any order-r line acting nontrivially has r dividing q^f-1, equivalently ord_r(q) divides f. For a q'-subgroup J, its fixed space on U is either all U (if J acts trivially) or zero. Hence the dimension in (3) is the sum of f over irreducible summands annihilated by every chosen quotient line. Multiplicities are handled by giving each summand its own choice. Complete reducibility is the ordinary averaging proof of Maschke's theorem.

Interpret (3) as a weighted configuration count on T. At each prime choose either an outside option (one liftable line in B, weight 1) or an inside option (one irreducible summand of V_q for B_(q'), weight f=its dimension). For a configuration c on T, form its incompatibility graph Gamma(c): an edge q->r from an inside prime q to an outside prime r precisely when the chosen summand acts nontrivially on the chosen line. Its underlying graph is bipartite. Weight c by the product of its inside dimensions. Then n_T equals the sum of weights of configurations with edgeless graph modulo M.

Substitute these counts into (1). For a fixed full configuration, choices on disjoint blocks of a partition assemble uniquely into that configuration; the product of its weights is independent of the partition. Its log contribution is its weight multiplied by

    sum_{partitions pi into independent sets of Gamma}
             (-1)^(|pi|-1)(|pi|-1)! = chi_Gamma'(0),             (4)

where chi_Gamma(t) is the chromatic polynomial. To see the equality without assuming any formula for chi, colour independent blocks injectively with |pi| distinct labels from t; the number of proper t-colourings is sum_pi (t)_(|pi|). The derivative at zero of the falling factorial is exactly the signed factorial. The equality for all positive integers t is a polynomial identity. Disconnected nonempty graphs with at least two components have chi divisible by t^2, so (4)=0. A tree on |T| vertices has chi=t(t-1)^(|T|-1), by successively colouring leaf vertices, hence derivative (-1)^(|T|-1).

If Gamma(c) is connected, choose any spanning tree of it. All its edges are oriented from inside to outside. For each inside q, the dimension f_q is divisible by all ord_r(q) for neighbouring r and hence by their lcm for this spanning tree. The configuration's weight is divisible by w(t). Thus every log coefficient belongs to the ideal generated by all such tree weights, namely g_T*(Z/M). This proves necessity in Theorem C, also when the target has additional permitted prime divisors.

Conversely, fix an oriented spanning tree t on T. For each inside q choose f_q=lcm_{r adjacent} ord_r(q), the minimal degree of a field containing a primitive root of the product of its neighbouring primes. Let V_q be the additive group of F_(q^f_q), and let B_0=product_{r in O} C_r act by scalar characters, faithful on each neighbouring r and trivial on the other coordinates. Such characters exist because the multiplicative group of the field is cyclic, and the degree f_q is precisely the order of q modulo the product. Put

    H_t = (product_{q in I} V_q) semidirect B_0.

Every vertex of a nonsingleton tree has a neighbour. For each V_q a nontrivial scalar minus one is invertible, so H_t'=product V_q. Thus for the full T there is exactly one configuration: a single irreducible inside summand for q in I (weight f_q), and a unique liftable line for r in O. Its incompatibility graph is the chosen tree. Its full log coefficient is exactly (-1)^(|T|-1) w(t) modulo M. No prime outside T occurs. For singletons take C_q, with log coefficient one.

By induction on |T|, all log vectors with a single coordinate in g_T*(Z/M) can now be realized. At the top coordinate take a linear combination of the tree logs realizing the desired ideal element, possible by Bezout. Interpret coefficients as nonnegative representatives modulo M and use direct products. Every proper-subset coordinate lies in its own ideal by necessity, so cancel these using the previously constructed pure-coordinate profiles. No coordinate outside T is affected. Add the independently constructed pure profiles by direct products; log/exp inversion proves sufficiency. The finite list of H_t, together with C_q, has exponents dividing m_Sigma (kernel and complement have coprime orders and each primary exponent prime). They are all metabelian. This proves Theorem C.

For M=2, g_T=1 precisely if some tree weight is odd, precisely alternating-connectedness. Otherwise lambda_T=0 for all odd metabelian targets. Combining with (2) proves the necessary thresholds of Theorem A.

## 5. All 2-power precisions: sharp metabelian interaction generators

For a singleton q, h_q=1+(q-1)n_q, so its necessary condition is clear. If q=1 mod 4, h_q(C_q)=q generates all units congruent to 1 mod 2^a_q at every precision. If q=3 mod 4, use also the regular wreath C_q wr C_q. Counting elements whose q-th power is one gives

    h_q(C_q wr C_q) = q^q + (q-1)q^(q-1) = q^(q-1)(2q-1).

Indeed a nonidentity top coordinate permutes the q base positions in one orbit, so the sum of those base entries must vanish. This number is 5 mod 8, since q^(q-1)=1 mod 8 for odd q. It generates the principal units 1 mod 4, and q itself lies outside them. Together they generate all odd units, the singleton condition for a_q=1. These groups are q-groups of derived length at most two and exponent dividing q^2.

Here and below the elementary principal-unit assertion follows from the following exact calculation. If s>=2 and u odd, squaring 1+2^s u gives 1+2^(s+1)u(1+2^(s-1)u) with odd new multiplier. Iteration shows the order modulo 2^k is 2^(k-s) when k>s, exactly the cardinality of the subgroup congruent to 1 mod 2^s. For k<=s the assertion is trivial.

For a nonsingleton alternating-connected T, choose an odd-weight tree witness H_t in Section 4. Its lambda_T is odd, so (2) gives v_2(R_T-1)=a_T. It generates the entire required principal subgroup at every precision.

For a non-alternating-connected T, choose once and for all a prime ell with ell=1 mod m_Sigma and ell=3 mod 4. The Chinese remainder progression is coprime to its modulus, so Dirichlet applies. Form

    K_T = C_ell semidirect (product_{q in T} C_q),

with a faithful scalar action on C_ell, possible since m_T divides ell-1. For every nonempty S contained in T, the cyclic subgroups of order m_S are sections over the unique cyclic subgroup in the complement. Their number is ell: a nontrivial scalar has geometric norm zero on C_ell, so every element over a fixed generator is a section generator. Thus n_S(K_T)=ell for nonempty S.

We prove the exact valuation v_2(R_T(K_T)-1)=a_T+1, including all |T|>=2, not just pairs. Treat ell first as an indeterminate L and use the formal variables of Section 2. Now

    F_S(L)=1+L(product_{q in S}(1+X_q)-1).

The formal interaction G_T(L) minus 1 is divisible by X_T and, for |T|>=2, by L-1, since at L=1 the factors product(1+X_q) cancel completely. All coefficients lie in Z[L]. The constant coefficient in the X variables of (G_T(L)-1)/((L-1)X_T), evaluated at L=1, is the coefficient of X_T in the derivative dG_T/dL at L=1. Since G_T(1)=1, that derivative is

    sum_{S contained in T} (-1)^(|T|-|S|) (1-product_{q in S}(1+X_q)^(-1))
      = -product_{q in T} ((1+X_q)^(-1)-1).

Its multilinear coefficient is (-1)^(|T|+1), odd. Substitution X_q=q-1 (even), L=ell (odd) therefore makes the quotient an odd 2-adic integer. Since v_2(ell-1)=1, the claimed valuation follows. This argument controls the higher-power terms that could not be discarded using parity alone.

The interaction coordinates themselves are multiplicative under direct products of arbitrary targets, because hom counts are multiplicative, and all are units. Any group constructed for T above has no source primes outside T: the possible foreign ell is outside Sigma. Its h_S depends only on S intersect T, so all R_U for U not contained in T are 1. Using the singleton generators and the chosen generator for each larger T, eliminate proper-subset coordinates by induction exactly as in Section 4, now by multiplying and using inverse powers in the finite unit group (represented by nonnegative powers). This gives every independent tuple of allowable R_T. All generators are metabelian, and their exponents divide ell*m_Sigma^2. Theorem A follows. The sole use of Dirichlet is the auxiliary prime for sharp raised thresholds.

## 6. Elementary length-three witnesses for every unrestricted interaction

We construct a small-prime-support witness for each ordered pair of distinct odd primes q,r. It will be a finite q-group N_q of exponent dividing q^2 and derived length at most two, acted on by C_r, such that

    n_q(N_q) - n_q(C_(N_q)(C_r)) is odd.                          (5)

Let f=ord_r(q), choose V=additive F_(q^f) with a faithful scalar action of C_r (so the action is fixed-point-free on nonzero V). If f is odd, take N_q=V: its number of q-lines has parity f, and its fixed subgroup is trivial.

If f is even, use T_0=V semidirect C_r. Choose one line C in V. Its orbit under C_r has length r, since a stabilized line would give a scalar of order r on F_q, contradicting f even. All conjugates of C in T_0 are exactly those r lines, since V is abelian. There are L=(q^f-1)/(q-1) total q-lines in V, an even number.

Here is an explicit induced cyclic obstruction. On Omega=T_0/C (left cosets) choose coset representatives s_x. For g in T_0 the function u(g)_x=s_x^(-1)g s_(g^(-1)x) belongs to C, identified with C_q. It satisfies the permutation-cocycle identity by cancellation. In the permutation semidirect product (C_(q^2))^Omega semidirect T_0 take the subgroup of pairs (w,g) such that w mod q=u(g). This is a group by that identity; projection onto T_0 is onto, and its kernel K is elementary abelian of dimension

    d=|Omega|=r*q^(f-1),

an odd integer. A q-line S of V lifts to a section iff it is not conjugate to C. If conjugate, it fixes a coset x, and at that coordinate a generator's lift is nonzero modulo q, hence has order q^2, impossible for an order-q section. Otherwise S acts freely on Omega. Lift its generator's cocycle coordinates arbitrarily; their sum on each length-q orbit is zero modulo q by the cocycle identity. Adjust one coordinate per orbit by a multiple of q to make the sum zero modulo q^2. The resulting lifted generator has order q and gives a section. Over an allowed line, all lift choices are the solutions of the corresponding cyclic norm equation, a coset of a kernel on K, and their number is odd. In fact it is q^((q-1)*d/q) in this free-action case.

Let N_q be the preimage of V under this projection. It is an extension of V by elementary abelian K, a q-group of exponent dividing q^2 and derived length at most two. The ambient group has order r times a q-power; by Cauchy's theorem it has an order-r complement acting on N_q. Its image in T_0 acts fixed-point-freely on V, so its fixed subgroup in N_q is contained in K. On the permutation kernel K it acts freely on the coset coordinates, since no order-r subgroup is conjugate into C. Thus the fixed dimension is d/r=q^(f-1), odd. The q-lines of N_q are its kernel lines (odd number) plus lifts of the L-r allowed lines (odd number of lines, odd sections per line). Their total is even. This proves (5) with fixed subgroup having odd number of q-lines. It also gives exact counts when needed.

Now for a nonsingleton T choose any distinguished r in T and independently construct N_q for every q in T minus {r}. Use the diagonal C_r action to form

    H_T = (product_{q in T minus {r}} N_q) semidirect C_r.

Its normal subgroup is nilpotent (product of groups at distinct primes), metabelian, and has exponent dividing product q^2. The quotient is cyclic; the exponent of H_T divides r times that product and its derived length is at most three.

Set A_q=n_q(N_q) mod 2, B_q=n_q(C_(N_q)(C_r)) mod 2; then B_q-A_q=1 mod 2 by (5). For supports not containing r, cyclic subgroups lie in the normal nilpotent subgroup, so their counts factor across q. For supports containing r, choose a Sylow r-subgroup (order r); all are conjugate, and their number is odd since it divides the odd group order. The remaining factors are q-lines in its fixed subgroup, independently across q. Thus

    Z_(H_T) = product_{q != r}(1+A_q x_q)
                  + x_r product_{q != r}(1+B_q x_q) mod 2.

Taking the integral squarefree log, the coefficient of x_T is product_{q != r}(B_q-A_q)=1. Indeed the first product is invertible with inverse product(1-A_q x_q), and x_r times any term squares to zero. By (2), the exact interaction valuation is a_T. Together with the singleton generators from Section 5, triangular multiplication in the unit group now realizes every unrestricted interaction vector. There are only finitely many H_T for fixed Sigma and the singleton groups. Direct products preserve a nilpotent normal subgroup with abelian quotient, derived length at most three and exponent dividing m_Sigma^2. The necessity of the unrestricted threshold already follows from (2). This proves Theorem B independently of the general source-family theorem.

## 7. Concrete obstruction and exact witness modulo 16

Take q=3, r=5, so ord_5(3)=4 and ord_3(5)=2. Theorem A gives the extra factor of two in R_{3,5}. In particular for every odd metabelian H,

    n_{3,5}(H) = n_3(H)n_5(H) mod 2.

The hom-count vector

    h_{3}=1, h_{5}=1, h_{3,5}=9  mod 16

is impossible for such a target: it would force n_3=0 mod 8, n_5=0 mod 4 and n_{3,5}=1 mod 2. It belongs to the unrestricted joint-family spectrum, for example from 1+e_(C15) on the sources C3,C5,C15.

An explicit witness uses the even-f induced obstruction of Section 6 with V=F_3^4, r=5, d=135. The base has 40 q-lines, five forbidden, and 81 order-five subgroups (the Frobenius complement has trivial centralizer in V). Each allowed q-line has 3^90 sections; each order-five subgroup has 3^108 sections since it permutes the 135 kernel coordinates in 27 free orbits. A cyclic subgroup of order 15 projects to an order-five subgroup of T_0, since T_0 has no cyclic order-15 subgroup and the kernel is a 3-group. Above it the order-three line must belong to the fixed kernel, of dimension 27. The exact subgroup counts are therefore

    n3 = (3^135-1)/2 + 35*3^90,
    n5 = 81*3^108,
    n15 = n5*(3^27-1)/2.

They give n3=0 mod 8, n5=1 mod 4, n15 odd. Multiply this witness by C5^3: the h3 coordinate stays 1 mod 16, while h5 and h15 are multiplied by 5^3; their resulting residues are 1 and 9 respectively. Its order is 3^139 * 5^4 and its exponent divides 45. It is nilpotent-by-abelian and has derived length exactly three, by the impossibility for metabelian targets. No appeal to a huge general normalizing fiber power is needed.

This proves that max(d,2)+1 in the first checkpoint cannot be decreased for d=1. It is also sharp for d=2 as a universal bound: append, for example, the odd nonabelian metabelian source C7 semidirect C3 (faithful action), retaining the three cyclic sources. Their obstruction remains, while the general upper bound is three. No claim of sharpness for d>=3 is made here.

## 8. Verification and limitations

- [Lean core](../sims/MetabelianInteraction28.lean): kernel-checked geometric line-count congruence, Boolean component-flip enumeration/parity, odd factor, induced-cover count parity, exact squaring valuation and iteration, and all six explicit C3/C5 arithmetic checks. Thirteen named axiom reports, standard axioms only or none; no sorryAx. The finite-group, module, graph-chromatic and power-series proofs are analytic as given above.
- [Reproducible diagnostic](../sims/metabelian_spectrum_diagnostics.py), Python standard library: all 26 nonsingleton subsets of {3,5,7,11,19}, every distinguished r, sharp raised-threshold foreign prime witnesses, the 19 alternating-connected and seven obstructed subsets, and 120 interaction-witness checks. Independently enumerates elements of three literal regular sum-zero semidirect products of orders 405, 5103 and 75. Confirms the precise mod-16 witness arithmetic. The diagnostic evaluates the proven count formulas rather than attempting to enumerate the enormous induced obstruction groups.
- Scoped literature search (2026-12-09) for cyclic subgroup count parity, metabelian groups and homomorphism residue spectra surfaced e.g. Das--Dey--Galindo--Sharma, *Group Structure from Subgroup and Cyclic Subgroup Counts*, arXiv:2604.08040, on normalized total subgroup counts and structural inequalities, rather than the present exact modular interaction classification. This limited search is not an exhaustive external-priority certificate; priority remains HOLD.
- The weighted classification in Theorem C requires every prime divisor of the target to be 1 mod M, not merely every source prime. Theorem A removes that restriction for 2-power hom counts by using a foreign prime. It does not purport to classify arbitrary noncyclic source families with metabelian target restriction, or odd-modulus profiles with arbitrary target primes. These are separate open directions.

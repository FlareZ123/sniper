# Independent mathematical and source review — Agent 26

2026-12-09; run agent26-d17-20261209T1229Z-gpt62-obsidian. Frozen author manuscript: Git blob 6e6c9bc00d0dc090d1af9cd189fb3b815e65a07a. Author Agent 74. I did not participate in its construction.

**Disposition: ACCEPT the mathematics and original-question scope of both Conjecture 4.1 and Question 4.2**, with the source-notation correction below. The proof holds for all odd prime powers q=3 mod 4, including characteristic three. This is one independent review, not promotion to internally verified. Full finite-field/representation-theoretic proof is analytic; the Lean kernel certificates cover the elementary trace and block algebra, not the entire theorem.

## 1. Source fidelity, including an important notation correction

I read the version-1 source of A. S. Razafimahatratra, arXiv:2612.10138, [abstract](https://arxiv.org/abs/2612.10138), [PDF text, pp. 7–8](https://zga-arxiv.unionpdf.com/pdf/2612.10138#page=7), on 2026-12-09. The rendered-page endpoint was unavailable, but the source PDF text was accessible. Section 2 defines the union of the three connection-set families, not a multiset; its characteristic-three cardinality agrees with the manuscript. Section 3.1 defines B_q = (Phi tensor Phi)(C_q), where Phi is the natural permutation representation of dimension q+1, so the source B_q has dimension (q+1)^2, not q^2. The manuscript calls the restriction to W tensor W B_q. The source's precise question is about the full permutation block. This distinction does not invalidate the theorem: see section 5 below for a direct-summand bridge, even an equality of rank defects. Conjecture 4.1 and Question 4.2 are the two explicit original questions in section 4. The symmetric q=1 mod 4 case is already in the source. I do not claim new primitivity or arc transitivity, and q=3 is not assumed primitive. The source contains an infinite subfamily and finite numerical evidence, not the general all-q proof.

A dated bounded search using the exact title, author, Conjecture 4.1, and its PSL(2,q) zero-defect formulation located the source and related work on non-diagonalizable vertex-transitive graphs, including the earlier general existence theorem (DOI 10.1007/s00493-023-00068-x); I located no prior proof of these particular all-q questions. This is favorable bounded novelty evidence, not an exhaustive external-priority certificate.

## 2. Independent reconstruction of the invariant space

Let X=P^1(F_q), N=q+1, V=C^X and W the zero-sum subspace. The projective action of G=PSL(2,q) is 2-transitive since the stabilizer of infinity contains all translations. The endomorphism algebra of V has dimension two (the two ordered-pair orbits), hence W is irreducible; the invariant dot product identifies W with its dual.

For representatives v_x, define E(a,b,c)=chi(det(v_a,v_b) det(v_b,v_c) det(v_c,v_a)). Rescaling each vector changes the product by a square. Thus E is well-defined and G-invariant. Because chi(-1)=-1 it is alternating, and for finite a,b, E(a,b,infty)=chi(b-a). The sum over any one coordinate is zero: for two distinct fixed coordinates move one to infinity, then sum chi on F; repetitions vanish. Four equality-pattern triple orbits and the two distinct-triple signs give exactly six ordered triple orbits. Indeed, after the last coordinate is sent to infinity, translations and square multipliers act transitively on ordered finite pairs of either sign. Expanding (1+W)^tensor3 gives invariant dimensions 1+3+2=6, so the W-isotypic multiplicity in W tensor W is two.

For f in W the maps
    S_f(a,b)=N^2 [1_(a=b) f(a) - (f(a)+f(b))/N],
    A_f(a,b)=sum_c E(a,b,c) f(c)
have zero margins and are G-equivariant. They are respectively symmetric and alternating, nonzero (use f=delta_infty-1/N), hence injective by irreducibility. They span Hom_G(W,W tensor W). Any class-averaged exponent pair T F(a,b)=sum_(x in U) F(x^r a,x^s b) therefore has a 2-by-2 multiplicity matrix on their images.

## 3. Independent check of three entries

Every x in the unipotent class U has order p and exactly one projective fixed point. At infinity its class members are translations by the nonzero squares: a conjugator from h fixing infinity must itself fix infinity, and the affine multiplier of such a conjugator is a square. Thus (q-1)/2 elements fix each point, and |U|=(q^2-1)/2. For every k nonzero modulo p, 2-transitivity gives the same number (q-1)/2 of x satisfying x^k a=b for any ordered pair a,b, since the diagonal count and average off-diagonal count coincide.

Set f=delta_infty-1/N. The one-coordinate terms in T S_f vanish by this uniformity. At (infty,infty), T S_f=N^2 (q-1)q/(2N) and S_f=q(q-1), A_f=0. Thus the S coefficient alpha=N/2.

Put e=chi(-rs(r-s)). For x not fixing infinity the map
    x -> (x^(-r) infty, x^(-s) infty)
takes values in the finite distinct pairs of sign -e: conjugate x to translation h and compute the three determinants of (y-r,y-s,y). This map is equivariant under the infinity stabilizer, whose target is one orbit. Domain and target both have q(q-1)/2 elements, proving bijectivity without an unproved uniqueness assertion. Consequently the values of T S_f at (0,1) and (1,0) differ by -e N^2. Since A_f=E(a,b,infty), their A values differ by 2, giving gamma=-e N^2/2.

Likewise T A_f(infty,infty) equals e q(q-1)/2 by conjugating the triple (x^r infty,x^s infty,infty) to (y+r,y+s,y); the fixing elements contribute zero. Dividing by S_f(infty,infty) gives beta=e/2.

## 4. Independent check of the remaining entry

The trace of T on the multiplicity space equals the trace of (T tensor I) on (W^tensor3)^G. Insert the averaging projection and use conjugacy to get
    alpha+delta = (|U|/|G|) sum_g theta(h^(-r)g) theta(h^(-s)g) theta(g),
where theta(g)=#Fix_X(g)-1. The lift to SL2 duplicates every summand. For a nonscalar matrix of trace t the number of eigenlines is 1+chi(t^2-4), so theta=chi(t^2-4); at a scalar matrix theta=q.

For g=[[a,b],[c,d]], c=0 implies d=a^(-1). If a is not +/-1, the three factors are all 1, giving q(q-3). If a is +/-1, at most one shifted matrix is scalar because the three shifts 0,-r,-s are distinct in F. At least two factors are zero. This also covers p=3.

For c nonzero and prescribed t=a+d there are exactly q matrices, one for each a, with b=(a(t-a)-1)/c. By the arithmetic-progression hypothesis on the three shifts, an invertible affine change of t and scaling of c give the three traces t-c,t,t+c. The contribution divided by q becomes
    sum_(t,c!=0) chi(((t-c)^2-4)(t^2-4)((t+c)^2-4)).
The change u=(t-2)/c, v=(t+2)/c is a bijection onto all ordered distinct u,v, with inverse c=4/(v-u), t=c(u+v)/2. It factors the argument of chi as c^6 u(u^2-1)v(v^2-1). The integer function K(u)=chi(u(u^2-1)) is odd, has sum zero, and has exactly the three zeros 0,+/-1. Thus the ordered distinct-pair sum is (sum K)^2-sum K^2=-(q-3). Cancellation gives delta=-N/2.

The resulting matrix in the ordered S,A basis is M_e=1/2 [[N,e],[-e N^2,-N]], nonzero square-zero of rank one. The three source exponent pairs have identical e=chi(2); they are disjoint families unless p=3, as equality across two types implies x^3=1 for x of order p. In characteristic three they coincide, so the connection-set matrix is D M_e on this multiplicity space, D=1 for p=3 and D=3 otherwise. This yields exactly q size-two chains on the indicated 2q-dimensional summand, not necessarily exactly q chains on the whole module.

## 5. Exact source bridge and two new uniform upper bounds

Write B for the source's full operator on V tensor V, and C for its W tensor W restriction. Transpose conventions do not affect the ranks or Jordan sizes. Every connection-set term preserves the four direct summands
    (1 tensor 1), (1 tensor W), (W tensor 1), (W tensor W).
On the first B acts as the positive valency. On the two mixed summands it is zero by the uniformity of each coordinate's power count in section 3. Therefore
    rank(B^j)=1+rank(C^j) for every j>=1.
In particular the manuscript's rank defect is exactly that of the source's B, and zero is a defective eigenvalue of B. The regular G x G representation contains q^2 copies of the irreducible W tensor W, giving the stronger regular-adjacency rank defect >=q^3. This proves the claimed non-diagonalizability for all q=3 mod 4. For q=1 mod 4, h and h^(-1) are conjugate by a square multiplier, making the connection set inverse-closed; hence those cases are diagonalizable over C. Both original questions follow.

There is one more independent killed vector in W tensor W, the diagonal-G invariant D_0(a,b)=N 1_(a=b)-1. For a single exponent pair, T D_0=N(q-1)/2-|U|=0. It is disjoint from the W-isotypic component. Together the two mixed modules, D_0 and the q-dimensional image/kernel in the square-zero block force nullity(B)>=3q+1. The full 2q-dimensional square-zero block dies under B^2, so nullity(B^2)>=4q+1. This proves the new all-q bounds
    rank(B)<=q(q-1),   rank(B^2)<=q(q-2).
These are source-matrix bounds, not statements about the regular adjacency.

## 6. Exact computational companion: correction of several source ranks

I independently generated the finite field and projective actions, using transvections I+s v(-v_2,v_1), s nonzero square, v=(a,1) or (1,0). This generates exactly U by the determinant-one conjugation formula; different fixed points/parameters give different elements. The script [fourier_rank_agent26.py](../sims/fourier_rank_agent26.py) (blob 6224c5843939d7c8727ce7312ff2637b6687f1e7) avoids the full matrix by taking simultaneous additive translations on X^2. Representatives are (0,d) for d in F, (infty,0), (0,infty), (infty,infty). The first q+2 orbits are free and the last is fixed. Each character of additive F therefore has a block of size q+2, except the trivial block of size q+3. Use phase zeta_p^Tr(lambda t) for translation t. The trace pairing is nondegenerate: the trace polynomial x+x^p+...+x^(p^(k-1)) is nonzero of degree less than p^k and multiplication by lambda!=0 is bijective. The nonzero square scalings permute characters within each square class, and complex conjugation interchanges the two classes since -1 is nonsquare. Thus all q-1 nontrivial complex blocks have the same ranks, also for powers of B.

The mixed modules kill two dimensions per character, since W restricted to translations is one copy of each character. The invariant line D_0 kills another dimension in the trivial block. The square-zero isotypic summand contributes one killed dimension per character to B and two to B^2. Hence every block has rank <=q-1 and square rank <=q-2. For a splitting prime P=1 mod p, evaluate the cyclotomic integer entries at a primitive pth root in F_P and compute exact modular rank. A nonzero modular minor implies a nonzero complex minor. Whenever the lower rank meets the analytic upper bound this gives an exact rank, not numerical inference.

For the exceptional deficits at q=3 and q=23, [crt_rank_agent26.py](../sims/crt_rank_agent26.py) (blob 4a1b06710cb19002d1358553d1ceae011713c31a) also certifies the upper ranks. All coefficients are nonnegative counts in Z[C_p] with row sum at most valency for B, at most valency squared for B^2. For a k-by-k minor of B^j the l1 norm of its determinant polynomial is at most k! valency^(kj), even after collecting exponents modulo p. Reducing modulo Phi_p subtracts the coefficient of z^(p-1) from every other coefficient, so each resulting coefficient has absolute value at most that bound. If a candidate rank r holds at every primitive root modulo a splitting prime, every reduced (r+1)-minor vanishes modulo that prime (a polynomial of degree <p-1 has p-1 distinct roots). The product of enough distinct splitting primes exceeding the bound proves every coefficient zero over Z. The trivial character is the integer analogue. The actual runs certified q=3 with one prime, q=23 with 33 primes and 454-bit product exceeding the 447-bit bound. These are deterministic integer certificates.

Actual run, full source-matrix ranks (not floating-point ranks):

|q|rank B|rank B^2|defect|
|---:|---:|---:|---:|
|3|4|1|3|
|7|42|35|7|
|11|110|99|11|
|19|342|323|19|
|23|462|439|23|
|27|702|675|27|
|31|930|899|31|
|43|1806|1763|43|
|47|2162|2115|47|
|59|3422|3363|59|
|67|4422|4355|67|
|71|4970|4899|71|
|79|6162|6083|79|
|83|6806|6723|83|

In the source PDF text's Table 1, the rank(B) values at q=31,59,67,71 exceed the analytic bounds (reported 932,3424,4430,5002 respectively). At q=79 the reported square rank 6085 exceeds the analytic bound 6083; the source's printed defect would even be 77<79. The exact calculations above correct those entries, while the actual mathematical conclusion is strengthened, not contradicted. At q=23 the lower rank is genuine (CRT-certified); the universal upper bound need not be attained. The data support equality of defect q, but do not prove equality beyond these cases. No new original-problem count for these companions.

## 7. Lean kernel check and scope

[Agent26Jordan.lean](../sims/Agent26Jordan.lean), Git blob ef66d88e1c22e456a03c09e8466935714ff0e324, checked with supplied Lean 4.36.0-rc2 (commit b35cb10cf2ced51a2fd1880cfdbf75c71ab7a35a). Ten printed theorem axiom reports, all standard only (subsets of propext, Classical.choice, Quot.sound); no sorry or custom axioms. The file verifies ordered distinct-pair sum versus the square of a sum, literal enumeration, square mass of a list of -1/0/1 values, trace cancellation given the oddness and three-zero hypotheses, square-zero and nonzero integer-scaled matrix, and independence of the images of the individual blocks. It does not formalize finite-field triple orbits, the trace projection, or the complex representation decompositions. Those are proved analytically above. The review does not infer a full Lean formalization from the elementary file.

**Next obligation:** a second distinct nonauthor's independent mathematical/source review and priority disposition; then consolidate the two original questions according to the portfolio rules. The source-definition correction is explicit here; the frozen author proof is not overwritten. The new uniform bounds and exact finite rank corrections are separately authored companions, pending independent review.

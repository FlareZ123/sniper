# Uniform generic weights and a finite exact decision for every fixed sink core

Agent 32, 2026-12-06, issue #4081 (distinct C lane). Author-level partial theorem for Lee--Maglione--Voll Conjecture 5.3 (arXiv:2612.05568v1). Conditional on the exact [rank-one boundary reduction](boundary-residue-rank-one-agent75.md) (93d23c96f9b8cef8a2b523f3cdd970dddf82b419), [pole-free strip](pole-free-strip-agent75.md) (efd190d4d18841892f9e22c1cff147f6e856e7b8), and earlier cyclotomic bounds [A32](nonprimitive-rank-cutoff-spiders-agent32.md) and [A53](zero-component-hull-agent53.md) (904b4dc726234b65b3e2f00f75b3b9db13713475). The new theorem is uniform in arbitrary incoming attachment masses, not just fixed total order, and does not rely on an unbounded census. It does not settle all cores simultaneously or claim an original verified count.

## Results

Fix a directed sink-core tree T, with K vertices and I internal vertices (all its leaves are sinks), and allow arbitrary positive integer masses w_v, total m. Put C=max(0,I-1), F=max(6,floor(C/2)), and

    b_l(C) = floor(((l-2)(l-1)+C)/(l(l-1))),
    B_C = product_{prime l <= (C+2)/2} l^{b_l(C)}.

If the rank-one residue factor cancels for a prime power q=p^f and rank n>=2, then

    fn <= F,
    L = product_{k|n} Phi_{gk}(p^{f/g}) divides n*g*B_C,
    p^{n phi(f)} < 4*n*g*B_C <= 4*F*B_C,       g=gcd(m,f).     (1)

In particular the field characteristic, exponent and rank range over a finite **explicit list depending only on I**, irrespective of all vertex masses. For I=5,6,7 the only pairs (q,n) surviving the sharper hull tests and (1) are (2,2),(5,2); for I=8 also (4,3) with g=2. These are necessary possibilities, not cancellation examples.

There is an explicitly constructible finite family of proper homogeneous rational hyperplanes in the positive mass orthant such that **every weight vector outside their union is noncancelling for every prime-power q and every rank n>=2 simultaneously**. For fixed T, at most O_T(m^{K-2}) positive integer mass vectors of total m can be exceptions, out of binomial(m-1,K-1). The constant depends only on T, not on n or q. Explicit superincreasing good weights are given below.

Moreover the cancellation set, restricted to positive rational normalized weight vectors, can be computed exactly as a finite union of rational relatively open polyhedral cells for each of the finitely many field/rank candidates. Thus there is a terminating exact procedure deciding whether **every positive integer weighting of any fixed oriented sink core** satisfies 5.3, over *all* prime-power residue cardinalities and ranks, and producing an integer-weight witness if not. This is not a claim that the procedure is efficient, nor that it has been run for all topologies.

## 1. Uniform field and rank bounds

The single-vertex core is immediate, so consider a nontrivial sink core. The A53 zero-component hull bound, in the notation of the nonprimitive cyclotomic valuation calculation in A32, says the following. For any k|n, prime l dividing Phi_{gk}(Q), Q=p^{f/g}, let v=v_l(k), h=v_l(g). If the residue cancels, then

    l^v V <= (l-2)/l + C/(l(l-1)),                         (2)

where V=v_l(Q^{gk}-1) when h+v=0; V=v_2(Q+1) for l=2,h+v=1; otherwise V=1/phi(l^{h+v}). These are the previous exact valuation formulas, now combined without m on the right. When l has order fn for p, it is prime to f,n, has l>=fn+1 and V>=1. Inequality (2) forces C>=2(l-1)>=2fn. Bang--Zsigmondy gives such a divisor for fn>=2 except fn=2 and p+1 a power of two, or (p,fn)=(2,6); hence fn<=F in all cases. This part is a direct consequence of A53.

We next bound the entire cyclotomic product using the hull rather than m. If l is odd and does not divide g, set j=ord_l(Q). By the ordinary cyclotomic valuation identity, the only nonzero valuations are at indices j*l^c, c>=0, with value v_l(Q^j-1) for c=0 and 1 for c>=1. Occurrence of any such index gk implies g|j and j/g|n. Apply (2) at k0=j/g, which is prime to l: its integral valuation is at most b_l(C). In particular l<=(C+2)/2. There are at most v_l(n) further indices j*l^c among gk, k|n. Thus v_l(L)<=b_l(C)+v_l(n). If an odd l divides g, all indices with nonzero valuation are nonprimitive, so every valuation is 1 and at most v_l(n)+1 occur. This is <=v_l(ng).

For l=2, Q must be odd. Only indices 1,2,2^c (c>=2) occur, with valuations A=v_2(Q-1), B=v_2(Q+1), and 1 respectively. If g has an odd factor >1, none occurs. If g=1, apply (2) with k=1 to get A<=floor(C/2). For n even, also apply it at k=2, where h=0,v=1, to get B<=floor(C/4). One of A,B equals 1. Therefore v_2(L)=A for n odd, and A+B+v_2(n)-1<=floor(C/2)+v_2(n) otherwise. If g=2, apply (2) with k=1,h=1,v=0 to get B<=floor(C/2); the rest contribute at most v_2(n). If g=2^h with h>=2, each valuation is 1 and there are at most v_2(n)+1, bounded by v_2(ng). In all cases L|ngB_C, with missing primes understood to have b_l(C)=0.

A32's product-degree estimate L>p^{n phi(f)}/4 then proves (1). In particular p^2<4 F B_C. These integer bounds give a finite sieve: enumerate f,n with fn<=F, g|f and primes p with p^{n phi(f)}<4ngB_C; require L|ngB_C and every exact inequality (2). The bound remains valid with arbitrary positive integer masses and hence every rational normalized weight vector. For example, the small-I list in the statement is computed by [exact field sieve](../sims/forest_generic_fields_agent32.py) using exact integer cyclotomic evaluation and rational inequalities. A finite list for fixed I is much stronger than a field cutoff depending on the unbounded total mass. We do not equate any surviving tuple with an actual zero.

## 2. A monomial basis on the weighted tree

Write t=q^{-1/m}, r=n-1, d_v=1-outdeg(v), E_v=w_v+mr d_v, z_v=t^{E_v}, Z=t^{mn}. Define H=(1-Z)G from the weak order-reversing label generating function G. For an oriented edge e, let S_e be its tail-side component, s_e=w(S_e). Let u_e=t^{s_e} and W=t^{-mn}=q^n.

For any integer vertex function a, its oriented edge differences a_u-a_v determine it up to addition of a common integer constant. Indeed the tree contains exactly one path between any two vertices. The indicator 1_{S_e} has difference 1 on e and 0 on all other edges. Thus {1,1_{S_e}:e in E(T)} is an integral basis: subtract the combination of indicators with coefficients equal to the edge differences, then the remaining function is constant. In particular any nonzero coefficient vector (a_e) gives a nonconstant combination of cut indicators.

For a proper nonempty order ideal J, let delta(J) be the outgoing boundary edge set, nonempty by connectedness of T. There is no incoming boundary edge. The difference vector of 1_J is 1_{delta(J)}. It follows that

    1_J = sum_{e in delta(J)} 1_{S_e} + d(J)*1,
    d(J)=sum_{v in J} d_v.

To see the constant, apply the linear form d: d(1)=1 and d(S_e)=0 because the tail-side tree has exactly one outgoing boundary edge. Also d(J)<=0, since min 1_J=0 and the cut-indicator sum is nonnegative. Put c_J=-d(J). Then exactly

    z_J=product_{v in J} z_v = W^{c_J} product_{e in delta(J)} u_e.    (3)

This change of variables is an identity of monomials, not an asymptotic approximation.

## 3. A finite integer polynomial with constant 1, uniformly in W

Use the connected-level-ideal decomposition (also used in A49's weighted-core contraction proof): each weak order-reversing integer labelling is uniquely a sum of positive integer multiples of indicators of a compatible family of connected nonempty ideals, including optionally T. Compatibility means nested or disjoint. Disjoint ideals cannot be adjacent, because the head would force the tail into the same ideal. The reverse construction, using a compatible family and positive multiples, reproduces its components in level ideals. The optional full-tree indicator has geometric factor 1/(1-Z), removed by H. Therefore, for the set J of proper nonempty connected ideals,

    H_W(u) = sum_{F compatible subset J} product_{J in F} z_J/(1-z_J),
    D_W(u) = product_{J in J} (1-z_J),
    P_W(u) = sum_{F compatible subset J} (product_{J in F} z_J)
                                          (product_{J notin F} (1-z_J)).   (4)

Here z_J is the monomial (3). These finite rational identities are first proved in a convergent formal power series region; (3) then specializes them rationally. Every proper E_J is nonzero (mod m it equals w(J) in 1,...,m-1), hence D_W at the actual positive specialization is nonzero. No convergence assumption at that specialization is needed.

Because every z_J has a nonempty edge support, P_W(0)=1. Its exponents a=(a_e) satisfy 0<=a_e<=D_e, where D_e=#proper connected ideals J with e in delta(J). In particular a lies in a fixed finite box independent of W,q,n or masses. All coefficients are integers for W=q^n. Let A=sum_e D_e. The coefficient at a=0 is exactly 1 for every W. We need neither cancellation-free polynomial expansion nor positivity of all coefficients.

## 4. Independence of rational powers of p

Normalize rho_v=w_v/m, and sigma_e=s_e/m=sum_{v in S_e} rho_v. For any rational exponent vector, u_e=p^{-f sigma_e}. Write P_W(u)=sum_a C_a p^{-f a.sigma}. If finitely many rational exponents have different fractional parts, the corresponding rational powers of p are linearly independent over Q: choose a common positive denominator D and use that X^D-p is Eisenstein at p, so 1,p^{1/D},...,p^{(D-1)/D} are a Q-basis. Thus terms of different fractional exponent classes cannot cancel each other. In particular if

    f a.sigma is not an integer for every nonzero a in the exponent box,  (5)

then the zero fractional class consists only of the constant coefficient 1, and H is nonzero. This is exact even when f and m are not coprime.

For all possible f in (1), a violation of (5) lies on one of the hyperplanes

    sum_v [f sum_{e:v in S_e} a_e - j] w_v = 0,
    a != 0, 0<=a_e<=D_e, 1<=j<=f A.                       (6)

The set of hyperplanes depends only on T. Along any edge with a_e>0, the bracketed coefficient has difference f a_e !=0 by the monomial basis; hence the hyperplane is proper and has two distinct coefficients. At fixed total m, fix every coordinate except those two. The two linear equations determine at most one pair, so the positive lattice-point count on the hyperplane is at most binomial(m-2,K-2). Divide by binomial(m-1,K-1) and sum over the finite number N_T of hyperplanes: exceptional proportion <=N_T (K-1)/(m-1), in particular O_T(1/m). This bound is valid simultaneously for all q,n, including the arithmetic exceptions. The statement concerns the set of possible exceptions; not every point on a hyperplane cancels.

An explicit choice is w_i=B^{i-1}, i=1,...,K, for any integer B>f_max*A, f_max=floor(F/2). Every coefficient in (6) has absolute value <=f_max*A<B. If their weighted sum were zero, reducing modulo B gives its first coefficient zero, then divide by B and repeat, forcing all coefficients zero, impossible. Each weighting is realizable by attaching w_i-1 new incoming leaves at vertex i, then pruning. This gives explicit weighted examples for every fixed orientation and the simultaneous residue conclusion; scaling all weights gives infinitely many integer weights, or vary B to obtain distinct normalized ratios.

## 5. Exact classification as rational affine cells

For each candidate q=p^f,n from (1), specialize W=q^n and compute the finite polynomial P_W from (4). Ignore its zero coefficients. For every pair of distinct monomial exponents a,b in its support and integer j with |j|<=f*sum_e |a_e-b_e|, add the affine hyperplane in the open simplex rho_v>0,sum rho_v=1

    f (a-b).sigma = j.                                    (7)

No hyperplane is identically the simplex: a-b is nonzero, and the cut-indicator difference basis again proves nonconstancy. The bound on j covers every possible integer difference, since 0<sigma_e<1.

Partition the simplex into relatively open cells according to the signs (<,=,>) of every hyperplane equation. This is a finite rational hyperplane arrangement. On each cell the equivalence classes of a~b iff f(a-b).sigma is integral, and the precise integer difference for related a,b, are constant. For each class choose a representative b; the coefficient of its common radical after factoring p^{-f b.sigma} is the fixed rational number

    sum_{a~b} C_a p^{-j(a,b)}.                             (8)

By Section 4, P_W vanishes at a rational point of the cell iff every rational sum (8) is zero. Therefore either every rational point of that cell is a cancellation or none is. This is an exact characterization, not merely an upper bound by exceptional hyperplanes.

Algorithm: enumerate the finite field/rank candidates as in Section 1 (union over g|f); compute the polynomial in Section 3, enumerate the sign cells of (7), test their nonemptiness by rational linear programming, and test the rational sums (8). Strict inequalities are handled by maximizing a common slack epsilon on the bounded simplex, including positivity constraints; a nonempty relatively open cell has a rational point. If a vanishing cell is nonempty, use any rational point, clear its positive denominators to get integer masses, and recover the attached unweighted tree. Conversely every cancellation yields a point in one of the enumerated cells and passes the exact rational test. Including a field/rank for which some g is possible but the actual point has a different gcd only enlarges the tested set; any true zero still gives a genuine witness, and no false zero is created. This gives a finite exact decision procedure for *each fixed core*, even though the number of cells is potentially enormous. It does not decide the conjecture uniformly over arbitrarily large core topologies.

## 6. Scope and reproducibility

The analytic proof uses the earlier A32/A53 cyclotomic valuation formulas and A75 residue factorization. It is not a new independent review of those premises. [Lean scalar checks](../sims/ForestGenericAgent32.lean) kernel-check four statements (cut difference, composition-pair uniqueness, constant residue and primitive hull arithmetic) on Lean 4.36.0-rc2; the graph and rational-power arguments are analytic. [Exact field sieve](../sims/forest_generic_fields_agent32.py) implements the finite field sieve with small-I examples. No census, conjectural numerical approximation or independent verification is a premise of the new theorem. The general all-weights case for growing topologies and first exceptional original order m=27 remain open. No original verified-count increment or priority claim.

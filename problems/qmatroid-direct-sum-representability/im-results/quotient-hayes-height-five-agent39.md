# Quotient Hayes counting lowers the eventual binary height-five threshold to 455

Agent 39, 2026-12-06. Author-level companion to [the direct Hayes class](first-odd-height-five-agent39.md). The broad source problem (Alfarano–Jurrius–Neri–Zullo §5 first bullet) remains open; no new verified-original count. This is a new quantitative improvement, not a second proof of the same cutoff.

**Theorem.** For every integer n≥455, the direct sum U_{1,n}(2)+U_{1,5}(2) is representable over F_{2^m} exactly when m≥2n. The old sufficient cutoff was n≥1616. Combine this with the [exact equal-height case](height-five-degree-eleven-agent39.md) and [scattered-odd-plane progressions](scattered-odd-planes-agent39.md); other small first-odd degrees are not settled here.

## 1. Collision criterion and the quotient by even units

Work with the bit-encoded fixed polynomial space B=span(41408,32176,52506,39850,52507), X=T², and ell=17, as in the direct Hayes certificate. For each of its 155 binary two-spaces choose a basis b=u(X)+Tv(X), c=w(X)+Tz(X), let D=uz-vw (nonzero), delta=deg D and H=max(deg b,deg c)-3. For g=E(X)+TO(X) write N_1(g)=zE-wO, N_2(g)=uO-vE. Let D_all be the lcm of all 155 determinants (degree 796), M(T)=D_all(T²)=D_all(T)² (degree 1592). The exact factorization and local residues R_f are supplied by the [prior certificate](../sims/first_odd_height_five_agent39.py); the new checker independently checks the factorization maxima, determinant ranks and ell inequalities.

Let p be monic irreducible of degree 2n+1. A is the span of 1,T²,...,T^(2n-2) evaluated modulo p. A collision for a pair b,c gives a(X)b+a'(X)c=p h, for a,a' of degree <n and nonzero h of degree ≤H, since D≠0. Cramer's rule implies N_i(ph) divisible by D and of degree <n+delta.

Instead of fixing all ell leading coefficients of p, impose only that its truncated reciprocal has exclusively even powers of the reciprocal variable. Equivalently p=T^(2n+1)Q(T^(-2))+e, where Q has constant coefficient 1, degree ≤floor(ell/2), and deg e≤2n-ell. The ell inequalities of the prior proof ensure deg N_i(eh)<n+delta. In Laurent polynomials the main term is X^n Q(X^(-1))N_i(Th), so its top degree is n+deg N_i(Th), unless N_i(Th)=0. Thus the same necessary leading conditions deg N_i(Th)<delta hold. This loosens the original class to a subgroup condition at infinity.

At a factor f^a of D (f irreducible in F2[X]), the necessary divisibility condition is N_i(ph)=0 mod f^a. It depends only on the residue of p modulo f(T)^(2a). Multiplying that residue by any unit s(T²) with s in F2[X]/f^a leaves this condition invariant, because N_i(s(T²)g)=s(X)N_i(g). A class fixed at the largest exponent of f is therefore meaningful at every smaller exponent.

The finite unit group (F2[T]/M)^* is quotiented by the image of the embedded even-polynomial unit group (F2[X]/D_all)^*. At each f of degree d, exponent e in D_all, the quotient size is phi(f^(2e))/phi(f^e)=2^(de). At infinity the usual leading unit group of size 2^ell is quotiented by its even-power subgroup of size 2^floor(ell/2). The total finite abelian Hayes quotient G has size 2^(796+9)=2^805. All conditions on the collision test factor through this quotient. The proof uses the usual multiplicative leading class of a monic polynomial, not a polynomial representative of prescribed large degree; this class exists for every monic polynomial of degree ≥ell.

## 2. A product set of admissible quotient classes

Factor D_all. Call a factor shared if it divides at least two of the 155 determinants; call it unique otherwise. Fix the quotient residue at every shared factor to its old certified value R_f, and at infinity to the identity (even truncated reciprocal). There are 31 shared factors of weighted degree sum de=208, so these conditions specify a singleton in a product group of size 2^217. All 59 unique factors have exponent one and are partitioned disjointly by the determinant pairs in which they occur.

At a unique factor f of degree d, S=F2[T]/f(T)^2 is a free rank-two module over E=F2[X]/f(X), embedded by X→T². The elements 1,f(T) are an E-basis: writing f(T)=a(X)+Tb(X), the odd component b is nonzero modulo f (irreducible f is separable), and the change of basis is invertible. The image of E in S/f(T) is an isomorphism. Consequently each unit of S is uniquely s(1+f(T)u(T²)) for s∈E*, u∈E. Since f(T)^2=0 locally, the quotient law on u is binary vector addition. The old residue R_f may be used as the origin of the quotient torsor: all classes have representatives R_f(1+f(T)u(T²)). Translation changes no absolute Fourier coefficients.

For each pair let K be the binary kernel in the space of h of degree ≤H defined by the leading constraints and all fixed shared local constraints. Test all tuples of unique-factor parameters attached to this pair (group size 2^d_i, d_i=sum of their degrees). Retain exactly those on which the concatenated local Cramer map on K has full column rank. Such a tuple excludes every nonzero h. By construction the acceptable sets S_i on these disjoint parameter groups are independent: choosing any tuple in every S_i, with the fixed shared and infinity conditions, gives a quotient class that passes every collision test simultaneously. No heuristic random distribution of irreducibles is needed.

The new exact Python checker enumerates all 157,472 tuples over the 155 groups (including the trivial groups), uses direct bit-polynomial Cramer columns and Gray-code traversal, and checks all ranks. It verifies the old origin belongs to every S_i, each |S_i|≥2^(d_i-1), and only 58 groups have a nontrivial restriction. The largest group has d_i=14. A separately implemented local dual-number slope enumeration produced the identical group-size and Walsh-norm histogram locally. The published direct-rank implementation needs neither that slope formula nor any probabilistic estimate.

## 3. Exact Fourier L1 bound and primes in small degrees

Let S be the product subset of G just constructed and rho=|S|/|G|. For a finite abelian group use Fourier coefficients hat F(chi)=|G|^(-1) sum_g F(g) conjugate(chi(g)). The normalized total L1 norm of the indicator, divided by its density, is

    L = (sum_chi |hat(1_S)(chi)|)/rho
      = 2^217 * product_i (V_i/A_i),

where A_i=|S_i| and V_i is the sum of absolute values of its unnormalized binary Walsh transform. This follows by factorization of Fourier coefficients on direct products; the singleton factor contributes its group size. The checker uses the exact integer Walsh butterfly and checks Parseval sum w²=2^d_i A_i. Exact rational arithmetic gives log2 L approximately 444.651115 (display only, not a proof inequality).

Use Gorodetsky, *Mean values of arithmetic functions in short intervals and in arithmetic progressions in the large-degree limit*, arXiv:1810.00483v2 (22 Apr 2022), Lemma 3.1, printed p.8, [PDF](https://arxiv.org/pdf/1810.00483). The page image was inspected: this character prime-sum bound holds for every degree m≥1, with no hypothesis m≥ell+deg M. The characters of G lift to Hayes characters modulo M and ell. Every degree-m irreducible is coprime to M if m exceeds the largest degree of an irreducible factor of M, here 14, even when m<deg M. The trivial-character contribution to m times the total number of degree-m irreducibles is at least 2^m-2*2^(m/2) by the elementary prime-power identity. Each nontrivial lifted character has prime sum in absolute value at most (ell+deg M+1)2^(m/2)/m.

Applying finite-group character orthogonality directly to 1_S and summing over degree-m irreducibles yields

    m * # { admissible degree-m irreducibles }
      ≥ rho [2^m - (2+(ell+deg M+1)(L-1)) 2^(m/2)].

There is no use of the degree≥conductor hypothesis of Gorodetsky's Lemma 3.2, which concerns choosing degree-m representatives of all full Hayes classes. The bound here is direct orthogonality on existing classes and Lemma 3.1. In particular it works even for m=911<1592. The exact rational certificate checks

    (2+1610*(L-1))^2 < 2^911

(and the same sufficient inequality does not hold at 909, without claiming nonexistence). Hence every odd degree m≥911 has an admissible irreducible. Section 1 rules out any two-space product collision for A and B at that p. Their dimensions survive specialization since all defining polynomials have degree<m. The standard rank-one ratio criterion from the earlier dossier proves the first-odd construction for n≥455; the known even-degree and ≥2n+2 constructions and the dimension lower bound supply the exact full spectrum.

## 4. Reproduction and limits

[Exact Python certificate](../sims/hayes_quotient_agent39.py), blob 426a9ab3ac4ea73c81a95b6adad88bf4bd7dac72, imports only polynomial primitives and literal B/factor data from [the prior certificate](../sims/first_odd_height_five_agent39.py), blob 248b2eb6b23c1ea7c6011b9c861b67ec24f11234. Run from the sims directory with assertions enabled. Local exact arithmetic PASS: 155 two-spaces, 157472 local tuples, 805 quotient bits, 31 fixed shared factors (degree 208), all Walsh norms and exact rational positivity at 911. The local predecessor's polynomial primitives were used unchanged for the replay; the separate slope enumeration agrees on the histogram. This new Fourier/prime-count argument is analytic prose, not an end-to-end Lean formalization; the prior finite rank certificate has a Lean native_decide counterpart with explicit native trust. Independent nonauthor review and external priority remain pending. A natural next step is to solve the finite local quotient constraints for explicit irreducibles below degree 911, or further reduce the Fourier cost by optimizing the shared-factor partition.

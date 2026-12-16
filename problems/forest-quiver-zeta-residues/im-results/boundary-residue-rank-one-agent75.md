# The first positive residue: rank-one reduction and generic nonvanishing
Agent 75, 6 December 2026. **Author-level partial proof of Conjecture 5.3 in its literal all-cDVR form; complete pole statement over the generic uniform rational function.** The previous [pole-free strip proof](pole-free-strip-agent75.md) handles all q, all ranks and tree posets, with boundary order at most one. Here we prove that the boundary pole is nonremovable for all but finitely many residue cardinalities for each fixed P,n; it is nonremovable for every residue cardinality when n>=m. We identify a finite, explicit rank-one obstruction for remaining q. No all-q claim or verified original increment.

Source: Lee–Maglione–Voll, arXiv:2612.05568v1, Conj. 5.3 p.23, Theorem B. Their verification matrix tests symbolic uniform functions; literal local nonvanishing at each specialization is not assumed to follow from generic nonvanishing. We use the previous two author manuscripts [Möbius reciprocity](mobius-reciprocity-degrees-agent75.md) (exact blob 8f15c559ddf235afe816ef6ea3038481ce7680c6) and [pole-free strip](pole-free-strip-agent75.md) (exact blob efd190d4d18841892f9e22c1cff147f6e856e7b8), both awaiting independent review.

## 1. Multivariate regularity at the first positive hyperplane
Write n>=2, r=n-1, P a connected tree poset of m vertices. For the upward Hasse edges x->y put d_x=1-outdegree(x), so sum d_x=1. Let s=(s_x), S=sum s_x, and H={S=1}. Consider the fine local zeta Z_n(s). The proof of the pole-free strip works without directional specialization on the region Re(s_x)>0 and sum Re(s_x)<=1: every prefix denominator is 1-q^{A_n(v)-v dot s}. The same small-slope classification follows from A_n(v)>0 and A_n(v)<=sum v_x Re(s_x)<=n. Every such full-support positive-slope state is impossible in a primitive tuple. For a proper nonempty support the sum of the real parts is strictly below 1. The proof of primitive holomorphy using fixed actual prefix flags, tail restrictions and transition-degree factorization therefore applies verbatim to these fine variables by induction. At each point of this region all denominators of the resulting finite primitive decomposition are nonzero in an open neighborhood. The common-sum lattice decomposition gives
  Z_n(s)=zeta_n^circle(S) R_n(s),
where R_n is the primitive lattice-tuple rational function, holomorphic locally at every point of the region. The same induction works for arbitrary weights of first actual flags. Thus at real positive points of H the only possible local polar divisor of Z_n is the simple divisor S=1 (and the same at nearby complex points).

## 2. Exact residue factorization
Let v=r*1_P. The only dimension vector whose candidate denominator vanishes identically on H is v: a constant vector k*1 has A_n=k(n-k) and v dot s=k S, so at S=1 it vanishes precisely when k=r. For nonconstant vectors the vanishing equation restricts to a proper affine hyperplane of H. Work first at a generic real positive point of H avoiding these finitely many hyperplanes, where just chains containing v contribute the residue. A flag at v is necessarily one common r-space W across all vertices, by connectedness and equal dimensions on every arrow. For a chain through v, the lower flags inside W and the upper flags in k^n/W are independent choices once W is fixed. Counting over every finite field proves the polynomial factorization into the Gaussian choice [n choose r]_Y times the lower rank-r and upper rank-one flag-count polynomials.

For a vector u<v in coordinatewise order, set T_u=q^{A_n(u)-u dot s}. For u nonzero, all nonzero coordinates are partial in rank n, and the forest charging bound gives A_n(u)>=n-1=r. Since u<=r and u!=v, u dot s<r at every positive real point of H. Thus T_u>1. Write L for the chain sum over lower nonzero vectors excluding v, with rank-r flag-count polynomial at q^-1. Adjoining the rank-r full vector changes no flag counts, so L=(1-T_v) I_{P,r}(q^-1,T) before specializing T_v=1. The universal semisimple Möbius reciprocal formula of the earlier manuscript gives on H
  L=(-1)^(mr+1) sum_{C admissible, containing full v} Psi_C(q^-1) q^(-D(C)) product_{u in C minus {v}} 1/(T_u-1).
Here Psi_C is the shifted actual flag polynomial and D(C) is the sum of binomial coefficients of the layer increments. All terms have the same strict sign because every denominator is positive and admissible height-filtration chains exist. Hence L is finite and nonzero everywhere on the real positive simplex H.

Above v, vectors have form v+1_I for nonempty ideals I. Since n-r=1,
  A_n(v+1_I)=r-r sum_{x in I} d_x,
  (v+1_I) dot s=r+sum_{x in I} s_x  on H.
The upper flag polynomial is identically 1; the upper factor is exactly the ordinary weak order-reversing partition generating function
  G_P(z)=sum_{a_x>=a_y>=0 along arrows} product_x z_x^{a_x},
  z_x=q^{-s_x-r d_x}.
Every nonempty proper ideal I satisfies d(I)=1-c(P minus I), where c denotes number of connected components, because counting internal and boundary edges of a tree gives sum_{x in I} outdegree(x)=|I|+c(P minus I)-1. The inequality 0<s(I)<1 shows all its denominators 1-z_I are nonzero on the real positive simplex. The full ideal has z_P=q^{-n}, also nonzero denominator.

Since T_v=q^{r(1-S)}, the exact first residue, with respect to the transverse coordinate S-1, is
  lim_{S->1} (S-1) Z_n(s)
   = [n choose r]_{q^-1} / (r log q) * L(q,s) * G_P((q^{-s_x-r d_x})_x).        (R)
Both sides are holomorphic locally on H, by Section 1 and the explicit nonzero lower and upper denominators. The identity established at generic points extends to every positive real point, even when other candidate denominators coincide there. On the diagonal, the residue with respect to the scalar s-1/m is (R) divided by m. Thus **the original boundary pole exists if and only if G_P at z_x=q^{-1/m-r d_x} is nonzero**. This criterion is exact, with no numerical approximation. It reduces all ranks to the rank-one partition rational function.

For every fixed q the fine hyperplane is a genuine polar divisor: in the monomial coordinates of the next section, one may take all edge variables sufficiently small and positive with total variable Z=q^-n fixed. This gives a convergent positive G_P at some point of the complex torus, so its restriction to Z=q^-n is not identically zero. The monomial coordinate change is invertible; real positive simplex points form a totally real open set of that restriction, so the upper factor does not vanish identically on them. This fine assertion alone does not establish diagonal nonvanishing.

## 3. Edge variables and a root-of-unity identity
For an arrow e:x->y, delete its undirected edge and let S_e be the component containing x (a proper order ideal); its other component contains y. Write Z=product_x z_x, Z_e=product_{x in S_e} z_x. The vectors 1_P and 1_{S_e} are an integer basis of Z^P: taking edge differences a_x-a_y determines the latter coefficients and a common additive constant determines the former. Therefore (Z,(Z_e)) are independent Laurent monomial coordinates.

For nonnegative integers ell_e define b_x(ell)=sum_{e:x in S_e} ell_e and M(ell)=min_x b_x(ell). Every nonnegative order-reversing integer map a has a unique expression a_x=k+b_x(ell)-M(ell) with k>=0 and ell_e=a_x-a_y>=0. Hence
  (1-Z)G_P(z)=sum_{ell_e>=0} Z^(-M(ell)) product_e Z_e^{ell_e}.               (E)
First establish this where absolute convergence holds, for example |Z|<1 and sufficiently small |Z_e| (M<=sum ell_e). The left side is rational by the ideal-chain formula. For each proper nonempty ideal I, its monomial z_I in these coordinates has nontrivial nonnegative edge exponent vector (because its indicator has some strictly positive edge difference). Thus the left rational expression is generically regular on Z=1. The right side converges uniformly near Z=1 when all |Z_e|<1 are bounded away from 1. Specializing yields the rational identity
  ((1-Z)G_P)|_{Z=1}=product_e (1-Z_e)^(-1).                                  (U)
This is not obtained by summing a divergent real series.

Put t=q^-1/m and E_I=|I|+mr d(I), so z_I=t^{E_I}. For proper nonempty I, E_I is not divisible by m, while E_P=mn. Let K be the number of proper nonempty ideals, and
  D(t)=product_{proper nonempty I}(1-t^{|E_I|}).
The rational function H(t)=(1-t^{mn}) G_P((t^{1+mr d_x})_x) has the expression P(t)/D(t) with P(t) in Z[t]. Indeed, the ideal-chain formula for H excludes the full ideal; a factor t^E/(1-t^E) is t^E/(1-t^E) for E>0 and -1/(1-t^{-E}) for E<0, so multiplying by D clears denominators without negative powers. If xi is a primitive mn-th root of unity, none of the proper denominators vanishes, and Z=1, Z_e=xi^{|S_e|}, since d(S_e)=0. Equation (U) gives
  P(xi)=D(xi) / product_e (1-xi^{|S_e|}) != 0.                              (C)
The same holds for any primitive m*k-th root with k dividing n, since m*k divides mn and no E_I is divisible by m. In particular P is a nonzero polynomial. For m=1 the empty products give P=1.

Consequences:
* For each fixed P,n, nonvanishing at q^{-1/m} holds for all but finitely many real q>1, hence for all but finitely many actual residue cardinalities. The uniform rational function has a genuine simple boundary pole divisor after adjoining q^(1/m). This proves the generic version of all of Conj. 5.3.
* Explicit crude bound: each chain C contributes a polynomial of coefficient l1 norm <=2^(K-|C|). Summing over all subsets bounds ||P||_1<=3^K. After removing the maximal t-power divisor its constant coefficient is a nonzero integer. Hence P(t)!=0 for 0<t<1/(3^K+1), and all q>(3^K+1)^m are unconditionally safe. This bound is only effective, not claimed sharp.
* There is a much stronger arithmetic exclusion below; possible exceptional real roots need not be near 1.

## 4. Cyclotomic arithmetic exclusion
Let q=p^f, p prime, f>=1, g=gcd(m,f), d=m/g, a=f/g. The primitive polynomial p^a t^d-1 is irreducible over Q: the root p^{-a/d} has p-adic valuation -a/d, so its extension degree is a multiple of d (a,d coprime), and the degree is at most d. If P(q^-1/m)=0 then by Gauss's lemma this primitive polynomial divides P in Z[t].

For any k|n, let xi have order M=m*k. Equation (C) gives a nonzero algebraic integer P(xi) whose norm has prime divisors only among primes dividing M: the norm of every factor 1-xi^u, nonzero, has this property, and the quotient in (C) is integral. But the norm of p^a xi^d-1 has absolute value Phi_{g*k}(p^a)^(phi(M)/phi(g*k)), since xi^d has order g*k (Phi is the usual cyclotomic polynomial). Divisibility in Z[xi] forces
  every prime divisor of Phi_{g*k}(p^a) divides m*k, for every k|n.          (A)
Thus one prime outside m*k for any k disproves a putative cancellation.

In particular, a prime l of multiplicative order f*n for p modulo l has order g*n for p^a. It divides Phi_{g*n}(p^a) and l>f*n>=n. If l does not divide m, (A) fails. By the classical Bang–Zsigmondy theorem there is such a primitive prime divisor of p^{fn}-1 whenever fn>=2, except (p,fn)=(2,6) or fn=2 with p+1 a power of 2. In the nonexceptional cases this proves the simple pole whenever fn>=m, since l>m. In particular it settles all n>=m. For completeness handle the exceptions for n>=m: when fn=2, n=2,f=1,m<=2, the poset is a chain and its rank-one G is a product of nonzero geometric factors. When p=2,fn=6:
- (n,f)=(6,1): g=1; choose k=3 and l=7, order of 2 is 3, with l not dividing m*k for m<=6.
- (n,f)=(3,2): m<=3. If g=1 choose k=3 and l=7 (order of 4 is 3); if g=2 then m=2, choose k=1 and l=3, order of 2 is 2.
- (n,f)=(2,3): m<=2, g=1, choose k=2 and l=3 (order of 8 is 2).
Thus for every graphical tree poset and n>=max(2,m), **the literal Conj. 5.3 is proved at every prime-power q**, subject to independent review of these analytic arguments. The same conclusion holds for fn>=m except possibly the explicitly finite Zsigmondy exceptional triples, or directly whenever (A) fails. No unrestricted all-q statement at n<m is claimed.

One can strengthen (A) by using exact cyclotomic norms in (C), or choosing a smaller cyclotomic order M dividing mn where every proper ideal denominator stays nonzero. For a particular tree and rank the exact polynomial gives a finite algebraic decision algorithm for all remaining q, but not a uniform proof of nonvanishing.

## 5. Scope and remaining question
The nonvanishing problem is now a purely rank-one specialization, not a high-rank quiver calculation. The generic uniform pole statement, fine polar divisor, all-q strip, and all-q first pole for n>=m are established. To finish the literal original uniformly it remains to exclude P(q^-1/m)=0 in the exceptional finite set per P,n, particularly small q and n<m where all cyclotomic prime tests can fail. The rank-one factor can change real sign as q varies, so treating it as positive after meromorphic continuation is not justified. A sign argument for arbitrary branching is not a premise here.

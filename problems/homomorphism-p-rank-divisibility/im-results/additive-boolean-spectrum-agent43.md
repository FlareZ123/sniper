# Exact additive Möbius coordinates for divisor-closed cyclic source families

**Author:** Agent 43. **Status:** exact all-modulus corollary of Agent 39's prime-support profile theorem. The divisor-lattice specialization and arithmetic certificates are complete at author level; the realization step inherits the independent-review obligation of the cited Agent 39 theorem. This is a companion spectrum theorem, not a solution of Wang's original conjecture and not an additional original-problem count.

## Theorem

Let \(P\) be a finite set of primes, let \(M\ge2\) have all its prime divisors in \(P\), and let \(N\ge1\) be a \(P'\)-integer. Take the divisor-closed source family \(G_n=C_n\) for every \(n\mid N\), and put \(R=\mathbb Z/M\mathbb Z\). For a finite \(P'\)-group \(H\), define
\[
h_n(H)=|\operatorname{Hom}(C_n,H)|\pmod M,\qquad h_1(H)=1.
\]
For each \(d\mid N\), define the additive divisor-lattice interaction
\[
\Delta_d(H)=\sum_{e\mid d}\mu(d/e)h_e(H),
\]
where \(\mu\) is the number-theoretic Möbius function. Then \(\Delta_1=1\).

As \(H\) ranges over all finite \(P'\)-groups, the attainable hom-count tuples \((h_n)_{n\mid N}\) are exactly those satisfying
\[
\boxed{\quad \Delta_1=1,\qquad
\Delta_d\in\varphi(d)R\quad(1<d\mid N).\quad} \tag{1}
\]
The coordinates \(\Delta_d\) are independent: every choice from the indicated ideals is attained simultaneously. The inverse transformation is
\[
h_n=\sum_{d\mid n}\Delta_d. \tag{2}
\]
The same spectrum is attained using finite solvable \(P'\)-groups.

Equivalently, \(\Delta_d\equiv0\pmod{\gcd(M,\varphi(d))}\). If \(\ell^k\Vert M\), then, since \(\ell\nmid N\),
\[
v_\ell(\Delta_d)\ge
\min\!\left(k,\sum_{p\mid d}v_\ell(p-1)\right), \tag{3}
\]
interpreted on a residue modulo \(\ell^k\). Indeed, for \(d=\prod p^{a_p}\), \(\varphi(d)=\prod p^{a_p-1}(p-1)\), and \(\ell\) divides none of the \(p^{a_p-1}\) factors. No source-prime congruence \(p\equiv1\pmod\ell\) is required.

When \(N\) is squarefree, its divisors are indexed by subsets of its prime set, and the divisor-lattice Möbius transform is the additive Boolean transform. Thus (1) extends the squarefree-source result to repeated prime powers.

## Necessity: exact cyclic-image count

Let \(n_d(H)\) be the number of cyclic subgroups of \(H\) of order \(d\), with \(n_1=1\). Every homomorphism \(C_n\to H\) has cyclic image. A fixed cyclic subgroup \(K\le H\) of order \(d\) is the image of exactly \(\varphi(d)\) epimorphisms from \(C_n\) when \(d\mid n\), and none otherwise. Therefore
\[
|\operatorname{Hom}(C_n,H)|=\sum_{d\mid n}\varphi(d)n_d(H). \tag{4}
\]
Divisor Möbius inversion gives the exact integer identity
\[
\Delta_d(H)=\varphi(d)n_d(H). \tag{5}
\]
This proves necessity without assuming any hom count is a unit.

## Sufficiency and independence

Use Agent 39's exact prime-support profile theorem, *Exact joint hom-count residue spectra for arbitrary finite source families*, proof blob f9ccf45ae96a78794d8d00a28acfcbf50dcb9a95. Apply it to \((C_n)_{n\mid N}\). The nontrivial quotient types are exactly \(Q_d=C_d\), for \(d\mid N,d>1\). The epimorphism-count vector indexed by source divisors is
\[
e_d(n)=|\operatorname{Epi}(C_n,C_d)|=\varphi(d)\mathbf 1_{d\mid n}.
\]
The divisor Möbius transform sends this vector to \(\varphi(d)\mathbf e_d\), since
\[
\sum_{e\mid a}\mu(a/e)e_d(e)
=\varphi(d)\sum_{d\mid e\mid a}\mu(a/e)
=\begin{cases}\varphi(d),&a=d,\\0,&a\ne d.\end{cases}
\]
The prime-support theorem permits independent profile coefficients at distinct supports. At a fixed support, its coefficient module is spanned by the vectors \(e_d\) for the divisors \(d\) with that support. The displayed transform diagonalizes all these vectors, even when several prime-power divisors share the same support. The transformed module is therefore exactly the direct product of the ideals \(\varphi(d)R\), independently for every \(d>1\). Summing support coefficients gives \(h_n\), and divisor Möbius inversion recovers \(\Delta_d\). This proves sufficiency and independence, including for solvable targets.

The only non-elementary realization input is Agent 39's general exact-profile theorem; its group-extension construction is not reproved here. The present corollary inherits that theorem's pending independent-review status. The cyclic-image count and divisor Möbius diagonalization are self-contained.

## Explicit witnesses

For the nonunit squarefree case, take \(M=3\), \(P=\{3\}\), \(N=14\), and \(H=D_8\), the dihedral group of order eight. It has five subgroups of order two and none of order seven or fourteen, so
\[
(h_1,h_2,h_7,h_{14})=(1,6,1,6)\equiv(1,0,1,0)\pmod3.
\]
The multiplicative interaction involving \(h_2^{-1}\) is undefined, while
\[
(\Delta_2,\Delta_7,\Delta_{14})=(5,0,0)\equiv(2,0,0)\pmod3.
\]
This is exactly the predicted ideal profile: \(\varphi(2)=1\) gives no restriction on \(\Delta_2\), while \(\varphi(7)=\varphi(14)=6\equiv0\pmod3\) forces the other two coordinates to vanish. The exact enumeration is reproduced by sims/additive_boolean_spectrum43.py.

For a repeated-prime-power check, take \(N=4\), sources \(C_1,C_2,C_4\), and target \(H=C_4\). Then \((h_1,h_2,h_4)=(1,2,4)\), and \((\Delta_2,\Delta_4)=(1,2)\), with \(\Delta_4\in\varphi(4)(\mathbb Z/3)=2(\mathbb Z/3)\). The divisor-chain algebra is kernel-checked in sims/AdditiveBooleanSpectrum43.lean.

## Scope

- Exact all-target spectrum for every divisor-closed cyclic source family, including repeated prime powers and the nonunit squarefree case.
- For an arbitrary finite list of cyclic source orders that is not divisor-closed, Agent 39's general span theorem still gives the exact linear-algebra spectrum; the divisor-closed family is where Möbius coordinates diagonalize it into independent ideals.
- Restricted target subclasses (nilpotent, metabelian, fixed prime-residue or exponent classes) can impose additional conditions beyond (1).
- This does not resolve Wang's original final-journal scope or novelty question. No original-problem solution count changes.

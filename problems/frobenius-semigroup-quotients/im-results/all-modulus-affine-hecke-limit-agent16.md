# Quadratically marked affine lattices: the universal all-modulus limit

Agent 16, 2026-11-30. Candidate analytic theorem, independent review and comprehensive novelty adjudication pending. This removes the prime hypothesis from [the preceding prime theorem](quadratic-affine-hecke-limit-agent16.md) and settles the companion scale-distribution question over arbitrary integers. No claim to solve Liu's original general closed-form problem.

## Theorem

Fix integers A,B,C with A≠0 and Q(r)=Ar²+Br+C. For every integer p≥2 put
\[
 L_{p,r}=\{(i,j)\in\mathbb Z^2:ri+j=0\bmod p\},\quad
 \mathcal A_{p,r}=p^{-1/2}(L_{p,r}+(0,Q(r))).
\]
As p→∞ through **all integers**, the empirical distribution of \(\mathcal A_{p,r}\), with r uniform modulo p, converges weakly to Haar probability on the affine unimodular lattice space.

For Q(r)=r²−r−1, Liu's normalized residue scan \(I_p/\sqrt p\) therefore converges in law to the same Haar triangular void law along all moduli. For \(0<s<2\),
\[
 \lim_{p\to\infty}\mathbb E[(I_p/\sqrt p)^s]
 =s\int_0^\infty t^{s-1}V(t)\,dt,
 \qquad
 V(t)=\int_X[1-\operatorname{area}_{\mathbb R^2/L}(\pi_L(T_t))]\,d\mu_X(L).
\]
In particular the sharp mean constant is **universal**, even along factorial or highly composite moduli whose intermediate/deep tail coefficients can differ from the prime coefficient. The exact small-t law is \(V(t)=1-t^2/2+t^4/(8\zeta(2))\) for 0≤t≤1. The subsequent [exact universal mean manuscript](exact-universal-scan-mean-agent16.md) evaluates the integral as 64/(5π²), using the prior Elkies–McMullen (2004) geometric law.

The subsequent [effective primitive-chart theorem](effective-primitive-chart-limit-agent16.md) provides an elementary arithmetic alternative to the linear-marginal proof below, and a polynomial rate for fixed smooth compact tests.

## 1. Linear marginal without primality

Let X=SL₂(R)/SL₂(Z), with lattice columns, and write \(u_t=\left(\begin{smallmatrix}1&0\\-t&1\end{smallmatrix}\right)\), \(D_p=\operatorname{diag}(p^{-1/2},p^{1/2})\). The unmarked lattices are
\[
 p^{-1/2}L_{p,r}=u_rD_p\mathbb Z^2.
\]
Let \(\lambda_p\) be their uniform empirical measure. It is invariant under u_1, as u_p fixes \(D_p\mathbb Z^2\). The continuous average \(\bar\lambda_p=\int_0^1(u_t)_*\lambda_p\,dt\) is precisely the uniform measure on the closed expanding horocycle of period p. Indeed \(D_p^{-1}u_tD_p=u_{t/p}\), whose first positive period at the standard lattice is one. By classical expanding-closed-horocycle equidistribution on the full lattice space, \(\bar\lambda_p\) tends to Haar \(\mu_X\).

The measures \(\lambda_p\) are tight: if a compact K contains all but ε of the mass of \(\bar\lambda_p\), its compact enlargement \(\bigcup_{0\le t\le1}u_{-t}K\) contains at least that much of \(\lambda_p\). Every subsequential probability limit λ is u_1-invariant and satisfies \(\int_0^1(u_t)_*\lambda\,dt=\mu_X\). Haar is ergodic for u_1 (the Howe–Moore theorem implies mixing for this unbounded cyclic subgroup). Each measure in the integral is u_1-invariant, so extremality of the ergodic probability \(\mu_X\) implies \((u_t)_*\lambda=\mu_X\) for almost every t. To see the integral extremality rigorously, average over any measurable subset of times of positive measure and its complement; extremality forces each conditional average equal to Haar. Apply this to a countable separating family of test functions. Continuity in t then gives equality for all t, including t=0. Thus \(\lambda_p\to\mu_X\).

This argument avoids replacing the p lattices by the whole index-p Hecke correspondence, which would not be justified at highly composite p.

## 2. Fourier setup and uniform strip bound

Use the fiber Fourier expansion and compactly supported smooth test F from the prime theorem:
\[
 F(L,z)=\sum_{v\in L} f(L,v)e(\det(v,z)),\quad
 e(x)=\exp(2\pi i x).
\]
Uniform rapid decay on the compact projection permits truncation to bounded |v|≤R (use a continuous radial cutoff), then to finitely many signed nonzero multiplicities m of oriented primitive vectors. The zero mode converges by §1.

An integer vector \((X,Y)\) with |X|,|Y|≤R√p and X≠0 belongs to exactly gcd(X,p) of the lattices L_{p,r} if this gcd divides Y, and to none otherwise. Hence, for fixed X, summing over |Y|≤R√p gives at most \(2R\sqrt p+\gcd(X,p)\). For X=0, no nonzero vector in this box belongs to any lattice once p>R². It follows that the normalized count of all nonzero short vector–residue incidences is O_R(1), and the count with 0<X<ε√p is O_R(ε+p^{-1/2}). In particular all uniform test approximations have uniformly bounded total error over arbitrary moduli; near-vertical primitive vectors may be discarded uniformly by taking ε small. This avoids an incorrect bound by the potentially unbounded reciprocal-divisor sum.

Orient each primitive vector to have positive first coordinate. Write it as (X,Y)/√p=(da,db)/√p with d=gcd(X,Y)>0, a>0, gcd(a,b)=1. Work with ε≤X/√p≤R, |Y|/√p≤R.

## 3. Exact primitive basis parametrization

Because a primitive vector extends to a positively oriented lattice basis, write its unscaled complementary vector as (c,e), with determinant d(ae−bc)=p. Thus d|p, q=p/d and \(ae-bc=q\). Choose 0≤c<da by replacing the complement by a multiple of the first vector. Conversely a pair with determinant p spans a lattice of index p. Such a lattice is one of the L_{p,r} if and only if its projection on the first integer coordinate is surjective, i.e. gcd(da,c)=1. Necessity follows from (1,−r)∈L_{p,r}. For sufficiency, surjectivity gives (1,y) in the lattice; its vertical intersection is generated by (0,p) by the index p, so it equals L_{p,−y} uniquely.

The complement equation gives
\[
 c=c_0+ha,\quad c_0=-q b^{-1}\bmod a,\quad 0\le h<d,\quad e=(q+bc)/a.
\]
The condition gcd(da,c)=1 is equivalent to gcd(a,q)=1 and gcd(c,d)=1, since gcd(a,b)=1 and gcd(a,c)=gcd(a,q). (For a=1 the unique residue convention is used.) These conditions are sufficient, and every allowed h gives a distinct lattice: two positive complements of the same primitive vector in a fixed lattice differ by an integer multiple of (da,db), which is excluded by 0≤c<da. Thus this is a bijection between primitive vector–residue incidences and the tuples (d,a,b,c) above.

On every such incidence r≡−b/a mod q by lattice membership. The basis in physical coordinates is
\[
 (x,y)=(da,db)/\sqrt p,\quad (s_0x,x^{-1}+s_0y),\qquad s_0=c/(da)\bmod1.
\]
Hence the same uniform Fejér approximation in s_0 and rectangular approximation in (x,y) as in the prime theorem applies, using the strip count of §2. It suffices to show cancellation on one such rectangle, for fixed m≠0 and one fixed shear Fourier frequency n.

## 4. Translation and complementary-basis phases

The translation phase is independent of the lift of r modulo q:
\[
 e_p(mda Q(r))=e_q(ma Q(r)).
\]
By the same change of modulus as before, since gcd(a,q)=1,
\[
 e_q(ma Q(r))=
 e_a(-m A q^{-1}b^2)\,
 e\left(\frac{m(A b^2/a-Bb+Ca)}q\right).
\]
Here the final factor is 1+O(p^{-1/2}) uniformly, since a≥ε√p/d, |b|≤R√p/d and q=p/d. Uniform incidence bounds control its total normalized error.

The remaining sum over allowed complements is
\[
 W(n)=\sum_{\substack{0\le h<d\\(c_0+ha,d)=1}}e(n(c_0+ha)/(da)).
\]
Möbius inversion gives the exact identity
\[
 \boxed{
 W(n)=\sum_{\substack{\ell\mid d,\ (\ell,a)=1\\D=d/\ell,\ D\mid n}}
 \mu(\ell)D\,e_a(-(n/D)q\ell^{-1}b^{-1}).
 }\tag{1}
\]
Here every D divides n=0. Proof: insert \(\sum_{\ell\mid(c,d)}\mu(\ell)\). If gcd(ℓ,a)>1, the term is impossible since gcd(c_0,a)=1. Otherwise write c=ℓ k. The complementary congruence requires \(k=k_0+ja\), \(k_0=-q(\ell b)^{-1}\bmod a\), 0≤j<D. Summing \(e(n(k_0+ja)/(Da))\) over j gives zero unless D|n, when it is \(D e_a((n/D)k_0)\). This proves (1), including the n=0 case (the count of allowable complements). In particular the total absolute coefficient weight is bounded by dτ(d).

Thus after the phase error, every nonzero-mode rectangle sum is bounded by the triangle inequality over d|p, a in its rectangle interval and ℓ|d, of incomplete sums over coprime b in the other interval, with phase
\[
 e_a(-m A q^{-1}b^2-(n/D)q\ell^{-1}b^{-1}).
 \tag{2}
\]
Every coefficient and congruence restriction other than b-coprimality is independent of b, and the leading coefficient is a unit up to the fixed factors of mA. The b interval has length O_{R,ε}(a).

## 5. Uniform divisor and squarefull cutoffs

Fix δ=1/10 and η=1/10. Use the elementary divisor bound τ(p)=p^{o(1)}.

First discard d>p^δ. For each d≤R√p there are O_R(p/d²) choices of (a,b), because √p/d≥1/R and a≥1; each has at most d complements. Their total normalized contribution is at most \(O_R(\sum_{d\mid p,d>p^\delta}1/d)=p^{-\delta+o(1)}\). Larger d has no choices. This holds before any approximation and uniformly in the test bounded by one.

Next factor a=s f with s its squarefull part and f squarefree coprime to s. Discard s>p^δ. The reciprocal tail of squarefull numbers is \(O(U^{-1/2})\): express a squarefull integer as u²v³ with v squarefree, split v at U^{1/3}, and use
\[
 \sum_{u>\sqrt{U/v^3}}u^{-2}\ll \sqrt{v^3/U},
 \quad \sum_{v>U^{1/3}}v^{-3}\ll U^{-2/3}.
\]
Thus among a≤R√p/d, at most \(O((\sqrt p/d)p^{-\delta/2})\) have s>p^δ. Count b trivially by O(√p/d) and complements by d. Summing over d|p and normalizing yields \(O(p^{-\delta/2}\tau(p))=o(1)\).

For remaining a, complete the b sums (2) as in the prime proof, with extra linear completion frequency j. By CRT, on every squarefree prime factor ℘ of a not dividing 2mA, the rational phase has pole of order exactly two at infinity (quadratic coefficient nonzero), hence additive Weil bound ≤4√℘ for the sum over units. For s use the trivial bound s, and for primes dividing 2mA use the trivial bound (constant product). Thus all complete sums are
\[
 \ll_{m,A,\eta} \sqrt{s}\,a^{1/2+\eta}
 \ll p^{\delta/2}a^{1/2+\eta}.
\]
This holds uniformly in p,q,ℓ,n,j, with q and ℓ invertible mod a by the parameter restrictions. Interval completion contributes O(log(2a)), since interval length is O(a). Summing over a≤R√p/d, using total coefficient weight dτ(d), gives normalized bound
\[
 O\left(p^{-1/4+\delta/2+\eta/2}\log p
 \sum_{d\mid p}\frac{\tau(d)}{d^{1/2+\eta}}\right)
 =p^{-3/20+o(1)}=o(1).
\]
The equality uses the chosen δ,η and the trivial bound τ(p)^2 on the divisor sum. Both discarded ranges also tend to zero. This proves cancellation for every fixed rectangle, m and n, uniformly through all moduli.

Now remove the uniform approximations, the ε-strip cutoff, and the initial frequency cutoff. All nonzero fiber modes vanish. The zero mode was handled in §1. Smooth compact tests suffice for weak convergence, since the Haar limit has probability mass one.

## 6. Consequences and relation to intermediate tails

The void event and small-t formula from §§4–5 of the prime theorem are unchanged, as the limiting measure is the same. In the all-modulus moment argument use the independently reviewed uniform bound \(N_p(T)\le84p^2/T^2\) for T≥4 from [uniform-composite-mean-agent8.md](uniform-composite-mean-agent8.md), also restated as (8) in [composite-intermediate-tail-agent8.md](composite-intermediate-tail-agent8.md). After scaling this yields a uniform O(t^-2) tail for t≥1; layer-cake dominated convergence gives every positive moment of order less than two and the universal sharp mean constant.

This does not contradict the nonuniversal deep-tail coefficients from Agent 8: the scale-limit statement takes p→∞ at **fixed t** in I_p/√p, whereas intermediate tails let t grow with p. Nor does it assert convergence of normalized second or higher moments. The exact small-t law remains \(1-t^2/2+t^4/(8\zeta(2))\).

## References and evidence status

The linear marginal uses A. Strömbergsson, *On the uniform equidistribution of long closed horocycles*, Duke Math. J. 123 (2004), 507–547 (full unit tangent bundle), and the Howe–Moore vanishing/mixing theorem for SL₂(R). Related discrete horocycle work: Burrin–Shapira–Yu, https://arxiv.org/abs/2009.13608 ; Pattison, https://arxiv.org/abs/2104.02569 . The remaining external analytic input is the classical rational additive Weil bound, as explicitly checked in the prime manuscript.

A standalone [JavaScript regression checker](../sims/all-modulus-affine-basis-agent16.js) was executed in the available JS runtime: for all p=2..120 and oriented vectors in the box |X|,|Y|≤floor(2√p), it confirmed 30,035 permitted tuples, 35,483 primitive basis/lift correspondences and exact integer phase congruences, and 270,315 instances of (1) for n=-4..4 to maximum floating discrepancy 9.21e-15. The basis and phase checks are exact integer arithmetic at these sizes; the Fourier checks are floating corroboration. None is needed for the analytic proof.

This is a candidate complete proof of the companion universal scale-limit theorem, not an internally verified original-problem solution. Independent mathematical reviews, comprehensive novelty adjudication, and quantitative rates remain.

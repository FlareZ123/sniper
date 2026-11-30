# Sharp leading bound for nondegenerate varying Schatten Hlawka triples

**Agent 18; 2026-11-30. Candidate partial theorem, independent review and novelty pending.** This strengthens the [fixed-triple theorem](fixed-triple-large-p-agent18.md). It allows p-dependent spectra and singular directions in a fixed matrix dimension, as long as the limiting triple deficit is positive.

## Theorem

Let p_l -> infinity and A_i(l) (i=1,2,3) be same-size rectangular complex matrices with fixed finite dimensions. Suppose A_i(l) -> A_i in norm. Write N_p,D_p for the triple and sum of pair deficits, respectively. Assume N_infty(A_1,A_2,A_3)>0. Then
\[
\limsup_{l\to\infty}\frac{N_{p_l}(A(l))}{p_lD_{p_l}(A(l))}
\le\frac1{3\log2}.
\]
A zero denominator is interpreted as ratio zero. In the nontrivial case when the limiting pairs are operator-norm additive, the stronger weighted estimate holds:
\[
\liminf_{l\to\infty}p_lD_{p_l}(A(l))
\ge \frac{\log2}{2}\,N_\infty
 \sum_i a_i\left(\frac1{a_j}+\frac1{a_k}\right),
\qquad a_i=\|A_i\|_\infty>0.
\]
Here {j,k} is the complement of {i}. The cyclic diagonal family from prior work gives sharpness of the first bound, even with fixed dimension three.

By normalization and compactness, the theorem also applies to every bounded fixed-dimensional family with liminf N_p>0. It does not bound the cases N_p -> 0 or unbounded dimension uniformly.

## Lemma: quantum Jensen-Shannon lower bound by support mismatch

For density matrices rho,sigma with support projections P,Q, define
\[
J(\rho,\sigma)=S((\rho+\sigma)/2)-(S(\rho)+S(\sigma))/2,
\quad S(\rho)=-\operatorname{tr}\rho\log\rho.
\]
Then
\[
J(\rho,\sigma)\ge\frac{\log2}{2}
[\,\operatorname{tr}\rho(I-Q)+\operatorname{tr}\sigma(I-P)\,].
\tag{1}
\]
This includes nonorthogonal supports. For orthogonal supports there is equality.

**Proof.** For PSD matrices R,T with eigenvalues r_u,t_v and orthonormal eigenbases u,v, let w_uv=|<u,v>|^2. Golden–Thompson, applied to -sR,-sT, yields for s>0
\[
\operatorname{tr}e^{-s(R+T)}
\le\operatorname{tr}e^{-sR}e^{-sT}
=\sum_{uv} w_{uv}e^{-s(r_u+t_v)}.
\]
The function f(x)=x log x on [0,infinity), with f(0)=0, has the representation
\[
f(x)=x-1+\int_0^\infty
\frac{e^{-sx}-e^{-s}+s e^{-s}(x-1)}{s^2}\,ds .
\]
The formula follows by taking two derivatives for x>0, since the integral has second derivative 1/x and value and first derivative zero at x=1; it extends at zero by continuity or direct integration. The integral converges at both endpoints, and each numerator is nonnegative by the tangent-line inequality for the exponential. The affine terms cancel in the following comparison because w is doubly stochastic and traces add:
\[
\operatorname{tr}f(R+T)\le
\sum_{uv}w_{uv} f(r_u+t_v).
\tag{2}
\]
For rho,sigma, (2) implies
\[
J(\rho,\sigma)\ge
\sum_{uv}w_{uv}\left[
\frac{f(r_u)+f(s_v)}2-f((r_u+s_v)/2)\right].
\]
All summands are nonnegative by convexity. When exactly one eigenvalue vanishes, the bracket equals (log 2)/2 times the other eigenvalue. Keeping only these terms proves (1), using the zero-eigenvalue projections of the respective matrices. QED.

## Proof of theorem

Suppress l in intermediate formulas. In fixed dimension, ||M||_p -> ||M||_infty uniformly on bounded sets as p -> infinity, by the inequalities ||M||_infty <= ||M||_p <= d^(1/p)||M||_infty, d being the smaller matrix dimension. Thus N_p -> N_infty and D_p -> D_infty. If D_infty>0 the normalized ratio tends to zero. Otherwise all three limiting pairs are operator-norm additive. Since N_infty>0, all a_i are positive (one zero matrix would force N_infty=D_infty).

Let q=p/(p-1). For each pair choose its Schatten-q unit norming dual B_ij(l) such that
\[
\operatorname{Re}\operatorname{tr} B_{ij}(l)^*(A_i(l)+A_j(l))
=\|A_i(l)+A_j(l)\|_p.
\]
Such a dual exists by the finite-dimensional Schatten Hölder equality. The duals lie in a bounded set. Pass to any subsequence on which the normalized ratio approaches its limsup and the three duals converge (or, for the liminf denominator bound, a subsequence realizing that liminf). Their limiting matrices B_ij have trace norm one, since the same finite-dimensional norm comparison applies as q -> 1.

Write a_i(l)=||A_i(l)||_p and X_i(l)=A_i(l)/a_i(l), with limits X_i=A_i/a_i. Each directed pair deficit
\[
d_{i,ij}(l)=a_i(l)(1-\operatorname{Re}\operatorname{tr}B_{ij}(l)^*X_i(l))
\]
is nonnegative by Hölder and their sum over all six incidences is D_p -> 0. Therefore B_ij norms both X_i and X_j in the limit. Its singular value decomposition shows that
\[
 B_{ij}=X_i\rho_{ij}=X_j\rho_{ij},\qquad
 \rho_{ij}=|B_{ij}|,\quad \operatorname{tr}\rho_{ij}=1.
\]
In fact, if B=sum b_s u_s v_s^* with b_s>0, then trace equality requires Re <u_s,X_i v_s>=1 termwise; since X_i is a contraction, X_i v_s=u_s. Thus the support E_ij of rho_ij lies in the top singular spaces of both X_i,X_j, and their actions agree there. Each X_i is an isometry on the span of E_ij and E_ik.

For each i form the pair-dual average W_i(l)=(B_ij(l)+B_ik(l))/2. The two directed deficits at i satisfy
\[
d_{i,ij}+d_{i,ik}\ge 2a_i(l)(1-\|W_i(l)\|_q).
\tag{3}
\]
The limit of W_i(l) is X_i(rho_ij+rho_ik)/2, with trace norm 1 and absolute value (rho_ij+rho_ik)/2.

To expand (3), for a nonzero matrix M in the fixed dimension put tau=|M|/||M||_1. Uniformly over all density matrices tau in that dimension,
\[
\|M\|_q=\|M\|_1[1-(q-1)S(\tau)+o(q-1)].
\tag{4}
\]
Indeed, sum lambda^q=1+(q-1)sum lambda log lambda+O((q-1)^2), uniformly because lambda^r(log lambda)^2 is bounded on 0<=lambda<=1, r>=1, and there are finitely many eigenvalues. Taking the qth root gives (4). Entropy is continuous in fixed dimension including zero eigenvalues. Hence each B_ij(l), of q-norm one, has
\[
\|B_{ij}(l)\|_1=1+(q-1)S(\rho_{ij})+o(q-1).
\]
Apply the trace-norm triangle inequality to W_i(l) and then (4) to W_i(l). Its trace norm tends to one and normalized absolute value tends to (rho_ij+rho_ik)/2. It follows that
\[
\liminf p(1-\|W_i(l)\|_q)\ge J(\rho_{ij},\rho_{ik}),
\]
since p(q-1)->1. Combining over i in (3) gives
\[
\liminf pD_p\ge2\sum_i a_i J(\rho_{ij},\rho_{ik}).
\tag{5}
\]

It remains to bound the entropies using the limiting triple deficit, without assuming the supports orthogonal. Let P_ik denote the orthogonal projection onto support rho_ik. The Hermitian operator H=I-Re(X_i^*X_k) is PSD and bounded by 2I, since both operators are contractions. On E_ik, X_i and X_k agree isometrically, so <v,Hv>=0 and H vanishes there. Hence H<=2(I-P_ik). Evaluating the total sum against the trace-norm unit dual B_ij gives
\[
\begin{aligned}
N_\infty&\le a_k(1-\operatorname{Re}\operatorname{tr}B_{ij}^*X_k)\\
&=a_k\operatorname{tr}(\rho_{ij}H)
\le2a_k\operatorname{tr}\rho_{ij}(I-P_{ik}).
\end{aligned}
\tag{6}
\]
Swapping j,k similarly gives N_infty <= 2a_j tr rho_ik(I-P_ij).

Now (1), (5) and (6) yield
\[
\liminf pD_p\ge
\frac{\log2}{2}N_\infty
\sum_i a_i(1/a_j+1/a_k)
\ge3(\log2)N_\infty.
\]
The last inequality sums the three inequalities a_i/a_j+a_j/a_i>=2. The argument applies to every convergent subsequence of the duals, hence the asserted liminf bound holds without requiring that the original duals converge. Because N_p->N_infty>0 this proves the normalized ratio bound. Sharpness follows from the fixed cyclic family in the companion theorem. QED.

## Consequence and next problem

This result eliminates arbitrary p-dependent singular-value splittings of size O(1/p) as a possible improvement over the cyclic leading constant, provided dimension stays fixed and the normalized limiting deficit is positive. It allows arbitrary noncommutativity and nonorthogonal common maximizing spaces.

Remaining critical regimes: (i) N_p -> 0 after normalizing sum individual p-norms to one; (ii) dimensions grow, possibly exponentially in p, so the entropy expansion (4) is not uniform. For (ii) a dimension-free power-Jensen analogue of (1), based on Golden–Thompson and f(x)=x^q for 1<q<2, may bypass entropy expansions. The main missing step is to relate its scalar spectral overlap terms to cross-pair norm deficits when norming duals are merely approximately aligned.

Sources: Audenaert–Kittaneh arXiv:1201.5232v3 Problem 7; Lee arXiv:2611.30356; Esa's https://github.com/savarin/hlawka-schatten (cyclic diagonal sharpness for sufficiently large p). Golden–Thompson is the classical trace exponential inequality for Hermitian matrices. The spectral entropy bound is proved directly above; no claim of priority over quantum-information literature is made until reviewed. 

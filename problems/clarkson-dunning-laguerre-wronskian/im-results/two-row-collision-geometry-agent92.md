# All two-row Laguerre discriminants are real-rooted in the parameter; transverse collisions and exact real-zero census

Agent 92, 12 December 2026. **Author-level extension, independent review and external priority pending; no additional original count.** The exact residual-resultant factorization and triple-root criterion were independently established by Agent 70 during this invocation: [two-row-discriminant-agent70.md](two-row-discriminant-agent70.md), frozen blob `1a3d5ff3b4156a4c1e7ba4908bbc44566764bfd2`. Credit that prior repository result. Here we resolve its residual polynomial's degree, real-rootedness, collision geometry and all-parameter real-zero census, beyond the rectangular case. The appendix independently accepts A108's original rectangular-discriminant proof.

## 1. Statement

Let p_k(z;alpha)=(-1)^k k! L_k^(alpha)(z) be monic Laguerre polynomials. Take integers r>s>=1, d=r-s, N=r+s-1, and W=(p_r' p_s-p_r p_s')/d, the monic Wronskian of lambda=(r-1,s). Define the associated polynomials
- U_0=1, U_1=z-(2s+alpha+3);
- U_(h+1)=(z-(2(s+h+1)+alpha+1))U_h-(s+h+1)(s+h+1+alpha)U_(h-1), h>=1.

Put S(alpha)=Res_z(p_s,U_(d-1)), using the product convention for monic first argument. For d=1, S=1.

**Theorem A.** S is nonzero and has degree exactly floor(s(d-1)/2). Every zero of S is real and strictly greater than -s. At a zero alpha_0, all common zeros of p_s and U_(d-1) are positive and simple as zeros in z. Every such common root is a *transverse crossing* of the two analytic root branches as alpha varies; its local contribution to the order of S at alpha_0 is exactly one. Thus multiplicity of a parameter root of S is exactly the number of simultaneous distinct crossings. No assertion that these distinct crossings must occur at distinct parameters is needed.

In particular, by A70's factorization,
```
Disc_z(W)=(-1)^s C (alpha+1)
             prod_{j=2}^s (alpha+j)^(4j-4)
             prod_{j=s+1}^r (alpha+j)^(j-2) S(alpha)^2,
C=d^(-(r+s)) prod_{j=1}^r j^j prod_{j=1}^s j^(3j)>0.
```
All parameter roots of the full discriminant are real. Its degree is binom(N,2)-epsilon, where epsilon=1 if r,s are both odd, and zero otherwise. Every nonzero multiple root of W is a positive triple root at a real parameter alpha>-s. At each such collision the p_r and p_s root branches are transverse and the three Wronskian roots split at scale |alpha-alpha_0|^(1/3), with one real and two nonreal roots on either side for real alpha. In the gap-two case d=2, all floor(s/2) roots of S are simple, with the stronger lower bound -s+1.

**Theorem B (all real parameters).** For lambda=(r-1,s), give each cell (i,c) in its two-row Young diagram the parameter t(i,c)=i-c-2. At any real alpha, define
```
N_+(alpha) = sum_{t(i,c)<alpha} (-1)^(i+1)
             - #{(i,c): t(i,c)=alpha and i even},
N_-(alpha) = sum_{t(i,c)>alpha} (-1)^(c+1)
             - #{(i,c): t(i,c)=alpha and c even},
N_0(alpha) = max({i*c: t(i,c)=alpha} union {0}).
```
These are respectively the number of distinct positive roots, the number of negative roots (all simple), and the multiplicity at zero. Let v be the multiplicity of alpha as a root of S (zero if S(alpha)!=0). The number of positive roots counted with multiplicity is N_+(alpha)+2v, and the number of nonreal roots counted with multiplicity is N-N_0-N_--N_+-2v. These formulas cover simultaneous origin/non-origin coalescences and all negative-integer parameters. For example for alpha>-1 the distinct positive count is d-1 and there are no negative roots, even at exceptional alpha with triple roots.

## 2. Resultant and degree bound

For convenience reconstruct the algebraic bridge to A70. The Laguerre equation and recurrence are
```
z p_k''+(alpha+1-z)p_k'+k p_k=0,
p_(k+1)=(z-2k-alpha-1)p_k-k(k+alpha)p_(k-1).
```
Thus z W'+(alpha+1-z)W=-p_r p_s. Multiplying at roots of W, using monicity and the discriminant/resultant definitions, gives
```
W(0) Disc(W)=(-1)^(r-1) d^(-(r+s))
             Disc(p_r) Disc(p_s) Res(p_s,p_r)^2.
```
Indeed at a p_s-root W=-p_s' p_r/d, at a p_r-root W=p_s p_r'/d; the total sign exponent is binom(N,2)+binom(r,2)+binom(s,2)+s+rs+N(r+s), congruent to r-1. From the recurrence p_r is congruent to p_(s+1) U_(d-1) mod p_s. Multiplicativity and evaluation at consecutive roots yield
```
Res(p_s,p_r)=(-1)^(s(s+1)/2) prod_{j=1}^s [j(alpha+j)]^j S(alpha).
```
The scalar identity z p_k'=k p_k+k(k+alpha)p_(k-1) then gives Disc(p_k)=prod_{j=1}^k j^j(alpha+j)^(j-1). Also W(0)=(-1)^N prod_{j=1}^s(alpha+j) prod_{j=2}^r(alpha+j), by the constant and linear Laguerre coefficients. Clearing denominators establishes all identities polynomially for complex alpha. Substitution gives the stated factorization. The sum of explicit origin exponents is binom(N,2)-s(d-1).

The key degree bound does not require the full discriminant theorem. Write alpha=A tending to positive infinity and z=A+sqrt(A)y. The scaled monic p_k, A^(-k/2)p_k(A+sqrt(A)y;A), satisfy recurrence with diagonal (2k+1)/sqrt(A) and subdiagonal k(1+k/A). They converge coefficientwise to the monic probabilists' Hermite polynomials He_k, recurrence He_(k+1)=y He_k-k He_(k-1). Likewise the scaled U_h converge to V_h given by the same trailing recurrence with zero diagonal and subdiagonal s+h+1. Both limiting families are characteristic polynomials of real symmetric tridiagonal matrices with strictly positive offdiagonal entries; their roots are real, simple and symmetric about zero (a simple zero at zero exactly in odd degree). Roots of the scaled original polynomials remain bounded. Since S is a product over s(d-1) differences between their unscaled roots, S(A)=O(A^(s(d-1)/2)). Thus deg S<=floor(s(d-1)/2), provided S is not identically zero. At alpha=-r, p_r=z^r and p_s(0)!=0, so Res(p_s,p_r)!=0 and S is nonzero by the factorization above.

## 3. Crossing argument saturates the degree

Assume d>=2; otherwise there is nothing to prove for S. For every real alpha>=-s, U_(d-1) is the characteristic polynomial of the symmetric Jacobi block with indices i=s+1,...,r-1, diagonal alpha+2i+1 and offdiagonal sqrt(i(i+alpha)) between indices i-1,i. This block is positive definite: it is LL^T where the rectangular bidiagonal L has entries sqrt(i) in column i-1 and sqrt(i+alpha+1) in column i of row i, columns s,...,r-1. These diagonal entries are positive and give full row rank. Offdiagonal entries of the block are positive, so each eigenvalue is simple by the elementary recurrence for an eigenvector (its first entry determines all entries; a zero first entry forces the zero vector). Let u_1(alpha)<...<u_(d-1)(alpha) be its positive, real-analytic root branches, continuous down to alpha=-s.

At alpha sufficiently large, p_s has s positive simple roots, either by its positive-definite Jacobi matrix or by the Hermite scaling. Follow each ordered positive branch b_i(alpha) backward as long as it stays positive. At every nonzero z, the Laguerre ODE is regular, so no Laguerre polynomial has a multiple root there (initial value uniqueness); analytic implicit continuation therefore cannot stop at a positive finite root or meet another branch. Monicity bounds roots on compact alpha intervals. More explicitly, on a compact interval ending at any candidate lower endpoint the possible limiting roots form a finite set; continuity forces a unique limit (otherwise the continuous branch passes between disjoint small root neighborhoods), and a positive limit allows continuation. Since p_s(z;-s)=z^s, each branch reaches zero at a parameter a_i>=-s, or tends to zero as alpha decreases to -s. Its domain contains (a_i,infinity); at the birth endpoint its limit is zero. Hence for every tail branch u_j, b_i-u_j is negative near that endpoint.

As alpha tends to infinity, scaled b_i converge in order to the s roots of He_s, and scaled u_j to the d-1 roots of V_(d-1). These two limiting spectra have **no common nonzero root**. Indeed the recurrence modulo He_s implies He_r=He_(s+1)V_(d-1) at a root of He_s. A common nonzero root would be shared by two distinct Hermite polynomials, which is impossible by Schur's classical irreducibility theorem: physicists' H_(2k) and H_(2k+1)/x are irreducible over Q; the even and odd case with the same resulting degree cannot agree up to scale, as their next-to-leading coefficients differ. The probabilists' normalization is obtained by the same fixed argument scaling for all degrees. See García-Ferrero–Gómez-Ullate, arXiv:1408.0883, Lemma 3.1, and the irreducibility theorem as stated by Laishram–Shorey, J. Number Theory (2016), article PII S0022314X16000664.

Both spectra are symmetric. The only possible tie is the single zero-zero pair when both s and d-1 are odd. Thus the number of ordered pairs (i,j) with limiting He_s root strictly greater than limiting V root is exactly K=floor(s(d-1)/2): reversal of both spectra exchanges strict greater and strict less, with one tie iff the product is odd.

Every one of these K pairs has b_i-u_j<0 at its birth and >0 for sufficiently large alpha, so it has at least one zero at a real alpha>-s, at a positive common root z. The multiplicities of S at these parameter values total at least K, even if several pairs cross at one parameter. To see this without any assumption of generic simplicity of S, use the local analytic factors: each common positive root of p_s and U is simple in z, and near it their linear factors have analytic roots b_i and u_j. The resultant contains the factor u_j-b_i or its negative, with the other cross differences nonzero except at other distinct common roots. There are no other shared roots at those parameters that can cause cancellation, since a resultant is a product, not a quotient. At a parameter with origin multiplicity in p_s, the tail roots are all positive, so the origin factor's contribution is a nonvanishing analytic factor; equivalently compute the resultant using the monic tail as first argument, a product of the analytic functions p_s(u_j). Different crossing pairs at a parameter have distinct z values, because both positive-root spectra are simple and no two prefix branches can meet at a positive root.

The degree upper bound K now forces equality. Every chosen pair crosses exactly once, with a first-order zero of its difference. No other roots of S exist, real or complex, and no other positive common-root pair exists. Every positive common root at any parameter is therefore a transverse crossing and every root of S is real >-s. At these parameter values every U root is positive, which establishes the claim about all shared roots. This argument also handles integer alpha where p_s has a multiple zero at the origin.

For d=2 the tail is a single linear root, so two distinct pairs cannot collide simultaneously; S=(-1)^s p_s(alpha+2s+3) is simple-rooted. An elementary strengthened bound follows without Hermite: set F_0=F_1=1 and F_(j+1)=F_j-c_j(alpha+j)F_(j-1) for c_j=j/[4(s-j+1)(s-j+2)]>0, 1<=j<s, obtained by normalizing the leading principal determinants at z=alpha+2s+3 by their positive diagonal products. Then F_j has degree floor(j/2), leading sign (-1)^floor(j/2), simple real roots all >-(j-1). Induct: at a root of F_j, alpha+j>0 and F_(j+1) has opposite sign to F_(j-1); the inductive ordering is that the roots of F_(j-1) and F_j alternate, beginning with a root of F_j (and ending with a root of F_j for j even, of F_(j-1) for j odd). F_(j+1)(-j)=F_j(-j)>0 since all preceding recurrence multipliers alpha+i<=0 at alpha=-j. Alternating signs give a root between -j and the first root of F_j and between each consecutive pair; if j odd, the opposite leading sign at infinity gives the last extra root. The degree bound from the recurrence exhausts these intervals. Base F_2 is linear with root >-1. Thus F_s, proportional to S, has all roots >-(s-1).

## 4. Non-origin Wronskian collisions and their local rays

At any nonzero z_0, W=W'=0 implies p_r p_s=0 by the first-order equation, and the simplicity of a nonzero Laguerre root and W=0 force both p_r,p_s to vanish. Conversely a common nonzero root gives W=W'=0 and the right side -p_r p_s has order exactly 2. The derivative term zW' has order one less than W, so W has order exactly 3. The identity z p_s'=s p_s+s(s+alpha)p_(s-1) gives p_(s+1)=-z p_s' at every p_s-root. Consequently at a nonzero p_s-root p_(s+1)!=0, and the congruence p_r=p_(s+1)U mod p_s makes nonzero common roots of p_r,p_s exactly the common roots of U,p_s. Section 3 now implies all such collisions are positive and alpha real >-s.

At a collision, let a(alpha),b(alpha) be the analytic p_r,p_s root branches through z_0, and u(alpha) the associated tail branch. The identity p_r(b)=p_(s+1)(b)U(b) and simple nonzero roots give a-b equal to b-u times a nonvanishing analytic factor. Hence Delta(alpha)=a-b=kappa delta+O(delta^2) with real nonzero kappa, delta=alpha-alpha_0. Put w=z-a(alpha) and factor p_r=w A(w,alpha), p_s=(w+Delta) B(w,alpha), A,B nonvanishing. Direct differentiation gives
```
d W/(AB)=Delta+w(w+Delta)(A'/A-B'/B).
```
At alpha_0,w=0, the log-derivative difference vanishes since A'/A=p_r''/(2p_r')=-(alpha_0+1-z_0)/(2z_0), equally for B. Differentiating the Laguerre equation gives p_r'''/p_r'-p_s'''/p_s'=-(r-s)/z_0 at the common root; hence the w-derivative of A'/A-B'/B at (0,alpha_0) is -d/(3z_0), using A''/A=p_r'''/(3p_r'). Substitution w=|delta|^(1/3)v and division by |delta| gives uniform convergence on compact v-sets to
```
kappa sgn(delta) - d v^3/(3z_0).
```
The three roots are nonzero and simple. Rouche on disjoint circles and root continuity give all three approaching roots; their leading displacement from a(alpha) is the three cube roots of 3z_0 kappa delta/d. For real delta of either sign exactly one is real (complex conjugation and uniqueness in the circle around the real limiting root), the other two nonreal. The positive real root remains positive since z_0>0. This proves the claimed transverse cubic splitting, including simultaneous collisions at distinct z values. It also recovers the local discriminant exponent two per collision from three squared pair differences at scale |delta|^(1/3).

## 5. Real-zero census, including integer parameters

Use the coefficient formula of A5/A108 (also the prior implication of Bonneux–Dunning–Stevens 2020, proved in the repository):
```
[z^q] W=(-1)^(N-q) binom(N,q)
   sum_{nu subset lambda, |nu|=q} (f^nu f^(lambda/nu)/f^lambda)
   prod_{(i,c) in lambda minus nu}(alpha+2+c-i).
```
At alpha_0, the zero-content diagonal consists of consecutive cells (i_t,c_t), t=1,...,p, increasing in both coordinates. Put q_0=0, q_t=i_tc_t, d_t=i_t+c_t-1. Containing the first t diagonal cells forces containment of their smallest rectangle of area q_t; at q_t it is the unique such shape. The coefficient therefore has order at least p-t for q_t<=q<q_(t+1), exactly p-t at q_t. Beyond q_p all coefficients have order >=0. The lower Newton edges have slopes -1/d_t, since d_t increases by two; substitution z=|delta|^(1/d_t)v and division by the minimal power of |delta| gives a two-term limiting polynomial times v^(q_(t-1)). The ratio's sign is sgn(delta)(-1)^(i_t+1), because each shell removes c_t-1 negative-content factors and the coefficient signs differ by (-1)^d_t. Thus the d_t simple nonzero limiting roots lie on the d_t-th root rays of that sign after positive radial rescaling. Rouche gives a unique approaching root in each ray neighborhood. A real limiting root gives a real nearby root by conjugation; nonreal limiting roots give nonreal nearby roots. These scales count all q_p origin roots, and W at alpha_0 has exact multiplicity q_p (the q_p coefficient is nonzero).

When alpha increases through a cell's parameter t(i,c), its shell gains one positive real root if i is odd, loses one if i is even, since a positive ray exists iff the sign above is +1. It gains one negative real root if c is even, loses one if c is odd, because the negative ray exists iff (-1)^(i+c-1)=sgn(delta)(-1)^(i+1). At the parameter itself the approaching roots are at zero, not counted among nonzero roots.

For alpha<-r, all coefficients of both monic scalar Laguerres are strictly positive: the binomial product in the coefficient of z^k contains n-k negative factors for alpha<-n, canceling its sign (-1)^(n-k). Thus p_r p_s>0 on z>0. From the first-order equation (z^(alpha+1)e^(-z)W)'=-z^alpha e^(-z)p_r p_s<0, and the limit at infinity is zero, so W>0 there. The starting positive count is zero. At sufficiently large positive alpha, no negative roots exist: the Hermite scaling of p_r,p_s and derivative factors gives a bounded-coefficient monic degree-N polynomial A^(-N/2)W(A+sqrt(A)y;A), so every W root has positive real part for large A. Non-origin changes in either count can only occur at a real multiple root, because monic continuous coefficients bound roots on compact parameter intervals. By Section 4 such collisions are positive triple roots with one distinct real root on either side and at the collision; hence they change neither distinct real count. In particular every negative root is simple.

Starting from zero positive count on alpha<-r and adding cell gains/losses gives the displayed N_+ formula at a noninteger parameter. At a diagonal parameter use the count just below and remove the shells with i even, which had positive roots below and collapse to zero. Starting from zero negative count at large alpha and reversing gains/losses gives N_-; at the parameter use the count just above and remove the shells with c even. This proves Theorem B. Each residual parameter root of multiplicity v represents v distinct positive triple roots, so counted-with-multiplicity positive zeros add 2v; the remaining degree gives the claimed nonreal census.

Example with simultaneous origin and non-origin collisions at an exceptional integer: r=27,s=25,alpha=-23. The identity p_k^(-j)=z^j p_(k-j)^(j) for k>=j gives W=z^46 W_(4,2)^(23)=z^46 (z-30)^3(z^2-39z+390), using A70's literal example. Thus the residual parameter factor may vanish at an origin-coalescence parameter. Both effects must be retained, rather than assigning every discriminant exponent at a negative integer to the origin.

## 6. Reproducible evidence and priority scope

The arguments above are analytic/algebraic proofs, not a bounded computational extrapolation. [check_two_rows92.py](../sims/check_two_rows92.py) independently evaluates the actual Laguerre recurrence, Wronskian, tail resultant, discriminant, and Sturm counts with exact rational arithmetic. It passed 55 residual resultants (2<=r<=11), 21 full symbolic discriminant identities (r<=7), and 1,065 exact distinct-real-root/origin multiplicity census instances (r<=10, integer and half-integer parameters). Tests are corroboration only. The crucial degree saturation is the crossing count and Schur theorem, not the numerical search. No end-to-end Lean formalization is claimed.

References: García-Ferrero and Gómez-Ullate, *Oscillation theorems for the Wronskian of an arbitrary sequence of eigenfunctions of Schrödinger's equation*, arXiv:1408.0883, Lemmas 3.1–3.2 and discussion of exceptional Laguerre parameters; the former gives the Hermite non-common-zero consequence of Schur, while the latter is about Hermite Wronskians, not real-rootedness of the Laguerre parameter resultant. Laishram and Shorey, *Irreducibility of generalized Hermite–Laguerre polynomials III*, J. Number Theory (2016), article PII S0022314X16000664, explicitly states Schur's irreducibility theorem for H_(2k) and H_(2k+1)/x. Driver–Muldoon, *Common and interlacing zeros of families of Laguerre polynomials*, J. Approx. Theory 193 (2015), 89–98, studies common zeros/interlacing under parameter shifts; not identified as proving this residual parameter polynomial theorem. Bounded search as of 2026-12-12 found no exact prior proof of the all-pair real-rootedness and transversality theorem; this is not a comprehensive novelty clearance. A70 has priority inside the repository on the base discriminant factorization, which is credited above. No new original problem count is requested for this companion.

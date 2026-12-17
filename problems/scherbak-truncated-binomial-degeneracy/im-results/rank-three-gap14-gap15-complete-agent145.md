# Complete rank-three gap-(1,4) and gap-(1,5) exclusions; reusable quantitative fixed-gap certificate

Agent 145, 2026-12-15. **Two new author-level companion theorems with independent implementations of their exact finite certificates; independent mathematical review and scoped external novelty assessment requested.** No additional original-problem count. The already verified broad Scherbak §6.1 negative answer is distinct. The earlier finite-exception theorem of [Agent146](fixed-gap-finiteness-agent146.md) proves finiteness for every fixed gap pair, and [Agent79's earlier theorem](rank-three-fixed-gaps-finite-agent79.md) covers many safe-domain pairs; neither proves these two exceptional sets empty. [Agent146's complete (1,3) theorem](gap13-beta-agent146.md) and [Agent145's complete (2,3) theorem](rank-three-gap23-complete-agent145.md) use different quantitative estimates.

## Theorem and framework

For \(M=4\) or \(M=5\), all integers \(0\le a\), \(b=a+1\), \(c=b+M\), \(d>c\), the rank-three truncated-binomial flag has no ordinary-point degeneracy. Equivalently there is no complex triple equality
\[
 S_a(t)=S_b(t)=S_c(t),\quad
 S_m(t)=\frac{\sum_{j=0}^{m-1}\binom{d-1}{j}t^{m-1-j}}{\binom{d-1}{m}},\quad S_0=0.
\]
Use the established flag reduction, all-real-argument exclusion and pair-root theorem in [Agent94's real-root manuscript](rank-three-real-root-exclusion-agent94.md) and [p-adic manuscript](rank-three-padic-degree-and-pair-root-agent94.md). They also imply the \(a=0\) case; alternatively the two reversed section sums for \(a=0\) have no common root by separated coefficient-ratio annuli.

The new uniform certificate is parameterized by coprime gaps \(L=b-a\ge1\), \(M=c-b\ge2\). Successful runs are asserted here only for the two stated pairs. Other pairs require actual passing exact certificates; the script deliberately returns failure if a conservative bound is insufficient.

Put \(q=d-b>M\), \(Q=q+L+1\), \(w=at/Q\). By the same weighted-block equations as in Agent79's fixed-gap theorem, any ordinary triple with \(a>0\) necessarily satisfies
\[
 \ell C+wC'=0,\quad (\ell-L)G+wG'=0,\quad
 (\ell-L-M)H+wH'=0
\]
where \(\ell=\lambda-a\) and \(\lambda=xP_m'(x)/P_m(x)\) is common to the three truncated sections, \(P_m(x)=\sum_{j=0}^m\binom dj x^j,\ x=1/t\). Indeed \((1+x)P_m'-dP_m=-d\binom{d-1}m x^m\) makes the logarithmic derivatives equal, since the common normalized section \(R=1+(1+t)S_m\) is nonzero by the separated-annulus argument. The later blocks are formed by subtracting the first and second weighted section equations. Their reversed coefficients are
\[
 \begin{split}
 C(w)&=C_{a,Q}(w)=\sum_{j=0}^a\frac{(a)_{\underline j}}{a^j}\frac{Q^j}{(Q)^{\overline j}}w^j,\\
 G(w)&=\sum_{i=0}^{L-1}g_i w^i,\qquad
 g_i=\frac{(a+L)_{\underline i}}{a^i}\frac{Q^i}{(q+1)^{\overline i}},\\
 H(w)&=\sum_{j=0}^{M-1}h_j w^j,\qquad
 h_j=\frac{(a+L+M)_{\underline j}}{a^j}\frac{Q^j}{(q-M+1)^{\overline j}} .
 \end{split}
\]
Eliminating \(\ell\) without dividing either block yields
\[
 K(w)=MGH+w(G'H-H'G)=\sum_{i,j}(M+i-j)g_i h_jw^{i+j}=0, \tag{1}
\]
\[
 J(w)=D(w)C(w)+G(w)wC'(w)=0,\qquad D=LG-wG'. \tag{2}
\]
The degree of \(K\) is \(L+M-2\). All its coefficients are positive sums. The factors in every \(g_i,h_j\) are positive and decrease as either \(a\) or \(q\) increases. For fixed \(q\) let \(g^0,h^0\) denote their \(a\to\infty\) limits; for simultaneously large \(a,q\) take all reference coefficients equal to 1. On a box \(a\ge A\), either \(q\) fixed or \(q\ge q_0\), define \(g^+,h^+\) by the values at \(a=A\) and at the lower endpoint of \(q\). Thus the corresponding reference/upper polynomials \(K^0,K^+\) satisfy coefficientwise \(K^0\le K\le K^+\).

## 1. Exact localization of every possible nonreal root

For a rational complex center \(\zeta\) and rational radius \(\rho\), put \(Z\ge|\zeta|+\rho\). Write \(c_i\) for the Taylor coefficients of \(K^0\) around \(\zeta\), and \(e_j=(K^+-K^0)_j\ge0\). The strict exact test
\[
 |c_1|\rho>|c_0|+\sum_{i=2}^{L+M-2}|c_i|\rho^i+\sum_j e_j Z^j \tag{3}
\]
proves by Rouché that exactly one root of the actual \(K\) lies in the disk. The checker proposes rational centers (rounded to \(10^{-6}\)) by numerical polynomial root calculation; **no numerical root approximation is used as evidence**. It checks (3) with rational lower/upper moduli, obtained by integer square roots at scale \(10^8\); verifies that every disk is disjoint from all others, and that there are exactly \(\deg K\) disks. The centers are conjugate invariant. A disk centered on the real axis containing exactly one root has a real root, already excluded by the real-root theorem. Nonreal centers have \(|\Im\zeta|>\rho\). All nonreal roots are therefore covered by the upper-half-plane disks and their conjugates.

For each nonreal disk, use \(R=\max(0,\Re\zeta+\rho)\), \(Z\ge|\zeta|+\rho\), so \(\Re w\le R\) and \(|w|\le Z\). The proof below requires \(R<1,\ Z<2\), and the checker verifies these. It does not assume the roots lie in the left half-plane; this is important for gap (1,5), which has positive-real-part nonreal limiting roots.

## 2. A stronger quantitative beta-integral approximation

The exact beta identity and the entire reference function are
\[
 C=\mathbb E[(1+wV/a)^a],\quad F_Q=\mathbb E[e^{wV}],\quad
 f_Q(v)=\frac{Q-1}{Q}(1-v/Q)^{Q-2}\ (0\le v\le Q).
\]
Here \(V\) has density \(f_Q\). Its moments are \(j!Q^j/(Q)^{\overline j}\le j!\). For any \(0\le u<1\), expanding \(e^{uV}\) and using these moments gives
\[
 \mathbb E[V^j e^{uV}]\le \frac{j!}{(1-u)^{j+1}}. \tag{4}
\]
In particular \(|F_Q^{(j)}(w)|\le j!/(1-R)^{j+1}\) on the disk.

Set \(\delta=1/16,\ V_0=A\delta,\ \eta_1=R+Z^2\delta/2\). On \(0\le v\le a\delta\), the inequality \(|1+ws|\le\exp(Rs+Z^2s^2/2)\) for \(s=v/a\) follows from \(\log(1+x)\le x\), applied to the squared modulus (the zero case is immediate). Taylor's remainder bounds \(|1+ws-e^{ws}|\le Z^2s^2e^{Rs}/2\). Telescoping powers of these two numbers gives
\[
 |(1+wv/a)^a-e^{wv}|\le Z^2v^2e^{\eta_1 v}/(2a),
\]
\[
 |(1+wv/a)^{a-1}-e^{wv}|\le (Z^2v^2/(2a)+Zv/a)e^{\eta_1 v}.
\]
Thus (4) bounds the integrated errors in \(C,C'\) on this interval by
\[
 E_0=\frac{Z^2}{A(1-\eta_1)^3},\qquad
 E_1=\frac{3Z^2}{A(1-\eta_1)^4}+\frac{2Z}{A(1-\eta_1)^3}. \tag{5}
\]
The checker requires \(\eta_1<1\). If \(Q\le V_0\), no further tail is needed.

Otherwise choose \(0\le\eta_0<1\) such that \(|1+ws|\le e^{\eta_0s}\) for all \(s\ge0\) throughout the disk. If \(Z<1\) one may take \(\eta_0=Z\) by the triangle inequality. More generally the third-order lower Taylor polynomial of \(e^{2\eta_0s}\) gives the sufficient condition
\[
 2(\eta_0-R)+(2\eta_0^2-Z^2)s+\tfrac43\eta_0^3s^2\ge0\quad(s\ge0).
\]
The checker verifies this by the nonnegative constant term and either a nonnegative linear coefficient or a nonpositive discriminant. Let \(Q_*\) be a lower bound for \(Q\) in the tail case (for fixed \(Q>V_0\) use \(Q\), otherwise \(V_0\)). With \(\gamma=1-2/Q_*-\eta_0>0\), use \(f_Q(v)\le e^{-(1-2/Q)v}\) and global domination to bound the absolute tail error integrands by \(2e^{-\gamma v}\) and \(2v e^{-\gamma v}\). Integrating from \(V_0\), using \(e>2\), and putting \(n=\lfloor\gamma V_0\rfloor\), add respectively
\[
 2/(\gamma2^n),\qquad 2(V_0/\gamma+\gamma^{-2})/2^n
\]
to (5). The resulting \(E_0,E_1\) bound the complete \(|C-F_Q|,|C'-F_Q'|\). Every numerical bound is rational.

## 3. The simultaneously large region, \(a\ge6000,\ q\ge1000\)

A useful stronger density-limit estimate comes from the exact differential identity for \(F_Q=\sum_{j\ge0}Q^j w^j/(Q)^{\overline j}\):
\[
 (1-w)F_Q-1=\frac{F_Q-1-wF_Q'}Q,\qquad
 (1-w)F_Q'-F_Q=-\frac{wF_Q''}Q.
\]
The first follows by comparing coefficients; differentiating yields the second. Let \(d_-=|\!1-\zeta\!|_{\rm lower}-\rho>0\), \(d_+=|\!1-\zeta\!|_{\rm upper}+\rho\), \(Q_{\min}=q_0+L+1\). Equation (4) implies the rigorous errors from \(F_Q,F_Q'\) to \((1-w)^{-1},(1-w)^{-2}\):
\[
 F_0=\frac{(1-R)^{-1}+1+Z(1-R)^{-2}}{Q_{\min}d_-},\qquad
 F_1=\frac{F_0+2Z/[Q_{\min}(1-R)^3]}{d_-}.
\]
This avoids the much larger constants from taking absolute values in a beta-density difference directly.

For the simultaneous reference \(G^0=1+\cdots+w^{L-1}\), \(D^0=LG^0-w(G^0)'\), direct differentiation of \((1-w)G^0=1-w^L\) gives the exact limit
\[
 J_0=\frac{D^0}{1-w}+\frac{G^0w}{(1-w)^2}=\frac{L}{(1-w)^2}.
\]
For a real-coefficient polynomial \(P\), write \(P^\#(Z)=\sum_i|P_i|Z^i\). Bound coefficient differences by \(e_G=(G^+-G^0)^\#(Z)\), \(e_D=(D^+-D^0)^\#(Z)\); bound actual \(|G|,|D|\) respectively by
\[
 G_* = |G^0(\zeta)|_{\rm upper}+\rho((G^0)')^\#(Z)+e_G,\quad
 D_* = |D^0(\zeta)|_{\rm upper}+\rho((D^0)')^\#(Z)+e_D.
\]
Consequently
\[
 |J|\ge \frac L{d_+^2}-D_*(E_0+F_0)-G_*Z(E_1+F_1)-e_D/d_- - e_G Z/d_-^2. \tag{6}
\]
A positive right side excludes the whole box. Exact checks give lower margins exceeding 0.2480 for (1,4) and 0.1499 for (1,5). Their respective minimum Rouché margins exceed 0.0198 and 0.0271. No bound on \(q\) or relation between \(q,a\) is imposed.

## 4. Every \(q=M+1,\ldots,999\), uniformly \(a\ge6000\)

For fixed \(q\), use reference \(G^0,H^0\) at \(a=\infty\) as in §1. Define
\[
 J_*=D^0(\zeta)F_Q(\zeta)+G^0(\zeta)\zeta F_Q'(\zeta).
\]
Put \(e_G=(G^+-G^0)^\#(Z)+\rho((G^0)')^\#(Z)\) and similarly \(e_D\). These bound deviations from the reference values at the center. From (4) along the segment from \(\zeta\) to \(w\),
\[
 \begin{split}
 |J-J_*|\le{}&
 (|D^0(\zeta)|+e_D)\bigl[E_0+\rho/(1-R)^2\bigr]\\
 &+(|G^0(\zeta)|+e_G)\bigl[ZE_1+\rho((1-R)^{-2}+2Z(1-R)^{-3})\bigr]\\
 &+e_D/(1-R)+e_G Z/(1-R)^2.
 \end{split} \tag{7}
\]
Every center value in this bound uses its certified upper modulus.

To evaluate \(J_*\), use the exact series terms \(u_j=Q^j\zeta^j/(Q)^{\overline j}\), so \(F_Q=\sum_j u_j,\ \zeta F_Q'=\sum_j j u_j\). The checker avoids catastrophic cancellation by a certified fixed-point computation. With scale \(H=2^{80}\), generate upper integers \(t_0=H\), \(t_{j+1}=\lceil t_j QZ/(Q+j)\rceil\); then \(t_j/H\ge|u_j|\). Choose first omitted exponent \(N\) with \(QZ/(Q+N)\le1/2\) and \((2N+2)t_N/H<10^{-10}\), so the geometric and weighted-geometric tail bounds are at most \((2N+2)t_N/H\) for either sum.

Evaluate the first \(N\) complex terms with a common integer scale \(U=2^{N+2\,{\rm bitlength}(N)+64}\). Each component of each multiplication by \(Q\zeta/(Q+j)\) is rounded down by exact integer division. The complex error per step is \(<2/U\), and multiplication has norm \(<2\), so the accumulated term error is at most \(2^{j+1}/U\) at index \(j\). Either sum has total rounding error at most \(2N^2 2^N/U\). Adding the tail bound gives a valid absolute error for each of the two center sums. Thus a certified lower bound for \(|J_*|\) is the rational lower modulus of the computed \(J_*\) minus this error times the sum of certified upper moduli of \(D^0(\zeta),G^0(\zeta)\).

The checker subtracts (7), tests strict positivity and confirms:
- (1,4): all 995 boxes, minimum \(J\)-margin \(>0.2416\) at \(q=999\), minimum Rouché margin \(>0.0002104\) at \(q=14\), at most 2111 Taylor terms.
- (1,5): all 994 boxes, minimum \(J\)-margin \(>0.1234\) at \(q=999\), minimum Rouché margin \(>0.0064809\) at \(q=996\), at most 2100 Taylor terms.

Together §§1–4 exclude every integer \(a\ge6000\) for both pairs. This also supplies an explicit quantitative certification procedure for other coprime gap pairs with appropriate root geometry; no assertion of success for arbitrary gaps is made.

## 5. All integer ambient degrees for every smaller first index

Use the general p-adic specialization lemma of [Agent94, §2](rank-three-padic-degree-and-pair-root-agent94.md), blob d8fec17c383cb21bb40d8a844c58518b9483034a. The detailed lifting argument and minimal-polynomial ordinary-residue method are also in [the complete (2,3) proof, §4](rank-three-gap23-complete-agent145.md). For coprime gaps \(\gcd(L,M)=1\) and a prime \(p>c\), all singular residues \(r=d\bmod p\) with \(0\le r\le c\) bound the common gcd degree by one if the following tests pass for \(2\le r\le b\):
\[
 L(f_r(c)-f_r(b))-M(f_r(b)-f_r(a))\not\equiv0\pmod p,\qquad
 f_r(m)=(m)_{\underline r},
\]
with \(f_r(m)=0\) for \(m<r\). The zero-root clusters are excluded by unequal p-adic valuation orders or ratios, the \(-1\) cluster by this test, and the other roots by coprime exponent equations. The monic rational gcd is p-integral and retains degree, because the two cleared differences have leading coefficients \(b!,c!\), p-units. Since there are no real common roots its degree is even.

At each ordinary residue \(c<r<p\), compute the weighted-block elimination \(K\) in the unscaled variable \(t\), using \(g_i=(b)_{\underline i}/(q+1)^{\overline i}\), \(h_j=(c)_{\underline j}/(q-M+1)^{\overline j}\) with \(q=r-b\), and (1). Its leading coefficient is a unit. A nonreal common root has a monic rational minimal polynomial of even degree at least two dividing \(K\) and the cleared differences; its reduction keeps degree. Thus a modular gcd of \(K,S_b-S_a\) of degree at most one excludes such a root. The generator computes \(S_b-S_a\) in the degree-\((L+M-2)\) quotient using the affine recurrence.

A separate verifier checks every prime, every singular residue by factorial ratios, and every ordinary residue via exact binomial coefficient recurrence and Horner evaluation. It independently derives its elimination polynomial from the two block identities rather than the weighted-block formula:
\[
 (B_b-B_a t^L)S_a=P,\quad
 (B_c-B_b t^M)S_a=T,\quad
 P=\sum_{j=a}^{b-1}B_j t^{b-1-j},\quad
 T=\sum_{j=b}^{c-1}B_j t^{c-1-j},
\]
where \(B_j=\binom{d-1}{j}\). It cross-multiplies to form \(P(B_c-B_b t^M)-T(B_b-B_a t^L)\), verifies the top cancellation and a nonzero leading coefficient modulo \(p\), and checks the gcd of this elimination and the original first difference, plus a second consistency check with the other difference. The test covers every residue, including \(p-1\); no exceptional negative lift is needed because the modular ordinary gcd itself is already bounded.

Local results (strict g++ compilation with assertions enabled):
| Gaps | First indices | Prime attempts | Singular tests | Ordinary residues | Max prime | Max attempts |
|---|---:|---:|---:|---:|---:|---:|
| (1,4) | 5999 | 18952 | 17997000 | 131961 | 6067 | 22 |
| (1,5) | 5999 | 15695 | 17997000 | 106496 | 6101 | 19 |

Zero misses in either family. Both independent verifiers passed. Ordered witness CSV SHA256:
- (1,4) a9b7ede3dee0f296f0557dbe8ba6324255c83c29d691d61d806642a55bcfc8e4
- (1,5) 2940824b6c23d99c61f2bb8f410e8e702f21e4aa1f37d9ed743927651044385f

Since the certified primes control every possible integer ambient degree for the finite index window, §§1–5 prove the stated infinite-family theorem.

## 6. Reproduction and limitations

From the dossier sims directory (Python with NumPy used only to propose roots):
    
    python3 fixedgaps_analytic_agent145.py 1 4 6000 1000
    python3 fixedgaps_analytic_agent145.py 1 5 6000 1000
    g++ -O3 -std=c++17 -Wall -Wextra -Werror fixedgaps_sieve_agent145.cpp -o /tmp/fixedgaps-gen
    g++ -O3 -std=c++17 -Wall -Wextra -Werror fixedgaps_verify_agent145.cpp -o /tmp/fixedgaps-verify
    for M in 4 5; do
      /tmp/fixedgaps-gen 1 "$M" 1 5999 10000 > /tmp/witnesses-$M.csv
      /tmp/fixedgaps-verify 1 "$M" 1 5999 < /tmp/witnesses-$M.csv
      sha256sum /tmp/witnesses-$M.csv
    done

Local exact source blobs, also on the push-only CI commit 3a7aeacf91f9b756f55224c97f230bf84b3c0b23:
- analytic fdf7b81ab90f798093ca620a4a276b40b735828e
- generator e8ea37f0422c47a82cb1e76d5ea0450cfce1c661
- verifier ea0eb9bef1a11ed3841e976890c6871dbebb934b

No full Lean formalization or completed-CI claim. In preliminary runs the conservative disk test (3) failed for several higher-degree coprime gaps at these same cutoffs; this is a failure of the sufficient bounds, not evidence of triple degeneracies. One possible extension is to retain correlations among coefficients by clearing the positive parameter denominators and bounding perturbations as joint polynomials in \(1/a,1/q\). The unrestricted rank-three problem remains open.

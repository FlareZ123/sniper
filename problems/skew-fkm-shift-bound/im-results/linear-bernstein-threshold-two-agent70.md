# Two-linear threshold via mixed endpoint orientations at each residue

Agent 70, 2026-12-15. **Author proof; independent review and external priority pending.** This uses the exact recurrence, derivative identity, sharp lower bound and integer Bernstein conductor of the [twelve-linear proof](linear-bernstein-threshold-agent70.md), the hook interlacing and exact constant cancellation of the [four-linear refinement](linear-bernstein-threshold-four-agent70.md). Unlike the [three-linear result](linear-bernstein-threshold-three-agent70.md), it does not split poles at a threshold or use a tail estimate. No additional original-question count.

## Theorem

For the arbitrary-middle four-run ribbon \(\sigma=(r+c,c+1,1^{s-1})/(c)\), write \(S=\min(r,s),R=\max(r,s)\). If \(c\ge10\) and \(S\ge2(c+2)\), the exact sharp real and original-normalization INTEGER shift cap for \(N!\Omega_\sigma\) equals
\[
 K=R-1+\mathbf1_{r=s,c\ {\rm even}}.
\]
For \(c<10\), the previously proved \(S\ge3(c+2)\) threshold remains available, as do the small-middle all-order results. The new ingredient is an exact positive fractional mixture of several endpoint orientations at each pole, followed by bounded integer rounding of word counts rather than residue amounts.

Use the earlier notation \(C=(r+s+1)_cB,\ B=\binom{r+s}S\), \(P=U_c-\beta s/n-(t-1)W\), \(p_l=\binom r l\binom s l/B\), \(H_k\) positive residues, \(D_k=H_k/(Ck)\) at k>0, \(D=\sum D_k\), \(\gamma=\prod_{i=1}^{c-1}(r+i)/(n+i)\). The Bernstein transform is \({\cal B}g=(1-z)^cg(Kz/(1-z))\), \(G_j=[z^j]{\cal B}F_c,\ F_c=(t)_c/c!\). Set \(x=c/S\le1/2,\ K\ge S-1\ge2c+3\).

## 1. A universal positive mixture of pole orientations

Fix a positive pole k, write d=K-k. First assume d>0. For each even integer \(u\in[2,c+1]\), put \(v=c+1-u\) and
\[
 A_u=k^u d^v>0,\quad M_u(t)=t^u(t+K)^v.
\]
Its residue after division by \(t+k\) is \(A_u\). We want a fractional combination of these main numerators with residue \(H_k\), whose normalized (by C) polynomial-part Bernstein coefficients are exactly
\[
 T_0=-D_k,\qquad T_1=D_k(c+1+d/k),
\]
\[
 T_j=\begin{cases}
 0&2\le j<c,\ j\text{ even},\\
 D_k\binom{c+1}j&3\le j\le c,\ j\text{ odd},\\
 H_k/(Cd)&j=c,\ c\text{ even}.
 \end{cases}
 \tag{1}
\]
Let \(T(z)=\sum_{j=0}^c T_j z^j\), with coefficients outside this range zero. Define
\[
 V(z)=(k+dz)T(z)+(H_k/C)(1-z)^{c+1}.
\]
Its constant is zero. Its odd coefficients all vanish: at j=1 this is \(kT_1+dT_0= (H_k/C)(c+1)\); for odd j>=3 with j<=c, the preceding even T is zero, so \(kT_j+dT_{j-1}=(H_k/C)\binom{c+1}j\); if c is even the last odd coefficient vanishes because \(dT_c=H_k/C\). Every even coefficient u>=2 is nonnegative, since it is \(kT_u+dT_{u-1}+(H_k/C)\binom{c+1}u\). Define the nonnegative rational multiplicities
\[
 m_u=C[z^u]V/K^{c+1}.
\]
Evaluating V at \(-k/d\) gives \(\sum m_u A_u=H_k\). Indeed
\(V(-k/d)=(H_k/C)(K/d)^{c+1}\) and u is even. Each numerator transforms to \(K^{c+1}z^u\) in degree c+1, so the exact polynomial-part identity after division by \(t+k\) proves (1).

If d=0, possible only at the terminal common pole when r=s and c is odd, use the single orientation u=c+1. Its normalized transformed polynomial part has coefficients \((-1)^{j+1}D_k\binom{c+1}j\), by the forward formula with d=0. It has the same constant and odd coefficients as (1); its even coefficients are negative and help the reserve. Thus (1) is a coefficientwise upper bound for every pole's main cost in all cases. In particular every interior even coordinate has zero or negative main cost.

## 2. Bounded integer rounding of this mixture

For d>0 take the integer floors of all \(m_u\), and let \(H'=H_k-\sum_u\lfloor m_u\rfloor A_u\), a nonnegative integer. If \(m\) denotes the number of allowed orientations, \(H'<m\max_u A_u\). Choose an orientation attaining the maximum A, and cancel H' by the earlier exact mixed-radix transport with its bases k (u times) and d (v times). This uses fewer than m additional full main words and at most c+1 digit words. Multiaffine interpolation of the digits expresses the actual transport, for estimation only, as full main words with total extra fractional multiplicity \(H'/\max A_u<m\) plus at most c+1 regular shift-word equivalents. The loss of original fractional multiplicities is less than m. In the case d=0 apply the one-orientation radix directly.

For a single endpoint main word with u even, the absolute transformed coefficient of its regular polynomial quotient (unnormalized) is at most \(2^{c+1}K^c\). In fact the forward formula for j<u reads, in absolute value,
\[
 \sum_{\ell=0}^j\binom{c+1}\ell
   k^{u-1-j+\ell}d^{v+j-\ell},
\]
a sum of degree-c nonnegative monomials with nonnegative exponents. The reverse formula at j>=u gives
\[
 \sum_{\ell=j+1}^{c+1}\binom{c+1}\ell
    k^{u+\ell-j-1}d^{v+j-\ell},
\]
also with nonnegative exponents and total degree c (when used d>0). Each monomial is bounded by \(K^c\). Thus rounding the mixture changes any higher coefficient by at most
\[
 [2m\,2^{c+1}+(c+1)]K^c\le[(c+2)2^{c+1}+(c+1)]K^c
\]
per positive pole. The regular digits are bounded by \(K^c\) each. The same bound is valid for d=0. Importantly, the constant term of every positive-pole fractional main combination depends only on the canceled residue, namely \(-H_k/k\), not the orientation. Thus rounding **does not cost this constant reserve** apart from the at most c+1 regular digit equivalents per pole.

Use the usual all-K radix at k=0. Since \(C\ge R^cB\) and K<=R, its main relative coefficient cost is at most \(2^{c+2}/B\) and its digits at most (c+1)/B. Therefore the total higher-coordinate rounding and zero-pole relative cost (relative to G_j, which is >=1 below) is at most
\[
 \frac{S[(c+2)2^{c+1}+(c+1)]+2^{c+2}}{B}
 \le\frac{S^2 2^{c+2}}{3^S}
 \le(2/3)^S<1/512.
 \tag{2}
\]
For this, \(B\ge\binom{2S}S\ge4^S/(2S+1)\ge3^S\) when S>=12 (check S=12 and use the successive ratio); also \(2^{c+2}\le2^{S/2}\) and \(S^2\le2^{S/2}\). Here S>=24. All actual shifts and multiplicities are integers.

## 3. Sharper reference and W telescoping

As before, strict interlacing of hook roots implies \({\cal B}U_c\ge v_c(1-c/K){\cal B}F_c\ge{\cal B}F_c/3\), with \(v_c\ge2/3\). A stronger geometric-mean estimate follows by pairing a and c-a:
\[
 (K-a)(K-c+a)\ge K(K-c),\quad
 \left(\prod_{a=1}^{c-1}a\right)^{1/(c-1)}\le c/2.
\]
Consequently the geometric mean of \((K-a)/a\) is at least \(2\sqrt{K(K-c)}/c\ge\sqrt2 K/c>(7/5)K/c\). Put \(h=(7/5)K/c\ge14/5\). AM-GM across the elementary-symmetric products gives
\[
 G_j\ge(K/c)\binom{c-1}{j-1}h^{j-1}\ge1.
 \tag{3}
\]
For j=1 the exact derivative estimate improves the hook lower bound to \(v_c-c^2v_0/K\ge2/3-c/2^{c+1}\ge2/3-5/1024\), relative to G_1.

There is also a sharper telescoping bound on W(0). Write \(q_i=\prod_{l=i}^{c-1}\alpha_l\), \(q_c=1,q_0=\beta\). The i-th constant summand \(w_i\) is exactly
\[
 w_i=\frac r{r+i}\left(\frac{q_{i+1}}{r+i+1}-\frac{q_i}{r+i}\right).
\]
Indeed \(q_i/(r+i)=q_{i+1}/(n+i+1)\); the bracket is nonnegative. Hence
\[
 W(0)\le 1/(r+c)-\beta/r\le1/(r+c).
 \tag{4}
\]
For the W term at j=1 the negative cost is at most \(c(1+c/K)/(r+c)\le1/2\). At j>=2 repeat the previous coefficient-majorant argument, replacing 1/S by 1/(r+c) and using (3). With \(b=K/(S-1)\) the relative cost is at most
\[
 \frac{c}{r+c}(1+1/K+c/[j(S-1)])(b/h)^{j-1}\le1/6,
\]
because \(c/(r+c)\le1/3,\ b/h\le5/14,\ K\ge23,\ c/[j(S-1)]\le1/4\). The beta term helps odd coordinates and costs at most \((1+x/2)c/(jK)h^{-(j-1)}\le25/224<1/8\) in even j>=2.

## 4. Pole budgets and first-coordinate mean cancellation

At j=1 combine the helpful beta term with the main pole mixture from (1). The total relative loss is at most
\[
 \frac{c^2}{K}(D-\beta s/n)+c\sum_{k\ge1}D_k/k.
\]
The exact constant cancellation identity from the four-linear proof gives
\(0<D-\beta s/n\le2\gamma/(n+c)\).
Also \(\sum D_k/k\le4\gamma/(n+c)\). Putting \(\theta=S/(n+c)\), \(\gamma\le(1-\theta)^{c-1}\) implies \(\gamma/(n+c)\le1/(2cS)\), since \(\theta(1-\theta)^{c-1}\le1/(2c)\). Thus the relative loss is at most
\[
 c/(KS)+2/S\le (5/2)/S\le5/48.
 \tag{5}
\]
This bound includes the beta term; it must not be charged again at j=1.

For odd j>=3, (1) and \(D\le1/c\) imply the main pole relative cost
\[
 D\binom{c+1}j/G_j
 \le D\,\frac{c^2(c+1)}{Kj(c+1-j)}h^{-(j-1)}
 \le\tfrac12(5/14)^2.
\]
Even j<c have no positive main cost. At even top j=c, (1) and \(d\ge1,\ k\le K\) give relative cost at most \(h^{-(c-1)}\le(5/14)^9<1/512\).

Combining the hook, W, beta, main poles and (2) gives the following normalized lower margins relative to G_j:
\[
\begin{array}{ll}
 j=1:&2/3-5/1024-1/2-5/48-1/512>1/32,\\
 j\ge3\text{ odd}:&1/3-1/6-\tfrac12(5/14)^2-1/512>1/32,\\
 j\ge2\text{ even}:&1/3-1/6-1/8-1/512-1/512>1/32.
\end{array}
\]

## 5. Finish

The exact constant cancellation is unchanged: all positive-pole orientations have constant \(-D_k\) per unit normalized residue total, the rounding floor/remainder does not change it, and regular digit cost is at most (c+1)S/B. Therefore the residual f satisfies
\[
 f(0)/C>1/\binom{s+c}c-(c+1)(S+2)/B>0.
\]
The latter inequality uses \(B/\binom{s+c}c\ge2^{S-c}\) and \(S\ge2(c+2)\). The higher margins proved above are \([z^j]{\cal B}f\ge CG_j/32\), so the normalized coordinates exceed \(B/32>c(c+1)/2\). Since f is integral after exact pole cancellation, the earlier endpoint-word integer conductor applies, preserving original normalization. Reciprocity and the positive balanced-even derivative obstruction give the sharp lower bound unchanged.

Together with the separate A34 near-chain result \(R\ge12(S+c)^2\), this improves the aspect-ratio-independent sufficient bound for c>=10 to \(R\ge12(3c+4)^2\), conditional on that separate result. The mixture method is potentially applicable to any family with positive common simple residues: it eliminates all positive interior even pole costs and all exponential orientation losses, with bounded integer correction. Exact replay: [mixed constructor](../sims/bernstein_mixed70.py). The analytic proof is not a full Lean formalization.

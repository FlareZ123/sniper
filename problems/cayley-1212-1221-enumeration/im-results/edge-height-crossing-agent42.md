# Uniform single crossing, including sublinear edge splits

Agent 42, 2026-12-07. Continuation of [the exact boundary identity and compact-fraction theorem](height-single-crossing-agent42.md), frozen blob `952c45fa5f5d8487823a4487dae3ea9308f3f3c2`. This is a new extension, not a proof of collision-freeness or a new counted original.

## Statement

Write $H_h(t,s-t)$ for the first ordinary sandwich coefficient, $1\le t\le s/2$, $h\ge2$; set $B_t=\binom{2t}{t}\binom{2(s-t)}{s-t}$, $v_t=t(s-t)/s$, and $\lambda_t=1/(4v_t)$. For $a<c\le s/2$, put $D_h=H_h(a,s-a)-H_h(c,s-c)$.

**Theorem.** There is an absolute integer $A$ such that, for every $a\ge A$, every $c>a$, and every $s\ge2c$, the sign sequence of $D_h$, starting at $h=2$, is negative, followed by at most one zero, followed by positive. The crossing exists, and the difference is strictly increasing on an interval containing it. No positive lower bound on $a/s$ is needed. Also, for each fixed $a\ge1$ there is $C(a)$ such that the same holds for all $c\ge C(a)$, $s\ge2c$. Thus every possible failure belongs to finitely many fixed pairs $(a,c)$. There are only finitely many triples $(s,a,c)$ admitting two distinct integer collision heights. These assertions are existence results; this proof does not give a numerical value for $A$ or every $C(a)$.

More precise crossing laws:

* Adjacent splits, $b=s-a\ge a+2$, $d=b-a-1$, $a\to\infty$, uniformly with no bound on $b/a$, have
$$
\frac{2ab}{d B_a}D_h=1-(1+o(1))h e^{-\lambda_a h^2}+o(1)
$$
for $\epsilon\sqrt a\le h\le K\sqrt{a\log a}$, fixed $0<\epsilon,K<\infty$. At the first nonnegative height the centered variable
$$
\lambda_a h^2-\tfrac12[\log a+\log\log a+\log(2b/s)]
$$
tends uniformly to zero.

* For $a\to\infty$, $v_c/v_a\ge1+\eta$ for any fixed $\eta>0$, write $\rho=B_a/B_c$. At heights with bounded
$$
x=\lambda_c h^2-\tfrac12[\log(2v_c)-\log\log v_a]+\log(\rho-1),
$$
we have $D_h/(B_a-B_c)=1-e^{-x}+o(1)$, uniformly. At the first nonnegative height $x\to0$. This includes $c/a\to\infty$; then the center is $\tfrac12[\log(2v_a)-\log\log v_a]+o(1)$.

* For fixed $a$, $c\to\infty$, put $p_a=4^{-a}\binom{2a}{a}$. At the first nonnegative height $h/\sqrt{v_c}\to z_a$, where $\operatorname{erfc}(z_a/2)=p_a$. The convergence is uniform in $s\ge2c$.

## Ingredients and uniform estimates

Use the zero convention for out-of-range binomials and let $c_t=\binom{2t}{t}$,
$f_i(t)=\binom{2t-i-1}{t-1}$, $g_i(t)=\binom{2t+i}{t}$.
The earlier exact coefficient formulas give
$$
H_h(a,b)=c_s-\sum_{1\le i<h}G_i(a,b)=B_a+E_h(a,b),
\quad E_h=\sum_{i\ge h}G_i,
\]
where
$$
G_i=f_i$a$$g_i(b)-c_b$+f_i$b$$g_i(a)-c_a$\ge0.
$$
We use the proved small-height monotonicity (h(h+1)\le a\Rightarrow D_h(a,a+1;s)<0) for (h\ge2), and the earlier fixed-split rational-function nonidentity; see [ordinary first separation](ordinary-first-separation-agent42.md) and [height transition](height-transition-agent53.md).

Let (m=a\le b). For (t\ge m) and (1\le i\le K\sqrt{m\log m}), the exact products
$$
\frac{f_i$t$}{c_t}=2^{-i-1}\prod_{j=1}^i\left$1-\frac{j-2}{2t-j}\right$,
\quad
\frac{g_i$t$}{c_t}=2^i\prod_{j=1}^i\left$1-\frac{j}{2(t+j)}\right$
$$
give, by summing the quadratic remainders in \(\log(1+u)=u+O(u^2)\),
$$
\log$2^{i+1}f_i(t)/c_t$=-\frac{i^2-3i}{4t}+O$(i+1)^3/t^2$,
\quad
\log$2^{-i}g_i(t)/c_t$=-\frac{i^2+i}{4t}+O$(i+1)^3/t^2$.
$$
All errors tend uniformly to zero after replacing the linear terms in the numerators by zero. Consequently, (F_i=f_i(a)g_i(b)+f_i(b)g_i(a)) satisfies (F_i/B_a=(1+o(1))e^{-\lambda_a i^2}). In this range and (i\ge\epsilon\sqrt m), also (G_i/B_a=(1+o(1))e^{-\lambda_a i^2}), since the subtracted terms are at most (2^{1-i}B_a).

The tail can be bounded independently of (b), which is essential for sublinear splits. For (i\ge2), the first product and (\log(1-u)\le-u) give (f_i(t)/c_t\le2^{-i}\exp[-(i-1)(i-2)/(4t)]) in its support; the second gives (g_i(t)/c_t\le2^i\exp[-i(i+1)/(4(t+i))]). Thus the first orientation divided by (B_a) is at most (e^{-(i-2)^2/(4m)}) for (i\le m), and zero otherwise. The swapped orientation is bounded by (e^{-i^2/(8m)}) for (i\le m), and (e^{-i/8}) for (i>m). In particular
$$
E_h/B_a\le m e^{-$h-2$^2/$4m$}+m e^{-h^2/$8m$}
+\frac{e^{-\max$h,m+1$/8}}{1-e^{-1/8}}\quad$h\ge2$. \tag{1}
$$
The right side is a harmless overestimate if (h>m). For (h\le K\sqrt{m\log m}) the Gaussian approximation is
$$
E_h/B_a\sim\sum_{i\ge h}e^{-\lambda_a i^2}.\tag{2}
$$
Indeed truncate at (J=K'\sqrt{m\log m}) with (K') larger than (K) and sufficiently large to make (1) negligible compared to even the first Gaussian summand. In the retained interval the product errors are uniform. The subtractions, summed over (i\ge h), are (O(2^{-h})B_a); for (h=O(\sqrt m)) the Gaussian sum has order (\sqrt m), and for larger (h\) the exponential subtraction is negligible against its first summand. This proves (2). For (h/\sqrt m\to\infty) in this range, comparison with the decreasing Gaussian integral, followed by integration by parts, gives
$$
E_h/B_a\sim\frac{e^{-\lambda_a h^2}}{2\lambda_a h}.\tag{3}
$$
The integral relative error is (O((\lambda_a h^2)^{-1})); the discrete-to-integral relative error is (O(\lambda_a h)). Stirling gives (B_a/c_s=(1+O(1/a))/\sqrt{\pi v_a}), uniformly in (b\ge a). Thus for bounded (h/\sqrt{v_a}), (H_h/c_s=\operatorname{erfc}(h/(2\sqrt{v_a}))+o(1)).

## Adjacent expansion with arbitrary aspect ratio

Set (x=a,y=b-1,d=y-x\ge1). The exact boundary formula from the first checkpoint reads
$$
D_h=\frac{dB_a}{$a+1$$2b-1$}
 +$h-1$[h$M-L$-d$M+L$]-D_S,
$$
where (L=J_h(x)K_h(y)), (M=J_h(y)K_h(x)),
(J_h(t)=f_{h-1}(t)/t), (K_h(t)=g_h(t)/(t+1)), and (D_S) is the adjacent difference of (S_h(a,b)=c_b\binom{2a-h}{a}+c_a\binom{2b-h}{b}).
The products above show uniformly that (L,M=(1+o(1))B_a e^{-\lambda_a h^2}/(4ab)) in the stated adjacent window. It remains crucial to bound their *difference* with the factor (d), even if (d=1).

Write (W_q(t)=4-2/t+(q+1)(q+2)/(t(t+q+1))).
For (R=J_h/K_h) the exact ratio is
$$
\log\frac{R$t+1$}{R$t$}=\log\frac{W_{1-h}$t$}{W_{h-1}$t+1$}
+\log\frac{t$t+2$}{$t+1$^2}.
$$
The numerators of the two corrections differ by (O(h+1)); the denominators are order (t^2) and differ by (O(t(h+1))). The difference of the terms (-2/t) is (O(t^{-2})); the logarithms are Lipschitz near 4 and 1. Hence the absolute value is at most (C[(h+1)t^{-2}+(h+1)^3t^{-3}]) for all (t\ge x\to\infty), (h\le K\sqrt{x\log x}). Sum this over (x\le t<y), using (\sum t^{-2}\le2d/(xy)) (compare (1/t^2\le2/[t(t+1)])) and (\sum t^{-3}\le2d/(x^2y)). Since (|(e^u-1)/(e^u+1)|\le |u|/2), we obtain
$$
\frac{|M-L|}{M+L}\le \frac{Cd}{xy}\left$h+1+\frac{(h+1)^3}{x}\right$.
$$
In particular (h|M-L|/[d(M+L)]=O(\log^2 a/a)=o(1)). Also (|D_S|\le2^{2-h}B_a); the inequality (ab/d\le a(a+2)) makes its normalized error vanish. The adjacent formula follows by direct substitution. Its center follows from (h\sim\sqrt{2v_a\log a}) and (h e^{-\lambda_a h^2}\sim e^{-x}) when the asserted centered variable tends to (x).

## Strict increase near the adjacent crossing

For fixed (0<k<K), if (k\sqrt{a\log a}\le i\le K\sqrt{a\log a}), we prove
$$
G_i$a,b$<G_i$a+1,b-1$\tag{4}
$$
uniformly as (a\to\infty). Set (U=f_i,V=g_i), (u_t=U(t+1)/U(t)=W_{-i}(t)), (v_t=V(t+1)/V(t)=W_{i-1}(t+1)), (P=U(x)V(y),Q=V(x)U(y)). Exactly,
$$
F_i$a,b$-F_i$a+1,b-1$=\frac{P+Q}{2}[$v_y-v_x$+$u_y-u_x$]
+\frac{P-Q}{2}[$v_y+v_x$-$u_y+u_x$].
$$
The exact difference of rational functions is
$$
W_q$y$-W_q$x$=d\left[\frac2{xy}-\frac{$q+1$$q+2$$x+y+q+1$}{xy$x+q+1$$y+q+1$}\right].
$$
Both ratio differences are therefore (-(1+o(1))d i^2(x+y)/(x^2y^2)); the positive term is negligible because (xy/(x+y)\le x) and (i^2/x\to\infty). By the same rational correction estimate and telescoping as above,
$$
|v_t-u_t|\le C$(i+1)/t^2+(i+1)^3/t^3$,\quad
|P-Q|/$P+Q$\le Cd[$i+1$+$i+1$^3/x]/$xy$.
$$
The second term of the exact identity divided by the magnitude of the first is (O((1+i^2/x)^2/x)=o(1)) (use (y/(x+y)\le1)). The first magnitude is at least a constant times (B_a e^{-\lambda_a i^2}d i^2 s/(a^2b^2)), since (P+Q\sim F_i/4). It dominates the subtracted terms in (G_i): (d s/b^2\ge d/b\ge1/(a+2)), (\lambda_a i^2\le(K^2/2)\log a), and the subtractions in the difference have absolute value at most (2^{2-i}B_a). This proves (4), hence strict increase of (D_i\) to (D_{i+1}) throughout such a band.

For an adjacent pair let (l_a=\lfloor\tfrac12\sqrt{a\log a}\rfloor), (u_a=\lceil6\sqrt{a\log a}\rceil). For (h\le\frac12\sqrt a) use the earlier small-height theorem (for all sufficiently large (a)); between that and (l_a), the adjacent expansion proves negativity because (h e^{-\lambda_a h^2}\) tends uniformly to infinity by its unimodality and its endpoint bounds with (\lambda_a\le1/(2a)). For (h\ge u_a) use (1) to obtain both tails (o(B_a/a^2)); the base gap is at least (B_a/[(a+1)(2a+3)]) since (d\ge1). In between (4) proves strict increase. The adjacent crossing law follows by bracketing the center with fixed opposite nonzero values of (x); the height step in (x) is (o(1)).

## General pairs and the edge

If (a<c\le16a), telescope adjacent differences for (a\le t<c). They are all negative below (l_a) and positive above (u_c). For (l_a\le i<u_c), (i/\sqrt{t\log t}) stays between absolute positive finite constants as (a\to\infty); thus (4) applies simultaneously to every summand, proving strict increase of the sum in the common band.

If (c\ge16a), put (L=\lfloor\tfrac14\sqrt{c\log a}\rfloor), (U=\lceil4\sqrt{c\log a}\rceil). Below (l_a), negativity again follows by telescoping. For (l_a\le h\le L), monotonicity of each (H_h) and (3) give
$$
H_h$a,s-a$/c_s\le H_{l_a}$a,s-a$/c_s=O$a^{-1/16+o(1)}/\sqrt{\log a}$+O$a^{-1/2}$,
\]
$$
H_h(c,s-c)/c_s\ge H_L(c,s-c)/c_s\ge \text{const}\ a^{-1/32+o(1)}/\sqrt{\log a}.
$$
Here $1/(4t)\le\lambda_t\le1/(2t)$; the estimates are uniform even for unbounded $c/a$. At $U$, the same estimates give $H_U(c,s-c)/c_s\le B_c/c_s+O(a^{-4+o(1)}/\sqrt{\log a})$, and $B_c/B_a\le(1+o(1))\sqrt{2a/c}\le\sqrt{1/8}+o(1)$. Therefore $H_U(c,s-c)<B_a$ and positivity persists for all $h\ge U$.

For $L\le i<U$, $G_i(c,s-c)\ge B_c e^{-\lambda_c i^2}/2$ for large $a$. Write $R=c/a\ge16$; $B_a/B_c\le C\sqrt R$. If $i\le a$, the orientation bounds used in (1) yield $G_i(a,s-a)\le2B_a e^{-i^2/(8a)}$ for all sufficiently large $i$ $use ((i-2)^2\ge i^2/2)$. Its ratio to $G_i(c,s-c)$ is at most $C\sqrt R\exp[-(R/8-1/2)i^2/c]\le C\sqrt R\exp[-\kappa R\log a]$ for an absolute $\kappa>0$, tending uniformly to zero. If $i>a$, use $G_i(a,s-a)\le B_a e^{-i/8}$ and $\lambda_c i^2\le i/16$ uniformly for large $a$; the ratio is at most $C\sqrt R e^{-i/16}\to0$, since $i\ge\tfrac18\sqrt{c\log a}$. Thus the difference is strictly increasing throughout the band. This proves the asserted absolute $A$ theorem.

Now fix $a\$ and take $c\to\infty$. Then $s\ge2c\to\infty$ and $B_a/c_s\to p_a\in(0,1)$. The positive decrement at $h=1$ satisfies $G_1(a,s-a)/c_s\to4^{-a}[f_1(a)+(g_1(a)-c_a)/4]>0$. Hence for some $\eta_a>0$, $H_h(a,s-a)/c_s\le1-\eta_a$ uniformly for $h\ge2$ and large $c$. Pick $k_a>0$ small so that \$\operatorname{erfc}(k_a/\sqrt2)>1-\eta_a/2\$, and $K_a$ large so that \$\operatorname{erfc}(K_a/2)<p_a/2\$. At $L=\lfloor k_a\sqrt c\rfloor$, the Gaussian law proves $H_L(c,s-c)/c_s>1-\eta_a$; at $U=\lceil K_a\sqrt c\rceil$, $H_U(c,s-c)/c_s<p_a-o(1)\le B_a/c_s$ (there is a fixed positive gap). So the signs outside this band follow. Within it, $G_i(c,s-c)/c_s\ge\text{const}/\sqrt c$ uniformly, whereas $G_i(a,s-a)/c_s=O(e^{-i/8})$; this proves strict increase. By (1), $H_h(a,s-a)/c_s=p_a+o(1)$ uniformly within the band, yielding the stated fixed-edge crossing law.

Only the finitely many fixed pairs $a<A,\ a<c<C(a)$ could fail. For each of these, the uniform bound (1) and the strictly decreasing base products (with adjacent relative gap at least (1/[$a+1$$2a+3$]) at the first split) imply that $D_h>0$ for all sufficiently large $h$ independently of $s\ge2c$. For each remaining fixed $h\ge2$, the nonidentical normalized rational functions in $s$ from the earlier fixed-split proof have only finitely many zeros (the finitely many initial $s$ before the rational-function range cause no problem). Therefore only finitely many triples can have even one collision in this bounded-pair exception set, in particular finitely many can have two collision heights. This does not exclude isolated collisions elsewhere.

## Separated-window law

Let $r=v_c/v_a\ge1+\eta$. Uniform Stirling gives $\rho=(1+O(1/a))\sqrt r$, so for bounded $x$ as in the statement,
$$
\lambda_c h^2=\tfrac12[\log(2v_a)-\log\log v_a]-\log(1-1/\sqrt r)+x+o(1).
$$
In particular $h\sim\sqrt{2v_c\log v_a}$, $h/\sqrt c\to\infty$, and $h=O(\sqrt{c\log c})$. Formula (3) gives $E_h(c,s-c)/B_c=(1+o(1))(\rho-1)e^{-x}$. If $r\$ remains bounded, formula (3) at $a$ gives $E_h(a,s-a)/B_a=o(1)$ since $r\ge1+\eta$ makes the exponential power of $a$ strictly greater than $1/2$. For $r\ge K$, with a sufficiently large absolute constant $K$, (1) gives the same conclusion uniformly since $h^2/a\ge (K/2+o(1))\log v_a$ (and the final exponential in (1) vanishes). The two estimates cover every possible $r$. Now $B_a/(B_a-B_c)$ stays bounded, so subtracting the base products and tails gives the law. The first nonnegative height is localized by bracketing the center with $x=\pm\epsilon$, the single-crossing theorem, and the vanishing mesh in $x$.

## Exact fixed-edge limiting recurrence and experiment

For fixed $t,h$ let $\Phi_t(h)=\lim_{s\to\infty}H_h(t,s-t)/c_s$. Taking the limit in the finite prefix formula gives $\Phi_t(1)=1$ and
$$
\Phi_t(h)-\Phi_t(h+1)=4^{-t}[f_h(t)(2^h-1)+2^{-h-1}(g_h(t)-c_t)].
$$
Also $\Phi_t(h)\downarrow p_t$ by (1). Thus $N_t(h)=2^{2t+h}\Phi_t(h)$ is an integer with recurrence
$$
N_t(h+1)=2N_t(h)-2^{h+1}f_h(t)(2^h-1)-(g_h(t)-c_t).
$$
[edge_limit_agent42.py](../sims/edge_limit_agent42.py) implements the integer recurrence and tests every pair $1\le a<c\le1000$ at all relevant heights. Exact result: 499500 pairs, cutoff 204, no zero, no positive-to-nonpositive reversal, no pair positive at height 2. The cutoff is rigorous for this finite range: once \$\Phi_{t+1}(h)<p_t\$ for every $t<1000$, monotonicity in height and the strictly decreasing $p_t$ force every later pair positive. The experiment is for the limiting functions, NOT a proof of all finite-$s$ signs or a bound on the absolute $A$.

The remaining tasks are effective finite bounds or a fully nonasymptotic comparison, and exact arithmetic exclusion of the single candidate collision. The new results are independent of the previous compact-fraction restriction but remain author-level, pending independent review.

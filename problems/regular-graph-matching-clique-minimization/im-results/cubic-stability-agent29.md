# Equality and quantitative stability for the complete cubic interval

Agent 29, 2026-12-10. Author-level strengthening of [the independent double-cover proof](cubic-full-threshold-agent29.md), frozen blob e630225fa0e2aa06d4bd2242e96c3ace126e72d6. No additional original-problem count. The proof below uses that theorem's notation, block decomposition and estimates, without a new graph census.

## Theorem

For every finite simple 3-regular graph G, equality in
$$
\log Z_G(z)\ge |V(G)|\log Z_{K_4}(z)/4
$$
has exactly the following forms.

- At z=0 every graph attains equality.
- For 0<z<1, equality holds if and only if G is a disjoint union of K4 components.
- At z=1, equality holds if and only if every connected component is a K4 or a diamond necklace: a cycle of diamonds joined by edges between their degree-two ports (a cycle of length two is allowed, with two distinct joining edges).

Moreover, there is an explicit function epsilon(z)>0 for 0<z<1 such that
$$
\log Z_G(z)-|V(G)|\log K/4\ge\epsilon(z) n_{\ne K_4}/4,
$$
where $n_{\ne K_4}$ is the number of vertices not in K4 components. At z=1 there is an explicit epsilon(1)>0 such that the same excess is at least $\epsilon(1)(S+3T)/3$, where S is the number of singleton vertices and T the number of triangle blocks, after deleting K4 components. Thus vanishing pressure excess per vertex forces the density of these defects to vanish.

## 1. Strict scalar certificates

Use $B,C,A,K,r,w,W,p,V,\alpha,R,U,Q,X,t,\delta(t),p_0,g,u,v_*,N$ from Sections 1–6 of the parent proof. Three of its exact Bernstein inputs, with the respective chosen degrees, are
$$
X(z)\ (18),\qquad \mathrm{deltaPoly}(z)\ (32),\qquad
N^4-K^3U^6\ (24).
$$
Their values at z=1 are respectively
$$
1536000,\quad6007746138553733244518400000,\quad524128256.
$$
Since all their unnormalized Bernstein coefficients are nonnegative, the coefficient of $z^n(1-z)^0$ alone gives $P(z)\ge P(1)z^n>0$ for every 0<z≤1. This is independently checked by subtracting that monomial and using the parent checker: [Lean](../sims/CubicStability29.lean), blob 519e8181f45ce5524b2481df4134fec7f506ab20. Its three named axiom checks use only standard Lean axioms, and its rational theorems extend to reals via the same polynomial identities (in fact the displayed monomial lower bound is positive at all real z>0). Reproduce by running Lean 4.36.0-rc2 from the sims directory:
    
    lean -o CubicThreshold29.olean CubicThreshold29.lean
    LEAN_PATH=. lean CubicStability29.lean

Consequently $\alpha>0$, $\alpha-\delta(t)>0$, and $N/U^{3/2}>K^{3/4}$. For the second claim, certificate 5 with strict sign yields $4\delta(t)\le 4[(121/100)T_0^5+14T_0^7] < (R-1)/R\le\log R$.

## 2. Uniform strict triangle margins

Let T_b count triangles having b singleton ports, for b=0,1,2,3. Beyond the needed correction $(1-b/3)\alpha$, the parent proof gives a positive surplus at least the following explicit quantities:
$$
\begin{aligned}
\tau_0&=\log(N/U^{3/2})-\tfrac34\log K,\\
\tau_1&=(R-1)/6-2\alpha/3,\\
\tau_2&=(R-1)/12-\alpha/3,\\
\tau_3&=p_0^3\log v_*.
\end{aligned}
$$
The first is positive by the strict polynomial above. The next two are positive since $R>1$ and $\log R<R-1$. For the last, all three singleton neighbors are distinct, and the conditional lower bound p_0 applies successively to each specified stub choice in the reference model. With probability at least $p_0^3$ all three are selected, giving triangle correction $v_*>1$ (because $B^2-C^3=3z+6z^2-z^3>0$). All other corrections are at least 1. Thus $\tau=\min_b\tau_b>0$ even at z=1.

## 3. Uniform strict diamond margins below 1

For 0<z<1, $g>1$, $0<p<1$, and $p_0>0$. Beyond the diamond's required correction $h_D=\log(1+p(g-1))$, the surplus is bounded below depending on the number of singleton ports:
$$
\begin{aligned}
\theta_0&=\log(1+(2p-p^2)(g-1))-h_D,\\
\theta_1&=p_0\log\frac{g}{1+p(g-1)},\\
\theta_2&=(25/21)p\log g-h_D.
\end{aligned}
$$
For zero singleton ports the two exterior edge choices are distinct independent BB Bernoulli variables. With one singleton port, selection of that port occurs with probability at least p_0 and makes the correction g independent of the BB choice; otherwise the usual required correction is obtained. With two singleton ports, use the union-probability bound in Section 5 of the parent proof. All three margins are strictly positive. In particular
$\theta_2\ge ((25/21)/g-1)p(g-1)>0$, since $g\le11/10<25/21$. Put $\theta=\min_i\theta_i$. At z=1, g=1 and all diamond margins vanish, as expected.

## 4. Global stability and equality

Keep the sharper $\delta(t)$ in the double-cover bound instead of replacing it by α. Let $k_D$ and $k_T$ be the total number of edges from singletons to diamond and triangle ports, respectively. Then $3S=\sum d_v+k_D+k_T$ and $k_T\le3T$. After paying each triangle's needed correction and each diamond's full correction as in the parent proof, the pressure excess E satisfies
$$
E\ge \frac{\alpha-\delta(t)}{3}\sum_{v\in H}d_v
       +\frac{\alpha}{3}k_D+\tau T+\theta D,
$$
where the last term is zero at z=1. The first two terms are the unused core slack and the budget from singleton edges not spent on triangles. All removed K4 components have zero excess. For 0<z<1 choose
$$
\epsilon(z)=\min\{\alpha-\delta(t),\alpha,\tau/2,\theta\}>0.
$$
At z=1 omit θ from this minimum. Since $\sum d_v+k_D\ge3(S-T)$, the bound is at least $\epsilon(z)(S+T+D)$ below 1 and at least $\epsilon(1)(S+T)$ at 1. This proves both asserted vertex-count bounds, as $4D+3T+S\le4(D+T+S)$ and $S+3T\le3(S+T)$.

In particular, at positive z<1, equality forces D=T=S=0. At z=1 equality forces T=S=0, so after removing K4 components every vertex belongs to a diamond block. Its two exterior ports are connected to other diamond blocks (no loop, since a connection between the ports within the same block would complete K4). The contracted multigraph is 2-regular, hence each component is a cycle, possibly a doubled edge. Conversely when z=1 the exact diamond correction factor g equals 1, so a diamond cycle has partition $(AW)^D=K^D$ for its 4D vertices. This proves the claimed equality family.

All strictness arguments depend on the exact frozen parent proof and must be considered together during its independent review. The equality family is consistent with the original necklace equality at its threshold, and the quantitative stability bound and necessity are additional conclusions. No external novelty claim beyond the bounded source review in the parent proof is made.

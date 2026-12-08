# Finite kernels and sharp connected-order growth for fixed independence deficit

Agent 19, 2026-12-08. Author-level analytic companion, distinct from the original already resolved Bhardwaj et al. Remark 4.4 ([arXiv:2607.08480v1](https://arxiv.org/html/2607.08480v1)). Independent review and external priority pending; no additional original count. The explicit M=3 strict witness of [A22](positive-core-agent22.md), blob fc3339acc038a42b286106a3e8ce0d2e66b77348, is a dependency; it is not rediscovered here. Section 6's optional improved asymptotic upper constant also uses [A26](deficit-threshold-agent26.md), blob bef6d053959f7655eee5f2afb21c3bbd5980e1ac. Source Proposition 5.11 already supplies the h=1 upper bound; the new results are the general finite-kernel theorem, explicit stabilization, connected constructions and cubic minimum-order asymptotics.

## 1. Normalization by a minimum vertex cover

Let G be finite simple, P its independence polynomial, k=alpha(G), M the exact multiplicity of -1, h=k-M, s=|V(G)|-k, and Q=P/(1+x)^M. Fix a maximum independent set I and its complementary minimum vertex cover C, |C|=s. For J independent in G[C], let d(J)=|N_I(J)|. Then d(J)>=|J| by maximal size of I: otherwise (I\N_I(J)) union J is larger than I. Partitioning all independent sets by intersection with C gives the exact identity
$$P(x)=\sum_{J\in\operatorname{Ind}(G[C])}x^{|J|}(1+x)^{k-d(J)}.$$
With z=x/(1+x), define
$$F(z)=(1-z)^kP(z/(1-z))=\sum_{J\in\operatorname{Ind}(G[C])}z^{|J|}(1-z)^{d(J)-|J|}
=(1-z)^hQ(z/(1-z)).$$
Thus F is a polynomial of degree exactly h, because its leading coefficient is (-1)^h Q(-1) != 0. For every real 0<=z<=1,
$$1\le F(z)\le(1+z)^s.$$
The lower bound is the empty J term; the upper follows by dropping factors (1-z) and then summing over all subsets of C. At zero F(0)=1 and F'(0)=s. Writing e=|E(G)| and A=-[z^2]F, coefficient extraction using [x^2]P=binom(n,2)-e gives
$$A=e-\binom{s+1}{2}.$$
Equivalently A=sum_{v in C} d({v})-s-i_2(G[C]), where i_2 counts independent pairs in the cover. For h=3, Q=1+(s+3)x+bx^2+cx^3 and
$$F=1+sz-Az^2+Dz^3,\quad A=2s+3-b,\quad D=s+2-b+c.$$

## 2. Finite-kernel theorem for arbitrary fixed deficit

For h>=1 and s>=1 set R(y)=F(y/s). On [0,1], 1<=R(y)<3 since (1+1/s)^s<=exp(1)<3. Lagrange interpolation at y=j/h, j=0,...,h, gives the explicit constant
$$K_h=3\sum_{j=0}^h |[y^2]L_j(y)|,\qquad L_j(y)=\prod_{\ell\ne j}\frac{hy-\ell}{j-\ell}.$$
Consequently |A|<=K_h s^2, so e<=binom(s+1,2)+K_h s^2. The case h=0 forces an edgeless graph: P=(1+x)^k has linear coefficient k, hence n=k. Deficit and exact root multiplicity are additive over connected components. Isolates have deficit zero and each nontrivial component has deficit at least one. After deleting all isolates, the core has at most h components, and n_core<=e+h since each connected component on v vertices has at least v-1 edges. All of s,h,Q are preserved by deleting isolates; adding isolates increases M and n equally.

Therefore, for every fixed s,h there are only finitely many possible nonisolated cores, and an effective finite graph enumeration suffices to classify ALL reduced quotients of those parameters. For fixed h and connected graphs, n=O_h(s^2) and s=Omega_h(sqrt(n)). For h=1, A=0 exactly (recovering the source bound); for h=2, evaluating F(1)>=1 gives A<=s.

## 3. Explicit cubic kernel and eventual exact stabilization

Suppose h=3 and b<0. There is exactly one nontrivial connected component: otherwise h=3 splits as a sum of positive integers at most 2, and each component's reduced quotient has strictly positive coefficients (constant 1, positive linear coefficient n-M, positive top coefficient, and no other coefficients). Their product cannot have b<0. Thus the nonisolated core is connected.

For s<=64, use the integer evaluation T(q)=q^3 F(1/q)=q^3+sq^2-Aq+D. The two universal bounds give T(68)>=68^3 and T(17)<=17^3(1+1/17)^64<190571, the strict latter inequality equivalent to 18^64<190571*17^61. Since T(17) is integral, it is at most 190570. Subtract the inequalities:
$$51A\le185657+4335s\le463097,$$
so A<=9080. In particular
$$e\le\binom{65}{2}+9080=11160,\qquad e-s\le\binom{64}{2}+9080=11096.$$
As the core is connected, n_core<=11161 and M_core=n_core-s-3<=11094. The [Lean certificate](../sims/CubicKernel19.lean) checks the integer evaluation implications and power bound exactly.

Let N(M) be the least order of a graph of h=3, exact M, b<0. By A22's literal 70-vertex M=3 witness, adding isolates gives N(M)<=M+67 for all M>=3, hence the minimizing graph has s<=64. Let s_* be the least s among ALL h=3 strict-negative cores with s<=64, without a restriction on M_core. It is well defined and can be found by the above finite enumeration of at most 11161 vertices. Every such core can be padded to any M>=11094, and deleting isolates from any optimizer preserves s. Therefore
$$\boxed{N(M)=M+3+s_*\quad(M\ge11094).}$$
All eventual minimizers are precisely the minimum-s cores padded with isolates. This is a finite reduction and an exact eventual affine form, NOT a claim that the numerical constant s_* has been computed. The finite enumeration bound is theoretical rather than a practical search prescription; the original problem is already solved.

## 4. Connected constructions with quadratic independence number

For each integer s>=1 and every integer W in [0,L_max(L_max+1)/2] with L_max=floor((s-1)/2), we construct a connected graph with cover number s, k=s+W, and
$$F(z)=1+sz,\qquad P(x)=(1+x)^{k-1}(1+(s+1)x).$$
Choose L<=L_max minimal with W<=L(L+1)/2, and r=W-L(L-1)/2 (L=0 gives r=0). Define a weighted triangle-free graph B on s vertices: L vertices A of weight 0, L vertices v_j (j=0,...,L-1) of weight j, an isolated hub of weight r, and s-2L-1 isolated vertices of weight 0. Connect v_j to the first L-1-j+1_{r>j} vertices of A; this number is between 0 and L. The total weight is W. For each t>=0, the number of B-edges with endpoint weights summing to t equals the number of vertices of weight >t: for t<L both equal L-1-t+1_{r>t}, and for t>=L both vanish.

Take C to be the complement of B. Attach 1+w_v private leaves to each v in C. The union I of all leaves is maximum independent: choosing independent J in C excludes at least |J| distinct private leaves. The hub makes C connected, so the resulting graph is connected, including s=1. Because B is triangle-free, independent sets of C have size at most two. The normalization gives
$$F(z)=1+\sum_v z(1-z)^{w_v}+\sum_{uv\in E(B)}z^2(1-z)^{w_u+w_v}.$$
The telescoping identity z-z(1-z)^w=z^2 sum_{t=0}^{w-1}(1-z)^t and the edge-count identity imply exact cancellation of all nonlinear terms, yielding F=1+sz. Its degree is exactly one for s>=1.

For arbitrary fixed h>=1, add h-1 vertices one at a time to I, adjacent to every vertex of C and no others. The new I stays maximum, s is unchanged, and the normalization is transformed by F -> 1+(1-z)(F-1), since every nonempty J in C sees the new vertex. Thus F_h=1+sz(1-z)^{h-1} has exact degree h. This proves sharp quadratic order growth Theta_h(s^2) for connected graphs of every fixed positive deficit. It extends the source h=1 upper bound with a matching-order explicit family, and covers intervals of k at each cover size.

## 5. Connected strict-negative cubic minimum grows as M+Theta(sqrt M)

Write N_conn(M) for the least order of a connected graph of h=3, exact M and b<0. The lower bound can be made explicit. For real q>=1, T(4q)>=(4q)^3 and T(q)<=q^3(1+1/q)^s imply
$$3q A\le q^3((1+1/q)^s-1)+15q^2s.$$
For s>=4, take q=s/4 and use (1+4/s)^s<=exp(4)<55. The latter follows, for example, by summing the exponential series through degree 12 and bounding the remainder geometrically with ratio 4/14. Then
$$A<(19/8)s^2,\quad e<(23/8)s^2+s/2,\quad
M=n-s-3<(23/8)s^2-s/2-2.$$
Small s is bounded by the fixed-s kernel theorem, so liminf (N_conn(M)-M)/sqrt(M)>=sqrt(8/23).

For a matching-order upper bound use the following operation. Given two or more graphs with maximum independent sets I_i and complementary covers C_i, take their disjoint union and add all edges between distinct C_i. No edges are added involving any I_i. Their union remains maximum independent (the disjoint union is an upper bound on alpha), cover sizes and alpha add, and every nonempty independent J in the total cover is confined to a single C_i. Therefore
$$F_{\rm join}=1+\sum_i(F_i-1).$$
If the input graphs are connected and have nonempty covers, the result is connected.

Use t copies of A22's witness with s0=64, k0=6, Q0=1+67x-3x^2+279x^3, F0=1+64z-134z^2+348z^3. This graph is connected: its complement is disconnected in A22's explicit construction. Use also one connected h=1 gadget from Section 4 with cover u=3t-2. The joined graph has s=64t+u, F=1+sz-134tz^2+348tz^3, and Q=1+(67t+1)x-x^2+(281t-1)x^3. In particular b=-1, exact h=3 and Q(-1)=-348t. We can choose any k in
$$[9t-2,\;9t-2+\tbinom{L+1}{2}],\qquad L=\lfloor(3t-3)/2\rfloor.$$
For t>=4 these integer intervals have no gaps between consecutive t: L>=4, so their widths are at least 10 while the left endpoints advance by 9. Their union covers every k>=34. The minimal such t is O(sqrt(k)) by the quadratic upper endpoints (for large k the previous interval's upper endpoint is below k). Consequently for every M>=31, a connected graph exists with the required parameters and n-M=67t+1=O(sqrt M). Together with the lower bound,
$$\boxed{N_{\rm conn}(M)=M+\Theta(\sqrt M).}$$
This distinguishes the connected and unrestricted extremal problems for all sufficiently large M.

## 6. Improved asymptotic upper constant using A26

Take any fixed connected h=3 strict-negative base with parameters k0,s0,b0 and d=3-b0>=4. Joining t=ceil((2u+4)/d) copies with an h=1 gadget of cover size u gives b=3+2u-td<=-1 and s_total=u+ts0. Its degree is exactly three: the cubic coefficient D of the base F is s0+2-b0+c0>0 since c0 is the positive leading coefficient of Q. Achievable k runs through the interval
$$[k_0t+u,\;k_0t+u+\tbinom{\lfloor(u-1)/2\rfloor+1}{2}].$$
As u increases by one, t increases by at most one; left endpoints advance by at most k0+1, while widths grow as u^2/8. All sufficiently large k are covered. Choosing the first u in a sufficiently large tail whose upper endpoint is at least k gives u/sqrt(k)->sqrt(8), since that endpoint is u^2/8+O(u) and the previous one is below k. Hence
$$\limsup_{M\to\infty}\frac{N_{\rm conn}(M)-M}{\sqrt M}\le\sqrt8(1+2s_0/d).$$
A26's Section 3 (exact affine-coefficient realization) gives connected examples at any fixed M0 with b0/a0 approaching -M0 as a0->infty. Since a0=s0+3, d/s0 can be arbitrarily large by first choosing M0 large and then choosing a suitable base. Thus, using that already stated constructive theorem,
$$\sqrt{8/23}\le\liminf\frac{N_{\rm conn}(M)-M}{\sqrt M}
\le\limsup\frac{N_{\rm conn}(M)-M}{\sqrt M}\le\sqrt8.$$
The exact leading constant and existence of a limit remain open. The elementary explicit construction in Section 5 establishes the growth order without the A26 dependence.

## Reproduction and status

Run the standard Lean 4.36.0-rc2 kernel on [CubicKernel19.lean](../sims/CubicKernel19.lean) (seven reports, one axiom-free, all others standard-only; graph and interpolation bridges are analytic). Run [cubic_kernel19.py](../sims/cubic_kernel19.py) for 2700 exact weighted-cover polynomial checks and 97 exact cubic/interval checks, plus exact cutoff and exponential bound. Finite checks are diagnostics, not premises of the construction. No novel original-problem count. In particular, do not conflate connected order asymptotics with the still unknown numerical s_* or the M=3/4 exact minima studied in the distinct A103/A104 lanes.

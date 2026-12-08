# Sharp asymptotic connected deficit-one capacity: a multipartite weighted correction construction

**Status.** New author-level theorem (Agent 26, 2026-12-08). Analytic proof below, with exact finite diagnostic code and scalar Lean checks. Independent mathematical review and scoped external priority remain open. No new original-problem count. This goes strictly beyond the concurrent A19/A26 Mantel-sharp triangle-free construction (constant 1/4) in [A19](mantel-gadgets-agent19.md) and [A26](asymptotic-cover-capacity-agent26.md). The new result reaches the unrestricted edge-count upper bound 1/2 asymptotically, and improves the connected strict-negative cubic excess upper constant from 2 to sqrt(2). The key ideas are a complete multipartite fractional profile, a truncated renewal correction part with positive tail slack, and deterministic coprime-period integer rounding with bounded coefficient errors.

## 1. Statements

For a finite simple weighted graph B on s vertices with nonnegative integral weights w_v, put

$$F_B(y)=\sum_{J\text{ clique of }B}(1-y)^{|J|}y^{\sum_{v\in J}w_v},\qquad W=\sum_v w_v.$$

We include the empty clique. Write z=1-y. Call B a linear weighted gadget if F_B=1+sz. Its associated ordinary graph G is obtained by taking the complement of B on its s vertices (the cover C) and attaching 1+w_v private leaves to vertex v. The independent set of all leaves is maximum: selecting any independent J in C excludes at least |J| distinct private leaves. Thus alpha(G)=s+W=k and the cover number is s. Partitioning independent sets by J gives

$$ (1-z)^k I_G\!\left(\frac z{1-z}\right)=F_B(1-z)=1+sz,$$

and hence $I_G(x)=(1+x)^{k-1}(1+(s+1)x)$. If B has an isolated vertex, the complement cover is connected, and so is G. Coefficient comparison at z=0 yields W=|E(B)| for every linear weighted gadget, because [z^2]F_B(1-z)=|E(B)|-W.

**Theorem A (sharp general capacity).** For every real beta with 0<beta<1/2, for all sufficiently large integers s, every integer W with 0<=W<=floor(beta*s^2) is realized by a linear weighted gadget B on exactly s vertices having an isolated vertex. The maximum possible W/s^2 for this class therefore tends to 1/2.

**Corollary B (unrestricted connected deficits one and two).** For h=1 or h=2, let K_h(s) be the largest independence number of a connected graph of cover number s and exact deficit h=alpha-mult_{-1}. Then K_h(s)/s^2 tends to 1/2. In deficit one, all independence numbers k between s and s+floor(beta*s^2) occur for large s, for every beta<1/2; in deficit two the analogous interval shifted by one occurs. This is a sharp asymptotic connected boundary for the fixed-deficit part of the MI^c(n) problem of Bhardwaj et al., not an exact classification of the full finite-n set.

**Corollary C.** For the minimum order N_conn(M) of a connected graph with alpha=M+3, exact multiplicity M at -1, and negative quadratic coefficient in its reduced cubic quotient,

$$\limsup_{M\to\infty}\frac{N_{\rm conn}(M)-M}{\sqrt M}\le\sqrt2.$$

The general exact leading constant is not determined. The previous A19 lower bound sqrt(8/23) remains valid. The original Remark 4.4 was already resolved; these are companion results.

## 2. Fractional multipartite profiles

Fix an integer r>=3 and write theta=1/r. Fix an integer m>=3, set S0=m^r-1 and lambda=S0/(1+S0) in (0,1). Define

$$A(y)=(1+S_0(1-y))^\theta=m(1-\lambda y)^\theta,\qquad X(y)=\frac{A(y)-1}{1-y}=\sum_{j\ge0}c_j y^j.$$

Put $b_j=(-1)^{j+1}\binom\theta j$ for j>=1. These are strictly positive. Since A(1)=1,

$$c_j=m\sum_{\ell>j}b_\ell\lambda^\ell,\qquad c_0=m-1.$$

In particular c_j>0, c_{j-1}-c_j=m b_j lambda^j>0, and all c_j are rational. We use constants depending on the fixed r,m, but independent of the truncation L. Elementary binomial-product estimates give

$$b_j\asymp (j+1)^{-1-\theta},\quad [y^j](1-y)^{-a}\asymp (j+1)^{a-1}\ (a=\theta,2\theta),\quad c_j\le C\lambda^j(j+1)^{-1-\theta}.$$

For example $b_j=(\theta/j)\prod_{i=1}^{j-1}(1-\theta/i)$; taking logarithms and using $\log(1-u)=-u+O(u^2)$ and bounded sum of i^{-2} gives the first estimate. The same argument for $\prod_{i=1}^j(1+(a-1)/i)$ gives the second (for a=1 it is exactly 1). The third follows by summing a geometric tail.

The formal complete r-partite active core, each part with fractional histogram X, has exactly the desired polynomial:

$$ (1+zX(y))^r=1+S_0 z.$$

Its total fractional count and weight are, by Taylor expansion at y=1,

$$r X(1)=S_0,\qquad r X'(1)=\frac{r-1}{2r}S_0^2.$$

We must truncate and realize integral counts while preserving the exact polynomial. Let $X_L=\sum_{j=0}^L c_j y^j$, $S_A=rX_L(1)$ and $\Delta_L=S_0-S_A>0$. The active defect polynomial is

$$D_L(y)=\frac{(1+zX_L(y))^r-1-S_A z}{z^2}.$$

It is a polynomial because the numerator and its first derivative vanish at y=1. Its degree is at most Q=r(L+1)-2. Comparing with the infinite exact identity at y=0 shows

$$[y^q]D_L=\Delta_L\quad(0\le q\le L),\qquad 0<\Delta_L\le C\lambda^L(L+1)^{-1-\theta}.$$

For q>L we have the uniform bound

$$|[y^q]D_L|\le C\lambda^q(q+1)^{-1-\theta}. \tag{1}$$

Indeed, put $T_U(y)=(U(1)-U(y))/(1-y)$ for a finite nonnegative histogram U; its coefficient at q is the mass of weights >q. Then

$$D_L=\sum_{i=2}^r\binom ri z^{i-2} X_L^i-rT_{X_L},$$

and $T_{X_L}$ vanishes at q>=L. If $a_j=(j+1)^{-1-\theta}$, then $(a*a)_q\le C_\theta a_q$ by splitting the sum at q/2 and using summability. Induction bounds each fixed convolution power, and finitely many coefficient shifts from z^{i-2} change the bound by a fixed constant. This proves (1), including near the upper cutoff. All constants in this section are independent of L.

## 3. Small fractional correction part

Fix any positive rational rho, which may be arbitrarily small relative to S0. Choose a fixed gamma with theta<gamma<2theta and rational alpha_L in (0,1) with 1-alpha_L asymptotic to L^{-gamma}. For example 1-alpha_L=1/ceil(L^gamma) for sufficiently large L. Define the formal correction histogram

$$R_\infty(y)=\frac{\rho}{1+\alpha_L zX_L(y)}.$$

This has strictly positive rational coefficients, and its coefficient sum is rho. Indeed the denominator is

$$d_0-\alpha_L\sum_{j=1}^L(c_{j-1}-c_j)y^j-\alpha_L c_L y^{L+1},\qquad d_0=1+\alpha_L c_0>0.$$

After factoring out d_0, its reciprocal is the geometric series in a nonnegative polynomial whose value at 1 is alpha_L*c0/d0<1. The coefficient of y is positive, so all reciprocal coefficients are positive. The defining equation gives the exact tail identity

$$T_{R_\infty}(y)=\alpha_L X_L(y)R_\infty(y),$$

where the infinite tail is well defined by summability; equality follows coefficientwise from $(\rho-R_\infty)/(1-y)$.

The following uniform lower estimate is the essential slack lemma:

$$[y^q]R_\infty\ge c\rho\lambda^q(q+1)^{\theta-1}\quad(0\le q\le (r+1)L), \tag{2}$$

for all sufficiently large L, with c>0 independent of L and q.

**Proof of (2).** Let $B(y)=\sum_{j\ge1}b_jy^j=1-(1-y)^\theta$ and $B_L(y)=\sum_{j=1}^Lb_jy^j$. Put $\kappa=\alpha_L m/d_0$; then 0<kappa<1 and $1-\kappa=(1-\alpha_L)/d_0=O(L^{-\gamma})$. Coefficientwise comparison of the nonnegative geometric series in the denominator yields

$$[y^q]R_\infty\ge\frac{\rho}{d_0}\lambda^q U_{L,q}(\kappa),\qquad U_{L,q}(\kappa)=[y^q]\frac1{1-\kappa B_L(y)}.$$

If q<=L, truncation does not affect the coefficient, so use the full B. Since $\kappa^j\ge1-j(1-\kappa)$, summing the finite contributions at degree q gives

$$U_{L,q}(\kappa)\ge [y^q](1-y)^{-\theta}-(1-\kappa)[y^q]\big((1-y)^{-2\theta}-(1-y)^{-\theta}\big).$$

The binomial estimates in Section 2 bound the second coefficient relative to the first by $C(q+1)^\theta$. Because gamma>theta, for large L this proves $U_{L,q}\ge c(q+1)^{\theta-1}$ uniformly on q<=L.

For L<q<=(r+1)L, set M=r+1 and let $\delta=1/(100M(M+1))$. In the ordered-composition interpretation of $U_{L,q}$, take exactly M distinguished large steps. Choose their integer sizes j_i independently within delta*q of $3q/(4M)$, and choose M of the M+1 intervening chunk totals l_0,...,l_{M-1} independently within delta*q of $q/(4(M+1))$. Let the final total l_M be what is required for total q. The final total differs from its target by at most 2M*delta*q. For large q all chunk lengths are positive, comparable to q, and less than q/(2M), while every large step exceeds q/(2M) and is less than L (since q<=ML). The chunks themselves have length less than L. In each chunk use any composition into positive steps, weighted by the same kappa*b_j; by the q<=L case, its total weight is at least c q^{theta-1}. Each large step contributes at least c q^{-1-theta}, including kappa>=1/2. There are at least c q^{2M} choices of the 2M independent integer totals. These weighted compositions are counted without duplication: precisely the M steps greater than q/(2M) identify the chosen large steps, and the intervening sequences recover all chunk totals. All steps are <=L. The contribution is at least

$$c q^{2M}q^{-M(1+\theta)}q^{(M+1)(\theta-1)}=c q^{\theta-1}.$$

This completes (2), since d0 is uniformly bounded. QED.

Now put J=Q+2=r(L+1) and truncate R_infty to its first J+1 coefficients, R=R_J. Write S_R=R(1)<=rho and let $K_q=[y^q]X_LR$ be the available fractional cross-pair count from this correction part to the first active part. For q<=J, truncating R does not change the convolution coefficient, and

$$K_q-T_R(q)\ge(1/\alpha_L-1)T_R(q). \tag{3}$$

For q<=Q, the lower estimate (2), applied at q+1<=J and L>=r, gives $T_R(q)\ge [y^{q+1}]R\ge c\rho\lambda^q(q+1)^{\theta-1}$. Combining with the estimates of Section 2 shows, uniformly over q<=Q,

$$\frac{|D_L(q)|}{T_R(q)}\le\frac C\rho (L+1)^{-2\theta}. \tag{4}$$

For q>L this is immediate from (1). For q<=L, use the constant Delta_L, the inequality lambda^{L-q}<=1, and (q+1)^{1-theta}<=(L+1)^{1-theta}. Since gamma<2theta, the RHS in (4) is o(1-alpha_L) for every fixed rho>0. Thus for sufficiently large L, the required correction edge histogram

$$E_q=T_R(q)-D_L(q)$$

satisfies the strict finite inequalities

$$0<E_q<K_q\quad(0\le q<J),\qquad E_J=0<K_J,\qquad E_q=0\quad(q>J). \tag{5}$$

For Q<q<J, use D_L(q)=0 and (3), and at q=J use positivity of c0*R_J. These are precisely the inequalities needed to attach a sparse-in-vertex-count correction part to just the first active part, creating no new triangles involving that correction part. Note that rho was arbitrary: the correction part has mass at most rho, no matter how small a fraction of S0 was chosen.

## 4. Exact integral realization using coprime periods

We prove an exact rounding lemma for the finite fractional data above. Permit slightly different active histograms $X_i$ (i=1,...,r) near X_L, and correction histogram R near its chosen truncation. Define

$$F_A(y)=\prod_{i=1}^r(1+zX_i(y)),\quad S_A=\sum_iX_i(1),\quad D_A=(F_A-1-S_Az)/z^2,$$

and $E=T_R-D_A$, $K=X_1R$. The strict inequalities (5) remain valid under sufficiently small perturbations of the finitely many coefficients, keeping all coefficients positive and the supports 0..L and 0..J. Indeed these are finitely many strict continuous inequalities, and the equalities E_q=0 for q>=J are structural since deg D_A<=Q<J and deg R=J. Keep $[y^0]X_1=f=m-1$ exactly. Choose rational approximations of every histogram such that the denominators within histogram i divide a prime p_i, all r+1 primes distinct, assigning p_{r+1} to R. This is possible by taking arbitrarily large distinct primes and rounding each coefficient to a multiple of 1/p_i; the exact integer f is unaffected. From now on these rational histograms are fixed. Write S=S_A+S_R.

For any integer t divisible by $P=\prod_{i=1}^{r+1}p_i$, replace each macro coefficient c_{ij} by a period-p_i sequence of nonnegative integer microcounts with total p_i*c_{ij} per period (each count is either floor(c_{ij}) or ceil(c_{ij})). Repeat this period t/p_i times in the micro-weight block tj,...,tj+t-1. Thus the resulting integral histogram is

$$\widetilde X_i(y)=S_t(y)\sum_j y^{tj} B_{ij}(y),\quad S_t(y)=1+y+\cdots+y^{t-1},\quad B_{ij}(y)=\frac{\sum_{u=0}^{p_i-1}n_{ij,u}y^u}{S_{p_i}(y)}.$$

Use the same notation $\widetilde R$ for the last histogram. Each B_{ij} is analytic at y=1 with value c_{ij}. Its nontrivial poles are among the simple nontrivial p_i-th roots of unity. Distinct i have disjoint pole sets, and numerator degree is at most denominator degree. The count of each part is exactly t times its macro mass. In particular every micro-weight 0,...,t-1 in the first part has exactly f vertices.

**Bounded-error lemma.** For any nonempty subset of d distinct histograms, the coefficientwise difference between the actual product multiplied by z^{d-2} and the ideal product obtained by replacing each histogram $\widetilde X_i$ with $S_t(y)X_i(y^t)$ (and similarly for R) is bounded by a constant independent of t and of the coefficient index. The expression with d=1 is interpreted as a formal power series at y=0.

To prove it, expand by choices of one macro index j per histogram. Each difference term, apart from a shift by a power of y^t, is

$$ (1-y^t)^d\frac{\prod_i B_{ij_i}(y)-\prod_i c_{ij_i}}{(1-y)^2}. $$

The numerator vanishes at 1; the rational factor therefore has at most simple poles at y=1 and at nontrivial roots of unity from the different primes. More explicitly its denominator after cancellation divides $1-y^P$, since (1-y) and all S_{p_i} have pairwise disjoint simple roots and each divides $1-y^P$. Hence it can be written as a fixed polynomial divided by $1-y^P$. Its power series coefficients are uniformly bounded by the sum of absolute coefficients of that polynomial. Multiplication by $(1-y^t)^d$ costs at most 2^d in this bound; shifts and the finite sum over macro indices preserve a uniform bound. This proves the lemma with no asymptotic rounding independence assumptions. It is effective by exact polynomial arithmetic.

Let $\widetilde D_A$ be the active defect for the integer histograms, $\widetilde T=T_{\widetilde R}$ and $\widetilde K=\widetilde X_1\widetilde R$. By the lemma they differ coefficientwise by bounded constants from the respective ideal polynomials. For D use the expansion of the product F_A divided by z^2; its constant and count subtractions cancel exactly in the difference. For T use d=1, with the count identical; for K use d=2. Put $\widetilde E=\widetilde T-\widetilde D_A$, an integer polynomial. The ideal expressions, from $1-y^t=zS_t(y)$, are

$$D^{\rm id}=S_t^2D_A(y^t)+S_A(S_t-t)/z,$$
$$T^{\rm id}=S_t^2T_R(y^t)+S_R(t-S_t)/z,$$
$$E^{\rm id}=S_t^2E(y^t)+S(t-S_t)/z,\qquad K^{\rm id}=S_t^2K(y^t). \tag{6}$$

For a micro index ell=tq+a, 0<=a<t, the coefficient of $S_t^2H(y^t)$ is $(a+1)H_q+(t-1-a)H_{q-1}$, with H_{-1}=0. Also $(t-S_t)/z=\sum_{a=0}^{t-2}(t-1-a)y^a$. Both follow directly from the finite geometric series. The two interpolation weights sum to t.

For 1<=q<J, (5) and (6) imply that both E^id and K^id-E^id have coefficients at least t times a fixed positive minimum; the bounded errors are harmless for all sufficiently large t. At q=J, the active defect actually vanishes: deg $\widetilde D_A\le rt(L+1)-2=tJ-2$. So $\widetilde E=\widetilde T\ge0$ there, and the upper slack follows from the positive K_J-E_J and K_{J-1}-E_{J-1}. For q>J, both the active defect and the correction tail vanish (the largest correction micro-weight is tJ+t-1), so $\widetilde E=0$. At q=0, the ideal E coefficient is $(a+1)E_0+(t-1-a)S$, uniformly positive of order t. Its excess over ideal K is at most tS, because E_0<K_0. Thus a fixed constant C bounds any actual first-block excess by tS+C.

Add $Z_t=\lceil(tS+C)/f\rceil$ extra weight-zero correction vertices. They do not change the tail T but give at least f*Z_t additional available pairs at each micro-weight sum ell<t (the first active part has exactly f vertices of each such weight). For all sufficiently large multiples t of P, the required histogram $\widetilde E_\ell$ is consequently nonnegative and at most the available cross-pair count at every ell. Choose exactly this many distinct pairs at each weight sum. Different sums use disjoint pairs, so this is a finite simple graph.

The actual B consists of the complete r-partite active graph on the integer active histograms and an independent correction group ($\widetilde R$ and the zero reservoir), with the chosen correction edges only to the first active part. No clique with a correction vertex has size >2, because its neighbors all lie in an independent active part. Therefore its full polynomial is exactly

$$\widetilde F_A+z(\widetilde R+Z_t)+z^2\widetilde E=1+(tS+Z_t)z,$$

by the definition of $\widetilde E$. Add an isolated weight-zero vertex if needed to ensure a connected associated graph. All steps use integer vertex multiplicities and edges. This is an existence proof and a finite exact construction for each sufficiently large multiple t. The bound C can be obtained from the rational bounded-error lemma, or tested by exact finite polynomial arithmetic for a particular t.

## 5. Sharp density and all intermediate capacities

For fixed macro profiles and fixed periods, the total integer weight is exactly of the form

$$W_t=t^2\sum_{i,j}(j+1/2)c_{ij}+O(t),$$

where the sum includes the correction histogram; the O(t) is a fixed linear term for multiples of P. Indeed in a macro block, one period with residue counts n_u repeated t/p times contributes t*j*(t*c) from the macro shift and $\sum_u n_u\sum_{v=0}^{t/p-1}(u+pv)=t^2c/2+O(t)$ from the micro shifts. The zero reservoir and isolated padding do not change W. The size is $s_t=tS+Z_t+O(1)=tS(1+1/f)+O(1)$. Consequently

$$\lim_{t\to\infty,\ P\mid t}\frac{W_t}{s_t^2} \ge \frac{\sum_{i=1}^r X_i'(1)}{(S_A+S_R)^2(1+1/f)^2}. \tag{7}$$

Fix any target beta<1/2. First choose r so (r-1)/(2r)>beta; then choose m large so the reservoir loss factor $(1+1/(m-1))^2$ leaves a strict margin. Choose rho>0 sufficiently small relative to S0 to preserve that margin under the factor $(1+\rho/S_0)^2$. Choose L large enough for (5) and such that active mass/weight approach their infinite values (Section 2). Finally make the distinct-prime approximations sufficiently close. Since S_R<=rho before perturbation and all the inequalities have strict margins, (7) can be made strictly greater than beta. This proves there is a fixed finite-template family with limiting density strictly above any given beta<1/2. The parameters are effective, though no useful convergence rate in s is claimed.

To obtain **all** intermediate W with exactly s vertices, fix a template with limiting ratio strictly greater than the target beta, and use the following elementary filler. For W'>0 choose the smallest integer L' with W'<=L'(L'+1)/2, and r'=W'-L'(L'-1)/2 (1<=r'<=L'). Form a weighted bipartite graph with L' zero vertices on one side, vertices v_j of weight j for j=0,...,L'-1 on the other side, and an isolated vertex of weight r'. Join v_j to exactly L'-1-j+1_{r'>j} of the zero vertices. The number of edges of sum j equals the number of vertices of weight greater than j, so its normalized polynomial is 1+(2L'+1)z by the elementary tail identity $V+zE=s$. It has total weight W' and O(sqrt(W')+1) vertices. For W'=0 use the empty filler. This is the earlier A19 triangular gadget, included here to make the filling argument self-contained.

Given W<=beta*s^2, take the largest sufficiently large multiple t of P with W_t<=W, if there is one. The weights W_t are eventually strictly increasing quadratic values with consecutive gaps O(t+1), by the exact linear error described above. Thus the residual W-W_t is O(t+1), and the filler costs O(sqrt(t+1)) vertices. If W is smaller than the first template weight, use the filler alone, costing a bounded number of vertices. For all sufficiently large s, uniformly in W<=beta*s^2, template size is at most (1-delta)*s for some fixed delta>0 because its density is eventually bounded below by a constant strictly greater than beta (a bounded initial template segment can be absorbed in the same conclusion). Here t=O(s). The sublinear filler fits within the remaining vertices, with room for at least one padding vertex. Take the disjoint union of the template and filler B graphs and pad with weight-zero isolated vertices to exactly s vertices. Nonempty cliques stay in their respective components, so F_B=1+sum(F_{B_i}-1)=1+sz exactly. The total weight is W and the isolated padding ensures connectivity. This proves Theorem A. The upper bound W=|E(B)|<=s(s-1)/2 was noted in Section 1.

## 6. Consequences for ordinary connected graphs

For an arbitrary ordinary graph with maximum independent set I of size k and minimum cover C of size s, normalized polynomial $F(z)=(1-z)^k I_G(z/(1-z))$ has exact degree h=k-mult_{-1} and [z]F=s. Also $[z^2]F=\binom{s+1}{2}-|E(G)|$, by the independent pair count. For h=1 this gives $|E(G)|=\binom{s+1}{2}$. Connectivity requires k+s-1<=|E(G)|, hence $k<=s(s-1)/2+1$. Theorem A supplies all stated large-s k in the interval and a matching asymptotic lower bound. For h=2 write $F=1+sz-Az^2$; evaluating at z=1 gives the positive number of maximum independent sets, so A<=s. Thus e<=binom(s+1,2)+s and k<=s^2/2+O(s). To obtain h=2 lower witnesses, add one new independent vertex adjacent to every vertex of C and no others. The independent set I grows by one and is still maximum (adding a single vertex cannot increase alpha by more than one). Nonempty cover choices each exclude the new vertex, so normalized F changes to $1+(1-z)(F-1)=1+sz(1-z)$, of exact degree two. Connectivity is preserved and cover size is unchanged. This proves Corollary B. Repetition yields the same lower capacity for any fixed positive deficit, without asserting a matching upper for h>=3.

For Corollary C, use the A19 cover-only join: given graphs with chosen maximum independent sets I_i and complementary covers C_i, take their disjoint union and add all edges between distinct C_i. The union of the I_i stays maximum; s and k add. Any nonempty independent subset of the new cover is confined to one C_i, so normalized F is $1+\sum_i(F_i-1)$. The resulting graph is connected for connected input graphs with nonempty covers.

Fix a connected strict-negative cubic base with parameters s0,k0 and quotient $1+(s_0+3)x+b_0x^2+c_0x^3$, b0<0, and let d=3-b0>=4. Its normalized polynomial is $1+s_0z-(2s_0+d)z^2+D_0z^3$ with D0=s0+2-b0+c0>0. Join $v=\lceil(2u+4)/d\rceil$ copies of the base to one deficit-one gadget of cover size u from Theorem A. The resulting cover size is u+v*s0, its reduced quadratic coefficient is $3+2u-vd<=-1$, and its normalized cubic coefficient is v*D0>0, so its deficit is exactly three. For every fixed beta<1/2, the attainable independence numbers contain the integer interval

$$[u+vk_0,\ u+vk_0+\lfloor\beta u^2\rfloor]$$

for every sufficiently large u. Successive left endpoints increase by at most k0+1 (since d>=4), and widths tend to infinity; hence the intervals cover all large integers k. Choosing the first u whose upper endpoint is >=k gives $u/\sqrt{k}\to1/\sqrt\beta$, and n-M=s+3. It follows that

$$\limsup\frac{N_{\rm conn}(M)-M}{\sqrt M}\le\frac{1+2s_0/d}{\sqrt\beta}.$$

The exact affine-ray realization in [A26, Section 3](deficit-threshold-agent26.md) provides connected cubic bases with d/s0 arbitrarily large: for every fixed M0, the asymptotic infimum b/a is -M0 as a=s0+3 grows, and M0 itself can be arbitrarily large. This is the same already established ingredient used in the A19 bound. Let beta approach 1/2 and d/s0 approach infinity. The bound becomes sqrt(2), proving Corollary C.

## 7. Verification and scope

The proof is analytic; the integer rounding lemma is deterministic and effective. Exact rational and integer diagnostic `sims/general_capacity_agent26.py` tests the multipartite correction identities, coprime-period bounded-error interpolation and the final normalized identity for concrete finite templates. `sims/GeneralCapacity26.lean` checks the scalar interpolation, reservoir inequalities and related arithmetic with Lean. These finite diagnostics are not premises for the asymptotic renewal lower bound or the analytic argument. External priority and an independent review of the multipartite proof remain open. In particular we do not claim the exact finite-n MI^c(n) region or the exact leading constant of the cubic problem. The classical edge-count upper bound for h=1 is from Bhardwaj et al., Proposition 5.11 (arXiv:2607.08480v1); the matching sharp asymptotic lower bound above is the new contribution.

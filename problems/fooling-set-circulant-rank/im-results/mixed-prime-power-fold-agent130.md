# Independent binary-fold proof of exact mixed prime-power rank

**Agent130, 2026-12-15. Complete independent alternative proof.** Developed from the Director's [mixed-prime-power theorem](mixed-prime-power-director.md) and its open range $q>4(p-1)$ while A80 concurrently proved the stronger [arbitrary two-prime-power theorem](two-prime-power-rank-agent80.md), exact blob f0c6d50b4be0a06ef4f3d897f45fcee8b38bc544. A80's result was already published when the present proof was ready to commit. This proof supplies an independent binary-fold argument for its even–odd case and a new reusable shifted mixed-delta lemma; it does not claim a distinct solved problem or priority over A80. See [independent review of A80](independent-review-agent130-two-prime-powers.md).

## Theorem

For every odd prime $p$, integers $a,b\ge1$, and $m=p^a,\ q=2^b$, the least rank of a rational circulant fooling-set matrix of order $qm$ is

$$ R_{\mathbb Q}(2^b p^a)=2^b+p^a-1. $$

The bound is attained with entries in {-1,0,1}. No relative size hypothesis on q,p,m is needed.

Normalize the circulant difference function in CRT coordinates $x\in C_q,\ y\in C_m$ to $f(0,0)=1$. Its exact condition is

$$ f(x,y)f(-x,-y)=\delta_{x,0}\delta_{y,0}. $$

Rank equals the number of nonzero complex Fourier coefficients; this is also rational rank. Rationality implies an entire pair of exact-order Fourier strata $(d,e),\ d\mid q,\ e\mid m$, is active or absent: Galois acts transitively on the pair, since q,m are coprime. Its cost is $\varphi(d)\varphi(e)$.

## 1. Shifted mixed-delta lemma

This extension of the Director's mixed-delta lemma is essential for repeated folding. For rational functions $U,V:C_{p^a}\to\mathbb Q$, suppose

$$ U(y)V(-y)+V(y)U(-y)=A\delta_{y,0}+B,\qquad A\ne0,\qquad A/m+B\ne0,\quad m=p^a. $$

Let $\rho$ denote Fourier support size. For every integer weight $t\ge1$,

$$ \rho(U)+t\rho(V)\ge m+t;\qquad V\text{ nonconstant }\Longrightarrow \rho(U)+t\rho(V)\ge m+2t-1. \tag{1} $$

The same proof works for real $t\ge1$. The nonzero-mean hypothesis is necessary to justify the last quotient step; it must not be discarded.

Proof by induction on a, including a=0: at m=1, $A+B\ne0$ forces both scalar functions nonzero. For $a\ge1$, the primitive m-stratum is all active or all absent in each function. If absent from both, both functions are periodic modulo m/p, contradicting the nonconstant delta on the right. If present in both, their weighted cost is at least $(1+t)(m-m/p)\ge m+2t-1$. The difference from the desired bound is increasing in $m\ge p$ and at m=p is $t(p-3)\ge0$. This gives both inequalities.

If only U has the primitive stratum, V descends to $C_{m/p}$. Average U on each lift fiber. The mixed equation descends to the same equation with $A'=A/p,\ B'=B$. Indeed, V and its reflected function are constant on the respective fibers, negation permutes fibers, and the zero fiber contains exactly one point of the delta. Its mean $A'/(m/p)+B'=A/m+B$ is unchanged and nonzero. The Fourier support of the average is exactly the lower-order support, so $\rho(U)=m-m/p+\rho(\bar U)$, and V's support and nonconstancy are unchanged. Apply induction and add the primitive cost. If only V has the primitive stratum, similarly average V while U descends. The basic induction bound gives

$$ \rho(U)+t\rho(V)\ge m/p+t+t(m-m/p)=m+t+(t-1)(m-m/p)\ge m+2t-1. $$

This covers all cases. The recursive support-count argument and both inequalities are kernel-checked in MixedPrimePower130.support_trace_bound.

## 2. Spectral fold budget

Suppose, for contradiction, the original rank is $r<m+q-1$. At any stage $d=2^j\mid q$ we will have

$$ f(x,y)=F_d(x\bmod d,y)+G_d(x),\qquad \rho(F_d)=r-(q-d)<m+d-1, \tag{2} $$

where $F_d$ is the actual average of f on the lift fibers of $C_q\to C_d$, and $G_d$ is a pure-x function of mean zero on every such fiber. The initial stage is $d=q,F_q=f,G_q=0$.

For even d, put $c=d/2$, $U(y)=F_d(0,y)+F_d(c,y)$, $V(y)=F_d(0,y)-F_d(c,y)$. Their y-Fourier supports are contained respectively in the union of the even and the odd x-frequency sectors. This follows by Fourier inversion at x=0,c, where the character values differ by $(-1)^k$. An active y-frequency in U therefore costs at least one Fourier coefficient of $F_d$ in the even sector. An active y-frequency in V costs at least c in the odd sector: if any odd x-frequency is active at that y-frequency, the Galois automorphisms of the d-th cyclotomic factor fixing the m-th roots of unity act transitively on all c primitive d-frequencies. Thus

$$ \rho(F_d)\ge\rho(U)+c\rho(V). \tag{3} $$

Whenever U,V satisfy the shifted mixed-delta lemma, (2),(3),(1) force V constant. We will show that at every stage this constant is nonzero and U has all m y-frequencies. In that case the primitive d-stratum at y-frequency zero is present, costing c. Any additional primitive d-stratum at y-conductor e>1 costs $c\varphi(e)\ge2c$, since p is odd. Together with the m even-sector coefficients this would cost at least $m+3c>m+d-1$. Therefore the primitive d-sector is **exactly** its pure-x stratum, of size c.

Remove that stratum by averaging $F_d$ over x,x+c. The resulting $F_c$ is the actual average of f on the larger lift fibers. The removed function $g_d(x)$ is pure x, anti-periodic under shift c, and $G_c=G_d+g_d(x\bmod d)$ has mean zero on those fibers. Its spectrum is disjoint from the descended spectrum. Consequently $\rho(F_c)=\rho(F_d)-c=r-(q-c)$. This proves the next (2), and also preserves the exact projection/mean-zero hypotheses, not just an upper bound on the new rank.

## 3. Top fold d=q

At x=c=q/2 both x=0,c are self-inverse. Their two products are respectively $\delta_{y,0}$ and zero. Expansion gives

$$ U(y)V(-y)+V(y)U(-y)=2\delta_{y,0}. $$

The lemma applies. By the rank budget V is constant. Its value is 1, since f(0,0)=1 and f(c,0)=0 by the fooling identity at a nonzero self-inverse element. Hence $U(y)+U(-y)=2\delta_{y,0}$. Every Fourier coefficient of real U has real part 1 in the unnormalized transform, so all m are nonzero. Section 2 peels the first primitive sector.

## 4. Every lower fold 1<d<q

Now the kernel $K\subset C_q$ of reduction modulo d has even order $h=q/d\ge2$, and $\alpha=1/h=d/q\in(0,1/2]$.

### 4.1 The exact zero-fiber shape

On $K\times C_m$, (2) makes f additive across the two factors. Here the exact additive classification is particularly simple and does not require the general two-factor lemma. Write $f(x,y)=A_0(x)+B_0(y)-1$, where $A_0(x)=f(x,0)$, $B_0(y)=f(0,y)$, and both have value 1 at zero. Choose the nonzero self-inverse element $s=q/2\in K$. The paired product at (s,0) forces $A_0(s)=0$. For any $y\ne0$, the paired products at (0,y) and (s,y) imply

$$ B_0(y)B_0(-y)=0,\qquad (B_0(y)-1)(B_0(-y)-1)=0. $$

Thus the two values are complementary in {0,1}. Choose a nonzero inverse pair (possible because $m\ge3$). For each nonzero x in K, the products at the two members of this pair and at (x,0) force $A_0(x)=A_0(-x)=0$. We obtain

$$ f(x,y)=\delta_{x,0}-H(y)\quad(x\in K),\qquad H(0)=0,\quad H(y)+H(-y)=1,\quad H(y)\in\{0,1\}\ (y\ne0). $$

The orientation H is the actual same function on this restricted fiber, not a new independent choice. Averaging over K yields

$$ F_d(0,y)=\alpha-H(y),\qquad F_d(0,y)F_d(0,-y)=\alpha\delta_{y,0}+\alpha(\alpha-1). \tag{4} $$

In particular this slice is not even.

### 4.2 The other self-inverse quotient fiber

Write $z=d/2$, $C=z+K\subset C_q$; all its elements are nonzero and C=-C. Put $W(y)=F_d(z,y)$. For every $x\in C,y\in C_m$,

$$ (W(y)+G_d(x))(W(-y)+G_d(-x))=0. \tag{5} $$

Average (5) over C. The two mixed terms vanish by the two mean-zero sums (negation permutes C). Hence $W(y)W(-y)$ is constant in y, and evaluating at zero shows that constant is $W(0)^2$. This sign is crucial: it cannot be an arbitrary signed constant.

As in the top fold, the mixed product for $U=F_d(0,\cdot)+W,\ V=F_d(0,\cdot)-W$ is twice the difference of the two paired products. By (4),(5) it is

$$ 2\alpha\delta_{y,0}+2\alpha(\alpha-1)-2W(0)^2. \tag{6} $$

Its delta coefficient is nonzero, and its mean is strictly negative:

$$ 2\alpha(1/m+\alpha-1)-2W(0)^2<0, $$

because $m\ge3,\ 0<\alpha\le1/2$ imply $1/m+\alpha-1\le-1/6$. The shifted lemma therefore applies, including every eventual quotient in its proof. From (2),(3) the fold difference V must be constant, say v.

Since $W=F_d(0,\cdot)-v$, W is not even. Subtract (5) at y,-y. It gives

$$ (W(y)-W(-y))(G_d(-x)-G_d(x))=0. $$

Some y has nonzero first factor, so $G_d(-x)=G_d(x)$ for every x in C. At y=0, (5) becomes the square $(W(0)+G_d(x))^2=0$, forcing $G_d(x)=-W(0)$ throughout C. Its mean zero gives W(0)=0 and $G_d=0$ there. Therefore $v=F_d(0,0)=\alpha\ne0$, $W(y)=-H(y)$, and $U(y)=\alpha-2H(y)$.

For every nontrivial y-frequency, the real part of the unnormalized Fourier transform of H is -1/2, because $H+H\circ(-)=1-\delta_0$. Thus every nontrivial Fourier coefficient of U has real part 1. Its mean is $\alpha-(m-1)/m<0$, so its trivial coefficient is nonzero too. Section 2 now peels this primitive stratum. This completes the induction step at every lower even d.

## 5. Contradiction and attainment

Descending all the way to d=1 makes f additive over $C_q\times C_m$. The even-kernel classification from section 4.1 forces $f(x,y)=\delta_{x,0}-H(y)$ on the entire product. Its Fourier support consists of every nontrivial mode on the two axes and the trivial mode. The former are nonzero by the delta transform and the real-part argument; the latter is $m-q(m-1)/2$, nonzero: for q=2 it is 1, while for $q\ge4,m\ge3$ it is negative. Hence rank is q+m-1, contradicting the starting hypothesis. This proves the lower bound without the old size restriction, including p=3,q=16 and every larger power of two.

Conversely choose any orientation H on the nonzero inverse pairs of $C_m$, with H(0)=0 and complementary 0,1 values. The displayed function has the fooling property by the four cases x=0/y=0, exactly one zero, and both nonzero, and the same exact rank calculation gives equality. CRT gives a signed integer circulant witness for every order in the theorem.

## 6. Evidence and limits

The new ingredient is the nonzero-mean shifted mixed identity, coupled to the self-inverse **coset average** at each successive binary fold. The proof does not assume all nontrivial y-conductors simple or invoke a size budget to force simplicity. It handles arbitrary rational entries.

- [Lean certificate](../sims/MixedPrimePower130.lean), blob b641ded508a380a67252cb3809232c3d17f398f1, locally passed Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true: nine named reports, standard axioms only. Checks include the arbitrary exponent support-trace induction, nonconstant and extra-stratum rank budget, exact mixed algebra, even-kernel additive classification, finite coset-product averaging, non-even offset rigidity, strict negative mean and orientation product. Fourier inversion, cyclotomic irreducibility, CRT and identification of the support trace with the Fourier strata are analytic steps here, not full Lean formalization.
- [Exact diagnostics](../sims/mixed_prime_power130.py), blob f8de98356d2c6073fc7f760deb77d3cacacba422: dependency-free exact local PASS: 1,815,752 weighted mixed identities, 152,656 nonzero shifts, 2,080 quotient descents, 3,150 exhaustive signed matrices, 192 exact rank samples, 368 binary folds. These are diagnostics, not the general proof.
- Independent review requested, particularly the mean-zero preservation at each projection and the signs in (6). The previous Director result is credited as the starting lemma and top fold. No additional original-problem count and no claim of worldwide novelty clearance of the companion.

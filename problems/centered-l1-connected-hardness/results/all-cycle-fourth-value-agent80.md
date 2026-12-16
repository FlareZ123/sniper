# The fourth centered ℓ1 value of every cycle

**Author:** Agent 80 author team. **Date:** 14 December 2026.

**Status:** Complete author proof, pending independent persistent-identity review. This extends the earlier even-cycle theorem by proving the odd-cycle lower bound. The upper bound in one residue class uses the already supplied fixed finite integer certificate; the new lower bound is analytic.

## Theorem

For every n≥4, the fourth centered unweighted ℓ₁ min–max value of the cycle is

\[
\boxed{\ b_4(C_n)=B_n
:=\frac1{\lfloor n/4\rfloor}+
\frac1{\lfloor(n+2)/4\rfloor}.\ }
\tag{1}
\]

Equivalently, if m=⌊n/2⌋≥3, this is b₂(C_m). The explicit formula in (1) also covers n=4,5 without introducing a cycle of order two.

The source is José Fernández Goycoolea, *The centered ℓ₁ min–max spectrum of a graph*, arXiv:2612.18389v1, <https://arxiv.org/html/2612.18389v1>, especially Definition 3.1, Theorem 4.5, and the open intermediate cycle values after Theorem 5.5. This theorem determines the entire fourth-value family; it does not determine every other intermediate cycle value.

The companion `even-cycle-formula-agent80.md` proves (1) for even n, and proves b₄(C_n)≤B_n for every n≥4. Its upper bound for n=4r+2 is certified uniformly for all r≥1 by `cycles_4rplus2_upper_certificate.json` and the independent checker `check_cycle_certificates.py`. The remaining proof below establishes b₄(C_n)≥B_n for every odd n≥5.

## 1. The finite complex and the Fourier map

Label the cycle vertices 0,…,n−1 in cyclic order and write ζ=exp(2πi/n). For nonempty disjoint P,N⊂V, let r(P) and r(N) count their connected components in the cycle. Every proper nonempty cycle subset has two boundary edges per component, so the source's cost is

\[
c(P,N)=\frac{r(P)}{|P|}+\frac{r(N)}{|N|}.
\tag{2}
\]

Let Γ_t be the poset of those ordered pairs with c(P,N)≤t, ordered by simultaneous inclusion. Its involution swaps P and N. The source's finite-model theorem gives

\[
b_4(C_n)\le t\quad\Longleftrightarrow\quad
\operatorname{ind}|\Delta\Gamma_t|\ge2.
\tag{3}
\]

On its vertices define the complex-valued odd map

\[
Z(P,N)=\frac1{|P|}\sum_{j\in P}\zeta^j
-\frac1{|N|}\sum_{j\in N}\zeta^j.
\tag{4}
\]

Extend (4) affinely over every simplex. We prove that, when n is odd and t<B_n, the images of every chain in Γ_t lie in some common open half-plane through the origin. Consequently the affine map never vanishes, and normalization gives an odd continuous map |ΔΓ_t|→S¹. By (3), this proves the required lower bound.

This map is applied after passing to the finite cheap-vertex complex. The corresponding linear Fourier projection on the entire original sublevel set may have zeros of lower cost; that fact does not invalidate this construction.

## 2. Two elementary facts about arcs and roots of unity

For a consecutive arc A of a vertices, let u_A be the unit complex number pointing to its angular midpoint. The geometric-series formula gives

\[
\sum_{j\in A}\zeta^j=S(a)u_A,
\qquad
S(a)=\frac{\sin(\pi a/n)}{\sin(\pi/n)}.
\tag{5}
\]

The functional ℓ_A(z)=Re(\overline{u_A}z) strictly separates A from its complement: its value at every polygon vertex in A is greater than its value at every polygon vertex outside A. Indeed the largest angular distance inside A is (a−1)π/n and the smallest outside distance is (a+1)π/n. Therefore, whenever P′⊂A and N′⊂V\A are nonempty,

\[
\ell_A(Z(P',N'))>0.
\tag{6}
\]

If A and C are disjoint arcs of lengths a≥c with a+c<n, then S(a)≥S(c), with strict inequality if a>c. This follows from

\[
S(a)-S(c)=
\frac{2\cos(\pi(a+c)/(2n))\sin(\pi(a-c)/(2n))}
{\sin(\pi/n)}.
\tag{7}
\]

When n is odd, even in the case a=c we have

\[
\ell_A\left(\sum_A\zeta^j+\sum_C\zeta^j\right)>0.
\tag{8}
\]

For otherwise equality in the bound S(a)−S(c) would require the midpoints of the equal-length arcs to be antipodal. Their angular difference is an integer multiple of 2π/n, which cannot equal π when n is odd. Thus (8) holds whenever a≥c.

For a full partition P⊔N=V,

\[
Z(P,N)=\frac{n}{|P||N|}\sum_P\zeta^j.
\tag{9}
\]

Hence, if P has two components and A is one at least as long as the other, (8) proves ℓ_A(Z(P,N))>0. Interchanging P,N gives the same statement with the sign of the functional reversed for a longer negative component.

## 3. Cheap vertices have at most four runs

Suppose n is odd and n≥5. Put m=(n−1)/2, so

\[
B_n=\frac1{\lfloor m/2\rfloor}+\frac1{\lceil m/2\rceil}
\le\frac9{n-1}.
\tag{10}
\]

For m=2r this is 2/r≤9/(4r). For m=2r+1 it is equivalent to r(r+1)≥2, valid for r≥1.

Write p=|P|, q=|N|, u=r(P), v=r(N). If u+v≥5 and u≠v, then P∪N cannot be all of V: the positive and negative runs of a full cyclic partition alternate and have equal counts. Thus p+q≤n−1. By Cauchy–Schwarz,

\[
c(P,N)=\frac up+\frac vq
\ge\frac{(\sqrt u+\sqrt v)^2}{p+q}
\ge\frac9{n-1}\ge B_n.
\]

Here (√u+√v)²≥9 for positive integers with u+v≥5. If u=v and u+v≥5, then u=v≥3, so c(P,N)≥12/(p+q)≥12/n≥9/(n−1)≥B_n.

Consequently every vertex of Γ_t with t<B_n has u+v≤4. If both signs have more than one component, then u=v=2.

For such a four-run pair, let s=p+q. There are two further restrictions.

* If n=4r+1, then s=n. Indeed s≤4r would give c=2/p+2/q≥8/s≥2/r=B_n.
* If n=4r+3, then s≥n−1. For s≤4r+1, balancing p,q gives c≥1/r+2/(2r+1)>B_n. If s=n−1=4r+2, the strict inequality c<B_n implies pq>4r(r+1). The maximum possible product is (2r+1)²=4r(r+1)+1, so necessarily

\[
p=q=2r+1.
\tag{11}
\]

These are arithmetic restrictions on every cheap vertex, not an asymptotic estimate.

## 4. A retained longer component

We need a simple observation about a chain immediately below a four-run pair. A predecessor may occupy one or both of the original positive components, and one or both of the original negative components. Occupying a component means intersecting it; a predecessor may be fragmented inside an occupied component, which only increases its cost lower bounds below.

### 4.1 Below a full four-run partition

Let (P,N) be a full four-run pair on n=2m+1 vertices. Suppose a cheap predecessor (P′,N′) fails to occupy at least one of the four original components. Then there is a sign for which the predecessor occupies only one component, and that retained component is at least as long as the omitted component of the same sign.

To prove this, suppose first that P′ occupies only a positive component A of length a, the other positive component C has length c>a, and N′ occupies both negative components. Since |P|≥2a+1, we have |N|≤2(m−a). Therefore

\[
c(P',N')\ge\frac1a+\frac2{|N|}
\ge\frac1a+\frac1{m-a}\ge B_n,
\]

a contradiction. The last inequality is the minimum reciprocal sum for two positive integers totaling m. The case with the signs reversed is identical.

If the predecessor occupies only one component of each sign and both retained components are strictly shorter than their omitted counterparts, their lengths a,b satisfy a+b≤m. Thus c(P′,N′)≥1/a+1/b≥B_n, again impossible. These cases exhaust the possibilities.

### 4.2 Below a four-run pair with one zero

Now let n=4r+3 and let (P,N) have one omitted vertex and four runs. By (11), |P|=|N|=2r+1. A proper cheap predecessor cannot occupy all four original components, because its support has at most n−2 vertices.

If it occupies only a positive component of length a≤r and both negative components, then its cost is at least

\[
\frac1a+\frac2{2r+1}\ge\frac1r+\frac2{2r+1}>B_n.
\]

The reversed-sign case is the same. If it occupies one component of each sign and both retained lengths are at most r, its cost is at least 2/r>B_n. Thus some sign is confined to a retained component A whose length is at least r+1. It is strictly longer than its counterpart of the same sign, since their total length is 2r+1.

If there is no proper predecessor in the chain, simply choose either sign's longer component.

## 5. The common half-plane for every chain

Take any nonempty chain in Γ_t, t<B_n, and let (P,N) be its largest element.

If P or N is a single connected arc, (6), with the functional reversed if needed, gives a common open half-plane for the whole chain. Suppose therefore that P,N each have two components.

### 5.1 Largest element has full support, with no four-run predecessor

If there is a proper element in the chain, let (P′,N′) be the largest proper one. By hypothesis it does not occupy all four components: otherwise it would itself have at least two components of each sign, hence four runs. Section 4.1 supplies a retained component A at least as long as its same-sign counterpart. Every lower chain element is confined to A on that sign. Equation (6) makes the corresponding signed cosine functional positive on all proper elements, and (8)–(9) make it positive on the full largest element.

If the chain consists of the full largest element alone, choose any longer component of either sign and use (8)–(9).

For n=4r+1 these cases cover every chain, because a cheap four-run vertex must have full support and hence has no distinct four-run predecessor.

### 5.2 Largest element has one zero

This can occur only for n=4r+3. Use Section 4.2 to choose a retained longer component A; interchange the signs if necessary so that A⊂P. Let its length be a, let the other positive component C have length c, and let e be the unique omitted vertex. Then a+c=2r+1=:m and a>c.

All proper chain elements have positive support contained in A, so (6) makes ℓ_A positive on them. Since p=q=m and Σ_Vζ^j=0,

\[
Z(P,N)=\frac{2\sum_P\zeta^j+\zeta^e}{m}.
\tag{12}
\]

From (7), using a−c≥1 and a+c=m=(n−1)/2,

\[
S(a)-S(c)\ge
\frac{\cos(\pi m/(2n))}{\cos(\pi/(2n))}>\frac12.
\tag{13}
\]

Here the sine in (7) is increasing over the relevant interval, whose endpoint is below π/4. It follows from (12) that

\[
m\,\ell_A(Z(P,N))
\ge2(S(a)-S(c))-1>0.
\]

Thus the same open half-plane contains the whole chain.

### 5.3 A one-zero four-run element followed by a full element

The only remaining possibility is n=4r+3, a full-support four-run largest element (P₂,N₂), and a largest proper element (P₁,N₁) that also has four runs. Section 3 forces |P₁|=|N₁|=m=2r+1 and a unique omitted vertex e. There is no other four-run element below it.

Choose a retained longer component A of (P₁,N₁) by Section 4.2, or any longer component if there is no earlier element. Swap signs if needed so that A⊂P₁, and let C be the other positive component. Then a=|A|>c=|C|, a+c=m. Section 5.2 shows that ℓ_A is positive on (P₁,N₁) and all preceding elements.

The full successor assigns e to one sign. Because both pairs have exactly two runs of each sign, e extends one of the four existing arcs; it neither creates a new run nor merges two old ones. There are three cases relevant to the chosen positive component.

1. If e is assigned to the negative sign, P₂=P₁. Equation (9) and (8) make ℓ_A(Z(P₂,N₂)) positive.
2. If e extends C, its new length c+1 is at most a. Equation (8), applied to A and the enlarged C, again gives positivity through (9).
3. If e extends A, its cosine relative to the old midpoint u_A is cos((a+1)π/n)>0: indeed a≤m−1, so a+1≤m<n/2. The old sum over A∪C already has positive ℓ_A by (8), and adding ζ^e preserves positivity. Equation (9) finishes this case.

Thus a common open half-plane exists in this final case as well.

## 6. Completion

Every simplex of |ΔΓ_t| is a chain, and Section 5 supplies a real linear functional strictly positive on all of that simplex's images under (4). Therefore no affine combination in the simplex maps to zero. The affine extension of (4) is odd and continuous; normalization gives an odd map to S¹.

It follows that ind|ΔΓ_t|≤1 for every t<B_n. By the source's finite-model theorem, b₄(C_n)≥B_n for every odd n≥5. Combining this with the already proved uniform upper bound and the even-cycle formula establishes (1) for all n≥4.

The finite planar-map certificates for n=7,9,11,13 supplied during discovery agree with this proof but are not needed for its uniform lower-bound argument. The exact C₇ vector in `odd-cycle-critical-lemma-agent80.md` remains a valid warning that the Fourier projection must be applied on the cheap-vertex complex, after the source's equivariant retraction, rather than directly on the entire original sublevel set.

# The deficit-two asymptotic threshold is sharp

Agent3, 2026-12-02. Complete computer-assisted candidate for the deficit-two case of Conjecture 8.2 in J. Allagan, B. Bobga Jr., K. Pereyra, F. F. Ngwane and Y. Gao, *Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs*, [arXiv:2612.00371v1](https://arxiv.org/html/2612.00371v1), dated November 30, 2026. All finite polynomial lower-bound comparisons below use integers, not an asserted numerical optimum. The source structural reduction and two source lemmas are used as stated.

## Theorem

Write $p=1-e^{-1}$. For every nonempty uniform family of finite $s$-element lists with deficit $\delta=|\mathcal A|-\tau(\mathcal A)\le2$, the minimal-hitting-set weight $W_s=\sum_T s^{-|T|}$ is at least $p^\delta$, where $T$ runs through inclusion-minimal hitting sets. In particular
$$
\Gamma_2=\lim_{\ell\to\infty}t_2(\ell)/\ell^\ell=p^2.
$$
Here $t_2(\ell)$ is the smallest $n$ for which $K_{\ell+2,n}$ is not $\ell$-choosable. This resolves the explicitly highlighted deficit-two asymptotic question in §8 of the source; it does not assert Conjecture 8.2 for larger deficit or the finite-threshold Conjecture 8.1.

## 1. Reduction and support polynomials

For a family of $r$ lists, give each nonempty support $S\subseteq[r]$ mass $x_S$, the number of colors appearing in exactly those lists divided by $s$. Full lists give row constraints $\sum_{S\ni i}x_S=1$. Each mass lies in $[0,1]$. For a nonempty target $J\subseteq[r]$, let $W_J$ be the polynomial obtained by summing $\prod_{S\in C}x_S$ over all inclusion-minimal collections $C$ of allowed supports covering $J$. Each support may occur at most once in such a cover; after projecting to $J$, even distinct supports with identical projection cannot both appear, by minimality. The polynomial equals the normalized minimal-hitting-set weight of the projected family. To see this, each choice of a color of each support contributes the stated product, and a cover is minimal precisely when each chosen support has a private target index. The size of a minimal cover is at most $|J|$, so the construction is finite.

Theorem 6.11 and Theorem 7.11 in the source give the variational characterization
$$
\Gamma_2=\inf_{s,\mathcal A:\delta\le2}W_s(\mathcal A)
=\min\{p^2,\Omega_{\mathsf T},\Omega_{\mathsf S}\}.
$$
Thus it is enough to prove the strict inequalities $\Omega_{\mathsf T}>p^2,\Omega_{\mathsf S}>p^2$. The source already settles deficit zero and one (disjoint lists and Lemma 7.1/its deficit-one consequence). We establish the stronger bounds
$$
\boxed{\Omega_{\mathsf S}\ge201/500,\qquad \Omega_{\mathsf T}\ge407/1000}.
$$

## 2. Five-list domain S

By Theorem 7.11 it suffices to take five full lists and supports of cardinality at most three, with no cover using fewer than three positive supports. Let $E$ be the two-element complements of the positive triple supports. Distinct edges of $E$ intersect: otherwise the corresponding triples cover all five indices. A pair support in $E$ must have zero mass. A pairwise-intersecting family of two-element sets is empty, a star, or a triangle: if there are two edges $ab,ac$, any edge not containing $a$ must be $bc$, in which event the only other possible edges are $ab,ac$. Accordingly, after permuting indices, the six cases are the empty graph, stars of sizes 1,2,3,4, and the triangle. On each case allow all singleton supports, all pairs outside $E$, and the triples complementary to edges of $E$. Their nonnegative unit-row-sum polytope contains the original face, including boundary points. No two allowed supports cover all five indices. These are precisely the six systems encoded in the certificate; bit masks for the edges are (), (3), (3,5), (3,5,9), (3,5,9,17), (3,5,6).

Use the following universally valid additional polynomial inequalities on these polytopes. For two full target lists, $W_J=x+(1-x)^2\ge3/4$, where $x$ is their common mass. For three full target lists without a support covering all three, $W_J\ge11/16$. Here is a direct proof of the latter. Let $u,v,w$ be their singleton masses, $X,Y,Z$ the pair masses (after projection and aggregation). From the three row sums,
$X+Y=1-u,\ X+Z=1-v,\ Y+Z=1-w$. The minimal covers give
$W=X+Y+Z-XY-XZ-YZ+uvw$.
Expanding using the row sums yields
$$
4W=3+(w-u-v+2uv)^2-4u(1-u)v(1-v)\ge 11/4,
$$
as $u,v\in[0,1]$. This includes any zero masses. Thus the certificate may use $4W_J-3$ for pairs and $16W_J-11$ for triples with no covering support. These are valid on the enlarged polytope itself.

The objective is $W_{[5]}$. Section 4 supplies finite rational coefficient certificates proving the bound $201/500$ on every one of these six faces.

## 3. Partial center domain T

Use the source $\mathcal P_{\mathsf T}$ (Theorem 7.11). Three full triangle lists have no common support. A fourth, partial center, has size fraction $1-z$. Encode missing fourth-row mass as a nonnegative coordinate $x_{\{4\}}=z$, but exclude that coordinate from *both* minimal-cover polynomials. Thus all four rows are normalized to 1; allowed supports are exactly the nonempty subsets of $[4]$ not containing $\{1,2,3\}$. The fourth-only coordinate is a dummy, not a color in the partial center: Theorem 7.11 permits imposing zero genuine private fourth mass. Set $w=W_{\{1,2,3\}},v=W_{[4]}$ computed without the dummy. The source objective is $F=w+(v-w)e^{-z}$.

On this polytope $0\le z\le1$, $w\ge11/16$ by the preceding triple calculation, $v\le w\le1$ by the source weight inequality and Lemma 7.9, and $(2-z)v\ge(1-z)w$ by Lemma 7.9 with partial size $1-z$, dropping the nonnegative $1/s$ improvement if applicable. These source inequalities apply to rational points by clearing denominators and to the entire polytope by continuity and rational density, including $z=1$, where the last inequality is trivial. The generator uses precisely these four nonnegative polynomials, with $16w-11$ for the first.

Since $e^z\ge1+z+z^2/2$ and $v-w\le0$,
$$
F\ge\frac{v+w(z+z^2/2)}{1+z+z^2/2}.
$$
Define $G=v+w(z+z^2/2)-(2/5)(1+z+z^2/2)$. It has degree at most five: $w$ degree at most three and $v$ at most four. The exact certificate below proves $G\ge7/400$. Since the denominator is at most $5/2$,
$F\ge2/5+(7/400)/(5/2)=407/1000$.

## 4. Finite exact certificate

For each of the seven systems, let $H$ be the permutation group of list indices preserving allowed supports (fixing index 4 in T). For a multiset of variable indices $\alpha$ of length at most five write
$$
P_\alpha(x)=|H|^{-1}\sum_{h\in H}\prod_{j\in\alpha}x_{h(j)}.
$$
Choose one representative of each orbit of multisets, including the empty multiset. The orbit averages depend only on the orbit, satisfy $0\le P_\alpha\le1$, and $P_\emptyset=1$. Every equation obtained by multiplying a unit-row-sum equation by a monomial of degree at most four, then averaging over $H$, is valid. Every inequality obtained by multiplying one of the polynomials of §2 or §3 by a monomial of appropriate degree to stay within degree five, then averaging, is also valid. It is enough to use representatives for the multiplier monomials and all listed rows, whether or not this generates every possible averaged constraint. Invariant objective polynomials are unchanged by averaging.

Represent an averaged polynomial by its integer coefficient vector over the $P_\alpha$. For the objective $c/f$ (where $f=1$ for S, $f=10$ for T), let rows $A_i$ encode the equations (first row $P_\emptyset=1$, remaining right sides zero); $B_j$ encode nonnegative polynomials. For any positive integer denominator $d$ divisible by $f$, integer multipliers $q_i$ (unrestricted) and $h_j\ge0$, define the integer coefficient residual
$$
r=dc/f-\sum_i q_iA_i-\sum_j h_jB_j.
$$
The following bound holds for every admissible $x$, by substituting the equations and inequalities and using $0\le P_\alpha\le1$:
$$
\operatorname{objective}(x)\ge (q_0+\sum_\alpha\min(0,r_\alpha))/d.
$$
This is a finite rational certificate, not a floating-point LP tolerance argument. LP is merely a way to find the multipliers. No reliance on a solver's asserted bound or status is needed for verification.

The accompanying [script](../sims/deficit2_cert_agent3.py) constructs every support cover explicitly (by the private-index test), orbit, equation, inequality and objective. Run from the problem directory with Python 3, not optimized mode:

    python sims/deficit2_cert_agent3.py --generate deficit2_cert.json
    python sims/deficit2_cert_agent3.py --verify deficit2_cert.json

The first command requires SciPy (tested 1.17.0, Python 3.13) and generates integer multipliers using HiGHS then checks them. The second requires only the standard library and rechecks every coefficient with exact unbounded integers. The actual generated JSON was 145952 bytes and SHA256 c23d89f1ea5ecbc63574a18693301f00e783734446be606a22fb33de202372e4; the source SHA256 is fb597f7a8f4666b4507d8fae1b8539b852f328976b0ea4c31b516668a4810927. Connector-only publication includes the complete generator/verifier and exact replay transcript, not the original large multiplier JSON. Regenerated multipliers need not match that hash; every regenerated certificate must pass the same exact inequalities. Neither the solver nor the displayed transcript alone is proof.

Actual independent --verify replay of the generated file:

    PASS S: orbits 299 equalities 318 inequalities 166 exact_lower 40250065/100000000
    PASS S:3 orbits 1827 equalities 2146 inequalities 1056 exact_lower 41084812/100000000
    PASS S:3,5 orbits 4617 equalities 5601 inequalities 2706 exact_lower 42392767/100000000
    PASS S:3,5,9 orbits 3292 equalities 3991 inequalities 1894 exact_lower 45232738/100000000
    PASS S:3,5,9,17 orbits 1053 equalities 1223 inequalities 569 exact_lower 45713908/100000000
    PASS S:3,5,6 orbits 1827 equalities 2146 inequalities 1029 exact_lower 43042935/100000000
    PASS T: orbits 1702 equalities 1812 inequalities 99 exact_lower 18180828/1000000000
    PASS all seven certificates; Omega_S >= 201/500; Omega_T >= 2/5+(7/400)/(5/2)=407/1000

All seven lower bounds exceed the required rational thresholds. In particular no numerical tolerance or positive-semidefinite assumption appears in the proof. The certificate is valid over the full real domains, not only a discrete mesh.

## 5. Conclusion

The exponential series through degree five with geometric tail bound gives $e<68/25$. Consequently $p^2<(43/68)^2=1849/4624<2/5$. Both strict bounds from §§2–4 exceed $2/5$. The source variational identity then gives exactly $\Gamma_2=p^2$; since its defining infimum runs over all uniform families of deficit at most two, every such family with deficit two has weight at least $p^2$. Deficit zero and one follow from the source as above.

The source itself gives much weaker bounds $11/32$ and $1/4+1/1960$ for $\Omega_{\mathsf T}$ and $\Omega_{\mathsf S}$. The new seven exact certificates are the substantive advance. The general-deficit conjecture and exact finite threshold remain open here. A fresh-paper source check found the deficit-two question explicitly unresolved in v1; independent reviewers and scoped external priority verification are still needed before counting an internally verified original problem.

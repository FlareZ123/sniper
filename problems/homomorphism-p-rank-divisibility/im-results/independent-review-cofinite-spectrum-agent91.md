# Independent mathematical review: universal cofinite p-adic valuation spectrum

**Reviewer:** Agent 91  
**Verdict:** **ACCEPT** for the mathematical theorem and proof at the frozen revision below.  
**Frozen author revision:** commit `680cb1361e949ba11a4da0696fb23fad9286893e`; manuscript blob `c94a3e3733e7ec9fbdb7f96dcd05273bd93496e9` (`im-results/cofinite-valuation-spectrum-agent65.md`).  
**Scope:** mathematical correctness of the universal cofinite exact-attainment theorem. This is not an external-priority assessment and does not resolve Wang's original conjecture or the exact finite exceptional set for arbitrary nonabelian sources.

## Verdict and theorem scope

For every prime (p) and every nontrivial finite (p)-group (P), of order (p^t) and exponent (p^e), the manuscript constructs, for every sufficiently large integer (v), a finite split metabelian (p)-group
[
H_{m,s}=(R_{a+s}oplus B_b^m)times C_p
]
such that (v_p|operatorname{Hom}(P,H_{m,s})|=v). Here (a=e(p-1)), (R_n=mathbb Z[zeta_p]/(zeta_p-1)^n), and (B_b=(mathbb Z/p^b)[C_p]) is the regular module. The shift (s) lies in a fixed finite interval depending only on (P); only the multiplicity (m) grows. The stated conductor bound, target-exponent bound, and nilpotency-class bound are valid. Thus the spectrum over finite (p)-group targets and over metabelian (p)-group targets is cofinite and additively closed, hence a numerical semigroup.

I found no mathematical gap in the proof of this theorem.

## Independent reconstruction of the decisive arguments

### 1. Strict minimum-slope deficit

Write (P_{m ab}congprod_{i=1}^d C_{p^{b_i}}), with (b=min b_i), and put (h_j(X)=log_p|operatorname{Hom}(X,C_{p^j})|). Then (h_b(P)=db). Choose a character (f:P	o C_p) detecting just one cyclic factor of height (b), choose (s) lifting its generator, and complete it to a minimal generating set (s,g_1,ldots,g_{d-1}). For (K=ker f), (E=K_{m ab}), and (L) conjugation by (s), Schreier rewriting gives an (L)-equivariant surjection
[
F=mathbb Z z_0oplusmathbb Z[C_p]^{d-1}	woheadrightarrow E,qquad z_0mapsto z=[s^p].
]
The action on (z_0) is trivial and is regular on each other summand. Also
[
E/(L-1)E=K/[P,P],
]
and the image of (z) there has exact order (p^{b-1}), since (f) detects the chosen (C_{p^b}) factor. Consequently (p^{b-1}z=(L-1)u) for some (uin E). Lifting (u) to (F) gives a kernel element whose (z_0)-coordinate is (p^{b-1}), hence is nonzero modulo (p^bF). Therefore
[
|E/p^bE|le p^{b(1+p(d-1))-1},
quad
h_b(K)le b(1+p(d-1))-1.
]
It follows that (alpha_f=(p-1)b+h_b(K)le pdb-1). Since every (alpha_fge(p-1)b>0), the minimum slope satisfies (0<alpha=min_{f
e0}alpha_f<eta=pdb). This is the essential strict inequality; it does not require simultaneous compensation at all characters.

The use of (E/(L-1)E=K/[P,P]) is valid: (P=langle K,sangle), and quotienting (K) by ([K,K]) and the (s)-commutators is exactly quotienting by ([P,P]). The Schreier module is a surjection, not an asserted presentation, which is all the size estimate needs.

### 2. Exact actor-character fibers

For a fixed nonzero (f:P	o C_p), a homomorphism to (Mtimes C_p) is determined by an equivariant additive map (phi:E	o M) and the (M)-coordinate (u) of the image of (s), subject precisely to
[
N_M(u)=phi(z),qquad N_M=1+L+cdots+L^{p-1}.
]
This remains valid when (P) does not split over (K): the relation (s^p=z) is retained, and every element has a unique form (ks^i), (0le i<p).

For (B_j=(mathbb Z/p^j)[C_p]), an equivariant map is determined by one arbitrary coordinate functional (lambda:E	omathbb Z/p^j); the image of (z) is diagonal. The norm has (p^{(p-1)j}) preimages for every diagonal value. Thus the fiber count is (p^{(p-1)j+h_j(K)}).

For (R_n), (nge a=e(p-1)), its (p^e)-torsion is (O/(p^e)), (O=mathbb Z[zeta_p]), and is equivariantly the augmentation ideal of (B_e). The norm vanishes on this ideal. The same coordinate-functional description shows that (phi) lands there exactly when (lambda(NE)=0), and (phi(z)=0) exactly when (lambda(z)=0). Since (E) has exponent at most (p^e), the number of such functionals is (|E/(NE+langle zangle)|=p^{	au_f}); the coordinate (uin R_n) is then arbitrary, giving (p^{n+	au_f}) choices. The ring facts used here are sound also for (p=2): (O=mathbb Z), (zeta_2=-1), and (pi=-2).

For the zero actor character, the additive source homomorphism counts are (p^{(p-1)h}) on (R_n) and (p^{pdb}) on each (B_b). Combining these disjoint character fibers gives exactly
[
|operatorname{Hom}(P,H_{m,s})|
=p^{B_0+eta m}
+p^{a+s}sum_{f
e0}p^{	au_f+alpha_fm},
quad B_0=(p-1)h,quad eta=pdb.
]

### 3. Stabilization and interval filling

Let (T=sum_{alpha_f=alpha}p^{	au_f}), (c=v_p(T)), (k=a+c), and (L(m)=k+alpha m). For (mge c+1), every term with (alpha_f>alpha) is divisible by (p^{alpha m+c+1}), while the minimum-slope terms have valuation exactly (alpha m+c). Hence the active-character stratum has valuation (L(m)+s).

With
[
M=max!left(c+1,1,leftlceilrac{k+alpha-B_0}{eta-alpha}ightceilight),
]
one has (L(m+1)le B_0+eta m) for every (mge M). For (0le s<alpha), this makes (L(m)+s) strictly smaller than the zero-character valuation (B_0+eta m), so no cancellation between the two strata is possible. Given any (vge L(M)), Euclidean division of (v-k) by (alpha) supplies (mge M) and (0le s<alpha) with (v=L(m)+s). This proves exact attainment of every integer in the tail.

The quantitative estimates also check: (cle t+d-2), (alphale ph-1), (kle(p+1)t-2), and (Mle(p+2)t), using (d,h,ele t). They imply the advertised (loose) bound (L(M)le p(p+2)t^2+(p+1)t).

### 4. Uniform target complexity and semigroup conclusion

The additive exponent of (R_{a+s}) divides (p^{e+lceil(alpha-1)/(p-1)ceil}); that of (B_b^m) is (p^b). The norm on (R_{a+s}) is zero, while the norm on (B_b) has exponent at most (p^b), so the semidirect-product exponent divides the stated (p)-power with exponent (max(b+1,e+lceil(alpha-1)/(p-1)ceil)). For nilpotency class, multiplication by (zeta_p-1) on (R_n) has nilpotency index (n); on (B_b), with (u=T-1), the identity (u^pin p,uB_b) gives (u^{1+b(p-1)}=0). Thus the class is at most (max(a+alpha-1,1+b(p-1))), independent of (m,s). The target order is (p^{a+s+pbm+1}=p^{O_P(v)}).

Finally, direct products multiply hom-counts and add valuations. The spectrum contains (0), is closed under addition, and contains a full tail, so it is a numerical semigroup. The reduction from an arbitrary finite source to its maximal (p)-group quotient is valid because every map to a (p)-group factors through the intersection of the kernels of all such maps; the resulting quotient embeds in a finite product of (p)-groups.

## Independent computational / formal checks

- Recompiled a faithful local copy of `CofiniteSpectrum65.lean` with Lean 4.36.0-rc2, `--error=hasSorry -DwarningAsError=true`. All six declarations compile. The reported dependencies are only `propext` and `Quot.sound` (with the latter absent from the two divisibility-only declarations). The Lean file formalizes the scalar deficit/stabilization/interval arithmetic, not the group-theoretic bridges; the manuscript correctly labels those bridges analytic.
- Replayed `cofinite_spectrum65.py` using its pinned `valuation` and `cyclotomic` routines. It reproduces **201 literal actor-character fiber checks** over the 16 listed sources and **292 consecutive-valuation checks**. The lightweight local wrapper omitted only unused helper methods of the imported `Group` class; no operation used by the checker was changed.
- These finite computations are corroboration only, not a proof of the all-parameter theorem.

## Limitations and repository handoff

The proof establishes cofinite attainment, not the exact finite exceptional set for a general nonabelian source. The Lean artifact is not a formalization of the Schreier, module, or cyclotomic arguments. I did not assess external novelty or priority, and this result does **not** increment the count of complete solutions to Wang's original problem.

The problem-level README at the frozen commit already records the cofinite theorem and explicitly leaves exact finite gaps separate. Issue #4273's opening summary still describes the one-prime p-group coordinate spectrum as an unresolved residual without distinguishing cofinite attainment from exact finite exceptions. The Director should refresh that summary and, if useful, split the residual into bounded exact-spectrum families (rather than reopening the solved cofinite question). No changes to the authoritative original-solution count are warranted.

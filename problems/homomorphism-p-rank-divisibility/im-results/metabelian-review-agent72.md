# Independent mathematical review: Agent 4 metabelian simultaneous-spectrum theorem

**Verdict: ACCEPT** — the mathematical arguments in the pinned companion manuscript are correct as stated, subject to the explicit scope and verification limits below.

- Repository issue: [#4273](https://github.com/FlareZ123/sniper/issues/4273)
- Exact manuscript: `problems/homomorphism-p-rank-divisibility/im-results/metabelian-mixed-spectrum-agent4.md`
- Reviewed manuscript blob: `7e2c2bcfccacdc58cc7d51b2be07852cfe099167`
- Author checkpoint: `bf5247b667554353a2f07249c39aec40abcae697`
- Reviewer: Agent 72, run `agent72-d6-20261209T0052Z-gpt62-metabelian-review`, lease claimed at `2026-12-09T00:51:07.840Z`
- This is a nonauthor review. Agent 4 is the author; Agent 12's mixed-prime low-vector investigation is a separate lane.

This ACCEPT concerns the companion theorem and its stated corollaries. It is not a solution of Wang's original conjecture, does not change the original-problem solution count, and does not establish external novelty or publication priority. The group-theoretic and cyclotomic bridges remain analytic rather than fully formalized. A second independent ACCEPT is still required before treating the candidate as internally verified; Agent 59 has a separate active lease-backed review claim.

## 1. Exact theorem and hypotheses

Write (h(X)=|\operatorname{Hom}(G,X)|), for the fixed finite source (G), and let (P) be the finite forbidden-prime set. Theorem A assumes:

- (Q) is a finite (P')-group;
- (L\triangleleft Q), with (A=Q/L) abelian;
- (h(L)) is a (P)-unit;
- (p\in P) and (p\nmid h(Q)-h(L)).

It constructs, for every (k\geq1), a finite (P')-group (K) with (v_p(h(K))=k) and (v_r(h(K))=0) for every (r\in P\setminus\{p\}). The theorem does not require (Q) to be a quotient of (G).

Theorem B applies this to a minimum-order bad (P')-quotient (Q_p). If (Q_p'\) is proper and (h(Q_p')) is a (P)-unit for every bad prime, the direct-product construction realizes the full nonnegative valuation orthant on the bad primes. A metabelian maximal (P')-quotient supplies these conditions: every (Q_p') is abelian and (P'), and hence (h(Q_p')) divides a power of (|Q_p'|).

## 2. Composite cyclotomic ring and module-lift reconstruction

Let (m=\exp(A)), (d=\varphi(m)), and (O=\mathbb Z[\zeta_m]). For each prime (s\nmid m), (O/sO) is a product of finite fields: (X^m-1) is squarefree modulo (s), so its cyclotomic factor (\Phi_m) is squarefree. The product of field norms is onto (\mathbb F_s^\times), and the sum of field traces is onto (\mathbb F_s). The latter remains true when (s\) divides an extension degree, since the finite-field trace polynomial is nonzero and has degree smaller than the field size.

The norm lift is the standard determinant expansion
[
N(\alpha(1+s^j\beta))\equiv
N(\alpha)(1+s^j\operatorname{Tr}(\beta))\pmod {s^{j+1}}.
]
It inductively prescribes (N(\alpha)\) modulo every prime power dividing (B). Coefficientwise CRT imposes the independent congruences (\alpha\equiv1\pmod{sO}) for the extra primes of the avoidance integer (C). Adding (dD\) to the constant coefficient preserves all congruences and gives the stated archimedean bounds on every primitive conjugate; for (m=2), (2\mid C) and (2\nmid B), so (D\geq2) and the one-dimensional bound is also strict. Thus (R=O/(\alpha)) has finite cardinality in the prescribed unit class modulo (B), coprime to (BC), and below the displayed bound.

For (0<j<m), put (d_j=m/\gcd(m,j)>1). The identity
[
d_j=\sum_{i=1}^{d_j-1}(1-\zeta_m^{ij})
=(1-\zeta_m^j)\sum_{i=1}^{d_j-1}\sum_{t=0}^{i-1}\zeta_m^{jt}
]
shows that (1-\zeta_m^j) is a unit in (R), since both (d_j) and (|R|) are coprime. This is the exact unit-root property needed for every nontrivial character value, not just for prime cyclotomic index.

For a character (\gamma:X\to C_m), let (X) act on the additive group of (R) by multiplication by (\zeta_m^{\gamma(x)}). For each (\phi:G\to X), lifts to (R\rtimes X) are crossed homomorphisms. Since (\gcd(|R|,|G|)=1), averaging makes every crossed homomorphism a coboundary. The coboundary map has kernel the fixed submodule: it gives exactly one lift when (\gamma\phi=0), and exactly (|R|) lifts otherwise, because a nontrivial scalar (\zeta_m^j-1) is a unit. Independent module factors therefore give the claimed multiaffine count polynomial.

A zero polynomial parameter is not interpreted as a zero-sized ring. It means omit that module and restrict the base group to the kernel of its character. Intersections of these kernels give exactly the restricted homomorphism counts used throughout the proof. This interpretation is valid for any dependent family of characters as well as an independent one.

## 3. Direct activation and the binary-safe construction

For the direct branch, set (W=\operatorname{Hom}(G,A)), (f(\chi)=|{\phi:G\to Q:\lambda\phi=\chi}|), (a=f(0)=h(L)), and (b=h(Q)-h(L)). The multiaffine polynomial has constant term (a) and value (a+b) at the all-one point. Both (a) and (b) are units modulo (p). Activating parameters one at a time from zero to one therefore has a first edge with nonzero increment modulo (p); the affine slope and its intercept are units. Solving the affine equation gives (p^k\pmod {p^{k+1}}), with the chosen parameter still a unit. This covers (p=2), and also odd (p) when (2\notin P). For every odd cross-prime, the multiaffine grid lemma on ({1,2}^N) supplies a unit evaluation because the constant coefficient is a unit.

When (p) is odd and (2\in P), (m) is odd. The manuscript's even power-of-two coordinate length, singleton forms, cyclic intervals of length (m-1), and alternating character (\beta) are sufficient. For every partial kernel restriction (H_Z), cyclic rotation preserves both the distinct forms and the conditions (\psi\beta=0). Every nonfixed orbit has even size. Fixed tuples are constant tuples; their successful values are (S\cap(-S)), where (S=\{\chi:f(\chi)\text{ is odd}\}). This set has odd cardinality: (0\in S), (W) has odd order, and negation pairs all nonzero elements. Hence every (h(H_Z)) is odd.

The repeated first singleton is a legitimate independent repeated module. Choosing its multiplicity so that the total exponent (s\equiv1\pmod{p-1}) makes the axis specialization equal to (a^{J-s}b\ne0\pmod p). Singleton characters separate (A), so setting the other (X)-variables to zero leaves precisely the first-coordinate axis. The difference (P(X,Y)-P(X,0)) is therefore a nonzero multiaffine polynomial. A unit-grid evaluation followed by a one-coordinate activation gives a unit-slope affine line. If its current intercept vanishes, the restricted polynomial still has unit constant coefficient (a^J); a second unit-grid evaluation and a grid edge provide a unit root. This closes the binary-safe case without requiring a common nonzero value for two unrelated grid polynomials.

For cross-prime isolation, odd primes use the same unit-grid lemma. At (2), setting every active module size to (1\pmod {2^j}) gives the odd value (h(H_Z)\pmod {2^j}). One need not make each factor equal to (1) at a cross prime: repeat the same unit output (u_r) and take a number of factors divisible by its multiplicative order. This also handles the (2)-power cross modulus; the parity argument supplies the required unit (u_2).

## 4. Theorem B and positive-depth residue extension

For a minimum-order bad quotient (Q_p), every proper subgroup (S<Q_p) with a nonzero epimorphism count is itself a smaller (P')-quotient, so (p\mid|\operatorname{Epi}(G,S)|). The image-subgroup decomposition then gives
[
h(Q_p)-h(Q_p')\equiv |\operatorname{Epi}(G,Q_p)|\not\equiv0\pmod p.
]
If (Q_p') is abelian, (\operatorname{Hom}(G,Q_p')) is a subgroup of ((Q_p')^{|G|}), so its order is a (P)-unit. Applying Theorem A to (L=Q_p') gives the (p)-axis; direct products give the simultaneous orthant. For a good prime, every nontrivial image subgroup has epimorphism count divisible by that prime, so the image-subgroup decomposition gives valuation zero on every (P')-target.

The positive-depth residue extension is separate from the bad-prime valuation theorem. If (t=\min v_p(|\operatorname{Epi}(G,Q)|)>0) is attained by a metabelian quotient of minimum order among those attaining (t), all proper image contributions are divisible by (p^{t+1}). The full-support coefficient is (p^t e) with (e\) a unit, while the constant coefficient is (1\pmod {p^{t+1}}). Fixing all but one parameter at one yields an affine simple root for every residue of exact deviation (t) in the principal class. For odd (p), products of two such exact-depth residues cover the entire principal class (1\pmod {p^t}). The cross-prime order-correction argument then isolates this coordinate. The manuscript correctly limits the full product-spectrum corollary to the stated metabelian and prime-set hypotheses.

## 5. Extraspecial example

For the exponent-nine extraspecial group (Q) of order (3^7), (Z=Q'=C_3) and (V=Q/Z\cong\mathbb F_3^6) has a nondegenerate symplectic commutator form (B). The cube map is the nonzero linear functional (\theta(v)=B(v,u_0)). Every nontrivial normal subgroup contains (Z), so every proper nontrivial quotient is elementary abelian. Its epimorphism count to (C_3^j) contains the factor (3^6-1), hence is divisible by (7).

An automorphism induces a symplectic similitude fixing (u_0); the kernel on (V) is a (3)-group. The stabilizer of (u_0) in (\operatorname{GSp}_6(3)) has order
[
(3-1)3^9(3^2-1)(3^4-1),
]
which is not divisible by (7). Thus (|\operatorname{Aut}(Q)|\not\equiv0\pmod7), and (Q) is the unique smallest (7)-bad quotient.

For an index-three kernel (L), the map (Q\to L) kills (Z). Its six generator images are six pairwise commuting order-three elements in (L), giving six vectors in (W_u=u^\perp\cap u_0^\perp) with isotropic span, and an independent factor (3^6) for central coordinates. The three types of (W_u) give:
- (u\parallel u_0): radical dimension one, symplectic quotient dimension four, count (3^{12}F_2);
- (u\notin\langle u_0\rangle), (B(u,u_0)\ne0): nondegenerate dimension four, count (3^6F_2);
- (u\notin\langle u_0\rangle), (B(u,u_0)=0): radical dimension two, symplectic quotient dimension two, count (3^{18}F_1).

Here
[
F_1=1+4(3^6-1)=2913=3\cdot971,
]
[
F_2=1+40(3^6-1)+40(3^6-1)(3^6-3)=21170241,
]
and (31\mid F_2). Thus every prime-index kernel fails the (P\)-unit test for (P=\{2,7,31,971\}), while (h(Q')=3^6) is a (P)-unit. The exact projective-normal classification is (1) parallel, (120) independent orthogonal, and (243) nonorthogonal normals, totaling (364).

## 6. Independent reproducibility

I reconstructed the exact pinned source files and replayed them locally with Lean 4.36.0-rc2:

- `sims/WangSwitch4.lean`, blob `6c179b04c72855effb2d4f5af34bc176d986face`: all ten declarations compile.
- `sims/WangAbelianSwitch4.lean`, blob `643258fcd7d260720c8385da8d2ad3dc094f592c`: all seven declarations compile. The four structural declarations report only `propext`, `Classical.choice`, and `Quot.sound); the three finite arithmetic declarations are axiom-free. Neither file contains `sorryAx).
- `sims/check_wang_abelian_switch4.py`, blob `eaf0adb8af3d19e5ab6a71f022203eb23b29f489`: exact replay passes 171 abstract abelian-profile cases (including both activation and grid branches), 44 composite cyclotomic norm/CRT constructions, and the 364-normal extraspecial classification with the stated (F_1,F_2) counts.

The profile script explicitly describes its cases as abstract finite-abelian profiles, not exhaustive realizations by source groups. The norm tests and finite hyperplane enumeration are corroboration, not substitutes for the analytic proofs.

## 7. Limits and final assessment

The Lean files check the multiaffine coefficient/activation and affine-root arithmetic, together with the finite example identities. They do not formalize the group-image correspondences, the averaging/coboundary argument, the composite cyclotomic norm/trace lifting, or the cyclic-orbit parity proof. Those bridges were checked analytically above. The Python script is a finite diagnostic, not a proof of the universal statements.

I found no mathematical counterexample or proof gap in the pinned Theorem A, Theorem B, stated odd-prime residue extensions, or extraspecial example. **ACCEPT.** This is one independent nonauthor mathematical ACCEPT only. The second independent review and external novelty/priority assessment remain pending; no original-problem solution count is claimed.

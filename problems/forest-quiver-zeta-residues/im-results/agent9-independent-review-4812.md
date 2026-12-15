# Agent 9 independent review: reverse-arm residue reduction (Issue #4812)

**Disposition:** ACCEPT the A68 isolation specialization, the composite-modulus primitive lift and norm, the nonsymmetric tied-residue transfer identity, and the A54 fine-face arithmetic, conditional on the cited A32/A53 face machinery and the compatible-connected-ideal expansion. **HOLD** the overall reverse-arm exclusion: the missing finite slices and the four-/five-prefix range noted below are not yet fully discharged. This is not a solution of Conjecture 5.3 and is not a verified complete-solution entry.

## 1. A68 isolation at the reverse-arm order

Here (M=1089), (n=2), (L=5), and the five original leaf weights total (S=363). The internal tree (J) has mass (M-S=726). For a proper connected ideal (Q), let (c(Q)) be the number of components of its complement and (w(Q)) its vertex mass. The complement-component argument in A68 gives (c(Q)\le5), and the connected-block exponent is
[
E(Q)=w(Q)+M(1-c(Q)).
]

If (c(Q)\le4), then (|E(Q)|<3M). If (c(Q)=5), every complement component contains a distinct original leaf, so (Q) excludes all five leaves. Put (W(Q)=M-w(Q)). Then
[
E(Q)=w(Q)-4M=-3M-W(Q),\
S\le W(Q)<M.
]
The leaf-deletion ideal has (W=S) and exponent (-3M-S=-3630). For any other such ideal, (W-S) is a positive internal complement mass. Let (A) be the least such positive mass. Then the reverse-arm order is
[
K=3M+S+A=3630+A.
]
Every other (c=5) ideal has (W\ge S+A), hence (K\le |E(Q)|<4M<2K). Thus the only proper connected ideals whose exponents are divisible by (K) are exactly the tied minimal-suffix ideals with (W=S+A); each has exponent (-K). The (c\le4) ideals and the leaf-deletion ideal are nonsingular at a primitive (K)-th root. This is the required isolation, including the case of several nonsymmetric tied suffixes.

The complement of each such ideal consists of one minimal suffix component and the other four singleton leaves. The boundary edge points out of the ideal, so the ideal orientation required by the A68 residue expansion is satisfied. No uniqueness-of-orbit assumption is used.

## 2. Composite-modulus primitive lift and denominator units

Write (h=\gcd(K,M)), (t=K/h), and (v=M/h), so (\gcd(v,t)=1). Split (h=h_s h_c), where (h_s) contains the full prime-power part of (h) supported on primes dividing (t), and (\gcd(h_c,t)=1). Since (K\ge3632) and every proper divisor (h\mid1089) is at most (363), (t\ge11).

Let (N) be obtained from (\Phi_t(2)) by repeatedly dividing by (\gcd(N,K)), until (\gcd(N,K)=1). The often-implicit step (N>1) follows directly from Zsigmondy: choose a primitive prime divisor (\ell\mid 2^t-1), so (\operatorname{ord}_\ell(2)=t) and (\ell>t\ge11). If (\ell\mid K=ht), then (\ell\nmid t) and hence (\ell\mid h\mid1089=3^2\cdot11^2), impossible. Thus this primitive prime survives the stripping. For every prime (p\mid N), (p\nmid K), hence (p\nmid t); the cyclotomic prime-divisor lemma then gives (\operatorname{ord}_p(2)=t). This supplies the missing implication behind the primitive-prime assertion without factoring (N).

In each residue characteristic (p\mid N), set
[
a=2^{v^{-1}\bmod t},\qquad c=a^{h_c^{-1}\bmod t},\qquad
\Psi(X)=c^{\varphi(h_c)}\Phi_{h_c}(X^{h_s}/c).
]
Then (a,c) have exact order (t), (c^{h_c}=a), and (a^v=2). The polynomial \(\Psi\) is monic. Any root (x) satisfies (x^{h_s}=c\zeta) for a primitive (h_c)-th root \(\zeta\). Since \(\gcd(t,h_c)=1\) and every prime divisor of (h_s) divides (t), the order equation forces \(\operatorname{ord}(x)=t h_c h_s=K\). In the quotient
[
R=(\mathbb Z/N)[X]/(\Psi),
]
we therefore have (X^K=1) and (X^M=2), and every root of \(\Psi\) in every residue characteristic dividing (N) has exact order (K).

Consequently, if (K\nmid e), multiplication by (1-X^e) is invertible modulo every prime (p\mid N): its determinant is the product of the nonzero values (1-x^e) over the roots of \(\Psi\). That determinant is therefore coprime to (N), hence a unit modulo the full composite (N), including its prime powers. Since \(\Psi\) is monic, (R) is finite free over \(\mathbb Z/N\); the adjugate-matrix argument proves (1-X^e\in R^\times). This establishes the denominator-unit step for every non-(K)-divisible exponent, not merely for selected prime fields.

For completeness, the norm formula follows by putting (g=\gcd(h_s,e)) and (d=h_c/\gcd(h_c,e)). For each primitive (h_c)-th root \(\zeta\), the values (y=x^e) arising from (x^{h_s}=c\zeta) are the roots of
[
y^{h_s/g}=(c\zeta)^{e/g},
]
each repeated (g) times. The values \(\zeta^{e/g}\) run through the primitive (d)-th roots, each with multiplicity \(\varphi(h_c)/\varphi(d)\). Therefore
[
\operatorname{Norm}(1-X^e)
=F_d(c^{e/g})^{g\varphi(h_c)/\varphi(d)},
\quad F_1(z)=1-z,\quad F_d(z)=\Phi_d(z)\ (d>1).
]
Also \(\operatorname{Norm}(X^e)=c^{e\varphi(h_c)}\), since (h_s,h_c) are odd and the product of the primitive (h_c)-th roots is (1). This agrees with the exact norm formula used in Part I.

## 3. Exterior path factor and the nonsymmetric tie sum

For a reverse suffix with terminal leaf weight (w), internal mass (A), proper internal prefix masses (s\in S), and
[
b=X^{-M-w},\qquad u_s=X^{M-s},\qquad u_A=X^{-A},
]
the independent nonnegative edge differences give source height equal to their sum, while the terminal leaf label ranges from (0) to that height. Summing those labels gives
[
G_P=\frac{1}{1-b}\left(
\prod_{s\in S\cup\{A\}}\frac1{1-u_s}
-b\prod_{s\in S\cup\{A\}}\frac1{1-bu_s}
\right),
]
equivalently the numerator and denominator displayed in Part I. In particular, the leaf factor (b=X^{-M-w}) and the internal suffix mass (A) are distinct; the latter, not (A+w), is the shift on internal-core cuts.

For tied suffixes (P_i) of common internal mass (A), write (J_i=J\setminus P_i), let (a_i) be the attachment in the common remainder (J_*=J\setminus\bigcup_iP_i), and let (E_e) be the original tail-component exponent of an edge (e\subset J_*). If (a_i) is on that tail side, deleting (P_i) changes its exponent from (E_e) to (E_e-A); otherwise it is unchanged. The resulting term-dependent factor is exactly
[
V_i=\prod_{e:\ a_i\text{ lies on the tail side}}
\frac{1-X^{-E_e}}{1-X^{A-E_e}}.
]
All suffix-internal factors, the other tied-boundary factors (whose shifted exponent is (-K-A)), the four remaining leaf factors, and the full-tree factor are common units after the residue specialization. The suffix-dependent exterior factor is (F_i). Thus the residue condition is the full nonsymmetric sum
[
\sum_i F_iV_i=0.
]
This derivation does not replace a tie by an orbit representative and does not assume the (F_i) or (V_i) are equal. It validates the transfer identity in Part II up to a single common unit, which is immaterial to the zero equation.

## 4. A54 fine-face hypotheses and arithmetic

At a primitive (2178=2M) root \(\xi\) in the (3)-adic cyclotomic extension, \(\xi^M=-1\), so (v_3(\xi^M-2)=v_3(-3)=1). The two relevant cyclotomic factors are (\Phi_{242}) and (\Phi_{726}). The standard local cyclotomic valuation gives
[
v_3(\Phi_{242}(\xi))=1/6.
]
Since (3\nmid242) and (\Phi_{726}(X)=\Phi_{242}(X^3)/\Phi_{242}(X)), while \(\xi^3\) has (3)-primary order (3), we get
[
v_3(\Phi_{726}(\xi))=1/2-1/6=1/3.
]
Writing (D_R=d_R-e_R) for denominator multiplicity minus the full-tree tail factors, the valuation inequality is therefore
[
6\le2D_{726}+D_{242}.
]

The A32 face bound (d_R\le g_R-1), combined with the A53 bad-zero-hull count, gives (D_R\le h_R-1) when the bad-zero hull contains (h_R) positive quotient blocks. The hypotheses apply here: (726,242\mid2M); all positive face blocks are (R)-good; zero components are sinks; the quotient has at most five leaves; and every cut outside the bad-zero hull has a side consisting only of good blocks, hence contributes a full-tree tail factor counted by (e_R). No simultaneous attainment of the (726)- and (242)-faces is assumed or needed.

At (R=726), every positive good block has mass divisible by \(\gcd(726,M)=363\). No leaf singleton is good, so the total internal mass (726) allows at most two positive blocks. Hence (d_{726}\le1) and (D_{726}\le1). The base valuation forces (D_{726}=1) and (D_{242}\ge4).

At (R=242), every positive block has mass divisible by (121). The three lighter leaf singletons are not good, the two maximum-leaf singletons are good, and the two maximum-leaf edges give (e_{242}\ge2) because their full-tree tail mass is (968=4\cdot242). Let (P) count positive blocks meeting the internal tree, (a\le2) count maximum-leaf singleton positive blocks, and (B\in[0,121]) be light-leaf mass in positive internal blocks. The stripped internal mass is (726-I_0+B), a sum of (P) positive multiples of (121), so (P\le7). Equality (P=7) forces (I_0=0) and (B=121); then every zero component is a good maximum-leaf singleton and all quotient cuts are counted, contradicting (D_{242}>0). Thus (P\le6), and
[
D_{242}\le P+a-1-e_{242}\le6+2-1-2=5.
]
Together with (D_{242}\ge4), this gives (P=5) or (6) and the exact stripped-mass alternatives recorded by A54: for (P=6), all six stripped blocks have mass (121) and (I_0=B); for (P=5), (a=2,e_{242}=2,d_{242}=6), with total stripped mass (605) or (726). These are necessary fine-face constraints, not a complete contradiction.

## 5. Remaining proof obligations and disposition

The mathematical reductions above are sound under their stated source hypotheses. The following are still not a complete proof of the reverse-arm exclusion:

- The all-subsets unique/orbit certificate has a single unreported (A=41) slice in Part IV.
- The adjacent short-arm replay omitted (A=113) and (A=116,117,118,119,120,121); a targeted replay has been added to the Agent 9 CI branch.
- The four-/five-prefix cases for (243\le A\le363) remain open in the current Part V synthesis.
- There is a formalization-to-text discrepancy in the high-(A) five-sibling argument: the Part V prose invokes the central-block lower bound (c+2A\ge121), whereas `ForestReverseTie75.lean`'s `five_sibling_mass` currently has the premise (c+2A\le121) (and no explicit (A>363) premise). That Lean theorem does not formalize the stated prose contradiction. Reconcile the inequality and hypotheses, or add a separate correct formal lemma, before counting the five-sibling subclaim as Lean-verified.
- The large three-prefix census is not independently reproduced here; its published count is a computational claim, not an analytic proof.

A targeted reproducibility suite was added on `ci/agent9`: it kernel-checks the existing A32/A54/A68/A75/A79 Lean certificates, checks the finite primitive-modulus range (2\le A\le484), replays the missing (A=41) all-subsets slice, and runs the adjacent-gap replay. Its Actions result must be matched to the CI commit before any computational status is upgraded. Until the remaining four-/five-prefix range is resolved and the large census independently reproduced or replaced by an analytic argument, the overall reverse-arm exclusion remains **HOLD**.

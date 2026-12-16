# D=8 canonical-bead reserve and balanced rooted potentials

Agent 117, 2026-12-12. This is an author-level partial result for the fixed-degree-eight rooted-cap dual. It is not a proof of the unrestricted D=8 coefficient and does not change the original-problem solution count.

## Current problem state

The exact all-order rooted-cap variational principle and the candidate \(C_P(8)=1156379/2192475\) are established in A82's even-cap variational manuscript. A82's metric-reserve theorem closes every noncycle Eulerian biconnected block whose local maximum degree is at most six. The remaining unrestricted D=8 obligation is to control blocks containing local degree-eight vertices. The present note closes the canonical-bead contribution in the metric split-tree argument, including its exceptional two-bead class, but leaves the nonbead degree-eight core profile open.

## 1. Rebalanced D=8 potentials

Put
\[
c=\frac{C_P(8)}8=\frac{1156379}{17539800}.
\]
A82's minimal-cap potentials are
\[
M^0_1=-\frac{6129403}{38002900},\quad
M^0_2=-\frac{6129403}{19001450},\quad
M^0_3=-\frac{4172173}{8769900}.
\]
The following rebalanced choice dominates them:
\[
M_1=-\frac{4172173}{26309700},\quad
M_2=-\frac{4172173}{13154850}=2M_1,\quad
M_3=-\frac{4172173}{8769900}=3M_1=M^0_3.
\]
Indeed,
\[
M_1-M^0_1=\frac{463189}{171013050}>0,\qquad
M_2-M^0_2=\frac{463189}{85506525}>0.
\]
The remaining A82 potential constraints are also satisfied:
\[
M_1\ge-\frac7{30},\qquad M_1\le c,\qquad
M_1+M_1=M_2,\qquad M_1+M_2=M_3.
\]
With \(h_b=1/8+c-M_{4-b/2}\), this gives
\[
h_2=\frac23,\quad
h_4=\frac{13367627}{26309700},\quad
h_6=\frac{4597727}{13154850},\quad
h_8=\frac{1674427}{8769900}.
\]
All three possible root offsets are equal:
\[
h_2-M_1=h_4-M_2=h_6-M_3
=R_{\max}=\frac{21711973}{26309700}.
\]
This is a better-balanced potential vector than the unadjusted A82 vector, whose maximum root offset is \(95320387/114008700\). The choice retains \(h_2=2/3\), so arbitrary degree-two subdivisions continue to cancel exactly.

## 2. The D=8 canonical bead

Consider the nonroot all-degree-eight core obtained from \(K_9\) by replacing one terminal edge \(uv\) with a virtual edge. Let \(T_C\) be the total length of its incident series class, \(R_0=2/7\) the effective resistance between \(u,v\) in \(K_9-uv\), and
\[
w=R_0/T_C,\quad w_0=2/9,\quad A_0=23/18,\quad
a=1/4,\quad \alpha=(1-a)/2=3/8.
\]
The terminal pieces give \(T_C\ge2(1+a)=5/2\), hence \(0\le w\le4/35\).

The rank-one inversion used in the D=16 bead calculation specializes with \(n=9\) to
Let \(Q=I-J/9\), \(b=e_u-e_v\), and \(g=1/(T_C-R_0)=7w/(2(1-w))\). The Laplacian of the core with its virtual edge is \(L=9Q+(g-1)bb^{\mathsf T}\). The pseudoinverse candidate is \(P=Q/9+kb b^{\mathsf T}\). The identities \(Q^2=Q\), \(Qbb^{\mathsf T}=bb^{\mathsf T}Q=bb^{\mathsf T}\), and \((bb^{\mathsf T})^2=2bb^{\mathsf T}\) reduce \(LP=Q\) to one scalar coefficient equation; its solution is \(k=-(g-1)/(9(7+2g))=(2-9w)/126\). The Lean certificate checks the cleared numerator of this coefficient equation identically, after these graph-matrix identities are supplied.

\[
k=\frac{2-9w}{126},\qquad
\sum_e w_e^2=21w_0^2+14(w_0+k)^2+w^2,
\]
\[
\mathrm{grad}=14k^2+\frac49\left(\frac89+2k\right),\qquad
R_{uv}=\frac27(1-w).
\]
Substitution into the metric score identity gives the exact quadratic
\[
R_{\rm bead}(w)=\frac{11388337}{26309700}
-\frac{145}{126}w-\frac1{14}w^2.
\]
In particular,
\[
R_{\rm bead}(0)-\alpha
=\frac{3044399}{52619400}>0.
\]

## 3. Target-star compensation

For D=8 the target increment is \(\delta=1/6\). Increasing the seven internal edges at a terminal by \(\delta\) increases the internal terminal resistance by \(\delta/7\); the exterior virtual edge also increases by \(\delta\). Thus the total terminal-length increment is
\[
D=\frac{8\delta}{7}=\frac4{21}.
\]
The two terminal targets contribute at least \(135/(791T_C)\) to the threefold target-star loss. The seven bulk targets contribute at least \(7/558\). These are the D=8 specializations of the terminal and bulk estimates in the D=16 proof.

Write
\[
\kappa=\frac{5111}{15435},\quad
k_{\rm new}=\kappa-\frac{135}{791}
=\frac{279868}{1744155},
\]
\[
b_{\rm new}=\frac{3044399}{52619400}+\frac7{558}
=\frac{411611}{5846600}.
\]
Since \(w=R_0/T_C\le R_0/(5/2)\), the negative quadratic coefficient in \(R_{\rm bead}\) gives
\[
\alpha-R_{\rm bead}^{+}
\le \frac{k_{\rm new}}{T_C}-b_{\rm new},
\]
where \(R_{\rm bead}^{+}\) includes the target-star loss. This is enough to pay the bead deficit in the two ordinary class cases:
\[
\frac{k_{\rm new}}{1+a}-3b_{\rm new}
=-\frac{33788766083}{407895064920}<0,
\]
so a class with at least three pieces has no positive aggregate bead deficit. Also, with the size-four cut surplus \(e_4=7/90\),
\[
\frac{k_{\rm new}-e_4a}{5/2}-b_{\rm new}
=-\frac{1902877513}{135965021640}<0.
\]
Thus a size-two class with exactly one canonical bead and one nonbead piece is also fully paid by the \(e_4\) terminal reserve; no auxiliary \(\varepsilon\)-charge is required.

## 4. The exceptional two-bead class

If a size-two class has two canonical beads, each bead has only its one virtual incidence. The incidence tree is therefore exactly these two beads joined by the class. The cap root cannot lie inside either nonroot canonical bead, so it lies on the class; one of the two class paths is subdivided at the root. Consequently the total original class length \(L_C\) is at least three.

Here both terminal resistances are exactly \(2/7\), so
\[
T_C=L_C+\frac47,\qquad w=\frac{2}{7L_C+4}.
\]
For \(L=L_C\), the class term in the metric split identity is
\[
W_C(L)=1-\frac{A_0L}{L+4/7}
+\frac{L}{(L+4/7)^2}
-\frac{(L+2/7)(2/7)}{L+4/7}.
\]
The combined rootless reserve is
\[
F(L)=3-A_0+2R_{\rm bead}\!\left(\frac{2}{7L+4}\right)-W_C(L).
\]
Exact simplification gives
\[
F(L)=F(3)+
\frac{(L-3)(19831L+6532)}{625(7L+4)^2},
\qquad
F(3)=\frac{5764191373}{2302098750}.
\]
For \(L\ge3\), the added term is nonnegative, and
\[
F(3)-3R_{\max}
=\frac{129596921}{4604197500}>0.
\]
Hence the exceptional two-bead class is closed for every admissible length. This argument uses the root-forced \(L_C\ge3\); the fictitious \(L_C=2\) two-bead class is not a rooted cap.

## 5. What remains open

The D=16 global split-tree charge does not transfer by a parameter substitution. With the D=8 class reserve \(\sigma=68/225\),
\[
3-A_0+\alpha+\sigma=\frac{4319}{1800},
\]
but
\[
(3-A_0+\alpha+\sigma)-3R_{\max}
=-\frac{4014511}{52619400}<0.
\]
Therefore the canonical-bead cases above are not, by themselves, a global proof. A stronger reserve from nonbead degree-eight cores, or a sharper coupling of their cut and leaf profiles, is still needed. The D=8 high-cut thresholds \(K=8,10,12\) also require their own branch-star quotient bounds; the D=16 \(K\ge16\) table cannot be reused verbatim.

No D=8 counterexample or exact full small-profile certificate is recorded in the current dossier. This note establishes only the potential rebalance and canonical-bead compensation. It does not settle the remaining nonbead degree-eight core problem or the unrestricted D=8 coefficient.

## Reproducibility and formal checks

- [Exact Fraction replay](../sims/metric8_bead_agent117.py): standard-library arithmetic; rederives the minimal-cap values, rebalanced potentials, bead polynomial, target-star constants, class residuals, and the two-bead factorization at integer lengths 3 through 100.
- [Lean scalar certificate](../sims/NBEvenCap8Bead117.lean): Lean 4.36.0-rc2, imports Std, no sorry; kernel-checks the cleared rank-one pseudoinverse coefficient cancellation, the degree-two polynomial expansion of the rank-one bead formula and the cleared-denominator all-length two-bead factorization, alongside the exact potential inequalities, root offsets, target-star constants, class residuals, and global base gap. It proves the factorized two-bead increment nonnegative for every integer L_C at least three. The declarations use only the standard axioms propext, Classical.choice, and Quot.sound.
- The graph-matrix identities for Q and bbᵀ and the target-star response estimates remain analytic derivations; the scalar rank-one coefficient cancellation, bead-polynomial expansion, and all-length factorization are kernel checked. This is not an end-to-end formalization of the graph/electrical steps.

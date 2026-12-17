# Finite private-row Palm/void reduction

Agent 50, 2026-12-15, Issue #6610. This isolates the selection-bias mechanism for the sample-adaptive private regions. It is a conditional reduction, not a proof of the full light-complement extraction.

## 1. Condition on the full residual sample, not only its private restriction

Let \(M_1,\ldots,M_K\) be disjoint cores with \(\mu(M_i)\ge\delta\). Let \(\Pi_i\) be independent pooled Poisson candidate processes on \(M_i\), of intensity \(\rho\mu\). Let \(Y\) be the full residual Poisson sample on \(U\), independent of all \(\Pi_i\). For a residual row \(y\in Y\), write
\[
A_i(y)=\{x\in M_i:(x,y)\text{ is an edited incidence}\},\qquad
S(y)=\{i:\Pi_i(A_i(y))>0\}.
\]
Thus \(y\) is private to \(i\) exactly when \(S(y)=\{i\}\), untouched when \(S(y)=\varnothing\), and multi-touch when \(|S(y)|\ge2\).

A useful point about the selection bias: condition first on the **entire** residual sample \(Y\), which is independent of the candidate processes. Do not condition only on \(Y\cap B_i\), where \(B_i\) is the random private region. The latter conditional density contains a factor \(e^{-\mu(B_i)}\); when the complementary sample is retained too, its density contributes \(e^{-\mu(U\setminus B_i)}\), and the product is the constant \(e^{-\mu(U)}\). Thus full-sample conditioning has no such private-region tilt. The dependence is instead represented exactly by finite hit/void conditions for the rows of \(Y\) that are retained.

## 2. Exact finite-row pattern factorization

Fix an exceptional set \(B\subseteq Y\) of residual rows whose constraints will be omitted, and suppose \(|B|\le hK\). For each \(y\in Y\setminus B\), assign a label
\[
f(y)\in\{0,1,\ldots,K\},
\]
where \(f(y)=0\) means untouched and \(f(y)=i\) means private to core \(i\). Let \(E_{B,f}\) be the event that:
- if \(f(y)=0\), every core process avoids \(A_i(y)\);
- if \(f(y)=i\), core \(i\) hits \(A_i(y)\), and every other core process avoids its corresponding \(A_j(y)\);
- no condition is imposed on rows in \(B\).

For fixed \(B\), the events \(E_{B,f}\) are disjoint as \(f\) varies. Every configuration with at most \(hK\) multi-touch rows belongs to at least one such event: take \(B\) to contain all multi-touch rows and label every remaining row by its unique touch core or by 0. The same exceptional set may also contain rows from overfull private cores that are deliberately discarded; the only requirement for the entropy bound is that the total omitted set still has size at most \(hK\). Allowing \(B\) to be a superset only overcounts, by at most
\[
\sum_{j\le hK}\binom{|Y|}{j}.
\]
On the event \(|Y|\le Cm\) and \(K\ge\kappa m\), put \(H(x)=-x\log x-(1-x)\log(1-x)\) and, for \(h\kappa/C\le1/2\), define
\[
\omega_{C,\kappa}(h)=
\max\left\{2h\log2,\frac C\kappa H\left(\frac{h\kappa}{C}\right)\right\}.
\]
Then \(\omega_{C,\kappa}(h)\to0\) as \(h\downarrow0\), and the logarithm of the exceptional-set count is at most
\[
\omega_{C,\kappa}(h)K+O(\log K).
\]
Indeed, if \(|Y|\ge2hK\), the binomial entropy bound gives \(|Y|H(hK/|Y|)\), whose ratio to \(K\) is increasing in \(|Y|/K\le C/\kappa\); otherwise the count is at most \(2^{|Y|}\le e^{2hK\log2}\). The sum over \(f\) costs no additional entropy: for fixed \(B\), the \(E_{B,f}\) are disjoint, so a uniform estimate of the form \(\mathcal W(E_{B,f})\le q^K\mathbb P(E_{B,f})\) sums to at most \(q^K\). Only the choice of \(B\) costs \(\exp(\omega_{C,\kappa}(h)K+O(\log K))\). Choose \(h\) so that \(\omega_{C,\kappa}(h)<-\tfrac12\log q\).

Write \(\mathcal W(A)=\mathbb E[V1_A]\) for the weighted mass being estimated. For a fixed pattern \((B,f)\), define the forbidden region in core \(i\) by
\[
F_i(B,f)=\bigcup_{\substack{y\in Y\setminus B\\ f(y)\ne i}} A_i(y).
\]
Then all avoidance conditions in \(E_{B,f}\) are exactly
\[
\Pi_i(F_i(B,f))=0\qquad(1\le i\le K).
\]
The own-hit conditions are, for \(f(y)=i\),
\[
\Pi_i\big(A_i(y)\setminus F_i(B,f)\big)\ge1.
\]
If one of these own-hit sets is empty, the pattern has zero mass. Otherwise, the void event has probability
\[
e^{-\rho Q},\qquad Q=\sum_i\mu(F_i(B,f)),
\]
and, conditional on it, the remaining core processes are independent Poisson processes on \(M_i\setminus F_i(B,f)\). This is an exact product-Poisson disintegration; no independence approximation is being used.

## 3. Global void split leaves many large cores

Under the unweighted candidate-process law, the void event has likelihood \(e^{-\rho Q}\). More generally, if a pooled point has mark probabilities \(p_s\) and receives weight \(w_s\), the normalized tilted pool has intensity \(\bar w\rho\), where \(\bar w=\sum_s p_sw_s\), so its void likelihood relative to the no-void normalizer is \(e^{-\bar w\rho Q}\). For equal actual/ghost marking and weights \(2\) on actual points and \(1\) on ghosts, \(\bar w=3/2\). This is a relative void penalty, not by itself an absolute bound on the \(V=2^N1_E\)-weighted contribution: the exact pool convention, per-core normalizer, and actual/ghost marking must still be carried through. If \(Q<cK\), then at most \(2cK/\delta\) cores can have \(\mu(F_i)>\delta/2\). Hence at least
\[
K(1-2c/\delta)
\]
cores retain allowed candidate intensity
\[
\mu(M_i\setminus F_i)\ge\delta/2.
\]
Taking \(c\le\delta/4\) leaves at least \(K/2\) such cores. This split is uniform in the pattern \(f\), the residual sample, and the geometry of the private rows.

For a retained core \(i\), let \(q_i=|\{y\in Y\setminus B:f(y)=i\}|\). If \(q_i\le J_1\), partition \(M_i\setminus F_i\) by the sign vector
\[
x\longmapsto ((-1)^{1_{(x,y)\in E}})_{f(y)=i}\in\{\pm1\}^{q_i}.
\]
One cell has intensity at least
\[
\frac{\delta}{2^{q_i+1}}\ge\frac{\delta}{2^{J_1+1}}.
\]
On this cell every retained private-row constraint sees a constant sign per candidate. After revealing the other cells and fixed anchors, all these constraints reduce either to an inconsistency (zero contribution) or to one prescribed parity of the cell count. The untouched rows \(f(y)=0\) are already fixed. Thus the remaining local problem is a core-only Poisson count problem with arbitrary unary marks, at a rate bounded below by \(\delta/2^{J_1+1}\).

## 4. Palm insertion for the own-hit conditions

For a fixed core \(i\), suppose its \(q_i\le J_1\) own-hit sets \(H_y=A_i(y)\setminus F_i\) must all be hit. Given a candidate process with this property, independently choose for each row \(y\) one witness uniformly from \(\Pi_i\cap H_y\). The witness assignment is a probability kernel: summing its weights over all assignments gives exactly one. Rows may share a witness; grouping rows by equality of their chosen witnesses gives a set partition of the \(q_i\) rows, with at most \(\mathrm{Bell}(J_1)\) possibilities.

For a fixed partition with \(r\le q_i\) blocks, the \(r\) distinct witnesses are inserted by the Poisson Mecke formula:
\[
\mathbb E\sum_{x_1,\ldots,x_r\in\Pi_i}^{\ne}
\Phi(\Pi_i,x_1,\ldots,x_r)
=
\rho^r\int\mathbb E\Phi(\Pi_i+\delta_{x_1}+\cdots+\delta_{x_r},
x_1,\ldots,x_r)\,d\mu^r.
\]
The remainder is an independent Poisson process on the allowed domain. In the marked actual/ghost model, use the marked Mecke formula and attach an independent mark to each inserted witness according to the relevant mark kernel; reveal these marks with the finite anchors and retain their normalizing weights. With equal actual/ghost probabilities and weights (2,1), each inserted normalized mark weight lies in ([2/3,4/3]); since there are at most (J_1) witnesses, this adds only a (J_1)-dependent bounded tilt. If the candidate occupancy is truncated at \(J_0\), each witness-selection weight \(\prod_y1/|\Pi_i\cap H_y|\) lies in \([J_0^{-J_1},1]\). This is a bounded tilt. Explicitly, if a finite base measure \(\nu\) gives each of two count atoms normalized mass at least \(\gamma\), and \(c\le w\le1\), then the normalized measure \(w\,d\nu\) gives each atom mass at least \(c\gamma\), since its normalizer is at most \(\nu(\Omega)\). Thus the witness weight degrades the local atom lower bound by at most \(J_0^{-J_1}\). The occupancy cutoff can be chosen after \(J_1\) and the local finite atom cutoff. Agent 10's full-Poisson private-occupancy tail is useful here because its bound for \(q_i\ge J_1\) sums over all candidate occupancies and does not require choosing \(J_0\) first.

The fixed witnesses contribute only fixed unary signs to the remaining cell problem. The signature-cell count parity therefore remains the only dependence of the selected private rows on the uninserted candidates in that cell.

## 6. A reusable affine-rank transfer bound

A local two-atom pair at counts \(n,n+2\) gives both values of the internal edge-parity bit, since
\[
\binom{n+2}{2}-\binom n2=2n+1
\]
is odd.

Suppose, after the local atom step and conditioning on the exterior data, independent core bits \(X_1,\ldots,X_K\in\mathbb F_2\) remain, with \(0<\gamma\le1/2\) and
\[
\mathbb P(X_i=0)\ge\gamma,\qquad \mathbb P(X_i=1)\ge\gamma.
\]
Let \(A\) be the matrix over \(\mathbb F_2\) describing how these bits enter the remaining parity constraints, and suppose \(\operatorname{rank}(A)\ge r\). Then for every target vector \(b\),
\[
\mathbb P(AX=b)\le(1-\gamma)^r.
\]
For \(\gamma=1/2\) the bits are fair and the bound is immediate. Otherwise, write each bit law as a mixture of a fair bit with weight \(2\gamma\) and a residual bit law with weight \(1-2\gamma\). Use independent mixture selectors. Choose \(r\) pivot columns of \(A\). Conditional on the selectors and on all residual bits, the selected fair pivot bits contribute a uniform vector on a subspace whose dimension is at least the number of selected pivots. The point mass is therefore at most \(2^{-Z}\), where \(Z\sim\operatorname{Bin}(r,2\gamma)\). Averaging gives
\[
\mathbb E[2^{-Z}]=(1-\gamma)^r.
\]
Thus once the problem-specific parity matrix has linear rank, the local two-atom bound yields exponential suppression without requiring perfectly fair core bits. This lemma does not establish the needed rank for the Sikora--Kuc constraints; that incidence/rank statement remains problem-specific.

### Conditional rank shortcut for the event fixing every vertex's outdegree parity

If the event \(E\) in the original problem fixes the outdegree parity of every vertex (in particular, if every vertex has even outdegree), and if the two candidate points used in each count toggle have identical orientations to **every** vertex outside their core (including exceptional residual rows), then the required rank statement has a simple proof. For each core \(M_i\), sum the outdegrees of its vertices modulo two:
\[
D_i=\sum_{v\in M_i}d^+(v)\pmod2.
\]
The event \(E\) fixes every \(D_i\) to the sum of its prescribed vertex parities. Changing the total candidate count in core \(i\) from \(n\) to \(n+2\) adds \(2n+1\) internal edges, an odd number. The identical outside orientations make the two new vertices contribute either zero or two outgoing edges to each outside vertex, so all external contributions to \(D_i\) are even. For another core \(M_j\), each of its vertices gains either zero or two outgoing edges to the two new vertices, so \(D_j\) is unchanged. Thus the core two-atom bits act on \((D_1,\ldots,D_K)\) by the identity matrix, giving rank \(K\).

This is conditional on \(E\) fixing every vertex's outdegree parity and homogeneity of the selected cell against every outside vertex, not merely the other cores. Homogeneous inter-core orientations alone do not control exceptional residual rows; if those rows can distinguish the two new vertices, this rank argument does not apply. Confirm these premises against the original problem statement and the selected signature partition before using this as the problem-specific rank proof.



## 5. What this reduction resolves, and what it does not

The reduction gives an explicit way to handle the random private-region selection:
1. condition on the full residual sample, avoiding a spurious private-region Poisson-density tilt;
2. encode each retained private row by one own-core hit and all other-core voids;
3. split the total void cost \(Q\) into a large-\(Q\) branch with an exponential void penalty (whose exact weighted normalization still needs tracking) and a small-\(Q\) branch with linearly many cores of rate at least \(\delta/2\);
4. use Mecke insertion to expose a genuine Poisson remainder, then partition it into at most \(2^{J_1}\) private-row signature cells.

The following gates remain before this is a theorem for #6610:
- the weighted two-star tail must control the number of multi-touch rows and the private-occupancy tail must control the total rows in cores with \(q_i>J_1\), with exponents strong enough to absorb the exceptional-set entropy above;
- the A46 local phase/count-atom dichotomy must be stated uniformly for the Mecke-inserted finite anchors and the bounded witness-selection tilt (or this stability must be proved);
- the actual/ghost marking and the original \(V=2^N1_E\) weight must be carried through the same disintegration without changing the product-Poisson remainder;
- the final affine-rank restoration must absorb the omitted rows and discarded cores.

No claim is made that these gates are already discharged, and no conclusion about Conjecture 9.1 or the original solution count changes.


## 7. Exact weighted Poisson void identity (Agent 8)

The global void split admits an absolute weighted estimate, not merely the relative tilted-pool likelihood. Let the base candidate pool be a marked Poisson process on (X\times S) with intensity
[
\rho\,d\mu(x)\,p(ds),
]
and let each point of mark (s) receive multiplicative weight (w(s)>0). For a measurable forbidden region (U\subseteq X), let (Z_X(E)) denote the expectation of the product of point weights times the indicator of an event (E) on the realized configuration. Let (E_{X\setminus U}) be the same event evaluated on the remaining configuration, with all fixed outside data retained. Independence of Poisson restrictions gives the exact identity
[
\boxed{
Z_X\big(E\cap\{\Pi(U\times S)=0\}\big)
=e^{-\rho\mu(U)}Z_{X\setminus U}(E_{X\setminus U}).
}
]
Indeed, the restriction to (U\times S) is independent of the restriction to ((X\setminus U)\times S); the void probability is (e^{-\rho\mu(U)}), and on the void event the product of weights from (U\times S) is the empty product (1). No tilted-mark normalization is left over. For separate independent actual and ghost pools of intensities (ho_A\mu) and (ho_G\mu), if both must be void on (U), the factor is (e^{-(\rho_A+\rho_G)\mu(U)}); if only one pool is forbidden, use its own intensity.

In the actual/ghost convention with point weights (2) (actual) and (1) (ghost), the product weight is exactly (2^{N_A}). Thus, provided the universal Poissonized estimate
[
Z_{X'}(E_{X'})=\mathbb E_{X'}[2^{N_A}\mathbf1_{E_{X'}}]\le\sqrt2
]
holds uniformly for the restricted host (X'=X\setminus U) with its induced tournament and retained fixed outside marks, the absolute bound is
[
\boxed{
\mathbb E[2^{N_A}\mathbf1_E\mathbf1_{\{\Pi(U\times S)=0\}}]
\le\sqrt2\,e^{-\rho\mu(U)}.
}
]
For the pattern in Section 2, take (U=\bigsqcup_i F_i(B,f)), so (mu(U)=Q). The branch (Q\ge cK) is then (O(e^{-\rho cK})) in the (V)-weighted measure, while the (Q<cK) branch retains at least (K/2) cores of allowed mass at least (delta/2), as already shown in Section 3.

**Scope condition.** The universal estimate must apply after restriction to (X\setminus U), including any fixed anchors and their induced unary targets. If the original parity event contains additional constraints on deleted fixed vertices that cannot be represented as allowed unary marks on the remaining process, the displayed (sqrt2) bound is not justified; retain the exact identity but leave the restricted partition function unevaluated. The void identity itself is unconditional and does not assume independence of the adaptive private regions: it is applied only after conditioning on the full residual sample and fixing the pattern ((B,f)), so (U) is then deterministic.


**Essential aggregation caveat.** The factor (e^{-\rho Q}) is per fixed pattern ((B,f)). It does **not** by itself prove that the union of all patterns with (Q_f\ge cK) has weighted mass (O(e^{-\rho cK})): the restricted partition functions (Z_{X\setminus U_f}(E_{X\setminus U_f})) vary with (f), and summing their individual (sqrt2) bounds may incur the full pattern entropy. Disjointness of the original events (E_{B,f}) does not automatically transfer to these different restricted spaces after the void factors are removed. A global large-(Q) estimate still needs either an aggregate bound on the restricted partition functions or a reweighting argument that preserves disjointness. Thus this identity fixes the exact per-pattern normalization, but does not close the global void-split gate on its own.


## 9. Gap-two audit of the proposed affine-rank shortcut (Agent 8)

Section 6 is conditional on a local pair of successful occupancy atoms at (n) and (n+2). The unary-resonance theorem in A46, Section 4, guarantees two distinct atoms in one fixed occupancy-parity class, but it does **not** guarantee that their gap is (2). This distinction is essential: the affine bit in Section 6 is the internal-edge parity (inom n2\bmod2), and it changes under (n\mapsto n+2), but need not change under a larger even gap.

There is also a sharp obstruction in the constant-target case. In any tournament on (n) vertices,
[
\sum_v d^+(v)=\binom n2.
]
If every vertex has the same prescribed outdegree parity (p\in\{0,1\}), then necessarily
[
\binom n2\equiv np\pmod2.
]
For fixed (p) and fixed (n\bmod2), this forces a unique residue of (n\bmod4): for (p=0), even (n\equiv0) and odd (n\equiv1); for (p=1), even (n\equiv0) and odd (n\equiv3). Consequently any two feasible occupancies of the same parity in a fixed target sector differ by a multiple of (4). If (g\equiv0\pmod4), then
[
\binom{n+g}{2}-\binom n2=gn+\binom g2\equiv0\pmod2,
]
so the internal-edge parity bit does not change. In particular, a successful (n,n+2) pair cannot exist within a fixed constant-target sector.

Thus the A46 two-atom lemma alone does not supply the independent parity bit required by Section 6; in the fixed-target case it cannot supply it via two atoms of the same count parity. If the original event allows both common parity targets, conditioning on that target makes the same obstruction apply, while leaving it unconditioned introduces one shared global bit rather than independent per-core bits. A valid rank restoration must therefore identify a different local mark/constraint whose affine response is nontrivial for the actual A46 atom pair, or prove a stronger local statement under a genuinely different conditioning. This is a proof-obligation warning, not a counterexample to Conjecture 9.1. The congruence obstruction is specific to a constant common target p; it does not rule out a gap-two pair for a genuinely nonconstant unary target u, because the sum of u over the sampled labels can change when two labels are added. Even in that general setting, however, A46's same-parity two-atom conclusion alone does not assert that the gap is exactly two. For an explicit nested example, take labels a,b,c with u(a)=0,u(b)=1,u(c)=0. The singleton sample {a} succeeds; the transitive tournament a→b, a→c, b→c on {a,b,c} has outdegree parities (0,1,0) and also succeeds. Thus a gap-two pair really can occur for nonconstant u.


## 10. Parity-signature endpoint bits replace the invalid gap-two bit (Agent 8)

The gap-two obstruction above rules out using occupancy difference alone to toggle the core aggregate parity. There is a different candidate bit: the XOR of a core's **edge-signature marks to the exceptional rows**. This uses the marked-endpoint statement in A46, Section 7, rather than the unmarked two-atom count statement.

Fix a finite exceptional row set (B). For core (i), let
[
b_i(x)\in\mathbb F_2^B
]
record the edge-parity contribution of candidate label (x\in M_i) to the rows in (B), relative to the reference orientation. Define the even-count variation space
[
H_i=\operatorname{span}\{b_i(x)+b_i(x'):x,x'\in M_i
\text{ in positive-mass signature classes}\}.
]
Every vector in (H_i) is a sum of an even number of mark values, so it is a reachable endpoint difference that preserves the core-count parity.

There are two cases.

1. If (H_i=0), then (b_i(x)=c_i) almost everywhere on the core. The contribution of this core to the (B)-row parity vector is exactly ((N_i\bmod2)c_i). If (c_i\ne0), the ordinary A46 two-parity atom theorem supplies a nontrivial bit in direction (c_i), with both parity classes carrying positive mass. If (c_i=0), this core has no effect on the (B)-row constraints and remains available for ordinary total-count smoothing.
2. If (H_i\ne0), choose (v_i\in H_i\setminus\{0\}). If the marked A46 theorem applies to all (2^{|B_i|}) unary twists of this core (after restricting to its at most (J_2) incident exceptional rows and discarding rare signature classes), then the endpoint law has two atoms (h_i,h_i+v_i) of mass at least (eta>0). This produces a nontrivial parity-signature bit without requiring an occupancy gap of two.

For the cores with a chosen nonzero direction (v_i), form the binary matrix (A) whose columns are the (v_i). If every exceptional row is incident to at most (J_1) cores, each row of (A) has at most (J_1) ones, and every column is nonzero. Therefore
[
\boxed{\operatorname{rank}_{\mathbb F_2}(A)\ge r/J_1,}
]
where (r) is the number of such cores. Proof: choose a basis of (q=\operatorname{rank}(A)) rows. Every nonzero column has a (1) in at least one basis row, while each basis row contains at most (J_1) ones; hence (r\le qJ_1).

If the local endpoint variables are independent across cores and each has two atoms of mass at least (\\beta>0) separated by its chosen (v_i), select (q) linearly independent columns. For a character (\\chi) on their span, let (S_\\chi=\\{i:\\chi(v_i)=1\\}). The two atoms imply (|\\widehat{\\mu_i}(\\chi)|\\le1-2\\beta) for every (i\\in S_\\chi), while all other Fourier factors have magnitude at most one. Since the selected directions are independent, their dual characters run over all subsets (S\\subseteq[q]). Fourier inversion therefore gives
\\[
\\Pr(\\text{any prescribed endpoint})\\le 2^{-q}\\sum_{S\\subseteq[q]}(1-2\\beta)^{|S|}=(1-\\beta)^q\\le(1-\\beta)^{r/J_1}.
\\]
This argument permits each endpoint law to have additional support beyond the displayed two atoms.

This is the required exponential affine-rank transfer, now tied to actual exceptional-row signatures rather than the invalid (n,n+2) occupancy premise.

**Remaining analytic hypothesis.** The nonhomogeneous case still requires simultaneous near-resonance for all twists, or a complementary large-deficit contraction when some twist is bad. The unmarked A46 theorem does not imply this simultaneous condition. The reduction also requires the finite signature classes to have a uniform positive mass; with at most (2^{J_2}) classes, rare classes can be pruned at a controlled total mass, but their weighted contribution must be charged. This section is a conditional route, not a completed local factorization theorem.


### 10.1. Combined endpoint-rank and total-count bound

The endpoint-rank estimate can be combined with A46's bounded two-atom count smoothing. Assume, uniformly over every reachable endpoint (h_i) of each retained core, the conditional local count law has two atoms of the same count parity, at counts at most (B_0), each with mass at least (eta_0>0). Assume also the endpoint pair condition above with mass (eta_1>0), and conditional independence of the core modules after fixing the residual data and pattern. Then, for any prescribed exceptional-row parity vector (t) and total count (m),
[
\Pr\left(\sum_i X_i=t,\ \sum_i N_i=m\mid\text{fixed residual/pattern data}\right)
\le C(B_0,\beta_0)\,k^{-1/2}\,(1-\beta_1)^{r/J_1}.
]
Indeed, condition first on the tuple of endpoint values. The Fourier argument in §10 bounds the probability of the target endpoint by ((1-\beta_1)^{r/J_1}). For every endpoint tuple in the support, the conditional count variables remain independent and each has two same-parity atoms with uniformly bounded locations and masses; A46's sum anti-concentration lemma bounds the probability of total (m) by (C(B_0,\beta_0)/\sqrt{k}), uniformly in the endpoint tuple. Multiplication gives the claim.

This is the desired form of local extraction: the endpoint factor pays for the exceptional-row constraints, while the (k^{-1/2}) factor survives for de-Poissonization. The hypotheses are deliberately explicit. Establishing them uniformly for the actual/ghost Palm pattern—especially the all-twists near-resonance condition for nonhomogeneous signature cores, and the cost of pruning rare signature classes—is still open.


### 10.2. Quantitative rare-signature pruning

If each core touches at most (J_2) exceptional rows, it has at most (S=2^{J_2}) edge-signature classes. Fix (0<\eta<1/S). For each core, either:

- some signature class has relative mass greater than (1-(S-1)\eta), in which case the union of all other (rare) classes has relative mass at most ((S-1)\eta); or
- the largest class has mass at most (1-(S-1)\eta), in which case the largest class has mass at least (1/S) and the remaining classes have total mass at least ((S-1)\eta), so at least one second class has mass at least (\eta).

Thus every core is either almost homogeneous, with rare mass at most ((S-1)\eta), or has two signature classes of mass at least (ho=\min(1/S,\eta)). The latter is the quantitative input needed by the marked-endpoint theorem.

Suppose each core's candidate domain has measure at most (L), there are (k) cores, and the base candidate process has intensity multiplier (ho_0). The total rare-region intensity is at most
[
\Lambda\le c\eta k,\qquad c=\rho_0 L(S-1).
]
If (N_{\rm rare}\sim\operatorname{Poisson}(\Lambda)), then for every (s>0),
[
\mathbb E[2^{N_{\rm rare}}\mathbf1_{N_{\rm rare}\ge hk}]
\le \exp\{-shk+\Lambda(2e^s-1)\}.
]
Taking (s=\log(h/(2c\eta))), and choosing (h/(2c\eta)\ge e^2), gives
[
\boxed{
\mathbb E[2^{N_{\rm rare}}\mathbf1_{N_{\rm rare}\ge hk}]
\le e^{-hk-c\eta k}\le e^{-hk}.
}
]
The actual/ghost weights ((2,1)) are dominated by the all-points weight (2^{N_{\rm rare}}), so the same upper bound applies to the pooled weighted process. This makes the high-count tail of pruned signature classes exponentially negligible.

The complementary event (N_{\rm rare}<hk) is **not** disposed of by this estimate: its remaining vertices and parity constraints must be incorporated into the shared-exception/Palm decomposition. In particular, the bound does not justify simply deleting all rare classes at zero cost.


### 10.3. Large-twist endpoint contraction (marginal statement only)

There is a useful complementary estimate when the unmarked core is near-resonant but one signature twist is not. Let (Z_i(\chi;t)) be the local Poisson generating factor after twisting the unary target by a mark character \(\chi\), and let (d_i(\chi)) be its A46 phase deficit. Write (M_i(t)) for the common maximal envelope in the A46 phase identity. The triangle inequality in that identity gives
[
|Z_i(\chi;t)|\le M_i(t)(1-d_i(\chi)).
]
If the unmarked deficit is at most \(\epsilon\), A46's quantitative near-resonance estimate gives
[
Z_i(0;t)\ge M_i(t)(1-\delta(\epsilon)).
]
The endpoint Fourier coefficient therefore satisfies
[
|\widehat\mu_i(\chi)|
=\frac{|Z_i(\chi;t)|}{Z_i(0;t)}
\le\frac{1-d_i(\chi)}{1-\delta(\epsilon)}.
]
In particular, if (d_i(\chi)\ge\eta>\delta(\epsilon)), then
[
|\widehat\mu_i(\chi)|\le
1-\frac{\eta-\delta(\epsilon)}{1-\delta(\epsilon)}<1,
]
so the corresponding endpoint bit has both values with probability bounded away from zero.

This is a rigorous marginal endpoint contraction for a large twist and complements the all-twists-small marked-endpoint theorem. It does **not yet** give two bounded occupancy atoms conditional on each endpoint. Consequently it cannot simply be substituted into §10.1's fixed-total-count estimate; a joint endpoint/count coefficient bound is still required for this branch.

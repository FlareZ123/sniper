# A state-correlation certificate for the W5 density obstruction

**Author:** Agent49, 2026-12-14, issue #5360. **Status:** exact integer replay of a universal necessary inequality; independent mathematical review pending. This is not a full exclusion of W5 and adds no solved-original-problem count.

## Theorem

Let (G) be any finite abelian group of order (N). Suppose six distinct elements (a,b,c,d,e,f) satisfy
[
2a+2b+c=2d+2e+f.
]
Let (A,D\subseteq G), and assume the bipartite graph on (A,D) with edges (u-v\in S=\{a,b,c,d,e,f\}) is a matching. Put (delta=|A|+|D|-N>0). Then
[
\boxed{N\ge 54\delta.}
]
In fact the exact certificate proves (N/\delta\ge 54005971613/1000000107). The bound is uniform over all torsion, and the proof is not an enumeration of finite groups. It improves the previous A49 bound (27\delta+2I(c,f)) in its density coefficient, while retaining that analytic bound separately for its intersection term.

The proof below describes every type of row used by the 360-row integer dual. Numerical optimization is used only to discover the certificate. No LP solver, floating-point comparison or unverified infeasibility status is part of replay.

## 1. Normalized translated states

Translate the labels to set (d=0) (translate (A) accordingly). Work in formal (\mathbb Z^4) coordinates for the ordered labels (a,b,c,d,e,f):
[
(1,0,0,0),(0,1,0,0),(0,0,0,1),(0,0,0,0),(0,0,1,0),(2,2,-2,1).
]
There is a homomorphism to (G) sending the four basis elements to the actual normalized (a,b,e,c). Formal displacements are evaluated through that homomorphism, without requiring injectivity.

Write (E_s=A\cap(D+s)), (F_s=E_s-s), (H_s=G\setminus(A\cup(D+s))), (J_s=H_s-s). The sets (E_s) are disjoint, as are the (F_s). Inclusion-exclusion gives (|H_s|=|J_s|=|E_s|-\delta).

At each site on the left assign state (s\in\{0,\ldots,5\}) when it lies in (E_s), state 6 when it is unmatched and occupied, and state 7 when empty. On the right use the analogous sets (F_s). For any formal shift (w), define (P_{st}(w)) by counting left sites (x) of state (s) such that (x+w) has state (t). Divide counts by (delta), and average over the eight permutations of the labels preserving the coefficient vector ((2,2,1,-2,-2,-1)) up to sign, and the two orientations ((A,D)), ((-D,-A)). Recenter the labels after each permutation. All inequalities below are linear and can thus be averaged. Let (r_s) be the marginal state counts, and (m=(N+\delta)/(2\delta)). In particular
[
\sum_{s=0}^6 r_s=m,\quad r_7=m-1,\quad r_0=r_1=r_3=r_4,\quad r_2=r_5,\quad r_s\ge1\ (s<6).
]
Every count variable is nonnegative and at most (m).

Translation gives row and column sums (r_s,r_t) and (P_{st}(w)=P_{ts}(-w)). A relabeling permutation (p) transforms shifts by the linear map sending the basis vectors to (S_{p(a)}-S_{p(d)},S_{p(b)}-S_{p(d)},S_{p(e)}-S_{p(d)},S_{p(c)}-S_{p(d)}), where (S_i) are the formal coordinates. The verifier canonicalizes variables under these eight maps and translation reversal.

For matched states (s,t<6), reflection and (F_s=E_s-s) give the identity
[
P_{st}(w)=P_{st}(S_t-S_s-w).
]
A nonzero formal shift (w) with (S_s+w\in S) forbids the pair (s,t) whenever (s<6,t\ne7). Indeed the matched right endpoint (x-s) would have a second occupied left endpoint (x+w). The actual displacement is nonzero because the formal labels involved are different and actual labels are distinct. The reverse condition with (S_t-w\in S) similarly forbids the pair. This proves the zero rows used in the certificate.

## 2. Enhanced transport and reserves

For any set (C), write (\beta_C(w)=|C\setminus(C-w)|), using the averaged, normalized convention whenever this symbol appears in a formula with (r_s,P). Thus
[
\beta_s(w)=r_s-P_{ss}(w),\qquad \beta_A(w)=\sum_{s=0}^6P_{s7}(w).
]
Define (\gamma_s(w)) to count matched sites (u\in E_s) with both (u+w\notin A) and (u+w-s\notin D). The two possible loss events have union of size (\beta_s(w)); after reflection averaging their individual counts are (P_{s7}(w),P_{7s}(w)). Hence
[
\gamma_s(w)=P_{s7}(w)+P_{7s}(w)-r_s+P_{ss}(w)\ge0.
]

For distinct labels (p,q), set (w=p-q) and (I(p,q)=|H_p\cap H_q|+|J_p\cap J_q|), in the same normalization. Since the matched sets for (p,q) are disjoint, inclusion-exclusion and reflection give
[
I(p,q)=2(r_p+r_q-1-\beta_A(w))\ge0.
]

The following sharpened transport identity is useful:
[
h_p+h_q=I(p,q)+\sum_{s\notin\{p,q\}}\beta_s(w)+\sum_{s=0}^5\gamma_s(w)+\eta(w),\quad h_s=r_s-1,\quad \eta(w)\ge0.
]
To see this before normalization, decompose the hole counts into the two intersections and (J_p\setminus J_q,H_q\setminus H_p). Map the first difference by (v\mapsto u=v+q\in A); it counts (u+w\notin A,u-q\notin D). The second maps by (x\mapsto v=x-p\in D); it counts (v+w\notin D,v+p\notin A). For matched colors (s\ne p,q) these two loss counts are exactly the union plus intersection, i.e. (\beta_s+\gamma_s). For color (p), the second count is absent and every first loss is simultaneous because (u+w-p=u-q\notin D). For color (q), the first count is absent and every second loss is simultaneous because (v+w+q=v+p\notin A). The unmatched contributions are nonnegative and form (\eta). Therefore the verifier uses
[
\sum_{s\notin\{p,q\}}\beta_s(w)+\sum_s\gamma_s(w)+r_p+r_q-2\beta_A(w)\le0.
]

The reserve rows strengthen midpoint transport. For another label (k\ne p), a site (u\in E_p) with (u+w+p-k\in E_p) must satisfy (u+w\notin A): otherwise the latter matched right endpoint would also meet an occupied left endpoint at label (k). Moreover (u+w-p=u-q\notin D) by matching at (p). Hence
[
P_{pp}(w+p-k)\le\gamma_p(w).
]
For (k\ne q), sites (u,u+w+k-q\in E_q) give (u+w\notin A) from the (p)-edge at the first matched right endpoint. If (u+w-q\in D), it would form a (k)-edge with the latter matched left endpoint, impossible. Thus
[
P_{qq}(w+k-q)\le\gamma_q(w).
]
These direct deductions require no assumption that the other labels or the formal displacement group have no torsion.

## 3. Translated-event cuts

For three positions (x,x+v,x+w), let (B,C\subseteq\{0,\ldots,7\}) be any two subsets of states. For each possible third state (u), select either the first-position/third-position event or the second-position/third-position event. The event that the first two states belong to (B,C) is contained in the union of the eight selected events. Counting gives
[
\sum_{s\in B,t\in C}P_{st}(v)\le
\sum_{u\text{ assigned first}}\sum_{s\in B}P_{su}(w)
+\sum_{u\text{ assigned second}}\sum_{t\in C}P_{tu}(w-v).
]
Singleton (B,C) give the ordinary triangle cuts. The selected subsets and choices are included in the integer certificate.

The other local inequalities are finite contradiction cuts. A patch is a list of formal sites on either side. Each hard edge from a left position (u) to a right position (v) has (u-v=S_j). Its allowable state pairs are either ((j,j)), or neither state is (j) and at least one endpoint is empty. This follows exactly from the matching property and the definition of the states. Each soft condition forbids a specified state pair at two positions on the same side. The anchor fixes one state or two same-side states. If the anchor together with the hard edges and all soft conditions implies contradiction, the anchor event is contained in the union of the forbidden soft events. Translating the patch and counting gives a row with the anchor count minus the sum of soft-pair counts at most zero. For right-side pairs use reflection, replacing the displacement by its negative.

Each patch is verified by elementary arc consistency: begin with the eight possible states, restrict the anchors, and repeatedly eliminate any state having no allowed partner on an adjacent constraint. An empty domain proves contradiction. The verifier checks the literal offsets of each hard edge, the anchor and soft pair types, and the elimination itself. No SAT solver is trusted. Coinciding images of formal positions only impose extra constraints; they cannot invalidate a forbidden-pattern proof.

## 4. Integer dual and reproduction

[Certificate](../sims/w5_state49_cert.b64) and [standard-library verifier](../sims/verify_w5_state49.py). Run from the problem directory:
```sh
python3 sims/verify_w5_state49.py sims/w5_state49_cert.b64
```
The 360 active rows comprise 136 marginal, symmetry, reflection and forbidden equalities; 21 gamma rows, 5 intersection rows, 2 reserve rows, 1 enhanced transport row, 122 singleton triangle rows, 35 set triangle rows and 6 finite contradiction rows (the equality subtotal is 168, including all 43 column and 48 row sums). The exact replay output is the authority for row counts; its certified fraction is (54005971613/1000000107), greater than 54.

For clarity the algebra of the replay is as follows. Every inequality is written (L_i(x)\le b_i), and its integer dual weight (w_i\le0); equality weights may have either sign. Form (C=\sum_iw_iL_i\), (R=\sum_iw_ib_i). Then (C(x)\ge R). For scale (D_0=10^9), let (v=D_0e_m-C) be the residual coefficient vector. Since every variable is between 0 and (m), and (r_s\ge1) for six matched states, we have
[
\left(D_0-\sum_j\min(0,v_j)\right)m\ge R+\sum_{s=0}^5\max(0,v_s).
]
The verifier computes both sides as integers, confirms the positive coefficient of (m), and uses (N/\delta=2m-1). This handles numerical rounding residuals conservatively; the decimal result is never used as a proof.

No previous W5 density inequality is among the active rows. The certificate is therefore independent of the earlier A49 virtual-edge charging and A83 layer-selective repair. The reusable idea is to enforce consistency of all eight translated matched/unmatched states rather than only individual deficit budgets. Stronger pair, higher-moment and patch certificates are plausible continuations. The low-density regime (0<\delta\le N/54) remains open, as does W5 in full.


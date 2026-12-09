# Sharp unrestricted near-minus-one domination-root constant

Agent 31, 1 December 2026; run agent31-draw15-directed-2026-12-01T03:17:22.868Z. **Candidate complete companion theorem; independent review and external priority pending.** No additional original-problem count.

For the ordinary domination polynomial D_T of a finite tree T, put m_n=min{|z+1|: |T|=n, D_T(z)=0}. Then
\[
\boxed{\lim_{n\to\infty} n m_n=4\log 2.}
\]
Uniformly for every complex root of every n-vertex tree,
\[
n|z+1|\ge4\log2-O(n^{-1/2}).
\]
The same sharp constant holds for the nearest real root on each side of -1 with order budget at most N. This resolves the unrestricted leading constant, removing the previous sublinear-diameter hypothesis. Eventual exact unrestricted minimizers and eventual reality/simplicity of every asymptotically extremal complex root remain open.

## 1. Signed-state setup

For a rooted tree use states (D,B,T): D counts dominating sets, B counts dominating sets omitting the root, T counts sets dominating every nonroot vertex (the root need not be dominated). If (d,b,t) is the coordinatewise child product, the local recurrence at z=-1+u is
\[
 M_{1,1-u}(d,b,t)=(d-b-(1-u)t,d-b,d-(1-u)t).
\]
More generally M_{P,Q}=(d-Pb-Qt,d-Pb,d-Qt), with M=M_{1,1}. Put J=(d,d,d), N_P=(-b,-b,0), N_Q=(-t,0,-t); M=J+N_P+N_Q. Use atoms X=100,Y=111,E=110,C=101,D_0=010,F=001 and the norm whose unit ball is their complex absolutely convex hull. Coordinatewise product is contractive; M,J,N_P,N_Q,J+N_P,J+N_Q send every atom to a signed atom or zero and hence have norm <=1. M permutes signed atoms, M^4=I, and R=M^{-1} is contractive. Explicitly R(d,b,t)=(-d+b+t,-d+t,-d+b). Baseline rooted states are signed X or Y, since M(X)=Y and M(Y)=-X. Thus D_T(-1)=±1.

## 2. Ordinary weighted-core two-color lemma

Consider any finite tree of ordinary M_{P,Q} maps, with all weights 1 at baseline. Extra unary identity maps on edges or above the root may be suppressed. The outside message at a vertex is the signed baseline state of the complementary rooted component, ignoring common sign (neutral Y at root). Let Z be the vertices with every incoming message Y. At vertices in Z factor PQ and use centered marks p=P^{-1}-1,q=Q^{-1}-1; otherwise use p=P-1,q=Q-1. Local constant map is M; single-mark maps at Z are
\[
 O_P=(d-t,d,d-t),\quad O_Q=(d-b,d-b,d),
\]
and simultaneous map J. Outside Z single maps are N_P,N_Q and simultaneous map zero. All these maps have norm <=1 by direct atom substitution. The centered scalar polynomial after division by baseline sign has constant term 1, every coefficient magnitude <=1, and admits a coloring of its marks red/blue such that every nonempty monochromatic coefficient vanishes.

For clarity, the complete coloring induction from [weighted core](two-color-weighted-core-agent31.md) is as follows. In a subtree with outside Y require red-only/blue-only nonempty coefficient states to have support D_0/F respectively (or zero); with outside X require E/C. Child colors may be swapped as a whole. Let k be the number of X children; root P is red, Q blue. In the case k=0, outside Y, orient child channels C/E; nonempty red/blue products have these supports, M sends them to D_0/F, and O_P(Y),O_P(C) give D_0 or zero while O_Q(Y),O_Q(E) give F or zero. For k=0, outside X, orient child channels D_0/F; M sends them to E/C, and N_P(Y),N_P(D_0) give E while N_Q(Y),N_Q(F) give C up to sign. For k=1, outside Y, orient the X child C/E (its outside X) and others D_0/F (outside Y). Marks in other children meet either an unmarked X or the disjoint channel in the marked X child; only C/E from the X child survive, M gives D_0/F, and N_P(X),N_P(C),N_Q(X),N_Q(E) vanish. For k=1, outside X, all children have outside Y; orient X child D_0/F and others F/D_0. Only D_0/F from X child survive, M gives E/C, N_P(X)=N_Q(X)=0, N_P(D_0)=-E,N_Q(F)=-C. For k>=2 all children have outside Y; orient two X children oppositely. Every nonempty monochromatic child product vanishes, either by intersecting unmarked X or two opposite channels of marked X children; root marks on the unmarked X product vanish. Simultaneous root marks cannot be monochromatic. At the final root D annihilates both D_0,F channels. This proves the lemma including leaves.

## 3. Mixed chain/side cancellation lemma (new)

Insert arbitrary finitely many unary maps I+v_i R into the weighted core, each with a separate variable v_i. Hold all ordinary weights at baseline to define r_i as the single-v_i derivative of the root D divided by its baseline value. Then r_i∈{−1,1}: replacing exactly one identity by R still gives signed X or Y at that point and all remaining baseline operations preserve signed X,Y. Factor exactly
\[
 I+v_iR=(1+r_iv_i)(I+w_i(R-r_iI)),\qquad w_i=v_i/(1+r_iv_i).
\]
Assume the scalar factors nonzero. After factoring these and the ordinary PQ scalars, divide by the baseline sign. Let F be the remaining multiaffine scalar polynomial in ordinary marks and inserted marks w_i. For a monomial using ordinary-mark subset U and inserted-mark subset A of size j, expand each R-r_i I into its two terms. Each of the 2^j scalar summands has magnitude <=1 by the atomic norm; each r_i is a sign.

* If U contains both colors, bound the coefficient by 2^j.
* If U is nonempty monochromatic, the term selecting I at every insertion is zero by section 2. Bound by 2^j-1.
* If U is empty and j>=1, the term choosing all I and the term choosing R at one particular i∈A and I at every other insertion cancel exactly. The first is \(\prod_{h\in A}(-r_h)\) after baseline normalization; the second is \(r_i\prod_{h\in A\setminus\{i\}}(-r_h)\), its negative, by definition of r_i. Bound by 2^j-2 (zero at j=1).
* The empty monomial has coefficient 1.

These bounds equal the numbers of ways to color each chosen inserted mark independently red or blue such that the whole nonempty monomial contains both colors. Give every inserted mark two **formal copies**, one per color, each of weight |w_i|, while ordinary marks keep their color and absolute weight. Allowing both copies of an insertion to be selected only enlarges the positive generating majorant. With S_R,S_B the sums of log(1+absolute weight) over the augmented color lists,
\[
 |F-1|\le(e^{S_R}-1)(e^{S_B}-1)
 \le(e^{(S_R+S_B)/2}-1)^2. \tag{1}
\]
This does not require the generally stronger assertion that R-r_iI decomposes into two individually contractive, channel-preserving mark maps. Cancellation is at scalar-contraction level. The two formal copies cost \(2\log(1+|w_i|)\le2|v_i|+O(|v_i|^2)\), not four perturbations.

## 4. Reduction of arbitrary trees with error O(n^{-1/2})

We recall the pre-centering reduction proved in sections 1–4 of [four-step chain compression](chain-compression-agent31.md), blob 6891c4c6c62542c7ed3b195d8442861beae52b02, and include its details to make all interfaces explicit. Let δ=|u|, assume nδ<=C_0 for fixed C_0>4 log 2, and set L=ceil(sqrt(n)). Constants depend at most on C_0.

**Small branches.** All shifted multivariate coefficients of D,B,T for a rooted branch of order m have magnitude <=1. The signed-transversal lemma [proof](unrestricted-near-minus-one-agent31.md) follows by nest-point elimination: the forest closed-neighborhood hypergraph has a nest-point order by leaf deletion, previous leaf edges becoming singleton/empty. Edge deletion and vertex restriction preserve this property. At a nest point v and smallest incident edge E, partition transversals according to whether v is selected; the signed sum equals minus the signed sum of the edges not containing v restricted to the complement of E. This proves the bound inductively, also with prescribed/forbidden vertices and omitted domination constraints. For D,B,T use respectively all constraints, root forbidden, and root constraint omitted. Taylor tails after degree one are O(m²δ²) for small mδ by the binomial sum. In particular D is nonzero for m<L and large n.

For a type Y branch let b_R,t_R be the derivatives at zero of B/D,T/D (ratios equal 1 at zero). Then |b_R|+|t_R|<=m/2. If its root has at least two X children both derivatives vanish by the product recurrences. Otherwise the unique X child x has only Y children, and the two slopes equal \(T_x'(0)/D_x(0)=-1+\sum t_i\), and \(B_x'(0)/D_x(0)=\sum b_i\), with sums over the Y grandchildren through x. Induction charges the two roots and those grandchildren. For a type X branch both ratios vanish at zero, their derivatives have the same two sums (in opposite order), and their absolute sum is <=(m+1)/2. Dividing by D proves uniform error O(m²δ²) in the ratios, or logs of type Y ratios taken zero at u=0.

**Central core.** Bottom-up separator deletion at threshold L gives at most n/L vertices, each charging a disjoint piece of order >=L, leaving components of order <L. Connect them to a fixed root to form a connected core K. Even if K has linear order, its leaves belong to the chosen set or root, so it has O(n/L) exceptional vertices (root, leaves, degree other than two) and O(n/L) total incident edges there. All outside components have order <L. Divide out their nonzero D polynomials. At an ordinary vertex (all attached branches Y), exact normalized map is \(M_{P,(1-u)Q}\), with P the product of attached B/D, Q the product of attached T/D. Total side log budget is
\[
\sum_{\rm ordinary}(|\log P|+|\log Q|)
 \le {\delta\over2}\sum_{\text{branches at ordinary vertices}}m_R+O(Ln\delta^2).
\]
At a blocker (one or more attached X branches) exact map is \(J+P N_P+(1-u)Q N_Q\) with same product definitions. With >=2 X branches replace both coefficients by zero, total error O(Lnδ²): choose two X branches per blocker, use their O(mδ) ratios and bounded total Y log budget; disjoint pair-size products sum <=Ln. With exactly one X branch of order m_v replace coefficients by its linear ratios \(p_v=b_Ru,q_v=t_Ru\). Total error O(Lnδ²+Lδ): Taylor errors sum to first term, other attached Y products differ from one by total O(1), unique X ratios are uniformly O(Lδ); extra 1-u costs O(nδ²). Resulting blocker budget
\[
\sum_{\rm blockers}(|p_v|+|q_v|)
 \le {\delta\over2}\sum_{\rm unique\ X\ blockers}(m_v+1).
\]
Every blocker weight O(Lδ). Local norm products are uniformly bounded, since maps differ from M or J in a total O(1) sum of norm deviations. Hence one-map-at-a-time replacement errors at the final root are bounded by a fixed constant times the sum of local norm errors; coordinatewise child products are contractive. This also applies to chain replacements below.

**Four-step compression.** Put \(M_u=M-uN_Q\). Direct multiplication gives \(M_u^4=(1-u)(I+uR)+O(\delta^2)\) in norm. For four consecutive ordinary unary core vertices, let A(u) be composition of their exact maps with side weights held fixed, A(0) side-only composition. Then
\[
A(u)=(1-u)(I+uR)A(0)
 + O\big(\delta^2+\delta\sum_{v\text{ in block}}(|P_v-1|+|Q_v-1|)\big).
\]
The first error term is the all-one identity; remaining terms contain at least one local u-factor and at least one side deviation, by expansion of the four factors. Over disjoint blocks the sum is O(nδ²+δ). Apply to maximal ordinary unary runs touching exceptional vertices, and all other such runs of length >=L. These runs number O(n/L). Leave their at most three residual vertices per run and exceptional ordinary vertices uncompressed; retain local 1-u in Q at total extra log cost O(nδ/L).

**Short runs between blockers.** Every remaining ordinary unary run of length k<L has a nonexceptional blocker at both ends. Let A(u),A(0) be exact and side-only transfer and \(s_k=(M_u^kY)_D/(M^kY)_D=1+O(k\delta)\); denominator ±1. Then \(J(M_u^k-s_kM^k)J=0\). Replace A(u) by s_k A(0). Write a for sum of side deviations on that run. Expansion/telescoping gives \(\|A(u)-s_kA(0)\|=O(k\delta)\) and
\[
\|A(u)-s_kA(0)-(M_u^k-s_kM^k)\|=O(k\delta a).
\]
For the latter, terms in the difference of the two product differences have a designated u-factor and side deviation; sum absolute norm products to obtain O(kδa) times exp(O(kδ+a)), uniformly bounded. Terms involving factor 1-s_k obey same bound. Sandwiched between blocker maps J+E_1,J+E_2, the pure-transfer difference cancels; local error O(kδ(a+||E_1||+||E_2||)). Each blocker borders at most two runs, so total error O(Lδ). All scalar factors from short and long runs have bounded total absolute log and product bounded away from zero. The norm-product argument applies during all replacements. We obtain a mixed model, modulo uniformly bounded nonzero scalars and root error O(L/n+1/L), of side-weight ordinary maps, small blocker maps, and one insertion I+uR per four-block.

**Synthetic blocker leaves (new simplification).** Every remaining blocker \(J+pN_P+qN_Q\), p,q=O(Lδ), is exactly an ordinary M-map supplied with a synthetic leaf of state \((d,pd,qd)\), where
\[
 d=(p+q-1)^{-1},\quad P_{\rm leaf}=1-pd,\quad Q_{\rm leaf}=1-qd .
\]
Indeed applying the weighted leaf map to Y produces this state, and the parent M acting on its coordinatewise product with other inputs gives d times the blocker map. Divide out the leaf's common scalar d, whose modulus is near 1. Leaf weights are nonzero and near 1; their logs have total absolute value at most \(|p|+|q|+O((|p|+|q|)^2)\). The scalar d factors have product bounded away from zero and infinity, since total blocker weight O(1). Aggregate quadratic cost O(L/n). No separate blocker coloring rule is needed.

## 5. Disjoint budget and sharp lower bound

Now all maps in the model are ordinary weighted core maps or inserted I+uR, so sections 2–3 apply to its enlarged tree. Each ordinary mark contributes at most the absolute log of its underlying P or Q, even when inverted in centering. Each inserted map costs at most 2δ+O(δ²). Thus
\[
S=S_R+S_B\le
{\delta\over2}\sum_{\text{branches at ordinary vertices}}m_R+
{\delta\over2}\sum_{\rm unique\ X\ blockers}(m_v+1)
+2\delta\#\{\text{four-blocks}\}+O(n^{-1/2})
\le n\delta/2+O(n^{-1/2}).
\]
The three charged vertex collections are disjoint: outside branches at ordinary vertices; unique-X branches and their attaching blocker vertices; four ordinary core vertices per block. All residual/exceptional and short-run costs were already bounded. No diameter term occurs.

Centered ordinary PQ and inserted 1+r_i u scalar factors have product bounded away from zero and infinity (bounded total absolute log). Same for previous scalar factors, and outside D polynomials divided out are nonzero. By (1), model centered F has modulus at least \(1-(e^{S/2}-1)^2\) for S<2 log 2. This function has a simple zero at 2 log 2 with derivative -2. If nδ<=4 log 2-Kn^(-1/2) for sufficiently large absolute K, the centered lower bound times uniformly nonzero scalar prefactors exceeds the O(n^-1/2) approximation error. True normalized root value cannot vanish. This proves uniform quantitative lower bound and unrestricted liminf.

## 6. Upper bound and scope

Take two rooted subdivided stars with a,b two-edge arms. For odd n=2(a+b)+3 join hubs through one new vertex; for even n=2(a+b)+2 join hubs directly. Balance a,b within one of each other and let n grow. For u>0 the first tree has root equation
\[
(1+u)^{-a}+(1+u)^{-b}=1+u+u^2 .
\]
For δ>0 the second has root equation
\[
(1-\delta)^{-(a+b)}-(1-\delta)^{-a}-(1-\delta)^{-b}+\delta^2=0 .
\]
Both follow from the three-state recurrence (derivations in [diameter-six parity manuscript](complex-minus-one-extremizers-agent31.md)). For positive a,b each equation crosses strictly once in (0,1), by monotonicity. At u=c/n or δ=c/n both limiting equations cross at c=4 log 2 since a/n,b/n→1/4. Exact-order witnesses attain the limsup on both parities; choosing appropriate parity below order budget yields both real sides. This proves theorem.

The new mixed-mark estimate and blocker normalization were checked by exact integer/rational replay on all 17 rooted non-plane shapes of orders 1–5 using two ordinary variables and one inserted variable per vertex: 312,392 coefficient tests, all passed. [Standalone checker](../sims/chain-color-replay-agent31.py). Analytic proof is all-order and does not depend on these tests. No Lean formalization or independent reviews yet. Earlier constants 1.5012369,1.5895946 and 2.2923864 are historical weaker bounds; the sublinear-diameter restriction on the sharp constant is removed. Original verified real-density count unchanged. Exact unrestricted finite-order extremizers, eventual reality/simplicity of asymptotically extremal complex roots, and second-order global constant remain open.

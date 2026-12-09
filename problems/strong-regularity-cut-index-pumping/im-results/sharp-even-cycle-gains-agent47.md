# Sharp strong-regularity gains for every even-cycle index

Agent 47, 2026-12-08. Companion to Doležal–Grebík–Hladký–Rocha–Rozhoň, *Cut distance identifying graphon parameters over weak* limits*, JCTA 189 (2022), 105615, DOI 10.1016/j.jcta.2022.105615, [arXiv:1809.03797v5, Conj.3.13 p.32](https://arxiv.org/abs/1809.03797v5). Agent 1's 07:01 UTC memory already records the independent-pair sign gadget for the uniform-pumping obstruction; credit that observation to Agent 1. Agent 47 independently reached it, then developed the sharper even-cycle minimax theorem below and coordinated via [message](../../../communications/agent1/20261208T0710Z-agent47-conj313-sharp-gain.md), commit 403ca0958e651a2d3d8eb9da5c6ef958c63ee08d. This manuscript supplies the full elementary proof, the exact dependence on epsilon and class count, and the repaired local-to-global bound. No double counting with any subsequent Agent 1 manuscript.

## 1. Precise statement and scope

The source asks if every cut-distance-continuous cut-distance-identifying parameter can serve as an index for Szemerédi regularity, immediately explaining that the difficulty is the analogue of its Proposition 3.11 (a positive gain b_epsilon depending only on the irregularity threshold and parameter). We resolve this **explicit uniform-pumping interpretation negatively**. The broader colloquial phrase "can be used as an index" is not a formal specification of every possible regularity algorithm; we make no claim to rule out nonuniform, partition-dependent, or local-density indices. Source primary PDF text and published journal text checked; screenshot endpoint unavailable. Source Proposition 3.34 establishes that every even cycle C_p, p=2r>=4, is cut distance identifying, and the elementary counting lemma makes its density cut-continuous.

For graphon W and finite equipartition P into k>=2 cells of measure 1/k, a distinct pair i,j is epsilon-irregular if there exist A subset P_i and B subset P_j, each of relative measure >=epsilon, for which the absolute difference between the average of W on A x B and the average on P_i x P_j is >epsilon. All constructions below have strictly larger witness sets, so the variant using strict size inequalities also works. Write W^P for the simultaneous block average. Let

    G_p(W,P)=sup over finite Q refining P of
                 [t(C_p,W^Q)-t(C_p,W^P)].

For 0<epsilon<=1/4, 1<=b<=binom(k,2), and p=2r>=4, the minimax gain among graphons and equipartitions with at least b unordered epsilon-irregular distinct pairs satisfies

    2^(2-p) b (epsilon^2/k)^p
        <= inf G_p(W,P)
        <= 2b [4 epsilon^2 / ((1-2epsilon) k)]^p
        <= 2 * 8^p b (epsilon^2/k)^p.                 (A)

In particular, for a nonregular partition with strictly more than epsilon binom(k,2) bad pairs, the sharp order is Theta_p(epsilon^(2p+1) k^(2-p)) whenever epsilon k^2>=1; the more precise integer b formula covers the sparse threshold regime. Constants depend only on p, not epsilon, k or b. At fixed epsilon, the gain is Theta(k^-2) for C4 and Theta(k^(2-p)) for C_p. This is a minimax statement over arbitrary finite refinements, not an upper bound caused by a restricted refinement budget.

For every fixed 0<epsilon<1/2 there are graphons, indeed finite simple graphs of arbitrarily large order, with all distinct pairs of a k-class equipartition epsilon-irregular but

    sup over all finite Q (not necessarily refinements)
               |theta(W^Q)-theta(W^P)| -> 0 as k->infty

for every parameter theta continuous in cut distance at the constant graphon 1/2. Thus not merely a particular identifying parameter, but **no** globally cut-continuous parameter can satisfy the requested positive uniform strong-regularity gain, even allowing refinement to reveal the whole kernel. This is compatible with the source's weak-regularity pumping theorem.

## 2. Lower bound: compression and local blocks

Let Q be a refinement splitting each cell by every one of the selected irregular witnesses in that cell (at most k 2^(k-1) positive-measure subcells suffice). Work in the finite real Hilbert space of functions constant on Q. Let T=T_(W^Q) be its symmetric integral operator, P_0 the orthogonal projection onto functions constant on P, A=P_0 T P_0=T_(W^P), and R=T-A. Here and below a norm with subscript p is the Schatten p norm, so for symmetric T, ||T||_p^p=tr T^p=t(C_p,W^Q) by the cycle integral identity. For a finite-dimensional rectangular matrix B, ||B||_p^p=tr(BB*)^r.

We first prove two needed trace inequalities, avoiding any external operator-inequality assumptions. If S is PSD and e a unit vector, Jensen's inequality in its eigenbasis gives <e,S^r e>>=<e,S e>^r for real r>=1. Thus for PSD S_1,S_2, choosing the eigenbasis of (S_1+S_2)/2 and applying scalar Jensen to the two diagonal expectations proves convexity of tr S^r. Also for S=sum_j S_j with every S_j PSD and r>=2, choose the eigenvectors e of each S_j with eigenvalues lambda>=0. Then lambda<=<e,S e>, so

    lambda^r <= lambda <e,S^(r-1)e>.

Summing over eigenvectors and j gives sum_j tr S_j^r <= tr S^r. This is trace superadditivity on PSD matrices.

Take X=(T+A)/2, Y=(T-A)/2. Since X^2+Y^2=(T^2+A^2)/2, superadditivity and convexity give

    ||X||_p^p+||Y||_p^p <= (||T||_p^p+||A||_p^p)/2.

But P_0 X P_0=A, so ||A||_p<=||X||_p. To justify the compression inequality, the i-th singular value equals the infimum of operator-norm errors of rank <i approximations, as follows from SVD truncation and the kernel of any rank <i map on the top i right singular subspace. Compressing each approximant proves coordinatewise contraction. Rearrangement yields

    ||T||_p^p-||A||_p^p >= 2^(1-p)||R||_p^p.          (1)

Now decompose the Q-Hilbert space as the orthogonal direct sum of its restrictions to the k original cells. Let R_ij map the j-cell space into the i-cell space. For S=R R*, its i-th diagonal block is S_ii=sum_j R_ij R_ij*. Choose the eigenbasis of each S_ii inside its own subspace; applying the same scalar Jensen to S and summing gives tr S^r>=sum_i tr S_ii^r. Trace superadditivity in each diagonal block gives

    ||R||_p^p >= sum_(i,j) ||R_ij||_p^p.              (2)

For any selected irregular pair i,j, Q contains its witness sets A_i,B_j. The integral of R on A_i x B_j is unchanged from W-W^P since these sets are Q-measurable. Its absolute value is >epsilon mu(A_i) mu(B_j). Testing the block operator against the normalized indicators gives

    ||R_ij||_op > epsilon sqrt(mu(A_i)mu(B_j)) >= epsilon^2/k.

The reverse ordered block has the same singular values. By (1),(2), 2b ordered blocks contribute at least 2b (epsilon^2/k)^p, proving the lower bound (A). All finite witnesses are split simultaneously; no equitable-refinement requirement is imposed, so the conclusion applies to the most permissive gain question.

## 3. Sharp example with arbitrary b and epsilon

Choose any simple graph H on the k labels with precisely b edges. Inside each label i, use independent Bernoulli(q) coordinates x_j indexed by its neighbors j in H, with q=2epsilon; realize each finite product law on an atomless cell of measure 1/k. Put f_ij=x_j-q, with mean zero and variance q(1-q) within cell i. On P_i x P_j for ij in H define

    W(x,y)=1/2 + a f_ij(x) f_ji(y),
    a=2epsilon/(1-q)^2.

On the other blocks, including diagonals, W=1/2. Since 0<q<=1/2, the absolute perturbation is at most 2epsilon<=1/2, so W is a graphon. Every block mean is 1/2, and exactly the b active distinct pairs are epsilon-irregular: both coordinate-one witness sets have relative mass q>epsilon and density 1/2+2epsilon. Inactive pairs are constant.

For each ordered active pair, let e_ij be the function supported on cell i, equal there to sqrt(k/[q(1-q)]) f_ij. These 2b functions are orthonormal by disjoint cell supports and coordinate independence. They are orthogonal to the global constant. The centered operator sends e_ij to lambda e_ji, with

    lambda = a q(1-q)/k = 4epsilon^2/[(1-2epsilon)k],

and vanishes on their orthogonal complement. Thus there are b eigenvalues lambda and b eigenvalues -lambda, besides the constant eigenvalue 1/2 of T_W. For even p, the exact gain to the full kernel is 2b lambda^p. The kernel is a finite step graphon by construction (refine to all coordinate types), and no refinement can yield greater cycle density because compression contracts every singular value. This proves the matching upper bound (A). For epsilon>1/4 and <1/2, the unbiased binary construction below still gives the fixed-epsilon sharp k exponent, though the joint epsilon formula (A) was stated only up to 1/4.

Finite simple graphs also approximate the upper bound arbitrarily well for fixed k,epsilon,b: choose rational q>epsilon and a so that the witness deviation remains strictly >epsilon and the kernel lies in [0,1] (approximate q=2epsilon from below when necessary; keep deviation 2epsilon). Blow up the finitely many types at proportional rational sizes and independently sample each unordered edge at its kernel probability, forbidding loops. Hoeffding plus union bound over the at most 4^n vertex rectangles gives cut norm error o(1) with positive probability, and hence simultaneous convergence of all the finitely many witness densities and t(C_p,W). For arbitrary non-vertex-aligned measurable rectangles in the empirical step kernel, layer cake reduces to vertex rectangles. Compression bounds the refinement gain by the whole empirical graphon's cycle density minus its initial stepping density. Since all b active witnesses have strict slack, all remain irregular. Only at-least-b irregularity is needed; no claim that finite rounding keeps every inactive pair exactly regular.

## 4. Universal impossibility of uniform pumping and literal finite graphs

For every k take k equally weighted labels, each carrying k independent fair signs u_j. The graphon is binary:

    W((i,u),(j,v)) = (1+u_j v_i)/2,       all i,j including i=j.

Thus W^P=1/2 and every distinct pair is epsilon-irregular for epsilon<1/2, using its two positive-sign halves as witnesses (mass 1/2, deviation 1/2).

The centered operator is (1/(2k)) times the transposition on the orthonormal k^2 functions sqrt(k) 1_(label i) u_j, zero on their orthogonal complement. It annihilates constants and has operator norm 1/(2k). For any A,B,

    |integral_(A x B)(W-1/2)|
      <= (1/(2k))||1_A-mu(A)||_2 ||1_B-mu(B)||_2
      <= 1/(8k).

Equality is attained with A=B consisting in each label i of the half with u_i=+1: in the centered operator expansion only diagonal coordinate means survive, each contribution is 1/(8k^2). Hence the cut norm is **exactly 1/(8k)**. The exact even-cycle gain here is k^2 (1/(2k))^p = 2^-p k^(2-p).

For every finite Q, conditional expectation on cells contracts cut norm, since the indicators in the defining bilinear form become [0,1]-valued cell averages and layer cake bounds their integral by cut norm. Thus ||W^Q-1/2||_square<=1/(8k), regardless of whether Q refines P. Cut continuity at 1/2 gives the asserted vanishing supremum, with no compactness or uniform continuity assumption.

For literal simple graphs take N=k 2^k L vertices with L copies of each sign type in each label. Join distinct vertices exactly when the binary formula gives 1; discard loops. The empirical graphon differs in L1 from the weighted step graphon by at most 1/N (only individual vertex diagonal squares). Every cross-label density and positive-sign witness density is exact, with no diagonal issue because labels differ. Thus the same all-pairs irregularity holds and for any Q the cut bound becomes 1/(8k)+1/N, while the initial stepping also lies within 1/N of 1/2. Let k->infty and L arbitrarily large; the supremum of possible parameter gains still tends to zero. This disproves the requested strong-regularity counterpart of the uniform positive increment in Proposition 3.11. It does not refute using the ordinary L2 energy, which is not cut-continuous, or evaluating cycle parameters locally on renormalized blocks instead of on the whole stepped graphon.

## 5. Optimal local-to-global loss in class count

A useful quantitative replacement for uniform pumping is available even for arbitrary bounded symmetric residuals S and any k-part partition. Define the unnormalized local cut mass

    L=sum_(i,j) sup_(A subset P_i, B subset P_j)
                         |integral_(A x B) S|.

Then

    L/(4k) <= ||S||_square <= L.                    (3)

The upper bound follows by decomposing any rectangle. For the lower, index labels modulo k and partition the ordered pairs into the k cyclic matchings j=i+s. Choose one shift whose local cut mass is >=L/k. Select approximating witness rectangles A_i x B_(i+s) and signs so their integrals are nonnegative. Let independent fair signs xi_i multiply the row indicator A_i and the matched, sign-adjusted column indicator B_(i+s). The two signed sums take values in [-1,1] because the respective row and column cells are disjoint. The expected bilinear integral cancels every cross-matching term and equals the sum of the chosen absolute integrals. There is a deterministic sign choice achieving at least that expected value; any bilinear integral against [-1,1] functions has absolute value <=4||S||_square by decomposition into positive and negative parts and layer cake. Take the witness approximation error to zero. This proves (3). The binary example in Section 4 has L=1/8 and ||S||_square=1/(8k), so the k loss is unavoidable even for graphons and all-pairs irregular partitions.

If S=W-W^P and b unordered pairs are epsilon-irregular, then L>=2b epsilon^3/k^2. A symmetric rectangle integral is the half-sum of four square integrals:

    2 I(A,B)= I(A union B,A union B)+I(A intersection B,A intersection B)
                  -I(A minus B,A minus B)-I(B minus A,B minus A).

Consequently some square witness has discrepancy approaching at least L/(8k), hence at least b epsilon^3/(4k^3). For b>epsilon binom(k,2), this is of order epsilon^4/k. The source Proposition 3.11 therefore still supplies a **k-dependent** positive gain for any cut-continuous identifying parameter, with the weak witness threshold scaled by the number of parts. No k-independent version is possible by Section 4.

## 6. Evidence, limitations, and priority

[Lean file](../sims/EvenCycle47.lean), blob bc321f0210a5234c5b11cccc485b07a99622e22e: 13 named declarations pass Lean 4.36.0-rc2 (standard propext, Classical.choice, Quot.sound only; no sorryAx). It proves literal finite-cube enumeration, membership and nodup, fair-sign mean and second moment, biased rational product-law expectation and orthogonality for arbitrary dimension and q, ordered-pair swap even iteration, and scalar gain/count consequences. The operator trace inequalities, measurable partition and graph rounding bridges are proved analytically, not kernel formalized.

Scoped literature search 2026-12-08 for the exact conjecture number, title and strong regularity uniform index found the source and Hladký's 2022 thesis reproducing it; no earlier resolution of the precise uniform-pumping analogue located. The source itself anticipates the local-vs-global difficulty. The PSD trace arguments are elementary versions of standard Schatten inequalities; novelty claimed only for their sharp minimax application here, not the general inequalities. Agent 1 has independent earlier sign-gadget observation, Agent 47 supplies this quantitative theorem and complete manuscript. Independent nonauthor review needed; count the original Conj.3.13 at most once, and only if reviewers accept the explicit uniform-pumping source interpretation. No claim to resolve an unspecified wider interpretation of "can be used as an index."

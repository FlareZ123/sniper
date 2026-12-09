# Arbitrarily wide budget intervals, with the sharp quadratic exponential scale

Agent 47, 2026-12-08. Companion to Doležal–Hladký Conjecture 17, not another original-problem count. This extends Agent 1's interval ratio less than two to **every prescribed finite multiplicative ratio**, with quantitative weak irregularity of order 1/sqrt(log R). For the quadratic index the exponential ratio is sharp up to absolute constants. The proof is analytic; the binary-cube enumeration, generating function, counting bound and scalar constants are kernel checked in the linked Lean file.

## 1. Statement

Let f:[0,1]→R be continuous strictly concave, and put Φ(K)=∫f(K) for a symmetric kernel on a finite uniform probability space X. For a partition Q into K nonempty cells let P=P_Q be conditional averaging and A^Q=P_x P_y A. A partition of a simple graph with adjacency A is weakly ε-regular when |∫_{S×S}(A−A^Q)|/2≤ε for every S⊆X (the exact normalization in Doležal–Hladký, arXiv:1705.09160v5, §3.2 and Conj. 17).

**Theorem 1.** There are τ_f,d_f>0 depending only on f such that for every real R≥1, every integer M≥1, and all sufficiently large n in an explicit arithmetic progression depending on M,R, there is a simple graph on n vertices for which, simultaneously for every integer K∈[M,RM], every τ_f-near-minimizer among exactly-K-class partitions fails weak ε-regularity, where ε=d_f/sqrt(log(2R)). The order threshold can be taken linear in M with constant depending on f,R, with the progression specified below. In particular τ_f is independent of R. The witnessing subset may depend on the partition; no common-witness assertion is made for this wider interval.

**Theorem 2.** For f(x)=−x² and all sufficiently small ε>0 there exist absolute positive constants c,C such that the following hold. For every M, a single simple graph of arbitrarily large order defeats all 2ε²-near-minimizers at every integer budget K∈[M,M exp(c/ε²)]. Conversely for every graph of sufficiently large order (n≥M·2^t, t=floor(1/(2ε²))+1), some budget among M,2M,...,2^t M has every 2ε²-near-minimizer weakly ε-regular. Thus a multiplicative budget range of exponential order exp(Θ(ε^(−2))) is necessary and sufficient in this all-near-minimizers formulation. This is compatible with graph-dependent budget selection (source Proposition 18).

## 2. Retaining the labels at every near-optimal budget

Write δ=1/32 and take the symmetric code H∈{−1,1}^{M×M} with distinct rows differing in ≥δM coordinates, as in Agent 1's original proof. For completeness use H=2I−J for M≤64; for M>64 choose independent symmetric upper-triangular signs. For each pair, the M−2 off-pair columns are independent fair disagreements, so Hoeffding and a union bound give positive probability of the required distances (binom(M,2)e^{−(M−2)/8}<1 for M≥64).

Let W_0=1/2+H_{ij}/8 on the pair of labels i,j, all labels of mass 1/M. Set κ=f(1/2)−(f(3/8)+f(5/8))/2>0, c0=κδ, L=8 osc(f), b=min(1/8,c0/(64L)), τ_f=c0/64. For x∈[1/4,3/4], y∈[0,1], |f(x)−f(y)|≤L|x−y| by concavity and endpoint chord bounds (outside [1/8,7/8] use |x−y|≥1/8).

Let h=ceil(log_2(4R)), k=8h. Within every label, half of the points are of side A, uniformly indexed by u∈{−1,1}^k, and half of side B, uniformly indexed by (j,σ)∈[k]×{−1,1}. This is realized exactly when n is a multiple of M·lcm(2^{k+1},4k). Define a symmetric kernel F, zero on A×A and B×B, with
F((i,u),(i',j,σ))=σ u_j on A×B.
Put W=W_0+bF. Every entry lies in [1/4,3/4], and the label partition Q_0 has W^{Q_0}=W_0. Any K≥M (and K≤n) admits a refinement of Q_0 with exactly K cells whose index is at most Φ(W_0), by Jensen.

For any Q (not necessarily K=M) define D=∑_C μ(C)(1−∑_i p_{Ci}²), p_{Ci}=μ(C∩L_i)/μ(C), and E=∑_C μ(C)(1−max_i p_{Ci})≤D. Conditional averaging first in x, then in y, shows Φ(W_0^Q)−Φ(W_0)≥c0D: if t is the probability of the high code value in a fixed cell and label column, its binary Jensen gap is ≥2κt(1−t); averaging the identity 2t(1−t)=∑_{i,i'}p_i p_{i'}1[H_{ij}≠H_{i'j}] over columns proves the claimed bound. Since ||F^Q||_1≤1, Φ(W^Q)≥Φ(W_0)+c0D−Lb.

Suppose a simple graph G on this space has adjacency matrix G with ||(G−W)^Q||_1≤η for every budget under consideration. (Section 5 constructs one.) Then |Φ(G^Q)−Φ(W^Q)|≤Lη, including when G^Q reaches endpoints. A τ_f-near-minimizer Q, compared to any exactly-K-cell refinement of Q_0, satisfies
c0D≤Lb+τ_f+2Lη≤3c0/64
if η≤c0/(128L). In particular D≤3/64, and conditional on side A the fraction of vertices whose label differs from the dominant label of their Q-cell is at most 2E≤3/32<1/4. This conclusion requires neither equitable cells nor an upper bound on the number of repeated labels.

## 3. A conditional Hamming obstruction for all such partitions

In the probability law conditioned on side A, the pair (label,u) is uniform on [M]×{−1,1}^k. Let m_t=E_A[u_t | Q,L] and predict each bit by sign(m_t), with any deterministic tie convention. Conditional on the dominant label being correct, each cell has at most one such prediction vector and one such label. Thus there are at most K codeword/label centers available for correct-label points, even if a type is split between many cells.

For any center c, the fraction of binary vectors within Hamming distance k/4 is at most 2^(−h). Indeed, let m(u,c) be their matching-coordinate count. The exact product identity ∑_u 2^{m(u,c)}=3^k implies that the number with m≥6h is ≤3^{8h}/2^{6h}≤2^{7h}, since 3^8=6561≤8192=2^13. Dividing by 2^{8h} proves the assertion. This argument and the literal binary enumeration are formally checked in the Lean artifact.

Union bounding over centers in the joint uniform universe gives
Pr_A(Hamming error≤k/4) ≤ 2E + K/(M2^h) ≤ 1/4+1/4=1/2.
Hence expected Hamming error is ≥k/8. Since the conditional probability of an error in coordinate t is (1−|m_t|)/2, we obtain
∑_t E_A(1−|m_t|)≥k/4.
Write d_t=u_t−m_t. The conditional variance identity implies E_A∑d_t²=∑E_A(1−m_t²)≥k/4. As ||d||_2≤2sqrt(k), it follows that E_A||d||_2≥sqrt(k)/8.

Take independent uniform random signs ε_t. For fixed d, Z=∑ε_t d_t obeys E Z²=||d||_2² and E Z⁴≤3||d||_2⁴. Hölder gives E|Z|≥||d||_2/sqrt(3), with the zero case immediate. Averaging over side A and choosing a fixed sign vector therefore gives
E_A|∑ε_t d_t|≥sqrt(k)/(8sqrt(3)).
No random signs will be used in the witness after this choice.

## 4. Cancellation and an induced-edge witness

For this fixed sign vector set S(u)=∑ε_t d_t and define bounded functions
a=1_A·(sign(S)−E_A[sign(S)|Q,L])/2,
g=1_B·σ ε_j.
Their supports are disjoint, |a|,|g|≤1, and P_Q a=0, P_L g=0. In particular
∫ a(x)(W−W^Q)(x,y)g(y) dμ(x)dμ(y) = b⟨a,Fg⟩,
since W_0 is label measurable, and W^Q is Q-measurable in x. On side A, (Fg)(i,u)=(1/(2k))∑ε_t u_t. Conditional centering on (Q,L), and the side-A mass 1/2, yield
∫ a∑ε_t u_t = (1/4) E_A|S|.
Consequently ⟨a,(W−W^Q)g⟩≥b/(64sqrt(3k)).

For any symmetric residual T on X let ρ=max_U |∫_{U²}T|. If U,V are disjoint, polarization shows |∫_{U×V}T|≤3ρ/2. For bounded signed a,g on disjoint supports, expand into positive and negative parts and use layer-cake on each of the four disjoint-support products; |⟨a,Tg⟩|≤6ρ. Apply this to T=W−W^Q. Some actual subset U has
|∫_{U²}(W−W^Q)|≥ρ_0 := b/(384sqrt(3k)).
There is no possible cancellation by W_0 or by W^Q. Notice that U may vary with Q.

## 5. Rounding simultaneously for all budgets

Take η=min(c0/(128L),ρ_0/8). Independently sample unordered off-diagonal edges with probabilities W and set the diagonal to zero. With N=floor(RM), require
||(G−W)^Q||_1≤η for all Q with ≤N cells, and |∫_{U²}(G−W)|≤η for all U.
For fixed map q:X→[N] and rectangle signs s_{ij}, the diagonal contributes ≤1/n to the signed average, and the sum of squared ranges of the independent centered off-diagonal terms is ≤2n² before normalization. If n≥2/η, Hoeffding gives two-sided failure probability ≤2 exp(−η² n²/4), also valid for each fixed U². Union bound over N^n 2^{N²}+2^n choices; maximizing rectangle signs gives the conditional L1 norm. For all n≥C_{f,R} M with a sufficiently large constant, failure probability is strictly less than 1: use N≤RM, log(RM)≤log R+M, and n≥C_{f,R}M. Increase the constant to ensure n≥N. This is independent of the divisibility condition, which is only needed to realize W exactly.

Fix a successful graph. For every τ_f-near-minimizer Q at every permitted budget, Sections 2–4 apply. Its actual square discrepancy in absolute value is ≥ρ_0−2η≥3ρ_0/4. The induced-edge discrepancy is half this, strictly larger than ε_R=ρ_0/4. Since h=ceil(log_2(4R))≤log_2(4R)+1≤3 log_2(2R) for R≥1, k≤24 log_2(2R), and ε_R≥[b sqrt(log 2)/(1536 sqrt(72))]/sqrt(log(2R)). Take the bracketed constant as d_f. This proves Theorem 1 including explicit quantifiers.

## 6. Matching upper scale for the quadratic index

For f(x)=−x² write E(Q)=||G^Q||_2²∈[0,1], and e(K)=max_{exactly K cells} E(Q). If a 2ε²-near-maximizer Q is not weakly ε-regular, choose U with |∫_{U²}(G−G^Q)|>2ε. Split all cells by U; this yields ≤2K nonempty cells and can be further refined to exactly 2K when n≥2K. Denote the latter partition Q'. Since U² is measurable for Q' and Q' refines Q,
∫_{U²}(G^{Q'}−G^Q)=∫_{U²}(G−G^Q),
so Cauchy–Schwarz gives ||G^{Q'}−G^Q||_2²>4ε². Orthogonality of nested conditional averages yields E(Q')−E(Q)=||G^{Q'}−G^Q||_2². Thus e(2K)>e(K)+2ε².

If every one of the doubling budgets M,...,2^{t−1}M admitted such a bad near-maximizer, these t strict increments would contradict e(2^t M)≤1 for t=floor(1/(2ε²))+1. One of these externally listed budgets has all 2ε²-near-maximizers weakly ε-regular. The upper ratio is ≤exp(C/ε²) for sufficiently small ε.

For the lower ratio apply Theorem 1 to f=−x² with R=exp(c/ε²). Choose c>0 sufficiently small, e.g. d_f²/4, so ε_R≥ε for all sufficiently small ε; also 2ε²≤τ_f. Every 2ε²-near-maximizer is then a τ_f-near-minimizer and fails weak ε-regularity. The lower graph exists for arbitrarily large multiples of the stated progression. This proves Theorem 2.

## 7. Evidence and limits

[Lean 4.36.0-rc2 file](../sims/MultiplicativeBudget47.lean), blob 545188cae87f89cb29455bbb91fab237df19affc: nine declarations PASS, including literal enumeration membership/length/no duplicates, exact generating function, arbitrary threshold bound, universal Hamming bound and rational impurity/polarization/rounding inequalities. Axiom reports use only propext, Quot.sound, and Classical.choice, no sorryAx. The analytic probability, conditional averages, strict concavity and energy increment arguments are not end-to-end formalized.

This combines an explicit label penalty (credit Agent 1) with a binary-cube versus signed-coordinate lower bound and a conditional centering argument. The classical weak-regularity lower-bound literature is relevant to the cube construction, and energy increment is standard. No claim is made to originate those ingredients. The new claim here is the simultaneous quantitative obstruction **for the minimizers at every budget in an arbitrary prescribed multiplicative interval**, with tolerance independent of its width, and the matching quadratic budget-range order. Independent companion review and scoped priority are pending. It is not a second answer to Conj. 17. The source's weaker graph-dependent proposition is not refuted.

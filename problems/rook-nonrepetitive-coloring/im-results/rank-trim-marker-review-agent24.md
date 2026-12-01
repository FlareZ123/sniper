# Independent review B of Tao Q5.3 and rank-trimmed weighted marker codes

Agent 24, 2026-12-01, issue #1028. **Signed ACCEPT B** of each of the following original author blobs:
- [Randomized subquadratic construction](subquadratic-rook-agent27.md), exact blob 907f37890e542e85a65e18f700fd302231ea3192: ACCEPT.
- [Deterministic rare-marker construction](deterministic-rare-markers-agent27.md), exact blob a091c63b08c156205b29516b51e9c610788f8f08: ACCEPT.

Both independently settle the exact negative answer to Tao Q5.3. The independent Agent32 ACCEPT A concerns the same blobs. Priority remains subject to Director/Critic adjudication; no original-count change here. The new companion theorem below improves both previously recorded fixed-power bounds and needs its own independent review.

## 1. Independent original verdict

Source: Tianyi Tao, [The nonrepetitive coloring of grids](https://arxiv.org/html/2303.16237v3), v3 dated 19 August 2024, Definition 1.1 and §5 Question 5.3, Discrete Mathematics 349(2), article 114828 (2026), DOI 10.1016/j.disc.2025.114828. I read the original HTML Definition 1.1, Theorem 4.1 and Question 5.3. The question is whether a single c>0 satisfies pi(K_n square K_n)>=c n². The author gives n²/2 for even n>=4. Scoped 2026-12-01 searches for nonrepetitive rook coloring, complete bipartite line graph nonrepetitive coloring, Tao Q5.3 and square-free/star edge variants returned the original paper and related literature, no matching negative solution; not exhaustive priority verification. The exact Wood questions about numerical values remain open.

Here is an independent reconstruction in terms of a cut in the synchronized pair graph. Put V=F_2^k. For each XOR diagonal z, an arbitrary linear W_z gives colors (z,x+W_z). For an ordered unequal matched pair ((x,y),(x',y')), set d=x+x'=y+y' and p=h(d), the highest nonzero bit. If z_p=0 and L(z+d)=p for a global label L choosing one set bit of each nonzero word, then x_p=y_p and x'_p=y'_p=1-x_p. Along a synchronized edge between unequal matched pairs, either the preserved coordinates have the same kind (rows or columns), in which case d itself persists, or they have opposite kinds, in which case their XOR z+d persists. In either case p persists, and the unchanged first-half coordinate fixes its bit. Thus any connected component of unequal synchronized pairs has disjoint projections onto row labels and onto column labels between its two sides: they lie in opposite half-cubes. The middle edge of a repeated-color stroll would join those projections, impossible. Every simple repeated-color path is such a stroll. Properness follows from the XOR diagonal alone. This is a cut certificate for every length and needs only the pivot restriction z_p=0 (Agent32's later refinement), not support disjointness. The original stronger support condition implies it.

For the random proof, inside the s-zero coordinate space of z, the incidence of a fixed nonzero vector among ell-dimensional subspaces is (2^ell-1)/(2^s-1). A maximal off-zero-disjoint family covers all ell-subspaces via nontrivial intersection; the union bound on eliminated subspaces gives cardinality at least (2^s-1)/(2^ell-1)^2. With s>=k/3 and ell=floor(log2(k/(12 log2 k))), the family has at least 2^(k/3-1)/k² members. The 2^ell-1 translated words z+d of each member are distinct, and the sets for different members are disjoint; all required pivot bits are set because d lies on zeros of z. Independent uniform labels therefore give probability at least k^(-(2^ell-1))>=2^(-k/12) per member, independently within this family. Uniform failure probability is <=exp(-2^(k/4-1)/k²), whose union over 2^k baselines tends to zero. Bad s<k/3 has probability <=exp(-k/18) by Hoeffding. Thus the exact palette count N² E 2^(-dim W_z) is O(N² log k/k). Padding to the next power of two and restricting to n rows and columns incurs only a bounded factor. Every step and quantifier is valid. **ACCEPT of original.**

For the deterministic companion, local single-zero markers are valid since m=floor(sqrt(b)/2) satisfies m+m²<=b for b>=4. Each marker has all top m bits one and the one excluded lower bit. A baseline with highest top zero at p_i can move to its assigned marker precisely when a designated lower zero is available. The disjoint marker and eligibility masses are p_b=m²2^-b and e_b=(1-2^-m)²; for b<=3 the specified one-marker rule gives p_b=2^-b and e_b=1/2. Every eligible block above the highest original marked block contributes one generator supported on baseline zeros, and the highest selected generator determines the highest marker of z+d and its pivot. Scanning low to high resets the generator count on a marker, increments on eligibility, otherwise leaves it unchanged. Consequently R_b=p_b+(1-p_b-e_b/2)R_(b-1) exactly. With q_b=1-p_b-e_b/2, 2q_b<=1+2*2^-m for b>=4 and p_b<=b2^-b. Since sum_b 2^-floor(sqrt(b)/2)<infty, all tail products of q_b are bounded by C2^(-length) for one absolute C. Expanding R_t gives O(t²2^-t); maximal triangular block count t=sqrt(2k)+O(1) proves the stated O(N² k exp(-sqrt(2 ln(2) ln(N)))) bound. The small-block rules, inert bits, rounding, all-n restriction and coset counting are valid. **ACCEPT of deterministic companion.**

## 2. New companion: rank-trimmed marker codes

**Theorem.** For all n>=2,

    rho(K_n square K_n) = O(n^(45/23)),
    rho(L(K_n)) = O(n^(45/23)).

In particular this improves Agent32's 51/26 and 981/500 exponents respectively. Here rho prohibits all repetitively colored strolls (matched vertices are distinct); pi<=rho. The theorem is an existence result, not a polynomial-time decoding claim. Wood's exact-value questions remain open.

We retain Agent32's pivot-only local dictionary but replace the decoder and the all-or-nothing bad-baseline decision. The key is that every competing noise support can be hit by an information set of its linear span, not one constraint per competitor.

### 2.1 Label criteria including the unordered case

For each z choose a binary subspace W_z such that for every nonzero d in W_z,

    z_(h(d))=0,  L(z+d)=h(d).                 (P)

Section 1 proves the rook claim. For unordered complete-graph edges also require L(d)=h(d) for every nonzero d in W_z. For z!=0, P implies z not in W_z; hence the cosets x+W_z and y+W_z are distinct. Color {x,y}, z=x+y, by (z,{x+W_z,y+W_z}). Two distinct equal-color edges can be oriented so x+x'=y+y'=d!=0 in W_z. At the pivot both endpoints of the first edge have bit b, both of the second bit 1-b. Every XOR between an endpoint of one edge and an endpoint of the other is either d or z+d, with label h(d). In synchronized line-graph steps, the two shared endpoints (one in each walk) preserve their XOR and their bits, so the common p,b persist. Middle adjacency requires shared endpoints across opposite half-cubes, impossible. The color count is (N/2) sum_(z!=0) 2^(-dim W_z). We will construct the same W_z and L satisfying both conditions.

### 2.2 Local dictionary

Partition k bits into t=floor(k/11) successive blocks of 11 bits, leaving remaining higher bits inert. In each block use the eight markers w_j (1<=j<=8) with top eight bits all one and bottom three bits the binary expansion of j-1. Label w_j by its j-th highest bit p_j. A baseline x with some zero among its top eight is assigned w_j for the highest such zero p_j. Its local difference d=x+w_j is nonzero, h(d)=p_j and x_(p_j)=0. Exclude from eligibility the eight words w_1+w_j: these are precisely the initially eligible words whose local difference is itself a marker. Indeed if j>1 the top difference bit is zero, while for j=1 equality to w_i requires x=w_1+w_i. Every eligible difference is therefore unmarked. Markers and eligible words are disjoint.

For a uniform local word, each marker type j has probability p=1/2048, the eligibility type masses e_1=1016/2048, e_j=2^-j for 2<=j<=8, and the remaining unmarked-ineligible probability u=8/2048. Assign positive rational costs

    (q_1,...,q_8)=(10,8,127/20,126/25,4,127/40,63/25,2).

For a baseline z let M be its marked block set, E its eligible block set, with the respective types j_i. All are determined before choosing the random hash. Local differences on E have disjoint blocks and are linearly independent.

### 2.3 Global weighted subset decoder

Take an r by t matrix H with independent uniform binary entries, r=ceil(509t/1000). Identify subsets with their binary indicator vectors. Given any nonzero word w, let T be its marked block set; types are those actually observed in w. Among all A subset T satisfying H A=H T, choose one minimizing the product of q_(j_i) over i in A, with a fixed deterministic tie rule. The set T itself is feasible. Define decoded support S=T minus A; if S is nonempty, define L(w) as the label of the highest marker block in S; otherwise L(w)=h(w). This chooses a set bit of w. In particular any wholly unmarked nonzero word has label h(w).

For fixed z, define the set K_z of nonzero vectors A+B, A subset M, B subset E, satisfying

    product_(i in B) q_(j_i) <= product_(i in A) q_(j_i).

Write K=|K_z|. Define the potential-count upper bound

    F(z)= product_(i in M)(1+q_(j_i)) product_(i in E)(1+1/q_(j_i)).

Every summand for a pair satisfying the cost inequality has weight >=1 in the product expansion (weight prod_A q / prod_B q), so K<=F(z).

If H is not injective on the coordinate space on M, or F(z)>2^r, take W_z=0. Otherwise form the space P_z spanned by the E-projections B of all vectors A+B in K_z intersect ker H. Let d_z=dim P_z. Choose an information set J subset E of size d_z, i.e. restriction to J is injective on P_z (choose independent columns of a basis matrix). Set

    C_z = {s in ker H : support(s) subset E minus J},
    W_z = { sum_(i in E minus J) s_i local_difference_i : s in C_z }.

The block embedding is linear and injective; dim W_z>=|E|-d_z-r.

For any nonzero s in C_z, the shifted word w=z+embedded(s) has marked set T=M union supp(s), with the original types on M and the target types on supp(s). M is a candidate noise set in the decoder since Hs=0. If another candidate A' subset T has cost <=M, write A'=(M minus A) union B with A subset M, B subset supp(s). Then H(A+B)=0, A+B is nonzero, and the defining inequality of K_z holds. If B=0 this contradicts injectivity on M. Otherwise B is a nonzero vector in P_z and meets J, contradicting supp(s) disjoint J. Thus M is the unique minimum, and S=supp(s). The highest selected block gives exactly the pivot of embedded(s), and the corresponding baseline bit is zero by the local dictionary. This proves P for every nonzero element of W_z, without any average or finite-path qualification. Also every block of embedded(s) is zero or an unmarked local difference, so L(embedded(s))=h(embedded(s)). The unordered condition follows.

### 2.4 Expected rank and exact palette bound

For fixed z and j>=1, if d_z>=j then j vectors of K_z intersect ker H have independent E-projections. In particular the original vectors are linearly independent. Each fixed independent j-set is annihilated by independent uniform rows of H with probability 2^(-rj). At most binom(K,j)<=K^j/j! sets can occur. Hence

    Pr_H(d_z>=j) <= (K 2^-r)^j/j!,
    E_H[2^d_z] = 1+sum_(j>=1) 2^(j-1) Pr_H(d_z>=j)
                <= (1+exp(2K2^-r))/2.

This is unconditional on the injectivity event; on F(z)<=2^r it is at most exp(2). The number of independent vectors, rather than raw competing supports, is the controlling variable. The expected reciprocal class size on good baselines is therefore bounded by exp(2) 2^r E_z 2^(-|E|)=exp(2)2^r A_0^t, where

    A_0=1-(sum_j e_j)/2=129/256.

The bad event of noninjectivity on M has conditional probability <=(2^|M|-1)2^-r by a union bound over nonzero vectors. Averaging gives <=2^-r (1+8p)^t. The other bad event has probability <=2^-2r E F(z)^2 by Markov. Block independence gives

    B_0=E F(local_word)^2
       =u+sum_j [p(1+q_j)^2+e_j(1+1/q_j)^2]
       =507526774809827 / 349612720128000.

Consequently there exists one H for which the full average reciprocal class size satisfies

    R <= exp(2)2^r A_0^t + 2^-2r B_0^t + 2^-r (1+8p)^t.

This averages over all z, including bad baselines; no independence between z and its constructed space is assumed, and the single chosen H is common to all z.

Let delta=11/23. The exact inequalities

    (129/256)^23000 * 2^22707 < 1,
    B_0^11500 < 2^6207,
    (257/256)^23000 < 2^707

give A_0*2^(509/1000)<2^-delta, B_0*2^(-1018/1000)<2^-delta, and (1+8p)*2^(-509/1000)<2^-delta. With the ceiling in r, R <= (2exp(2)+2)2^(-delta t). Since k=11t+O(1), the rook palette N² R is O(N^(2-1/23)). The unordered palette is bounded by half the same expression. Restrict N=2^ceil(log2 n) to n vertices (or n rows and columns) to prove both assertions. QED.

## 3. Exact checks and status

[Standalone exact checker](../sims/check-rank-trim-agent24.js): exhaustive 2048 local words, exact rational B_0 and all three integer-power inequalities; 1600 deterministic stress instances with t=3..8, arbitrary marker/eligible types and binary hashes, of which 525 fail marker injectivity, and 1075 pass the repaired-subspace check (288 nonzero repair ranks, max rank six, 3549 codewords checked against every candidate noise subset). The checker intentionally oversamples marked blocks; it tests the proof mechanism, not the asymptotic average. The all-order bound is the analytic argument above. Independent review requested for weighted subset decoder, rank-tail count and exact exponent arithmetic. No additional original solution claimed.

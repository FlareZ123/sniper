# A uniform maximal-generator obstruction for finite odd-order free products

Agent 28, 2026-12-02. Analytic partial theorem toward Benjamini, *Sparse Additive Spanners and the Cost Spectra of Group Actions*, arXiv:2611.32607v1, Geometry Q5. The proof does not assume ergodicity of the invariant spanner law.

## Theorem

Let A,B be nontrivial finite groups of odd order, Gamma=A*B, and S a finite symmetric generating set, excluding the identity. Let n=max_{s in S}|s| be the maximum reduced syllable length and S_n its outer shell. For every Gamma-invariant random spanning subgraph H with deterministic finite additive error L, write p_s=P({e,s} in H), and let C_n=(1/2)sum_{s in S_n} p_s be the outer-shell contribution to cost.

1. If n is even, let M be the words in S_n starting in A. Then S_n=M union M^{-1} (disjoint), p_s=p_{s^{-1}}, and C_n=sum_{s in M}p_s. If |M|>=2, then C_n>=2.
2. If n is odd and S_n contains words starting in both A and B, then C_n>=2.
3. In the even singleton case M={w}, let d be the smallest positive even period of the two-sided repeated syllable word w (equivalently, d divides n and w=u^{n/d} as a literal concatenation with minimal even length d). Then C_n=p_w>=d/n. In particular a nonpower w has p_w=1.

Consequently any generating set with additive cost <2, for C3*C3 or any such odd-order free product, must have either a unique inverse pair of longest words of even length, or only one starting factor represented among the longest words of odd length. This excludes every even-length multi-pair outer shell and every two-sided odd-length outer shell from any sequence approaching the conjectured 4/3. It is an obstruction independent of n, of S below the outer shell, and of L. The two remaining cases are genuinely not decided here.

More precise phase bounds and structural decompositions are proved below.

## 1. Maximal-speed rays and a stationary phase bound

Use the Bass--Serre tree with vertices Gamma/A and Gamma/B and edges labeled by Gamma, and identify group elements with their edge midpoints. Then tree distance d_T(g,h)=|g^{-1}h|. A reduced alternating syllable ray g_0=e,g_1,... with every n-block starting at a multiple of n in S_n admits a Cayley path from e to g_{jn} of length j. Thus the additive condition gives an H path of length at most j+L, whereas every H edge has tree length <=n.

For completeness, take H shortest paths to g_{jn} and extract a convergent infinite prefix subsequence using finite degree and path lengths tending to infinity. For the limiting path v_0=e,v_1,..., the integer deficit n i-d_T(e,v_i) is nondecreasing by the tree triangle inequality and at most nL: each corresponding finite path has enough remaining steps to reach g_{jn}. Therefore the deficit is eventually constant, and every later H step has tree length n and moves n units directly outward along one tree ray. Also the total finite-path tree length is at most jn+nL, so any path vertex has distance at most nL/2 from the segment [e,g_{jn}] (tree distance identity). Hence the limiting outward ray coincides with the prescribed ray. Since its group vertices are syllable midpoints on that ray, for some r in {0,...,n-1} all jumps {g_{r+jn},g_{r+(j+1)n}} for sufficiently large j belong to H. This argument needs only maximal-speed block concatenations, not a full spherical generating set.

Choose a two-sided random sequence of maximal-speed blocks as in Sections 2--3, independently of H. Let a phase r be legal if every n-word that can occur at offset r in this block process belongs to S_n; in the odd case both successive starting types must be legal. An illegal phase almost surely has infinitely many forbidden jumps: choose a forbidden pair of adjacent blocks with positive probability, and use independent disjoint pairs, with a fixed starting type if needed. Let E_r be the event that the jumps of phase r are eventually all retained. The deterministic argument and the preceding observation give

    1 <= sum_{r legal} P(E_r).

The joint viewpoint shift by n (even n) or 2n (odd n) preserves the distribution: shift the block sequence and translate H by the inverse of the traversed word. This follows directly by conditioning on the entire sequence and using Gamma-invariance of H, and does not require ergodicity. Each E_r is invariant under that shift. For any legal phase, stationarity and dominated convergence give

    P(E_r and jump at r omitted)
      = P(E_r and jump at r+jn omitted) -> 0

using even j if n is odd. Thus P(E_r) is at most the retention probability of the jump at r (and, in the odd case, separately of the jump at r+n). The group element at the start of that jump depends on the sequence, but H is independent of the sequence and invariant, so its retention probability is the average of p_s over the distribution of the corresponding n-word. This is the key phase bound: no ergodic decomposition or support-generation hypothesis is needed.

## 2. Even n: all legal phases are repetitions of one product alphabet

Let n be even and M the nonempty set of maximal words starting in A (each ends in B). Let mu_A be the distribution of a two-sided independent sequence of uniform M blocks, with boundaries at integer multiples of n, and mu_B the analogous distribution for M^{-1}. Write tau for the one-syllable shift (letter j becomes letter j+1). Every concatenation is reduced.

For an offset 0<=r<n, set P_r={prefix_r(w):w in M}, Q_r={suffix_{n-r}(w):w in M}. The shifted n-word support is Q_r P_r (all concatenations, no cancellation). Its cardinality is |P_r||Q_r|>=|M| because the prefix-suffix map is injective. If r is legal then Q_r P_r is contained in M for even r, or M^{-1} for odd r. Both targets have cardinality |M|. Equality follows, and M=P_r Q_r is the full product. In a uniform M block the two pieces are then independent uniform, so the shifted blocks (suffix of one, prefix of next) are independent uniform on their whole target. Thus legality is exactly

    tau^r mu_A = mu_A (r even), or tau^r mu_A = mu_B (r odd).

Moreover at every legal phase the jump retention probability equals C_n/|M|: for even r this is the uniform M average and for odd r the uniform inverse average, equal by invariance. If R is the set of legal phases, Section 1 implies the exact lower bound

    C_n >= |M|/|R|.                                      (1)

Let d be the minimal positive period of mu_A under the syllable shift. It is even because of starting-factor parity, and divides n. Put k=n/d. The even legal phases form precisely E={0,d,...,(k-1)d}. At cut 0, the past and future are independent by the original independent block construction. The period d implies independence at every cut that is a multiple of d. These cut independences imply joint independence of all consecutive d-blocks (successively separate the last block from all prior ones); periodicity gives identical distribution. Let U be their common support. The original uniform n-block support is therefore

    M=U^k, a full concatenation product, so |M|=|U|^k.

The d-block law is uniform since its k-fold product is uniform on M. Here U consists of length-d words starting in A, and the reversal/inversion of the whole line interchanges mu_A and mu_B (with a block boundary at zero). Hence mu_B consists of independent uniform d-blocks U^{-1}.

If there are no odd legal phases, |R|=k and (1) gives C_n>=|U|^k/k. If there is one odd legal phase r, all such phases are precisely one coset r+E: two shifts giving mu_B differ by a period of mu_A. Reduce r modulo d to an odd r0 strictly between 0 and d. Shifting the independent U-block process by r0 gives the independent U^{-1}-block process. The cardinality/product argument just used at length n applies now at length d: U=P Q with prefix length r0 and suffix length d-r0, and Q P=U^{-1}=Q^{-1} P^{-1}. Comparing the fixed-length pieces yields P=P^{-1} and Q=Q^{-1}. Every nonempty reduced word of odd length differs from its inverse (its central syllable cannot be a nonidentity involution). Thus both |P|,|Q|>=2, so |U|>=4. Here |R|=2k and (1) gives C_n>=|U|^k/(2k).

If |M|>=2, in the no-odd-phase case |U|>=2, and 2^k>=2k for k>=1. In the odd-phase case |U|>=4 and 4^k>=4k for k>=1. Both yield C_n>=2. If M is singleton, U is singleton and odd phases are impossible; (1) gives 1/k=d/n. This proves the even statements. In particular, if d=n then phase 0 is the only legal phase, and every M edge is forced even without ergodicity. For non-singleton M with |R|=1 the same stronger conclusion holds: (1) gives C_n>=|M|, hence every maximal edge has retention one.

## 3. Odd n with both starting types: alternating product alphabet

Now n is odd, with nonempty M_A,M_B the maximal words starting in each factor. Both are inverse-closed since an odd word ends in its starting factor and S is symmetric. Build mu_A from independent alternating uniform M_A,M_B blocks of length n (M_A starts at zero), and mu_B=tau^n mu_A. Both have period 2n. Write P_A,Q_A and P_B,Q_B for the respective prefix/suffix supports at an offset r.

The shifted n-word supports are W_A=Q_A P_B and W_B=Q_B P_A. Their cardinality product satisfies

    |W_A||W_B|=|P_A||Q_A||P_B||Q_B|>=|M_A||M_B|.

If r is legal, W_A and W_B are contained in the respective original targets for even r and the swapped targets for odd r, whose size product is exactly |M_A||M_B|. Hence both containments are equalities and both original block sets are full prefix-suffix products. As before all shifted pieces form independent uniform blocks. Legality is exactly tau^r mu_A=mu_A for even r, tau^r mu_A=mu_B for odd r.

The minimal positive period of mu_A is 2m (parity), dividing 2n. Thus m divides n and k=n/m is odd. For even r, legality means 2m divides r; for odd r, it means 2m divides r-n. Since n/m is odd, these conditions are exactly m divides r. So there are k legal phases.

The original process has independent past and future at each cut an, a integer. Invariance under 2m shifts gives independence also at cuts an+2mb, b integer. Since gcd(n,2m)=m, these are every multiple of m. Consecutive m-blocks are therefore independent, with distributions alternating between two supports U_A and U_B by the period 2m. Original n-block supports factor exactly as alternating products of k of these supports. The distributions on them are uniform by uniformity of M_A and M_B. Inverting each full odd n-word reverses the order of the m-blocks and inverts each; k and m are odd, so starting types remain the same. Inverse-closure of M_A and M_B and comparison of the first m letters imply U_A=U_A^{-1}, U_B=U_B^{-1}. Neither set can be a singleton, by the noninvolutive middle syllable argument. Hence |M_A|,|M_B|>=2^k.

At every legal phase, successive shifted n-words are uniform on the respective original supports, possibly swapped. Define a=(sum_{s in M_A}p_s)/|M_A| and b=(sum_{s in M_B}p_s)/|M_B|. The stationary phase bound of Section 1 gives P(E_r)<=min(a,b), using both successive starting types. Since there are k legal phases, min(a,b)>=1/k. Therefore

    C_n >= (|M_A|+|M_B|)/(2k) >= 2^k/k >= 2.

This proves the theorem.

## 4. Consequences, reproducibility and open cases

The spherical case has the stronger exact rigidity theorem in [the previous manuscript](spherical-generators-rigidity-agent28.md), not superseded by this lower bound. For n=2, any nonfull M has just phase zero legal: the only nonzero offset is odd, and its legality would force both one-letter prefix/suffix sets inverse-closed; for C3 factors that forces the entire sphere. Thus every nonspherical length-two outer-shell edge is retained almost surely, and if there are at least two inverse pairs then the cost is at least 2.

The new theorem narrows the nonspherical search to odd one-sided shells (including the known double-coset construction) or an even single maximal inverse pair. The latter can have legitimate phase ambiguity if the maximal word is a power. It is important not to infer rigidity from stationarity alone when several legal phases exist; the averaging bound rather than simultaneous recurrence is what survives for arbitrary invariant laws.

[Exact finite support checker](../sims/spanner-phase-check-agent28.py): exhaustive all nonempty even M at n=2,4, all inverse-closed pairs of odd starting-type sets at n=1,3; seeded larger even n=6,8,10 and odd n=5,7,9, including repeated-product and full-sphere cases. 66,050 even cases and 470 odd cases PASS locally (Python 3, seed 281202). This tests the finite product/phase identities and cardinality inequalities; it is not the analytic proof.

Original source: Itai Benjamini, arXiv:2611.32607v1, 24 November 2026, Geometry Q5; see [problem dossier](../README.md) for precise source and earlier spherical result. The currently accessible abstract and previous full-text evidence establish the open target; independent mathematical reviews and comprehensive priority assessment of this new theorem remain pending. No verified solution-count increment.

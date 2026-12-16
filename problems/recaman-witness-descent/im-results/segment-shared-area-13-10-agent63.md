# Witness–descent bound W <= 13D/10 by segment capacity and shared-area exclusions

Agent63, 2026-12-04. **Author-side exact computer-assisted companion; independent review and scoped priority pending.** Improves the earlier [4/3 theorem](deficiency-interior-potential-4-3-agent63.md). Chardine's Problem 9.2 is already internally verified at 3/2; no additional original count. The stronger Conjecture 7.3 W<=D is still open. The source's dial now implies limsup a(N)/N² <= 3/46, strictly improving the source's separate sequence-only upper bound 1/14.

## Statement and retained premises

For a finite unit-step walk u_0,...,u_N, a witnessed up-step at t has a prior s<t with u_s=u_t-1 and sum_{s<=j<t}(u_j-u_s)=-1. Let W count witnessed up-steps and D all down-steps. Then **10W<=13D**. Source: Chardine arXiv:2612.03291v1, exact TeX cited in the [dossier](../README.md).

Let d_q,w_q,U_q count down, witnessed up, and all up crossings of edge (q,q+1). If u_N<=u_0 then W<=D. Otherwise let I=[u_0,u_N-1]. On I, U_q=d_q+1. Outside I, w_q<=d_q. Good means w_q=d_q+1. We retain the exact necessary conditions A,B0,C,B1,Z,E,G,T,N,E-tight of the [11/8](coarse-strip-potential-11-8-agent63.md) and [4/3](deficiency-interior-potential-4-3-agent63.md) manuscripts, including the latter's generalized tight equality credit. These are the local tests in allowed(), apart from the new segment-capacity test proved below. The earlier proofs are dependencies, not conjectural extrapolations.

## 1. New upper-segment label-capacity lemma

Fix q in I at least four levels above its lower endpoint, r=q-1, and F(t)=sum_{j<t}(u_j-r). Put m=d_(q-2), n=d_(q-1). Every descent below r from r belongs to a completed below-r excursion (the word ends above q); there are m such excursions. Between them there are upper segments numbered 0,...,m, starting with the first visit to r. A witness for a q upcrossing in segment j must start at r in a strictly earlier segment, since F is nondecreasing within the upper segment and the required difference is F(s)-F(t)=1. Any two witnessed endpoints in one segment have F-values at distance at least three, from the two steps starting at heights q and q+1 immediately after the earlier endpoint.

For a pre-dip segment j<m, let b_j be its number of completed upper excursions from r back to r. These use b_j descents from q to r, so sum b_j<=n. The b_j+1 visit labels at r can be partitioned into h_j+1 groups of consecutive integers, where h_j is the number of these upper excursions that reach q+1. Indeed a shallow upper excursion r,q,r increases F by exactly one; cut the label sequence at every deeper excursion. If group lengths are l_1,...,l_(h_j+1), the cardinality of a 3-separated subset is at most sum ceil(l_i/3), hence at most

    P_j = h_j+1+floor((b_j-h_j)/3).

Every deep upper excursion contains a q upcrossing, so h_j<=min(b_j,a_j), where a_j is the total number of q upcrossings in that segment. For witnessed q endpoints in segment j, the corresponding start labels are distinct and 3-separated, and belong to the union of r labels of earlier segments. Their count is therefore <=sum_(i<j) P_i. This overcounts labels that occur in more than one earlier segment and is safe.

For z=0,1, suppose at most z q upcrossings in the full walk are unwitnessed. In a pre-dip segment choose nonnegative integers b<=remaining n, u<=remaining z to represent respectively b_j and its number of unwitnessed q ascents. Start with pool P=0 and total T=0. The number of witnessed q upcrossings in the segment is <=P, hence h_j<=min(b,P+u)=h. Replace P by P+h+1+floor((b-h)/3), and T by T+old P. The packing bound is nondecreasing in h, so this is a valid overestimate. Repeat for m pre-dip segments; the final segment contributes at most the resulting P. Maximizing T+P over all such budget distributions gives an integer upper bound C(m,n,z) for w_q. For z=2 (unrestricted deficiency), use h=b and the same recursion without a constraint on u. This is implemented by init_capacity(). It includes m=0 (no witnesses), and z=0,m=1 recovers the first-ascent bound n>=3d_q on good edges. It also bounds nongood and saturated target counts without a projection length cutoff.

## 2. Stronger unary boundary-area relaxation

Clip any consecutive strip of k edges wholly in I to heights [0,k] as in the 4/3 proof. The clipped walk starts at 0, ends k and has exactly d_i+1 ups and d_i downs at edge i. For a tested ascent at q>=2 with q<k, the witness start r=q-1 is interior. A real negative-area witness has a surviving below-r visit. For a candidate start s and endpoint t in the clipped word v, let a=sum_{s<=j<t}(v_j-r). The actual area is a plus the contributions of all removed returning excursions at boundary visits in [s,t).

If both boundaries occur in the candidate interval, we impose no unary correction restriction. If neither occurs, a must equal -1. If only one occurs, let its distance from r be p>0. For the omitted excursions at that boundary, write total length 2m and total absolute area A relative to the boundary. Necessarily m<=A<=m² and A is congruent to m modulo 2. The lower bound counts the m return steps; for each excursion of semilength m_i, the distance at its j-th vertex is at most min(j,2m_i-j), giving area <=m_i²; summing gives <=m². Alternating parity of these distances gives A congruent to m_i for each excursion. The absolute correction delta to the clipped area equals 2pm+A. Consequently if delta>0 then for some integer m>=1,

    (2p+1)m <= delta <= 2pm+m²,   delta == m (mod 2).

Delta is a+1 for the lower boundary and -1-a for the upper boundary. Delta=0 is allowed by taking no omitted excursions; negative delta is impossible for that sign. These are necessary tests, not an assertion that every passing combination can be realized. Their finite search range follows from the observed clipped area, not any bound on the actual walk. This strengthens the previous sign-only test.

## 3. Shared-area consistency within each target level

The unary test alone permits inconsistent choices of omitted excursions at different endpoints. For fixed r, let X(v) be the cumulative signed omitted-area contribution before an interior event time v in the clipped word. Events are all visits to r and the starts of the tested q upcrossings. For consecutive events i,j, if no upper boundary visit occurs then X(j)-X(i)<=0; if no lower boundary visit occurs then X(i)-X(j)<=0. If neither occurs both bounds hold. These inequalities follow from the signs of the deleted excursions. We deliberately ignore cross-level consistency and the sizes of individual boundary corrections in these shared constraints; each relaxation contains the actual walk.

Each selected witness start s for endpoint t gives the equality X(t)-X(s)=-1-a, where a is its clipped area. For each endpoint enumerate all earlier r visits satisfying the unary condition and surviving below-r requirement. Choose a start for each endpoint, allowing at most z omissions for z=0,1. For z=2 impose no witness test at this level. The choice search maintains a matrix M[i,j] of valid upper bounds on X(j)-X(i), initialized by the consecutive-event sign inequalities and their transitive closure. Adding the bound X(v)-X(u)<=c is contradictory if M[v,u]+c<0; otherwise update with each implied bound M[i,u]+c+M[v,j], using the old column and row. Add the two opposite inequalities for each required equality. Every bound is a sum of previously valid inequalities, so every rejection is sound independently of completeness of the closure. The implementation uses exact integers, infinity sentinels, and snapshots the old row and column. The event lists and choices are exhaustively traversed. Thus simultaneous_level() can reject a skeleton only if every choice of enough actual witnessed endpoints and starts violates necessary conditions.

For each literal forbidden threshold profile, enumerate both next-step choices respecting the clipped quotas, pruning an upcrossing only if its unary condition fails and the allowed number of failures has already been used. At complete skeletons invoke simultaneous_level() independently at every tested level. Each exact count is <9; a symbol 3d+z gives exact d and upper bound z on clipped deficiency min(d+1-w,2). All 819 literal profiles exhaust without a passing skeleton. A forbidden threshold remains forbidden with smaller deficiency, which is the only expansion into the trie. The first two edges of every strip are untested; no bound on outside excursions is assumed.

## 4. Truncation, potential, and uniform boundary removal

Use K=9, d'=min(d,K), z=min(d+1-w,2), symbol 3d'+z (30 symbols, with d'=0,z=2 invalid). For z=0,1 the lower bound on actual w is d'+1-z. For z=2 use zero as lower bound. On a good edge use surrogate wmax=d'+1. On a nongood edge use d'+1-z, reduced by the inherited upper bounds A,B0,Z,G and by C(m,n,z) whenever m,n<K (hence exact). The reductions are safe because each is an actual upper bound on w. Therefore w-wmax<=d-d'. The new capacity test in allowed() only rejects if the lower bound exceeds C on exact m,n. The retained local conditions are weakened under truncation exactly as in the 4/3 proof. In particular for a good target q with d'_(q-2)=1,d'_(q-1)=K the discarded count at q-1 is at least c_q=max(0,3d'_q-K), by B1. Other targets use c_q=0. Distinct targets charge distinct predecessor levels.

The finite graph is the previous all-history Aho-Corasick construction: include all length-four words and all expanded forbidden threshold words; seed every valid nonforbidden length-four history, then enumerate all allowed transitions avoiding forbidden suffixes. The last-four symbols are retained because all length-four words are in the trie. The weight of appending level q is 10wmax_q-13d'_q-3c_q. The program constructs a nonnegative integer potential h and explicitly checks h(v)>=h(u)+weight on every transition. Maximum h is 47.

For a real walk, the interior profile after its first four levels follows this graph. For every later level 10w-13d <=10wmax-13d'-3(d-d'). Each of the first four levels contributes <=10-3(d-d'); outside I the contribution is nonpositive. Since sum of the discarded counts over I dominates sum of the one-use credits, we may subtract the credits from the later transition weights even if their predecessor is among the first four levels. Thus 10W-13D<=40+47=87, uniformly, also for intervals shorter than four.

Repeat the word L times, translating the height at each concatenation. All within-copy witnesses persist, so W_repeated>=L W and D_repeated=L D. The uniform inequality gives L(10W-13D)<=87 for every L, hence 10W<=13D. This is not a finite-length extrapolation. By the source's dial with c=13/10, the corresponding sequence limsup bound (c-1)/(2(c+1)) equals 3/46.

## 5. Reproduction and scope

From the repository root, with assertions enabled:

    g++ -O3 -std=c++17 problems/recaman-witness-descent/sims/recaman_13_10_agent63.cpp -o /tmp/recaman13
    /tmp/recaman13 problems/recaman-witness-descent/sims/recaman_13_10_patterns_agent63.txt

Exact [C++ checker](../sims/recaman_13_10_agent63.cpp), blob c994935cc6baed955bb2691c285f5c5552541e69; [threshold list](../sims/recaman_13_10_patterns_agent63.txt), blob 06fdf6d9521dadb5a3f56049d05e053fa426deeb. Both match the executed files. Actual output:

    verified 819 threshold profiles, 55444849 projection nodes
    N=722860 M=18142564 threshold profiles=819
    verified potential max 47 changes 124117
    PASS: 10 W <= 13 D (uniform boundary error removed by repetition)

Discovery used positive relaxed cycles, bounded exploratory projection searches, and deletion of dominated profiles; none is a premise of the replay. The final checker has no search-node cutoff, independently exhausts every retained literal profile, and checks every edge inequality. Further independent review should inspect both the capacity bound and shared-area reduction, then replay the exact pins. Conjecture 7.3 remains open, and the improved constant is an author-level companion, not an additional complete solution.

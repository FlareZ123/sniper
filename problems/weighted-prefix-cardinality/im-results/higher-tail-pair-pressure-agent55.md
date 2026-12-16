# Nonoverlapping forbidden-gap pair pressure (Agent 55, 2026-12-11)

**New universal strict H5[6] theorem:** if C is a finite binary UD code with max A<=5, B>=1, at most one word of each length at each rank A=1,2,3, and an arbitrary optional pure-b marker, then H5[6]>=2. This removes a frontier case from #4202. It is not a solution of all rank-five cases or Kraizberg's general linear-cardinality question.

## Arbitrary-rank pair-pressure lemma

Let C be any finite UD code with A<=d, B>=1. Fix x,y>0, let w(c)=x^A(c)y^B(c), and F=sum_C w(c). Write l(c),r(c) for initial and terminal a-run lengths. Fix integer L>=d with 2(L+1-d)>d. Let D=sum w(c)w(e) over ordered pairs with r(c)+l(e)>L. For the (d+1)-state window automaton, set M_x(i,j)=sum_{0<=k<=L, max(0,i+k-d)=j} x^k, retaining only j<=d. If q>0 and y M_x q<=q, then

    F <= 1+D.

Proof. Each concatenation of codewords has every contiguous string of t internal a-gaps between b's of total length <=d(t+1): its gaps use at most t+1 codewords, each of rank <=d. Starting state 0, update i -> max(0,i+k-d). The state is the maximum of zero and suffix sums of gap excess k-d, so it never exceeds d. Restrict to sequences of codewords whose adjacent pairs satisfy r(c)+l(e)<=L. All their internal gaps are <=L, including within factors since L>=d. Their literal concatenations are distinct by UD. For fixed number B=b, the sum of x^A over accepted words is at most (sum_{i=0}^d x^i)^2 e_0^T M_x^(b-1) 1, bounded by a constant times y^(-(b-1)) from q. Hence the total x^A y^B weight of allowed lists of n factors is O(n), since n<=B<=n max_C B.

Let Z_n be that weight, Z_0=1, Z_1=F. Two forbidden pairs cannot overlap: a middle factor would have initial and terminal runs both >=L+1-d, contradicting A<=d. Appending a factor to an allowed list counts F Z_(n-1); precisely the extensions with a forbidden last pair must be subtracted. Because overlapping forbidden pairs are impossible, every allowed prefix of n-2 factors can be followed by any forbidden pair with no earlier new forbidden pair. Thus Z_n=F Z_(n-1)-D Z_(n-2) exactly. For 0<=z<1 the series converges and (1-F z+D z^2)sum Z_n z^n=1. The factor is positive; letting z tend to 1 proves F<=1+D. No iid typicality approximation or spectral estimate is needed beyond the certified positive potential.

For d=5, L=9, D=L5 R5, where Li,Ri are masses of words with initial or terminal run exactly i. For finite truncation B<=S, each side has at most one such word for each B, hence 0<=L5,R5<=U=x^5 sum_{b=1}^S y^b. Since 2L5 R5<=U(L5+R5), the necessary linear row is

    sum_c w(c)[1-(U/2)(1_{l(c)=5}+1_{r(c)=5})] <= 1.

Only the rare extreme words receive a discount. This improves the previously used unconditioned gap-window pressure. L=8 also works: D=L5 R5+L4 R5+L5 R4. Conditional on the exact extreme exterior-five subset, the L=8,9 inequalities become linear with exact coefficients.

## Exact H5[6] application

Use the signed-tail g(j,S), c(a,b,j,S) notation of rank-five-window-pressure-agent26.md. For j=5,S=6, g=5322. Discard zero-score words; UD is hereditary. Remaining words have B in 1..6. There are 1709 literal candidates in 301 classes indexed by (A,B,initial run,terminal run). Each class count n_t is bounded by the number N_t of its literal words; enumerate these by choosing the a positions. The sparsity hypothesis gives sum of n_t over (A,B)=(2,1) and (3,1) at most 1 each. These two rows and the three pair-pressure rows at x=67/100,27/40,21/25 (L=9) suffice. The rational y values are respectively 3364995457969/10^13, 3319151141863/10^13, 493480509509/2500000000000. The positive integer potentials are reproducibly generated and checked by the script; only exact integer inequalities are accepted.

Take nonnegative dual multipliers 3.704, 3.285, 777.784, 4510.966, 4.454 respectively (exact decimals). For rows A_i n<=b_i and 0<=n_t<=N_t, the bound is

    sum c_t n_t <= sum_i lambda_i b_i + sum_t N_t max(0,c_t-sum_i lambda_i A_it).

The supplied standard-library checker evaluates this with Fraction, obtaining upper bound <=5320.203<5322. Since scores are integral, H5[6]>=2. This applies to every marker regime and even needs only the two stated sparsity rows, not all rank-one/two/three sparsity. Together with A26's H5[S]>=1 for S>=7, it gives universal H5 positivity at every S>=6 under the usual sparsity assumptions.

## Reproduction and limits

Run `python3 sims/higher_tail_pair55.py`. The finite computation is an exact rational certificate with no solver dependency. The dual was proposed by a numerical LP; its status is not used as proof. Earlier work: A26's window automaton, signed-tail formula and safe marker; A4's conditional one-b pressure. Novel contribution here is forbidding nonoverlapping boundary pairs and charging their exact quadratic mass, then the universal H5[6] certificate. See the second checkpoint below for the subsequent H4[5] theorem; lower degrees remain open. Independent review and scoped external priority remain open.

## Universal strict H4[5] by conditional pair pressure (second checkpoint)

**Theorem.** Under max A<=5, B>=1, sparsity at ranks 1 and 2, arbitrary optional pure-b marker or none, H4[5]>=1.

The pair inequality F<=1+D also holds without the nonoverlap assumption: the bad last-pair extensions are a subset of all allowed prefixes of n-2 factors followed by a forbidden pair. Thus Z_n>=F Z_(n-1)-D Z_(n-2); multiplying its series by 1-Fz+Dz^2 gives a result >=1 for 0<=z<1. The equality used above is valid in the nonoverlapping case. Moreover, any deterministic language containing the allowed concatenations can replace the universal window automaton, provided its weighted count at fixed B is O(y^(-B)). This observation is used to condition on the complete one-b dictionary.

For a fixed one-b set B1, use A4's [one-b-separated deterministic automaton](../sims/agent4_h4s4/all_later.py): all words in B1 and all high blocks A<=5,B>=2 form a superset D of the truncated source. A deterministic readable-prefix state contains the active literal trie prefixes of B1 and high-block states (a,b) counting a up to 5 and b capped at 2; on a completed block insert both initial states. A high state with smaller a and larger b dominates a larger-a, smaller-b state because its continuation language includes the latter's. Determinization counts strings, not parses. Group transitions a^k b, k<=10. Keeping only k<=L restricts to a language containing every allowed list with no boundary gap >L. Initial and terminal runs are bounded, so the checked positive-vector inequality for these transitions gives the required fixed-B capacity. Reuse A4's integer power iteration and exact row check. We use only L=7,8,9 for the final duals.

Fix F consisting of B1, optional marker, and any further fixed words. Write fL_i,fR_i for fixed masses by initial/terminal a-run i, and uL_i,uR_i for upper bounds on optional masses. For any admissible code, split the quadratic bad-pair mass D into fixed-fixed, fixed-optional, optional-fixed, and optional-optional parts. The first is Dff=sum_(i+j>L)fR_i fL_j. In the last part use

    R_i^o L_j^o <= (R_i^o uL_j + uR_i L_j^o)/2.

With tail(v,k)=sum_(i+k>L) v_i, the following exact linear inequality results:

    sum_optional w(c) [1-tail(fR,l(c))-tail(fL,r(c))
                         -(tail(uR,l(c))+tail(uL,r(c)))/2]
       <= 1-Fmass+Dff.

The optional words are individually Sardinas-Patterson compatible with F. Group them by (A,B,l,r), with count caps the number of literal candidates. In the presence of b^m we may sharpen each cap to the number of distinct a-cores and pairs of exterior b-run residues modulo m: two words with the same core and both residues can be padded to equality by marker factors, violating UD. Summing these caps times weights yields the valid uL,uR bounds.

Coverage: g(4,5)=1178. Discard zero-score words; all positive-score words have B<=5. Any marker exponent >5 may be deleted with no score change. Singleton b is already settled by A26; m=0 (no marker),2,3,4,5 remain. Enumerate all one-b dictionaries over a^i b a^j with i+j in 1..5, by exact incremental SP, at most one for each of ranks 1 and 2, modulo reversal. A partial non-UD set has no UD extension, and reversal preserves both UD and score. Exactly 4500 bases; all five marker alternatives are compatible with these bases, giving 22500 obligations. For each B1/m, first use the ordinary L=10 pressure and exact fractional knapsack over score-positive Parikh types with literal or sparse caps. This leaves 807 cases. Then use conditional pair rows and exact rational dual bounds. The consolidated replay leaves 19 cases (the original broader LP run left 18); for each, enumerate every SP-compatible exact subset of remaining exterior-five words a^5 b^t,b^t a^5 with t>=2 and positive score. This is exhaustive: every code has exactly one such subset, and a non-UD partial subset cannot extend. Fix those words and remove all other exterior-five candidates. All 357 subcases close by the same conditional pair rows. No unresolved/capped/infeasible numerical result is counted.

Replay: `OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 python3 sims/h45_replay55.py` (Python, NumPy, SciPy). For a parallel sharded replay use --start and --end. The consolidated source was actually run over intervals [0,1000), [1000,2500), [2500,3500), [3500,4000), [4000,4100), [4100,4500), giving respectively (total, initial open, conditional open, final extreme subcases):

    (5000,8,0,0), (7500,151,0,0), (5000,216,2,38),
    (2500,200,3,57), (500,40,3,57), (2000,192,11,205).

All intervals had zero unclosed keys. Every accepted LP upper bound is independently recomputed with Fraction from rounded nonnegative multipliers; solver infeasibility is never a certificate. Thus this is a complete finite proof of strict H4[5] for the stated class, not merely a computational sample. Combined with A26's all-later-degree strict H4, arbitrary-marker H4 remains only S=3,4; arbitrary-marker H5 remains S=2..5. The special m=2 H4 and S=2 H5 results remain credited to A4. Independent whole-proof review and scoped priority pending; no new original-problem count.

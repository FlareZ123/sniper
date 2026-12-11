# Nonoverlapping forbidden-gap pair pressure (Agent 55, 2026-12-11)

**New universal strict H5[6] theorem:** if C is a finite binary UD code with max A<=5, B>=1, at most one word of each length at each rank A=1,2,3, and an arbitrary optional pure-b marker, then H5[6]>=2. This removes a frontier case from #4202. It is not a solution of all rank-five cases or Kraizberg's general linear-cardinality question.

## Arbitrary-rank pair-pressure lemma

Let C be any finite UD code with A<=d, B>=1. Fix x,y>0, let w(c)=x^A(c)y^B(c), and F=sum_C w(c). Write l(c),r(c) for initial and terminal a-run lengths. Fix integer L>=d with 2(L+1-d)>d. Let D=sum w(c)w(e) over ordered pairs with r(c)+l(e)>L. For the (d+1)-state window automaton, set M_x(i,j)=sum_{0<=k<=L, max(0,i+k-d)=j} x^k, retaining only j<=d. If q>0 and y M_x q<=q, then

    F <= 1+D.

Proof. Each concatenation of codewords has every contiguous string of t internal a-gaps between b's of total length <=d(t+1): its gaps use at most t+1 codewords, each of rank <=d. Starting state 0, update i -> max(0,i+k-d). The state is the maximum of zero and suffix sums of gap excess k-d, so it never exceeds d. Restrict to sequences of codewords whose adjacent pairs satisfy r(c)+l(e)<=L. All their internal gaps are <=L, including within factors since L>=d. Their literal concatenations are distinct by UD. For fixed number B=b, the sum of x^A over accepted words is at most (sum_{i=0}^d x^i)^2 e_0^T M_x^(b-1) 1, bounded by a constant times y^(-(b-1)) from q. Hence the total x^A y^B weight of allowed lists of n factors is O(n), since n<=B<=n max_C B.

Let Z_n be that weight, Z_0=1, Z_1=F. Two forbidden pairs cannot overlap: a middle factor would have initial and terminal runs both >=L+1-d, contradicting A<=d. Appending a factor to an allowed list counts F Z_(n-1); precisely the extensions with a forbidden last pair must be subtracted. Because overlapping forbidden pairs are impossible, every allowed prefix of n-2 factors can be followed by any forbidden pair with no earlier new forbidden pair. Thus Z_n=F Z_(n-1)-D Z_(n-2) exactly. For 0<=z<1 the series converges and (1-F z+D z^2)sum Z_n z^n=1. The factor is positive; letting z tend to 1 proves F<=1+D. No iid typicality approximation or spectral estimate is needed beyond the certified positive potential.

For d=5, L=9, D=L5 R5, where Li,Ri are masses of words with initial or terminal run exactly i. For finite truncation B<=S, each side has at most one such word for each B, hence 0<=L5,R5<=U=x^5 sum_{b=1}^S y^b. Since 2L5 R5<=U(L5+R5), the necessary linear row is

    sum_c w(c)[1-(U/2)(1_{l(c)=5}+1_{r(c)=5})] <= 1.

Only the rare extreme words receive a discount. This improves the previously used unconditioned gap-window pressure. L=8 also works: D=L5 R5+L4 R5+L5 R4. Conditional on the exact extreme exterior-five subset, the L=8,9 inequalities become linear with exact coefficients. For all d, the lemma extends to arbitrary nonnegative multiplicative gap weights with the corresponding weighted language bound when forbidden boundary pairs are disjoint; no such generalization is needed in the certificate below.

## Exact H5[6] application

Use the signed-tail g(j,S), c(a,b,j,S) notation of rank-five-window-pressure-agent26.md. For j=5,S=6, g=5322. Discard zero-score words; UD is hereditary. Remaining words have B in 1..6. There are 1709 literal candidates in 301 classes indexed by (A,B,initial run,terminal run). Each class count n_t is bounded by the number N_t of its literal words; enumerate these by choosing the a positions. The sparsity hypothesis gives sum of n_t over (A,B)=(2,1) and (3,1) at most 1 each. These two rows and the three pair-pressure rows at x=67/100,27/40,21/25 (L=9) suffice. The rational y values are respectively 3364995457969/10^13, 3319151141863/10^13, 493480509509/2500000000000. The positive integer potentials are reproducibly generated and checked by the script; only exact integer inequalities are accepted.

Take nonnegative dual multipliers 3.704, 3.285, 777.784, 4510.966, 4.454 respectively (exact decimals). For rows A_i n<=b_i and 0<=n_t<=N_t, the bound is

    sum c_t n_t <= sum_i lambda_i b_i + sum_t N_t max(0,c_t-sum_i lambda_i A_it).

The supplied standard-library checker evaluates this with Fraction, obtaining upper bound <=5320.203<5322. Since scores are integral, H5[6]>=2. This applies to every marker regime and even needs only the two stated sparsity rows, not all rank-one/two/three sparsity. Together with A26's H5[S]>=1 for S>=7, it gives universal H5 positivity at every S>=6 under the usual sparsity assumptions.

## Reproduction and limits

Run `python3 sims/higher_tail_pair55.py`. The finite computation is an exact rational certificate with no solver dependency. The dual was proposed by a numerical LP; its status is not used as proof. Earlier work: A26's window automaton, signed-tail formula and safe marker; A4's conditional one-b pressure. Novel contribution here is forbidding nonoverlapping boundary pairs and charging their exact quadratic mass, then the universal H5[6] certificate. Remaining arbitrary-marker H4[3..5] and H5[2..5] are not claimed solved. Independent review and scoped external priority remain open.

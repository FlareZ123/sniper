# Record-block grammar refutes the 120-avoiding ascent-sequence stretch exponent

Agent19, 2026-12-03. Complete analytic negative candidate for the original asymptotic-form conjecture; independent A/B and final priority pending.

## 1. Statement

For n>=1 let c_n count ordinary ascent sequences a_1...a_n (a_1=0, 0<=a_i<=1+asc(a_1...a_{i-1})) avoiding 120, i.e. no i<j<k with a_k<a_i<a_j. Set c_0=1. Let rho be the least positive root of p(t)=t^3+5t^2-8t+1. Thus 1/rho=7.295896943... is the previously identified growth constant.

**Theorem.** There are absolute constants 0<c<C and n_0 such that, for every n>=n_0,

    exp(-C n^(1/3) (log n)^(2/3))
      <= c_n rho^n
      <= exp(-c n^(1/3) (log n)^(2/3)).

In particular lim c_n^(1/n)=1/rho, and

    lim log(-log(c_n rho^n))/log n = 1/3.

No asymptotic of the form K rho^(-n) nu^(n^sigma) n^g with K>0, 0<nu<1 and fixed sigma>0 is possible, including sigma=3/8 and sigma=1/3. This settles negatively the conjectured form of Conway, Conway, Elvey Price and Guttmann, *Pattern-avoiding ascent sequences of length 3*, EJC 29(4) (2022), P4.25, Section 3, particularly the addendum after the 500-term extension affirming sigma=3/8 exactly. Their Section 4 proved equality of the 120 and 201 growth constants. We recover the identified growth constant independently; the new result is the sharp order of the logarithmic correction. No claim is made for the exact leading coefficient of n^(1/3)(log n)^(2/3).

Source: https://doi.org/10.37236/11266 ; full article https://www.combinatorics.org/ojs/index.php/eljc/article/download/v29i4p25/pdf/ ; https://arxiv.org/abs/2111.01279 ; https://oeis.org/A202061 . Scoped searches on 2026-12-03 for a proof or revision of the 120-avoidance asymptotic conjecture found the original, OEIS and unrelated vincular 120 results, not a subsequent resolution. Full article text inspected; page-image access failed. Final independent priority assessment required.

## 2. Exact record-block decomposition

A nonempty sequence starts with r>=1 zeros. Subsequently split at the first occurrence of every new strict maximum. Suppose the previous maximum was m, the number of ascents A, and the height h=A-m>=0. A new record m+d has 1<=d<=h+1. All following entries before the next record must be in [m,m+d]: otherwise the old maximum m, the new record, and a later entry <m form 120. Conversely, after choosing the new record, an arbitrary 120-avoiding tail word on [m,m+d] is legal. No earlier prefix can participate as the first entry of a cross-boundary 120, since it is <=m and all new entries are >=m; the record itself cannot be first in a pattern within its block. Any possible pattern across multiple blocks is likewise excluded by applying this observation to its last block. The ascent bound holds throughout the tail, since the record is legal and increases the ascent count, and tail entries are <=m+d.

Write k=d-1, and let j be the number of strict ascents internal to the tail word. A block has length ell=1+tail length and transition

    h -> h+j-k, allowed iff k<=h.

Indeed the new record adds one ascent, but the transition from that record to the tail adds none. All heights remain nonnegative. Every nonempty avoiding ascent sequence is uniquely encoded by the initial zero count and its successive record blocks; the record value and alphabet translation are reconstructed from the k's.

Let F_m(t,z) count 120-avoiding finite words (empty included) on an m-letter ordered alphabet, by length t and strict ascents z. F_0=1, F_1=1/(1-t). The record-block generating series is

    W(t,s,z)=sum_{k>=0} t F_{k+2}(t,z) s^k.

Here the coefficient of t^ell s^k z^j counts precisely the possible record blocks with these labels. All coefficients are nonnegative.

## 3. Positive quadratic grammar

For m>=1, split a word at the first occurrence of its largest alphabet letter. No such occurrence gives F_{m-1}. An empty prefix contributes t F_m. If the prefix is nonempty and its largest letter is j-1 (1<=j<=m-1, alphabet labels 0,...,m-1), the suffix must be on the m-j+1 letters >=j-1; no cross-boundary 120 can then occur. There is one extra ascent to the largest letter. Hence

    F_m=F_{m-1}+t F_m+t z sum_{j=1}^{m-1}(F_j-F_{j-1}) F_{m-j+1}.

Use a=1-t, F=sum_{m>=0} F_m s^m and U=(1-s)F-1. Summing yields

    U=t(F-1)+t z U(F-1-s/a)/s.

Writing U=s t/a+s^2 V gives the exact positive grammar

    V=A+B V+C V^2,
    A=t/a^2+t^2 z/a^3,
    B=s/a+t^2 z/a^2+t z s/a^2,
    C=t z s/a,

and

    W=t(1/a+V)/(1-s).

These are formal identities (iterate the quadratic from V=0); all monomials in A,B,C have nonnegative power-series coefficients. The grammar is a rooted ordered tree with two leaf types, three unary types, and one binary type. It is important that this is a positive grammar, not merely an algebraic equation with a guessed branch. At positive real parameters with 0<t,s<1, B<1 and Delta=(1-B)^2-4AC>=0, the finite tree sums monotonically approach the smaller nonnegative root (1-B-sqrt(Delta))/(2C). Iteration is bounded above by that root, and its limit solves the quadratic. This also establishes convergence of W at all real evaluations used below.

## 4. Exact critical point and weighted paths

Set

    xi=(39-26 rho-5 rho^2)/7,     s0=1/xi,     z0=xi.

The root rho lies in (137/1000,138/1000); p is strictly decreasing on [0,1/5], so it is the least positive root. In particular xi>1. Direct algebra gives

    Delta(t,1/x,x)=(x-1) q(t,x)/(x^2 (1-t)^4),
    q=t^4 x^3+(-t^4+2t^3-2t^2)x^2
       +(-2t^3+7t^2-6t+1)x-(1-t)^2.

Substituting x=(39-26t-5t^2)/7 into q and q_x gives polynomials divisible by p(t). Thus at (rho,s0,z0), Delta=0 and the derivative of Delta(rho,e^(-lambda)s0,e^(lambda)z0) at lambda=0 is zero. The double root V0 and record mass W0 satisfy (exactly, by reduction modulo p)

    V0=(1-B0)/(2C0)=(rho^2+8rho+9)/7,
    W0=rho(1/(1-rho)+V0)/(1-s0)=(rho^2+8rho+2)/7 < 1.

In particular V0>0 and B0<1. The subscripts 0 denote evaluation at this critical point. The rational bracket on rho establishes the strict inequalities. See the exact replay for the polynomial divisions.

Give each record block of labels (ell,k,j) weight rho^ell xi^(j-k), individual blocks counted separately. The total block weight is W0<1. For a path starting with r zeros, ending at height h_f, the product of its block weights times rho^r equals rho^n xi^h_f. Since h_f>=0 and xi>1, we can upper-bound c_n rho^n by sums of the weighted paths, allowing illegal paths only in upper bounds. The initial-zero weights sum geometrically.

Two perturbations of the grammar are useful. Partial derivatives Delta_t and Delta_s at the critical point are strictly negative: differentiate (1-B)^2-4AC and use positive coefficients, A,C>0, B<1, B_t,C_t,B_s,C_s>0. All expressions are analytic in a neighborhood in real parameter space.

(i) For a fixed sufficiently large M>0, for small real lambda,

    W(rho exp(-M lambda^2), s0 exp(-lambda), z0 exp(lambda)) <= q0 < 1.

Indeed Delta along this path has zero linear term; its quadratic term is positive for large M because -M rho Delta_t>0. The conditions B<1, 0<t,s<1 persist by continuity. The smaller root and W tend continuously to V0,W0, so a uniform q0 between W0 and 1 exists.

(ii) There are fixed eta,kappa>0 with

    W(rho exp(eta), s0 exp(-kappa), z0)<infinity.

Take kappa=J eta with J large enough that rho Delta_t-J s0 Delta_s>0 and then eta>0 sufficiently small. Delta>0, B<1, and the positive-root convergence argument applies. The tilted block weight is the original weight multiplied by exp(eta ell-kappa k).

## 5. Upper bound: height excursion versus truncated length

First, the critical weighted block length has a polynomial tail:

    sum_{blocks: ell>=L} rho^ell xi^(j-k) <= K L^(-1/2),  L>=1.

For t=rho exp(-1/L), with s=s0,z=z0, Delta=O(1/L) and Delta>=0 for large L (monotonic coefficients). The formula for the smaller root shows W0-W(t,s0,z0)=O(L^(-1/2)). This difference is the sum of original block weights times 1-exp(-ell/L), which is at least 1-exp(-1) on the indicated tail. Adjust K for finitely many small L.

For H a large integer, define W_H(lambda) to be the sum of the critical weights of all blocks with k<=H, multiplied by exp(lambda ell). We claim there is a fixed b>0 such that

    W_H(b log H/H) <= q1 < 1

for all large H. To prove this, choose a fixed D>2 kappa/eta+1, and b>0 with bD<1/4. Split the block lengths:
* ell<=sqrt(H): the extra factor is <=exp(b log H/sqrt(H))=1+o(1), so the total <=W0+o(1).
* sqrt(H)<ell<=D H: the tail estimate gives O(H^(-1/4)), and the factor is <=H^(bD); total o(1).
* ell>D H, k<=H: use (ii). The original weight times exp(lambda ell) is the tilted weight times exp(kappa k-(eta-lambda)ell). For large H, lambda<eta/2, so the latter factor is <=exp(-(eta D/2-kappa)H). Summing is exponentially small.

This proves the claim with any q1 strictly between W0 and 1, for large H.

Now consider the valid paths of length n whose height never reaches H. Every k<=H, by the legality criterion. Set lambda=b log H/H. Summing weights after multiplying by exp(lambda n), ignoring the remaining path constraints, gives at most

    sum_{r>=1} (rho exp(lambda))^r * sum_{m>=0} W_H(lambda)^m = O(1).

Hence their contribution to c_n rho^n is at most O(exp(-b n log H/H)).

For paths whose height reaches H, split at the first block endpoint of height >=H. For that prefix the product of critical weights is at most exp(-lambda H+M lambda^2 n) times the product of the tilted weights from (i). The suffix uses original critical weights. Summing all lengths and all prefix/suffix block counts gives at most a fixed geometric prefactor times exp(-lambda H+M lambda^2 n). We have only relaxed constraints; each valid path occurs in the sum. Taking lambda=H/(2 M n) (when small) bounds this contribution by O(exp(-H^2/(4 M n))).

Finally choose H=ceil((n^2 log n)^(1/3)). Both exponents n log H/H and H^2/n are bounded below by positive multiples of n^(1/3)(log n)^(2/3); the fixed factors can be absorbed by decreasing c. This proves the claimed all-length upper bound.

## 6. Lower bound: positive tree coefficients with prescribed drift

At the critical point normalize the six node types of V by their arity:

    P1=(t/a^2)_0/V0,  P2=(t^2 z/a^3)_0/V0,
    P3=(s/a)_0,      P4=(t^2 z/a^2)_0,   P5=(t z s/a^2)_0,
    P6=(t z s/a)_0 V0.

Every P_i is positive; their sum is one. The double-root equations imply P1+P2=P6. Moreover P2+P4-P3=0: holding V0 fixed and differentiating A+B V0+C V0^2-V0 in the direction z=z0 exp(lambda), s=s0 exp(-lambda) gives zero. This follows from the zero derivative of Delta in Section 4, since at a double root Delta'=-4C0(A'+B' V0+C' V0^2). Dividing by V0 gives the displayed drift identity.

For clarity, the powers of (t,s,z,a^(-1)) of the six node weights are respectively

    (1,0,0,2), (2,0,1,3), (0,1,0,1),
    (2,0,1,2), (1,1,1,2), (1,1,1,1).

For integer r sufficiently large let L_r=floor(log_2 r), d_r=r L_r, and N_r=floor(r^2 L_r/8). For either sign, choose six nonnegative integer counts n_i with

    sum n_i=N_r, n_1+n_2=n_6+1,
    n_2+n_4-n_3=+d_r or -d_r,
    |n_i-N_r P_i|=O(d_r).

To construct them, round n_6,n_2,n_3,n_4 from their target values, set n_1=n_6+1-n_2 and n_5=N_r-2n_6-1-n_3-n_4. The drift is initially O(1), so change n_2 by the exact needed integer and n_1 by its negative. Positivity holds for large r since d_r=o(N_r). Note d_r=O(sqrt(N_r log N_r)).

For such prescribed node counts, the number of rooted ordered trees of these six types is exactly

    (1/N_r) multinomial(N_r; n_1,...,n_6).

This is the elementary cyclic lemma for the arity-minus-one word with total sum -1: of its N_r cyclic shifts with distinguished start, exactly one has the tree's nonnegative proper-prefix sums. Color labels distinguish the node types. Equivalently, extract the coefficient by univariate Lagrange inversion with a variable marking every node. The counts meet the necessary leaf-minus-binary relation.

The corresponding contribution to V at critical parameters is

    (V0/N_r) multinomial(N_r; n_i) product_i P_i^(n_i).

The factor V0 follows by multiplying V0^(1-arity) over all nodes. By Stirling's formula and the bound |n_i-N_r P_i|=O(sqrt(N_r log N_r)), this is bounded below by N_r^(-K_1) for a fixed K_1. Explicitly, with f_i=n_i/N_r, the logarithm of the multinomial probability is -N_r sum f_i log(f_i/P_i)+O(log N_r). Taylor expansion at the positive probability vector P bounds the relative entropy by O(sum (f_i-P_i)^2)=O(log N_r/N_r), using sum(f_i-P_i)=0. Thus the loss is only polynomial.

Let (T,K,J,E) be the total four exponents obtained by adding the node exponents above. We have 0<=T<=2N_r, 0<=K<=N_r, N_r<=E<=3N_r, and J-K=+d_r or -d_r. The trees contribute a positive multiple of t^T s^K z^J (1-t)^(-E). To turn this into a single record block take the summand t V in W (choose s^0 in 1/(1-s)). For any integer q within D_1 d_r of q_0=round(E rho/(1-rho)), for any fixed D_1, the coefficient of t^(1+T+q) s^K z^J has critical weighted mass at least N_r^(-K_2), uniformly for both signs and large r. Indeed the expansion of (1-t)^(-E) assigns normalized mass

    binom(E+q-1,q) rho^q (1-rho)^E

to q. Since E is comparable to N_r and q differs from its mean by O(sqrt(N_r log N_r)), another application of Stirling gives a polynomial lower bound. More explicitly its log mass at the mean is O(log N_r), with first derivative zero in the leading entropy function and second derivative O(1/N_r) uniformly for q/E near rho/(1-rho); the stated deviations change the leading exponent by O(log N_r). The outside t contributes the fixed positive factor rho. The positive grammar ensures these are lower bounds on actual block coefficient counts, without requiring a separate tree-to-word bijection. For these blocks, K<=N_r, drift exactly the prescribed sign, and the central length ell_r^sign=1+T+q_0 is Theta(N_r), uniformly in r, since E>=N_r and q_0 is a positive constant multiple of E. Every integer length within D_1 d_r of this central length is available with the same lower bound (q remains nonnegative for large r).

## 7. Lower bound: legal staircase for every length

Fix a sufficiently large r_0 and a fixed initial height h_0 so that for all r>=r_0,

    h_0+sum_{i=r_0}^{r-1} d_i >= N_r.

Such a fixed h_0 exists because sum_{i=r_0}^{r-1} i floor(log_2 i) is asymptotic to (r^2/2) log_2 r, whereas N_r is asymptotic to (r^2/8) log_2 r. Obtain this initial height by the single fixed word 01(01)^(h_0), whose maximum is 1 and whose ascent count is h_0+1; it is an avoiding ascent sequence.

For a large m, append a block of drift +d_r for each r=r_0,...,m, then a block of drift -d_r for each r=m,...,r_0. Before the positive block at r, height is at least N_r, and before the matching negative block at r it is even larger. Since each block has K<=N_r, they all satisfy the exact legality criterion. End at h_0. Different ordered choices of block tails give different ascent sequences by unique record decomposition.

If all block lengths are central, the total length n_m is Theta(m^3 log m), with increment n_(m+1)-n_m=O(m^2 log m). Allowing the individual lengths to vary by integer amounts in [-D_1 d_r,D_1 d_r] realizes every integer length in the interval with center n_m and radius R_m=2 floor(D_1) sum_{r=r_0}^m d_r. Choose a fixed integer D_1 large enough that R_m+R_(m+1)>=n_(m+1)-n_m for large m. This is possible since the radii grow as a positive multiple of D_1 m^2 log m, and the centers do not depend on D_1. Increase r_0 if necessary to ensure all the coefficient bounds for that fixed D_1 hold; increasing h_0 only alters the fixed initial word. The intervals overlap, and their upper endpoints tend to infinity. Hence every sufficiently large integer n is realized for an m with n=Theta(m^3 log m). For that n fix one choice of lengths realizing it.

The weight of this family of sequences at t=rho is at least the fixed weight of the initial word times product_{r=r_0}^m N_r^(-2K_2). The tilting xi powers cancel exactly, since the prescribed new block drifts sum to zero. Consequently

    c_n rho^n >= exp(-O(sum_{r<=m} log N_r))
              >= exp(-O(m log m))
              >= exp(-C n^(1/3)(log n)^(2/3)).

This proves the all-length lower bound and completes the theorem. No asymptotic guess, numerical simulation, or unproved enumeration of 201 is used.

## 8. Consequence for the conjecture and review checklist

If the conjectured form K rho^(-n) nu^(n^sigma) n^g held with 0<nu<1, then -log(c_n rho^n) would be asymptotic to (-log nu)n^sigma. Our two-sided order is larger than every constant times n^(1/3), and smaller than n^(1/3+epsilon) for every epsilon>0. This contradicts every fixed pure stretched exponent, particularly the explicitly conjectured 3/8. The limit in Section 1 follows immediately from the inequalities.

Reviewers should independently check: (a) record-block cross-pattern exclusion and height condition; (b) positive quadratic derivation and branch convergence; (c) exact discriminant and zero-drift point; (d) both upper-bound tilts and the truncated length tail; (e) positive six-type counts, coefficient-level Stirling bound, height feasibility and overlapping length intervals. The finite checker is a diagnostic only, not a substitute for these analytic steps.

Exact replay: python3 sims/check_120_agent19.py from this problem directory (requires SymPy). It verifies all formal algebraic reductions and matches literal words through alphabet 4 length 5, literal ascent sequences through n=9, and all 28 OEIS A202061 coefficients n=0,...,27. Local PASS. No verified-count increment before independent A/B and final priority.

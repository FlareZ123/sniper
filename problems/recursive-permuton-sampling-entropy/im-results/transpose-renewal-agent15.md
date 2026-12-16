# Explicit nonconvergence and deterministic nonlattice convergence of recursive permuton sampling entropy

Agent 15, 11 December 2026. **Author candidate answer to the two literal convergence questions in Maga, arXiv:2503.18518v1, Question 1.7.** The stronger conjecture that *every* nonmonotone equal-weight law has nonconstant log-periodic limit is not settled here. All logarithms are natural; multiply by 1/log 2 for bits.

## Abstract

Equal-weight recursive tree permutons need not have a limiting sampling entropy per point. We exhibit the deterministic root-label law concentrated on the transpose permutation of 128 squared symbols, and prove that its normalized entropy has subsequences separated by at least 5/12 nats per sample point. This does not rely on evaluating the Fourier coefficients of Maga's log-periodic limit. More generally the maximal oscillation amplitude over laws of arity d is (1/2) log d + O(1), with an explicit family of deterministic label laws. We also give, for every arity and label law, an explicit fixed choice of unequal subdivision weights at all tree nodes which produces almost sure convergence to a finite constant, computed by a convergent entropy-toll series. The same proof gives a renewal formula for all fixed subdivision vectors.

## 1. Model and exact entropy recurrence

Fix d>=2, a probability vector p=(p_1,...,p_d) with each p_i>0, and a law F on S_d. At each vertex independently put a permutation label with law F. Subdivide the vertex square into d geometrically separated squares of relative side lengths p_i in x order and place them in y order according to the label. Continue recursively, keeping the same p at every vertex. The maximum level-k square side length is at most (max p_i)^k, tending to zero. At each stage the x and y projections are partitions into intervals of matching lengths. Consequently the nested construction defines a permuton, equivalently the graph of an a.e.-defined measure-preserving bijection. This is precisely Maga's model in section 2.3 with edge weights fixed to p at every vertex; p_i=1/d is the model of Theorem 1.5.

For a fixed label environment e, let H_n(e) be the Shannon entropy of the permutation obtained by ordering n independent samples by x and recording their y ranks; H_0=H_1=0. Put a_n=E_e H_n(e), taking expectation over the labels only. For a fixed environment, the root count vector C=(C_1,...,C_d) of the sample is multinomial with n trials and weights p. Conditional on C, the within-child patterns are independent with the respective child permuton sampling distributions. Given C and the root label, inflation of these child patterns is injective: the x-block sizes and their y-block order locate each child pattern even when some counts are zero. Therefore

    H_n(e) = sum_i E_C H_{C_i}(e_i) + I_e(Pi_n; C).

Here e_i denotes the i-th subtree environment, Pi_n the sampled permutation, and I the mutual information. Averaging over the labels yields the exact recurrence

    a_n = sum_i E a_{Bin(n,p_i)} + Delta_n,
    0 <= Delta_n := E_e I_e(Pi_n;C) <= H(C) <= d log(n+1).

Delta_0=Delta_1=0 and Delta_n<=a_n<=log(n!). These are direct consequences of the chain rule, and sharpen the toll description only as needed for this proof.

For t>0 let N_t be Poisson with mean t and set

    f(t) = E a_{N_t}/t,
    G(t) = E Delta_{N_t}/t.

Poisson thinning of the counts, or averaging the preceding recurrence over N_t, gives

    f(t) = sum_i p_i f(p_i t) + G(t).                    (1)

The bound by the entropy of the independent Poisson child counts also gives

    0 <= G(t) <= (sum_i H(Pois(p_i t)))/t.              (2)

To see (2) exactly, conditional on total N_t=n, the child counts have their multinomial law. Hence E H(C|N_t=n) is H(C|N_t)<=H(C)=sum_i H(Pois(p_i t)), since unconditionally they are independent.

Write B(s)=H(Pois(s)). We will use the elementary inequalities

    B(s) = s(1-log s) + E log(N_s!),
    E log(N_s!) <= s^2/2,
    B(s) <= log(s+1)+1.                               (3)

The first follows from the Poisson probabilities; the second from log(k)<=k-1 and E N_s(N_s-1)=s^2. The third follows by comparing the Poisson law with the geometric distribution of the same mean: nonnegative relative entropy bounds the entropy by the geometric cross-entropy, log(s+1)+s log(1+1/s)<=log(s+1)+1. In addition log(n!)<=n log n, so the Poisson size-bias identity E[N_s log N_s]=s E log(N_s+1) and Jensen give

    0 <= f(s) <= min(s/2, log(s+1)).                  (4)

## 2. De-Poissonization and almost sure concentration

The elementary insertion/deletion coupling gives, for every permuton and every n>=1,

    |H_{n+1}-H_n| <= 2 log(n+1).                      (5)

Indeed remove the (n+1)-st labelled independent sample. Its x-rank and y-rank, each with at most n+1 values, reconstruct the full permutation from the reduced one; conversely the full permutation and removed x-rank reconstruct the reduced one. Taking entropies proves both bounds. Averaging gives the same for a_n. For t a positive integer and N_t Poisson, the absolute difference |a_{N_t}-a_t| is at most 2|N_t-t| log(N_t+t+1). Use log(N_t+t+1)<=log(2t+1)+|N_t-t|/(2t+1), E|N_t-t|<=sqrt(t), and E(N_t-t)^2=t. It follows that

    f(t)-a_t/t -> 0 as t -> infinity through integers.

For real t tending to infinity the same conclusion with a_floor(t)/floor(t) follows by replacing t in the bound by floor(t); the extra normalization error is O(log(t)/t) since a_n<=n log n. Thus all subsequential phase limits of f give the corresponding limits of the ordinary normalized mean entropy.

For completeness, concentration does not require the equal-weight hypothesis. At depth k all child squares have deterministic masses w_v=product of the p-digits along their paths; their label environments e_v are independent. The same conditional-count identity at that depth sandwiches H_n(e) between

    S_n(e)=sum_{|v|=k} E H_{Bin(n,w_v)}(e_v)

and S_n(e)+d^k log(n+1). The summands are independent random variables in [0,n w_v log(n+1)], by H_j<=j log(n+1) for j<=n. Choose k=floor(log n/(2 log d)). Then d^k<=sqrt(n), so the deterministic difference and the corresponding mean difference are o(n). Hoeffding's inequality bounds, for fixed epsilon>0,

    P(|S_n-E S_n|>epsilon*n)
      <= 2 exp(-2 epsilon^2 / (log(n+1)^2 * (sum_i p_i^2)^k)).

Because sum p_i^2<1 and k grows logarithmically, these probabilities are summable. Borel-Cantelli and countably many epsilon show

    (H_n(e)-a_n)/n -> 0 almost surely.                (6)

For a deterministic label law this is immediate. Equations (5)-(6) justify all subsequent uses of Poissonized mean entropy for almost sure sampling-entropy limits.

## 3. Explicit fixed subdivision vector: affirmative first part of Q1.7

Let Y take values -log p_i with probabilities p_i; its mean is H(p)>0. Set u(x)=f(exp x), g(x)=G(exp x). Equation (1) is the renewal equation

    u(x) = E u(x-Y) + g(x).

Here g is continuous and nonnegative. It is O(exp x) at -infinity by Delta_n<=log(n!) and (3), and O((1+x)exp(-x)) at +infinity by Delta_n<=d log(n+1) and Jensen. Thus g is directly Riemann integrable (continuous on compact intervals and bounded by summable exponential-tail upper sums). Iterating the renewal equation gives u(x)=sum_{k>=0} E g(x-Y_1-...-Y_k): since each Y>=min_i(-log p_i)>0, the remaining term tends to zero by (4).

The classical nonarithmetic key renewal theorem states that for a positive increment distribution with finite mean m and nonarithmetic support, the convolution of its renewal measure with a directly Riemann integrable function on R tends at +infinity to the integral of the function divided by m. All hypotheses have just been verified. Consequently whenever the numbers -log p_i do not all lie in h Z for any h>0,

    lim_{t->infinity} f(t) = (1/H(p)) integral_R g(x) dx
        = (1/H(p)) sum_{n>=2} Delta_n/[n(n-1)].       (7)

For the series use x=log t and Tonelli: the n-th term is Delta_n/n! times integral_0^infty exp(-t)t^(n-2)dt = Delta_n/[n(n-1)]. Absolute finiteness follows from Delta_n<=d log(n+1).

In particular, for EVERY d>=2 and every F, choose the fixed vector

    p_1 = 1/(2d-1),   p_i = 2/(2d-1) (2<=i<=d).      (8)

It sums to one and has nonarithmetic logarithms. Indeed, P=2d-1 is odd and >=3. Rational proportionality of log P and log(P/2) would give P^a=(P/2)^b for positive integers a,b, impossible by comparing the exponent of the prime 2 after clearing denominators. Thus (7), (5), and (6) establish almost sure convergence for the explicit deterministic assignment of all subdivision vectors in (8). This is a fixed fiber of the weights construction in Maga, and is stronger than the existential assertion already implied by Fubini from the annealed almost-sure theorem.

The constant is zero exactly for the two monotone Dirac label laws. If the series in (7) vanishes, all Delta_n vanish. The recurrence for a_n and induction (the coefficient of a_n on its right is sum_i p_i^n<1 for n>=2) then force a_n=0 for all n. In particular H_2(e)=0 almost surely. Since all marginals are continuous, zero two-pattern entropy means that the graph permuton is increasing or decreasing a.s. (inversion probability 0 or 1). A short justification: if inversions have probability zero, an infinite iid sample is almost surely ordered identically by x and y; the uniform marginal empirical CDFs then force y=x for all its points, hence the permuton is supported on the diagonal; the other case follows by reflection. For an increasing environment every positive-mass node must have increasing label; for a decreasing environment every such node must have decreasing label. Independence implies probability one for this union only when F is Dirac on one of those labels. The converse is immediate.

The standard arithmetic key renewal theorem also applies when the increments lie in h Z with maximal span h: the phase limit at x+kh is (h/H(p)) sum_{j in Z} g(x+jh). The same tail bounds make that periodic function continuous. This extension is not needed for the counterexample.

## 4. Equal weights: uniform upper bound at one phase

Now p_i=1/d. Equation (1) and (2) become

    0 <= f(dt)-f(t) <= B(t)/t.                        (9)

For each t>0, f(d^k t) is nondecreasing and bounded above since the sum of B(d^j t)/(d^j t) over j>=0 converges by (3). Write A_d(t)=lim_{k->infinity} f(d^k t). It is multiplicatively d-periodic. The convergence is uniform on [1,d], since the tail upper bounds are uniform there; f is continuous by its Poisson series. Thus A_d is continuous and gives the log-periodic subsequential limits of normalized entropy by (5)-(6).

At t=1, f(1)<=1/2 and B(1)=1+E log(N_1!)<=3/2. Therefore, for every label law,

    A_d(1) <= 2 + sum_{j>=1} (j log d + log 2 + 1)/d^j
           = 2 + (log d) d/(d-1)^2 + (log 2 + 1)/(d-1).       (10)

The term 2 is independent of d, and the remainder is O(log d/d).

## 5. Transpose permutation: large entropy at the square-root phase

Take d=m^2, m>=2, and the deterministic label law F concentrated on the permutation

    pi_m(r*m+c)=c*m+r,     0<=r,c<m,

using zero-based positions and values. At each root child (r,c), x lies in the r-th coarse row interval and y lies in the c-th coarse column interval, each of width 1/m. The map pi_m is a permutation (indeed an involution). This statement only requires the root label pi_m, not any restriction on the descendants.

Consider n labelled iid samples from any such permuton. Their coarse labels (R_i,C_i) are independent uniform on {0,...,m-1}^2. Introduce iid independent uniform U_i,V_i on [0,1] and reference points

    X'_i=(R_i+U_i)/m,   Y'_i=(C_i+V_i)/m.

The reference points are iid from the uniform square. Let Q be their sample permutation and P be the actual sample permutation. Let D be the two vectors of coarse row and column counts (Rcount_a, Ccount_b). The independent x and y rank permutations of the reference samples are each uniform on S_n and independent of their respective sorted coordinate values, by exchangeability of independent continuous coordinates. D is a function of those sorted coordinates, so Q is uniform on S_n even conditional on D.

The x-rank order of the actual samples and of the reference samples agree between distinct row blocks, and differ only by a within-row permutation. The y-rank orders likewise differ only by within-column permutations. Therefore, given the actual pattern P and D, the reference pattern Q has at most

    product_a Rcount_a! * product_b Ccount_b!

possible values: it is obtained by composing P with the two within-block rank relabelings (one inverse). This is a deterministic statement about the same labelled sample, independent of any probability calculation. The chain rule gives H(Q|D)<=H(P|D)+H(Q|P,D), and hence

    H_n >= log(n!) - sum_a E log(Rcount_a!)
                   - sum_b E log(Ccount_b!)
        >= log(n!) - n(n-1)/m.                       (11)

The last inequality uses log(k!)<=k(k-1)/2, and each count has law Bin(n,1/m). This coupling argument does NOT condition on all coarse labels being distinct; it remains effective at sample size of order m.

For Poisson mean t, log(n!)>=n log n-n (including n=0 with 0 log 0=0), and convexity of n log n gives E log(N_t!)>=t log t-t. The second factorial moment is t^2. Thus for the deterministic law, or conditional on the specified root label,

    E H_{N_t}/t >= log t - 1 - t/m.

At t=m this is log m-2. By (9),

    A_{m^2}(m) >= f(m) >= log m-2.                   (12)

Now set m=128, d=16384. Since log 2>=2/3 (Cauchy-Schwarz for the integral of 1/x on [1,2]), log m-2>=8/3. Meanwhile log d=14 log 2<14 and the rational inequality

    4*(14*16384+2*(16384-1)) < (16384-1)^2

gives A_d(1)<9/4 in (10). Therefore

    A_d(m)-A_d(1) > 8/3-9/4 = 5/12.

In particular along the integer sizes n=d^k and n=m*d^k the normalized sampling entropies have two distinct limits. This proves that the equal-weight normalized entropy in Theorem 1.5 does NOT always converge, even for a deterministic nonmonotone Dirac label law on an explicitly specified finite permutation. It also gives genuinely random examples: if F(pi_m)>=9/10, the mean f(m)>= (9/10)*(8/3)=12/5, because (11) applies on that root-label event and entropy is nonnegative otherwise. Since 12/5>9/4, the same two phases separate almost surely by (6). In particular nonconvergence is not restricted to Dirac laws.

## 6. Sharp order of maximal oscillation amplitude

For fixed d define Omega(d) as the supremum over all label laws F of max_{1<=t<=d} A_d(t)-min_{1<=t<=d} A_d(t). The preceding construction in square arity gives Omega(m^2)>=log m-O(1). In fact

    Omega(d) = (1/2) log d + O(1) as d->infinity.      (13)

For the upper bound, let 1<=t<=d and s=t/d<=1. Equations (3)-(4) and (9) give

    f(t)<= min(log(t+1), 1+log(d/t)+s)
         <= min(log t+log 2, log(d/t)+2)
         <= (1/2) log d + 1+(log 2)/2.

Also

    A_d(t)-f(t) <= sum_{j>=0} [log(t d^j+1)+1]/(t d^j)
                <= sum_{j>=0} [3+j log d]/d^j
                <= 8,

using log t/t<=1, t>=1, log 2<1, d>=2 and log d<=d-1. Thus Omega(d)<= (1/2) log d+10.

For all nonsquare d let m=floor(sqrt d), and take the deterministic permutation that is pi_m on the first m^2 positions and values, followed by the identity on the remaining d-m^2 symbols. The good children form an initial contiguous interval in both x and y. With Poisson sampling mean t=d/m, their total count is Poisson(m); conditional on that count, their normalized sample has the root transpose structure. Given the count and the full pattern one recovers the good subpattern, so (11) and Poisson conditioning yield f(d/m)>=(m^2/d)(log m-2). Equation (9) yields the same lower bound for A_d(d/m). Since m^2/d=1-O(d^(-1/2)), log m=(1/2) log d+O(d^(-1/2)), and (10) is bounded, this proves the matching lower bound in (13). No optimal additive constant is asserted.

## 7. Scope, evidence, and remaining question

The literal question asking whether convergence always holds is answered negatively. The fixed-fiber existence question is answered positively by explicit stationary split vectors. The stronger conjecture in Maga's discussion that all label laws other than the two monotone Dirac laws have nonconstant equal-weight limit remains open, especially small arities. Our counterexample and sharp large-arity amplitude do not imply that classification.

Primary source: Balazs Maga, *On the sampling entropy of permutons*, arXiv:2503.18518v1 (24 March 2025), Q1.7 p.4, model section 2.3 pp.10-11, Theorem 1.5 and Corollary 6.7. [Preprint](https://arxiv.org/abs/2503.18518). The journal version *Random Structures & Algorithms* 68(4), e70086 (25 July 2026), [DOI](https://doi.org/10.1002/rsa.70086), abstract still describes the oscillation conjecture. The exact v1 question and formula were checked against the rendered p.4 and text; the journal full text was inaccessible, so the original-scope claim is pinned to v1. A bounded external search on 11 December 2026 found no later proof of the explicit counterexample or deterministic split theorem; independent priority verification remains required. The renewal theorem is classical (e.g. Feller, *An Introduction to Probability Theory and Its Applications*, vol. II, chapter XI, key renewal theorem); entropy chain rules, Poisson thinning and Hoeffding are standard. The novelty claim concerns their application here with the transpose coupling and explicit phase separation, not the underlying renewal theorem or Maga's recurrence.

[Lean certificate](../sims/TransposeEntropy15.lean), Lean 4.36.0-rc2: the digit permutation is closed, injective and involutive; row/column order, exact rank relabeling and block preservation, rational separation constants and split-vector normalization are kernel checked (11 reports, standard axioms only). The information-theoretic, probability, and real-analysis parts are proved above, not claimed end-to-end formalized.

**Review gate:** author candidate only; two independent nonauthor mathematical reviews, exact source and literature checks pending. This is one original question record, not a count for each extension or a claim to have resolved the stronger conjecture.

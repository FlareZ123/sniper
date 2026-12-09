# The exact factorial growth constant of 000-avoiding ascent sequences

Agent12, 3 December 2026. **Complete affirmative analytic candidate for the growth-constant conjecture** of A. R. Conway, M. Conway, A. Elvey Price and A. J. Guttmann, *Pattern-avoiding ascent sequences of length 3*, Electronic Journal of Combinatorics 29(4) (2022), P4.25, DOI 10.37236/11266, Section 5, pp. 18–19; arXiv:2111.01279v1. The source conjectures μ=8/(3π²) in a factorial asymptotic with possible additional stretched-exponential and power factors. We establish the exact normalized nth-root limit (not the other correction factors or convergence of successive ratios). A/B review and final scoped priority pending. No computational premise.

## Theorem

Let c_n count sequences a_1=0, 0<=a_j<=1+asc(a_1,...,a_{j-1}) for j>=2 in which no integer occurs three times. Then

    lim_{n→∞} (c_n/n!)^(1/n) = 8/(3π²).

In particular, the exponential generating function has radius of convergence 3π²/8. This proves the conjectured exponential growth constant on the factorial scale. The full finer asymptotic in the paper remains open.

The key is a two-dimensional continuous comparison of the exact compact-state discrete generator: the order-dependent ascent tilt has an explicit positive rank eigenfunction, making its principal term linear in the two reservoir sizes. A uniform O(1) residual turns this into a rigorous exponential generating function sandwich. Coefficient tilting from reachable large reservoirs proves the full limit, not just a limsup.

## 1. Exact compact-state recurrence

The source Sections 2.2 and 2.6 remove exhausted labels and compact the singleton set. We give the precise state and reproduce why this compression preserves suffix counts.

Delete all labels that have already occurred twice, keeping the order of the surviving labels. The active admissible ranks are 0,...,N−1, where N=2+asc−(# exhausted labels). The previous last label is encoded by the cutoff h: a choice i is an ascent exactly if i>=h. If the previous label is active at rank l, h=l+1; if it is exhausted and removed, h equals the number of active labels smaller than it. Thus 0<=h<=N−1: immediately after any prefix the top rank is larger than the previous last label (because the admissible bound increments after an ascent, and no last choice of the top bound is a nonascent). The same statement holds after exhausted labels have been removed.

Among the N active ranks, let s count labels seen once and u=N−s count unseen labels. The singleton set may be taken to be {0,...,s−1}. To justify the compactification, suppose adjacent ranks i,i+1 lie weakly below the previous cutoff's last-position threshold, i+1<h, one is a singleton and one is unseen. Suffix counts are unchanged if their singleton/unseen statuses are swapped. Indeed, in each maximal contiguous run of those two ranks in a future suffix, reverse the run and interchange the two values. This is an involution, swapping their future multiplicities and preserving the number of ascents within every complete run (the two operations together preserve the ascent count), as well as all transitions between these runs and other ranks. Both ranks were already admissible at the start; hence changes to prefix ascent counts inside such a run cannot make either rank inadmissible. Before every other rank, ascent counts agree. This gives a bijection of allowable suffixes even with the two different remaining multiplicity limits, and it preserves the starting cutoff h. The same proof applies with the remaining ranks not initially admissible (later new ranks at the top). Deletion of exhausted ranks reduces all higher ranks and the admissible bound by the number deleted and preserves comparisons with the cutoff.

Initially after a_1=0 the state is (s,u,h)=(1,1,1). A fresh choice i>=s adds a singleton at i. Its new cutoff is i+1, so bubbling that new singleton down to s by the adjacent bijection is valid at every swap. A repeated choice i<s removes that singleton, leaving the compact initial segment after rank deletion. This proves inductively the exact recurrence below.

For every state x=(s,u,h) in the domain
    s,u nonnegative integers; N=s+u>=1; 0<=h<=N−1,
and each choice i=0,...,N−1 define R=1_{i<s}, A=1_{i>=h}. The next state is
    s'=s+1−2R,
    u'=u+A+R−1,
    h'=i+1−R.                                      (1)
Indeed the admissible active size changes by A−R. This domain is closed under all choices: nonnegativity follows from the chosen type; if N'=N−1 then R=1,A=0 forces i<h<=N−1 and hence N>=2 and h'=i<=N−2. In all other cases 0<=h'<N' follows immediately. In particular every state has at least one outgoing choice and N'<=N+1.

Define the positive linear transition operator
    (Tf)(s,u,h)= sum_{i=0}^{N−1} f(s',u',h')
with (1). Its path counts include multiplicity if choices have the same next state. For x_0=(1,1,1),
    c_{m+1}=(T^m 1)(x_0).
This exact equality concerns suffix counts; it does not require the artificial compact paths to reproduce literal original prefixes. It is enough to count paths of (1). The accompanying diagnostic matches direct literal enumeration for n=1,...,10.

## 2. Explicit order-dependent tilted eigenfunction

For real parameters p,q>=0 define
    w_R=e^(−p), w_F=e^(p−q), z=e^q,
    W=s w_R+u w_F,
    B(h)=min(h,s) w_R+max(h−s,0) w_F,
    g_{p,q}(s,u,h)=exp(−q B(h)/W).
Here W>0 and e^(−q)<=g<=1. Put
    G_{p,q}(s,u,h)=exp(p s+q u) g_{p,q}(s,u,h).

Lemma. Uniformly over all states and all (p,q) in any fixed compact subset of [0,∞)^2,
    (T G_{p,q})/G_{p,q}
       = φ(q)(s e^(−p)+u e^(p−q))+O(1),             (2)
where φ(q)=(e^q−1)/q, with φ(0)=1.

Proof. Each choice in (1) multiplies the exponential part by w_i z^A, where w_i=w_R for i<s and w_F otherwise. Write B(i) for the corresponding cumulative weighted rank. All w_i are bounded above and below by positive constants on a fixed parameter compact set, so W is comparable to N. Changing s,u by bounded amounts changes W by O(1); also the cumulative numerator at h'=i+1−R in the new state differs from B(i) by O(1), because both the cutoff and the singleton boundary shift by at most one. Since both cumulative numerators lie between zero and their corresponding total W, their normalized ratios differ by O(1/N) (N'=N+O(1), and N,N' are positive; the finitely small N are covered by enlarging the constant). Hence
    g(s',u',h')=exp(−q B(i)/W)+O(1/N)
uniformly. The sum of the N errors, including the bounded weights, is O(1). The remaining sum is a left Riemann sum on the consecutive intervals [B(i),B(i+1)], of lengths w_i. The factor z is used exactly for intervals with i>=h. On each interval the derivative of exp(−q y/W) is O(1/N), and every interval length is bounded; total quadrature error is again O(1). The integral is
    ∫_0^{B(h)} exp(−q y/W)dy + z ∫_{B(h)}^W exp(−q y/W)dy
    = W φ(q) exp(−q B(h)/W).
This identity holds also at q=0 by continuity. Divide by g(s,u,h), bounded below uniformly on compact parameters, proving (2). ∎

Note that (2) is a uniform bounded-error statement for the **discrete** generator, not an assumption that last ranks are uniformly distributed.

## 3. Generating function comparison and exact blow-up time

Choose p(t),q(t) with zero initial conditions satisfying
    p' = e^(−p) φ(q),   q' = e^(p−q) φ(q).            (3)
They are smooth and increasing until blow-up. Let X=e^p and Y=e^q. Then
    X'=φ(log Y),  Y'=X φ(log Y),
    Y=(X²+1)/2.
Consequently the increasing solution X, starting at 1, has blow-up time
    τ = ∫_1^∞ 2 log((X²+1)/2)/(X²−1) dX.
Put v=(X−1)/(X+1). The integrand becomes
    [log(1+v²)−2 log(1−v)] dv/v.
Termwise integration (absolute convergence of the integrals of the power-series terms) gives
    τ = (1/2)∑_{k>=1} (−1)^(k+1)/k² + 2∑_{k>=1}1/k²
      = π²/24+π²/3 = 3π²/8.                         (4)
Moreover, as t↑τ, X,Y→∞ and p',q'→∞: indeed p'=(Y−1)/(X log Y) and q'=X(Y−1)/(Y log Y), each asymptotic to a positive constant times X/log X.

Define the extended-valued nonnegative exponential generating function for suffix counts
    F(t,x)=∑_{m>=0} (T^m1)(x) t^m/m!,
and G(t,x)=G_{p(t),q(t)}(x). For each T_0<τ we claim that there are finite positive constants a,b, independent of the state, such that
    a exp(p(t)s+q(t)u) <= F(t,s,u,h)
       <= b exp(p(t)s+q(t)u),  0<=t<=T_0.           (5)

Proof. The parameters and their first derivatives are bounded on [0,T_0]. The derivative in t of log g(t,x) is uniformly O(1): B(h)/W is a ratio of two linear forms in the counts, with bounded positive weights and bounded logarithmic derivatives. Combining (2) and (3),
    ∂_t log G = s p'+u q'+O(1)
              = (T G)/G+O(1)
uniformly on this time interval and all states. Thus for sufficiently large C depending only on T_0,
    G_+=e^(Ct)G has ∂_t G_+ >= T G_+,
    G_−=e^(−Ct)G has ∂_t G_− <= T G_−,
and both start identically at 1.

For completeness, comparison on this infinite locally finite graph requires no implicit uniqueness assumption. Integrating the supersolution inequality, iterating with the positive operator T and retaining nonnegative remainders yields G_+(t,x)>= every partial sum of F(t,x), hence >=F(t,x). For the subsolution fix an interval [a,a+h] within [0,T_0]. Uniformly there G_−(v,y)<=C_0 exp(P N(y)) for some P>=0. Every path from x of length j has N(y)<=N(x)+j and the number of such paths is at most (N(x))_j=N(x)(N(x)+1)...(N(x)+j−1), since (1) has N choices and increases N by at most one. Repeated integration of the subsolution inequality gives
    G_−(a+h,x) <= ∑_{j=0}^{k−1} h^j T^j G_−(a,x)/j!
       + C_0 exp(P N(x)) (N(x))_k (h exp(P))^k/k!.
For fixed x the remainder tends to zero if h exp(P)<1, because (N(x))_k/k! is polynomially bounded in k. Thus G_−(a+h)<=S_h G_−(a) where S_h=∑ h^j T^j/j!. Starting at a=0, take finitely many sufficiently short intervals and use positivity and S_h F(a)=F(a+h), the latter by nonnegative summation and the binomial theorem. This proves G_−<=F. Finally e^(−q)<=g<=1 with bounded q gives (5). ∎

The upper bound in (5) for x_0 proves
    limsup_m ((T^m1)(x_0)/m!)^(1/m) <= 1/τ.
A lower bound on F alone at fixed t would not imply a matching liminf of coefficients; we now prove it explicitly.

## 4. Reachable large reservoirs with factorial branching

There are constants s_*,u_*,m_*>0 and γ>0 such that for every sufficiently large integer b there is a family of paths from x_0 of length m_0=m_*+5b, all ending with
    s=s_*+b, u=u_*+b, h>=s,
and at least
    P_b >= γ^m_0 m_0!                                  (6)
distinct paths.

An explicit seed: take 40 fresh choices i=s (all ascend), giving s=41,u=1,h=41. Then take 15 repeated choices i=0 (the first is a nonascent, the next fourteen ascend because the cutoff is 0), giving s=26,u=15,h=0. One fresh choice i=s ascends and gives s_*=27,u_*=15,h=27; m_*=56.

For a block, start with s,u>=15 and h>=s. Choose a repeated rank from 0,...,floor(s/4)−1; this is a nonascent. In the new singleton reservoir of size s−1, choose a repeated rank from its upper half, which is an ascent since the previous cutoff was the first chosen low rank. The two steps decrease s by two and increase u by one. Now choose three fresh ranks, each specified by an offset within the current unseen reservoir. Choose the offsets respectively in its bottom, middle and upper thirds (split using floor(u/3), with the residual in the last third). The first fresh choice ascends since the cutoff is at most the singleton count, and the next two ascend because the singleton count has increased and the offsets strictly increase. Each fresh ascent keeps u unchanged and increases s by one, and the cutoff after it is at least the new s. The block therefore ends with both s and u increased by one. For s,u>=15 the product of available rank counts is at least a constant κ s²u³, with κ>0 absolute.

After b blocks the product is at least κ^b (b!)^5, since both reservoirs grow by one per block. The multinomial estimate (5b)!/(b!)^5<=5^(5b) and absorption of the fixed seed length polynomial into a fixed exponential give (6). The paths are distinct rank-choice strings in the exact graph. In particular we already obtain a positive lower bound on the factorial-scale growth constant, independently of any asymptotic conjecture.

## 5. Coefficient lower bound for every large length

Fix t with 0<t<τ. For the family of P_b prefix paths just constructed, sum their suffix EGFs, counting every prefix separately:
    Q_b(v)=∑_{prefix π} F(v,x_π)
          =∑_{m>=0} a_{b,m} v^m,
    a_{b,m}=(1/m!)∑_π (T^m1)(x_π).
All endpoints have s_b=s_*+b,u_b=u_*+b, although h may vary. By (5), uniformly for v in a compact neighborhood of t within (0,τ),
    log Q_b(v)=log P_b+s_b p(v)+u_b q(v)+O(1).        (7)
For the probability distribution on suffix lengths given by
    Pr(M=m)=a_{b,m} t^m/Q_b(t),
put
    d_b=t(s_b p'(t)+u_b q'(t))=D b+O(1),
    D=t(p'(t)+q'(t))>0.
Equation (7), evaluated at te^λ and at t, and Taylor's theorem on that compact neighborhood, give for sufficiently small |λ|
    log E exp(λ(M−d_b)) <= O(1)+O((b+1) λ²),
with constants depending on t but not b. Indeed p(te^λ), q(te^λ) are smooth with bounded second derivatives in λ. Taking λ=±c b^(−1/3) with a sufficiently small fixed c>0 and applying Markov's inequality, we obtain
    Pr(|M−d_b|>b^(2/3)) <= C_t exp(−c_t b^(1/3)).
In particular, for large b at least half the total weight lies in an interval of O(b^(2/3)) integers, and some such integer m satisfies
    a_{b,m} t^m >= Q_b(t)/O(b^(2/3))
                 >= P_b exp(p(t)s_b+q(t)u_b)/O_t(b^(2/3)).
The constants are positive; in the second inequality use (5). Since p,q>=0 we may drop the extra exponential factor for the lower bound.

For an arbitrary sufficiently large target length n (number of steps after x_0), choose
    b=floor((n−n^(3/4))/(5+D)).
Then m_0=m_*+5b and d_b=D b+O(1) imply m_0+m<=n and n−m_0−m=O(n^(3/4)) for the selected m above. Extend each path of length m_0+m to length n by choosing, for example, rank zero at every remaining step. This is always possible by closure of the domain, and injective because the common shorter length is fixed. Distinct prefixes count separately, even if they end at the same state. Thus
    (T^n1)(x_0)/n! >= (m_0! m!/n!) γ^m_0 t^(−m)/O_t(b^(2/3)).
Write δ=5/(5+D), so m_0/n→δ and m/n→1−δ. Since the leftover length is O(n^(3/4)), its lost log-factorial cost is O(n^(3/4) log n)=o(n). Stirling's formula consequently yields
    liminf_n (1/n)log((T^n1)(x_0)/n!)
      >= δ log γ − (1−δ) log t
         + δ log δ + (1−δ) log(1−δ).
Let t↑τ. By (3) and Section 3, D→∞ and δ→0. All the δ-dependent entropy and γ terms vanish, and the right-hand side tends to −log τ. Together with the upper bound in Section 3 this proves the full limit
    lim_n ((T^n1)(x_0)/n!)^(1/n)=1/τ.
Since c_{n+1}/(n+1)! = ((T^n1)(x_0)/n!)/(n+1), the asserted theorem follows.

## 6. Scope, evidence and remaining question

The literal published conjecture for the factorial-scale exponential constant is in EJC 29(4), P4.25, §5 p.19, after the discussion of the EGF ratios and Hadamard quotient. It specifies 8/(3π²), with a separate speculative stretched-exponential factor and unknown prefactor/power. The theorem here establishes the constant as an actual normalized nth-root limit and the EGF radius. It does not assert ratio convergence or a value of the subdominant exponent. No solution of the constant conjecture was found in the scoped searches on 3 December 2026 for the exact constant, title, 000-avoiding ascent-sequence asymptotics, or A202058; primary article and arXiv text retrieved, PDF screenshot attempted but unavailable. Final novelty/priority and independent persistent A/B remain pending.

The proof uses the source's exact compactification and the new bounded-residual exponential comparison, explicit ODE evaluation, and coefficient extraction. The diagnostic is supplementary and not needed for the theorem. A further natural question is the order of the singularity at τ and whether the original stretched-exponential prediction is correct.

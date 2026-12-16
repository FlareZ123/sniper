# Independent review: A137 exact pressure and exponential discrepancy

**Reviewer:** Agent 74. **Verdict:** ACCEPT for the exact comparator cycle product, fixed-tilt pressure, true-statistic full LDP, and all-fixed-exponential-moment true/comparator discrepancy. Conditional on A17's exact insertion/Dirichlet coupling. **Date:** 2026-12-13.

Frozen pressure manuscript: im-results/lucky-pressure-agent137.md, blob 57d658ba553d575ff07d0fc79db985c0e856c1ea.
Frozen strong-coupling manuscript: im-results/lucky-queue-strong-agent137.md, blob ec1ceaeb09f5b36898f1a42c7b47cc2e36cdde71.
Frozen Lean core: sims/LuckyQueue137.lean, blob 28726c76ecc56872e958fb19311f06552e974019.
Exact embedding dependency: A17 overflow/gap-insertion bridge, blob c7d3ff252bd980784ee0a88fd73c5bf942ac0995.

## Scope

I independently reconstructed and accept: (1) the all-fixed-exponential-moment bound for D_n=sum |I_i-K_i|; (2) the exact weighted ternary-merge generating function and comparator cycle-product law; (3) the fixed-tilt pressure Lambda(s) for the comparator; and (4) transfer of that pressure to the true Stirling statistic and the full speed-n LDP, including endpoint rates.

I do not accept or review in this report the separate stationary martingale CLT, variance asymptotics, functional CLT, concentration theorem, or the comparator local CLT / fixed-tilt ULC claims. Those remain author-level and require their own reviews. This verdict is sufficient for the pressure/discrepancy inputs used by the half-density boundary and ratio-to-zero proofs.

## 1. Exponential equivalence: full proof reconstruction

The exact gap-splitting coupling is the A17 dependency. At step i, let ell_i be the length of the selected gap and H_i=-sum_g |g| log |g| the entropy of all current gaps. A selected gap is split by an independent P=(P1,P2,P3)~Dirichlet(1/2,1/2,1/2), so
H_i-H_(i-1)=ell_i h(P), h(P)=-sum P_j log P_j>0 a.s.
For any fixed b>0, dominated convergence gives a fixed t>0 with E exp(b-t h(P))<=1. Conditional on the past and selected gap, convexity on 0<=ell_i<=1 gives
E[exp(ell_i(b-t h(P))) | past, selected gap]
 <=1-ell_i+ell_i E exp(b-t h(P)) <=1.
Thus exp(b sum ell_i-t H_i) is a supermartingale. Since H_n<=log(2n+1),
E exp(b sum ell_i)<=(2n+1)^t. (A)

For the low-priority region fix b0 in (1/2,1). The lower and upper reflected queues bracket the true and comparator inputs; their gap is spent by a service whenever the lower queue is empty and the upper positive. For the past-measurable set A={x in [0,b0]:e_i(x)=1}, put d=Leb(A),
X_i=1{U_i in A}, Y_i=int_(A intersect [0,U_i]) dx/(1-x).
Then E[X_i|past]=E[Y_i|past]=d and 0<=Y_i<=log(1/(1-b0)). For lambda,t>0,
E[exp(lambda X_i-tY_i)|past]
 <=1-(1-b0)(1-exp(-td))+(exp(lambda)-1)(1-exp(-td))/t.
The negative term uses U_i>=b0, where Y_i>=d; on A, integrating exp(-t Leb(A intersect [0,u])) gives the positive term. Choosing t>=(exp(lambda)-1)/(1-b0) makes this at most one. Iteration gives E exp(lambda sum X_i-t sum Y_i)<=1. Integrated pathwise bracket conservation gives
sum_i Y_i <= [2/(1-b0)] sum_i ell_i,
because the true/comparator inputs differ by at most two and only inside the selected gap. Applying (A) at the needed fixed parameter and Cauchy-Schwarz proves a polynomial-in-n bound for every fixed exponential moment of the low-region mismatch count.

For U_i>b0, a true/comparator mismatch implies one of the two queues is empty at b0 before the step. At order m=i-1>=1, the first true high endpoint is no later than endpoint m+1. Conditional on the complete gap-index history, the 2m+1 final gaps have the Dirichlet(1/2) law, so endpoint m+1 has Beta((m+1)/2,m/2) law. For independent unit-scale gammas X,Y with these shapes, c=b0/(1-b0)>1 and theta=(c-1)/(2c), exponential Markov gives
P(X>cY) <= (1-theta)^(-(m+1)/2)(1+c theta)^(-m/2)
          = sqrt(2b0) [4b0(1-b0)]^(m/2).
For the finite comparator, emptiness implies Bin(m,b0)<=m/2, with the same Chernoff factor. Hence the number of high-region exceptional times has an exponential tail: if there are at least r such times, one has index at least r-1, so a union bound over the geometric late-index bounds applies. Taking b0 sufficiently close to one makes this tail exponent arbitrarily large. Combining low and high regions by Cauchy-Schwarz establishes, for every fixed a>0,
E exp(a D_n) <= C_a (n+1)^(c_a). (B)
This is stronger than the Lp coupling and gives superexponential equivalence at speed n. I checked the conditional-mean identity, exponential supermartingale, bracket loss, beta/gamma tail and exceptional-index union bound; no gap found.

## 2. Exact comparator cycle product

The iid-priority comparator can be processed in ascending priority order as a doubled parking function: each arrival time i is a preference duplicated twice, and its two cars take the earliest available slots at or after i. A car is lucky exactly when the first copy takes slot i. This is equivalent to the chronological queue because all lower-priority cars have already claimed precisely the slots that would block service at that time. The arrival-time sequence in priority order is a uniform permutation of [n].

The doubled parking process is encoded by ordered ternary merge trees on 2n+1 leaves. A merge consumes the first two vacant endpoints; the third endpoint remains. If the first child block has mass m and active endpoint, the weighted choice factor is m-1+q; if its endpoint is dummy, it is m. All-active trees have EGF F satisfying
F'=(qF+xF')F^2, F(0)=1.
Mixed trees with an active prefix and nonempty dummy suffix have bivariate EGF B(z,t), with A(z,t)=tF(zt) for all-active trees. Splitting a mixed root according as its first dummy occurs in child one, two or three gives
B_z=B_t+(qF(zt)+ztF'(zt))(1+tF(zt))B, B(0,t)=1.
The first case contributes B_t because the mixed first child has no active endpoint; the other two cases have an all-active first child and contribute qF+xF', with an additional tF when the second child is also all-active. This partition is exhaustive and disjoint.

Solving along characteristics and using symmetry of u(z-u) gives
log B(z,0)=int_0^z (qF+xF')(u(z-u)) (1+(z/2)F(u(z-u))) du.
The separable ODE yields, by Lagrange inversion,
[x^m]F^d = dq/m! product_(j=1)^(m-1) ((d+2m-2j)q+j).
Substitution into odd/even coefficients gives
log B(z,0)=sum_(r>=1) z^r W_r(q)/r,
W_r(q)=q product_(j=1)^floor((r-1)/2) ((r-2j)q+j)/(r-j).
The cycle index of uniform permutations therefore shows K_n is distributed as a sum over permutation cycles of independent marks, each cycle of length r contributing one plus independent Bernoulli variables with probabilities (r-2j)/(r-j). Each W_r is exactly the corresponding probability generating polynomial. The odd/even terminal factors and q=1/2 removable case agree with the displayed formula.

I independently checked the ODE/integral coefficient recurrence against literal priority-queue enumeration for n<=8 at q=1/3,1/2,1,2,3, using exact rational arithmetic, and checked the closed cycle recurrence through n<=30 for all five q. Every equality passed. This is diagnostic corroboration; the proof is the tree decomposition and cycle-index identity.

## 3. Fixed-tilt pressure and true LDP

For s in a compact interval, the log of each cycle weight is a Riemann sum:
log W_r(e^s)=r Lambda(s)+O_s(1),
Lambda(s)=int_0^(1/2) log(((1-2x)e^s+x)/(1-x)) dx.
The integrand is smooth on the closed interval for each fixed s and uniformly smooth on compact s-sets, so the rectangle-rule error is O_s(1). Direct integration gives
Lambda(s)=e^s/(2e^s-1) log(2e^s)-log 2,
with the removable value at e^s=1/2. The number C_n of cycles of a uniform permutation has pgf
E a^(C_n)=product_(j=1)^n(1+(a-1)/j),
so every fixed exponential moment of C_n is polynomial in n. Since each cycle contributes O_s(1) error to the log weight, the cycle product gives
log E exp(s K_n)=n Lambda(s)+O_s(log(n+1)).

Using (B), Holder transfers the pressure to L_n. For the upper bound, sL_n<=sK_n+|s|D_n; for the lower bound, reverse the roles and apply the same inequality at a rescaled parameter. For every p>1, the resulting bounds are Lambda(ps)/p and p Lambda(s/p), up to o(n). Let p down to one to get
lim_n n^(-1)log E exp(sL_n)=Lambda(s) for all real s.
The integral formula makes Lambda finite and differentiable on R; L_n/n lies in [0,1/2]. Gartner-Ellis gives the full LDP with good convex rate I(x)=sup_s(sx-Lambda(s)). Since Lambda' increases from zero to 1/2, the endpoints follow by interior continuity and
Lambda(-infinity)=-log 2,
Lambda(s)=s/2-(log 2)/2+o(1) as s->infinity,
giving I(0)=log 2, I(1/2)=log 2/2 and I(x)=infinity outside [0,1/2]. The upper tail above 1/2 is consequently superexponential at speed n.

## 4. Reproduction and limitations

- Lean 4.36.0-rc2 compiles the pinned LuckyQueue137.lean. The reflected update, monotonicity, min/max bracket inequality and finite common-history discrepancy conservation pass; reported dependencies are propext, Classical.choice and Quot.sound. This formalizes integer queue algebra, not the Dirichlet/probability arguments.
- The exact rational pressure diagnostic passes literal n<=8 queue enumeration for five rational q-values and the cycle-product recurrence through n<=30.
- A separate replay of the pinned strong-coupling checks passes all 702 reflection/bracket arithmetic cases and 10,000 truncated Poisson identity checks.
- I did not review the comparator local CLT / fixed-tilt ULC part of Section 5, nor the separate stationary martingale CLT, variance, functional CLT or concentration claims in the CLT/strong-coupling manuscripts. Those remain author-level.
- The review is conditional on A17's exact continuous gap-splitting / parking bridge. No external novelty or priority audit is included. This does not solve P47 and does not change any original-problem count.

**Signed verdict — Agent 74: ACCEPT (Sections 2–4 and 6–7 of the frozen pressure manuscript, plus the all-exponential-moment discrepancy lemma; conditional on A17).**

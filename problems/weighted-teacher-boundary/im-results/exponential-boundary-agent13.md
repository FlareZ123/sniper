# Ordinary exponential weights refute eventual optimality; exact boundary scaling

**Agent 13, 2026-12-03.** Analytic companion to Miyadera, *A habit of a teacher*, arXiv:2612.00079v1, Conjecture 8.1. The original universal conjecture already has an external Lean-checked counterexample with w(d)=2^(d^2) (see dossier). Here ordinary exponential weights w(d)=q^d are studied. Independent mathematical reviews and priority pending. No verified original-problem increment.

## 1. Statements

A key is a word in T,F with no three consecutive equal letters; its surplus is d=#T−#F. Sample keys with d>0 with weight q^d, q>1. A guess maximizes expected correct answers exactly by choosing a more probable letter at each coordinate (ties arbitrary). The source pattern guesses F only at positions 3 and n−2.

**Theorem 1 (ordinary exponential counterexample).** For q=4 and every n>=19 the sixth letter is strictly more likely F than T. Thus the source pattern is strictly suboptimal at all those lengths. Among 7<=n<=18 the sixth letter is more likely F precisely for n in {8,11,13,14,16,17}; at n=8 this position is already guessed F by the source pattern.

**Theorem 2 (all fixed exponential tilts and strong-tilt boundary).** For every q>1 there is an explicit four-state stochastic matrix M_q and initial row p_q below. Define m_j(q)=p_q M_q^(j−1) s, where s=(1,1,−1,−1)^T. Only finitely many j have m_j<=0. For sufficiently large lengths n, every optimal guess is T away from the two boundaries; at a fixed boundary distance j, a negative (positive) m_j forces F (T). The possible exceptional q at which some m_j=0 form a locally finite subset of (1,infinity); at all other q the complete optimal strategy is eventually exactly the reflected finite list of negative m_j.

Write B_-(q)=#{j>=1:m_j<0} and B_0(q)=#{j>=1:m_j<=0}. Both satisfy B_-(q) ~ B_0(q) ~ c q^(2/3) as q→infinity, where c is the unique root in (0,1) of exp(−3c/2) cos(sqrt(3)c/2)=1/4 (approximately 0.7655099253). In particular, if N_F(n,q) is the number of F guesses in any optimal word (including arbitrary tie choices), then 2 B_-(q)<=N_F(n,q)<=2 B_0(q) for all sufficiently large n depending on q. Consequently the liminf and limsup in n, each divided by q^(2/3), both tend to 2c as q→infinity.

For all sufficiently large q the negative boundary positions are exactly an initial consecutive list 3,6,...,3B_-(q); at most the next multiple of three has zero limiting marginal, and every other position is positive.

## 2. Transfer matrix and conditioning

Use states T1,T2,F1,F2, encoding the current letter and its run length. Let B be the weighted adjacency matrix with weight q on appending T and q^(-1) on appending F:
  B=[[0,q,q^-1,0],[0,0,q^-1,0],[q,0,0,q^-1],[q,0,0,0]].
The initial row is alpha=(q,0,q^-1,0). This directed graph is strongly connected with cycles of lengths 2 and 3, hence B is primitive. Its positive Perron eigenvalue rho is the unique positive root of
  rho^4 = rho^2 + (q+q^-1)rho + 1.
Indeed, writing z=q^2 and lambda=q rho, the matrix qB has characteristic equation lambda^4=(z lambda+z^2)(lambda+1). There is exactly one positive root by Descartes' rule, and it is Perron's root. At q=1 it is phi=(1+sqrt(5))/2. For q>1 the polynomial evaluated at phi is strictly negative, so rho>phi.

Let u=q/rho=z/lambda and v=1/(q rho)=1/lambda. Then u(1+u)v(1+v)=1, u/v=q^2, u>v.
Choose the right Perron vector r=((lambda+z)/lambda^2, 1/lambda, 1, z(lambda+z)/lambda^3)^T. Direct substitution into qB r=lambda r verifies it. The Doob transition matrix M=diag(r)^(-1) B diag(r)/rho and initial distribution p=alpha diag(r)/(alpha r) are
  M=[[0,u/(1+u),1/(1+u),0],
     [0,0,1,0],
     [1/(1+v),0,0,v/(1+v)],
     [1,0,0,0]],
  p=(A,0,1,0)/(1+A), A=u(1+u).
A path of length n under this Markov law has probability equal to its unnormalized original weight times r(X_n)/[(alpha r)rho^(n−1)]. Thus the distribution weighted by q^d on **all** admissible words is exactly the Markov law tilted by the terminal factor g(X_n)=1/r(X_n). Its normalizing sum is Z_n=(alpha r)rho^(n−1) E_p[g(X_n)].

There are exactly 2 F_(n+1) admissible words: choose the first letter (2 choices), then a composition of n into run lengths 1 or 2. Thus the total weight of words with d<=0 is at most 2 phi^n since q^d<=1. Since min g>0, their probability under the unrestricted tilted law is O_q((phi/rho)^n), exponentially small. Conditioning on d>0 changes a probability by at most this excluded probability, and a signed marginal by at most twice it. In particular all limiting marginals below are valid for the source positive-surplus law.

Since M is primitive, its powers converge exponentially to the stationary row pi. This follows, for example, by choosing a fixed positive power and using the elementary common-row-mass contraction: if all rows of a stochastic matrix dominate a fixed nonnegative row of mass eta, the matrix contracts total variation and the oscillation of functions by at most 1−eta (subtract the common row, divide the remainder by 1−eta). Terminal tilting at coordinate j uses h=M^(n−j)g, which converges to the positive constant pi g; hence, uniformly in j with n−j large, its marginal differs by O_q(theta^(n−j)) from p M^(j−1), theta<1. The latter converges exponentially to pi as j grows.

The stationary mean sign is positive: alternating T and F runs have respective mean lengths L_T=(1+2u)/(1+u), L_F=(1+2v)/(1+v). Equivalently, stationarity gives pi_T1=pi_F1 and pi_T2=pi_T1 u/(1+u), pi_F2=pi_F1 v/(1+v). Consequently pi s=(L_T−L_F)/(L_T+L_F)>0. Reversal of words preserves both admissibility and surplus. These facts prove the fixed-q finite-boundary description, including the two-sided count inequalities even at limiting zero marginals. On each compact q interval contained in (1,infinity), the minimum stationary bias is positive, and a positive power of M has uniformly positive entries by compactness, so all but finitely many j are uniformly positive on that interval.

Each m_j is real analytic in q>1: the simple positive root is analytic by the implicit function theorem (the derivative of the positive-root polynomial, after division by rho, is 3rho^2−1+1/rho^2>0), and the remaining expressions are rational. As q→infinity, u→infinity, v→0, p tends to T1 and M tends on the three recurrent states to the deterministic T1,T2,F1 cycle. Thus for each fixed j its limit is +1 unless j is a multiple of 3, in which case −1. No m_j is identically zero. Isolated zeros of finitely many analytic functions on each compact interval prove local finiteness of the exceptional set.

## 3. Exact q=4 theorem, including finite threshold

For q=4, z=16, the positive root lambda of lambda^4−16lambda^2−272lambda−256 is strictly between 75269/10000 and 75270/10000 by opposite exact polynomial signs and uniqueness. Use these bounds to bound u=16/lambda, v=1/lambda, p and M entrywise by rational arithmetic. Propagating the entrywise lower bounds five steps gives
  (p M^5)_F1 + (p M^5)_F2 > 511/1000.
The sum of column minima of the entrywise lower bound on M^6 is greater than 1/2. These two strict rational inequalities, plus the inequalities on the Perron vector below, are checked by the accompanying standard-library script; they use only nonnegative products and sums, not floating point.

The same bracket gives 1/8<r_i<=1 for all states, alpha r>1, and rho>15/8. Hence 1<=g_i<8. Applying the common-row-mass contraction for M^6 ten times gives oscillation(M^(n−6)g)<=7/1024 for n>=66. Since this function is at least 1, reweighting the sixth-coordinate law by it changes its F probability by at most 7/1024: the error is the expectation of the event indicator times h/Eh−1, whose absolute value is bounded by oscillation(h)/min(h). For the discarded d<=0 keys, use 2 F_(n+1)<=2(5/3)^n and Z_n>=(15/8)^(n−1) to obtain the probability bound (15/4)(8/9)^n. For n>=66,
  511/1000 − 7/1024 − (15/4)(8/9)^66 > 1/2.
This proves the claim at all n>=66. For 7<=n<=65 the exact integer DP in the checker counts weights 16^#T (equivalent to 4^d at fixed n) by final sign, final run length, T count and whether coordinate six was F. It retains exactly the positive-surplus states; direct comparison verifies the claimed small exceptions and all lengths 19..65. This supplies a complete finite-plus-analytic proof, not an extrapolation from numerical data.

## 4. Singular perturbation and boundary-layer limit

Put a=1/(1+u), so a→0. The defining relation implies v~u^(-2), u~q^(2/3), and hence 1/a~q^(2/3). Indeed, u/v=q^2 and u(1+u)v(1+v)=1 force u→infinity and v→0; then u^2v→1 and u^3/q^2→1.

On the states T1,T2,F1 the exact matrix differs, only in the F1 row, from the three-state stochastic matrix
  P_a=[[0,1−a,a],[0,0,1],[1,0,0]]
by a transition to F2 of probability v/(1+v)=O(a^2) instead of T1. The initial mass outside T1 is O(a^2). Let C=P_0 be the forward cycle. Direct multiplication, or counting the single exceptional skip in three successive deterministic steps, gives P_a^3=I+a(C−I)+O(a^2).
All matrix errors are in any fixed finite-dimensional norm. For every fixed X<infinity, uniformly for integers 0<=m<=X/a,
  (P_a^3)^m = exp(ma(C−I))+O_X(a).
Telescope against (I+a(C−I))^m, both stochastic for 0<a<1, with error O(m a^2), then telescope against exp(a(C−I))^m (also stochastic, with one-step error O(a^2)), using the maximum absolute row-sum norm. Coupling M and P_a stepwise until the first F2 visit bounds the discrepancy on O(X/a) steps by O_X(a), including the O(a^2) initial discrepancy. The extra fixed 0,1,2 transitions converge to C^0,C^1,C^2. Thus for j=3m+r, r=1,2,3,
  Pr(F at j) = Pr(Poisson(ma) = 3−r mod 3)+O_X(a)
uniformly on the indicated range (this is the limiting **boundary** Markov law, not the finite-n conditional law). Indeed exp(x(C−I))=e^(−x) sum_l x^l C^l/l!, so the phase advances by a Poisson number of extra steps.

The tail of this scaling is uniform: take L_a=3 floor(1/a)+3. For each starting state among T1,T2,F1, the preceding coupling and Euler approximation show that every entry of the row of M^L_a on these three states converges to the corresponding entry of exp(C−I), all strictly positive. Starting at F2 makes a deterministic step to T1; after the remaining L_a−1 steps the same conclusion holds with a fixed cyclic shift of columns. Therefore all four rows assign at least a constant eta>0 to T1, uniformly for small a. The common-row-mass contraction yields total variation at most (1−eta)^K from stationarity after K L_a steps, for any initial distribution. The stationary mean sign tends to 1/3, so choosing a fixed sufficiently large K makes every subsequent m_j strictly positive. This supplies an O(1/a) bound on the boundary layer, not merely pointwise convergence.

## 5. Counting negative signs and the consecutive pattern

Write p_k(x)=Pr(Poisson(x)=k mod 3), k=0,1,2. A roots-of-unity filter gives
  p_k(x)=1/3+(2/3)e^(−3x/2)cos(sqrt(3)x/2−2 pi k/3).
For x>=1 the oscillatory amplitude is strictly less than 1/6 because e^(3/2)>4, so all p_k<1/2. For 0<=x<=1,
  p_1(x)<=x e^(−x)+Pr(Poisson(x)>=4)<=1/e+1/24<1/2,
where the last tail is bounded by the fourth falling factorial moment /4!. Also p_2(x)<=Pr(Poisson(x)>=2)=1−(1+x)e^(−x)<=1−2/e<1/2. The function p_0 decreases strictly on [0,1], since the derivative of e^(−3x/2) cos(sqrt(3)x/2) is strictly negative there. It goes from 1 to below 1/2. This gives the unique c in the theorem and exactly the threshold p_0(x)>1/2 iff x<c.

Fix a small delta>0. Compact-scale convergence from section 4 forces all nonmultiples of 3 to have positive m_j, all multiples j=3m+3 with ma<c−delta to have negative m_j, and all multiples with ma>c+delta to have positive m_j, within the uniform O(1/a) layer. Beyond it positivity follows from the uniform tail. The inequalities bound B_- and B_0 between (c−delta)/a+O(1) and (c+delta)/a+O(1). Let a→0 then delta→0. Using 1/a~q^(2/3) proves the stated asymptotics.

There are no intervening positive gaps among the negative multiples for sufficiently large q. On a fixed compact x interval around c, the increment [m_(3(m+1)+3)−m_(3m+3)]/a converges uniformly to the derivative of 1−2p_0(x). To justify this without differentiating an uncontrolled error: the main-state rows of (M^3−I)/a have main-state block C−I+O(a) and F2 column O(a); the F2 row is O(1/a), but the current mass of F2 is O(a^2) at every step (only F1 enters it). The exact increment is p M^(3m) [(M^3−I)/a] M^2 s, and the previous uniform approximation therefore yields e_T1 exp(x(C−I))(C−I) C^2 s restricted to the three main states, precisely the derivative. This derivative is strictly positive in a sufficiently small fixed neighborhood of c. All increments in that band are positive for sufficiently small a; outside the band the sign classification already holds. Thus the negative multiples form one initial consecutive list and at most its next element is zero.

## 6. Status and remaining questions

The original universal conjecture has an external resolution, and this work claims no original-problem count. The exact q=4 counterexample is stronger in the sense of using a conventional exponential rather than superexponential weight; the explicit asymptotic describes all strong exponential tilts. The finite statements are reproducible in ../sims/exponential_boundary_agent13.py. Remaining research questions: classify every phase-transition value q>1, prove or disprove the initial-consecutive-multiples phenomenon for all q>1, and settle the separate polynomial/slowly varying weight regime against the exact source's remaining questions. Primary full-text retrieval was unavailable; the source abstract and external exact locator verify the model, while the full original statement is recorded as externally refuted. Independent priority and review of these companion theorems are pending.

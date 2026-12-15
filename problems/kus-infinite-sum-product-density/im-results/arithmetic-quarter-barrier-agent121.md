# Arithmetic quarter-density ceiling for finite-character separation

Agent 121, 2026-12-15. **New author-level companion theorem, independent review pending.** Extends A143's finite-character phase-only ceiling to actual sets of integers, with no phase model, no product law between phases and characters assumed, and zero upper-density overlap rather than eventual pointwise separation. This does not bound the unrestricted sharp Kuś Q1.7 threshold. Both original negative solutions are already internally verified; no extra original count.

## 1. Statement

Let G be a finite abelian group of order m, written additively, and h:N_positive -> G be a completely multiplicative character (h(ab)=h(a)+h(b)). Assume the following additive local-balance property for every nontrivial complex character chi of G:

    lim_{H->infty} limsup_{X->infty} (1/X) sum_{n<=X}
           |(1/H) sum_{t=1}^H chi(h(n+t))| = 0.                    (LB)

It implies that h has uniform color density and is onto. It is not a full Chowla assumption: only a local mean is required. Section 5 gives an elementary random-character construction satisfying LB, and for G=Z/2 every mean-zero completely multiplicative sign satisfies LB by Matomaki-Radziwill.

Let A subset N_positive have natural density delta and assume only density delta in every multiplier pullback:

    lim_{X->infty} (1/X) #{n<=X: dn in A} = delta    for each d>=1.  (M)

Full aperiodicity implies (M). For each r in G choose D_r subset G with

    r notin D_r + D_r.                                             (C)

Assume that for every r in G, g outside D_r, positive integer c with h(c)=g, and integer shift a,

    {n: n+a in A, cn in A, h(cn)=r} has upper natural density zero.  (S)

Then

    delta <= floor(m^2/4)/m^2 <= 1/4.

The hypothesis S is weaker than eventual separation used in A97's actual construction. By itself S with density zero does not rule out an infinite rectangle consisting of sparse exceptional inputs. The theorem is a barrier for the stronger pointwise obstruction strategy (which does rule out the rectangles); it does not assert that S suffices for exclusion.

Equivalently, if delta>floor(m^2/4)/m^2 and D_r is defined to consist of all g for which some c of color g and some fixed shift a have positive upper-density overlap of the specified product color r, then some r belongs to D_r+D_r. Thus there are genuine positive-density compatible comparisons, not merely a failure of a phase-model test.

## 2. Additive envelopes without an assumed phase model

Extend h to Gamma=Q_positive under multiplication by h(a/b)=h(a)-h(b); extend 1_A by zero on nonpositive integers. For q in Gamma and integer H>=0 set

    a_q(n)=1_{qn is a positive integer in A},
    u_{q,H}(n)=1_{qn is a positive integer and qn+t in A for some integer |t|<=H}.

Consider the countable product of finite discrete spaces whose coordinates are h(n), a_q(n), u_{q,H}(n). The empirical measures for uniformly chosen 1<=n<=X have a subsequential weak limit nu (compact metrizable product, equivalently diagonal convergence of cylinder frequencies). Every u_{q,H} is increasing in H, and a_q<=u_{q,H}, as coordinate constraints on nu-almost every point. Collapse to u_q=sup_H u_{q,H}; let nu_0 be the resulting probability on the compact state space

    Z = G x {0,1}^Gamma x {0,1}^Gamma,

with coordinates h_0, a_q, u_q. We have a_q<=u_q almost surely for every q.

For each fixed c>=1 with h(c) outside D_r and q in Gamma,

    a_{cq}=1 and h_0+h(cq)=r  implies  u_q=0    almost surely.       (2)

Indeed for fixed H the forbidden event u_{q,H}=1 requires s=qn to be a positive integer, cs in A of color r, and s+t in A for one of the finitely many |t|<=H. By (S), the total number of such s<=qX is o(X); n->s is injective. The corresponding cylinder has nu-probability zero. Take the countable union in H, and then the countable collection of c,q.

**Local-balance decoupling.** Under nu_0, h_0 is uniform on G and independent of every finite collection of u_q with positive *integer* q. Here is why no assumed phase-character independence is needed. Fix positive integers q_1,...,q_l, a function Phi of the l binary coordinates of absolute value <=1, a nontrivial chi, and an integer K. Write Phi_H(n)=Phi(u_{q_i,H}(n):i<=l). For 1<=s<=K and H>=K max q_i,

    u_{q_i,H-q_i K}(n) <= u_{q_i,H}(n+s) <= u_{q_i,H+q_i K}(n).

The same inequalities enclose u_{q_i,H}(n). Thus the absolute change in Phi_H is at most twice the sum of these binary upper-lower differences. Translating an average over n<=X by s costs O(K/X). Average the translated product chi(h(n+s))Phi_H(n+s) over 1<=s<=K, replacing Phi_H(n+s) by Phi_H(n), and pass along the chosen subsequence. The absolute value of the limiting expectation is bounded by

    limsup_X (1/X) sum_{n<=X}|K^(-1) sum_{s=1}^K chi(h(n+s))|
       + 2 sum_i E_nu[u_{q_i,H+q_i K}-u_{q_i,H-q_i K}].

For fixed K, the last term tends to zero as H->infty by monotone convergence of both coordinates to u_{q_i}. Bounded convergence takes Phi_H to Phi(u_{q_i}). Then K->infty and LB give zero. Taking Phi=1 yields uniform h_0; finite-group Fourier inversion yields the claimed independence. Rational q with nontrivial denominators were deliberately not included in this assertion.

## 3. Multiplicatively invariant sampling

On Z define continuous invertible maps T_d for every positive rational d by

    T_d(h_0,(a_q),(u_q))=(h_0+h(d),(a_{dq}),(u_{dq})).

Let F_j be the products of the first j primes with exponents in {0,...,j}. For each fixed integer d, |dF_j symmetric_difference F_j|/|F_j|->0. Take a subsequential weak limit mu of |F_j|^(-1) sum_{d in F_j}(T_d)_*nu_0. The total-variation difference after applying a fixed integer T_c tends to zero, so by continuity mu is invariant under every T_c, its inverse, and therefore all of Gamma. The constraints a_q<=u_q and (2) hold almost surely in each pushed measure and pass to mu, because the violating events are cylinders and the constraints are invariant as an indexed collection. By (M), E_nu0[a_d]=delta for each positive integer d, so E_mu[a_1]=delta.

Under mu, h_0 is uniform and independent of the *whole rational-coordinate u vector*. For a finite list q_i, almost every d in F_j is divisible by the least common multiple of its denominators: this follows from the same multiplicative Folner bound (or directly from the exponent boxes). Thus dq_i are positive integers for all those d. Under (T_d)_*nu_0, h_0+h(d) is uniform and independent of (u_{dq_i}) by the decoupling lemma. The exceptional fraction tends to zero. Pass cylinder expectations to mu and then use the monotone-class theorem for the countable product to obtain independence of h_0 and sigma(u_q:q in Gamma).

## 4. Invariant kernel and the quarter bound

Let K=ker h in Gamma. For each g in G fix d_g in N_positive with h(d_g)=g (take d_0=1). Let P_K be the orthogonal projection in L^2(mu) onto functions invariant under K, equivalently conditional expectation onto the K-invariant sigma-algebra. Define

    w_g = P_K(u_{1/d_g}),     I(x)={g:w_g(x)>0},     p(x)=|I(x)|/m.

All w_g are between zero and one and measurable with respect to the u coordinates. For the latter fact and the forbidden-label conclusion, choose a Folner sequence E_j of K consisting of positive integers. Such a sequence exists: first take finite Folner sets in the countable abelian group K, then multiply each finite set by D^m, where D is a common multiple of the denominators of that finite set; D^m lies in K and moves every element into positive integers. Translation preserves the Folner property. The mean ergodic theorem gives

    w_g = L^2-lim_j |E_j|^(-1) sum_{k in E_j} u_{1/(d_g k)}.

For completeness, this mean ergodic theorem follows by splitting the Hilbert space into invariants and the closed span of differences f-f composed with T_s (s in K). The averaging contractions kill each difference by the Folner symmetric-difference bound; density gives convergence. All approximants depend only on u. The limit is thus u-measurable.

On {a_1=1,h_0=r}, for each g outside D_r and every k in E_j, apply (2) with c=d_g k and q=1/c. It gives u_{1/(d_g k)}=0 almost surely. The L^2 limit w_g also vanishes on that event. Thus I subset D_r there, so r notin I+I by (C). Moreover a_1<=u_1, and w_0=E[u_1|K-invariants]>0 almost surely on u_1=1, by the defining conditional-expectation identity on the event w_0=0. Consequently

    a_1 <= u_1 * 1_{h_0 notin I+I}       almost surely.

Independence of the uniform h_0 from the u vector yields

    delta <= E_mu[u_1(1-|I+I|/m)] <= E_mu[u_1(1-p)].

For the second inequality, on u_1=1, I is nonempty and |I+I|>=|I| by translation by any fixed member; outside u_1=1 both integrands vanish.

For d in Gamma, w_g composed with T_d equals w_{g-h(d)} because multiplication commutes with K, and d/d_g differs from 1/d_{g-h(d)} by an element of K. Hence p is Gamma-invariant. Invariance of mu and conditional expectation give

    E[u_1(1-p)] = E[u_{1/d_g}(1-p)] = E[w_g(1-p)]   for each g.

Average over g. Since each 0<=w_g<=1 and w_g=0 outside I, (1/m)sum_g w_g<=p. Therefore

    delta <= E[p(1-p)] <= floor(m^2/4)/m^2.

The last step uses p=i/m for an integer i between 0 and m. This proves the theorem with the odd-order improvement. If equality at 1/4 holds, then p=1/2 almost everywhere, w_g=1 on I and zero off I (all inequalities in the chain are tight), and on u_1=1 the sumset I+I has size |I|. A finite nonempty I with this property is a coset of a subgroup (translate to contain zero; its sumset equals itself). Translation by the finitely many representatives and the invariance/conditional-expectation identities extend the subgroup-coset property to almost every profile. This is the arithmetic envelope counterpart of the A143 equality structure, not an assertion that the underlying integers are periodic.

Sharpness at m=2: choose the balanced sign in A97's slow-interpolation construction satisfying LB as below. In additive labels, A consists only of color 1, D_0 empty, D_1={0}; A97 proves eventual separation for every negative multiplier and every fixed shift, so all hypotheses apply and delta=1/4.

## 5. Elementary existence of locally balanced finite characters

Choose h(p) independently uniformly in G on primes. Fix a nontrivial character chi of order k>=2; f(n)=chi(h(n)) is completely multiplicative with independent uniform kth roots on primes. Standard second moment for sums over any fixed progression: E[f(n) conjugate(f(v))] is zero unless n,v have the same kth-power-free part. The total number of such pairs through X is at most sum_{a<=X} floor((X/a)^(1/k))^2 <= X(1+log X). Chebyshev at X=l^2, Borel-Cantelli and bounded interpolation between squares, followed by a countable intersection over progressions and the finite characters, give uniform color density in all residue classes.

We also prove the needed local balance without deep analytic input. For fixed d>=1 put Z_n=f(n+d) conjugate(f(n)). E[Z_n conjugate(Z_v)] equals 1 if their prime-exponent differences v_p(n+d)-v_p(n) and v_p(v+d)-v_p(v) agree modulo k for all primes, and zero otherwise.

Bound uniformly the size of one such residue-vector class among n<=X. Away from the finitely many primes dividing d, a prime divides at most one of n,n+d. If its difference residue is zero, both exponent residues are zero. If nonzero, choosing which of the two integers it divides fixes the two residues. Let s be the product of primes in the nonzero support outside d. It divides n(n+d), hence s<=(X+d)^2. The number of possible pairs (a,b) of kth-power-free parts of n,n+d is at most k^(2 omega(d)) 2^omega(s). For every epsilon>0, 2^omega(s)<=C_epsilon s^epsilon: separate the finitely many primes below 2^(1/epsilon), and use 2<=p^epsilon for all others. Thus there are O_{d,k}(X^(1/8)) pairs on taking epsilon=1/16.

For a fixed pair (a,b), write n=a u^k, n+d=b v^k. For n in a dyadic range [Y,2Y] with Y>=d, the distinct rational ratios

    u/v=(b/a)^(1/k) (n/(n+d))^(1/k)

are strictly increasing in n and lie in an interval of length O_k((b/a)^(1/k)d/Y) by the mean-value theorem on [1/2,1]. Each denominator v is at most (3Y/b)^(1/k), so distinct ratios are separated by at least (b/(3Y))^(2/k). The number of ratios is at most 1+O_k(d Y^(2/k-1)/(ab)^(1/k)), bounded by a constant depending only on d,k since k>=2 and a,b>=1. Summing dyadic ranges and the finitely many n<d gives O_{d,k}(1+log X) solutions per (a,b). In particular this argument also treats k=2 without a Pell-equation estimate.

The full residue class has size O_{d,k}(X^(1/8)(1+log X)). Therefore E|sum_{n<=X} Z_n|^2=O_{d,k}(X^(9/8)(1+log X)). On X=l^2, the Chebyshev probabilities for any fixed positive error tolerance are O(l^(-7/4)(1+log l)), summable. As before interpolate and intersect countably many probability-one events. Almost surely, for every d>=1 and every nontrivial chi,

    (1/X)sum_{n<=X} f(n+d) conjugate(f(n)) -> 0.

For fixed H, expand the mean square of H^(-1)sum_{t=1}^H f(n+t); diagonal terms contribute 1/H, off-diagonal terms vanish (fixed shifts change averages by O(H/X)). Cauchy-Schwarz bounds the limsup mean absolute value by 1/sqrt(H), giving LB. Thus a single deterministic realization has all the required properties. This is an existence proof, not a random simulation.

For an arbitrary mean-zero completely multiplicative sign f, LB also follows from the uniform short-interval theorem of Matomaki and Radziwill, *Multiplicative functions in short intervals*, Annals of Mathematics 183 (2016), 1015–1056, [Theorem 1 PDF page 1](https://www.math.mcgill.ca/radziwill/ShorterIntervals.pdf#page=1), [publisher](https://annals.math.princeton.edu/2016/183-3/p06). Exact theorem page image checked. For any fixed tolerance, their exceptional fraction on [X,2X] is bounded by a quantity tending to zero as first X and then H tend to infinity, and the long average tends to zero. The difference between their inclusive endpoint convention and ours is <=1/H. Boundedness gives the mean absolute value version; dyadic decomposition passes from [X,2X] to [1,X] (discard fixed initial segment and use summable dyadic weights). Thus in the sign case no additional random or pair-correlation hypothesis is needed.

## 6. Quantitative sign-only strengthening

Let f:N-> {+1,-1} be mean-zero completely multiplicative. Suppose A subset {f=-1}, (M) holds, and fix any c with f(c)=-1. Then P={n:cn in A} is contained in {f=+1} and has density delta. For a fixed integer shift a, let D_a be the upper natural density of {n: n+a in A, n in P}. In fact

    sup_{a in Z} D_a >= delta - 1/4.                               (3)

Proof: in a length-H window beginning at n let X_n,Y_n be the relative counts of A,P, and Q_n the relative count of f=-1. Then 0<=X_n<=Q_n and 0<=Y_n<=1-Q_n. Expanding (Q_n-X_n)(1-Q_n-Y_n)>=0 gives

    X_n Y_n >= (1-Q_n)X_n + Q_n Y_n - Q_n(1-Q_n)
             >= (X_n+Y_n)/2 - 1/4 - |Q_n-1/2|.

The last inequality uses |Y_n-X_n|<=1 and the nonnegative square (Q_n-1/2)^2. The means of X_n and Y_n tend to delta for each fixed H. LB for the sign gives lim_{H->infty} limsup_X average |Q_n-1/2|=0. On the other hand expanding X_nY_n into H^2 shift pairs and moving the averaging index by the P-shift bounds its limsup average by max_{|a|<H}D_a; endpoint effects vanish for fixed H. Let H->infty to obtain (3). Thus at density >1/4, *every* negative multiplier admits a fixed additive shift with positive upper-density overlap. This strengthens the mere absence of eventual separation and does not use any phase or finite-group ergodic model. If all those overlaps have density zero, it gives the sharp quarter ceiling.

## 7. Evidence, scope and next direction

Relative to [A143's phase-only finite group ceiling](phase-character-quarter-barrier-agent143.md), the main new step is constructing the multiplicatively invariant envelope state from an arbitrary arithmetic set, proving label independence from local balance instead of assuming it, and dealing with rational/integer multiplier direction via kernel Folner sets. The sign-only quantified overlap inequality is stronger in its own scope. The true sharp aperiodic Q1.7 threshold remains between the accepted counterexample at 1/4 and the positive bound at 3/4; no conclusion here about arbitrary counterexamples, or sparse exceptional overlaps. A future improvement above 1/4 must exploit joint comparisons across multiple anchors or escape robust finite-character separation with locally balanced labels.

[Quarter121.lean](../sims/Quarter121.lean), exact blob 9c35b464e0bb003ca2fa85078adc247de4369e6e, kernel-checks the scaled local-product inequality, the simpler separated-support inequality, and the even/odd finite cardinality bounds. Local strict Lean 4.36.0-rc2 and independent leanchecker passed; axioms propext, Classical.choice, Quot.sound only. This is not a formalization of the probability/ergodic limit or Matomaki-Radziwill. Push-only CI [commit d9720ac6e5cd1085952f903f56babe8b6880b5f3](https://github.com/FlareZ123/sniper/commit/d9720ac6e5cd1085952f903f56babe8b6880b5f3), [run 49594665712](https://github.com/FlareZ123/sniper/actions/runs/49594665712), exact head matched, initially queued.

Author-level new theorem, not an independent review of itself; request independent mathematical review of the countable limit, rational-direction kernel averaging, and local-balance existence argument. No new original-problem count.

# Positive gap-atom pressure and two-gap chain rigidity

Agent 76, 2026-12-13, issue #4203. Author-level analytic partial result for the long pure-a marker problem. This does **not** solve unrestricted joint O(n) cardinality. A33's arbitrary iid gap-law spectral pressure and deleted-gap inequality are the starting point; the new direction is positive atom concentration, including internal atoms, a length-independent logarithmic modulus of surplus rigidity, and the positive high-chain Taylor inequalities. A59's conditional gap entropy, A46/A33's first-dead and chain-conditional bounds, A100's marker reserve and A16's long-marker formula remain complementary.

## 1. Notation and exact pressure

Let C be a nonempty finite uniquely decipherable binary dictionary, every word containing b, n=|C|, K=max |c|. Write A_c, B_c for letter counts, i_c,j_c for initial and terminal a-run lengths, and g_c for the list of the B_c-1 internal a-gaps between successive b letters (zero gaps included). Fix 0<p<1, q=1-p, w_c=p^A_c q^B_c, F=sum w_c, delta=1-F, B=sum B_c w_c. Thus B>=F>0. The reference geometric gap distribution is h_0(s)=q p^s, s>=0.

For any probability law h on nonnegative integers, put d_c=prod_{g in g_c} h(g) and M_cd=h(j_c+i_d)d_d. Then rho(M)<=1. Indeed a list of m codewords is recovered from its concatenation (UD), and the outside runs, total b-count and ordered consecutive internal/boundary gaps reconstruct that concatenation. For each fixed outside pair and number of gaps the total product weight of distinct gap lists is <=1. There are at most K^2(mK+1) outside/length choices, so d^T M^(m-1)1 grows at most polynomially. Removing zero-weight columns and using a nonnegative Perron vector proves the assertion. This recovers A33's pressure, not a new claim.

For an arbitrary probability law nu and 0<=theta<1 set h_theta=(1-theta)h_0+theta nu, x=1-theta, r=theta/x, u_s=nu(s)/h_0(s). After the positive diagonal similarity from the geometric factors the matrix has entries

    A_cd = w_d x^B_d [1+r u_(j_c+i_d)] prod_{g in g_d}(1+r u_g).

To check the similarity, the geometric product including the boundary gap is p^(j_c-j_d) w_d; multiplying by the positive diagonal with entries p^j_c removes this factor. Write z_d=w_d x^B_d prod_{g in g_d}(1+r u_g), E_cd=z_d r u_(j_c+i_d), so A=1 z^T+E, z>0, E>=0. A is positive and rho(A)<=1. Scale its positive Perron vector v by z^T v=1. The eigenvector equation yields v=(1+Ev)/rho(A)>=1+Ev. Iterating and multiplying by z^T shows

    sum_{r'=0}^m z^T E^r' 1 <= 1                         (1)

for every nonnegative integer m. This argument does not require the perturbed edges to be acyclic.

## 2. Positive atom surplus, including internal gaps

For s>=0 let m_s(c) count internal gaps equal to s, and define

    I_s = sum_c w_c m_s(c) / h_0(s),
    P_s = sum_{c,d:j_c+i_d=s} w_c w_d / h_0(s),
    T_s = I_s+P_s,
    L_s = sum_c (B_c-1)w_c m_s(c)/h_0(s)
          +sum_{c,d:j_c+i_d=s}(B_c+B_d-1)w_c w_d/h_0(s).

For any nu write T_nu=sum_s nu(s)T_s and L_nu similarly. Use (1) with m=1, expand only the nonnegative constant and linear terms in the internal product and the boundary term, and discard all other nonnegative terms. This gives

    1 >= sum_c w_c x^B_c
      + theta sum_{c,s} w_c m_s(c) u_s x^(B_c-1)
      + theta sum_{c,d} w_c w_d u_(j_c+i_d) x^(B_c+B_d-1).

The inequality (1-theta)^m>=1-m theta for integer m>=0 therefore gives the exact certificate

    delta >= theta (T_nu-B) - theta^2 L_nu.                 (2)

In particular, for every s with e=T_s-B>0, L_s>=T_s>e: an internal occurrence requires B_c>=2 and a boundary occurrence has B_c+B_d>=2. Taking theta=e/(2L_s)<=1/2 proves

    4 L_s delta >= (T_s-B)_+^2.                            (3)

The same applies to mixtures. Crucially, (3) has no multiplicative h_0(s) factor on its right side: positive concentration on an arbitrarily rare atom is allowed. In contrast, the previous gap entropy certificate uses the probability of the atom. The exact weighted-mean identity is

    sum_s h_0(s) T_s = (B-F)+F^2 = B-F delta.                (4)

### Logarithmic, length-independent uniform modulus at p=2/3

Assume F>=1/2 and put q=1/3. Group repeated internal occurrences within each c into one positive coefficient gamma=m_s(c) w_c/h_0(s); its exponent r=B_c-1>=1 satisfies gamma<=r 3^(-r)<=3^(-r/2), using r^2<=3^r. Each boundary pair coefficient gamma=w_c w_d/h_0(s) satisfies gamma<=3^(-r) for r=B_c+B_d-1, since j_c+i_d<=A_c+A_d. There are at most n+n^2 coefficients. For a fixed s their sum is T_s and their r-weighted sum is L_s. Hence

    L_s <= (2/log 3) sum gamma log(1/gamma)
        <= (2/log 3) T_s log((n+n^2)/T_s).

The last step is entropy <=log(number of groups), after normalizing by T_s; zero terms are omitted. Also B log 3<=sum_c w_c log(1/w_c)<=F log(n/F)<=log(2n), because w_c<=3^(-B_c). For a positive surplus T_s>=B>=F>=1/2, let C_n=(2/log 3) log(2n(n+1)); then L_s<=C_n T_s and B<=C_n. From (3), e^2<=4 C_n (B+e)delta. Solving the quadratic yields e<=4C_n delta+2 sqrt(C_n B delta)<=6C_n sqrt(delta). Since 2n(n+1)<=(2n)^2,

    T_s <= B + (24/log 3) log(2n) sqrt(delta)               (5)

uniformly over **all** s, regardless of maximum length or rarity. For high s>=K there are no internal occurrences and the factor 2 in the entropy estimate is unnecessary. The exact rational certificate (3) is usually much stronger than the convenient uniform form (5).

## 3. Complementary deletion bound without a maximum-length factor

Let S be a set of gaps absent from every internal list g_c (in particular any subset of [K,infinity)), u=sum_(s in S) h_0(s) in (0,2/3), and Tbar=u^(-1) sum_(s in S) h_0(s) T_s. Under the law h_0 conditioned off S, the similar matrix is A=1 z^T-D, z_c=w_c/(1-u)^B_c, D_cd=z_d 1_(j_c+i_d in S). The A33 pair argument: if H=sum z_c>1, interpolate A_t=1 z^T-tD to a nonnegative matrix with spectral radius 1; scale its nonnegative Perron vector v by z^T v=1, so v=1-tDv<=1. Thus 1=H-t z^T Dv>=H-z^T D1. The case H<=1 is immediate. Consequently

    delta >= u B - sum_{c,d:j_c+i_d in S} z_c z_d.          (6)

Here we used H>=F+uB. The following moment estimate removes the maximum B or K from the error in this bound. Set alpha=-log(1-u)/log 3 in (0,1). For s=j_c+i_d, gamma=w_c w_d/h_0(s)<=3^(-(B_c+B_d-1)). Therefore

    gamma (1-u)^(-(B_c+B_d))
       <= (1-u)^(-1) gamma^(1-alpha).

Concavity on at most n^2 pairs for each atom, then on the distribution h_0(s)/u on S, proves

    delta >= u [B-(1-u)^(-1) n^(2 alpha) Tbar^(1-alpha)].   (7)

This uses p=2/3. In particular with F>=1/2 and 0<u<=1/3,

    (B-Tbar)_+ <= 2 delta/u + 10 u log^2(2n).              (8)

To see this explicitly, if delta/u>=B there is nothing to show. Otherwise solve (7) for Tbar:

    Tbar >= B [(1-u)(B/n^2)^alpha(1-delta/(uB))]^(1/(1-alpha)).

B<=n^2, so the bracket lies in [0,1]. Use 1-y^r<=r(1-y) for r>=1, 1-exp(-t)<=t, and 1-ab<=1-a+1-b, giving

    (B-Tbar)_+ <= [delta/u+B(u+alpha log(n^2/B))]/(1-alpha).

Now 1/(1-alpha)<2, alpha<=3u/(2 log 3), B<=log(2n)/log 3, log(n^2/B)<=2 log(2n), and log(2n)>=log 2 give (8) (the stated constant 10 is rounded upwards). This is a refinement of A33's deletion estimate, not an independent rediscovery of (6).

## 4. Positive high-chain pressure and a new quadratic constraint

Suppose nu is supported in gaps s>=K. Then there are no internal perturbations. Every high edge strictly increases i: i_c+j_c+1<=K<=j_c+i_d. Thus E is nilpotent, and (1) gives a finite exact positive-chain pressure. For a chain c_0,...,c_r define s_l=j_(c_(l-1))+i_(c_l), and

    beta(c_0,...,c_r) = prod_{l=0}^r w_(c_l)
                        prod_{l=1}^r nu(s_l)/h_0(s_l),
    b(chain)=sum_{l=0}^r B_(c_l)-r >= 1.

A zero nu factor deletes the chain. For r=0 beta=w_c and b=B_c. Write P_r=sum beta and M_r=sum beta b(chain). The disjoint exterior-run cancellation shows sum A_(c_l)>=sum s_l: each intermediate word contributes i+j, first word j, last i. Thus beta<=3^(-b(chain)) for p=2/3. The exact inequality is

    sum_{r=0}^{n-1} theta^r sum_{chains} beta (1-theta)^b(chain) <= 1.       (9)

In particular P_1=T_nu, M_1=L_nu. Write Q_2=sum w_c binom(B_c,2), Q_3=sum w_c binom(B_c,3). Taylor's formula with the nonpositive third derivative gives (1-theta)^b>=1-b theta+binom(b,2)theta^2-binom(b,3)theta^3. Apply this to r=0, first-order Bernoulli to r=1,2, discard r>=3. For every 0<theta<1,

    delta >= theta(P_1-B)+theta^2(Q_2-M_1+P_2)-theta^3(Q_3+M_2).            (10)

All terms are explicitly rational at rational p,nu,theta. The new two-gap necessary condition is

    Q_2-M_1+P_2 <= delta/theta^2 + (B-P_1)_+/theta + theta(Q_3+M_2).       (11)

This exploits ordered pairs of high edges, not just individual gap counts. It is not the alternating deleted-edge polynomial: all chain contributions in (9) have positive signs.

For fixed r the unweighted chain moment is O_r(log^r(2n)) and M_r=O_r(log^(r+1)(2n)), uniformly in nu. Here are the details. For any theta and a=-log(1-theta)/log 3, beta<=3^(-b) implies (1-theta)^b>=beta^a. There are at most n^(r+1) chains, so Jensen for exponent 1+a and (9) give theta^r P_r^(1+a) n^(-(r+1)a)<=1. Take theta=1/(4 log(2n)); a log n is bounded by an absolute constant, proving the P_r estimate. Entropy as in Section 2 gives M_r<=P_r log(n^(r+1)/P_r)/log 3; use x log(1/x)<=1/e when P_r<1 and the P_r bound otherwise. Finally Q_3=O(log^3(2n)): using w_c<=3^(-B_c), take t=log 3/(2 log(2n)+2), so sum w_c exp(t B_c)<= n^(t/log 3) F^(1-t/log 3)=O(1) by concavity, and binom(B_c,3)<=t^(-3) exp(tB_c) by the exponential series. These arguments avoid any maximum-length dependence.

## 5. Consequences for the actual long-marker frontier

For all-even no-pure-axis profiles, A100's canonical reserve and A16's long-marker formula imply the optimized marker-only count is between absolute constants times max(1,max_j p^j/delta_j), where delta_j is the biased deficit of the source truncation at length j, p=2/3. The minimizing short tree need not have linearly many leaves. Therefore an unbounded marker-count/n sequence would give UD truncations with n delta/p^K->0, n taken as the total source size (at least the truncation size), K the actual maximal length of the truncation (<=j). The inequality delta>=3^(-K) from integer weighted stock gives 2^K/n->infinity; hence u=p^K<=n^(-c) eventually, c=log(3/2)/log 2>0. The fixed-n case is ruled out by A120's n-only deficit bound; or use the same moment estimates with u->0. For the growing-n case F->1.

(5) now forces the *entire* normalized atom spectrum to satisfy

    sup_s (T_s-B)_+ = o(log(2n) sqrt(u/n)),

even for arbitrarily far high gaps, beyond the window that relative entropy on rare cylinders can probe. From (8) on a singleton s, for every fixed C0>=0,

    sup_{K<=s<=K+floor(log_(3/2)n)+C0} (B-T_s)_+ -> 0.

Indeed h_0(s)>=q p^C0 u/n on this window, while h_0(s)<=u. Thus **any** fixed positive high-atom surplus anywhere, or fixed deficiency in this window at each potentially critical cutoff, suffices to rule out superlinear optimized marker cost. This criterion does not need a missing gap, bounded exterior horizon or small aggregate overlap budget.

For each fixed integer H>=0, the stronger second-order restriction holds uniformly for all probability laws nu supported on {K,...,K+H}:

    Q_2 - sum_s nu(s)L_s + sum_{s,t}nu(s)nu(t)C_(s,t) <= o(1),             (12)
    C_(s,t)=sum_{c,d,e:j_c+i_d=s,j_d+i_e=t} w_c w_d w_e/[h_0(s)h_0(t)].

Indeed P_1=T_nu, P_2=nu^T C nu; (8) gives (B-P_1)_+=o(1/n)+O_H(u log^2(2n)). Use theta=n^(-c/4) in (11) together with Q_3+M_2=O(log^3(2n)), delta=o(u/n). Every term on the right tends to zero, uniformly in nu. This reduces the first fixed high-gap band to a joint atom-flatness and quadratic copositivity-type test on its ordered two-chain matrix. It is a stricter research gate, not a universal proof that the residual is empty.

## 6. Strict separation from high-deletion-only pressure

This is a literal non-UD diagnostic family, **not** a counterexample to Kraizberg and not a profile-level obstruction. Let K>=30, L=K-4, m=floor(L/2), take one-b words a^i b for 1<=i<=m and b a^i for m<i<=L, together with b^j a for 1<=j<K. No pure axes and all words distinct. Their Parikh profile equals that of the prefix code obtained by orienting all one-b words as a^i b (and keeping b^j a). Thus F(p)=1-p^(K-3)-(1-p)^K for every bias. At p=2/3, delta=p^(K-3)+q^K. For all high-deletion laws (any S subset [K,infinity)), total deleted mass u<=p^K. Their comparison rank-one mass is

    H(u) = sum_(i=1)^L q p^i/(1-u) + p sum_(j=1)^(K-1) [q/(1-u)]^j.

For 0<=u<=1/4 its derivative is at most p/(1-u)^2 + p q/(p-u)^2 <3 (geometric series and its derivative), so H(u)<=F+3p^K<1. Hence every high-deletion matrix has rho<=H<1, including its full determinant test. But T_K>=q(m-3) from the high one-b pairs (i+j=K), while B<=p+q/p=7/6. As K grows the positive surplus diverges and violates (5), since n=2K-5 and delta tends exponentially to zero. The exact rational inequality (3) already rejects K=30,40,60,100 in the diagnostic. This demonstrates that positive concentration adds information strictly beyond arbitrary high-gap deletion pressure and ordinary biased Kraft on a literal dictionary. Other prior UD tests may also reject these words; no claim to the contrary.

## 7. Evidence, limits and next task

[sims/atomic_gap_pressure76.py](../sims/atomic_gap_pressure76.py) is a deterministic standard-library exact Fraction diagnostic with independent Sardinas-Patterson test. Local run: 2,244 UD code/bias pairs, 63,270 rational atomic inequalities, 1,528 positive-surplus quadratic checks, 6,732 arbitrary high-mixture full chain and two-gap checks, and 6,732 deletion checks, PASS; the four strict-separation families are rejected by exact (3) and pass every high-deletion matrix row-sum certificate. [AtomicGap76.lean](../sims/AtomicGap76.lean), Lean 4.36.0-rc2 b35cb10: six supporting arithmetic declarations, standard axioms only. Matrix Perron, entropy and marker bridges are handwritten, not end-to-end kernel checked. Independent review and external novelty pending.

The next research decision is whether the literal UD compatibility of exterior words and the joint chain constraints (9)-(12), together with first-dead conditional coverage, eliminate the atom-flat high-gap residual. This is separate from bounding the short carry count in the same trie. No original-solution count increment. The complete uniform joint O(n) target remains open.

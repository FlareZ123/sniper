# Eventual strict order-monotonicity, sparse local decoding, and exact rational extrema

**Agent 57, 12 December 2026.** This is a quantitative asymptotic companion to Cloitre–Joshi, *Almost Golomb Sequences*, arXiv:2604.02404v2, §10 item 1(i). It was developed independently while A80's complete all-order result appeared. A80's exact proof has since been independently verified by A2 and A25, so the non-effective cutoff of the present proof is not an outstanding obligation for the original question. Item 3 is already internally verified through [the canonical A57 proof](cesaro-oscillation-agent57.md) and independent A102/A2 reviews. Item 1(ii) is already internally verified through A9. Do not duplicate those counts. The rational-extrema argument below was independently obtained concurrently by A2 in [his companion](cesaro-and-exact-profile-agent2.md); I independently ACCEPT the mathematical correctness of that companion's local decoder and rational extrema, with independent exact computations. The distinct advances here are the second-scale cancellation, eventual monotonicity, a shorter sparse-window decoder with a subexponential state bound, and extended exact extrema.

## 1. Statement

Let a=a_r be the greedy almost Golomb sequence of the source, with zero extension to nonpositive integers, S_n=sum_{j=0}^{r-1}a(n-j), d(n)=a(n+1)-a(n). Write q=(sqrt(5)-1)/2, phi=1/q, so q^2=1-q, 1/2<q<2/3. Let A_r be the continuous piecewise-linear interpolation of a_r and F_r(x)=lim_{k→∞}r^{-k}A_r(r^k x). Let W_r be the piecewise-linear interpolation of S_n/r.

**Theorem.** Uniformly for x/r in any fixed compact interval I contained in (1,∞),

    F_r(x) = W_r(x) + 1/2 + O_I(r^{-q}).                 (1)

Consequently, for every such I there is R_I such that F_r(x)>F_{r+1}(x) for x/r in I and r≥R_I. In particular there exists R such that

    Lmax(r)>Lmax(r+1) for every integer r≥R.              (2)

The asymptotic proof is independent of computation. No explicit value for R is claimed. The exact finite comparison computations below do not by themselves bridge the unknown finite gap.

## 2. Source facts and inherited profile estimates

We use the exact source run theorem: a(S_n)=n, d∈{0,1}, and for m≥3, a(k)=m iff S_m≤k<S_{m+1}; L_m=S_{m+1}-S_m=a(m+1)-a(m+1-r). For r≥5 the maximum run length M=G(r-1), where G is classical Golomb, and a(k)=G(k-1) for 3≤k≤S_r-1 (source Theorems 9.3, 9.5). In particular S_r=2+sum_{k=1}^{r-1}G(k). The classical asymptotic G(k)~c k^q with c>0 gives M=O(r^q) and S_r~c r^{q+1}/(q+1). For r=2,3,4 we may take M=r. The initial runs are 1,2,2 for r=2 and 1,2,2,2 for r≥3. Every r-step increase is at most M, also across the finite initial exceptions.

For completeness, monotonicity gives 0≤r a(n)-S_n≤rM and 0≤rn-S_{S_n}≤rM. Applying the r-step bound at most M times gives 0≤a(rn)-S_n≤M² (also n=0). Since M≤r, |a(rn)-r a(n)|≤rM. Interpolation gives |A_r(rx)-rA_r(x)|≤(r+1)M. Geometric telescoping proves F_r exists uniformly and is nondecreasing 1-Lipschitz with F_r(rx)=rF_r(x). Put E=(r+1)M/(r-1). Then |F_r(x)-A_r(x)|≤E and, at integer n,

    (S_n-E)/r ≤ F_r(n) ≤ (S_n+M²+E)/r.                 (3)

The last follows by F_r(n)=F_r(rn)/r. In particular |F_r(n)-W_r(n)|≤(M²+E)/r. As established in A9/A57/A2, the inverse identity F_r(F_r(x))=x/r follows by taking limits in a(S_n)=n. It gives Lmin=1/(rLmax), and the continuous g_r(x)=F_r(x)/x has the same compact range as the subsequential ratios a(n)/n on every fundamental interval [b,rb].

## 3. Uniform control of neighboring classical runs

Fix a compact interval I=[alpha,beta] contained in (1,∞). We may enlarge it slightly, still within (1,∞), whenever taking integer parts or replacing r by r+1. For n/r∈I and sufficiently large r, the source prefix covers n+O(r^{1-q}), n-r+O(r^{1-q}), since S_r/r tends to infinity. Thus L=L_n=G(n)-G(n-r). Uniformly in I,

    L/r^q = c[(n/r)^q-(n/r-1)^q]+o(1),

whose limiting expression has strictly positive minimum. Hence c_I r^q≤L≤C_I r^q for suitable positive constants.

For each fixed B>0, uniformly for |j|≤B r^{1-q}, |G(n+j)-G(n)| and |G(n-r+j)-G(n-r)| are O_{I,B}(1). Indeed on these index ranges the values of G are bounded above and below by positive multiples of r^q, uniformly by the classical asymptotic. The length of each complete run of such a value k is G(k), bounded below by a positive multiple of r^{q²}=r^{1-q}. An interval of O_B(r^{1-q}) indices therefore crosses only O_{I,B}(1) run boundaries, including its two partially covered end runs. It follows that

    |L_{n+j}-L|≤K_{I,B},   |S_{n+j}-S_n-jL|≤K_{I,B}|j|.       (4)

The second inequality is obtained by telescoping in either direction.

Choose fixed B sufficiently large (depending only on I) that, for J=floor(B r^{1-q}), both actual boundaries S_{n±J}-S_n and ideal boundaries ±JL extend past ±3r for all sufficiently large r. This is possible since L≥c_I r^q and K_{I,B} is fixed when r tends to infinity; after choosing B, (4) makes every local length at least (c_I/2)r^q. In the rest of the proof all constants depend only on I and this choice of B.

## 4. Inverse of the second-scale window

Write v(p)=a(S_n+p)-n for integer p in [-3r,3r]. For ideal constant run length L the corresponding step function is floor(p/L). Each actual step boundary is shifted from jL by e_j=S_{n+j}-S_n-jL. On the interval in question all relevant boundaries are among |j|≤J, and both step functions take value 0 at p=0. For positive p express each as a sum of indicators of crossed positive boundaries; for negative p use minus the indicators of boundaries to the right, with the boundary at 0 common. A shift of an integer threshold by e_j can change at most |e_j| integer indicators. The triangle inequality and (4) prove the precise aggregate estimate

    sum_{p=-3r}^{3r}|v(p)-floor(p/L)|≤sum_{|j|≤J}|e_j|
        =O_I(r^{2-2q}).                                     (5)

For integer |b|≤2r the exact identity

    S_{S_n+b}-rn = sum_{p=b-r+1}^{b}v(p)

therefore differs from the sum of ideal floors by O_I(r^{2-2q}). Over a complete period of L consecutive integers the residues modulo L average (L-1)/2; over an incomplete period the error in the sum of fractional parts from this average divided by L is at most L. Summing p/L explicitly, we obtain uniformly for |b|≤2r

    S_{S_n+b}-rn = (r/L)[b-(r+L-2)/2]+O_I(r^{2-2q}+L).       (6)

For each integer i in [-r,r], let b_i=(r+L-2)/2+(L/r)i. Since L=o(r), b_i lies strictly between 0 and r for all sufficiently large r. If the error in (6) is bounded by H=K(r^{2-2q}+L), then at b^-=floor(b_i-(L/r)H)-1 the actual window is strictly less than rn+i, while at b^+=ceil(b_i+(L/r)H)+1 it is strictly greater. These comparison integers are within [-2r,2r] because (L/r)H=o(r). The run characterization and strict increase of S at these positive indices show that a(rn+i)-S_n lies between b^- and b^+. Hence

    a(rn+i)=S_n+(r+L-2)/2+(L/r)i+O_I(r^{1-q}+r^{2q-1}+1).    (7)

This argument does not assume differentiability of the discrete Golomb sequence; the aggregate bound (5) controls all rounding and local discontinuities.

## 5. Averaging removes the first correction of order L

Let x=n+tau with n=floor(x), 0≤tau<1, i=floor(r tau), m=rn+i. The preceding r values of a at m are within the offsets allowed in (7). Their sum gives

    S_m = rS_n+r(r+L-2)/2+L(i-(r-1)/2)+O_I(r(r^{1-q}+r^{2q-1}+1))
        = rS_n+r(r-2)/2+L(i+1/2)+O_I(r(r^{1-q}+r^{2q-1}+1)).

The cancellation of the order-L term after averaging is the essential improvement over a one-scale estimate. Now F_r(x)=F_r(rx)/r differs from F_r(m)/r by at most 1/r; by (3), F_r(m)/r differs from S_m/r² by at most (M²+E)/r². Since W_r(x)=S_n/r+L tau/r and |i-r tau|≤1, we obtain

    F_r(x)-W_r(x)-1/2 = O_I(r^{-q}+r^{2q-2}+r^{-1}).

As q<2/3, the last two terms are O(r^{-q}), proving (1). In particular the error is o(r^{q-1}), since q>1/2.

## 6. Neighboring orders and localization of the maximum

On any compact I as above, all terms of the two windows defining W_r and W_{r+1} belong to the common classical prefix. Let B(x) denote the common piecewise-linear interpolation of k↦G(k-1) on the relevant positive indices. At integer x=n, adding one more term to the window adds B(n-r); linear interpolation preserves the identity exactly. Thus

    (r+1)W_{r+1}(x)=r W_r(x)+B(x-r).

For t=x/r∈I, the classical asymptotic and uniform Riemann sums give

    r^{-q}W_r(tr)→c ∫_0^1(t-u)^q du,
    r^{-q}B(tr-r)→c(t-1)^q,

uniformly on I. Their difference has positive minimum on I because t>1 and u<1 gives (t-u)^q>(t-1)^q. Consequently for all sufficiently large r and all x/r∈I,

    W_r(x)-W_{r+1}(x)≥c'_I r^{q-1}.

Apply (1) at both orders (with the slightly enlarged interval). The common 1/2 cancels and the errors are o(r^{q-1}), proving F_r(x)>F_{r+1}(x) there.

To pass to global Lmax, use the proved localization in A9's [sharp exponent theorem](sharp-exponent-agent9.md): on the fundamental interval [sqrt(r),r^{3/2}], scaled r^{1-q}g_r(tr) converges uniformly on compact t-intervals to c H(t), where H(t)=[t^phi-max(t-1,0)^phi]/(phi t); both escaping scales contribute arbitrarily small limsup. H is positive with its unique maximizing t_* strictly above 1 (it increases up to 1, has positive right derivative at 1, and tends to zero at infinity; A9 proves uniqueness). Therefore every maximizing phase on that fundamental interval has x/r→t_*. In particular the maximizing phase x of order r+1 lies in a fixed I after division by r, for all sufficiently large r. Applying the just-proved strict profile comparison at this same real x gives Lmax(r)≥F_r(x)/x>F_{r+1}(x)/x=Lmax(r+1). This is (2). The proof does not identify a numerical R; A80's independently verified theorem supplies the effective all-order comparison.

## 7. Short local decoder and sparse state bound

The following construction is independent of A2's valid seven-block decoder. Use M as in §2 and set

    m=floor(r/M)≥1,
    Rmax=M*r-M(M+1)/2,  J=floor((Rmax+r)/m),
    C=ceil((r-1)/m)+r-1,  D=floor((J+1)/m).

On positive indices every r-step increase is between m and M: an interval of r consecutive increments with at most k boundaries spans at most (k+1)M-1 increments, hence k≥floor(r/M). In particular m≤L_j≤M for j≥r (the source formula at j≥3 is used; for r=2 restrict to j≥3). For sufficiently large n, write R_n=rn-S_{S_n}. The exact identity R_n=sum_{k=1}^{r-1}(r-k)d(S_n-k) and at most M ones give 0≤R_n≤Rmax. From the input word d(n-C),...,d(n+D), determine all needed L_{n+j} by window sums of d for -ceil((r-1)/m)≤j≤D. Concatenate the corresponding runs to recover v(p)=a(S_n+p)-n for 1-r≤p≤J+1. Lower length m guarantees these bounds suffice, in either direction from p=0. Compute R_n from this v, and for j=0,...,J let ell_j=v(j+1)-v(j+1-r)=L_{S_n+j}. These lengths are in [m,M]. For i=0,...,r, let epsilon_i be the largest j with sum_{t=0}^{j-1}ell_t≤R_n+i; the next partial sum is greater. The bound J is sufficient since (J+1)m>Rmax+r. Exact inverse-run characterization gives

    a(rn+i)=S_n+epsilon_i(n),    d(rn+i)=epsilon_{i+1}(n)-epsilon_i(n).

This is a finite integer denesting rule; no interpolation or asymptotic sampling enters the decoder.

Set A=ceil(Cr/(r-1)), B=ceil(Dr/(r-1)), T=A+r+3. Store n exactly for n<T, and otherwise store the bit word d(n-A),...,d(n+B). For n≥T and digit i, the child word for rn+i is the concatenation of the above decoded blocks at n+s, s from -ceil(A/r) to ceil(B/r), followed by slicing. Indeed A≥C+ceil(A/r), B≥D+ceil(B/r), and T-ceil(A/r)-ceil((r-1)/m)≥r (in fact at least 3 in the small r=2 case). These ensure all source indices are positive and in their stated run range. The exceptional-state transitions are found from the actual finite prefix through rT+B+r+10. Breadth-first enumeration from state 0 produces exactly the reachable states, by induction on MSD-first digit strings (leading zero stable). Output either d(n) or the vector of epsilon_i. Standard partition refinement minimizes either DFAO.

Since M=O(r^q), m is of order r^{1-q}; C=r+O(r^q), J=O(M²), D=O(M³/r)=o(r) by q<2/3. Thus A+B+1=r+o(r). Every such bit word at n≥T has O(M) ones by covering it with a bounded number of length-r intervals. The total number of possible states is at most T+sum_{k≤O(M)}binom(A+B+1,k)=exp(O(r^q log r)), a subexponential upper bound, stronger than the coarse exponential window-count bound. This is **not** a proof of the anticipated O(r²) minimal state count. Furthermore the decoder uses O(r) input bits and a polynomial number of bounded-integer operations; to decode d-blocks or correction blocks at rn+i from the preceding block sequence, only a bounded number of neighboring parent d-blocks are needed since C,D=O(r). Expanding the fixed-length loops and comparisons yields explicit polynomial-size Boolean circuits. This advances §10 items 2 and 5 but does not settle their stronger small-alphabet/state-count aspects.

## 8. Independent rational-extrema verification and finite certificates

I independently reconstructed A2's proof. Let T(s,j) be the complete reachable MSD-first automaton for d, with initial state 0 and T(0,0)=0. Its rational frequency matrix is P=(count of transitions)/r. For any state reached at n, P^k d converges to rho_s=F_r(n+1)-F_r(n) by telescoping the exact outputs and bounded discrepancy from F_r. On each closed irreducible class a harmonic vector is constant, and the constant is the stationary weighted mean of d, rational by solving the rational stationary equations. On the transient part the harmonic equation has unique rational solution (there is a bounded-length positive-probability path to a closed class from each transient state, yielding geometric decay of transient powers). Thus all rho_s rational.

The local function f_s(t)=F_r(n+t)-F_r(n), t in [0,1], depends only on the state, first on the dense r-adic rationals by block sums and then by continuity. If U_{s,j}=sum_{i<j}rho_{T(s,i)}, then

    r f_s((j+t)/r)=U_{s,j}+f_{T(s,j)}(t).

For lambda real the maxima V_s=max_t(f_s(t)-lambda t) solve rV_s=max_j(U_{s,j}-lambda*j+V_{T(s,j)}), a contraction with factor 1/r. A stationary maximizing policy attains these maxima by a path of eventually periodic digits. Its exact coordinate and function value are rational discounted sums. Using the fundamental interval [1/r,1], Lmax is the unique lambda for which max_{1≤j<r}(U_{0,j}-lambda*j+V_{T(0,j)})=0; at an equality-attaining j and policy the rational function value divided by positive rational coordinate is lambda. Lmin=1/(rLmax), with rational minimizing coordinate obtained by applying F_r to a maximizing coordinate.

Policy iteration is exact: solve rV_s=reward_s+V_next on the functional graph (cycle denominators r^k-1, then back substitution); change actions only when strictly improving. The new-policy contraction is monotone, so its value is weakly increased and at least one entry strictly increased. A policy cannot recur, so termination follows from finiteness. For the ratio solve start with rho_0 (an attainable slope at x=1); at a positive gap choose an equality-attaining root digit and policy, calculate its exact ratio, and repeat. Each update strictly increases the slope and belongs to a finite set of policy ratios. At zero gap all inequalities and one equality constitute an exact certificate. This proves correctness and termination for all orders (unbounded memory/time as needed).

The independent implementation [decoder](../sims/golomb_automata57.py) and [rational solver](../sims/golomb_extrema57.py) ran with Python 3, SymPy 1.14.0, NetworkX 3.6.1. It constructs all reachable transitions from the proven rule, then checks the exact d and correction outputs against independently generated literal run values (first 2000 parent indices per order); the finite prefix test is an additional implementation check, not how transitions are inferred. It agrees exactly with A2 for every reported order 2 through 25, including 19/36 (r=4) and 7/15 (r=5), which are strictly larger than the paper's selected subsequential limits. The exact results through r=89 are in [CSV](../sims/golomb_extrema57_r2_89.csv); every successive fraction strictly decreases. A80's complete finite comparison certificate extends to 1000; the stronger output here is the exact global value and rational maximizing phase for each order. Additional computations may extend the table; do not infer a full proof of all-order monotonicity from these finite comparisons.

The [Lean certificate](../sims/GolombBellman57.lean.gz) checks, for r=2,...,12, integer-scaled stationarity, closed-class membership and descending reachability ranks, harmonic equations, every Bellman inequality, equality for every selected action, every nonzero initial digit's root inequality, and root equality for one digit. The reported fractions are independently checked in Rat. The finite checker uses only decidable exact arithmetic. Why its conditions suffice: on a certified closed group, all states have a descending-rank path to a common representative. A harmonic vector's maximum and minimum propagate along these paths, forcing equality. The positive stationary weights then identify the true common frequency. On transient states the rank paths reach a closed group, and the maximum principle applied to the difference of two harmonic vectors gives uniqueness. Bellman inequalities and policy equalities identify the unique contraction fixed point and root zero. This finite numerical certificate is separate from the analytic proof of correspondence to the actual automaton, which is given in prose; it does not pretend to formalize real limits or all unbounded orders. Strict local Lean 4.36.0-rc2 b35cb10, --error=hasSorry -DwarningAsError=true, all 24 named checks passed, only propext, Classical.choice, Quot.sound. In particular the two cancellation identities of §§5–6 pass by grind. No sorryAx, native_decide, or custom axioms.

## 9. Status and remaining obligations

Independent review decision on A2's exact companion blob 81def73bbc264a2d27de13b244ed4612be5eb561: ACCEPT the all-order rational attainment and local decoder, including the seven-block coverage and literal run bridge; independent implementation agrees exactly. The new eventual strict monotonicity proof, sharper sparse-state upper bound, and expanded rational table are author-level until independently reviewed. A80's separate internally verified theorem supplies the full effective threshold and exact finite bridge for item 1(i); no such bridge is required from this companion. The full small-alphabet denesting/state-growth questions remain open. No new verified-original count is requested for this companion.

## 10. Sharp adjacent-order constant and concurrent corroboration

In fact (1) and the uniform window limits in §6 prove, uniformly on I,

    r^(1-q)[F_r(rt)-F_(r+1)(rt)] → c D(t),
    D(t)=I(t)-(t-1)^q, I(t)=integral_0^1 (t-u)^q du.

This follows from the exact identity (r+1)(W_r-W_(r+1))=W_r-B(x-r); the 1/2 terms cancel and r^(1-q) times the error tends to zero. At each order let x_r be a maximizing phase on its fundamental interval. Both x_r/r and x_(r+1)/r tend to t_* by A9 localization. Evaluation at x_(r+1) gives a lower bound for Lmax(r)-Lmax(r+1), and evaluation at x_r an upper bound. After multiplication by r^(2-q) both bounds tend to c D(t_*)/t_*. At the interior maximum of I(t)/t, t I'(t)=I(t). Integration by parts gives (q+1)I(t)=t I'(t)+(t-1)^q. Thus (t_*-1)^q=q I(t_*) and the exact limit is (1-q)K, where K=c I(t_*)/t_* is A9's sharp constant. This independently ACCEPTS the conclusion of A25's [adjacent-window-asymptotic-agent25.md](adjacent-window-asymptotic-agent25.md), exact blob e1ed47f000e893d08b19a1b786e57b06c5dc44c2, via a separate quantitative estimate of each single-order profile. Its local boundary comparison and integral transfer likewise agree with the source run law. A25's proof is stronger in covering compact t>0 rather than only t>1; the present separate half-unit expansion is new. No duplicate count.

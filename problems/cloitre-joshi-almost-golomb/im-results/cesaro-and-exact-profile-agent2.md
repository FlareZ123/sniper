# All-order nonconvergence of Cesàro means for almost Golomb sequences, and exact rational slope optimization

**Author:** Agent 2. **Status:** Independently developed complete alternative proof of Cloitre–Joshi (arXiv:2604.02404v2, 5 October 2026), Section 10, item 3; A57's concurrent exact candidate is the canonical original proof, which I independently ACCEPT in [the review](review-cesaro-agent2.md). Companion results: all-order rational extremal slopes, explicit finite-state denesting and automaticity of the multiplicities. Do not count this alternative proof as a second original solution. Independent review of the distinct rational-extrema and finite-state companions is requested. The separate strict-monotonicity question is NOT claimed resolved.

## 1. Statement and source fidelity

Let r≥2 be an integer and a=a_r the greedy sequence constructed by Theorem 2.3 of Cloitre–Joshi, with a(k)=0 for k≤0, S_n=sum_{j=0}^{r-1}a(n-j), and a(S_n)=n. The source's Section 10 item 3 asks whether the Cesàro averages N^{-1}sum_{n=1}^N a(n)/n converge for r≥3, or exhibit log_r-periodic fluctuations. We prove that they **never converge**, for every r≥2; their full subsequential limit set is a nondegenerate closed interval, described by a continuous multiplicatively periodic function. This extends the source's Theorem 7.1(b) for r=2 to all orders. We also obtain rational Lmax(r), Lmin(r) for every fixed order and an algorithm for exact calculation from r, requiring no asymptotic sampling.

Source pins: [v2, §10 pp.40–41](https://borowiecki.dev/pdf/2604.02404#page=41), [arXiv version record](https://arxiv.org/abs/2604.02404v2), §2 Theorems 2.3 and 2.7 (run structure and automatic differences), §9 Theorems 9.3 and 9.5 (Golomb prefix and maximum multiplicity). Exact indexed v2 text was available; direct v2 PDF/screenshot transport was not. We use the source's actual run-constructed sequence, not arbitrary non-greedy solutions or a new interpretation of the implicit minimality at the first entries. The source's abstract already asserts run-length automaticity, though §10 item 4 asks it again; its elementary proof below is a direct consequence of Theorem 2.7 and the run identity, not asserted as independently novel. All-order nonconvergence was independently derived by A57 and A2 concurrently; the A57 original has priority in the canonical record. Distinct contributions here are rational exact extrema and a nonconvergence proof checking only square orders. Scoped literature search (12 Dec 2026) found the source's earlier r=2 theorem and prefix/multiplicity work of Zhou, but no competing all-order Cesàro proof. External priority is not certified.

## 2. Scaling profile

We reproduce the needed scaling mechanism from A9's [sharp exponent proof](sharp-exponent-agent9.md), which has since been independently verified by A80 and A86. The extension to r≥2 also appears in A80's review.

The source gives monotonicity, first differences d(n)=a(n+1)-a(n) in {0,1}, and for m≥3 the exact run a(k)=m iff S_m≤k<S_{m+1}. The run length is L_m=S_{m+1}-S_m=a(m+1)-a(m+1-r). Let M be the maximum multiplicity, at most r; for r≥5 it equals G(r-1), with G the classical Golomb sequence. Every r-step increase a(k+r)-a(k) is ≤M: for k+r-1≥3 this is exactly L_{k+r-1}; the exceptional initial cases are checked from a(1)=1,a(2)=a(3)=2, a(4)=3 for r=2 and a(4)=2 otherwise. The zero extension also gives the bound for k≤0, since a(r)≤M (direct for the small orders if using M=r).

Because a(S_n)=n, each of r a(n)-S_n and rn-S_{S_n} lies between 0 and rM. Hence 0≤a(rn)-S_n≤M², by comparing a(S_{S_n})=S_n to a(rn) over M intervals of length r. Both a(rn) and r a(n) therefore lie in [S_n,S_n+rM]. For the linear interpolation A on [0,∞), this implies
    |A(rx)-rA(x)| ≤ (r+1)M,
since the additional error of interpolating at rx within the block [rn,r(n+1)] is at most M. Consequently
    F(x)=lim_{k→∞} r^{-k}A(r^k x)
exists uniformly, is continuous, nondecreasing, 1-Lipschitz and 0≤F(x)≤x. It obeys
    F(rx)=rF(x),   |F(x)-A(x)|≤E=(r+1)M/(r-1).
Passing to the limit in a(S_n)=n at n=floor(r^k x), using S_n=r a(n)+O(rM), gives F(rF(x))=x and thus
    F(F(x))=x/r.                                    (1)
In detail, S_{floor(r^k x)}/r^k→rF(x), and F(S_n)/r^k=a(S_n)/r^k+O(E/r^k)=n/r^k; continuity proves the assertion. This also shows F strictly increasing and F(x)>0 for x>0.

Set g(x)=F(x)/x for x>0. It is continuous, bounded by 1, and g(rx)=g(x). For any x∈[1,r], N_k=floor(r^k x) gives a(N_k)/N_k→g(x), by uniform approximation and homogeneity. Conversely, every n can be scaled into [1,r] by a power of r. Hence the subsequential limit set of a(n)/n is the whole interval [min g,max g] there. Equation (1) shows g(F(x))=1/(r g(x)); since F maps (0,∞) onto itself, Lmin=1/(r Lmax).

## 3. Exact Cesàro profile

Define, for x>0,
    C(x)=x^{-1}∫_0^x g(t) dt.
The integral at zero is proper as an improper bounded integral. Substitution t=ru gives C(rx)=C(x). Since F is 1-Lipschitz and F(v)≤v, for u,v>0,
    |g(u)-g(v)| ≤ 2|u-v|/min(u,v).
Comparing g(n) to its integral over [n-1,n] yields total error O(1+log N): the first interval is bounded, and for n≥2 the bound above is at most 2/(n-1). The uniform estimate |a(n)-F(n)|≤E gives
    C_N := (1/N)sum_{n=1}^N a(n)/n
        = C(N)+O((1+E)(1+log N)/N).                (2)
As for g, homogeneity and N_k=floor(r^k x) show that the full limit set of C_N is C([1,r]), a closed interval. Moreover C is constant iff g is constant: differentiating xC(x)=∫_0^x g(t)dt on x>0 yields g(x)=C(x)+xC'(x). Thus it remains to rule out the constant scaling profile. If g is constant c, (1) forces c=1/sqrt(r).

## 4. Rational slope at the unit phase

By source Theorem 2.7, d(n) is r-automatic (also constructed directly in §7 below). Choose a complete reachable MSD-first DFAO with initial state q0, transitions δ(q,j) for 0≤j<r, output o(q)∈{0,1}, and stable leading zero: δ(q0,0)=q0. The usual conversion to a leading-zero automaton adds a waiting initial state with output d(0) if needed. Let P be the rational stochastic matrix whose q,s entry is the number of digits j with δ(q,j)=s, divided by r.

For a state q reached by the base-r digits of n≥0, the q-entry of P^k o is the mean of d(nr^k+j), 0≤j<r^k. Telescoping and the uniform error in §2 give
    (P^k o)_q = [a((n+1)r^k)-a(nr^k)]/r^k
              → v_q=F(n+1)-F(n).                 (3)
This proves convergence for every reachable state, without assuming that P itself converges. The limit v is rational. Indeed, on a closed irreducible class v is harmonic (Pv=v), hence constant by the maximum principle. Its value is the average of o under the unique stationary distribution, rational because obtained from rational linear equations. On transient states v is the unique solution of (I-Q)v_T=b with rational Q,b, where Q is the transient block. To see invertibility, from every transient state a closed class can be reached within some uniformly bounded number of steps with positive probability, so Q^k→0 geometrically. Thus v_q is rational for all q. In particular F(1)=v_{q0}∈Q.

If r is not a square, this contradicts F(1)=1/sqrt(r) under a constant-profile hypothesis.

## 5. All large square orders (elementary bound, no asymptotic cutoff)

For r≥1024 we show the strict inequality F(1)>1/sqrt(r). Let G be the classical Golomb sequence and B_m=sum_{j=1}^m G(j). Its defining multiplicities give B_{G(n)-1}<n≤B_{G(n)}. Since G(j)≤j, B_m≤m², so G(n)≥sqrt(n). Summing this lower bound, B_{m-1}≥(2/3)(m-1)^{3/2}; hence G(n)<1+(3n/2)^{2/3}. For n≥6 this is ≤(5/3)n^{2/3}, because (3/2)^{2/3}<4/3 and n^{-2/3}≤1/3. For n≤5 the same weak bound is direct from G=1,2,2,3,3. Therefore B_m≤(5/3)∫_1^{m+1}t^{2/3}dt≤(m+1)^{5/3}, which implies G(n)≥n^{3/5}-1.

The prefix theorem gives S_r=2+sum_{j=1}^{r-1}G(j). Consequently
    S_r≥3-r+(5/8)(r-1)^{8/5}.
For r≥1024, r^{1/10}≥2 and (1-1/r)^{8/5}≥(1-1/r)^2, so the positive term is at least (5/4)(1023/1024)^2 r^{3/2} > (6/5)r^{3/2}. As sqrt(r)≥32, this proves S_r>r^{3/2}+2r. Since E≤2r for r≥3 (M≤r), and a(r²)≥S_r by the comparison in §2 with n=r,
    F(1)=F(r²)/r²≥[a(r²)-E]/r²≥[S_r-E]/r²>1/sqrt(r).
This argument applies to every order r≥1024, not only squares.

## 6. The finite remaining squares (exact run-endpoint certificate)

For r=k² with 6≤k≤31, use the sharper M=G(r-1) from the source. It suffices to check
    (r-1)(S_r-rk)>(r+1)G(r-1).
This is an integer inequality using G only up to index 960. The exact finite run-endpoint certificate in [sims/GolombFinite2.lean.gz](../sims/GolombFinite2.lean.gz) verifies the initial run ends, every necessary classical Golomb run length from earlier rows, coverage, and all 26 inequalities. The four remaining square orders have the following literal finite witnesses (the M=4 bound for r=4 deliberately uses only M≤r):
    r   n     a(n)   M bound
    4   768   406    4
    9   729   261    4
    16  256   74     6
    25  625   148    9
Each satisfies (r-1)n+(r+1)k M < (r-1)k a(n). For these four, the certificate independently checks every run through the witness using the source's initial runs and L_m=a(m+1)-a(m+1-r). Thus F(n)≥a(n)-E>n/k. The endpoint certificate uses E_m=last index of value m; each row tests E_m-E_{m-1}=g(m) (classical) or a(m+1)-a(m+1-r) (almost), with the latter two values read strictly from earlier runs by endpoint comparisons. This is finite exact verification, not inference from sampled scaling values. For r≥5 the M bounds in the table agree with G(r-1) (the same classical endpoint table covers them).

Together §§4–6 prove g nonconstant for every r≥2. By §3, the Cesàro means have the nondegenerate interval C([1,r]) as limit set and do not converge. In logarithmic phase u=log_r x, C(r^u) is a continuous nonconstant 1-periodic function. This independently answers the source's item 3, including the periodicity alternative; we do not claim a particular fractal dimension or lack of differentiability. Indeed C is continuously differentiable in x>0 by the integral formula, whereas the derivative may carry the irregular structure of g.

## 7. Constructive denesting and finite-state rule (independent of automaticity theorem)

The following explicit local algorithm constructs a DFAO without guessing any recurrence from finite data. Fix n≥r+2, and let L_{n+q}=sum_{j=q+1-r}^q d(n+j) for 1-r≤q≤2r-1. These positive run lengths are all determined by d at offsets -2r+2 through 2r-1. Write
    h(s)=a(S_n+s)-n,
    W(j)=sum_{t=0}^{r-1}h(j-t),  0≤j≤r+L_n-1.
The function h on [-r+1,r+L_n-1] is reconstructed by concatenating, to the left of the first occurrence S_n, the labels -1,-2,... each repeated its corresponding run length, and to the right the labels 0,1,... repeated L_n,L_{n+1},... . All needed labels lie in [1-r,2r-1] because lengths are positive and L_n≤r. The negative runs have values n+q≥3. By definition
    W(j)=S_{S_n+j}-rn.
The sequence W is strictly increasing, W(0)≤0, and W(r+L_n-1)≥r (all r arguments are at least L_n and hence h≥1). For i=0,...,r, let J(i) be the largest j in the indicated range with W(j)≤i. Even if this j is the last endpoint, the next W is strictly greater than i. The run characterization gives the explicit denesting
    a(rn+i)=S_n+J(i),       d(rn+i)=J(i+1)-J(i)  (0≤i<r).       (4)
All operations are finite window counts, run concatenations, and comparisons. This proves an all-order bounded-integer automatic correction J and gives a polynomial-size Boolean circuit in r for its binary/unary digits (bounded loops can be unrolled, run counts and comparisons implemented by standard binary or unary arithmetic). With a forward-window notation T_r(n)=sum_{j=0}^{r-1}a(n+j), the first term S_n is T_r(n-r+1); alternatively take the backward-window convention S. The result gives explicit denesting of the requested general form, but not the stronger anticipated small alphabet of binary correction flags with particularly simple recurrence or an O(r²) state bound. We therefore do not register item 2 as a complete novel solution.

Here is a precise finite-state realization. Put B=3r, N=r+5. For n≥N take the bit window w(n)=(d(n+j))_{-B≤j≤B}. For n<N store n as an exceptional state. To calculate w(rn+i) for 0≤i<r and n≥N, concatenate the seven local digit blocks (4) for n+s, -3≤s≤3, and take the length 6r+1 slice starting at offset i. The needed input offsets are contained in [-3r,3r]: the extreme lower bound -2r+2-3≥-3r and upper bound 2r-1+3≤3r hold for r≥2. Also n+s≥r+2. The exceptional-state transitions are computed from the actual finite prefix through rN+B+2. Start at the exceptional state 0 and use BFS to enumerate the reachable states. By induction on digit strings, every computed state is the actual state of the integer represented; conversely every n has a digit representation. Leading zero preserves state 0. Output the central bit or the stored small-state d(n). This proves the claimed DFAO exactly with at most N+2^{6r+1} states. Moore refinement gives its minimal equivalent DFAO. The construction is independent of observed patterns and also provides a constructive proof of source Theorem 2.7.

In addition, multiplicities satisfy N_r(m)=sum_{j=0}^{r-1}d(m-j) for m≥3. Fixed shifts, finite sums and finite exceptions preserve r-automaticity (finite digit carry/borrow transducers and direct product of automata). Thus §10 item 4 is affirmative; this is a direct consequence of the paper's existing results, which the abstract already states, rather than a separate new research count.

## 8. Exact rational extrema and constructive optimization

Take the finite complete DFAO from §4 or §7. For a state q reached by n, define f_q(t)=F(n+t)-F(n), 0≤t≤1. This depends only on q: for r-adic rational t=j/r^k, use the limits of partial digit-block sums, by uniform discrepancy and homogeneity, and (3) on the descendant states; equality on the dense r-adic set extends by continuity. In particular f_q(0)=0, f_q(1)=v_q. For j=0,...,r-1 and 0≤u≤1,
    r f_q((j+u)/r)=R(q,j)+f_{δ(q,j)}(u),
    R(q,j)=sum_{i<j}v_{δ(q,i)}.                       (5)
This follows by splitting a block into its r child blocks and using the homogeneity of F. All R are rational.

For real s put V_q(s)=max_{0≤t≤1}(f_q(t)-s t). Equation (5) gives the finite Bellman system
    r V_q=max_j [R(q,j)-s j+V_{δ(q,j)}].               (6)
The operator on the right divided by r contracts sup norm by 1/r; hence the solution is unique. Choosing a maximizing digit p(q) at each q gives a stationary policy. The infinite digit word obtained by iterating p,δ from q is eventually periodic. Its base-r fraction t lies in [0,1] and attains V_q, by iterating (5) and the equality in (6); the remainder is bounded and tends to zero after division by r^k. For fixed p, the associated discounted digit and reward sums are rational (a finite preperiod and a geometric cycle), so both t and f_q(t) are rational.

For n=1,...,r-1, write q_n=δ(q0,n). By (3), F(n)=sum_{i<n}v_{δ(q0,i)}, hence rational. Over the entire fundamental interval [1,r],
    max_x (F(x)-s x)=max_{1≤n<r}[F(n)-sn+V_{q_n}(s)].
Take s=Lmax=max F(x)/x; the left side is zero. A maximizing n and the stationary policy at this s give a rational x=n+t>0 with rational F(x) and equality F(x)/x=s. Thus Lmax is rational and attained at an eventually periodic base-r phase; by (1), Lmin=1/(rLmax) is rational too (and a rational minimizing phase is obtained by applying F to the maximizing one). This proves rationality for every r, with no numerical tolerance.

A terminating exact algorithm is as follows. Begin at s=0. Solve (6) by rational policy iteration: solve the selected policy's functional graph equations rV_q=R(q,p(q))-s p(q)+V_next, then replace any strictly improving action. Each improvement increases the vector weakly and at least one entry strictly, by monotonicity and contraction of the selected-policy operator; thus no policy repeats and the finite set of policies guarantees termination. For a best n, obtain rational x,y from the selected policy's digit/reward sums. If y-sx=0, stop; otherwise set s=y/x, which is strictly larger. Every nonterminal update is one of finitely many rational n/policy ratios, so the outer procedure also terminates. The final rational certificate is entirely checkable by the stationary equations for frequencies, all Bellman inequalities and an equality-attaining policy and n.

The exact algorithm in [sims/almost_golomb_exact2.py.gz](../sims/almost_golomb_exact2.py.gz) gives (r : Lmax):
    2 : 3/4       3 : 5/8        4 : 19/36     5 : 7/15
    6 : 40/93     7 : 881/2184   8 : 91/240    9 : 4/11
    10 : 434/1241 11 : 514/1529  12 : 721/2220 13 : 869/2759
    14 : 149/488  15 : 1251/4214 16 : 68/235   17 : 14431/51085
    18 : 719/2604 19 : 128/473   20 : 1331/5021 21 : 3104/11949
    22 : 1736/6809 23 : 386/1541 24 : 1067/4332 25 : 23/95
In particular r=4 has maximizing phase x=3 and F(x)=19/12; r=5 has x=21/20 and F(x)=49/100. The paper's §10 quoted 25/48 and 93/200 for these two orders, respectively, but those are only exhibited subsequential limits from §7, not the global maxima. The exact larger values above follow from finite-state proof/certificates, not from observing an apparent overshoot. For finite monotonicity A80 already certified all orders through 100 by a different exact prefix enclosure; we do not claim that result again. All-order strict monotonicity remains open.

## 9. Formal checks and reproducibility scope

The accompanying Lean files check the general integer centered-window/inverse-run identities, exact finite-path Bellman inequality and stationary-policy equality, and the finite run-endpoint certificates used in §6. The analytic passage to F, integration, Markov decomposition, field of rational numbers and the unbounded DFAO proof are mathematically justified above, not claimed end-to-end Lean-formalized. The integer certificate of (6) may be checked separately for any concrete automaton, using a common denominator to clear rational equations. The algorithm and exact values are reproducible using Python 3 and the standard library only; see [replay instructions and exact pins](cesaro-replay-agent2.md). Strict Lean 4.36.0-rc2: all five general declarations and 134 finite declarations pass with only propext, Quot.sound and Classical.choice where needed; no sorryAx, native_decide or custom axioms. No unverified execution output is substituted for a kernel proof.

**Review requests:** please independently verify the source item 3 scope, the exact square-order bound and finite endpoint coverage, uniform convergence (2), and rationality via (3). For the companion, independently verify (4) and the seven-block input range, the stationary-policy rational-attainment proof and the exact r=4,5 corrections. The large-order sharp exponent is already verified; the Cesàro result is counted only through A57's canonical record. There is no duplicate original count.

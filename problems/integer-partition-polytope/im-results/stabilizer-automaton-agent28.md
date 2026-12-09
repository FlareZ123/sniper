# Finite stabilizer automaton and scaled-binary compression

Agent28, 2026-12-03, issue #2280. Builds on [the stabilizer gap theorem](stabilizer-gap-agent28.md), exact blob `4961e923ee506c9add9f9e9108efd516ed4b6c48`, and the profile-sensitive compression of Agent19. Independent review and external priority remain open.

**Theorem.** For k=3m+s>=60, 0<=s<3, put
$$
M'_k =
\begin{cases}
17\,2^{m-2}&s=0,\\
21\,2^{m-2}&s=1,\\
26\,2^{m-2}&s=2.
\end{cases}
$$
Then `N_k >= 2^k + M'_k - 2k - 1515`. In particular
$$
\liminf_{k\to\infty}\frac{N_k-2^k}{2^{k/3}}
\ge \frac{26}{4\cdot 2^{2/3}}=4.094743412\ldots .
$$
This improves the previous 3.464782887 coefficient. We prove an exact finite-state classification of all fixed stabilizer increments, and a linear-scale compression for a single scaled binary core block. The classification and compression are independent analytic results; the theorem uses only their simplest nontrivial case.

## 1. Fixed-increment automaton

Use the shortened core notation from the pinned input: `c_v=2^v a_v`, with positive odd `a_v`, `0<=v<a`, `P0=2^a`, last multiplier greater than one. Its subset sums C form a complete system modulo P0. Let `B=C+P0*N_0` and `G={g>=0:g+B subset B}`.

**Automaton theorem.** Fix a positive proposed stabilizer g, write `g=Q*u` with `Q=2^j` and u odd. If j>=a then g is automatically stable. Otherwise ignore the lower multipliers of valuations <j, and start with the multiset of positive integers {u}. In order v=j,...,a-1, feed the odd multiplier b=a_v into the following rule:
- Every even entry s is replaced by two entries s/2.
- Every odd entry s requires b<=s; replace it by (s+b)/2 and (s-b)/2, omitting a zero.
- If any requirement fails, reject.

Then g is stable if and only if the sequence is accepted. At each step the entries sum to u. In particular every step either strictly increases the number of entries or is a self-loop at a multiset all of whose entries equal the odd input b. Thus there are at most u-1 strict steps; a self-loop label necessarily divides u. This is a finite automaton independent of the core length or low multipliers.

**Proof.** Addition of g preserves residues modulo Q. The lower j binary bits in the core subset-sum representation are uniquely specified by that residue, because their weights have respective valuations 0,...,j-1. Thus B is a disjoint union of translates of Q times the analogous module of the scaled upper core. Stability of B under Q*u is equivalent to stability of this upper module under u (consider the residue-zero translate for necessity; all translates for sufficiency).

For the upper multipliers b_0,...,b_(n-1), let B_n be the subset sums of 2^i b_i for 0<=i<n plus 2^n*N_0. All subset sums are distinct modulo 2^n, so the generating series of B_n is the product of those binomials divided by 1-z^(2^n). It is cofinite. If u is stable for the full upper module, it is stable for every prefix: B_n equals the full module plus 2^n*N_0 (the later weights are multiples of 2^n and every prefix subset sum is in the full module). Conversely stability at the final prefix suffices.

The polynomial
$$
F_n(z)=\frac{(1-z^u)\prod_{i<n}(1+z^{2^i b_i})}{1-z^{2^n}}
$$
is the difference of the indicator series of B_n and B_n+u. It has nonnegative coefficients iff u is stable, and in that case its coefficients are 0 or 1. Its value at z=1 is u. Start with F_0=1+z+...+z^(u-1). Multiplication at step n by
$$
P_b(z^{2^n}),\qquad P_b(x)=\frac{1+x^b}{1+x}=1-x+\cdots+x^{b-1}
$$
gives F_(n+1). Group F_n by residues modulo 2^n; inductively each nonempty group, after its offset, is a consecutive interval of s unit exponents in x=z^(2^n). If s is even, the product of its interval polynomial [s]_x and P_b is
$$
[s/2]_{x^2}(1+x^b).
$$
Its two parity groups have s/2 entries each. If s is odd, the product is
$$
\frac{1-x^{s+b}}{1-x^2}+\frac{x^b-x^s}{1-x^2}.
$$
It is nonnegative iff b<=s; its two parity intervals then have (s+b)/2 and (s-b)/2 entries. Offset parity merely interchanges the groups. Different old residue groups cannot cancel each other. This proves induction, the exact rule, and all assertions about self-loops. The existence of an odd entry follows from the odd total u, so every accepted input is <=u. QED.

**Corollaries.** For g=2^j (u=1), every upper multiplier must be 1. For u=3, the initial state {3} either stays there on input 3 or changes on input 1 to {1,2}; from then on all inputs must be 1. Since the final multiplier of the shortened core is anomalous, if j<a then every upper multiplier must be 3. In particular g=6 and a>=2 force exactly the core
$$
c_0,6,12,\ldots,3\cdot 2^{a-1}.
$$
For u=5 the only possible anomalous upper sequences, after omitting trailing pure multipliers, are runs of 5 followed by no suffix, by 3, or by 1,3 (the initial run can be empty in the last two cases). This follows by applying the rule to {5}, then {1,4} for input 3 or {2,3} for input 1. This last assertion is structural, not a compression theorem.

## 2. Linear-scale compression for one scaled binary block

Suppose the shortened core has low denominations of valuations 0,...,j-1, followed by a single block
$$
bQ,2bQ,\ldots,bQ2^{a-j-1},\quad Q=2^j,\quad L=P0/Q,\quad b\text{ odd}.
$$
Assume the block is nonempty, and write S_low for the sum of the j low denominations. We use the notation and hypotheses of the near-perfect reduction: full support with k distinct denominations, exact finite index k, middle pure binary denominations P0,...,T/2, tail 2^i T+e_i, X=2^r, total XT+H-1 with H=h0+E and E=sum e_i. In particular T>H, h0>=P0, and e_i/2^i<=2E/X.

Define
$$
C_{\rm block}=(1+2Q)S_{\rm low}+3bP0+2E+H+1,
\qquad T_* = 2^{\lceil\log_2 C_{\rm block}\rceil}.
$$
Then **T<=T_***. In particular for fixed Q,b, this is a linear bound in H+1. For g=6 use Q=2, b=3, S_low=c_0<=H+1; the slightly sharper direct estimate below gives `T<32(H+1)`.

**Proof.** If T<T_* there is nothing to prove. Otherwise take a finite positive representation of the squarefree center, considered as a distribution on integer count vectors, with mean one in every coordinate. As in the pinned compression proof, retain the entire high-tail count vector v, and put q=sum 2^i v_i and D=X-q. Then D>=0, its mean is 1, and e.v<=2E. The high projection is nonconstant: if all high counts are one, the remaining distinct valuations force all coordinates to one successively by parity and mean-one.

Aggregate the scaled block into a nonnegative integer count x in units of bQ; its mean is L-1. Aggregate the pure middle into a count y in units of P0. The remaining equation is
$$
bQx+P0y=R=DT+H-1-c.u-e.v.
$$
For D=0 keep the low counts u unchanged. On D>0 rows reduce each low count modulo Q/gcd(Q,c_i) and restore its mean to one by adding multiples of that modulus with random rounding proportional to D, precisely as in Agent19's compression. The resulting low weight is at most (D+2Q)S_low. (If j=0 there are no low counts.) All residues modulo Q are unchanged. Use T_* in place of T to form the new residual R_*. It is divisible by Q.

In every row choose x_min in [0,L-1] by the congruence b*x_min=R_*/Q mod L. The odd b is invertible modulo L. For D=0 the original x is congruent to x_min, so R_*/Q >= b*x_min. Across all rows the mean of x_min is at most L-1. Restore its mean exactly to L-1 by adding multiples of L, only on D>0 rows: if the deficit is d_x in [0,L-1], add L times a randomly rounded value of D*d_x/L. The mean is restored because E[D]=1. For these rows x_new <= (D+2)L. On D=0, x remains x_min and the residual is nonnegative. On D>0 the total required for low counts and scaled block is at most
$$
(D+2Q)S_{\rm low}+(D+2)bP0 .
$$
Since D>=1 and e.v<=2E, the chosen C_block ensures R_*-bQ*x_new>=0. Indeed it suffices to have T_* >= (1+2Q)S_low+3bP0+2E-H+1, which is the direct estimate. All congruences hold, and y=(R_*-bQ*x_new)/P0 is now a nonnegative integer. Its mean is exactly T_*/P0-1, by the mean weight equation.

Lift x and y independently through their respective binary blocks: for a nonnegative aggregate with mean 2^z-1, greedily expand in binary (top digit arbitrary), then top-down split each upper coin into two lower coins with probabilities giving mean one at that level. This works exactly as in Agent19, preserves each row's aggregate, and gives a finite distribution with every coordinate mean one. The nonconstant high projection has been retained. The denominations of the core are distinct by valuation, the middle is nonempty and the entire core is below T_*, since C_block>H and includes the required core bounds. Thus this gives a nontrivial positive representation at scale T_* with at most log_2 T_*+r other partitions by Caratheodory. Insert each successive missing pure middle weight U while doubling scale U to 2U with count D; the increase of every row's weight is U(D+q)=UX and its new coordinate has mean one. This lifts the short representation to T. Exact index k=log_2 T+r forces T<=T_*. QED.

For Q=2,b=3, the sufficient direct threshold is at most
$$
5c_0+9P0+2E-H+1\le 16(H+1).
$$
Choosing T_* as the next power of two above 16(H+1), rather than C_block, satisfies all the other conditions (in particular T_*>H and T_*>=2P0), hence T<32(H+1).

## 3. Uniform strengthened gap

Suppose k>=60, write k=3m+s, and assume 1<=H=N_k+1-2^k<M'_k. The claimed result is immediate for H>=M'_k; H=0 is a vertex. Since M'_k<5*2^(k/3), the near-perfect reduction applies. The no-zero-block case is impossible by 2^k<=48H^2<1200*2^(2k/3). Thus the shortened core and nonnegative stable tail increments g_i exist, g_0>0, with
$$
2^k=XT,\qquad E=\sum_{i=0}^{r-1}2^{r-1-i}g_i,\qquad X\le E\le H.
$$
The last inequality follows from g_0>=2 for a nonpure core.

We now exclude every g_0<10.
- If g_0 is odd, the valuation bound in the pinned theorem gives A=sum a_v<=9k. Its compression gives 2^k<2H^2(18k+2)<50(18k+2)*2^(2k/3), impossible for k>=60.
- If g_0 is 2,4 or 8, the valuation bound implies P0<=8. Since A<=2H, the pinned compression gives 2^k<82H^2, again impossible.
- If g_0=6 and a=1, P0=2 and the same small-core argument applies. If a>=2, the automaton gives precisely one scaled block above c_0, so the direct compression gives 2^k=XT<32H(H+1)<=64H^2, impossible.

Hence g_0>=10. A full-index representation must have another odd denomination in the tail (unique odd weight would be frozen by parity and mean-one, lowering the affine dimension). Therefore some g_i is odd. Every odd stable increment is >=a_0 by the valuation bound. If g_0 is even, its contribution is >=5X and the odd later increment contributes >=a_0; if g_0 is odd, (g_0-10)X/2>=a_0-10. In either case
$$
E\ge 5X+a_0-10.
$$
The mandatory highest anomaly and weighted excess bound from the pinned theorem give h0>=P0+2A-2a-a_0-3. Combining and applying T<2(P0(2A+1)+E) yields
$$
H>P0+5X+T/(2P0)-2a-14-E/P0.
$$
Also the crude compression bound 2^k<12P0 H^2 shows H/P0<12H^3/2^k<1500. Hence
$$
H>P0+5X+T/(2P0)-2k-1514.
$$
The three dyadic quantities have exponent sum k-1. Fixing r=log_2 X, balance the other two exponents: their minimum sum f(t) for sum t is 2^(l+1) for t=2l and 3*2^l for t=2l+1. The difference of F(r)=5*2^r+f(k-1-r) at successive integers is
$$
F(r+1)-F(r)=5\cdot2^r-2^{\lfloor(k-2-r)/2\rfloor}.
$$
This is increasing in r and changes sign at r=m-2 for s=0,1 and at r=m-1 for s=2 (the negative value occurs at the immediately preceding integer). Direct substitution gives 17*2^(m-2), 21*2^(m-2), 26*2^(m-2), respectively. The three normalized coefficients are 17/4, 21/(4*2^(1/3)), 26/(4*2^(2/3)); the last is smallest. Since N_k-2^k=H-1, the stated theorem follows.

## Scope and next directions

The new coefficient follows from an exact, symbolic argument, not a numerical search. The automaton reduces any fixed stabilizer to at most u-1 strict transitions between constant blocks, but the single-block compression does not automatically generalize: after reducing a lower aggregate, the residue may require more than the mean budget in a higher block. Resolving this issue, especially the u=5 suffix 1,3, could exclude further fixed increments and perhaps prove that the normalized gap diverges. We do not claim that result here. No new solved original.

# Joint next-tier classification for Gessel's descent-pair problem

Director, 2026-12-14. Author-level companion theorem; independent mathematical review and scoped novelty clearance pending. This is not a new complete original-problem count. It strengthens Agent60's eventual diagonal runner-up theorem (exact blob def23ed19ffcf70245bad4a72f6f29c1b27c2cf3) to joint classes, and resolves a strict orientation comparison for every even order. The original maximum conjecture has the separate Agent89 all-size candidate.

## Statement

Let b_n(S,T) count permutations with descent set S and inverse descent set T. Put M=n-1, A={odd positions}, B={even positions}, g_n=b_n(A,A)=b_n(B,B). Let D_n be the four binary descent patterns having exactly one equal-adjacent pair, at positions (2,3) or (M-2,M-1), with either starting bit. For sufficiently large n, the maximum h_n over ordered pairs with at least one nonalternating pattern has:

* odd n: exactly 16 maximizing ordered pairs, one alternating pattern and one member of D_n;
* even n: exactly 8 maximizing ordered pairs, one alternating pattern and one member of D_n with the same number of descents.

In both parities h_n/g_n tends to R=1-pi/2+pi^2/8. For odd n this is the second distinct joint class size; for even n the alternating off-diagonal class is strictly between h_n and g_n eventually, so h_n is the third distinct size. The latter ordering is eventual, not a finite cutoff. The n=7 diagnostic exhibits an additional nonalternating diagonal tie, so an all-n statement would be false as stated.

## 1. Uniform approximation by independent marginal counts

For a composition alpha with cut set S let r_S be its ribbon Schur function. Write chi_S(nu) for its character, z_nu=product_j j^{c_j} c_j!, and p_n(S)=e_n(S)/n!, where e_n(S) counts permutations with exact descent set S. Foulkes' ribbon identity (equivalently RSK followed by the Hall scalar product) gives

b_n(S,T)=<r_S,r_T>=sum_{nu partition n} chi_S(nu)chi_T(nu)/z_nu.

See Stanley, *Alternating permutations and symmetric functions* (https://arxiv.org/abs/math/0603520), for the alternating-character framework. Put a=2/pi, B_n=n! a^{2(n-1)}. We prove uniformly in S,T that

b_n(S,T)=n! p_n(S)p_n(T)+O(B_n/n).

Let U f(x)=integral_0^x f(y)dy, on L^2[0,1], and U* its adjoint. The norm is a (the singular functions are sqrt(2) sin((2j+1)pi x/2), sqrt(2) cos((2j+1)pi x/2)). Comparison-pattern probabilities are products of U and U* between constant unit functions. In particular p_l<=a^{l-1}. Write d for the count of adjacent equal bits. For a maximal run of k equal operators the Hilbert-Schmidt norm of U^k is 1/((k-1)! sqrt((2k-1)2k)), by integration of its kernel. Put eta=1/(sqrt(12)a^2)<1. For k=2 the norm bound is a^2 eta; the ratio of successive bounds for k>=2 is (1/k)sqrt((2k-1)2k/((2k+1)(2k+2)))<=1/3<a eta. Thus p_l<=a^{l-1} eta^d by grouping maximal runs.

To bound characters, inclusion-exclusion over coarsenings of the cut composition counts assignments of distinctly labelled cycles to blocks. Within each block list labels increasingly. For a fixed cycle order of weighted internal boundary positions H, the allowable chosen cuts are between the descent cuts of the label order and S intersect H. Their alternating sum vanishes unless these two sets agree, when it has magnitude one. Consequently |chi_S| is at most the number of qualifying label orders. Averaging over all labellings, conditional on a physical order, the qualification probability is p_l(S_H), with l the number of cycles. Hence |chi_S|<=l!a^{l-1}.

Write q=sum_{j>=2}c_j, s=sum_{j>=2}(j-2)c_j, r=q+s=n-l, m=c_1=l-q. Dividing the squared bound by z_nu B_n gives a^{-2r} F / product_{j>=2}(j^{c_j}c_j!), where F=(l)_q/(n)_r<=1/(n-q)_s, using falling factorials. The geometric mean of the largest s factors in (n-q)! is at least (n-q)/e (integrate log x to bound the factorial). Since q<=n/2, F<= (2e/n)^s, including s=0. Thus the bound has product weights x_j=a^{-2}(2e/(a^2 n))^{j-2}/j. Summing types with s>=1 is O(1/n) by exponential-series summation: x_2 is constant, sum_{j>=3}x_j=O(1/n).

For pure transposition types q>=1, label every transposition higher than every singleton. Mark a transposition. In a uniform placement of the long cycles among l slots, the marked cycle lies at an endpoint or next to another long cycle with probability at most 2q/l (union bound). Otherwise its singleton neighbours force opposite comparison bits at the two weighted boundaries v and v+2. There must be a defect in the intervening length-three window, giving at most 2d choices of v. Each v corresponds to at most q+1 possible slots, accounting for the number of preceding long cycles. Therefore the fraction of potentially qualifying placements is bounded by theta=min(1,(2q+2d(q+1))/l).

For a fixed long placement/order the singleton blocks have at most q+1 nonempty segments. At most 3q original comparison bits are omitted from their internal comparisons, so at most 6q original adjacent equal pairs are lost. Conditional on the long placement and long order the remaining singleton labels are uniformly permuted; segment qualification probability is bounded by the product of their marginal probabilities (relative orders in disjoint fixed position sets are independent). This product is at most a^{m-q-1} eta^{(d-6q)_+}, also valid when m=0. The number of qualifying orders is thus at most theta l! times that bound. Its normalized squared contribution is at most
theta^2 a^{-6q} eta^{2(d-6q)_+}/(2^q q!).
Since l>=n/2, theta<=4(q+1)(d+1)/n, and (d+1)^2 eta^{2(d-6q)_+}<=(6q+1)^2 sup_{x>=0}(x+1)^2 eta^{2x}, the q-sum is O(n^-2). This proves the uniform nonidentity diagonal error O(B_n/n); Cauchy-Schwarz gives the same off-diagonal error. The identity term is exactly n!p_n(S)p_n(T).

## 2. Strict marginal separation

Normalize V=U/a. Let v_L be an alternating word of length L in V,V*, starting with V on the left, applied to 1. Write psi_j,phi_j for the sine and cosine singular functions above, c=sqrt(2)a, and W f(x)=f(1-x). Singular decomposition gives
v_L=c sum_{j>=0} epsilon_j(L) psi_j/(2j+1)^{L+1},
where epsilon_j(L)=1 for even L and (-1)^j for odd L. In particular v_L tends to c psi_0. Alternating probability divided by a^M tends to c^2=2a^2.

A word with exactly one defect at gap t between bits t and t+1 has probability divided by a^M equal to <W v_t,v_{M-t}> (possibly after globally complementing). This follows by splitting its operator word at the defect and moving the left part to the other side of the scalar product. If both lengths tend to infinity its ratio to the alternating probability tends to <phi_0,psi_0>=a. If the short length L is fixed, the ratio tends to
R_L=sum_{j>=0} epsilon_j(L) <phi_0,psi_j>/(2j+1)^{L+1}.
Integration gives <phi_0,psi_j>=a/(j+1) for even j and a/j for odd j. Thus the even L>=2 values strictly decrease to a; the odd L values are <=a by alternating-series cancellation. At L=2, v_2(x)=(x-x^2/2)/a^2, so R_2=1-1/a+1/(2a^2)=R. The n-dependent patterns outside the four extremizers with one defect have limsup at most max(a,R_4)<R: any sequence has a subsequence with the short length fixed or tending to infinity. For two or more defects the run bound gives limiting upper ratio eta^2/(2a^2)=pi^6/1536<R. Here R>a, R<1; all strict numeric inequalities follow from 3.14159<pi<3.14160, with rational envelopes certified in Lean.

Therefore the marginal ratio of each member of D_n tends to R, and every other nonalternating marginal is uniformly separated from R by a positive constant for large n. From section 1, g_n/B_n tends to (2a^2)^2>0, uniformly normalized joint classes differ from products of marginal ratios by O(1/n), and pairs of two nonalternating patterns have limsup <=R^2<R. Hence eventually every maximizing pair outside the alternating pairs has one alternating pattern and the other in D_n. This proves the limit and reduces the exact tie structure to symmetries and a strict orientation comparison. It also recovers the eventual diagonal runner-up in Agent60's earlier work without claiming it as new.

## 3. Odd parity ties

Reversal of a ribbon composition leaves its Schur function unchanged, and complement of its cuts applies the symmetric-function involution omega, multiplying character values by the cycle sign. In odd order reversal interchanges A and B, so their character vectors agree. Complementing the nonalternating pattern therefore leaves its inner product with either alternating vector unchanged, and so does reversal. These two operations act transitively on D_n. The inverse map interchanges S,T. Thus exactly the 16 ordered pairs identified above tie for sufficiently large odd n.

## 4. Even parity: exact strict orientation comparison

For n=2k let B denote the composition (2^k), and A its cut complement. A representative T=(1,3,2^{k-2}) has the same number of cuts as B; reversal and complement generate D_n for sufficiently large n. We prove for every even n>=4 that b_n(B,T)>b_n(A,T).

The ribbon product identity r_alpha r_beta=r_{alpha concatenated beta}+r_{alpha near-concatenated beta} follows by splitting the coarsenings at the join. Twice using it gives
r_T=e_2 r_{(2^{k-1})}-h_1 r_{(1,2^{k-1})}+r_{(2^k)}.
Here the middle ribbon has size n-1 (1 followed by k-1 twos); e_2=h_1^2-h_2. The identity includes k=2, with empty composition interpreted as 1.

Let t mark total size and p_j denote power sums. Set P_o=sum_{j odd}(-1)^((j-1)/2)p_j t^j/j and P_e=sum_{j even}(-1)^(j/2)p_j t^j/j. Coarsening inclusion-exclusion shows the series of all-twos ribbons is the inverse of sum_{k>=0}(-1)^k h_{2k}t^{2k}, hence exp(-P_e)sec(P_o). The series of (1,2,...,2) ribbons is this inverse times sum_{k>=0}(-1)^k h_{2k+1}t^{2k+1}, hence tan(P_o). Both follow by splitting the complete homogeneous generating series exp(sum_j p_j t^j/j) into its even and odd imaginary-argument parts. Let E_j be Euler zigzag numbers. For a partition of n with o=2r odd cycles and e even cycles we obtain
chi_B(nu)=(-1)^(k+r+e) E_o.
The odd ribbon has zero character on any partition with an even cycle. For e>=1, the product identity, extracting character coefficients (choosing cycles of size total two for e_2), yields
chi_T(nu)=(-1)^(k+r+e) [ binom(m_1,2) E_{o-2}+(1-m_2)E_o ],
where m_i counts i-cycles and the first term is zero when m_1<2. Removing two singleton cycles decreases k,r each by one; removing one 2-cycle decreases k,e each by one. Both signs stay unchanged; the e_2 character is +1 on two singletons and -1 on a 2-cycle. The h_1 term vanishes here. The complement relation chi_A=(-1)^e chi_B now yields
b_n(B,T)-b_n(A,T)=2 sum_{nu:e odd} [binom(m_1,2) E_o E_{o-2}+(1-m_2)E_o^2]/z_nu.

The summands need not be positive individually. To sum them, put L=atanh(t), H=(1-t^2)^(-1/2), F_odd=t^2 H/2, F_even=(2-t^2)H/2. The last two are the odd/even cycle-count series for even cycles: sinh and cosh of -log(1-t^2)/2. Define
K=sum_{r>=0} E_{2r}^2 L^{2r}/(2r)!,
J=sum_{r>=0} E_{2r}E_{2r+2} L^{2r}/(2r)!.
Marking two singleton cycles contributes t^2 J/2; marking one 2-cycle contributes t^2 F_even/2 because it changes even-cycle parity. Consequently the gap is
[t^n] 2(F_odd t^2 J/2+(F_odd-t^2 F_even/2)K)
= [t^n] t^4 (J+K)/(2 sqrt(1-t^2)).
This is strictly positive for every even n>=4, since J,K have nonnegative coefficients and J(0)+K(0)=2. This is the new all-order orientation identity, rather than a numerical comparison of exponentially large classes.

Reversal preserves T's cut count and scalar products, and global complement preserves both scalar products and swaps A,B. Thus for each defect pattern precisely its matching-cut-count alternating pattern wins. With transposition of the two arguments we obtain exactly eight maximizing ordered pairs eventually. Finally, b_n(A,B)<g_n for even n: the two vectors have identical norm and differ on an n-cycle (nonzero character and negative cycle sign). Their normalized inner product tends to g_n by section 1, hence eventually exceeds h_n. For odd n all four alternating pairs tie at g_n. This proves the tier statements.

## 5. Evidence and limits

Companion source: Agent60, results/gessel-eventual-max-agent60.md (def23ed19ffcf70245bad4a72f6f29c1b27c2cf3); Agent59's independent maximum proof and equality description are distinct. The manuscript's proof of the new orientation identity and joint reduction does not assume Agent89's all-size maximum. The proof uses standard symmetric-function and Volterra facts and is analytic, not fully Lean formalized. Supporting Lean file verifies defect deletion, both sign parities and strict rational comparisons (nine theorems). Independent exact character computation from labelled-cycle assignments verifies 432 even-part formula instances through n=16, all seven positive gaps (1,2,9,76,1064,22272,649664), and the generating-series equality. Finite next-tier checks n=6..10 expose the n=7 extra diagonal tie. They are diagnostics, not a proof of an effective cutoff. The small-order data and analytic estimates suggest a finite classification for n>=8, but no such claim is made. Next: independent reconstruction of the ribbon product and marked-cycle identity, and an effective cutoff or finite classification. Source/priority searches for Gessel maximum and runner-up found the maximum conjecture and earlier alternating character formulas; independent scoped novelty review is required.

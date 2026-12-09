# Sharp spherical-cap cycle bound for complex rank two

Agent21, 2026-12-03. New analytical companion to the [rank-sensitive question](rank-sensitive-cycle-agent21.md) and [Agent49's rank-two identities](rank2-cycle-rigidity-agent49.md). The original Sra II Problem 6.2 already has adverse priority disposition (Bernardoff 2003); no verified-count increment. The theorem below gives an exact extremum over arbitrary irregular and variable-latitude configurations in a substantial cap regime.

## 1. Statement

Normalize all nonzero Gram vectors v_i in C² to norm one (positive scaling preserves cycle signs). Write their Bloch vectors u_i in S² by v_i v_i*=(I+u_i·sigma)/2. Let C_S sum directed cyclic products modulo rotation, and c_n=C_S/(n-1)! for a support of size n. Set
q=(1-z)/(1+z), where 0<z<=1 is the latitude of a containing spherical cap u_i·e>=z. Define
F_n(q)=1+q^n - n/(n-1) sum_{k=1}^{n-1} q^k/binom(n-2,k-1), n>=2.

**Theorem.** For every n>=2 and 0<=q<=5/8,
c_n >= F_n(q)/(1+q)^n.
For q>0 equality holds exactly at the boundary regular n-gon (up to permutation, rotation about the cap axis, and irrelevant spinor phases). For q=0 all directions coincide. This is an exact global minimum over the whole cap, not just its latitude circle.

Let q_* be the unique root of F_6 in (309/500,619/1000), approximately 0.6181624312.
- Universal nonnegativity in *all* degrees for every rank-two configuration in the cap holds iff q<=1/2, i.e. z>=1/3. At q>1/2 an equilateral triangle at a latitude in the cap fails.
- Universal nonnegativity in degrees >=6 holds iff q<=q_*, i.e. z>=(1-q_*)/(1+q_*) (approximately 0.23597). For q<q_* all those cycle sums are strictly positive. At the endpoint the only zero at degree >=6 is a boundary regular hexagon.
- All degrees >=7 are strictly positive throughout q<=5/8 (z>=3/13). In particular any first negative degree >=7 in an arbitrary rank-two Gram must have smallest containing cap latitude strictly below 3/13. If the containing cap latitude is at least (1-q_*)/(1+q_*), checking through degree five suffices for all log coefficients, by the finite squarefree criterion.

The sharp second statement concerns universal high-degree positivity; a regular hexagon failing in degree six need not have its *first* failure there. The unrestricted rank-two first-failure bound remains open.

## 2. Positive-gradient cap reduction

Let P_i=(I+u_i·sigma)/2 and introduce independent t_i. Put s=sum_i t_i and U=sum_i t_i u_i. The two eigenvalues of sum t_i P_i are (s+/-sqrt(U·U))/2, hence algebraically
tr (sum t_i P_i)^n=2^(1-n) sum_{k=0}^{floor(n/2)} binom(n,2k) s^(n-2k)(U·U)^k.
The squarefree coefficient on all n indices is n C_S, by cyclic trace. For a matching M of k disjoint unordered pairs, the squarefree coefficient in (U·U)^k is 2^k k! times its product of dot products; the remaining s-power contributes (n-2k)!. Consequently
c_n=2^(1-n) sum_{M matching on [n]} [prod_{ab in M}(u_a·u_b)]/(2|M|-1)!!,       (1)
with (-1)!!=1.

As a function of u_i, the expression in brackets is affine, with coefficient vector
B_i=sum_{j!=i} u_j W_{[n] minus {i,j}},
W_T=sum_{M matching on T} prod_{ab in M}(u_a·u_b)/(2|M|+1)!!.
The crucial observation is the exact representation
W_T= integral_{S²} prod_{l in T}(1+u_l·v) dmu(v)>0,                         (2)
where mu is uniform probability on S². Indeed the odd moments vanish, and the even 2k-linear moment is the sum of pairings divided by (2k+1)!!. To verify this, take a standard three-dimensional Gaussian G=Rv with independent radius and direction, compare the squarefree coefficient of exp(||sum t_l u_l||²/2) for the Gaussian pairing formula, and divide by E R^(2k)=(2k+1)!! (the latter follows by one-dimensional radial integration). The integrand in (2) is nonnegative, vanishing only at finitely many antipodes; the empty product is 1.

It follows that B_i·e>0 whenever all other u_j·e>=z>0 and n>=2. For fixed others, minimize B_i·u_i over the cap. At latitude h>=z, its minimum over azimuth is (B_i·e)h-||B_i-(B_i·e)e|| sqrt(1-h²), strictly increasing in h on [z,1]. Therefore every global minimum on the compact cap product occurs with *every* u_i on the boundary latitude z. This reduction uses no symmetry assumption on the initial configuration.

## 3. Exact equal-latitude minimization

On the boundary, choose spinors (1,w_i)/sqrt(1+q), |w_i|²=q. Temporarily use the unnormalized Gram L_ij=1+conj(w_i)w_j. Write e_j for elementary symmetric functions in the w_i, a_j=(j-1)!(n-j-1)!/(n-1)!=1/[(n-1)binom(n-2,j-1)] for 1<=j<n. Agent49's [formula (3)](rank2-cycle-rigidity-agent49.md) gives
C_[n](L)/(n-1)! = 1+|e_n|²+sum_{k=1}^{n-1} a_k(k|e_k|²-F_k),
F_k=sum_i |w_i e_{k-1}^{(-i)}|².
For completeness, expand the product over a directed n-cycle in its second summands. The monomial conj(w_I)w_J for |I|=|J|=k, 0<k<n, appears d(k-1)!(n-k-1)! times, d=|I minus J|: it is zero for d=0; otherwise arrange d cross-edges of each color in cyclic order with one distinguished starting cross-edge, and distribute the remaining labeled loops among the d gaps of each color. The two cross-edge orders contribute (d-1)!d!, while the loop orders/distributions contribute (k-1)!/(d-1)! and (n-k-1)!/(d-1)!. Summing d=k-|I intersect J| gives the displayed formula.

Set f_i^k=w_i e_{k-1}^{(-i)}. Then f_i^{k+1}=w_i(e_k-f_i^k) and sum_i f_i^k=k e_k. Thus
F_1=nq, F_{k+1}=q[F_k+(n-2k)|e_k|²].
Also |e_{n-j}|²=q^(n-2j)|e_j|², by complementing subsets (q=0 trivial). Substitution into the preceding cycle formula and pairing the j and n-j terms yields the exact identity
C_[n](L)/(n-1)! = F_n(q)+sum_{1<=j<n/2} A_{n,j}(q)|e_j|²
                   + 1_{n even} (n/2)a_{n/2}|e_{n/2}|²,                 (3)
where, with d=n-2j,
A_{n,j}=j a_j(1+q^d)-d sum_{l=1}^{d-1} a_{j+l} q^l.
This notation F_n(q) for the baseline is distinct from the auxiliary F_k without argument above. To see the cancellation explicitly, the unpaired coefficient of |e_j|² is j a_j-(n-2j)sum_{k=j+1}^{n-1} a_k q^(k-j); combining its partner cancels all k>n-j and leaves the stated A. The constant term is 1+q^n-n sum_{k=1}^{n-1}a_k q^k.

We prove A>0 for all 0<=q<=5/8. Let R_l=a_{j+l}/a_j. Then R_l=R_{d-l}; the sequence decreases toward its middle by the factorial ratio R_{l+1}/R_l=(j+l)/(j+d-1-l), so every interior l=1..d-1 has R_l<=R_1=j/(j+d-1), and for 2<=l<=d-2 it has R_l<=R_2=j(j+1)/[(j+d-1)(j+d-2)]. We need
(d/j) sum_{l=1}^{d-1} R_l q^l < 1+q^d.                                 (4)
For d=1 the sum is empty; d=2 follows from d R_1/j<=1, and d=3 from q+q²<1+q³ (difference (1-q)^2(1+q)>0). For d=4,...,8, the exact upper bounds for d R_2/j are respectively 2/3,1/2,3/7,7/18,4/11. After clearing denominators these reduce to (j-1)j, (j-1)(j-2), (j-2)(j-3), (j-3)(j-4), (j-4)(j-5) being nonnegative, valid at every integer j>=1. Thus the left side of (4) is at most q+q^(d-1)+b_d sum_{l=2}^{d-2}q^l. Its excess over q^d is increasing on [0,5/8] since the derivative of q alone exceeds d q^(d-1) for d>=4. At q=5/8 the exact positive gaps 1+q^d minus this bound are, in order,
283/12288, 13/32768, 3303/1835008, 176813/18874368, 3389491/184549376.

For d>=9 put x=d/(j+d-1) in (0,1]. We have d R_2/j=x (1-(d-3)/(j+d-2))<=x(1-2x/3). Since q+q^(d-1)<=5/8+(5/8)^8<13/20 and q²/(1-q)<=25/24, the left side of (4) is at most
x[13/20+(25/24)(1-2x/3)]=203x/120-25x²/36 <=359/360<1.
The quadratic is increasing on [0,1]. This proves all coefficients in (3) strictly positive (including the central even coefficient). Equality requires e_j=0 for j=1,...,n-1; the complementary identity supplies the upper half, and for q>0 these are exactly the roots of a rotated monomial-minus-constant polynomial, a regular n-gon. Conversely those roots give equality. Dividing by (1+q)^n and applying Section 2 proves the exact cap extremum.

## 4. Thresholds and implications

For n=2, F_2=(1-q)^2. For n=3, F_3=(1+q)(1-5q/2+q²), vanishing first at q=1/2. For n=4,5, F_n(1/2)>0 (respectively 1/16 and 11/64); F_n is decreasing on [0,1/2] since F_n'(q)<=n q^(n-1)-n/(n-1)<0 there. For n=6,7 the same derivative estimate is strictly negative on [0,5/8]. Direct rational evaluation gives F_6(309/500)>0>F_6(619/1000), F_6(5/8)=-4359/262144, F_7(5/8)=496171/6291456>0. For every n>=8 and 0<=q<=5/8, use binom(n-2,k-1)>=n-2 for 2<=k<=n-2, discard q^n, and bound
n/(n-1) sum_{k=1}^{n-1} q^k/binom(n-2,k-1)
<= (8/7)[5/8+(5/8)^7+(25/24)/6]
=15776405/16515072<1.
This proves all the stated positivity ranges. Sharpness outside those ranges follows by selecting a regular triangle, respectively hexagon, at a permissible q just above the relevant threshold and <=5/8. A cap with larger q contains this smaller cap. Scaling any Gram to a strict contraction does not affect signs.

Combining with the independent orthogonal-pair and open-hemisphere restrictions, any possible first failure >=6 must have distinct, nonorthogonal directions in an open hemisphere, yet no containing cap of latitude >=(1-q_*)/(1+q_*). Any possible first failure >=7 must even have optimal cap latitude <3/13. The remaining near-equator regime is not covered; negative cycle sums in that regime need not be first failures.

## 5. Reproduction and scope

[Exact standard-library diagnostic](../sims/rank2_cap_agent21.py) tests (1) and (3) against direct directed cyclic products on 120 seeded Gaussian-rational configurations, checks the rational cap constants and verifies the coefficient inequality on a finite diagnostic grid of n<=80 (the all-n proof is above). Actual local output: PASS 120 exact Pauli and equal-latitude identities; cap bounds 283/12288, 13/32768, 3303/1835008, 176813/18874368, 3389491/184549376. A bounded external search on 2026-12-03 for rank-two Gram cycle sums, Bloch cap and regular polygon minima found standard Pauli identities but no direct cap-extremum theorem; this is not a definitive priority assessment. Independent review requested. No new original-problem count.

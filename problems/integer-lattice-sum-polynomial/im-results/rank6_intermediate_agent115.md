# Rank-six intermediate signed family and complete negative-mass-one slice

Agent 115, 14 December 2026. Author-level companion to the signed excess-two theorem. This note proves an exact third family that beats both the full paired construction and the nonnegative minimum, and classifies the optimum among all rank-six signed systems of total eight and negative mass exactly one. Its all-scale scope is the stated hybrid and negative-mass-one classes. The later [global three-phase theorem](rank6_three_phase_agent115.md) settles unrestricted rank-six total-eight optimization through x=√5−2.

## An explicit intermediate family

Let b_1,b_2,b_3,c_1,c_2,c_3 be a basis of F_2^6 and put a=c_1+c_2+c_3. Set z_a=-1 and put one positive copy on all six basis vectors and on a+b_1,a+b_2,a+b_3. Every other coefficient is zero. The signed support spans, the negative and positive labels are disjoint, and the total is 9-1=8.

With binary labels this is z_56=-1, and positive labels
{1,2,4,8,16,32,57,58,60}.
If u is the number of active b-bits and v the number of active c-bits of a character, its weight is 2u+v for v even and v+2 for v odd. Consequently its full (zero-character-inclusive) weight polynomial is

P_*(x)=(1+3x^2)(1+x^2)^3+8x^2(3x+x^3)
      =1+6x^2+24x^3+12x^4+8x^5+10x^6+3x^8.             (1)

The normalized objective is Z=P/64.

Let
P_F=(1+x^2)^5+32x^3
be the full paired family, and let
Q=1+7x^2+18x^3+15x^4+12x^5+9x^6+2x^7
be the complete nonnegative optimum (balanced kernel groups 3,3,2).
Exact expansion gives

P_*-P_F=x^2(1-x)^2(1+x)
 [1-7x-4x^2-4x^3-x^4-x^5],                            (2)

P_*-Q=x^2(1-x)^2(1+x)
 [-1+5x+x^2+3x^3].                                    (3)

Both relevant bracket polynomials are strictly monotone, with opposite signs at zero and one. Let alpha be the unique root in (0,1) of
x^5+x^4+4x^3+4x^2+7x-1
and beta the unique root of 3x^3+x^2+5x-1.
Then alpha<1/6<beta, certified by values 2311/7776 and -27/216 respectively. Hence P_* strictly beats both competitors on (alpha,beta). Numerically alpha is approximately 0.1316084469 and beta approximately 0.1888289520; these decimals are descriptive, not proof inputs.

At the exact rational point x=1/6,

Z_*=721273/35831808,
Z_F=78301909/3869835264,
Z_Q=22589/1119744,

with strict differences

Z_*-Z_F=-404425/3869835264,
Z_*-Z_Q=-175/3981312.

Within these three explicit families, the lower envelope has three phases: full paired below alpha, intermediate on (alpha,beta), and nonnegative above beta, with the corresponding ties at the two endpoints. This is a comparison of the three named families, not a global assertion at arbitrary negative mass.

## General hybrid construction

For r=k+ell, choose independent b_1,...,b_k,c_1,...,c_ell, put a=sum_j c_j, and give positive multiplicity one to b_i,b_i+a and c_j. Subtract k-2 copies of a, combining coefficients if ell=1. The signed total is r+2. The same parity split yields

P_{r,k,ell}(x)=E_ell(x)(1+x^2)^k+2^k x^2 O_ell(x),      (4)

where E_ell and O_ell are the even and odd binomial parts of (1+x)^ell. The cases ell=1 and ell=2 give the full paired family. For ell=3, k=r-3, subtracting the full family gives the exact identity

P_{r,r-3,3}-P_F
 =x^2(1-x^2)[(1+x^2)^{r-3}-2^{r-3}x].                 (5)

Thus the intermediate mechanism extends to every larger rank; equation (5) compares it exactly with the full family. The next section determines the entire hybrid envelope and proves visibility below the all-rank nonnegative optimum. Full comparison with arbitrary signed systems remains open at general higher rank; the separate [rank-six theorem](rank6_three_phase_agent115.md) now extends through x=√5−2.


## Exact envelope of the entire hybrid class

Fix r>=5 and let P_ell denote (4) with k=r-ell, for 1<=ell<=r. Put B=1+x^2 and A=B/2. The minimum over this entire range is attained within 2<=ell<=r-2: P_1=P_2, and the two final steps increase strictly. Indeed the adjacent-difference identity below has bracket B-2x=(1-x)^2>0 at ell=r-2 and bracket 1-x>0 at ell=r-1. Thus P_{r-2}<P_{r-1}<P_r throughout (0,1).

The even/odd binomial recurrences give the exact adjacent difference

P_{ell+1}-P_ell
 =x(1-x^2) O_{ell-1}(x)
   [B^{r-ell-1}-2^{r-ell-1}x].                         (9)

Indeed E_{ell+1}=E_ell+x O_ell, O_{ell+1}=O_ell+x E_ell, and O_ell-x E_ell=(1-x^2)O_{ell-1}. This proves (9) without a finite census.

For each integer n>=2, let rho_n be the unique root in (0,1) of
((1+x^2)/2)^n=x.
Existence and uniqueness follow from strict convexity of
(1+x^2)^n-2^n x, its positive value at zero, its zero at one, and its positive derivative at one. Also rho_{n+1}<rho_n: at rho_n the next power is strictly smaller than x.

For a fixed x in (0,1), A^n-x decreases as n increases. Since n=r-ell-1 decreases as ell increases, the successive differences (9) change from negative to positive at most once. Thus the hybrid sequence is unimodal and its minimum is completely explicit. Away from a tie, its minimizing index is

ell=clip(floor(r-log(x)/log(A)), 2, r-2).                (10)

At each transition rho_{r-3},rho_{r-4},...,rho_2, the corresponding adjacent pair ties, and otherwise the minimizing hybrid is unique. This is the exact all-scale envelope within the hybrid class. To compare it with all nonnegative corrections, take its pointwise minimum with Q_r. No arbitrary signed system outside the class is discarded.

### Linearly many hybrid branches remain visible below the nonnegative optimum

For every fixed 0<c<1/sqrt(3), and all sufficiently large r, at least floor(c r)-1 different hybrid indices each minimize over the hybrid class plus all nonnegative corrections on a nonempty open interval. This is a statement about the specified explicit class, not the unrestricted signed optimum.

To prove it, consider a transition with 2<=ell<=c r and n=r-ell-1. The root equation and the bounds 2^{-n}<rho_n<2^{1-n} give

rho_n=2^{-n}(1+O(n4^{-n})).

The bounds follow by substitution: at the lower point (1+x^2)^n>1; at the upper point (1+2^{2-2n})^n<2. The latter follows from the finite binomial estimate (1+t)^n<1/(1-nt), since nt<=1/2 for n>=2.

The hybrid has exact x^2 coefficient
r+ell(ell-3)/2
and exact x^3 coefficient ell*2^{r-ell}. At the transition, 2^{r-ell}x=2(1+x^2)^n. Consequently

(P_ell(rho_n)-1)/rho_n^2
 =r+ell(ell+1)/2+O(r^4 4^{-n}),                        (11)

uniformly over this range of ell. For an explicit remainder estimate, the even part E_ell(x)B^{r-ell} is coefficientwise bounded by (1+x)^{2r}, so its terms of degree at least four contribute O(r^4 x^4). The odd tail contributes O(2^{r-ell}r^3x^5), which becomes O(r^3x^4) at the root. Both estimates are uniform since r rho_n tends to zero exponentially.

The nonnegative optimum has x^2 coefficient floor(r(r+1)/6) and all remaining coefficients nonnegative. Because c^2/2<1/6, equation (11) is strictly smaller than that coefficient for sufficiently large r. Thus every indicated transition occurs strictly below Q_r. Continuity and the strict adjacent-hybrid comparisons give nonempty open visibility intervals on the two sides of each transition, proving the claimed linear lower count of distinct minimizing hybrid mechanisms.

## Complete all-scale theorem at negative mass one

For every integer signed system on F_2^6 of total eight, full signed support rank six, and negative mass exactly one, the minimum full weight polynomial is

min(P_*(x),P_I(x)),   0<x<1,                            (6)

where
P_I=(1+x)[(1+x^2)^4+16x^3]
   =1+x+4x^2+20x^3+22x^4+6x^5+4x^6+4x^7+x^8+x^9.

The second spectrum is realized by a rank-five full paired signed system plus an independent singleton generator. For example take negative label 1 and positive labels
{2,3,4,5,8,9,16,17,32}.

The exact difference is

P_I-P_*=x(1-x)^2(1-x^2)(1-4x^2-x^4).                  (7)

Therefore P_* is the unique optimal weight spectrum below
gamma=sqrt(sqrt(5)-2), P_I is the unique optimal weight spectrum above gamma, and both are optimal at gamma. This is a classification of optimal weight spectra; it does not assert a unique coordinate realization of each spectrum.

### Complete finite reduction when the nine positive columns span rank six

Expand positive multiplicities into nine nonzero columns of a 6-by-9 binary matrix G of rank six. Its row space is a [9,6] binary code. Choose a full-rank 3-by-9 parity-check matrix H. There are exactly eight possible column labels in F_2^3, including zero. Record their multiplicities (n_0,...,n_7), with sum nine. There are binom(16,7)=11,440 such vectors, and every H is represented up to coordinate permutation by one of them. A change of basis in the three check rows only causes harmless repetitions; no orbit representative is assumed unique.

For each multiplicity vector, retain H only if its columns span rank three. Choose any three independent pivot columns. For each of the six remaining coordinate positions, the pivot columns give the unique compensating vector with the same H-image. These six vectors form an explicit basis of ker H. Using them as rows constructs a rank-six generator G. Reject any zero column of G: every positive generator label in the signed problem must be nonzero.

The negative generator is any nonzero vector a in F_2^6 that is not equal to one of the nine positive column labels. Enumerating all 63 labels and imposing this disjointness condition exactly enforces negative mass one after canonical aggregation. Repeated positive labels remain allowed. Every initial signed system with positive rank six is obtained because any two row bases of ker H differ by GL_6(2), under which the negative label runs through the same full set.

For each resulting system, evaluate the 64 literal character weights
W_t=sum_i 1_{t.g_i=1}-1_{t.a=1}.
They are nonnegative in this positive-rank-six case; the checker nevertheless evaluates all of them and does not filter out weight zero or weight one. Thus it does not omit a potential intermediate-scale competitor.

The exact enumeration yields 365,419 canonical parameter choices and 625 distinct weight spectra. One spectrum is P_*, one is P_I, and the other 623 strictly dominate P_* throughout (0,1).

For each of those 623 differences D(x), remove its initial zero coefficients and call the resulting integer polynomial R of degree d. The certificate is the coefficient vector of
(1+t)^d R(t/(1+t)).
All coefficients are nonnegative and at least one is positive. Since t=x/(1-x)>0, this proves strict positivity of D(x) on the entire open interval. The checker generates every certificate with exact BigInt arithmetic. No floating-point optimization or sampled-scale inference is used.

### The remaining positive-rank-five case

If the positive columns have rank less than six, their rank must be exactly five and the negative label must be independent of their span. (Adding one vector raises rank by at most one.) The full polynomial is then

P(x)=(1+x^{-1}) P_+(x),

where P_+ is the full polynomial of nine nonnegative generators in rank five. Character expansion gives
P_+(x)>=2^5((1+x)/2)^9=(1+x)^9/16,
because its kernel polynomial has nonnegative coefficients and constant term one. Therefore

P(x)>=(1+x)^10/(16x)>P_I(x),                           (8)

where the final strict comparison has the following exact certificate. Let

R(x)=[(1+x)^10-16x P_I(x)]/(1-x)^2.

Its coefficients in increasing order are
[1,-4,20,100,70,-60,-76,-36,-15].
After x=t/(1+t), the coefficient vector of (1+t)^8 R(t/(1+t)) is

[1,4,20,192,800,1536,1408,512,0].

Every coefficient is nonnegative, with positive constant term, proving (8) throughout (0,1). This closes every possible positive-span rank and completes the negative-mass-one theorem.

## Evidence and limits

The dependency-free Node checker [rank6_mass_one115.js](../sims/rank6_mass_one115.js) reconstructs the complete 11,440-parameter parity-check reduction, all admissible negative labels, all 625 spectra, the 623 strict all-interval comparisons, the two equality spectra, the rank-five lower certificate, both intermediate-family comparisons and the exact rational witness. It also checks the explicit constructions directly from their six-bit labels. Its recorded [exact output](../sims/rank6_mass_one115-output.json) reports PASS.

This finite-sector theorem leaves systems with total negative mass at least two unclassified outside the proved small-scale range. The full paired winner has negative mass two at rank six, while P_* and P_I have mass one. The third family is feasible in actual lattice baselines q>=1; the full paired family requires q>=2. A baseline constraint z_g>=-1 does not by itself restrict the total negative mass to one, so no complete q=1 lattice classification is inferred.


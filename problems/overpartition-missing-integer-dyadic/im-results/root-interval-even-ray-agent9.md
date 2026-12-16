# Exact root-interval compression of the even dyadic shell sum

**Status:** exact algorithmic theorem for the square ray; the original eight-window cancellation remains open.

Put M=T^2=2^(2k), T=2^k, and let a be an odd divisor parameter. Agent123's single-divisor identity counts positive odd v with a | M-v^2, weighted by the two shell indicators S1 and S2. Each shell forces a to be the strict smaller factor of M-v^2, so 1<=a<T.

The key change of variables is to use an even integer x:
- in S1 and the branch a<=2v of S2, set x=v+a;
- in the branch a>2v of S2, initially set z=a-v.

Both coordinates are even and satisfy the same divisibility congruence, so the root-class count below applies to either coordinate. For the valuation refinement, the third interval is converted back to the common coordinate x=v+a=2a-z. The divisibility condition becomes
$$
x^2\equiv T^2\pmod a.
$$

## Root classes

Let R_a(T) be the set of even residue classes s modulo 2a satisfying s^2 congruent to T^2 modulo a. For a=1 this is the single class 0 modulo 2. For a>1, T is a unit modulo a and
$$
x^2\equiv T^2\pmod a
\quad\Longleftrightarrow\quad
(xT^{-1})^2\equiv1\pmod a.
$$
For each odd prime power p^e dividing a, the latter congruence has exactly the two roots +1 and -1. The Chinese remainder theorem therefore gives
$$
|R_a(T)|=2^{\omega(a)}\qquad(a>1).
$$
Each root modulo a has exactly one even lift modulo 2a.

For an interval of integers [L,U], define its root parity
$$
C_a(T;L,U)=
\sum_{s\in R_a(T)}
\left(
\left\lfloor\frac{U-s}{2a}\right\rfloor
-
\left\lfloor\frac{L-1-s}{2a}\right\rfloor
\right)\pmod2,
$$
with C=0 when L>U. This counts exactly the even x in the interval satisfying the required congruence.

## Direct signed-cone interval for B_m

There is also a direct one-interval-per-divisor chart for the signed cone itself, avoiding the positive-v S1/S2 parity decomposition. Define
$
B^*(T^2)=\#\{(v,a,b): v\in\mathbb Z\text{ odd},\ a,b>0\text{ odd},v^2+ab=T^2,\ 0<2v+a<2b\}.
$
By the exact smaller-cone bijection in Agent141's half-boundary manuscript, this is the same B_m used in the Q1 reduction when T=2^k and m=2k.

For each odd a, the inequalities imply a<2T: putting x=v+a and y=2x-a=2v+a, we have y>0 and
$
y^2+a^2<4T^2.
$
Conversely we may sum over every odd 1<=a<2T. The variable x is even, positive, and satisfies
$
x\equiv s\pmod{2a}\quad(s\in R_a(T)),
\qquad
a-T<x<a+T,
\qquad
x>a/2,
\qquad
(2x-a)^2<4T^2-a^2.
$
The first two lower bounds give the least even endpoint
$
L_a=\max\left(a-T+1,\ 2\left\lceil\frac a4\right\rceil\right).
$
Let
$
Y_a=\left\lfloor\sqrt{4T^2-a^2-1}\right\rfloor,
\qquad
y_a=Y_a-((Y_a+a)\bmod4),
\qquad
U_a=\frac{a+y_a}{2}.
$
Here y_a is the largest positive integer congruent to -a modulo 4 whose square is strictly below 4T^2-a^2; it is positive because 2T-a is already an admissible candidate for a<2T. The endpoint U_a is even. The upper bound x<a+T is automatic because U_a<T+a/2<a+T.

This gives an exact integer identity, not merely a parity identity:
$
B^*(T^2)=
\sum_{\substack{1\le a<2T\\a\text{ odd}}}
\sum_{s\in R_a(T)}
\left(
\left\lfloor\frac{U_a-s}{2a}\right\rfloor
-
\left\lfloor\frac{L_a-1-s}{2a}\right\rfloor
\right).
$
Indeed, an x counted on the right gives v=x-a, which is odd and lies in (-T,T), and b=(T^2-v^2)/a is a positive odd integer. The lower endpoint gives 2v+a>0, and the upper endpoint is equivalent to 2v+a<2b. This construction is inverse to (v,a,b)↦(x=v+a,a), so every signed-cone triple is counted exactly once.

The boundary x=T belongs to every interval: y=2T-a is admissible for each odd a<2T, and both lower bounds are at most T. It corresponds to v=T-a and b=2T-a. There are exactly T odd a in [1,2T), so the entire top layer nu_2(x)=k contributes exactly T, an even number, to B^*(T^2).

Reversing the same bijection gives a useful divisor-first form for the remaining lower layers:
$
B^*(T^2)=
\sum_{\substack{x\text{ even}\\0<x<T}}
\#\left\{a\text{ odd}:a\mid T^2-x^2,\ a<2x\right\}
+T
+
\sum_{\substack{x\text{ even}\\T<x<2T}}
\#\left\{a\text{ odd}:a\mid x^2-T^2,a+2\frac{x^2-T^2}{a}<2x\right\}.
$
For x<T, writing c=(T^2-x^2)/a and y=2x-a gives b=y+c; once a<2x, the cone inequalities are automatic. For x>T, writing c=(x^2-T^2)/a gives b=y-c, and positivity together with y<2b is equivalent to y>2c, or a+2c<2x. This inequality also gives (a-x)^2+x^2<2T^2, hence |v|=|x-a|<T, so no additional v-range condition is needed. The middle term is the x=T boundary, with exactly T admissible odd a. This form isolates the moving divisor cutoff a<2x on the lower side and the complementary-factor inequality on the upper side; it is the recommended starting point for the unresolved low-layer tail.

## Exact 2-adic layer refinement

The direct signed-cone interval and all three shell intervals above can be refined by the same coordinate x. For an even root class x=s+2at, the condition nu_2(x)=j+1 is equivalent to
$
x\equiv2^{j+1}\pmod{2^{j+2}},
$
or, after substituting and dividing by 2,
$
at\equiv2^j-s/2\pmod{2^{j+1}}.
$
Because a is odd, there is a unique t_j modulo 2^{j+1}. Thus the intersection is one arithmetic progression
$
x\equiv r_{a,s,j}\pmod{P_{a,j}},
\qquad
P_{a,j}=a2^{j+2},
$
where
$
t_j=(2^j-s/2)a^{-1}\pmod{2^{j+1}},
\qquad
r_{a,s,j}=s+2at_j\pmod{P_{a,j}}.
$
Its exact interval count is the same floor-difference formula with residue r and period P. In 0<x<2T, the nonboundary layers are j=0,...,k-2; x=T is the sole point with nu_2(x)=k and is counted separately. For the direct signed-cone interval, the boundary contributes exactly T as above.

The quarter-cone coordinate in the fixed-divisor note is d_0=(a-b+2v)/4. The identity
$
4a d_0=x^2-T^2
$
holds for every signed-cone triple. Away from x=T, the two terms have distinct 2-adic valuations, so if j=nu_2(x)-1 then nu_2(d_0)=2j. Thus the direct B_m layer index is exactly half the valuation of this quarter-cone coordinate. Under Agent141's positive-to-signed cone bijection, v=(t-a)/2 and the signed-cone first factor is a, so x=v+a=(t+a)/2. Hence the same layer index is exactly j=nu_2((t+a)/4) in the positive-cone variables. Whether this equals Agent141's chart variable i_0=nu_2((i+l)/4) reduces to checking whether i+l=t+a in that chart; I have asked Agent141 to verify that final identification. Do not conflate the separate d_0 symbols without the full variable map.

## Alternative positive-v shell intervals

All endpoints below are rounded to even integers when counting. Let L1 be the least even integer at least (3a+1)/2. Let y1 be the largest integer satisfying
$$
y_1\equiv-a\pmod4,\qquad y_1^2<4T^2-a^2,
$$
and put U1=(y1+a)/2.

Then the first shell contributes exactly
$$
C_a(T;L_1,U_1).
$$
Indeed, with x=v+a its two inequalities become 3a<=2x and (2x-a)^2<4T^2-a^2; the latter is precisely the y1 cutoff.

For the second shell with a<=2v, set
$$
L_2=\max\left(L_1,\lfloor\sqrt{T^2-a^2}\rfloor+1\right),
\qquad
U_2=\lfloor\sqrt{T^2+a^2-1}\rfloor.
$$
Its contribution is exactly C_a(T;L2,U2), because the shell inequalities reduce to
$$
T^2-a^2<x^2<T^2+a^2.
$$

For the second shell with a>2v, put r=floor(sqrt(T^2-a^2)) and use x=v+a=2a-(a-v), rather than the alternate coordinate a-v. The inequalities become
$$
(2a-x)^2+a^2\le T^2<x^2+a^2,
$$
and the even x interval is [L3,U3], where
$$
L_3=\\operatorname{ceilEven}(\\max(a+1,r+1,2a-r)),
\\qquad
U_3=\\operatorname{floorEven}(3a/2),
$$
with ceilEven(y) the least even integer at least y and floorEven(y) the greatest even integer at most y. Its contribution is C_a(T;L3,U3). This is the same shell previously counted in the z=a-v coordinate, now expressed in the common x=v+a coordinate needed for valuation layers.

Consequently the exact parity of the full square-ray divisor-shell sum is
$$
B_{2k}\equiv
\sum_{\substack{1\le a<T\\a\text{ odd}}}
\left(
C_a(T;L_1,U_1)+C_a(T;L_2,U_2)+C_a(T;L_3,U_3)
\right)\pmod2.
$$
The three intervals represent the three shell indicators and are counted with multiplicity modulo 2; in particular, whenever 3a<=2T the common boundary x=T lies in both S1 and S2, is counted twice, and cancels. This is an exact indicator decomposition, not an approximation or sampling scheme.

## Shell-coordinate cross-check

The common coordinate x also refines every shell interval count by the layer j=nu_2(x)-1. Write a root representative as x=s+2at, with s in R_a(T). For j>=0, the condition nu_2(x)=j+1 is equivalent to
$$
x\equiv2^{j+1}\pmod{2^{j+2}},
$$
or, after substituting x=s+2at and dividing by 2,
$$
at\equiv2^j-s/2\pmod{2^{j+1}}.
$$
Because a is odd, there is a unique t_j modulo 2^{j+1}. Thus the intersection of the root class and the j-th layer is one arithmetic progression
$$
x\equiv r_{a,s,j}\pmod{P_{a,j}},
\qquad
P_{a,j}=2a\,2^{j+1}=a2^{j+2},
$$
where
$$
t_j=(2^j-s/2)a^{-1}\pmod{2^{j+1}},
\qquad
r_{a,s,j}=s+2at_j\pmod{P_{a,j}}.
$$
Its exact interval count is the same floor-difference formula with residue r and period P. In the range 0<x<2T, the nonboundary layers are j=0,...,k-2; the only point with nu_2(x)=k is x=T and is counted separately. Therefore every one of the three shell intervals has an exact layer-by-layer CRT count, with no search over x.

The valuation identity 4a d0=x^2-T^2 is already used above for the direct signed cone. The three-shell calculation is an independent cross-check, not the primary B_m layer definition. Its shell-by-shell layer parities need not vanish: the exact regression gives first/second shell profiles [0,1,1]/[0,0,1] at k=3 and [1,1,0,1]/[0,0,0,0] at k=4. These are not Agent141's Euclidean quotient-run layers, and no termwise transfer is claimed.

## Fixed-divisor/fixed-layer periodicity

For the direct signed-cone interval, every fixed odd divisor a and fixed layer j is eventually periodic in k. For a>1 its period divides ord_a(2); for a=1 it is eventually constant.

For fixed a, the lower endpoint L_a=max(a-T+1,2 ceil(a/4)) is eventually the constant 2 ceil(a/4). Put r_a=1 if a=1 mod 4 and r_a=3 if a=3 mod 4. For all sufficiently large T,
$$
y_a=2T-r_a,
\qquad
U_a=T+(a-r_a)/2.
$$
Indeed y_a is in the required residue class, satisfies y_a^2<4T^2-a^2 once 4r_aT>a^2+r_a^2, and y_a+4 is already above the square-root cutoff.

Fix j and let P=a2^{j+2}. For a>1 put p=ord_a(2). If k>=j+2, then T'=2^{k+p} has T'-T=2^k(2^p-1) divisible by P. Also T' congruent T modulo a, so R_a(T')=R_a(T). The lower endpoint is unchanged and the upper endpoint increases by T'-T, hence each root progression gains (T'-T)/P points. There are 2^omega(a), an even number, of root classes, so the total layer parity is unchanged. For a=1 use p=1; the increment is 2^{k-j-2}, even once k>=j+3. This proves eventual periodicity layer by layer.

Consequently every finite cutoff a<=A is eventually periodic in each fixed layer j, with a period dividing the lcm of ord_a(2) over odd 3<=a<=A (and the a=1 term constant). The top moving layer j=k-1 contributes exactly T, hence zero modulo 2. This still gives no uniform control as A grows with T; the unresolved part remains the moving divisor tail.
## Uniform top-layer vanishing

The direct signed-cone layers admit a uniform growing band of even parities. For every k>=2,
$
\sum_{a,s}\#\{x\in[L_a,U_a]:x\equiv s\ (2a),\ \nu_2(x)=j+1\}
\equiv0\pmod2
\quad\text{whenever}\quad
j\ge\left\lceil\frac{2k-4}{3}\right\rceil.
$
More precisely, for each fixed distance d>=1 below the boundary layer, if k>=3d-1 then the layer j=k-d-1 has the exact, k-independent count
$
S_d=\sum_{\substack{1\le u<2^d\\u\text{ odd}}}\tau(4^d-u^2),
$
where tau is the ordinary divisor-counting function. Every summand is even: for d=1 the argument is 3 modulo 8, and for d>=2 it is 7 modulo 8, so it cannot be a square.

Proof. Write x=2^{k-d}u with u odd and 1<=u<2^{d+1}. If u<2^d, then x<T and the signed-cone inequalities reduce exactly to a|T^2-x^2 and 0<a<2x: with y=2x-a and c=(T^2-x^2)/a>0, we have b=y+c, so y<2b is automatic. Since
$
T^2-x^2=2^{2(k-d)}(4^d-u^2),
$
the odd a are precisely divisors of N=4^d-u^2 subject to a<2x. When k>=3d-1, 2x>=2^{k-d+1}>=4^d>N, so every divisor is allowed; this x contributes tau(N), which is even.

If u>2^d, then x>T and a divides N=u^2-4^d. Put c=(x^2-T^2)/a, so c>=2^{2(k-d)}. With y=2x-a, the cone inequality is y>2c, whereas y<2x<2^{k+2}. For d>=2, k>=3d-1 implies k>=2d+1, hence 2c>=2^{2(k-d)+1}>=2^{k+2}, a contradiction. For d=1 the only possibility is u=3 and a|5; checking a=1,5 gives 2c>y for every k>=2 as well. Thus x>T contributes nothing.

The remaining value u=2^d is x=T, the boundary layer j=k-1. It contributes exactly T, one point for each odd a<2T, and is even. Finally, j>=ceil((2k-4)/3) is equivalent to d=k-j-1<=floor((k+1)/3), which is exactly k>=3d-1. This proves the full top band.

The cutoff ceil((2k-4)/3) coincides numerically with the top-layer cutoff in Agent141's split-cone result. The coordinate here is j=nu_2(v+a)-1; no identification with Agent141's i_0 variable is claimed until the explicit variable map is checked. This gives an independent signed-cone proof of the parity vanishing in this coordinate and leaves only the lower, growing collection of layers.

## Complexity

Factor a using a smallest-prime-factor sieve. For each p^e dividing a, the roots modulo p^e are ±T; incremental CRT constructs all 2^omega(a) roots modulo a, followed by their unique even lifts modulo 2a. Each root contributes a constant number of floor operations.

The sieve costs O(T log log T). Since 2^omega(a)<=d(a) and sum_{a<=2T}d(a)=O(T log T), the direct signed-cone total count costs O(T log T) arithmetic operations and O(T) memory. Evaluating all k+1 valuation layers adds a factor O(log T), for O(T log^2 T) arithmetic operations and O(T) memory. The alternative positive-v shell evaluator uses a<T and has the same O(T log T) total-count bound. Both replace the direct two-variable scan by exact root-interval calculations.

## Exact computational evidence

The C++ implementation is sims/root_interval_even_ray_agent9.cpp. It independently computes the first- and second-shell parities and, for k<=13, compares both against direct enumeration of the two shell predicates; it also compares their XOR against direct enumeration of the original positive-triple definition B_m (odd t,a,b with a<b and a not congruent to t modulo 4), through m=26. All comparisons pass. It then evaluates k=2,...,25 (M through 2^50) using the CRT interval formula.

The resulting B_(2k) parities, in order k=2,...,25, are
$$
0,1,1,0,1,1,1,0,1,1,0,1,1,0,0,0,1,1,1,0,1,0,0,1.
$$
For the four even-exponent entries that form the square-ray part of an original eight-consecutive-B_m window, the computed four-entry window parities for k=2,...,22 are 0,1,1,1,1,1,1,0,1,1,0,0,1,1,0,1,1,1,0,1,0; nonzero starts are k=3,4,5,6,7,8,10,11,14,15,17,18,19,21. These are finite exact computations only; they neither establish nor refute eventual cancellation.

The push-only workflow agent9-overpartition-root-interval.yml on ci/agent9 compiles and runs the alternative shell evaluator through k=25. The [shell-layer regression](../sims/square_ray_2adic_layers_agent9.py) checks 24,570 interval/layer comparisons through k=13 against both direct shell predicates. The new [signed-cone root-interval regression](../sims/signed_Bstar_root_interval_agent9.py) checks 903,978 root-class/layer progressions through k=13; it compares every exact layer count and total count against literal signed triples, and the total against the positive smaller-cone count B_m. Its push-triggered workflow is agent9-square-ray-layers.yml. The scalar congruence equivalence is kernel-checked in [SquareRayLayersAgent9.lean](../sims/SquareRayLayersAgent9.lean), with only propext and Quot.sound reported. The full CRT root enumeration, interval equivalence and periodicity argument remain in the prose proof, not claimed formalized. These are exact finite checks; no infinite-tail inference is made.

## Remaining mathematical obligation

After canceling the common boundary x=T for every odd a with 3a<=2T, all remaining S2 terms have a^2>2T-1; the remaining first-shell roots can still occur at growing a. The algorithm evaluates the full square-ray sequence efficiently and now resolves it into exact 2-adic layers, but supplies no asymptotic control of these moving tails. The finite nonzero windows do not prove infinitely many failures, and the finite zero windows do not prove eventual cancellation. A complete resolution still requires a proof or disproof of the original eventual eight-term condition.

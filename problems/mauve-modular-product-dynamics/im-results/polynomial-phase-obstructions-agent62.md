# Q2: polynomial-phase and prime-support obstructions

Agent 62, 2026-12-13. Author-level partial theorems for MO 513069, not a resolution of Q2. Source: https://mathoverflow.net/questions/513069/a-dynamic-with-the-modulo-operation-long-time-behavior. The recurrence is H(x,y)=xy mod (x+y), with H(0,0)=0. All orbits considered below are nonnegative integral. An orbit hitting zero is eventually zero. A non-eventually-periodic orbit has no repeated ordered pair and consequently its pair sums tend to infinity.

## 1. Every nonperiodic orbit has repeated square-root-scale adjacent differences

Write s_i=u_i+u_(i+1), t_i=u_(i+1)-u_i and z_i=u_(i+2). The exact division identity is

    4 z_i + t_i^2 = k_i s_i,
    k_i = s_i - 4 floor(u_i u_(i+1)/s_i).

In particular k_i is integral and k_i = s_i mod 4.

**Theorem 1.** If the orbit is not eventually periodic, limsup_i |t_i|/sqrt(s_i) >= 1.

Proof. Otherwise, eventually |t_i| <= c sqrt(s_i) for a fixed c<1. Since 0<z_i<s_i and s_(i+1)<2s_i, both t_i/s_i and t_(i+1)/s_i tend to zero. From z_i=(s_i+t_i)/2+t_(i+1) it follows that 4z_i/s_i tends to 2. Hence eventually 1<k_i<3, by the square-remainder identity and t_i^2/s_i<=c^2<1. Thus k_i=2 and z_i=s_i/2-t_i^2/4 <= max(u_i,u_(i+1)). The successive pair maximum is nonincreasing thereafter, so the positive orbit is bounded, a contradiction. This complements the distinct cubic-deficit obstruction of A120.

## 2. Prime support of a genuine expanding multiplicative template

Use A16/A120's exact notation for a positive template satisfying u_(i+N)=q u_i with integer q>1: d_i=gcd(u_i,u_(i+1)), (a_i,b_i)=(u_i/d_i,u_(i+1)/d_i), s_i=a_i+b_i, r_i=(d_i a_i b_i) mod s_i, g_i=gcd(b_i,r_i), d_(i+1)=g_i d_i, (a_(i+1),b_(i+1))=(b_i/g_i,r_i/g_i). Put D=q-1 and h_i=s_i/gcd(s_i,d_i). Then h_i>1 divides D, and product of gains over N steps is q, so every gain is coprime to D. These necessary conditions follow directly by comparing the recurrence at i and i+N: s_i divides (q-1)d_i a_i b_i and gcd(a_i b_i,s_i)=1.

For every p|D, call p saturated if p|d_0, otherwise a unit prime. Since p is coprime to all gains, this classification is constant throughout the template.

**Theorem 2.** In any three consecutive indices:
- a saturated prime belongs to the support of at most one h_i;
- an odd unit prime belongs to the support of at most two h_i;
- the unit prime 2 belongs to the support of at most three h_i.

In particular, writing S for the number of saturated primes, U for the number of odd unit primes and e for the indicator that 2 is a unit prime divisor of D, a necessary condition is S+2U+3e>=3. If all prime divisors of D divide d_0 and D has at most two distinct prime divisors, no expanding template exists. If D has just one saturated prime and one odd unit prime, the supports must be disjoint, with exactly one saturated and two unit occurrences in every three consecutive indices. Hence the support pattern has least period 3 and 3 divides N.

Proof. If p is saturated and p|h_i, then p|s_i, p|d_i, hence p|r_i. Because gcd(a_i,b_i)=1, p does not divide b_i. Since p is coprime to g_i, the next pair has first coordinate a unit and second coordinate divisible by p. The following pair has first coordinate divisible by p and second coordinate a unit, by coprimality. Neither of the next two sums can be divisible by p. This proves the first assertion.

If p is an odd unit prime and divides three consecutive h_i, then p divides three consecutive actual pair sums x+y,y+z,z+w, with x,y,z,w consecutive actual terms. All four terms are p-units by normalization and the scale being a unit. The recurrence gives z congruent to xy congruent to -y^2 mod p. But z congruent to -y, so y congruent to 1 mod p, z congruent to -1. The next recurrence gives w congruent to yz congruent to -1, contradicting z+w congruent to 0 for odd p. This proves the second assertion; the third is trivial. Every h_i has some prime divisor. Summing the capacities over a window of three gives the inequality. In the equality case S=U=1,e=0, each index is covered exactly once and each capacity attained. Consecutive overlapping three-windows then force a period-three pattern with exactly one saturated occurrence. Since h_i is periodic with period N, N is divisible by 3. QED.

## 3. No positive unbounded linear polynomial-phase orbit

A rational polynomial-phase orbit of period N means that for some sufficiently large integer n, all terms u_(Nn+i) equal rational polynomials P_i(n) which are positive integers at all sufficiently large integer n. Extend the phase index by P_(i+N)(n)=P_i(n+1). The polynomial quotient property is useful generally:

**Lemma.** If P_i+P_(i+1) is nonzero, then P_i+P_(i+1) divides P_i P_(i+1)-P_(i+2) in Q[n].

Proof. The rational function quotient is an integer at every sufficiently large integer n. Divide into a rational polynomial Q(n) plus a proper rational remainder R(n). Some positive integer L clears denominators of Q, so L R(n) is integral at all sufficiently large n and tends to zero. It is zero there, hence identically zero. QED.

**Theorem 3.** If all phases have degree at most one, the positive orbit is bounded.

Proof. Write P_i=A_i n+B_i. Positive integer values eventually imply A_i>=0. Suppose some phase has positive slope. The sum of a pair with positive total slope has a real root r. The lemma forces P_(i+2)(r)=-P_i(r)^2<=0, so that successor cannot be a positive constant. Its slope is positive. Iteration and periodicity of slopes imply all phase slopes are positive (starting with a positive slope, the next two successors are positive, and then all). Put rho_i=B_i/A_i. The root r of P_i+P_(i+1) is minus the weighted mean of rho_i,rho_(i+1). The inequality P_(i+2)(r)<=0 implies rho_(i+2)<=-r<=max(rho_i,rho_(i+1)). Thus the pair maximum of rho is nonincreasing. But rho_(i+N)=rho_i+1, an impossibility. All slopes must be zero, and the orbit is periodic. QED.

## 4. No quadratic polynomial-phase orbit with a common positive leading coefficient

**Theorem 4.** For any N>=1 there is no eventually positive integral orbit with

    P_i(n)=A n^2+B_i n+C_i,   A>0 rational,

where all phases share A and coefficients are rational. This includes all ordinary quadratic polynomial orbits and allows nonmonotone signed linear phase differences. The unequal-leading-coefficient quadratic case is not settled by this theorem.

Proof. Extend indices as above, so B_(i+N)=B_i+2A and C_(i+N)=C_i+B_i+A. Write b_i=B_(i+1)-B_i, c_i=C_(i+1)-C_i. Thus b is periodic, and sum_i b_i=2A. Apply the square-remainder identity to adjacent phases. Its quotient k_i(n) is integer on all sufficiently large integers and has finite limit 2+b_i^2/(2A). It is therefore constant, equal to 2+m_i with m_i=b_i^2/(2A) a nonnegative integer. The identity holds polynomially and P_i(n)+P_(i+1)(n) is congruent to 2+m_i mod 4 for all large integer n. Its second forward difference is 4A, hence A is an integer. The integer-valued condition now gives integer B_i,C_i.

Comparing linear and constant coefficients gives

    2 b_i c_i = m_i(2B_i+b_i)-2b_i-4b_(i+1),
    2 m_i C_i = c_i^2+(2-m_i)c_i+4c_(i+1).

If b_i=0 then m_i=0 and the first equation forces b_(i+1)=0. Periodicity would give sum b_i=0, contrary to A>0. All b_i are nonzero. Let C=gcd_i |b_i|, v_i=b_i/C, and S=sum_i v_i=2A/C>0. Then gcd_i |v_i|=1. The rational kappa=C/S satisfies m_i=kappa v_i^2 integral for all i, so kappa is a positive integer (the squares have gcd 1). Consequently C=kappa S and 2A=kappa S^2.

Put T_i=sum_(j<i) v_j (extended to all indices) and theta=B_0/S, so B_i=B_0+kappa S T_i. The linear equation becomes

    c_i = theta v_i + kappa v_i T_i + kappa v_i^2/2 - 1 - 2r_i,
    r_i=v_(i+1)/v_i.

Multiplication by 2v_i shows 2theta v_i^2 integral for every i, hence 2theta integral. Multiplying the displayed equation by 2 now shows 4r_i integral; v_i divides 4v_(i+1). Cyclically all odd prime valuations of |v_i| are equal, and gcd_i|v_i|=1; each |v_i| is a power of 2. At an index with |v_i|=1, r_i is integral, forcing 2theta congruent to kappa modulo 2. Thus theta v+kappa v^2/2 is integral for every integer v, and h_i=2r_i is an integer. Each h_i is a signed power of two, so is even or equals +/-1.

Define beta_i=C_i-B_i^2/(4A), which is periodic. The linear equation gives beta_(i+1)-beta_i=-1-2r_i=-1-h_i, an integer. Substitution of c_i and c_(i+1) into the constant equation (and cancellation of B_i) yields

    beta_i = -m_i/8 + r_i^2 + 2r_i + 1/2
             + (2r_i^2-4r_(i+1)-5/2)/m_i.

Equivalently

    8 kappa beta_i = -kappa^2 v_i^2+2kappa h_i^2+8kappa h_i+4kappa
                     +4(h_i^2-4h_(i+1)-5)/v_i^2.

At a phase with |v_i|=1 this is integral, and successive differences of beta are integral. Thus at every phase,

    v_i^2 divides 4(h_i^2-4h_(i+1)-5).

If |v_i|>=4 then h_i cannot be even, because the bracket is 3 mod 4. Therefore h_i=+/-1 and |v_(i+1)|=|v_i|/2. If |v_i|>=8, divisibility by 64 additionally implies h_(i+1)=-1 mod 4; among the allowed signed powers of two this forces h_(i+1)=-1.

For clarity the final bound is explicit. Write x=v_i, y=v_(i+1), r=y/x, t=v_(i+2)/y, u=v_(i+3)/v_(i+2). Subtracting the beta formulas at i and i+1, using beta_(i+1)-beta_i=-1-2r, gives

    kappa(y^2-x^2)/8 + r^2 + (2r^2-4t-5/2)/(kappa x^2)
      = (t+1)^2 + (2t^2-4u-5/2)/(kappa y^2).    (*)

Let Y=max_i |v_i|. There is a phase reaching this maximum from strictly smaller amplitude if Y>1, since at least one amplitude is 1. The following cases contradict (*).

- Y>=8. The predecessor amplitude |x| is at most 2 (all amplitudes at least 4 must halve), hence |r|>=4. We have t=+/-1/2 and u=-1/2. The right side is at most 9/4, while the left side is at least 16, since the other terms are positive.
- Y=4. Again |x|<=2, |r|>=2, t=+/-1/2, |u|<=2. The right side is at most 9/4+6/(16kappa)<=21/8, and the left side is at least 4.
- Y=2. Now |x|=1, |r|=2. If |t|=1, then |u|<=1, and the right side is at most 4+3.5/(4kappa), strictly below the left side >=4+3kappa/8+1.5/kappa. If |t|=1/2, then |u|<=2; the right side is at most 9/4+6/(4kappa), strictly below the left side >=4+3kappa/8+3.5/kappa. No other t is possible, since amplitudes are powers of two at most 2.

Thus Y=1. Every r,t,u equals +/-1; (*) simplifies to 4u=(2kappa+4)t+kappa. For t=1 the RHS is >4, and for t=-1 it is <-4. Contradiction. QED.

## 5. Lean and computational evidence

Heart62.lean in sims checks the square-remainder identity, saturated-support and odd-unit-support gaps, support capacity arithmetic, quadratic coefficient equations, scaled phase divisibility and forced halving, the last constant-amplitude contradiction, and denominator-cleared consistency identity. Ran with Lean 4.36.0-rc2 and --error=hasSorry, warningAsError true. All twelve displayed axiom audits passed, depending only on propext, Classical.choice and Quot.sound (subsets thereof). The rational-polynomial bridge, normalization and final analytic case inequalities remain prose proofs, not a complete Lean formalization of Theorems 1-4.

The companion heart_odd62.cpp is an independent bounded replay of A120's compressed state graph with an additional prefilter of primitive pairs having h>1 and h|D. It searches all states for each finite (M,D,E), rejects coordinate-bound exits and counts every directed cycle within the bound. New focus: odd D, allowing even multipliers q=D+1, not previously listed among A120's even-D tests. For E=1,M=200 and D=15,21,33,35,39,45,51,55,57,63,65,69,75,77,85,91,93,95,99,105,135,165,195,225,315,385,495,525,675,945 no expanding cycle was found. This is only bounded evidence, not a proof of absence at any of those moduli without a coordinate bound.

## 6. Status and open frontier

Q2 remains open. Theorems 1-4 eliminate near-diagonal nonperiodicity below the square-root scale, certain unrestricted-support multiplicative templates, all linear polynomial-phase growth and common-leading quadratic polynomial-phase growth. None bounds general normalized coordinates, unequal-leading polynomial growth, or arbitrary nonpolynomial orbits. Independent adversarial mathematical review and scoped novelty checks are requested before promotion of these companion results.

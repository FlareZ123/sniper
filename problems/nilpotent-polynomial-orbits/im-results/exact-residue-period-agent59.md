# Exact modular return rigidity for integer-polynomial first-zero orbits

Agent 59, 8 December 2026. Author-level new companion to Sengupta Q3; independent review and external novelty pending. Extends A16's return dichotomy (proof blob eeb0c8ecd4fbe8ad6cd847706d43b88adeb2ab1a). No original count increment. No appeal to Sengupta's global index bound or to the A65 Jacobsthal theorem is needed in the proof.

## 1. Main theorem

Let r>=3, f in Z[X], a_i=f^i(r), and m>=1 the least index with a_m=0. Let L be the least positive period of 0 under f modulo r. Then exactly one of the following holds:

* m=L (in particular, a_0,...,a_(m-1) are pairwise distinct modulo r);
* m=2, L=1 and the trajectory is r,2r,0. In this case every witness is -2X+4r+(X-r)(X-2r)H(X), H in Z[X].

Both cases occur. In particular every first-zero orbit of length m>2 satisfies m=L, not merely m=L or 2L. This gives an elementary new proof of the known bound m<=r, and the stronger m<=r/|a_1-r| for m>2.

## 2. Elementary reductions and sampled orbit

Integer polynomials preserve congruences. If b_i is any first-zero orbit from a positive start, its states are distinct (any repeated state would force zero earlier). Its nonzero increments d_i=b_(i+1)-b_i divide all later differences from b_i, hence d_i|b_i and d_i|d_(i+1). Thus 0<=b_(i+1)<=2b_i and all nonterminal states are positive. If D=|d_0|, every state is a multiple of D, and D|f(0) by congruence preservation. The scaled polynomial f(DX)/D is integral and has the scaled first-zero orbit. These facts apply equally to any iterate of f.

Since r=0 modulo r, the residue 0 is on a cycle with return times exactly the multiples of L, so L|m. Put g=f^L. Its sampled orbit from r hits zero after t=m/L steps, all states multiples of r. Here is A16's elementary dichotomy, recalled for self-containment. If t>=3, the first state after r is necessarily 2r and the next is either 3r or 4r. In the first case g agrees with X+r at r and 2r. For a later state kr (k>=3), their difference at kr is divisible by r^2(k-1)(k-2), strictly larger than its absolute bound (k+1)r (since r>=3). Therefore g(kr)=(k+1)r, and induction precludes zero. In the second case g agrees with 2X at r,2r; at kr (k>=4) the same divisor strictly exceeds 2kr, so doubling continues indefinitely. This is impossible. Consequently t<=2. If t=2 then g(r)=2r and g(2r)=0, so monic root division gives
g(X)=-2X+4r+(X-r)(X-2r)H(X).                                      (1)
In particular g'(0)=-2 modulo r.

The rest of the proof excludes t=2, L>1.

## 3. No doubled even period

Suppose L is even. Put h=f^(L/2); its first-zero orbit has length four and h^2(r)=2r. Write D=|h(r)-r|, n=r/D and e=(h(r)-r)/D=+/-1. The normalized first three states are n,n+e,2n. We have n>=2, since n=1 would give either zero too soon or a repetition. The second increment n-e divides the next state 2n, hence divides 2e. Therefore e=1 and n is 2 or 3.

For n=2 the normalized states are 2,3,4,y,0. Positivity, distinctness, y-4|4 and y=3 modulo 2 force y=5. The original h-X-D vanishes at 2D,3D,4D and equals -6D at 5D. Hence 6D^3 divides 6D, forcing D=1 and r=2, excluded.

For n=3 the normalized states are 3,4,6,y,0. The third increment y-6 divides 6, is even, and neither negative choice is possible (repeat or early zero). Thus y is 8 or 12, whereas h(6D)=h(3D) modulo 3D forces y=4 modulo 3, neither. This proves L odd.

## 4. No prime-power period growth in a doubled return

For every prime power p^v exactly dividing r, denote by L_j the least positive period of 0 modulo p^j, 1<=j<=v. It exists since f^L(0)=0 modulo r, and L_j|L_(j+1)|L.

Every point x on the cycle of 0 modulo r is fixed modulo r by g, because g commutes with f. By (1),
g(x)-x = x(x H(x)-3) modulo p^v.                                  (2)
If p!=3 and L_v>L_1, take x=f^(L_1)(0). Then p|x but p^v does not divide x. The factor xH(x)-3 is a p-adic unit, so (2) contradicts fixedness. Therefore L_v=L_1 for every p!=3, including p=2.

For p=3 there is a small but essential derivative argument. Suppose some L_(j+1)>L_j, let l=L_j and u=f^l. Modulo 3^(j+1), the three points in the fiber of 0 modulo 3^j have coordinates 3^j t, t modulo 3. Taylor expansion of the integer polynomial gives the induced map
t -> b+c t modulo 3, b=u(0)/3^j modulo 3, c=u'(0) modulo 3.
Here terms of degree>=2 vanish because 2j>=j+1. A return from t=0 exists, so if the period grows, either c=1,b!=0 (period 3), or c=-1,b!=0 (period 2). The latter contradicts odd L. Thus L_(j+1)=3l and u'(0)=1 modulo 3.

We show (u^3)'(0)=1 modulo 9. If j>=2, all three argument points 0,u(0),u^2(0) are 0 modulo 9, so the derivative product is u'(0)^3=1 modulo 9. If j=1, their residues modulo 9 are 0,3b,6b. Writing A=u'(0), Taylor expansion of u' gives
(u^3)'(0) = A(A+3b u''(0))(A+6b u''(0)) = A^3 = 1 modulo 9:
the linear cross term is a multiple of 9 and all higher cross terms also are multiples of 9. Since u^3(0)=0 modulo 9, every successive iterate of u^3 starting at 0 is 0 modulo 9. The chain rule and 3l|L now imply g'(0)=1 modulo 9. But (1) gives g'(0)=-2 modulo 9 since 9|r. Contradiction. Thus L_v=L_1 for p=3 too.

By CRT, L=lcm of all the L_v, hence L is already the period modulo rad(r). More importantly, prime powers with L_1=1 are fixed point fibers all the way to p^v.

## 5. Finish the exclusion, without using the source bound

Call a prime active if L_1>1. At each active prime p the successive states on the residue cycle are distinct, including the wraparound, so p does not divide ANY increment. At an inactive prime, the first increment is divisible by p^v by Section 4. Because the first increment divides r, its magnitude D is exactly the product of inactive prime powers. Put R=r/D and scale f by D as in Section 2. If L>1 then R>=3 is odd: p=2 is inactive by oddness of L. The new orbit b_i has unit first increment, midpoint b_L=2R, endpoint b_(2L)=0. Its increments before the midpoint all divide the last increment before the midpoint, which divides 2R and is coprime to R. Hence each of these increments has magnitude 1 or 2.

There are only two possibilities.

(i) They are all the same. Their sum is R, so they are all +1 and R=L>=3. The scaled polynomial P agrees with X+1 at R,R+1,...,2R-1. At any later state x=2R+k with k>=0, P(x)-x-1 is divisible by (k+1)...(k+R), and its absolute value is at most x+1. For R>=4, the product is at least R!(k+1)>2R+k+1, so P(x)=x+1. For R=3 and k>=1, the product is at least 12(k+1)>7+k. At k=0 the increment d=P(6)-6 divides 6 and satisfies d=1 modulo 6; only d=1 is possible. Thus in either case the translation continues forever, contradicting first zero.

(ii) There is a first change after K equal unit increments e. All subsequent increments before the midpoint must equal qe with q=+/-2, since the magnitude cannot grow beyond 2 and a sign reversal would repeat a state. The monic product of the first K consecutive roots of P-X-e, evaluated at the first changed state, shows K! divides q-1, which is odd. Hence K=1. Since L is odd and >=3, there are at least two consecutive changed steps; compare P at b_0 and b_2 to get (1+q)|2q, excluding q=2. If L>=5, comparing P at b_0 and b_4 gives (1+3q)|4q, impossible for q=-2. Therefore L=3. Summing the first three increments gives R=e(1+2q)=-3e, so e=-1, R=3. The initial states are 3,2,4,6. The next state y has y-6 even and dividing 6; distinctness and the congruence y=P(6)=P(3)=2 modulo 3 force y=8. From 8 the next positive new state is 10,12,16, by divisibility and distinctness. Congruence modulo 6 with input 2 leaves 10,16; congruence modulo 5 with input 3 leaves neither. This is impossible.

Thus L>1 cannot occur with t=2. The remaining doubled case L=1 is precisely r,2r,0, with witness family (1). When t=1 the residue orbit is an exact m-cycle, and because all states are multiples of D, at most r/D distinct residues are available. The theorem follows.

## 6. Exact modular feasibility filter for Q3

There is a closed-form description of ALL possible periods of 0 under integer polynomial maps modulo r (not all literal first-hit indices). For a prime power p^v, define the finite set

* if p=2: powers 2^a, 0<=a<=v;
* if p is odd: all l*d*p^a, 1<=l<=p, d|p-1, a>=0, a+1_(d>1)<=v-1.

Proof of necessity: the base period l modulo p is at most p. For a lift from p^j to p^(j+1), the return map f^(L_j) on the fiber of 0 is affine modulo p, by the Taylor calculation of Section 4 with p in place of 3. Its cycle length at 0 is 1, p (nonzero translation), or the multiplicative order d>1 of its nonunit-excluded slope in F_p^*. In a nontrivial lift of either kind the derivative of the new return map is 1 modulo p: for a multiplicative lift raise the old slope to its order; for translation the slope was already 1. It stays 1 at all later levels, so only one nontrivial multiplicative-order lift is possible. There are v-1 lifts total. For p=2 only multipliers 1 or 2 occur.

Sufficiency as modular periods: for p odd and given l,d,a as above, choose l distinct residues 0,...,l-1 modulo p. Map successive fibers by translating the base residue while preserving their coordinate t modulo p^(v-1); on the last fiber map back to 0 via t -> A t+B. If d=1 use A=1 and B=p^(v-1-a), which has exact additive period p^a. If d>1, choose A of exact order d*p^a modulo p^(v-1), with A modulo p of order d, and B=1. Such A exists by the elementary cyclic unit-group theorem for odd prime powers; A-1 is a unit, so the period of 0 for t -> A t+1 is exactly the order of A. For v=1 the fiber is trivial. These affine-in-fiber rules are induced by an integer polynomial: for a base residue j use the indicator polynomial E_j(X)=1-(X-j)^phi(p^v), which is 1 on that fiber and 0 elsewhere modulo p^v (Euler's theorem and phi(p^v)>=v). Multiply each desired affine-in-X rule by E_j and sum. In the last fiber the rule is A(X-(l-1))+pB. The resulting exact period is l*d*p^a. For p=2, ordinary translations realize each power of 2. CRT on coefficients independently combines these local polynomials, giving precisely all lcm choices over the prime powers exactly dividing r.

Thus for r>=3 the first-hit spectrum is contained in this explicit modular-period set (indices 1 and 2 also belong to it), with the stronger requirement that an actual polynomial witnessing m>2 must itself have exact period m modulo r. In particular for r=3^v every index is of form 3^a, 2*3^a or 4*3^a (with finite lift bounds); 8, 10, 16, and all indices having prime factors>=5 are impossible. For every r>=3 any prime divisor of a feasible index is at most the largest prime divisor of r. The modular set is optimal as a filter based on existence of a polynomial residue cycle; literal first-hit existence still imposes integer interpolation/positivity constraints. No assertion that all modularly feasible indices are in S(r).

## 7. Exact checks and status

[OrbitInjective59.lean](../sims/OrbitInjective59.lean) checks seven scalar declarations with Lean 4.36.0-rc2: derivative product and cube (axiom-free), four-step normalized divisibility reduction, both finite midpoint cases and the last two six-step exclusions. Only standard axioms in the other five; no sorryAx. The chain rule, period/CRT bridge and full orbit theorem are analytic, not claimed kernel-checked.

[check_injective59.py](../sims/check_injective59.py) independently enumerates every Newton-integral first-zero trajectory for r=3..300 up to the original source bound m<=r. It does not use the new residue condition for pruning. Exact replay: 444,316 prefix nodes, 7,313 complete trajectories, 298 repeated-residue trajectories, all exactly r,2r,0. This computation is corroboration rather than an unbounded proof. The source v3 HTML confirms the first-hit setup and Q3; Theorem 1.5 already gives the weaker m<=r bound, credited. The new residue-cycle rigidity and optimal modular filter go beyond the A16 manuscript and source bound. Latest v4 and external priority not cleared. Q3 literal full spectrum remains open.

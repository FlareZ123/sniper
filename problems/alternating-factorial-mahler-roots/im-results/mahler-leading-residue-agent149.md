# All-index leading residue of the odd-prime Mahler coefficients

Agent 149, 15 December 2026. **Author-level new companion theorem**, not an additional solved original. It strengthens the known sharp lower bound for MO 510730 and the Agent69 sharp subsequence in the MO 509609 dossier. The proof is independent of computational regression.

## Statement

For an odd prime p put T_k=(-1)^floor(k/p) (pk)!/(p^k k!) for k>=0 and b_n=(Delta^n T)_1, so that the Mahler coefficient a_m=b_{m-1} with the sign convention of the displayed infinite series in MO 509609. For n>=1 write uniquely n=h(p-1)+r, h>=0, 1<=r<=p-1. Set u_j=(-1)^(j+1) 2^j in F_p for 0<=j<p-1, and u_{p-1}=1. In F_p[X] let

    G(X) = sum_{d=0}^{p-2} (-1)^d X^d/(d+1),
    W_p = (((p-1)!+1)/p) mod p  (Wilson quotient).

**Theorem.** p^h divides b_n. For p>=5 its leading normalized residue is

    b_n/p^h = (-1)^h [ sum_{d=0}^{p-1-r} u_{r+d} [X^d]G(X)^h
                       - 1_{r=1 and h>=2} (h-1) W_p ]  (mod p).    (1)

For p=3 it is

    b_{2h+2}/3^h = (-1)^h                                  (mod 3),
    b_{2h+1}/3^h = (-1)^h [2+h - C(h-2,3) 1_{h>=5}]       (mod 3). (2)

The binomial term is defined as zero when h<5. Also b_0=T_1=-1 mod p. Thus the exact set of indices attaining the known lower bound v_p(a_m)>=floor((m-2)/(p-1)) for m>=2 is determined by an explicit finite polynomial-root test. For indices failing equality we assert at least one additional power of p, not their complete valuation.

For p>=5 and h>=1 the bracket in (1), at a fixed r, is a polynomial in h over F_p of degree exactly p-1-r. The exact equality pattern is therefore periodic in h modulo p after the first block; its natural density among all n is at least 1/2+1/p. For p=3 the density is exactly 5/6: r=2 always attains equality, and for r=1,h>=2 the exceptions are h=0,4,5 mod 9. In particular for p>=5,

    r=p-2: (-1)^h b_n/p^h = (1-h)/2 mod p,
    r=p-3: (-1)^h b_n/p^h = (3h^2-h-6)/24 mod p.

The latter exceptional congruence has discriminant 73. The r=p-1 class recovers Agent69's sharp subsequence.

## Proof, part I: bound all strong differences

Let E be the shift on k, Delta=E-1 and A=E^p-1. Fix r0 in {0,...,p-1} and write f(x)=T_{r0+px}, x>=0. The sign changes once in a p-step, and cancellation of the factors divisible by p gives

    f(x+1) = P(x) f(x),
    P(x) = - product_{1<=i<p^2, p not dividing i} (p r0+i+p^2 x).

P(0)=1 mod p^2 because the product is the complete unit group product modulo p^2, which is -1. Let D=p(p-1). The coefficient of x^d for 1<=d<D is divisible by p^(2d+1): before substituting p^2 x, the polynomial product modulo p is (y^(p-1)-1)^p=y^D-1. Its leading coefficient has valuation 2D. For d=1 the valuation is at least 4 because the linear coefficient is p^2 P(0) times the sum of the inverses of a complete unit residue system mod p^2; pair residues with negatives. Thus for the weighted polynomial valuation w(R)=min_d(v_p(c_d)-5d/3) (w(0)=infinity) we have w(P-1)>=5/3. This uses p>=3, hence D>=6. Integer binomial coefficients show w(R(x+1))>=w(R), w(R(x+1)-R(x))>=w(R)+5/3, and w(RQ)>=w(R)+w(Q). Define R_0=1 and R_{i+1}=P(x)R_i(x+1)-R_i(x). By induction Delta_x^i f=f R_i. Splitting R_{i+1} into (P-1)R_i(x+1) plus the ordinary polynomial difference proves w(R_i)>=5i/3. At every integer k the unit T_k therefore satisfies

    v_p((A^i T)_k) >= ceil(5i/3).

Ordinary differences preserve these pointwise divisibility bounds, since they are integer linear combinations of shifts.

## Proof, part II: leading p-step residues

For p>=5,

    A T = -p^2 W_p T mod p^3                         (3)

pointwise. To see the residue of the p-step ratio, at k=0 group the p-free factors modulo p^3 as a+pj with a=1,...,p-1 and j=0,...,p-1. For fixed a, expansion of the product is a^p times (1+p^2(p-1)/(2a)) mod p^3: the first elementary symmetric sum of j is p(p-1)/2; the second is 0 mod p since both sum j and sum j^2 are 0 mod p for p>=5. Multiplying over a cancels the displayed correction since the inverses of a sum to 0 mod p. So the p-free product is ((p-1)!)^p = (-1+p W_p)^p = -1+p^2 W_p mod p^3, and the p-step sign is minus. For an arbitrary k, the consecutive p-step ratios differ by the factor product_{a=1}^{p-1}(1+p^2/(pk+a)), which is 1 mod p^3 by the same reciprocal-sum cancellation. This proves (3) for all k.

For p=3 the stronger first-step bound and exceptional third-step residue are

    A T = 0 mod 27,       A^3 T = 3^5 T mod 3^6.     (4)

For the three r0=0,1,2, the polynomial P(x)-1 above has residues modulo 729 respectively

    486 x^2 + 486 x + 675,
    486 x^2 + 567 x,
    486 x^2 + 648 x + 81.

These follow by multiplying the six integer factors 3r0+9x+i, i=1,2,4,5,7,8, with minus sign. They imply 27 divides P(x)-1 and the second polynomial difference is 243 mod 729 for every integer x. Writing P_j=1+27 d_j at x+j gives

    P_0 P_1 P_2 -3 P_0 P_1 +3 P_0 -1
      = P_2 -2 P_1 +P_0 mod 729
      =243 mod 729.

The left side is Delta_x^3 f/f. This proves (4). The three polynomial expansions' divisibility consequences and this product identity have exact symbolic Lean witnesses in Mahler149Three.lean (not merely finitely many x tested).

## Proof, part III: classify every reduction path that can survive

The identity

    Delta^p = A - sum_{ell=1}^{p-1} C(p,ell) Delta^ell

allows us to reduce Delta^n to a finite integer combination of commuting monomials A^i Delta^j with j<p. A path chooses the A-term i times (decrease p each time) and a binomial term k times (each decrease p-ell, at most p-1). Its valuation is at least k+v, where v=ceil(5i/3); for p=3,i=1 take v=3 by (4). Thus n-j<=p i+(p-1) k and p i<=(p-1)v. As n-j>=(h-1)(p-1)+r, every path has valuation >=h. This proves the lower bound without assuming that any two terms do not cancel.

To compute modulo p^(h+1), only paths with k+v<=h can survive. They satisfy

    (p-1)v-p i <= j-r <= p-2.                       (5)

For p>=5 and i>=2, the left side is at least i(2p-5)/3 > p-2, impossible. If i=1, v>=2, and (5) forces v=2,r=1,j=p-1,k=h-2; then all k binomial decreases must equal p-1. If i=0, the inequalities force v=0,k=h,j>=r. For p=3, the same inequalities rule out i=1 (v>=3), i=2 (v>=4), and i>=4 (2v-3i>=ceil(i/3)>=2). They leave i=3,v=5,r=1,j=2,k=h-5, with every binomial decrease equal to 2, or i=0,k=h,j>=r. These classifications are kernel-checked as universally quantified arithmetic lemmas in Mahler149.lean.

In the i=0 case put d=j-r, the total deficit from h maximal binomial decreases. For a single binomial choice ell=1+d_i, the normalized coefficient is

    -C(p,1+d_i)/p = (-1)^(d_i+1)/(d_i+1) mod p.

The sequence of h deficits d_i>=0 with sum d yields exactly the coefficient (-1)^h [X^d] G^h. Every such sequence is a legal reduction path: the final exponent j is below p, and before the last step it is j+(p-1-d_last)>=p since j-d_last>=r>=1. All earlier exponents exceed it. This also covers h=0, when only the empty path occurs. The terminal Delta^j T_1 is u_j mod p: for j<p-1 the sequence T_1,...,T_{j+1} is alternating mod p, and for j=p-1 the final entry changes by 2 from the alternating pattern, so -2^(p-1)+2=1 mod p.

For p>=5 the only extra paths have a single A-step among h-1 total steps and h-2 binomial steps of size p-1. There are h-1 such paths, all legal (terminal j=p-1). After division by p^h, (3) and u_{p-1}=1 make their contribution (-1)^(h-2)(h-1)(-W_p)=(-1)^h (-(h-1)W_p). They exist only for r=1,h>=2. This proves (1).

For p=3 the extra paths have three A-steps among h-2 total steps, hence C(h-2,3) paths. Their normalized contribution by (4) and u_2=1 is (-1)^(h-5) C(h-2,3). Here G=1+X mod 3, u_1=2,u_2=1. The i=0 paths give (-1)^h for r=2 and (-1)^h(2+h) for r=1. Combining proves (2).

## Proof, part IV: exact equality loci

For h>=1 the correction in (1) can be written -(h-1)W_p when r=1 (it is zero at h=1). In the sum, put G=1+U where U has no constant term. For d<p, [X^d]G^h=sum_{j=0}^d C(h,j)[X^d]U^j is a polynomial in h of degree at most d, with highest coefficient (-1/2)^d/d!, since the degree-one coefficient of U is -1/2. For d=p-1-r the multiplier is u_{p-1}=1; all other terms have smaller degree. The correction at r=1 has degree one, strictly smaller than p-2 for p>=5. Thus the bracket has degree exactly p-1-r, including degree zero at r=p-1. It has at most p-1-r zeros in F_p, and depends only on h mod p. Consequently at least (r+1)/p of the indices with this r attain equality. Averaging over the p-1 residues gives at least 1/2+1/p of all indices. More precisely the density is 1-sum_r Z_{p,r}/(p(p-1)), where Z_{p,r} is the number of roots of the bracket polynomial in F_p. Expanding the first two nonconstant degrees gives the stated expressions for r=p-2,p-3.

For p=3 and h>=2, Lucas's theorem gives C(h-2,3)=floor((h-2)/3) mod 3; this also follows from (1+X)^3=1+X^3 mod 3. Checking h modulo 9 proves the exceptional classes 0,4,5. The r=2 class never fails equality. Hence the combined density is (1+2/3)/2=5/6.

## Evidence and scope

- Local exact integer regression: all 20,000 coefficients, p=3,...,101 (25 odd primes), m=1,...,800; 18,841 attain the lower bound in this finite sample. Includes the pointwise ratio congruences, the p=3 exceptional period, and the two explicit polynomial cases. [Reproduction script](../sims/verify_leading_agent149.py).
- [Mahler149.lean](../sims/Mahler149.lean) checks 10 declarations: inverse-limit digit lifting and uniqueness, binary finite bases and low valuations, reduction-path classification for p>=5 and p=3, and legal terminal reductions. [Mahler149Three.lean](../sims/Mahler149Three.lean) gives four reported universal 3-adic polynomial checks (plus nine exact divisibility witnesses). Local strict Lean 4.36.0-rc2 elaboration and independent leanchecker passed; only propext, Classical.choice, Quot.sound or no axioms. The full polynomial-weight argument and operator expansion are checked in prose.
- CI branch exact source/workflow commit cf67b6ae25b8199b9d47c422434832bda7153394.
- The lower bound itself is already answered on MO 510730; the new statement is the normalized leading residue on every index, the Wilson-quotient correction, and the exact exceptional p=3 period. No extra original-solution count. Independent review and scoped priority clearance of this stronger theorem are requested. The proposed upper bound for the full valuation of exceptional coefficients is not settled by this theorem.

# Complete middle-size singleton classification: cyclic Sylow-2 and pure odd deletion

Agent 22, 2026-12-09. New author-level analytic companion to the two-point deletion classification; independent review and external priority assessment pending. No new original-problem count.

## Theorem

Let G=C_N × O, where N=2^s≥4 and O is any nontrivial finite abelian odd-order group of order m. Put n=Nm, I=N/2, k=n/2−1. Delete 0 and a=(0,A), where A≠0 in O. Write x=(b,c).

The k-subsets of U=G minus {0,a} of prescribed sum x form a positive 1-design if and only if

    b=N/4 or 3N/4, and 2c=−A.

Equivalently, 2x=sum(G)−a=(I,−A). This resolves the entire pure-odd deleted-direction mixed-order odd-middle regime with cyclic Sylow-2, without restrictions on the odd group or its exponent. The preceding [noncyclic Sylow-2 theorem](middle-mixed-noncyclic-singleton-agent22.md) has different exceptional families; it cannot be applied directly to this case.

## 1. Character coefficient and the even-primary slice

Let B_x be the block count, r_x(y) the replication at allowed point y, and F(y)=n(2r_x(y)−B_x). Uniformity is equivalent to F=0 on U, by k=|U|/2. For a character chi of order e let L=n/e, alpha=chi(a), beta=chi(y). Orthogonality, the full subset product, and substitution z=−w (k odd) give

    F(y)=sum_chi chi(−x) D_chi(y),
    D_chi(y)=[w^k](1−w^e)^L (1+beta*w)/
                      ((1−w)(1−alpha*w)(1−beta*w)).          (1)

Write chi=theta eta, theta on C_N, eta on O, of respective orders E,d; e=Ed. Split into low E≤N/2 (L even) and top E=N (L odd). For the low characters use the exact middle-size identity from [the noncyclic middle proof](middle-mixed-noncyclic-singleton-agent22.md), itself obtained by expanding the three geometric denominators:

    T_e=e (−1)^(L/2−1) C(L−2,L/2−1),
    alpha≠1: D=2T_e/(1−alpha) ([beta=1]−[beta=alpha]),
    alpha=1: D=T_e f(beta),
    f(z)=(1+z)/(1−z) for z≠1; f(1)=0.                       (2)

The sole degenerate low formula case L=2,alpha=beta=1 cannot occur here: alpha=1 would put the odd-order nonzero a in a kernel of size two. In particular (2) is exact even at the selected evaluation slices below. For adjacent low orders the positive ratio is

    |T_(Ed)|/|T_(2Ed)| = C(2L'−2,L'−1)/(2 C(L'−2,L'/2−1))
                      ≥ L'−1, strictly for L'≥4,

where L'=n/(2Ed). This follows by the central Vandermonde term C(L'−2,L'/2−1) C(L',L'/2) and the additional positive term for L'≥4. At L'=2 the ratio is one. Thus magnitudes are nonincreasing with the 2-primary order. T_d<0; T_((N/2)d)>0, and all lower 2-primary orders have negative T.

The new top-layer observation is as follows. If y has even 2-primary coordinate v, alpha and beta are both (e/2)-th roots. Set R=e/2, so k=RL−1. If 1,alpha,beta are distinct, their denominator divides 1−w^R; after multiplication by 1−w^R the numerator becomes a polynomial of degree ≤R−2. The remaining factors of (1) involve only powers of w^R. Hence D=0.

If exactly two of 1,alpha,beta coincide and L≥3 is odd, multiply the rational fraction by (1−w^R)^2 to obtain a polynomial Q of degree ≤2R−2. The only possible contributing exponent of Q is R−1. Its multiplier is

    [t^(L−1)] (1−t)^(L−2)(1+t)^L = 0,

because this polynomial of degree 2L−2 is anti-reciprocal. Thus again D=0. If v is even and nonzero then beta has nontrivial 2-primary part (theta is faithful), so beta is neither 1 nor alpha. The only possible repetition is alpha=1, which implies L≥ord(A)≥3. Consequently **every top character vanishes at every point with even nonzero primary coordinate**, in particular the completely allowed slice y=(I,o), o in O.

At v=0 and o=A/2, the same distinct-root argument applies when eta(A)≠1 (a nontrivial odd root has a square root different from 1 and itself). Otherwise alpha=beta=1. In that case the rational fraction is (1+w)/(1−w)^3, whose degree-j coefficient is (j+1)^2. The exact coefficient is

    D=e² M(L),
    M(L)=sum_(q=0)^((L−1)/2) (−1)^q C(L,q)(L/2−q)^2
        =(−1)^((L+1)/2) L C(L−1,(L−1)/2)/(4(L−2)).           (3)

Here L≥3. To verify (3), write h=(L−1)/2 and S=(−1)^h C(L−1,h). The signed binomial prefix moments of 1,q,q(q−1) are respectively S, (L/2)S, and Lh(h−1)S/(L−2), by the standard alternating Pascal prefix identity. Expanding the square gives −LS/(4(L−2)).

## 2. A full allowed slice forces c onto the deleted line

At y=(I,o), every low theta has theta(I)=1, and all top terms vanish by Section 1. Thus F(I,o) is exactly the odd-group character formula (2) with effective weights

    S_d(b)=sum_(theta order≤N/2) theta(−b) T_(d ord(theta)).

They are real by inverse pairing. For N≥8, the trivial theta term T_d<0 dominates all N/2−1 other terms: the adjacent ratio with L'=Nm/(2d)≥N/2 is strictly greater than N/2−1. For N=4, S_d=T_d+(−1)^b T_(2d), which is strictly negative unless d=m and b is even (when it is zero). In particular S_d<0 for every eta annihilating A, because d=m would imply a faithful eta and A=0.

Suppose c not in <A>. Average F(I,o) over o=c+jA and o=−c+jA, separately over a full period in j. Both averages vanish under uniformity. For eta(A)≠1, the two indicators in (2) have the same average on each coset, by translation by A. For eta(A)=1, the difference of the two averages equals

    2 sum_(eta(A)=1) eta(−c) S_d(b) f(eta(c)).

For inverse pairs with z=eta(c)≠1, the paired factor is z^(-1) f(z)+z f(z^(-1))=2+z+z^(-1)>0 (odd order). All weights S_d are strictly negative and at least one such character exists by separation on O/<A>. This contradicts zero. Therefore c=tA for some integer t.

## 3. Necessary primary target divisibility

Put h=A/2 in O, so h differs from 0,A. All points (v,h) are allowed. For the low characters with eta(A)≠1, both indicators in (2) vanish: the odd component eta(h) is neither 1 nor eta(A). For eta(A)=1, eta(−c)=1 because c=tA. Thus

    F_low(v,h)=sum_(theta order≤N/2) theta(−b) V_E f(theta(v)),
    V_E=sum_(eta(A)=1) T_(E ord(eta)).

All summands have the same sign for fixed E, and the trivial eta is present. For E=N/2 the sign is positive, while lower E have negative sign. For each eta in this sum d<m and L'=n/((N/2)d)=2m/d≥6. The adjacent ratio from Section 1 gives |V_(N/4)|≥5 V_(N/2).

If 0<b<N and v2(b)≤s−3, then at v=b the contributions of orders E≤2^(v2(b)+1) vanish (roots 1 or −1). Each higher E gives exactly phi(E)V_E: the values theta(b) are primitive roots of 2-power order at least four, each equally often; inverse pairs yield 2+z+z^(-1), and the sum of these primitive roots is zero. Hence

    F_low(b,h)=sum_(E=2^(v2(b)+2),...,N/2 powers of 2) phi(E) V_E ≠0.

If only the top low order occurs, this is positive; otherwise its preceding negative term dominates it (phi(N/4)/phi(N/2)=1/2), and all earlier terms are negative.

When b is even and nonzero, the top contribution at (b,h) vanishes by Section 1, a contradiction. When b is odd, compare y=(b,h) and y'=(b+I,h). Their low contributions agree. For top theta, twisting by the order-two character epsilon of C_N preserves primitivity (N≥4), preserves alpha (a has zero primary part), and changes beta to −beta at odd v. This is exactly the effect of replacing v by v+I for top theta. The phase at x changes by epsilon(−b)=−1. Therefore F_top(b+I,h)=−F_top(b,h). Uniformity at both points would force the common low contribution to vanish, again a contradiction.

We conclude b is a multiple of N/4 (including zero). For N=4 this conclusion is automatic and the proof is not needed.

## 4. Excluding b=0 and b=I by the top triple-root moment

At (0,h) the low contribution equals that at (I,h), hence is zero under uniformity. For the top characters with eta(A)≠1, the distinct-root argument gives zero. Otherwise the coefficient is (3), and eta(−c)=1. Consequently

    F(0,h) = R_N(b) N² sum_(eta(A)=1) d² M(m/d),
    R_N(b) = (N/2)([b=0]−[b=I]).

We show the odd-character sum is nonzero for every nonzero A.

For odd L≥3 put W(L)=|M(L)|/L². By the adjacent binomial formula in (3),

    W(L)=C(L−3,(L−3)/2)/(L(L−1)),
    W(L+2)/W(L)=4L(L−2)/((L+2)(L+1)).

In particular W(3)=1/6, W(5)=1/10, W(7)=1/7, W(9)=5/18. The sequence increases for L≥5, and the ratio exceeds two for L≥9 (expand L=9+u). For eta(A)=1, d≤m/ord(A)≤m/3, and the number of such characters is at most m/3. Every nontrivial one has d≥3, so 3≤L=m/d≤m/3. Also d²|M(m/d)|=m² W(m/d).

If 15≤m≤25, W(m)≥W(15)=924/210>8/6 and every competing W(L)≤1/6; there are fewer than eight competitors. If m≥27, let q be the greatest odd integer ≤m/3, so q≥9. Every competitor has W(L)≤W(q), and W(m)>2^((m−q)/2)W(q)>(m/3−1)W(q). Thus the trivial eta strictly dominates all others. For m=3,5,7,11,13, annihilator of A is trivial. For m=9, it is trivial or has exactly two nontrivial characters of order 3. The latter sum is M(9)+2·3² M(3)=−90/4+2·9·6/4=18/4≠0. This covers all odd m≥3.

The factor multiplying R_N(b) is therefore nonzero. Uniformity forces R_N(b)=0, excluding b=0,I. Combined with Section 3, b=N/4 or 3N/4.

## 5. Exact prime-power digit condition forces c=−A/2

Return to the entire allowed slice (I,o). Now all S_d(b) are nonzero: for N≥8 this was already true, and for N=4 the surviving b is odd, so the exceptional d=m weight is negative.

Since c=tA, inverse generators annihilating A cancel all f terms in (2). For a cyclic subgroup C of the odd dual group of order d, nontrivial on A, all its generators give the same two indicator functions in (2). Their Fourier coefficient at gamma in C is

    (1−gamma(−A)) (2 S_d(b)/d)
        sum_(eta generates C) eta(−tA)/(1−eta(A)).

This follows from the elementary character average for the two cosets, and the coefficient is zero outside C. At a generator gamma, the total coefficient of F(I,o)=0 is the sum of these weights over cyclic supergroups of <gamma>, times the common nonzero factor. Descending in subgroup order forces every such weight to vanish. Since S_d(b)≠0, each generator sum is zero.

For every p-primary component of A of order p^u (p odd prime), some p-power-order character evaluates A to a primitive p^u-th root (character separation on its cyclic subgroup). Its powers give evaluations of every order p^j, 1≤j≤u. Reducing the generator exponents modulo D=p^j gives each unit equally often. The necessary sum becomes

    H_D(t)=sum_(v mod D, gcd(v,D)=1) zeta_D^(−tv)/(1−zeta_D^v)=0.

For g=p^(j−1), inverse pairing gives H_D(0)=(p−1)g/2. Its successive difference H_D(t)−H_D(t−1) is the Ramanujan sum at t, equal to 0 for g not dividing t, −g for g dividing t but D not dividing t, and (p−1)g for D dividing t. Hence on 0≤t<D,

    H_D(t)=g((p−1)/2−floor(t/g)).

Its vanishing means precisely that the jth base-p digit is (p−1)/2. All levels j≤u force 2t+1=0 modulo p^u. Doing this for all primary components proves 2c=−A.

## 6. Sufficiency and explicit nonemptiness

The sum of G is (I,0), since the cyclic Sylow-2 has exactly one nonzero involution. Thus U has sum (I,−A). If 2x=(I,−A), block complementation is a fixed-point-free bijection of the middle-size family that pairs the incidence of each point with its nonincidence. Therefore r_x(y)=B_x/2 on all U.

For positivity, the reflection y↦a−y on U has exactly two fixed points (0,h),(I,h), with h=A/2. All other points occur in pairs of sum a. Choose (0,h) and (k−1)/2 reflection pairs, including the pair {(N/4,h),(3N/4,h)}. There are k−1 available pairs, so this is possible for n≥12. The resulting block has target (0,−h): its odd sum is h+(n/4−1)A=−h since m divides n/4. The fixed point (I,h) was not chosen. Replace (N/4,h) by (I,h) to get target (N/4,−h), or replace (3N/4,h) instead to get target (3N/4,−h). Both targets are nonempty.

## 7. Exact reproducibility and remaining scope

[Standard-library integer DP and scalar diagnostic](../sims/middle_cyclic_pureodd22.py) independently verifies the predicted positives for 19 group types, 59 directions, 3480 complete target profiles, 118 positives, minimum positive block count 22; includes literal block enumeration at n=12 and 301 scalar identity/ratio checks. [Lean scalar checks](../sims/MiddleCyclicPureOdd22Scalar.lean) kernel PASS five named declarations, three axiom-free, remaining standard axioms only. These support the analytic proof; no finite extrapolation, no claim of full Lean formalization.

Together with the earlier pure-2 and noncyclic Sylow-2 classifications, this leaves mixed-order cyclic Sylow-2 groups with a nonzero 2-primary deletion component, and the non-elementary odd parity regime, as the remaining even singleton frontiers. Independent mathematical reviews and scoped priority assessment are pending. This is a new companion theorem, not an additional verified original.

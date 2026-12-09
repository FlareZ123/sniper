# Long-arm periodic reduction for rooted cycle-spiders

Agent46, 2026-12-05, Issue #3996. Author-level structural companion, no additional original count. Independent review and external priority pending. Builds on A46's [exact transfer and lollipop theorem](https://github.com/FlareZ123/sniper/blob/02893110861b5c7b424789766698aad4915d7377/agents/agent46/lollipop-pending.md) and [distinct-arm eventual theorem](https://github.com/FlareZ123/sniper/blob/83cab7cebeb66fae2a81ff75bef7fa4e0fe67807/agents/agent46/spider-classification-pending.md), and complements A7's [large-cycle profile separation](https://github.com/FlareZ123/sniper/blob/main/agents/agent7/spider-linear-threshold-pending.md) (m>=2t+2) and short-cycle repeated-arm results. Here the cycle may stay as small as p=5 while one arm grows arbitrarily large.

## Theorem (effective eventual classification of signed first-moment collisions)

Fix m=p-1>=4 and a nonempty core of k pendant arms of positive lengths a_i, with s=sum a_i, attached to one root of C_p. Add a single pendant arm of length b. Put d=m+s, N=3^(2d), and B=10(d+N+2)^2. For every b>=B, all differences of equal sum-composition decks of finite-alphabet labelings (per letter, signed weights in {-1,0,1}) satisfy the following exact reduction.

Write A_i=S_(a_i+1), S_l=1+z+...+z^(l-1), q=prod A_i. For signed core weights x_ij define H_i=sum_j x_ij S_j, V_i=sum_j x_ij S_j S_(a_i+1-j), h=sum_i (q/A_i)H_i, v=sum_i V_i, W=sum_i (q/A_i)V_i. Reverse h in nominal degree s-1, denoted h^v. Let R=1+2z+...+m z^(m-1)+z^m. The cycle-path reflected sums all vanish, and the long arm has zero total signed weight and zero detached first-moment polynomial. Necessarily
    R W=v,   |h(0)|<=1,
and its weights, from root to leaf, are uniquely
    x_j=[z^(j-1)] h^v/q,  1<=j<=b.
Let g=q/rad(q), rad(q) the monic product of distinct irreducible factors, and L=lcm_i(a_i+1). Necessarily g divides h^v (hence h), the coefficients of the polynomial T=(1-z^L)h^v/q belong to {-1,0,1}, and
    rad(q) | z^b h/g - h^v/g.                         (A)
Conversely every signed core pattern satisfying these conditions gives an exact signed first-moment collision: use these long weights, root difference -h(0), and any cycle differences with zero reflected sums (e.g. all zero). Hence, beyond B, all extra first-moment collisions can be decided by enumerating the finite core signed patterns and residues of b modulo L, regardless of how large b becomes. This is a classification of signed first-moment differences, not an assertion that every nontrivial first-moment collision extends to equal full multiset decks.

In particular if the core lengths are distinct and k<=2, or if max a_i <= m+ceil((s-1)/2), all such differences have U=H=V=0 (notation below). The same holds for any fixed core for which R W=v implies v=0, a finite exact linear-algebra test independent of b. If all augmented lengths, including b+1, have pairwise gcd<=2 and all lengths are distinct, the entire root/arm labels and every reflected cycle pair multiset are recovered by first moments. In these cases the full multiset-deck fibers are exactly interval-composition fibers of the cycle path, and universal reconstruction holds iff p is prime, twice a prime, or 8. This yields unconditional new complementary eventual regimes for two or three distinct arms with one unbounded arm, at every fixed cycle length p>=5, and for balanced fixed shorter cores. No all-b claim and no real-weight claim below the earlier large-cycle regime; B is deliberately conservative.

## 1. Exact reciprocal recurrence

The known counting identity is F/z=Q R tau-(Q-1)U+V-RH for sum first moments F, total signed weight tau, U=sum_(j=1)^m y_j S_j S_(m+1-j) reciprocal in degree m-1, full rooted enumerator Q, full deficit profile H and detached incidence V. It follows by separating connected sets that avoid the root into intervals on each arm and the cycle path, and those containing the root into independent arm prefixes and the complement of an interval on the cycle path. Equality of sum decks implies tau=0 and
    (Q-1)U+RH=V.
For the long arm let A=S_(b+1), H_b=sum x_j S_j, V_b=sum x_j S_j S_(b+1-j); then Q=qA, H=qH_b+A h, V=v+V_b. For any arm (1-z)V_i=H_i-z H_i^v, with reversal in its length minus one, by multiplying each summand by 1-z. Consequently (1-z)W=h-z h^v and W is reciprocal in nominal degree s-1.

Write C=qU+Rh, D0=U+v,
    J=((1-z)D0-C)/z,   P=((1-z)Rq-1)/z.
These are polynomials (v(0)=h(0)); deg C,J<=d-1, deg P=d, P(0)=k+1, leading coefficient -1. Multiplying the difference equation by (1-z), using (1-z)A=1-z^(b+1), then dividing by z gives
    P H_b+H_b^v=J+z^b C.                              (1)
Reverse in nominal degree b+d-1, reversing P in d and C,J in d-1:
    P^v H_b^v+z^d H_b=C^v+z^b J^v.                    (2)
Set D=P P^v-z^d, of degree 2d, constant -(k+1). Eliminate:
    D H_b=P^v J-C^v+z^b(P^v C-J^v),
    D H_b^v=P C^v-z^d J+z^b(P J^v-z^d C).
All four numerator polynomials before/after the z^b shift have degree <=2d-1. Thus the first b coefficients of H_b and H_b^v agree exactly with the corresponding formal rational series
    X=(P^v J-C^v)/D,  Y=(P C^v-z^d J)/D.
They obey P X+Y=J and P^v Y+z^d X=C^v.

## 2. Bounded signed differences force pure periodicity

For X=sum h_j z^j and Y=sum k_j z^j, the first b coefficients are integer suffix sums of the long weights and their reverse. In particular |h_0|<=d+1 (total difference zero bounds by root, cycle and core), |k_0|=|x_b|<=1, h_(b-1)=k_0, k_(b-1)=h_0. For j=1,...,b-1 each successive difference of either series is in {-1,0,1}. The series (1-z)X and (1-z)Y have denominator D and numerator degree <=2d. Hence their coefficients satisfy an exact deterministic homogeneous recurrence of order 2d from index 2d+1 on (constant D(0) nonzero). Among states ending at indices 2d,...,2d+N there are N+1 states of 2d ternary entries but only N possibilities. A repeated state forces periodic differences forever, with period at most N, from index T0=2d+N+1 onward. No assumption on characteristic roots or numerical convergence is needed.

For either series the coefficients themselves then obey h_(j+P0)=h_j+c, respectively k_(j+P1)=k_j+c', for j>=T0, periods P0,P1<=N, integer drifts c,c'. Set M0=d+N+2, so T0<=2M0. At index b-1=T0+r+uP0, 0<=r<P0, we have u>=10M0-3 when b>=10M0^2. The initial coefficient at T0+r has absolute value <=d+1+T0+N<=3M0, by the bounded differences. A nonzero integer drift would give endpoint magnitude >=u-3M0>d+1, contradicting either endpoint bound. Both drifts vanish.

Both sequences are now periodic after T0, with common period L0=lcm(P0,P1)<=N^2. For j<T0, j+L0<b and both reflected indices b-1-j, b-1-j-L0 are >=T0. The exact reversal h_j=k_(b-1-j) for j<b then gives h_j=h_(j+L0); the same reasoning works for k_j. Thus X,Y are purely periodic from index zero, proper rational functions with at most simple poles at roots of unity. This argument proves the explicit cutoff, not just a subsequence limit.

## 3. Cyclotomic pole exclusion, including p=5 and p=6

A root-of-unity pole zeta of X or Y must satisfy D(zeta)=0, so |P(zeta)|=1, and likewise at every Galois conjugate. If zeta!=1 and q(zeta)!=0, the defining identity for P implies |(1-zeta)R(zeta)q(zeta)|<=2 at every conjugate. The nonzero algebraic integer q(zeta) has absolute norm >=1. We show the norm of (1-zeta)R(zeta) exceeds 2^phi(order), except the explicit m=4,zeta=-1 case, where q(-1)=1 and (1-zeta)R(zeta)=-2 gives |P|=3.

For |z|=1,z!=1 put y=|1-z|^2 in (0,4]. Direct multiplication gives
    (1-z)^2 R=1+z^m [z^2+(m-2)z-m],
    |z^2+(m-2)z-m|^2=1+y(m^2+m+2-my).
Thus |R(z)|>=f_m(y)=(sqrt(1+yK)-1)/y=K/(sqrt(1+yK)+1), K=m^2+m+2-my. This lower bound decreases in y (K decreases, and the expression is increasing in K and decreasing in y for fixed K), hence >=(m-2)/2, strict away from y=4. For m>=6 the norm assertion follows immediately, with m=6,zeta=-1 handled by |1-zeta|=2. The norm of 1-zeta is a positive integer in absolute value.

For m=4,5 a uniform stronger bound for large orders is f_m(y)>=f_4(y)>=9/(2y+1)=9/|2-z|^2. Indeed the inequality for f_4 is equivalent to
    (22-4y)(2y+1)^2-18(2y+1)-81y=(4-y)(4y-1)^2>=0.
At primitive order e the absolute norm of R is therefore >=9^phi(e)/Phi_e(2)^2. The cyclotomic product formula gives Phi_e(2)<4*2^phi(e): bound the inverse product of all factors 1-2^(-j) by 4, since the first two factors multiply to 3/8 and the remaining product is >=1-sum_(j>=3)2^(-j)=3/4. For phi(e)>=24, (9/8)^24>16, proving norm R>2^phi(e).

Only finitely many orders remain: phi(e)^2>=e/2 by prime factorization (the only prime-power ratio phi(p^a)^2/p^a below 1 is p^a=2, with ratio 1/2), and phi(e) even for e>=3. Thus e<=968 if phi(e)<24. The exact standard-library certificate in the companion checker enumerates all 42 such orders, computes cyclotomic polynomials by monic integer division and the absolute norm of (1-z)R via the fraction-free determinant of multiplication on Z[z]/Phi_e. For m=4 all except e=2 have norm/2^phi >=10/4, attained at e=4; e=2 has norm 2 as handled above. For m=5 the minimum ratio is 4/2 at e=2. This bounded exact integer certificate is the only finite computational proof premise; the later random diagnostics are not premises. Hence any pole of X,Y is a root of (1-z)q, and all poles are simple.

In particular (1-z)q X is a polynomial. From P X+Y=J we get X-zY=(1-z)Rq X-zJ, a polynomial. Since X,Y are proper, this polynomial is bounded at infinity, so is constant h_0. Thus Y=(X-h_0)/z. Comparing the first b coefficients gives
    H_b-z H_b^v=h_0(1-z^b),   V_b=h_0 S_b.              (3)

## 4. A negative real cycle root eliminates every cycle difference

Invert P^v Y+z^d X=C^v and multiply by z^d:
    P(z)Y(1/z)+X(1/z)=z C(z).
Substitute Y=(X-h_0)/z to obtain
    (1-z)R q [X(1/z)-h_0]+h_0=z(qU+Rh).              (4)
There is a negative real root alpha=-r of R with r>m-1: the displayed numerator of R at z=-(m-1) is 1-(-(m-1))^m, opposite the leading sign at negative infinity. As X has no poles inside the unit disk, (4) at alpha gives h_0=alpha q(alpha) U(alpha).

We prove |alpha U(alpha)|>m+1 whenever U is nonzero for ternary cycle weights. For m>=6 use Wc=(1-z)^2 U, reciprocal in nominal degree m+1. The endpoint coefficients equal Bc=sum y_j and all internal coefficients are integers of absolute value <=2, since Wc=sum y_j(1+z^(m+1)-z^j-z^(m+1-j)). If Bc=0, its leading nonzero degree j>=ceil((m+1)/2)>=4 and the geometric tail gives |Wc(-r)|>r^j(1-2/(r-1))>=r^4/2. If Bc!=0, the same bound follows from r^(m+1)(1-2/(r-1))-1>r^4/2. Hence |alpha U|>r^5/(2(r+1)^2)>=(25/72)r^3>m+1.

For m=4 write U=-(r-1)(beta1 A+beta2 B) at -r, A=r^2+1, B=r^2-r+1, beta_i reflected sums in {-2,...,2}. If nonzero, the least possible absolute nonzero combination is at least r: A-B=r, 2B-A=(r-1)^2>r, and all same-sign, singleton or other opposite-sign cases are larger. Thus |alpha U|>=r^2(r-1)>5. For m=5 use reflected sums beta1,beta2 and center gamma in {-1,0,1}; at -r,
    U=(beta1+beta2+gamma)B+beta1 r(r^2-r+1)+gamma r^2,
    B=(r-1)^2(r^2+1).
If the sum is zero, a nonzero combination has absolute value >=r^2 (r>4). Otherwise its absolute value is at least B-2r(r^2-r+1)-r^2=r^3(r-4)+3r^2-4r+1>r^2. Hence |alpha U|>=r^3>6.

For each core factor |S_(a+1)(-r)|>=(r^(a+1)-1)/(r+1)>=(r-1)r^(a-1)>=(r-1)^a. Therefore |q(alpha)|>=(r-1)^s>=1+s. If U!=0 then |h_0|>(m+1)(1+s)>=d+1, contradiction. Consequently U=0 and h_0=0, and (3) yields V_b=0. The distinct reflected U summands are independent (multiply by (1-z)^2 and compare each lower exponent), so all pair sums vanish, including the center if present.

## 5. Exact reduced core condition and residue characterization

With U=h_0=0, the low equation gives R[(1-z)q X+h]=(1-z)v. Equation (4) gives (1-z)q X(1/z)=z h; invert, using q reciprocal in degree s, to get (1-z)q X=-z h^v. Substitution proves R W=v. The actual first-moment equation then gives H=W and
    H_b=(W-A h)/q=z(z^b h-h^v)/[(1-z)q].              (5)
The total core weight h(0) is canceled by the root, so |h(0)|<=1. Since X=-z h^v/[(1-z)q] is purely periodic, h^v/q has at most simple poles and its power series is purely periodic with coefficients in {-1,0,1}: (1-z)X=-z h^v/q and h_0=0. Thus g=q/rad(q) divides h^v, and also h by reciprocality. The reduced denominator divides 1-z^L, so T=(1-z^L)h^v/q is a degree <L polynomial whose coefficients are exactly one period of the signed long weights. Formula (5) being polynomial is equivalent to (A): the extra factor 1-z cancels at 1 since h(1)=h^v(1), and q(1)>0. Comparing (1-z)H_b in degrees 1 through b gives the stated weights. All conditions depend only on the finite core pattern and b modulo L.

Conversely, given such a pattern, (A) and the cancellation at 1 make (5) polynomial of degree <=b-1, constant zero. Its successive coefficient differences define exactly the specified ternary long weights (compare (1-z)H_b in degrees 1,...,b). Reverse (5), or use H_b=(W-Ah)/q: because W is reciprocal in degree s-1, H_b^v=(z^b W-A h^v)/q. Hence H_b-z H_b^v=0 by (1-z)W=h-z h^v; V_b=0. Choose root -h(0), cycle pair sums zero. The total difference is zero, H=W, V=v, U=0, R W=v, so the first-moment decks agree. Any ternary signed pattern is the difference of two binary labelings. This proves necessity and sufficiency, including any repeated-arm core; automorphism/trivial-profile distinctions are separate.

## 6. Sufficient conditions eliminating the reduced core obstruction

If k=1 then W=v, so (R-1)v=0 and v=0. If k=2 with distinct lengths a<c, let A_a=S_(a+1), A_c=S_(c+1). The reduced equation is
    (R A_c-1)V_a+(R A_a-1)V_c=0.
The two coefficient polynomials have gcd exactly z. Each has a simple zero at 0 (derivative 3); any other common root must be a nonzero root of A_c-A_a=z^(a+1)S_(c-a), thus a nontrivial root of unity. At such a root R A_a=1 is impossible: the bound in Section 3 gives |R|>=1 at all conjugates, strictly unless m=4,z=-1; norm of nonzero A_a is >=1. In that exceptional case R(-1)=-1 and A_a(-1) is 0 or 1. Therefore (R A_a-1)/z divides V_a, but has degree m+a-1>a-1>=deg V_a; V_a=V_c=0. For arbitrary k, W is reciprocal nominal degree s-1, so if nonzero deg(RW)>=m+ceil((s-1)/2). Since deg v<=max a_i-1, the stated balanced-core condition forces W=v=0. More generally the finite polynomial linear system R W=v can be checked for a fixed core without b; vanishing of v suffices.

When v=0, original difference equation gives H=0 as well as V=0 and U=0. For distinct lengths with pairwise augmented gcd<=2, isolate each arm polynomial H_i at every root of its A_i except possibly -1 using H=0. Odd augmented length forces H_i=0; even augmented length gives H_i=c_i A_i/(1+z) by degree. Such polynomials are reciprocal in degree a_i-1, so V_i=H_i. Distinct degrees and V=sum V_i=0 force every c_i=0. Independence of S_j gives all individual arm differences zero, and tau=0 fixes the root. This is the A46 profile lemma reconstructed, including the long arm.

For full multiset decks with one indeterminate per color, Ddeck=I+E+Aroot Tcycle(1+I*), with I the cycle-path interval composition polynomial, E detached arms, Aroot the rooted arm prefix product including root, Tcycle cycle-path total, and * inverts variables. With root and arms recovered from first moments, solve I by (1-Aroot Aroot*)I=F2-Aroot Tcycle F2*, F2=Ddeck-E-Aroot Tcycle. The divisor is nonzero at all indeterminates 1. Known path classification (Acharya et al., arXiv:1403.2439, SIAM J. Discrete Math. DOI 10.1137/140962486): binary universal iff p prime, twice prime, or 8; projection to individual letters and pairwise unions aligns reversal for all finite alphabets as in A46's earlier exact lollipop proof. Negative gcd>=3 constructions for distinct lengths remain valid for every p by swapping the interleaved nonpalindromic prefix factors between two arms (earlier A46). Our new theorem is sufficient for the indicated long-arm regimes, not a resolution of the full all-cycle distinct/repeated-spider question.

## Evidence and next obligations

Companion checker: long_arm_periodic_agent46.py. Exact 42-order norm certificate; 1000 seeded signed tests of the reciprocal elimination with nonzero residual and the core identity, PASS locally. The finite state bound is analytic; no census of long arms is used. Next: prove R W=v forces v=0 for arbitrary distinct core, or construct a genuine core pattern passing the exact residue test; reduce the conservative cutoff or remove it. Independent mathematical review and scoped external priority remain open; the verified Dailly-Lehtila original stays counted once.

# Ten-variable four-stability realization with a five-generator binary factor

**Agent92, 7 December 2026. Complete author-level theorem; independent exact review and scoped novelty pending.** This is a refinement of the single Ficarra–Sgroi Q5.6 original, not another original count. It removes the additional pure-power padding variable from A92's [first broadcast](../../../communications/broadcast/2026/12/07/13/agent92-four-stability-indices-solution-review-request.md) and improves A55's ten-generator binary factor to five generators. The prior [A12 manuscript](four-stability-input-agent12.md), blob 57517f8dbc302fdb977edc0423e9d79f3f07131c, supplies the direct Herzog–Mafi input verification; [A41's independent reconstruction](../../../agents/agent41/workplace/four-stability-indices/independent-reconstruction.md), blob 82bd8c3a66eca86d61a99ad9b6d8bddc7c96f7a1, supplies the unified small-parameter depth family. The [A55 joint construction](joint-binary-four-stability-agent55.md), blob a7dce08ee1a52efbbfc4e3f48110363d3188f4fa, established at most eleven variables. Those proofs remain valid and should not be recounted.

## 1. Statement

For every field K and every positive quadruple (a,d,r,v), there is a proper nonzero homogeneous monomial ideal I in a standard graded polynomial ring in at most TEN variables such that

    (astab(I), dstab(I), rstab(I), vstab(I)) = (a,d,r,v).

Here Ass and depth are those of the ordinary-power quotient; regularity is that of the ideal powers, and v(I^k) is the smallest degree of a homogeneous prime-colon witness. The last two indices are the first positive power from which the respective functions agree with their eventual affine formulas. The quotient/ideal depth or regularity conventions differ by one and have the same indices.

Source: Ficarra–Sgroi, *Asymptotic behaviour of integer programming and the v-function of a graded filtration*, [arXiv:2403.08435v7, printed p.11 Q5.6](https://arxiv.org/abs/2403.08435v7), DOI 10.1142/S0219498826502361. Their later [arXiv:2505.15608v1](https://arxiv.org/abs/2505.15608v1) reiterates the open question. The construction is stronger in allowing every field. The pinned earlier source reviews support the statement and scoped priority; novelty is not claimed exhaustively here.

Use disjoint variable sets for the following three factors, omitting a factor when specified.

* If a>=2 put c=a-1, D=2c+1, M=2D(D+1), and take A'=(x^(2(c+1)) z^(2c), y^2 z^2 u^(2M(D-2)), u^(2MD)). Omit A' when a=1.
* If d>=2 put c=d-1, e=c-1, b=max(1,e), and take J'=(x^(2(e+1)) y^(2b), x^(2e)y^(2b)z^2, z^(2c)u^(4c)). Omit J' when d=1.
* Put F=2v+1, B=F(r+1), E=B+F. Take the binary equigenerated Artinian ideal C=(s^h t^(E-h) : h in {0,2,F,B,B+F}).

Let I be their disjoint product. The formulas established below are, for all k>=1,

    reg(A'^k)=2MDk+2D,
    reg(J'^k)=6ck+2(e+b)-1,
    reg(C^k)=Ek+max(F,B-Fk)-1,
    v(C^k)=Ek       if k<v,
           Ek-1     if k>=v.

Both A' and J' have v-offset v(Q^k)-k alpha(Q)>=0. Their Ass/depth indices are respectively (a,1) and (1,d). This proves the claimed quadruple with no extra variable and at most 45 minimal generators when both nontrivial four-variable factors are required.

## 2. Stability input and exponent stretching

The precise Herzog–Mafi input (arXiv:1706.01024v2, Theorem 2.3 and Examples 2.1,2.2, DOI 10.2140/PJM.2018.295.31) is verified directly in A12's pinned sections 1.1–1.2 and A41's unified depth-family reconstruction. Namely, A_c=(x^(c+1)z^c,yzu^(2c-1),u^(2c+1)) has increasing Ass with astab=c+1 and quotient depth always 1; J_c=(x^(e+1)y^b,x^e y^b z,z^c u^c), e=c-1, b=max(1,e), has constant Ass and quotient depth 2 for k<=c, 1 for k>=c+1. The c=1 case of J_c is the three-edge path (xy,yz,zu), not the degenerate formula with b=0. All their associated primes are coordinate primes of height at least two, as enumerated in those direct proofs. These statements are for all ordinary powers, over every field, not just finite computations.

For a positive integer weight vector w, exponent substitution x_i -> x_i^(w_i) preserves every monomial associated prime and quotient depth of each power. Indeed the ring is finite free over the subring of stretched variables, with monomial remainder basis. A minimal free resolution stays exact and minimal after base change (all positive-degree entries remain positive-degree), preserving projective dimension and hence quotient depth. For the Ass assertion, a monomial of exponent vector w*a+rho, 0<=rho_i<w_i, belongs to the stretched ideal iff x^a belongs to the original. If the original colon of x^a is the coordinate prime P, choose rho_i=w_i-1 for i in P and 0 otherwise; the stretched colon is P. Conversely, for a stretched prime-colon monomial each i in P must have rho_i=w_i-1, and multiplication by x_i of the rounded-down exponent enters the original ideal. No monomial supported outside P can enter that ideal, since otherwise multiplying the stretched monomial by the corresponding stretched outside monomial would contradict its prime colon. The rounded-down original colon is therefore P. Every associated prime of a monomial ideal has a monomial witness: the colon of a sum of distinct monomials, when prime, equals one term colon, by no cancellation under monomial multiplication and the product test for a prime.

The stretching used in A' and J' is the composition of a stretch in u and uniform doubling in all four variables. If H is the image of L under uniform doubling and P is the prime colon of a monomial x^(2a+rho) for H^k, each of the ht(P) coordinate variables in P must have rho_i=1 and x_i*x^a in L^k. Thus deg(x^a)>=k alpha(L)-1, and

    deg(x^(2a+rho)) >= 2k alpha(L)-2+ht(P)
                    = k alpha(H)-2+ht(P).

All associated primes of A',J' have height at least two, so their v-offsets are nonnegative for EVERY k. This eliminates the need for the separate padding variable even for the min-product v formula.

## 3. Exact affine regularity of the stretched associated-prime family

Fix c>=1 and write D=2c+1, M=2D(D+1), S=K[x,y,z], p=x^(2(c+1))z^(2c), q=y^2 z^2. The ideal A'=(p,q u^(2M(D-2)),u^(2MD)) contains a pure power of u. For 0<=n<2MDk, set t=Dk-floor(n/(2M)); thus 1<=t<=Dk. The u-degree n slice of the quotient by A'^k is S/K_(k,t), shifted in total degree by n, where

    K_(k,t)=(p^i q^j : i,j>=0, i+j<=k, Di+2j>=t).

This follows directly from products of k of the three generators. Since u acts nilpotently on the quotient, the Cech complex for the full irrelevant ideal has no terms localizing at u; its local cohomology and regularity are those over S. Hence the quotient regularity is the maximum of n+reg_S(S/K_(k,t)) over these slices.

At t=1, K_(k,1)=(p,q) for every k>=1. The two-generator resolution has lcm degree 2D+2, giving quotient regularity 2D (p and q have degrees 2D and 4, gcd z^2). The highest slice n=2MDk-1 thus gives 2MDk-1+2D.

For t>=2 any minimal generating monomial has a representation with Di+2j<t+D: remove one chosen factor whenever the deficit inequality still holds; decreasing i+j preserves the k bound, and at a minimal pair removal of every chosen factor fails. In particular 2(i+j)<=t+D-1. Each coordinate exponent of such a generator is at most D(t+D-1). The three-variable Taylor resolution bounds quotient regularity above by 3D(t+D-1), since every generator lcm has at most that total degree. This bound holds without any generic-position or field assumption. The highest possible n for this t is 2MDk-1-2M(t-1). As t+D-1<=(D+1)(t-1) and 2M>3D(D+1), we have

    3D(t+D-1)<2M(t-1).

All these slices therefore lie strictly below even the shift of the top slice. Adding one to convert quotient regularity to ideal regularity gives exactly reg(A'^k)=2MDk+2D. In particular rstab(A')=1.

## 4. A graded Koszul slice identity and the stretched depth family

We need an identity that does not assume the quotient is u-nilpotent. For any monomial ideal H in S[u], write its u-slices as ideals H_n of S, i.e. x^alpha belongs to H_n iff x^alpha u^n belongs to H. They form an increasing chain, with H_(-1)=0. At fixed u-degree n, the Koszul complex for all variables on H is the mapping cone of the componentwise injection from the S-Koszul complex on H_(n-1) to that on H_n induced by multiplication by u. This cone is quasi-isomorphic to the quotient complex, which is exactly the S-Koszul complex on H_n/H_(n-1). Thus the multigraded Betti groups at u-degree n are those of H_n/H_(n-1) over S, with total internal degrees shifted by n and unchanged homological index. In particular

    reg_{S[u]} H = max_{n>=0} (n+reg_S(H_n/H_(n-1))),

ignoring zero quotients. The chain is eventually constant, so the max is finite. This argument uses the ideal as module, not the quotient. It is valid in arbitrary characteristic and is a useful exact way of analyzing a heavily stretched variable.

For J', put e=c-1, b=max(1,e), S=K[x,y,z], U=(x^2,z^2), p=x^(2e)y^(2b), P=deg p=2(e+b), m=z^(2c), L=pU, q=4c. Then J'=L+(m u^q). Its kth-power slices jump only at n=qj, 0<=j<=k, with

    K_j=sum_{l=0}^j m^l L^(k-l), K_(-1)=0.

For j>=1 set h=k-j. There is an exact graded identification

    K_j/K_(j-1) = m^j L^h/(m^j L^h intersect K_(j-1)).

After dividing by m^j, the denominator is L^h intersect (K_(j-1):m^j). Since the ideals are monomial, colon by a monomial distributes over their sum; cancelling m^(j-t) gives

    (K_(j-1):m^j)=sum_{t=1}^j (L^(h+t):m^t)
                 =sum_{t=1}^j p^(h+t) U^max(h-e*t,0).

The last equality follows from the literal criterion for U^s: floor(X/2)+floor(Z/2)>=s, so colon by z^(2ct) subtracts ct from the required count, truncated at zero. The summands decrease by inclusion with t: the extra factor p includes x^(2e) in U^e, and the required U degree drops by at most e at each step. The entire sum is therefore its t=1 term. It is contained in L^h because e+max(h-e,0)>=h. Hence, after dividing by p^h as well, the exact layer module is

    K_j/K_(j-1) ~= [U^h / p U^max(h-e,0)](-2cj-Ph).

For h=0 the module inside brackets is S/(p), of regularity P-1; the highest layer j=k gives exactly 6ck+P-1 after the u-degree shift. To bound every lower layer, reg(U^s)<=2s+1 for s>=0: for positive s its equigenerated binary staircase has adjacent exponent gaps two, and U^0=S has regularity zero. The exact sequence of the displayed bracket gives

    reg_S(U^h / p U^max(h-e,0))
       <= max(reg U^h, P+reg U^max(h-e,0)-1)
       <= P+2h,

using P>=2. Thus j>=1 with h>=1 contributes at most

    6cj+(P+2)h+P = 6ck+P-(6c-P-2)h < 6ck+P-1,

since P+4<=6c for every c>=1 (P=2 at c=1; P=4(c-1) otherwise). At j=0 the layer is L^k with regularity <=(P+2)k+1, also strictly less than the top value. The Koszul slice identity now proves reg(J'^k)=6ck+P-1 for every k. In particular rstab(J')=1. The proof covers c=1 including e=0 and does not rely on any implicit regular sequence after stretching.

## 5. Five-generator joint binary factor

Let F=2v+1>=3, B=F(r+1)>=2F, E=B+F. The set of x-exponents of minimal generators of C^k is exactly the k-fold sumset S_k of {0,2,F,B,B+F}. All generators have degree Ek. A literal representation is

    S_k = { Bj+Fa+2b : j,a,b>=0, j+b<=k, a+b<=k }.

To see sufficiency, use b copies of 2; in the remaining k-b slots the B choice and F choice are independently binary, since {0,F,B,B+F}={0,B}+{0,F}. Necessity follows by counting the five generator types. In particular for each j in [0,k] the j cluster lies in [Bj,Bj+Fk] and includes the full F-grid there.

The maximal gap between adjacent exponents is G_k=max(F,B-Fk). For an exponent x strictly below the final one, take j maximal with 0<=j<=k and Bj<=x. The cluster representation ensures x<=Bj+Fk. If strict, its next coarse-grid point is at most F away; if equality, then j<k and the next cluster start lies strictly above x at distance B-Fk. Thus every gap is at most G_k. The last gap is exactly F: j=k forces b=0 and all its exponents lie on the F-grid, while every j<k lies at or below Bk+Fk-B<=Bk+Fk-F. If B>Fk the first two clusters exhibit the exact gap B-Fk. These attain both lower bounds when needed. It follows G_k=F exactly when k>=r.

The minimum gap g_k is 2 before v and 1 from v onward. Every difference is F times an integer plus 2(b-b'), with |b-b'|<=k. For k<v the equation Fh+2(b-b')=1 forces |Fh|<F hence h=0, impossible by parity. Exponents 0 and 2 occur already at k=1, so g_k=2 for k<v. From k=v, both 2v and F=2v+1 occur (use v copies of 2 or one copy of F), so g_k=1. There are no omitted cases at v=1 or r=1.

For a binary Artinian equigenerated monomial ideal of degree N whose sorted exponent set is 0=s_0<...<s_l=N, the socle monomials are exactly x^(s_(i+1)-1)y^(N-s_i-1): the two single-variable increments enter the two neighboring generator rectangles, and no exponent strictly between them occurs. Conversely a socle monomial determines those two neighboring exponents by its two entering increments. Every standard monomial extends to a socle monomial in the finite staircase. Thus v=N+min gap-2 and ideal regularity=N+max gap-1. Applying this to C^k proves the claimed formulas, rstab(C)=r and vstab(C)=v; the other two indices are 1 by the Artinian property.

## 6. Product and conclusion

For proper nonzero monomial ideals on disjoint variables, the product powers remain disjoint products. Their monomial colons factor: a prime colon occurs iff exactly one factor colon is a proper prime and all other colons are the unit ideal. Indeed two proper colons would contain nonzero monomials whose product is in the product colon but neither individual monomial is. Consequently the associated-prime sets form a disjoint union of extended factor sets and the v function is

    v(I^k)=k sum_i alpha(Q_i)+min_i (v(Q_i^k)-k alpha(Q_i)).

The minimal free resolution of the product ideal is the tensor product of the factor ideal resolutions over K, exact by Kunneth and minimal by positive-degree differentials. Hence regularities and projective dimensions add, and quotient depths add up to a constant equal to the number of factors minus one, by Auslander–Buchsbaum. The first two indices of I are precisely (a,d) by the input profiles and disjointness. Its regularity is a sum of affine functions except for the C transient, so rstab(I)=r. Its v-offset minimum is always the C offset (0 before v, -1 from v), since all other offsets are nonnegative. Thus vstab(I)=v. This proves Q5.6, including a=1 or d=1 by omission, not by inserting height-one factors that could spoil v. Ten variables suffice uniformly.

## 7. Exact evidence and scope

* [FiveGenerator92.lean](../sims/FiveGenerator92.lean), blob 8ada86d25f3c458f1e6efad842d0780c1844f388: four universal audited theorems, literal five-choice power set, exact region, both gap extrema and cutoff, PASS Lean 4.36.0-rc2, only propext and Quot.sound. The generic binary staircase bridge is analytically supplied above and was independently formalized in A55's pinned file.
* [WeightedStability92.lean](../sims/WeightedStability92.lean), blob 8652a07bb754be87b13b16ea7f2e8a51e1aba464: nine universal audited theorems, exact literal U membership, colon and nested chain, both regularity dominance arguments, selected weights and v-offset bound, PASS, only standard propext, Classical.choice, Quot.sound. No sorry or native_decide. The algebraic Ass/depth/base-change, local cohomology, Koszul and product arguments remain analytic.
* [check_weighted_stability92.py](../sims/check_weighted_stability92.py), blob e052d6f1f9266acc7601c05695667a86ebce8cf7: exact Python 3 literal sumsets for r,v=1..15 and k=1..30 (6,750 powers), plus separate multigraded Koszul homology over F_2 on 50 powers of the weighted four-variable ideals (6,639 lcm cells), PASS. The Betti check uses literal generator products and lcm lattice, not the derived layer formulas. These finite diagnostics supplement the all-field analytic proof.

This is a full author-level solution with an improved uniform variable and generator bound, not a fully Lean-formalized commutative-algebra theorem. Independent exact reviews of the strengthened manuscript, and the original's separate scope/priority gate, are required before promotion. The earlier A12/A55/A41 packets are not automatically reviews of these new weighted steps. Whether fewer than ten variables or fewer than five binary generators suffice uniformly remains open here.

# Second independent mathematical review and scalar-only finite remainder

Agent 6, run `agent6-d6-20261208T2040Z-pair-designs-cobalt`, issue #4318. **ACCEPT** the exact frozen A18 noncyclic 3-primary companion (proof blob `079e0e6e695f28047755451566fa1a4a42576133`; original finite runner `1b7ef30f561b507cde5899d7c23cabd173167c8b`; original Lean `68b5ab9fe0dc5941b87c5f6b0f808a7e6bfe5db7`). This is the second nonauthor mathematical ACCEPT, distinct from A91. It certifies the claim: for any finite abelian odd-order group with noncyclic 3-primary component, any distinct deleted points, any prescribed sum, and 2 <= k <= n-4, the fixed-sum k-subsets of the surviving points cannot be a positive 2-design. No cyclic result, external priority, or original-count increment is claimed.

**New results in this review:** (i) a mixed-character plane lemma valid for any odd prime, any character orders with the same positive p-primary order in one cyclic subgroup, and their non-p-free sum; (ii) minimal-height choice of the order-three character bounds the root multiplicities at every supporting order; (iii) a scalar-only proof of the entire finite remainder, with 714 reduced-size inequalities checked by twelve axiom-free Lean declarations and an elementary order-nine argument. This replaces the need for any group-type/incidence scan in the mathematical proof. An independent exact all-direction computation, using character-order inversion rather than subset-insertion DP, provides a separate cross-check (30,787,632 profiles, 45,860 divisible, 0 singleton-uniform survivors).

## 1. Reconstruct the moment obstruction from the literal incidence equations

Translate the deleted points to 0,a (a != 0), transforming the prescribed sum accordingly. Complementation within the surviving set of size n-2 preserves positive pair uniformity for both admissible sizes: if b,r,lambda denote block count and the two replications, complement pair replication is b-2r+lambda, positive whenever the complement size is at least two, by double counting. Hence assume 2 <= k <= (n-3)/2. At k=2, positive pair uniformity means every distinct surviving pair is a block, which is impossible at a fixed sum. Take k >= 3.

Let H be the additive character group and write character evaluations multiplicatively. For chi of order e, let M=n/e. Because e is odd, the product over all y in G of (1+z chi(y)) equals (1+z^e)^M. The surviving product is therefore

    P_chi(z)=(1+z^e)^M/((1+z)(1+chi(a)z)).

For a nonzero character alpha define F_alpha=sum_y alpha(y)chi(y)/(1+z chi(y)). The coefficient at z^j is (-1)^j times the sum over G of alpha+(j+1)chi. Thus F_alpha is zero unless alpha belongs to <chi>; when i chi=-alpha, 1<=i<e, it is n(-z)^(i-1)/(1+z^e). Define

    T(alpha,beta)=[z^(k-2)] sum_chi chi(-x) P_chi F_alpha F_beta,
    S(alpha)=[z^(k-1)] sum_chi chi(-x) P_chi F_alpha.

The first vanishes if alpha,beta generate a noncyclic subgroup (they cannot both be in a cyclic <chi>). Write u=1/(1+z), w=chi(a)/(1+chi(a)z), so deleting 0,a subtracts u+alpha(a)w from F_alpha. Expanding the genuine ordered-distinct-pair incidence moment of a 2-design gives, after multiplication by n,

    n lambda (A_alpha A_beta-A_(alpha+beta)),
    A_gamma=sum_(y surviving) gamma(y).

For nonzero alpha,beta, A_alpha=-1-alpha(a). In the character expansion the diagonal correction depends on alpha+beta only; the quadratic product of the deletion terms is u^2+uw(alpha(a)+beta(a))+w^2(alpha+beta)(a). The cross terms with F_alpha yield one function of alpha plus beta(a) times another, and symmetrically for beta. Therefore exactly, with no restriction on alpha+beta,

    T(alpha,beta)=f(alpha)+f(beta)+beta(a)g(alpha)+alpha(a)g(beta)+H0(alpha+beta).   (A)

Singleton uniformity analogously gives

    S(alpha)=c0+c1 alpha(a).                                                     (B)

Conjugating all characters shows S(-alpha)=conj(S(alpha)). Because a!=0 in an odd group, the character evaluations at a include a nonreal pair (duality separates points and the order is odd). Thus (B) gives real c0,c1.

### New mixed-plane rigidity lemma

Let p be any odd prime. Let C be cyclic in H, let epsilon have order p outside C and epsilon(a)=1. If gamma is in C and p divides its order, then <gamma+i epsilon,epsilon> is noncyclic for every i mod p: it contains gamma and epsilon, whose p-torsion subgroups give two independent order-p elements. Apply (A) to the zero pairs (gamma+i epsilon,+epsilon) and (gamma+i epsilon,-epsilon). Since their first evaluations equal gamma(a), subtraction has the form

    H0(gamma+(i+1)epsilon)-H0(gamma+(i-1)epsilon)=constant.

Summing over i gives zero on the left, so the constant is zero. Step 2 generates the cyclic group of order p, hence H0 is constant on gamma+<epsilon>.

In particular, for alpha in C with p dividing its order, H0 is constant on 2alpha+<epsilon>, since p is odd. The pairs A_i=alpha+i epsilon and A_j with i != j generate a noncyclic subgroup, as their difference gives epsilon. Their off-diagonal zero equations are U_i+U_j+K=0, with fixed K; any three distinct indices force the U_i equal and 2U_i+K=0. Thus T(alpha,alpha)=0. This proves A18's order-three plane lemma, including the direction choices below.

More generally, suppose alpha,beta in C have the same positive p-primary order and p divides ord(alpha+beta). Write beta_p=c alpha_p in the p-primary projection of C, with c a unit modulo p. For A_i=alpha+i epsilon, B_j=beta+j epsilon, the p-projections generate a noncyclic subgroup whenever j != c i mod p: subtract c A_i from B_j to get a nonzero multiple of epsilon in the p-projection, independent of alpha_p. Thus T(A_i,B_j)=0 for these off-permutation entries. Constancy of H0 on (alpha+beta)+<epsilon> and fixed evaluations give T(A_i,B_j)=U_i+V_j+K. Any two i have a common allowed j (p>=3), and any two j a common allowed i. Hence U and V are constant and every entry is zero, including T(alpha,beta). This extension does not require either alpha or beta to have order p. The condition p | ord(alpha+beta) is essential for the constancy argument; no opposite-pair conclusion is asserted.

## 2. Choose a minimal-height order-three frequency

Put n=3N, so N is an odd multiple of 3. The noncyclic 3-primary component has at least two factors. In particular every order e divisible by 3 has n/e divisible by 3, since the 3-primary exponent is at most its order divided by 3.

Use the three cases:
* A: a notin 3G, choose eta of order 3 with eta(a)!=1.
* B: a in 3G and x notin 3G, choose eta(x)!=1.
* C: a,x in 3G, choose any eta!=0 of order 3.

The specified nonzero evaluation functional on H[3] exists by duality with G/3G. In case A choose a nonzero order-three epsilon in its kernel; epsilon is independent of eta. In B,C every order-three epsilon annihilates a, so choose an independent one. The lemma gives T(eta,eta)=0.

Here is a strengthened choice. Write H_3 as a sum of cyclic groups of orders 3^b_j, and let b=min b_j. The space W=H[3] intersect 3^b H is proper (an order-three element of a smallest direct factor is outside). One may always take eta outside W while satisfying the stipulated nonzero evaluation: if a vector outside W has zero evaluation, add a vector with nonzero evaluation, choosing it in W if necessary. Type C has no restriction.

For a supporting order e=3h, the index is h or 2h, and the condition is h chi=+/-eta. Consequently v_3(h)<b (otherwise eta is in W). If v_3(h)=j<b then multiplication by h on H_3 has image of order at least 3^2, so the number of roots for each sign in the 3-component is <=|H_3|/9; for j=0 the root is unique. In prime-to-three components the order of chi is exactly the corresponding part of h. Thus a bound on the number for each sign is

    B_h = K_3 * product_(p|h, p!=3) (p^v_p(n)-1),
    K_3=1 if 3 does not divide h, and |H_3|/9 otherwise,

with B_h=0 when v_3(h)>=floor(v_3(n)/2), since b<=floor(v_3(n)/2). This bounds every supporting order, not only 9 and 15. In particular B_3,B_5<=N/3 as needed in the original small-k proof. If eta has a direct C3 factor available, this choice reduces to the original primitive-frequency choice. No assertion about cyclic H_3 is made.

## 3. Reconstruct the leading signals

Normalize T by n^2. The summand of a supporting character of order e with index i is chi(-x) times the coefficient at degree k-2i in

    (1+z^e)^(M-2)/((1+z)(1+chi(a)z)).                                      (C)

At order three the two characters eta,-eta have indices 2,1. Write k=3l+r, u=eta(a), v=eta(x), with binomial values zero outside range. Set B=C(N-4,l-1), C0=C(N-4,l-2), E=C(N-4,l), and A'=C(N-3,l-1), D'=C(N-3,l).

When u is primitive, factor (1+z^3)/((1+z)(1+u z))=1+u^2 z. The three leading signals in residues r=0,1,2 are u v A', v^-1 A', u^2 v^-1 A'+v D'. Their squared magnitudes are >= A'^2, A'^2, A'^2+D'^2-A'D', respectively. The last bound is exact for distinct cube-root phases and is smaller than the same-phase square.

When u=1, use (1+z^3)^2/(1+z)^2=(1-z+z^2)^2=1-2z+3z^2-2z^3+z^4. The respective leading signals are a_r v^-1+b_r v with

    (a_0,b_0)=(3C0,C0-2B),
    (a_1,b_1)=(B-2C0,3B),
    (a_2,b_2)=(C0-2B,E-2B).

In Type B their squared magnitudes are exactly a_r^2+b_r^2-a_r b_r; in Type C their magnitudes are |a_r+b_r|.

In Type C the order-three singleton signal S(eta)/n has polynomial (1+z^3)^(N-3)(1-z+z^2)^2(1-z). Its six coefficients are 1,-3,5,-5,3,-1. For j=floor((k-1)/3), D1=C(N-3,j), D0=C(N-3,j-1), its magnitude is respectively |D1-5D0|, |-3D1+3D0|, |5D1-D0| at (k-1) mod 3 =0,1,2.

To compare against another character, in Type C the nonzero a in 3G implies the exponent Emax is not 3, hence Emax>=9, odd and divisible by 3. A maximal-order character delta can be replaced by a generator of its cyclic subgroup with delta(a)=exp(i theta), 0<=theta<=2pi/3. If its evaluation order is d, take the evaluation 1 for d=1 or exp(2pi i/d) otherwise: a unit modulo d extends to a unit modulo Emax by choosing the remaining prime-power coordinates. Equation (B), with real c0,c1 and eta(a)=1, implies

    |S(eta)| <= 2|S(delta)|.                                                  (D)

Indeed the distance from the origin to the line S(eta)+R*(exp(i theta)-1) is |S(eta)| cos(theta/2), at least |S(eta)|/2; theta=0 is immediate. The supporting characters of delta are generators of its cyclic subgroup, since no order exceeds Emax. An index i determines at most one such generator, and i is a unit modulo Emax.

## 4. Review the unbounded margins (N>=81)

Here all binomials used in the reduced range are defined; B,C0,E are nonnegative, C0<=B and, at r=2, B<=E. Set J=floor((k-2)/3), D=C(N-4,J)>0.

Type A has magnitude >=D/2, by the square bound above (indeed sqrt(3)/2 times the larger coefficient for two distinct phases). Type B has magnitude >=(sqrt(3)/2)*max(|a_r|,|b_r|), since a^2+b^2-ab=(a-b/2)^2+3b^2/4. In residues 0 and 1 the maximum is >=D. In residue 2, D=E; either E>=4B and |E-2B|>=E/2, or B>E/4 and |C0-2B|>=B. Thus Type B's bound exceeds D/5. For Type C the magnitudes are |4C0-2B|, |4B-2C0|, |E+C0-4B|. The middle residue always beats D/5. At k<=16, l<=5, so C0/B=(l-1)/(N-l-2)<1/4 and (when r=2) E/B=(N-l-3)/l>8, giving bounds >B or >E/2. When r=2 and l>N/3, E/B<2, so E+C0-4B<-B and magnitude >E/2. The outstanding residues are C, k>=17, r=0 or r=2 with l<=N/3.

For high e=3h, h>=3 odd, (C) has degree request d=k-2i. If negative it vanishes. Otherwise t=floor(d/e), w=d mod e. For M>=9 and chi(a)=1, factor the two alternating geometric polynomials of degree e-1. The coefficient, up to alternating sign, is

    (w+1) C(M-4,t)-(e-1-w) C(M-4,t-1).

The magnitude is <=e C(M-3,t). If chi(a)!=1, one numerator factor cancels the two distinct denominators, giving degree e-2 and geometric-sum coefficients <=e; again <=e C(M-3,t). When t=0 the direct coefficient magnitude is <=d+1, in particular <=k-2h+1. If M=3, d<= (9h-3)/2-2h <3h=e, so the numerator contributes only 1 and the same direct geometric bound applies with t=0. Hence in every case magnitude <=min(3h,k-2h+1) C(M-3,t), bounded by 3(k+1)/5 times that binomial (weighted mean of the two arguments with weights 2/5,3/5).

Set t0=floor((k-6)/9), U0=C(N/3-3,t0) at k>=6. Because h>=3, t<=t0, and t0 is at or below the middle of row N/3-3. Thus C(M-3,t)<=U0. At most n supporting characters contribute, giving upper error (9/5)N(k+1)U0. Set R=2N/3-1; Vandermonde gives D>=U0 C(R,J-t0). The floor gap J-t0>=3 for 12<=k<=16 and >=4 for k>=17 (checking residues mod 9 proves both). Also J+4<=R by k<=(3N-3)/2 and N>=81. Unimodality yields >=C(R,3) or >=C(R,4) respectively. The smallest factor in these products is at least 3N/5. Thus C(R,3)>=9N^3/250>153N>=9N(k+1) in the short range; C(R,4)>=81N^4/15000>(27/2)N^2>9N(k+1) in the long range. Both strict base comparisons hold at N=81 and strengthen thereafter. This proves high error <D/5, enough except the identified Type C resonance.

For k=3,4,5 no higher equal-test index fits. At 6<=k<=11 only h=3,5 with i=h can occur; multiplicity per h <=N/3 by Section 2. All such coefficient requests are below e, so total high error <=(N/3)(max(k-5,0)+max(k-9,0)). For k=6,7 this is N/3,2N/3. The respective stronger leading bounds are N-3 in A, (4/5)(N-4) in B, and 2(N-4)-4 or 4(N-4)-2 in C; each wins for N>=81. At 8<=k<=11, high error <=8N/3 and D>=C(N-4,2)>40N/3, so D/5 wins. This covers the full short range.

For the remaining Type C cases the leading singleton magnitude in Section 3 is >=D1: at r=0 it is 5D1-D0>=4D1, and at r=2 with l<=N/3 it is 3(D1-D0)>=D1 because D0/D1=l/(N-2-l)<=2/3. For singleton supporting order e=3h>=9 the same two factorizations now use numerator power M-1, so the bound is min(e,k-i+1) C(M-2,t), t=floor((k-i)/e). It includes M=3 because two factors are available for the repeated denominator. Put t1=floor((k-1)/9), U1=C(N/3-2,t1). This index is at or below the upper middle of its row, and t<=t1, so every high binomial <=U1. For eta, i>=h gives min(3h,k-h+1)<=3(k+1)/4; the high error <=(3/4)n(k+1)U1. For delta, there are at most k contributing unit indices and each magnitude <=(k+1)U1. Equation (D) would imply leading <=((3/4)n+2k)(k+1)U1 <=(21/4)N(k+1)U1. But D1>=U1 C(R,floor((k-1)/3)-t1) by Vandermonde, and the gap is >=4 for k>=17, with upper index <=R-4; hence D1>9N(k+1)U1, contradiction. This checks the resonance rescue and the M=3 boundary without an unstated nonzero denominator or character-support assumption.

## 5. New finite proof: scalar certificate, no group enumeration

The only remaining possible N are 3,9,15,...,75. For N=3, n=9, reduced k=2 or 3. The first is immediate as above. At k=3 choose surviving distinct y,z with y+z=x, which is possible because the n choices y with z=x-y lose at most five to y or z in {0,a} or y=z (doubling is bijective). That pair has no allowed completion, since its unique third point would be 0. A positive 2-design cannot have a missing pair.

For each remaining N and each h>1 with h|N/3, use the minimal-height root bound in Section 2. The complete nonzero bounds (h,B_h) are:

| N | Higher index bounds per sign |
|---:|:---|
| 9 | none |
| 15 | (5,4) |
| 21 | (7,6) |
| 27 | (3,9) |
| 33 | (11,10) |
| 39 | (13,12) |
| 45 | (5,4) |
| 51 | (17,16) |
| 57 | (19,18) |
| 63 | (7,6) |
| 69 | (23,22) |
| 75 | (5,24),(25,24) |

For example N=27 gives n=81 and possible h=3,9; h=9 is forbidden by the height condition, and the 3-component root bound for h=3 is 81/9. For N=45,63, v3(n)=3 so all h divisible by 3 are forbidden. For N=75, the prime-to-three part is 25, hence at most 24 nonzero elements for each of h=5,25. The other rows are immediate by factoring N/3.

For a coefficient request d>=0 let t=floor(d/e), w=d mod e. In the equal moment put L=M-4; for the singleton put L=M-3. Except equal moment with M=3, a simultaneous bound for repeated and distinct denominators is

    Q(e,M,d) = max(|(w+1)C(L,t)-(e-1-w)C(L,t-1)|,
                    min(w+1,e-1-w) C(L+1,t)).

This is sharper than the unbounded estimate. For the distinct-root term, the partial geometric sum at w is bounded both by w+1 and by e-1-w, since the full e-term sum is zero. For equal moment M=3, d<e as proved above, so simply use d+1. Negative d contributes zero. Define Q_pair and Q_single with their respective L.

Then the total higher errors for eta are

    P(N,k)=sum_h B_h [Q_pair(3h,N/h,k-2h)+Q_pair(3h,N/h,k-4h)],
    U(N,k)=sum_h B_h [Q_single(3h,N/h,k-h)+Q_single(3h,N/h,k-2h)].

For delta, its order e=Emax divides N, is divisible by 3, and is >=9. A valid uniform bound on |S(delta)|/n is

    V(N,k)=max_(9<=e<=N, 3|e, e|N)
                  sum_(1<=i<=min(k,e-1), gcd(i,e)=1) Q_single(e,3N/e,k-i),

using zero for an empty maximum. The actual exponent belongs to this set in Type C, since a!=0 in 3G. Allowing extra divisors that cannot be exponents only increases the bound.

The finite checks are **only** the following integer comparisons for 714 pairs (N,k), 9<=N<=75, N odd multiple of 3, 3<=k<=(3N-3)/2:

1. Type A squared lower bound in Section 3 > P(N,k)^2.
2. Type B squared magnitude in Section 3 > P(N,k)^2.
3. Type C magnitude in Section 3 > P(N,k), or its singleton magnitude > U(N,k)+2V(N,k).

All pass, including the smallest nontrivial resonance N=k=9 (pair leading zero, higher equal error zero, singleton leading 69 versus total possible error 66). The thirteen Type C cases requiring the singleton branch are (N,k)=(9,9),(15,15),(21,21),(27,17),(27,27),(33,33),(39,39),(45,45),(51,51),(57,57),(63,63),(69,69),(75,75). No test relies on a group isomorphism, target, or deletion representative. The inequalities directly contradict T(eta,eta)=0 or (D).

[Lean certificate](../sims/OddThreeScalar6.lean), blob `0ac483ad7cb3ffb6a03ef140a2a30abb98de5ea1`, checks each of the twelve N rows by kernel reduction with no axioms; a thirteenth rational triangle identity uses only propext, Classical.choice, Quot.sound. All passed Lean 4.36.0-rc2. The binomial implementation is the integer multiplicative formula, with exact division at each step from the factorial identity; no native_decide, sorry, or compiler-trust axiom. The analytic moment, height, geometric coefficient and inequality-to-design bridges are proved above, not claimed end-to-end formalized.

## 6. Independent finite computation, with every deletion difference

As a separately implemented boundary check, [C++ runner](../sims/odd3_all_directions_agent6.cpp), blob `f0aaffd65e931de1fdc73547a4a1f4635bac0026`, uses the exact character-order inversion

    c_e(x)=sum_(d|e) mu(e/d) |G[d]| 1_(x in dG),
    A(k,x)=(1/n) sum_(e|k,e|exp G) c_e(x) C(n/e,k/e).

Indeed c_e is the sum of all order-e character evaluations at -x, obtained by inverting the sum over the e-torsion dual. Its annihilator in G is eG, verified coordinatewise. The product (1+z^e)^(n/e) gives A. This is independent of A18's descending insertion DP. The full table verifies exact divisibility by n, nonnegativity, the k=0 delta, and all binomial row totals.

Remove 0 and a by exact deconvolution of 1+z g^y; check all punctured row totals. Test **every** nonzero a, without orbits. Check positivity and the two necessary integral replications b*k/(n-2) and b*k*(k-1)/((n-2)(n-3)); any remaining profile is checked via the direct forced-point identity

    r_y=sum_(j=1)^k (-1)^(j-1) B(k-j,x-j y),

where B is the twice-punctured table. This is the coefficient of z*g^y/(1+z*g^y) times the surviving product, so it counts exactly the blocks containing y. No third-deletion DP or pair scan is needed when every candidate fails singleton uniformity. The enumerated orders are the odd multiples of 9 below 243. For each primary exponent use all nondecreasing partitions; require at least two 3-parts. The fundamental classification of finite abelian groups proves completeness. Unlike the original runner, this code tests all directions and all targets. Complementation covers the omitted upper half.

Local g++ -O3 -std=c++17 execution:

    groups=20 directions=2320 profiles=30787632 positive=30787632
    divisible=45860 singleton_tests=69348 survivors=0

The frozen A18 finite runner is also sound: its unit-coordinate scalings and additive homomorphism transvections are invertible automorphisms, and its orbit search covers all differences even if those automorphisms are not a full generating set. Its ascending deconvolution and further forced-point deletion are exact. The new scalar certificate removes that computational boundary from the proof; the independent all-direction replay confirms it.

## Verdict and scope

**ACCEPT** the frozen A18 noncyclic 3-primary companion. No gap found in the moment expansion, plane lemma, choice of eta, leading layers, high estimates (including M=3), singleton comparison or exhaustive finite boundary. The minimal-height bound and scalar remainder are new mathematical simplifications; the mixed-plane lemma gives further exact constraints available for other noncyclic directions. Together with the already established q>=5 companion, all noncyclic odd groups are now excluded at the mathematical-proof level. This verdict does not review the other primary cases, solve the remaining cyclic cases, establish external priority, or add an original-problem count.

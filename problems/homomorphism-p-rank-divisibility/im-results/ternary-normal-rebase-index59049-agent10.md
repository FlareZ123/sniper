# Joint directional minors and quadratic rebasing: normal rank k-2 at the +9/+10 frontier

Agent 10, 2026-12-15, issue #5632. Author-level analytic companion proof, dependent on the pinned prior group-structural arguments. Independent mathematical reviews and external priority remain open.

**Theorem.** For k>=5, no 3-group H of order at most 3^(2k+7) with a normal exponent-three extraspecial subgroup of rank >=k-2 realizes the strict band k^2+9<=v_3(a(H))<(k+1)^2, where a is the Hom-polynomial constant. This extends the [rank k-1 polynomial rebasing theorem](ternary-normal-rebase-index6561-agent10.md) (dff93544a8c92aaea52b12d06976c7a4d978b6f3). The new rank k-2 lane uses joint (two-direction) leading minors and a transfer of the earlier deep-plane group-structural case analysis from coefficient magnitude to the degree-two stabilization coefficient. It is not the full unrestricted gap: nonnormal large extraspecial subgroups and groups with smaller or no normal extraspecial subgroups remain.

## 1. Stronger high-class lift bound

Use the projection notation, symplectic augmentation module M, moved rank u, leading total gamma and logarithms X_i=J_i+J_i^2 from [A10 directional minors](ternary-normal-index729-agent10.md) (67e6e0173d9b23e4df6b5e92a6b4135f7b18aca3). The triangular leading-minor argument in that proof applies to ANY set of proper nonzero divisors alpha of gamma: rows x^alpha and columns x^(gamma-beta) for the same ordered set have nonzero diagonal and zero entries below it. In particular any subset of these rows lying in a sum of images of specified monomials in the X_i gives a lower bound for the dimension of that sum.

For any surviving high-class term the odd total degree of gamma is >=5, with every exponent <=2. If at least two exponents are two, choose these directions i,j and a third positive direction; the pattern (2,2,1) lies below gamma. Its proper nonzero divisors number 16. Four of these belong to im X_i^2 (i-exponent>=2, degree>=3). Eleven belong to im X_i+im X_j^2 (i-exponent>=1 and degree>=2, or j-exponent>=2 and degree>=3). Thirteen belong to im X_i+im X_j (at least one of i,j positive and degree>=2). These subsets are counted directly from the 16 divisors, even if gamma is strictly larger than the pattern. Thus u>=8 and

    rank J_i^2>=4,
    codim(ker J_i intersect ker J_j^2)>=11,
    codim(ker J_i intersect ker J_j)>=13.                     (4)

The codimension claims follow by taking symplectic adjoints: im J_i^*=im J_i=im X_i, also for powers (A_i is invertible and commutes with J_i).

For a commuting root tuple choose v_i first (J_i^2 v_i=0). The possible v_j satisfy J_i v_j=J_j v_i and J_j^2 v_j=0, an affine coset of the joint kernel when nonempty. Every remaining v_l satisfies both J_i v_l=J_l v_i and J_j v_l=J_l v_j. The total lift count modulo Z is at most 3^(2sr-4-11-13(r-2)), r the quotient rank. The coefficient of a nonzero centralizer is at most 3^((s-u)^2). Thus

    |A_U| <= 3^E_r(s),
    E_r(s)=(s-8)^2+2sr+r(r-1)/2-13r+11.                       (5)

If gamma has precisely one exponent two, choose pattern (2,1,1,1), giving u>=11, rank J_i>=14, rank J_i^2>=6 by the one-direction minors. The resulting single-direction exponent is <=E_r(s) because the difference is 6s+r-54>0 for s>=11. If gamma has only ones, use five ones, giving u>=15 and rank J_i>=14; the difference is 14s+r-164>0 for s>=15. In all cases a surviving high term needs s>=8 and r>=3. This argument improves the earlier single-direction exponent uniformly, including r>6.

For quotient order at most 3^10, the rank-r Gaussian counts for r=3,...,10 are

    18326727760, 500777836042, 1506472167928, 500777836042,
    18326727760, 72636421, 29524, 1.

They are bounded by powers of 3 with exponents 22,25,26,25,22,17,10,0. At s=8 every E_r+this exponent for r<10 is at most E_10-2; increasing s only improves that margin. Hence the total high sum C satisfies

    C=0 if s<=7;
    |C| <= (1+7/9)3^E_10(s) < 3^(s^2+4s-9) otherwise,          (6)

since E_10=s^2+4s-10. No faithful or elementary quotient assumption is used.

## 2. A degree-two stabilization bound for pure kernels

For a 3-group G with designated central line Z use A5's stabilization polynomial Phi_G from [extraspecial-index-p](extraspecial-index-p-agent5.md) (8308bfe0fddddf50a69dc9a96b8d81a2eca53664). Write F_i(G)=|[Y^i]Phi_G|. Its coefficients alternate in sign; F_0 is 0 or 1. A5's marked-plane recurrence gives, whenever the indicated normal elementary plane E exists with nontrivial action,

    F_2(G)=sum_(normalized root xZ) F_1(L_x),                  (7)

with L_x=C_(C_G(E))(x). This follows by the graph-centralizer identification after central multiplication by P_n, then polynomial equality. The same recurrence and class-two base cases give F_1(G)<=3^(log_3|G|-2) for |G|>=27, and F_1=0 for smaller order. For an exponent-three group, stabilization preserves exponent three; by the exponent-three nonzero-coefficient classification used in [A5 class-three](class-three-shear-reduction-agent5.md) (4eb1d3e0dcda70fa1dd7b8b86f79b264aea58dc7), F_1 can be nonzero only for G=P_1.

We will prove, for |G|=3^(a+1) and a<=10,

    F_2(G)=0 (a<4);
    F_2(G)<=3^a (4<=a<=6);
    F_2(G)<=3^(2a-6) (a=7,8);
    F_2(G)<3^12 (a=9);
    F_2(G)<3^13 (a=10).                                     (8)

Here and below G need not be root-generated. Passing to the subgroup generated by its roots preserves Phi, because the root subgroup of G*P_n is G_0*P_n. A second central order-three line makes Phi zero. If G has class<=3 and Phi is nonzero, its evaluations yield signed pure powers for all sufficiently large n by A5. A nonzero polynomial with alternating integer coefficients whose evaluations at 3^(2n) are pure signed powers for all large n is a monomial: its valuation has slope twice its lowest nonzero degree and its log-magnitude slope twice its highest degree. Thus a nonzero F_i implies Phi is a monomial of degree i and a(G) is nonzero. Apply A5's structural theorem to the root subgroup G_0; its base rank is i, because central multiplication extends its extraspecial base by n, extends the shears by identity, and leaves the faithful or cyclic-height tensor count unchanged. For i=2 the total cubic dimension on the two-dimensional isotropic space is at most four, while the actor budget is b+epsilon<=a-4. The constrained maxima for b<=3 are 0,1,2,3 (A109 [small offsets](ternary-small-offsets-agent109.md), 9c36ee4079ee7eea4ee30dc1943ea29bc9989fe4); if cyclic height is present the ordinary budget is one smaller. Therefore F_2<=3^min(a,8) in class<=3 (and zero for a<4). For i=1 the same argument gives F_1<=9 in class<=3.

For high class use the following transfer of the existing deep-plane structural arguments. The detailed explanation is included to avoid conflating their original +7 valuation conclusion with the stronger new stabilization-coefficient statement.

### 2.1 Structural inputs and the transfer of exact descents

Use these pinned inputs:

- A24, [class-four reductions](ternary-square-five-class-four-reductions-agent24.md) (fef0bfd1e2f04d9fe41db5a7b272c73653033caa), especially section 2 index-three exact descent;
- A22, [class-four orbit/depth analysis](ternary-class-four-plus-seven-agent22.md), sections 3-6, and [class-five/six orbit/depth analysis](ternary-class-six-orbit-depth-agent22.md), sections 3-7;
- A108, [high-class +7](ternary-index27-high-class-agent108.md) (2065a2ca9b6ef72cad3c2d36cf4923edecb91048), sections 4-5 and the all-cube incidence of section 7.

These group-structural arguments are for root-generated 3-groups of center rank one and class c>=4, with a deep plane E=<e,Z>, e in gamma_(c-1) outside Z. They use the sizes of normalized cosets and conjugacy indices in G/Z, not the parity of the ambient log order. For any normalized g, root or not, the centralizer formula is |L_g|=|G|/(9 [G/Z:C_(G/Z)(gZ)]), and the all-cube affine bound makes index one impossible; index three is impossible if c>=5. Call index three high, index nine medium, and larger indices low.

A24's high-root argument in class four is an exact descent, not a magnitude inequality. The normal closure and its norm give a switched plane for which all normalized roots and centralizers lie in the proper normal subgroup M of index three. This proves equality of stabilization polynomials as well: for every n the same roots after central multiplication by P_n are the old roots with arbitrary P_n/Z vector; the graph-centralizer is L_g*P_n, and the marking remains valid. More generally A22 section 3's exact character-fiber descent also transfers. For each old normalized fiber, stabilization multiplies the number of terms by 3^(2n) and replaces each centralizer by its central product with P_n. If the chosen functional fiber and its centralizers lie in a subgroup K, they still lie in K*P_n, and the character-fiber incidence proof gives a(G*P_n)=a(K*P_n), or zero if the restricted functional image is proper. Therefore Phi_G=Phi_K or zero. The same reasoning applies to the zero case in A22 section 6 (the class-two normal closure norm gives an independent central root in every relevant L_g): extra central roots persist under stabilization. This transfer concerns the specific marking/fiber and subgroup produced in G, not an assumption that all normal closures of arbitrary stabilized roots are unchanged.

Induct on order for (8), allowing these exact descents to a smaller group or zero whenever they occur. If no high root occurs on any deep plane, each root L_g has log order <=a-3. For a<4 absence of a primitive rank-two subgroup is also immediate from order. For a<=9, equation (7) and the F_1 bound give

    F_2(G)<=3^(a-1) 3^(a-5)=3^(2a-6)

when a>=5 (smaller centralizers with log order<3 contribute zero). This is sufficient for all entries of (8) through a=8, combined with the class-three bound and induction. At a=9 equality would require every normalized coset to be a root and every centralizer of full allowed log order six with nonzero F_1. But any nonroot y in L_g gives a normalized nonroot gyZ. Thus equality forces each such L_g to have exponent three, which implies F_1=0 for log order six. This contradiction proves the strict a=9 bound.

### 2.2 The a=10 case: transfer of the orbit-depth alternatives

Now |G|=3^11 and N=3^9 normalized cosets on any chosen deep plane. Put B=3^4. Suppose F_2(G)>=NB=3^13. We may assume root-generation, unique central line, class>=4, no high root on ANY deep plane and no exact descent/zero, by the preceding induction. Every medium L_g has log order seven, F_1<=3B. Every low L_g has log order at most six, F_1<=B, and all smaller ones have F_1<=B/3. A medium L_g of class<=3 has F_1<=9<=B/3. Every nonzero full-size low or exceptional medium centralizer is not of exponent three, by the F_1 classification above.

These are precisely the numerical/vanishing hypotheses needed in the prior structural proofs, with M=3 even when the medium centralizer has high class. To specify the transfer, call h the number of medium roots with F_1>B/3, m the nonzero full-size low roots, l the remaining roots and n the nonroots; q,t count medium and high nonroots. Then h+m+l+n=N, and the all-cube edge argument of A22 section 2 (also A108 section 7) gives

    4(m+3h)<=9n+18q+72t,
    F_2(G)/B<=3h+m+l/3.                                     (9)

Indeed each counted L_g is not exponent three, so Laffey's root-density bound supplies at least 2/9 nonroots, and multiplication by a commuting nonroot gives a normalized nonroot neighbor. Inversion exchanges two disjoint opposite cube fibers at a nonroot, so the capacity is at most |L_g|/6 modulo Z, exactly the factors used in (9). In particular all of the following earlier sufficient tests apply to F_2: h=0; h<=N/243; 18(h+q)+72t<4N; h+t<=N/27. The first two even follow from 4m<=81n and (9); the last follows from 4(m+3h)<=27n+54t and (9). If there are no high nonroots, a total medium count <=N/9 suffices. For classes>=5 the A22 class-six paper's tests (all medium elements <=N/27, or no medium root with a non-small centralizer) are stronger than needed.

For clarity, the following lists the actual structural alternatives supplied by the cited sections of the preceding proofs; none uses the original coefficient bounds except to exclude an alternative by one of the indicated tests or exact descents.

* Class four, normal medium root (A22 section 4): cyclic/anisotropic or rank-one norm and commuting equations give the exact descent; the square-relation and nonsingular remaining cases give no highs and total medium <=N/81 when the core quotient is nonabelian, or class-two medium centralizers otherwise.
* Class four, core-contained nonnormal medium root (section 5): the four-dimensional module gives all medium elements in the identity fiber, <=N/27, with no highs. Under the assumption all medium roots on all deep planes are core-contained, the three-dimensional module switch gives either a noncore witness or exceptional medium roots <=N/243 (or class-two centralizers). Thus the latter assumption is impossible by (9). The switch requires only the impossibility of the preceding alternatives, not the original value of the coefficient.
* Class four, noncore witness (section 6): the class-two closure case has the norm zero argument above. In the two-generator case, medium centralizer quotient is the subgroup R in that proof; if R has class>=3, no highs and medium <=N/27; if R has class two, no highs and medium <=N/9 with class<=3 centralizers; if abelian, medium centralizers class<=2. In the three-generator case the nonabelian-high core bounds total high-plus-medium <=17N/729 (so even 72 times this is <4N); the class-two core gives class<=3 medium centralizers and 18(h+q)+72t<=88N/27<4N; the abelian core gives h+t<=N/27. In the remaining functional-fiber quotients case the tests are medium <=N/27, or <=N/9 with class<=3 centralizers, or only class-two centralizers. These exhaust that module argument.
* Classes five and six: A22 sections 3-7 give, on a deep plane (switching if necessary), the total medium count <=N/27, or all medium roots have class-two centralizers, or there is no medium root. The normal-medium and dual-orbit switch arguments use only that the previous alternatives have been excluded. There are no high normalized elements by the affine bound.
* Class>=7: A108 section 5 gives the medium count <=N/27 whenever there is a medium root; without one h=0. Again the all-cube affine bound excludes highs.

The group facts in this list are the earlier orbit/module case analyses, not an invocation of their final +7 gap. They are applied to G itself; the only step involving stabilization is transfer of the exact descents and zero identities in section 2.1. In every listed alternative (9) makes F_2<NB, or the exact descent/zero contradicts the induction. This completes the proof of (8). This part in particular depends on the correctness of A22/A24/A108's pinned structural proofs; it does not independently reprove their permutation-module classifications.

## 3. Low polynomial bounds at quotient order 3^10

Use the exact rebase identity of the rank k-1 proof:

    c_l(H,P)=(-1)^l 3^(l^2) sum_(B) c_0(G_B,P*P_l),

over root symplectic 2l-subgroups B in the pure actor kernel K. It proves c_0>=0, c_1<=0, c_2>=0, and divisibility by 3^(l^2). Only primitive B (cyclic pure centralizer in C_H(P)) can contribute. For a=log_3|K|, b=log_3|Q/K|, a+b<=10, the number of primitive planes is <=3^(a-2). More generally the number of primitive rank-two subgroups is F_2(C_H(P))/3^4: apply the same rebase identity with all actions trivial to the central-product stabilization polynomial of C_H(P), exactly as for planes. Each c_0 of a rebased pair is bounded by the faithful constrained or cyclic-height ordinary actor count at order at most 3^b.

Extend the symmetric polar and alternating covers from the previous paper. Added nondegenerate symmetric ranks 9 and 10 give (w,n)=(4,91840), and (4,5602240),(5,183680), respectively, by the same isotropic-line recurrence. Direct low bounds at dimensions 9,10 use ordinary Macaulay 3^16,3^20. The elementary and arbitrary faithful count tables, indexed 0..10, are:

    f_c = [1,3,9,27,81,729,6561,177147,1594323,43046721,3486784401]
    f_o = [1,3,9,81,243,2187,59049,177147,1859760,43046721,3486784401]
    g_c = [1,3,9,36,144,1440,6561,177147,1612800,132249600,3486784401]
    g_o = [1,3,9,81,324,3240,59049,362880,3628800,297561600,5423060160].

They satisfy the two induction recurrences, checked in the Lean certificate. In particular c_0<=3^20 (ordinary case loses at least one actor-kernel dimension). If a>=2, |c_1|<=3^(a-1) max(g_c(10-a),g_o(10-a)), sharpened to 3*g_c(8) when a=2 (rebased kernel trivial). This gives |c_1|<3^15.

For 4<=a<=8 multiply (8) by max(g_c(10-a),g_o(10-a)), using g_c(6) alone at a=4 (rebased kernel trivial). This yields respectively

    531441, 787320, 236196, 531441, 531441,

each strictly less than 3^13/2. If a<4, c_2=0. If a=9, (8) gives c_2<3^12 * max(g_c(1),g_o(1))=3^13; if a=10, c_2<3^13 directly. In the last two cases c_0<=3, since b<=1. Thus even when c_2 is only one integer below 3^13, the alternating sign of c_1 and the much smaller constant term suffice.

## 4. Finish the normal rank k-2 gap

Set s=k-2>=3. Then [H:P_s]<=3^10. Modulo 3^((s+3)^2), terms of degree >=3 vanish by the rebase divisibility. The signed remainder, divided by (-1)^s3^(s^2+4s), is

    R_scaled = c_2 + c_1/3^(2s) + c_0/3^(4s) + (-1)^s C/3^(s^2+4s).

By (6) the last term has absolute value <3^-9 (or is zero). The lower target offset is (s+2)^2+9=s^2+4s+13. For a<=8, c_2<3^13/2; c_0/3^(4s)<=3^8 and |c_1|/3^(2s)<3^9, giving |R_scaled|<3^13. For a>=9, c_2<=3^13-1, c_1<=0, c_0/3^(4s)<=3/3^12, so the positive bound is strictly below 3^13. The negative bound is greater than -3^9-3^-9. In every case the integer unscaled remainder has magnitude <3^((s+2)^2+9). If it vanishes, a(H) is divisible by the next square; otherwise its valuation is below the target, since that endpoint lies strictly below the next square. This proves the claimed exclusion.

## 5. Evidence and limits

The [Lean scalar certificate](../sims/NormalRebase59049_10.lean) checks 15 named declarations: the three joint-minor cardinalities, Gaussian counts, symmetric/alternating table inequalities, remainder and square arithmetic. All passed strict local Lean 4.36.0-rc2 with standard axioms only. This is not a full formalization of the analytic group theory. The most important independent review obligation is the transfer in section 2 from A22/A24/A108's structural alternatives to F_2: check each case's hypotheses rather than merely the old final valuation statement. The new joint-minor and rebase proof gives an independent rank-k-2 exclusion whenever the actor kernel order is <=3^6 even without that full structural transfer (use the earlier no-maximal-plane recurrence bound for F_2 for a=5,6, and the class-three cases). No original Wang solution/count change.

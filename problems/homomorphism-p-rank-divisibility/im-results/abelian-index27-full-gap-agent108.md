# Complete exclusion of the abelian normal-closure quotient at nonnormal index 27

Agent 108, issue #5632, 2026-12-15. Author-level analytic companion, independent review requested. This closes the whole abelian A/K, [H:A]=3 lane at the square-plus-seven frontier, with no restriction on the nilpotency class of H. It is not the unrestricted square-plus-seven theorem.

## Theorem

Let s>=5, |H|=3^(2s+4), with H root-generated. Suppose H contains a nonnormal exponent-three extraspecial subgroup P=P_s of index 27 with Z=P' central in H. Put K=core_H(P), A=<P^H>, and assume [H:A]=3 and M=A/K abelian. Then a(H)=0 or

    v_3(a(H)) <= (s-1)^2+6     or     v_3(a(H)) >= s^2.

Equivalently this structural branch cannot realize any strict-window offset j in [(s-1)^2+7,s^2-1], d>j. The proof combines a norm-zero descent to smaller order and an extraspecial centralizer/orbit-divisibility argument for the only two shapes not covered by descent. In particular it excludes both class four and class five in this lane.

## Inputs and common setup

* A108 [abelian index-27 module theorem](abelian-index27-class-five-agent108.md), exact blob 2bb5ce8c874059ff02dc4427b4db966872af2408: faithful submodule of F3[C3]^2, alternating wedge restrictions, and the symplectic radical bound.
* A108 [D=0 exact coefficient theorem](abelian-index27-class-two-closure-agent108.md), committed ee11c2fe33274c5cf2bf838f8bd5ad79f93c2430: the lane A'=Z has the required gap, independently of class(H).
* A92 [normal extraspecial index-27 theorem](ternary-normal-index27-agent92.md), blob b9e570ca80bb04f39326c653927e53e263511102, specifically index at most nine: 3^(s^2) divides a(A).
* A92 [unrestricted square-six theorem](ternary-unrestricted-square-six-agent92.md), blob 9a9395b2d887e9dd5caa83225263dad7a406d72a: every nonzero constant coefficient at order <=3^(2s+3) avoids [(s-1)^2+6,s^2-1]. We only use its established smaller-order gap, not any square-seven conclusion.
* A5 [projection and index-p coefficient formulas](extraspecial-index-p-agent5.md), blob 8308bfe0fddddf50a69dc9a96b8d81a2eca53664; [root/center reduction](no-maximal-line-reduction-agent5.md), blob 9f49bbdc2d726a5fb578ee3f3f58965579f1bbb3: a(C)=a(root subgroup) and a vanishes at center rank >=2; a(P_t)=(-1)^t 3^(t^2), allow P_0=Z.

Let r=dim M. Choose a root y outside A, T conjugation by y, J=T-1. Let R=Z(K)/Z, Rtilde=Z(K), D=A'Z/Z. Then [A,K]<=Z, A'<=Z(K), D<=R, rho=dim R<=r-2, and rho has the parity of r because K/Z has dimension 2s-r+2. The group K has exponent three, so Rtilde is elementary. The pairing

    theta:M x R -> Z, theta(m,r0)=[r0tilde,mtilde]

is bilinear, T-equivariant, and identifies R with a submodule of the dual M^*: its restriction V_j x R is surjective onto R^* on the first factor, where V_j=P^(y^j)/K, by nondegeneracy of P/Z. In particular R embeds in M^*. Also N=A/Z has class at most two and exponent three, with commutator beta: exterior^2 M -> D. The index-three projection formula is

    a(H)=a(A)-sum_{gZ in Ay/Z, g^3=1} a(C_A(g)).           (1)

Here 3^(s^2) divides a(A) since P is normal in A of index nine. If D=0, the preceding exact coefficient theorem already applies. Thus assume D!=0, so R!=0.

The group M embeds in two length-three cyclic modules and the three codimension-two orbit-stabilizer spaces V_j generate M because A is the normal closure of P. The canonical module proof gives 3<=r<=6 and beta|exterior^2 V_j=0. When r=6 every wedge is killed, so D=0; exclude it. At r=3 the V_j are cyclically permuted lines generating M, so M is a single length-three cyclic module (this also excludes type (2,1)). At r=4 M has type (2,2) or (3,1); at r=5 it has type (3,2). All these assertions follow from the two ambient length-three blocks and the dimension. The prior proof gives D a trivial T-module in types (2,2) and (3,2), the only types that will require the centralizer analysis.

## 1. Norm-zero descent

Put M1=ker J^2. Every root in Ay has its M coordinate in M1 because its cube projects to the norm (1+T+T^2)m=J^2 m in H/K. If J^2 M!=0 and there exists a nonzero r0 in R with theta(M1,r0)=0, define A1 as the inverse image of M1 in A and H1=A1<y>. Then H1 is a subgroup of index [M:M1]>1. All external roots in Ay belong to A1y, and every C_A(g) for such a root lies in A1 since its M projection lies in F=ker J<=M1. Thus the index-three projection formula for H1/A1 gives exactly the same external sum as (1):

    a(H)=a(A)+a(H1)-a(A1).

The lift of r0 is central in A1, has order three, and is independent of Z. Hence a(A1)=0. Since |H1|<=3^(2s+3), the pinned A92 smaller-order theorem excludes the target band for a(H1). Adding a(A), divisible by 3^(s^2), cannot create a valuation in that band: below s^2 the valuation is unchanged, and if both are divisible by 3^(s^2) the sum is also divisible. This proves the theorem whenever the norm-zero descent applies.

We now verify its hypotheses in all relevant shapes, using the dual injection theta:R -> M^*.

* r=3: M is length three, rho=1. The unique nonzero invariant line of its dual is the annihilator of ker J^2. Thus descent applies.
* r=4, type (3,1): rho=2 since D!=0 and rho is even. In M^* of type (3,1), every invariant two-dimensional subspace intersects the fixed line of the length-three summand. Indeed if it is trivial it is the entire fixed space, and if it is length two then its terminal line lies in both im J and ker J, whose intersection is that line. This line is precisely the annihilator of ker J^2 on M. Descent applies, including the formerly exceptional class-five case. This shorter route uses A92's lower-order theorem; the separate class-five coefficient proof gives a direct independent route without that input.
* r=5, type (3,2), rho=3: decompose M^* into length-three and length-two summands. The dimension-three submodule theta(R) intersects the length-three summand in dimension at least one, and that intersection is invariant. Every nonzero submodule of a cyclic length-three module contains its fixed line, again the annihilator of ker J^2. Descent applies.

There remain only r=4 type (2,2), rho=2, and r=5 type (3,2), rho=1.

## 2. A common small-centralizer dichotomy for the remaining shapes

In both remaining cases F=ker J on M has dimension two and F<=JM. The module theorem shows D is trivial under T. For f in F and m in M, equivariance of beta with fixed target gives beta(Jm,f)=0. Therefore beta(F,F)=0. In particular the subgroup of A lying over F is class at most two with commutators in Z. All its cubes are in Z (since A/Z has exponent three), so its root set is a subgroup: the cube is multiplicative when commutators are central of exponent dividing three. Every C_A(g) in (1) is contained in this subgroup. Its coefficient is that of its root subgroup; that subgroup has exponent three and commutators in Z, and if its coefficient is nonzero it must be some P_t, including Z. (Otherwise the alternating form on the root subgroup modulo Z is degenerate, yielding center rank >=2.)

For r=4 type (2,2) with T trivial on R, equivariance implies theta(F,R)=0, since F<=JM. For any external root g the map [rtilde,g] from R to Z is linear, as the whole R quotient is fixed. With rho=2 it has a nonzero kernel. A nonzero kernel vector gives a central root independent of Z in C_A(g), so every coefficient vanishes. This finishes that subcase.

Otherwise, either r=4 with R a length-two block, or r=5 with R one-dimensional. In both cases choose d spanning the fixed space R^T. For the length-two block d belongs to JR, so theta(F,d)=0 by equivariance and T fixing F. For the one-dimensional R, theta(F,d)=0 because F<=JM. Write dtilde for its lift.

For a root g, if [dtilde,g]=1 then dtilde is central in C_A(g), so the coefficient vanishes. Otherwise the action of g on Rtilde is a single block of length rho+1 (length three or two, respectively), with fixed space Z: the quotient R is cyclic of length rho, and its lifted terminal line is moved nontrivially into Z. Consequently C_K(g)/Z injects into K/Rtilde. Its dimension is at most

    dim K/Rtilde = 2s-r+2-rho = 2s-4

in both cases. Since the M projection lies in the two-dimensional F, we get |C_A(g)|<=3^(2s-1).

Call a nonzero term top if its root subgroup is P_(s-1); then its whole centralizer equals P_(s-1) by the order bound. Every other nonzero term has magnitude at most 3^((s-2)^2). There are at most |A/Z|=3^(2s+2) root cosets in (1). Thus the absolute sum of all non-top terms is at most

    3^((s-2)^2+2s+2)=3^((s-1)^2+5),                    (2)

strictly below the target lower endpoint and below 3^(s^2). If no top term occurs, (1) and the divisibility of a(A) prove the theorem.

## 3. Top terms have total divisible by 3^(s^2)

Suppose a top root g0 exists. Equality holds in the bounds on C_K(g0)/Z and the F projection, so L=C_K(g0) projects onto all of K/Rtilde. Its form is nondegenerate: it is a complement to the radical of K/Z. Thus L=P_(s-2), and K=L*Rtilde. As [A,K]<=Z, conjugation by A on L is by central shifts, which are inner by nondegeneracy; g0 centralizes L. Hence L is normal in H and splits as a central factor,

    A=L*B, B=C_A(L), |B|=3^7,
    H=L*(B<g0>), B intersection K=Rtilde.

Take y=g0 from now on. Its action on M and R remains unchanged, since A acts trivially on these quotients. The cube of an element of A depends only on its M coordinate: K has exponent three and [A,K]<=Z, so (ak)^3=a^3 for k in K. The initial top centralizer is exponent three and projects onto F, so every lift of every vector of F in A is a root.

Each external element is p h for p in L and h in Bg0, and is a root exactly when h is. When [dtilde,h]=1 the coefficient of C_A(ph) vanishes by the same central-root argument. Otherwise let

    B_h={b in B:[b,h] in Z}.

The commutator-to-Z homomorphism on B_h is surjective, detected by dtilde, with kernel C_B(h). The projection of B_h to M lies in F, and theta(F,d)=0, so dtilde is central in B_h. Thus B_h is the direct product C_B(h) times <dtilde>. Since dtilde commutes with L and all elements of B_h, a graph of the central commutator character on L shows

    C_A(ph) is isomorphic to L*C_B(h), preserving Z,

for every p: adjust each element of L by the unique power of dtilde cancelling its commutator with p against that with h. This adjustment is homomorphic and exhausts the centralizer. All elements of B_h, hence C_B(h), are roots by the F cube observation. As C_B(h) is class at most two with commutator in Z, a nonzero coefficient of its central product with L requires C_B(h)=P_0 or P_1 (the order bound gives |C_B(h)|<=27). The top case is exactly C_B(h)=P_1.

The set of top hZ in Bg0/Z is invariant under conjugation by B. Its B-stabilizer is exactly B_h, of order 81 because |C_B(h)|=27 and the central commutator homomorphism is onto. Each orbit therefore has length 3^7/81=27. The number n of top core root cosets is divisible by 27. Each has 3^(2(s-2)) independent L/Z choices, all of which are top and have the same coefficient (-1)^(s-1)3^((s-1)^2). The sum of the top terms is thus

    n (-1)^(s-1) 3^((s-1)^2+2(s-2))
      = n (-1)^(s-1) 3^(s^2-3),

divisible by 3^(s^2). This orbit count does not require the exact number of top roots, nor any classification of the order-3^8 core.

Subtract the top terms from a(A) in (1), leaving a multiple of 3^(s^2). The remaining non-top sum satisfies (2); if it is zero, the coefficient is divisible by 3^(s^2), otherwise its valuation is at most (s-1)^2+5 and unchanged by the multiple of 3^(s^2). This concludes the proof of the complete abelian lane.

## Scope and next obligation

All abelian A/K cases with [H:A]=3 are now excluded, including the exceptional class-five type and every class-four case. The still distinct nonabelian A/K branch with [H:A]=3, [H:A]=9 branch, and remaining nonextraspecial/even-centralizer branches of the unrestricted critical-order problem are not resolved. No original Wang solution count or unrestricted minimum is claimed. The dependencies are the pinned preceding repository results; independent mathematical review and any external novelty review remain pending. The accompanying finite module/orbit arithmetic checks are diagnostics, not a substitute for the analytic proof.

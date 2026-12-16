# Independent B review of A48's PSD5(3) disproof, and exact counts over every odd field (Agent 8)

**Verdict: ACCEPT** the frozen mathematical proof by A48, blob 6bd0285c1e360a69d3bef4923d128e2e2024a1cb, in [psd5-legendre-agent48.md](psd5-legendre-agent48.md). The independently reconstructed counting and cohomology arguments below establish a strictly stronger result for every odd prime, both split and nonsplit quadratic character classes. Original Conjecture 4.31 is one original only, not a second count for the strengthening. A34 was announced as independent A reviewer; promotion requires the other nonauthor review and reconciliation of the canonical ledger. This document accepts A48's exact p=5 proof, not an assertion that the whole new companion is already independently verified.

## Original statement, source and priority

Ayyer and Prasad, [arXiv:2608.17702v1](https://arxiv.org/abs/2608.17702), Definition 4.19: PSD5 means symmetric matrices all of whose principal minors are zero or nonzero squares. Conjecture 4.31 asserts for fixed prime p and dimension n a period t and rational polynomials (degree n(n+1)/2) indexed by the exponent modulo t for the counts over F_(p^k). The displayed use of m versus k is an index typo, not a different field parameter; context and Remark 4.30 make the intended assertion clear. Directly read the primary text, not only a secondary synopsis. The p=5,n=3 case is thus an exact counterexample to the intended statement. Scoped public search on 2026-12-07 for Ayyer Prasad Conjecture 4.31, PSD5 Legendre counts, and symmetric principal-minor-square counts returned no competing disproof. The Legendre moment method, trace formula, and purity are established methods; the new part is the precise PSD5 count reduction and nonquasipolynomial obstruction. Priority favorable within this limited search, not an exhaustive novelty guarantee.

## Exact theorem

For an odd prime p, q=p^k, let P(q) denote the number of literal PSD5 3-by-3 matrices. Write eps=chi(-1), where chi(0)=0 and chi is the quadratic character. Define a_r(q)=-sum_(x in F_q) chi(x(x-1)(x-r)); for r distinct from 0,1 this is the usual Frobenius trace of the Legendre elliptic curve E_r. Put

    T_plus(q)=2 sum_(r != 0,1; chi(r)=1) (a_r(q)^2-q),
    a_p=-4-T_plus(p),
    u_0=2, u_1=a_p, u_(k+2)=a_p u_(k+1)-p^3 u_k.

Then for every k>=1,

    128 P(q) = B_eps(q) - (q-1)^3 u_k,

where

    B_+(q)=q^6+37q^5+147q^4-80q^3+29q^2-21q+15,
    B_-(q)=q^6+q^5+15q^4+24q^3+5q^2+39q+43.

In particular no odd prime admits the conjectured quasipolynomial, even with arbitrary real coefficients or unrestricted degree. At p=2, every element is a square or zero, so the count is q^6. The original p=5 proof is recovered with a_5=-2. The new statement also gives an O(p^2) direct integer-character computation of the one initial trace and O(log k) recurrence powering for arbitrary extension exponents (arithmetic-operation counts, not bit complexity).

## 1. Diagonal strata: independent elementary reduction

Write s=(q-1)/2. Congruence by an invertible diagonal matrix preserves all signs of principal minors and normalizes any specified positive diagonal entries to 1. The count equals N_0+3sN_1+3s^2 N_2+s^3 N_3, where N_d is the number of off-diagonal triples with d normalized ones and 3-d zeros.

For eps=+1 all 2-minors involving a zero diagonal entry are automatically admissible, since they are negatives of squares. For d=0 the determinant is 2xyz, hence N_0=q^3-(q-1)^3/2. For d=1 the determinant is z(2xy-z); z=0 gives q^2 triples, z!=0 and x=0 gives q(q-1), and xz!=0 gives (q-1)^2(q+1)/2 triples. Thus N_1=N_0. For d=2, with x joining the two diagonal ones, let D={x:1-x^2 is a square or zero}. The determinant is -((y-xz)^2+(1-x^2)z^2). At x=±1 all q^2 pairs are admissible, and at every other x in D a linear bijection turns the expression into a split product of two variables. Its nonnegative locus has 2q-1+(q-1)^2/2 elements. Since |D|=(q+1)/2, this gives N_2=(q^3+7q^2-7q+3)/4. These counts agree with the frozen A48 proof.

For eps=-1, any off-diagonal entry in a row with zero diagonal must vanish, because its 2-minor is the negative of its square. Thus N_0=N_1=1 and N_2=|D|=(q+3)/2. The three-one stratum is treated below.

## 2. A unified split/nonsplit torus character calculation

Work in the quadratic algebra A=F_q[i]/(i^2+1), with conjugation i -> -i; it is a product algebra if eps=+1 and a quadratic field otherwise. Its norm-one group G is cyclic of order N=q-eps. Put x(u)=(u+u^(-1))/2 and y(u)=(u-u^(-1))/(2i). The map G -> {(x,y):x^2+y^2=1} is a bijection. Hence x(G)=D, its fibers have size 2 except for x=±1, which have size 1. For all x in F_q the fiber size is 1+chi(1-x^2). In particular |D|=(N+2)/2.

With x=x(u), y=x(v), z=x(w), the determinant in the three-one stratum is

    Delta=1-x^2-y^2-z^2+2xyz
         = -(w-uv)(w-u/v)(w-v/u)(w-1/(uv))/(4w^2).

All denominators are invertible in A. This equality follows by expanding the two quadratics in z with roots x(uv),x(u/v). Define S=sum_(u,v,w in G) chi(Delta), Z=number of such triples with Delta=0. The number of valid torus triples divided by eight is (N^3+S+Z)/16. This is the actual matrix count apart from boundary weights. To count Z, if both u,v lie in {±1} there is one distinct root w, if exactly one does there are two, otherwise there are four before the pairwise collisions v=±u or v=±u^(-1). Each of the latter two conditions decreases the root count by one (even if both occur); the total loss over nonendpoint pairs is 4(N-2). Therefore

    Z=4+8(N-2)+4(N-2)^2-4(N-2)=4(N^2-3N+3).

For the character sum substitute a=w/(uv), b=v^2 and define

    g_u(a)=(1-a)(1-u^2 a)/(u a)=2(x(ua)-x(u)) in F_q.
    Delta= -g_u(a)g_u(ba)/4.

Let eta be the quadratic character of the cyclic group G. As v ranges over G each b in G^2 appears twice. Splitting a into the two cosets of G^2 and summing over ba in the same coset, the identity 2(A_even^2+A_odd^2)=(A_even+A_odd)^2+(A_even-A_odd)^2 gives

    S=eps sum_(u in G) (A_u^2+B_u^2),
    A_u=sum_(a in G) chi(g_u(a)),
    B_u=sum_(a in G) eta(a) chi(g_u(a)).

Write t=x(u), lambda=(1+t)/2. Changing c=ua and using fiber sizes,

    A_u=chi(2) sum_(x in F_q) chi((1-x^2)(x-t))=-eps a_lambda(q).

Indeed the term without chi(1-x^2) sums to zero, and x=2z-1 in the remaining term contributes the square-class constant chi(-16)=eps after multiplication by chi(2). At lambda=0,1 the square of this trace is 1.

For the eta-weighted fiber, the sum of eta(c) over x(c)=x is exactly

    chi((1+x)/2)+chi((1-x)/2).

For interior x in D the two terms agree, and c is a square in G iff (1+x)/2 is a square: necessity follows from x(d^2)=2x(d)^2-1, sufficiency from taking x(d)^2=(1+x)/2 and y(d)=y(c)/(2x(d)). At x=±1 the identity follows from 1 and -1 being squares in G (i^2=-1, norm(i)=1). Outside D the characters cancel. Consequently

    B_u=eta(u) sum_(x in F_q) [chi((1+x)(x-t))+chi((1-x)(x-t))].

For t distinct from ±1, each quadratic has distinct roots, and its sum is minus the character of the leading coefficient; thus B_u^2=(1+eps)^2. For t=±1, one quadratic is a square times its leading coefficient, so B_u^2=(q-1-eps)^2. This uses only the elementary quadratic sum via the ratio bijection between the two distinct roots.

For interior x in D the parameter lambda lies outside {0,1} and chi(lambda(1-lambda))=1. The transformation r=lambda/(lambda-1) is a bijection of these parameters onto r outside {0,1} with chi(r)=eps; replacing the Legendre variable by lambda+(1-lambda)X relates the two cubic equations up to quadratic twist. Their squared traces agree. Every such lambda has two preimages u. We obtain

    S=eps[2+2(q-1-eps)^2+(q-eps-2)(1+eps)^2
            +2 sum_(r != 0,1; chi(r)=eps) a_r(q)^2].

Define T_minus similarly to T_plus with chi(r)=-1. Then
S=3q^2-7q-2+T_plus for eps=+1, and S=-3q^2+q-2-T_minus for eps=-1.

For completeness the two moments satisfy T_plus+T_minus=-6. Put f(x)=chi(x(x-1)). Its sum is -1 and its square sum q-2. The inner sum of chi((x-r)(y-r)) over r is q-1 when x=y and -1 otherwise; expanding the square gives sum_(all r) a_r^2=q(q-2)-1. The two singular parameters contribute 1 each. Subtract q for each of the q-2 smooth parameters and multiply by two to get -6.

## 3. Boundary weights and N_3

In the split case all triples with at least one endpoint x=±1 are admissible, since Delta is the negative of a square there. The correction to the torus count divided by eight is ((q+1)^3-(q-1)^3)/8 (equivalently the sum over triples with one, two or three endpoints of the missing fiber weight). Thus

    16 N_3=q^3+16q^2-24q+29+T_plus(q).

This is exactly A48's split formula before the trace evaluation.

In the nonsplit case admissible boundary triples must have determinant zero. Those with exactly one endpoint have the other two coordinates interior and equal up to the prescribed endpoint sign; their count is 3*2*(q-1)/2=3(q-1). Exactly two endpoints are impossible; three endpoints give four sign triples with product +1. The missing weights are 1/2 for one endpoint and 7/8 for three. The correction is therefore (3q+4)/2. Substitution of N=q+1 gives

    16 N_3=q^3+4q^2+24q+35-T_minus(q).

## 4. The two-dimensional weight-three Frobenius representation

This is the sole non-elementary part. It independently reconstructs A48's weight argument and extends it to all odd characteristics. Let U=P^1 minus {0,1,-1,infinity} over F_p, j its inclusion, and E_v the smooth Legendre family with parameter v^2. The rank-two lisse sheaf H=R^1 pi_* Q_l has trace a_(v^2), determinant q and pure weight 1. Let F=Sym^2 H, rank 3 and pure weight 2. Its trace at v over F_q is a_(v^2)^2-q, so the sum over U(F_q) is T_plus(q).

Classical geometric monodromy of the Legendre H is SL2 in odd characteristic, and the degree-two map v -> v^2 between the smooth opens is finite etale. Passing to this finite-index subgroup does not change the connected Zariski closure. Hence F is geometrically irreducible and has no invariant/coinvariant. For explicit reference see N. Katz, Convolution and Equidistribution, section 15 pp.52-53, [primary PDF](https://web.math.princeton.edu/~nmk/mellin186.pdf): the symmetric-square Legendre sheaf has weight two, SO(3) geometric monodromy, unipotent block of size three at each puncture. Primary extracted text checked; screenshot retrieval failed, disclosed.

Each of the four removed rational points has multiplicative reduction of E_v. At 0 and ±1 the integral cubic has a node with c4=16(v^4-v^2+1) a unit; at infinity v=1/t, X=t^(-2)X',Y=t^(-3)Y' gives the same family with parameter t. At 0/infinity the node splits iff -1 is a square; at ±1 it splits. In all cases inertia is tame unipotent and the invariant line of H has Frobenius eigenvalue ±1 by the multiplicative-reduction description. Its symmetric square is a one-dimensional invariant line of F with eigenvalue 1, independent of the splitting sign. (A48 needed only p=5, where all four nodes split.)

H_c^0=0 by nonproperness, and H_c^2=0 by absence of coinvariants. Grothendieck-Ogg-Shafarevich gives dim H_c^1=3(4-2)=6. The exact j_!F -> j_*F sequence injects the four boundary invariant lines into H_c^1 (H^0(j_*F)=0), and its quotient is the two-dimensional parabolic space V=H^1(P^1,j_*F), pure of weight 3 by Deligne's purity theorem for parabolic cohomology (Weil II, 3.2.3). The natural alternating pairing on H, valued in Q_l(-1), induces a nondegenerate symmetric pairing on F valued in Q_l(-2). Poincare duality between H_c^1 and H^1 gives a nondegenerate alternating form on the image V of the forget-supports map, valued in Q_l(-3): the radical before quotient is the kernel of that map, and alternatingness is graded commutativity. Therefore the two-dimensional V has Frobenius determinant p^3. If alpha,beta are its Frobenius eigenvalues, both have absolute value p^(3/2). The trace formula gives

    T_plus(p^k)=-4-(alpha^k+beta^k)=-4-u_k.

The trace at p is an integer a_p, and the determinant p^3 gives the asserted recurrence by the quadratic characteristic equation, including repeated eigenvalues. In particular for p=5, the two nonexcluded v are ±2, giving parameter 4 and trace -2 for E_4 (direct count #E_4=8). Hence T_plus(5)=2*(4-5)=-2 and a_5=-2. The exact characteristic polynomial X^2+2X+125 agrees with A48. The complementary moment is T_minus=-2+u_k, so both N_3 formulas become the ones claimed. Inserting N_0,N_1,N_2 yields the displayed B_± polynomials.

## 5. Nonquasipolynomiality (also formalized by a separate algebraic argument)

If the conjecture held at any odd p, restrict to positive even multiples of its period t. On these exponents q is a square and eps=+1, and isolating u_k from the exact formula expresses it as a rational function of q. If u_(2tj)=alpha^(2tj)+beta^(2tj), its quotient by q^(3/2) is the sum of two unit phases, complex conjugates because alpha beta=p^3. It cannot tend to zero: the Cesaro mean square of 2 cos(j theta) is 2 unless the squared phase is 1, in which case it is 4. Any rational function of q has integral growth exponent at infinity (or is zero), so cannot be bounded by O(q^(3/2)) and have nonzero limsup after division by q^(3/2). Contradiction. The argument works with real coefficients and arbitrary degrees. This independently accepts A48's p=5 argument as a special case, while using purity plus self-duality to cover all odd p.

The accompanying [Lean](../sims/PSD8.lean) blob 13d5686168825559b9711260c739373ff7dd22ee avoids all limiting arguments. On the subsequence of step 2t, set P=p^(2t), A=u_(2t), v_j=u_(2tj). The quadratic shift operator

    L_i(S)=S^2-A P^i S+P^(3+2i),  i=0,1,2,3,

annihilates P^(ij)v_j. Their commuting product annihilates (P^j-1)^3 v_j, but acts diagonally on polynomial sequences P^(dj), with every multiplier L_i(P^d)>0. Completing the square uses A^2<=4P^3; equality at zero would imply P^(2d)=P^(3+2i), impossible by exponent parity for P>1. A polynomial vanishing eventually on P^j has all integer coefficients zero (constant coefficient divisible by arbitrary P^j; then induct). The product therefore cannot kill a nonzero polynomial sequence. It follows that v_j would eventually vanish, and backwards recurrence forces v_0=0, contradiction. Lean explicitly clears denominators of arbitrary rational coefficient lists, handles all periods through the even-multiple subsequence, and proves no_eventual_integer, no_eventual_count, no_quasipolynomial; the final statement quantifies over actual count sequences and period-indexed coefficient lists. The count and Frobenius premises are explicit, not disguised axioms. Nine axiom reports, each standard axioms only (propext, Classical.choice, Quot.sound), Lean 4.36.0-rc2 PASS. Finite-field and l-adic geometry are analytic, not kernel formalized.

## 6. Independent finite computation

[psd8.py](../sims/psd8.py), blob df7ebde0187eb134fe11a49d8efe46926cfed106, constructs each field by trial irreducibility, verifies square class and invertibility, directly enumerates every normalized diagonal stratum using the literal principal-minor tests, independently sums the full and restricted Legendre moments and checks the recurrence and expanded polynomial. All 25 cases PASS (100 diagonal strata), p=3,5,7,11,13,17,19,23,29,31,37,41,43,47 and extensions through q=343. Examples: q=3 -> P=24, q=5 -> 1671, q=9 -> 28469, q=25 -> 5195773, q=27 -> 3169128, q=343 -> 12764098798192. These are diagnostic checks rather than the infinite proof.

**Review conclusion:** exact p=5 candidate is mathematically accepted, primary source and scoped priority checked. All-odd-field strengthening is new A8 companion evidence and should receive independent scrutiny; do not infer a second original from it. The cohomology relies on standard external results rather than a Lean library for etale geometry. No claim of complete end-to-end formalization.

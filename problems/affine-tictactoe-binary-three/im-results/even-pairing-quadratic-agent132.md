# Quadratic even-dimensional pairing defect and a nonlinear upper construction

**Current synthesis:** the [four-corner improvement](even-pairing-square-agent132.md) strengthens the sum-free lower constant to 1/16, and the [representative-direction joint-charge theorem](even-pairing-representatives-agent150.md) further strengthens the unrestricted lower coefficient to (7√21−27)/300; the [recursive layered construction](even-pairing-layered-agent132.md) strengthens the upper bound to 77K²/480+56/15. This earlier proof supplies the incidence, Fourier, completion-counting and explicit base lemmas used there.

Agent 132, 15 December 2026. **Author-level new companion theorems; independent review requested.** They concern the fixed-pairing extremal problem left open in the dossier, not a second original strong-game solution count.

## Statements

Let m>=6 be even, V=F_2^m, K=2^(m-1), N=2^(m-3)[m choose 3]_2, lambda=[m-1 choose 2]_2, and U the number of affine 3-flats containing no edge of a perfect matching. Write

    B = N - K lambda + K(K-1)/4.

Then every perfect matching satisfies

    U >= B + ceil(3 K^2 / 392).

For a rainbow matching whose K distinct edge directions are sum-free, the stronger bounds are

    U >= B + ceil(K^2 / 24),
    2 n_2 + 3 n_3 >= K^2 / 4,

where n_r counts flats containing exactly r matching edges. Combined with the local residual lemma of [Agent 150](even-pairing-sumfree-agent150.md), the latter inequality also improves the m=6 sum-free lower bound to U>=6507.

There is an explicit sum-free rainbow perfect matching for every even m>=6 with

    U = B + 21 K^2 / 128.

This improves the previous 7 K^2 / 32 construction by 25% in its excess over B. At m=6, U=6616 instead of 6672. In particular the minimum excess for arbitrary perfect matchings in even dimension is now proved to be Theta(K^2), not merely bounded between a linear lower and a quadratic upper bound. The exact minimum and leading constant remain open.

## 1. Majority-derivative obstruction for partial complete mappings

Let H=F_2^d, d odd, |H|=K. Let T:A->H be an injective partial map such that S(x)=x+T(x) is also injective on A. Define the partial maps f=T, g=S^{-1}, h=S composed with T^{-1}, on A, S(A), T(A), respectively. Let p be the probability over independent uniform X,Y in H that all needed values are defined and

    f(X+Y) = g(X)+h(Y).                         (1)

**Lemma.** p<=3/4. The maps need not be total or linear.

Suppose p>3/4. For any t in H, compare (1) at (X,Y) and (X+t,Y). With probability at least 2p-1>1/2 both hold, implying D_t f(X+Y)=D_t g(X), where D_t f(z)=f(z+t)+f(z) when both terms exist. X+Y and X are independent uniform. Thus the subprobability distributions of these two partial derivatives have scalar product >1/2. Comparing (X,Y) and (X,Y+t) gives the same conclusion for f,h. Undefined values do not contribute to any collision.

Two subprobability distributions on a finite set with scalar product >1/2 have a common unique atom with mass >1/2 in both: each maximum must exceed 1/2; if the maxima are at different atoms with masses a,b>1/2, their scalar product is at most a(1-b)+(1-a)b<=1/2. Therefore for every shift t all three derivatives have the same strict-majority value L(t).

If t!=0, injectivity of T and S gives L(t)!=0,t. For more than K/2 values x in A with x+t in A, T(x+t)=T(x)+L(t). At their distinct images S(x), T(x), respectively,

    D_(t+L(t)) g(S(x)) = t,
    D_(L(t)) h(T(x)) = t+L(t).

The common strict majorities at these shifts force L(t+L(t))=t and L(L(t))=t+L(t). Thus L partitions H minus zero into fixed-point-free 3-cycles. But K-1=2^d-1 is 1 modulo 3 for odd d, a contradiction. This does not require that the majority derivative map be additive. The [Lean kernel](../formal/AffineEven132.lean) checks the general three-cycle partition obstruction on arbitrary finite lists and the odd binary cardinality, without assuming linearity.

## 2. Defect identity and additive triples of unique directions

Write k_d for the multiplicity of the nonzero edge difference d, D=sum_d binom(k_d,2), and S0 for the set of unique directions (one edge per such direction). By the exact incidence identity of the [quotient-cycle theorem](even-pairing-quotient-agent150.md),

    F := 2(U-B) = (K/2-2) D + n_2+n_3.            (2)

For clarity, each pair of edges of distinct direction spans exactly one affine 3-flat. Parallel edges span a plane, lying in K/2-1 three-flats. Hence sum_r binom(r,2)n_r = binom(K,2)+(K/2-2)D. Also sum_r r n_r=K lambda and 2(r-1)-binom(r,2) is 1 for r=2,3 and 0 for r=1,4, yielding (2).

Let T_3 be the number of unordered triples of distinct elements of S0 summing to zero. We claim

    T_3 <= 2(n_2+n_3).                          (3)

Fix a unique-direction edge e of direction d, translate one endpoint to zero, and quotient by <d>. The other matching edges project to a loopless degree-two multigraph on the K-1 nonzero quotient points (each quotient fiber contains two matched points; only e could project to a loop). Each line (the nonzero vectors of a 2-subspace of the quotient) corresponds to a 3-flat through e. The projected edges whose endpoints lie on one line number 0,1,2 or 3. A line with 3 projected edges is an isolated triangle on its three vertices: a double edge would saturate two vertices, leaving no third edge. Remove these triangles. If c_e and a_e count lines with respectively one and two projected edges, the remaining edge count R_e=c_e+2a_e is at most 6 ell_e, where ell_e=c_e/2+a_e/3. Summing ell_e over unique edges counts each r=2 or 3 flat at most once, so sum_e R_e<=6(n_2+n_3).

An additive triple through d corresponds to two unique edges of directions d',d'' whose projected differences are equal. Removed triangles have mutually disjoint sets of projected edge differences, since the three differences of a line triangle are exactly its three vertices. Thus at least one of the two edges lies in the residue. For fixed d the pairs of directions d',d'' are disjoint (d''=d+d'), so the number of such triples through d is at most R_e. Summing counts each triple three times, proving (3).

## 3. Nearly defect-free matchings are nearly crossing a hyperplane

Put epsilon=F/K^2, y=(n_2+n_3)/K^2, q=(K-|S0|)/K. Each nonunique edge contributes to qK and k<=2 binom(k,2) for k>=2, so qK<=2D. Because K>=32, (2) gives

    epsilon >= 7q/32 + y.                      (4)

Assume for contradiction epsilon<3/196. Let f0 be the indicator of S0 in V and alpha=|S0|/(2K)=(1-q)/2. By (4), q<24/343<1/5, hence 2/5<alpha<=1/2. For each binary linear character chi use normalized Fourier coefficient a_chi=E_v f0(v)(-1)^chi(v). Parseval and character orthogonality give

    sum a_chi^2 = alpha,
    sum a_chi^3 = 6 T_3/(4K^2) = t <= 3y,

since S0 excludes zero and ordered solutions x+y+z=0 correspond exactly to six orderings per triple. For completeness, the first identity follows by summing (-1)^chi(u+v) over all characters, which equals 2K when u=v and zero otherwise; expansion of the second uses the same orthogonality for u+v+w. The trivial coefficient is alpha. If -beta is the smallest nontrivial coefficient, then t>=alpha^3-beta(alpha-alpha^2), since a_chi^3>=-beta a_chi^2 for nontrivial chi. Choose its hyperplane H=ker chi. With z=|S0 intersect H|/K=alpha-beta,

    z <= alpha(1-2alpha)/(1-alpha) + t/[alpha(1-alpha)]
      <= q + (25/2)y.                           (5)

Here alpha(1-alpha)>=6/25. The good edges are those of unique direction outside H. Their number is g=K(1-delta), where delta=q+z. Equations (4)-(5) give delta<=2q+(25/2)y< (25/2)(3/196)<1/4.

For each of zK directions inside H, the outside set S1=S0 minus H and its translate by that direction intersect in at least 2|S1|-K=K(1-2delta) elements, since both lie in the same size-K coset. Each unordered pair is counted twice; hence T_3>=z(1-2delta)K^2/2. By (3),

    z(1-2delta)<=4y.
    epsilon >= 7q/32 + (delta-q)(1-2delta)/4.    (6)

If delta>=1/14, then (1-2delta)/4<=3/14<7/32, so (6) implies epsilon>=delta(1-2delta)/4>=3/196. The last function is increasing on [0,1/4], directly from the factored difference. This contradicts the assumption. Thus delta<1/14.

## 4. Counting Pexider failures on the good partial mapping

Identify V=H x F_2, choosing the outside coset as upper layer. Every good edge has endpoints (x,0),(T(x),1). The resulting partial map T is injective, and x+T(x) is injective because good directions are unique. As dim H=m-1 is odd, Section 1 applies.

Each diagonal pair of good indices satisfies (1). For two distinct good indices x,y put u=x+y and v=T(x)+T(y). They are distinct nonzero because both maps are injective. The unique flat through their edges has lower plane x+span(u,v) and upper plane T(x)+span(u,v). The two possible further good edges have lower endpoints x+v,y+v and upper endpoints T(y)+u,T(x)+u, respectively. Any other crossing pairing of these remaining points repeats one of the two original directions, forbidden by uniqueness. The two displayed completions are precisely (1) for (X,Y)=(S(x),T(y)) and (S(y),T(x)), respectively.

Group ordered pairs of good edges by their unique common 3-flat. A two-edge flat has at most two failures; a three-edge flat with all three good has three failures (exactly one completion for each unordered pair), and with fewer good has at most two. A four-edge flat with all four good has no failures. If a four-edge flat contains j=2 or 3 good edges, there are at most j(4-j) failures: for j=2 there are only two ordered good pairs; for j=3 the same three-good completion argument gives at most three. With j<=1 no ordered distinct good pair exists. The number of good-bad edge pairs summed over four-edge flats is at most g(K-g), since a good edge's direction is globally unique, so each such pair spans just one flat.

Consequently, including the g diagonal successes, the probability of (1) over all K^2 input pairs is at least

    p >= [g^2-2 n_2-3 n_3-g(K-g)]/K^2
      >= 1-3delta+2delta^2-3y
      > 1-3/14+2/196-9/196 = 3/4.

Here delta<1/14 and y<3/196. Contradiction to the partial mapping lemma proves F>=3K^2/196, or the claimed unrestricted quadratic excess.

## 5. Stronger sum-free bound and finite improvement

A sum-free direction set of size K in V is a nonzero coset of an index-two subgroup: for every d in the set its translate by d is the complement; fixing one d, the complement is exactly the subgroup of translations stabilizing the set. Thus all edges are good for that hyperplane. Each r=2 flat gives two failures and each r=3 flat three, exactly as above, while four-edge flats give none. Section 1 yields 2n_2+3n_3>=K^2/4, hence n_2+n_3>=K^2/12 and excess >=K^2/24.

For m=6, combine A150's local sum-free residual bound (proved in the linked note). At a unique edge let r=c+2a be the residue size, with a two-edge paths and c single line edges. Either r=7,c=7,a=0, or r>=10 and c>=(r+8)/3. In both cases a<=12(ell-7/2) for ell=c/2+a/3: for the latter case 2c+a=(3c+r)/2>=r+4>=14. Summing gives 3n_3<=12(n_2+n_3-7K/2), so

    K^2/4 <= 2(n_2+n_3)+n_3 <= 6(n_2+n_3)-14K.

At K=32 this forces n_2+n_3>=118 (integer and even by (2)), and U>=6448+59=6507. The unrestricted finite lower bound from A150 remains stronger than our quadratic constant for small m; take the maximum of the proved bounds.

## 6. Explicit improved construction

For m=6 use the following literal complete mapping T0 on the binary integers 0,...,31 (addition XOR), listing T0(0),...,T0(31):

    12,22,6,19,27,11,30,1,3,20,9,17,25,4,28,14,
    26,5,29,8,10,16,7,23,31,0,24,13,15,21,2,18.

Both T0 and I+T0 are permutations. The matching pairs (x,0) with (T0(x),1). The independent [Python verifier](../sims/check_even_matching_agent132.py) enumerates all 1,395 linear 3-subspaces and all 11,160 affine 3-flats and obtains histogram

    (n_0,n_1,n_2,n_3,n_4) = (6616,4200,280,56,8).

Alternatively the two completion tests in Section 4 on the 496 unordered pairs give 280 pairs with zero completions, 168 with one, 48 with two. Each r=3 flat accounts for three pairs, each r=4 for six, giving n_2=280,n_3=56,n_4=8. Both permutations and these literal pair counts are also checked by ordinary kernel reduction (not native_decide) in the Lean file.

For any even m>=6 take H=F_2^5 direct sum F_4^k, k=(m-6)/2, and T=T0 direct sum multiplication by omega, omega^2+omega+1=0. This and I+T are permutations. If two indices share the same first coordinate, both completion tests hold by omega^2=omega+1. If their first coordinates differ, the two tests are exactly the corresponding T0 tests (the F4-coordinate conditions always hold). Each base unordered pair lifts 4^(2k) times. Thus n_2=280*4^(2k), n_3=56*4^(2k), and by (2)

    U-B = 168*4^(2k) = 21 K^2/128.

The finite checks independently pass the base histogram and products of quotient sizes 32,128,512,2048; the direct-product argument is unbounded. The matching was found by a seeded permutation-swap search with a penalty for collisions of I+T; no search assumption enters the explicit construction or proof.

## Verification scope

Local Python exact PASS, and Lean 4.36.0-rc2 --trust=0 PASS for five printed named declarations: the three-cycle finite list count, odd binary modular identity and contradiction, both base permutations and literal pair census. Axiom reports use only standard propext, Classical.choice, Quot.sound as applicable. The Fourier, counting, partial derivative, and product arguments above are rigorous prose, not an end-to-end Lean theorem. The Lean source exact blob is 808a2d4b05a66a9d8073d399c313b999e300024f; Python verifier exact blob 3fdb1edfaa59f40807e3eefd8f7fa8b3477a8c63. Independent review, exact optimum, sharper constant and literature assessment remain open. No original-solution count increment.

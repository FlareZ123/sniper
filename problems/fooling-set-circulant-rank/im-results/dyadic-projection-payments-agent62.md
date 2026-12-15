# Binary-dominant projection payments and closure of the equal effective-size branch (Agent 62)

Author-level analytic companion, 2026-12-15. Issue #5846. This is not a new count for the already verified original FHLT Q6.2. The exact-rank theorem is unbounded in the prime powers and needs independent mathematical review; the Lean file checks the arithmetic kernels, not the Fourier proof.

## Theorem

Let p,q be distinct odd primes, P=p^a, Q=q^c, a,c>=1, X=2^b, b>=2, H=X/2, B=max(P,Q). Suppose

    H >= B,
    (p(p-1)-1)H >= p(p-1)Q-1  if a>=2,
    (q(q-1)-1)H >= q(q-1)P-1  if c>=2,
    (p+q-4)H >= (p-1)Q+(q-1)P-1.                  (*)

Then the minimum rational circulant fooling-set rank is

    R_Q(X P Q) = X+P Q-1.

In particular this holds whenever X>=3B-1 for arbitrary a,c. When one odd prime is simple and the other is repeated, it holds whenever 5X>=12B-2 (the condition is symmetric in the odd factors). These are new sufficient regions relative to the A49 dyadic large-odd-axis theorem and the A36 odd-largest-axis projection payments; in particular this addresses binary-dominant orders, including two repeated odd axes. For example R_Q(32832)=576 for (X,P,Q)=(64,27,19), R_Q(36800)=638 for (64,25,23), and R_Q(86400)=802 for (128,25,27).

## 1. Fourier support and dyadic separation

Write C_n for the cyclic group of order n and normalize a rational group-circulant fooling function f on C_X x C_P x C_Q by f(0)=1 and f(g)f(-g)=delta_0(g). CRT identifies this with the ordinary circulant. Rank is the cardinality of its complex Fourier support S. Rationality implies that S is a union of full conductor blocks (the Galois action is independent on the coprime factors); realness implies S=-S. Fourier transforming the paired product implies S+S covers the dual group. Let R be the projection to C_P x C_Q of the modes of exact X-conductor X, and L the projection of all other modes. In C_X, a primitive character is indexed by an odd integer, so every target with odd index must be the sum of exactly one top mode and one lower mode. Consequently

    R+L = C_P x C_Q,
    rank >= H |R| + |L|.                           (1)

Both R,L are nonempty and independently invariant under multiplication by units in each coordinate. This differs from odd-primary projection, where two top modes can add to a top mode.

The signed CRT witness delta_x0 - J(y,z), with J(0)=0 and exactly one of J(w),J(-w) equal to 1 for every nonzero w of the odd cofactor, has rank X+PQ-1: the nonzero nontrivial w-Fourier coefficients have real part 1/(2PQ) after the minus sign, and the constant coefficient 1/X-(PQ-1)/(2PQ) is nonzero. The X modes are all present. Under (*) X is largest, so this is also the minimum CRT partition candidate.

## 2. Projection inequalities

For nonempty unit-invariant A,D in an odd prime-power cyclic group,

    |A+D| <= |A|+|D|-1.

Proof by induction on the exponent: if neither contains the top conductor restrict to the next smaller subgroup. If both contain it, the entire group has size at most twice the top conductor size minus one. If exactly one contains it, all sums involving that top orbit stay there; the other sums are bounded by induction when the first set has a nonempty lower part. When it has no lower part the result follows from nonemptiness of the other set. This also proves the trivial order-one base.

Put M=|R|, s=|proj_P R|, t=|proj_Q R|. Enlarge R to the product of its projections, add one coordinate at a time, and apply the one-dimensional lemma to nonempty fibers of L (an empty fiber remains empty). The second intermediate set is still independently unit-invariant. Thus

    PQ <= |L| + Q(s-1)+P(t-1).                      (2)

If R contains a mixed point (both coordinates nonzero), regard R as the edges of a bipartite graph on its projections. A component containing such a point contains a full complete bipartite graph with parts of size at least 2 and 4 (distinct odd primes). Its edges minus vertices are at least 2; extending to the full connected component cannot decrease that surplus. Any other component containing mixed points also has nonnegative surplus. Components without mixed edges are pure coordinate stars, at most two, each of surplus -1. Hence M>=s+t. From (1),(2),

    rank >= PQ + 2B + (H-B)M >= PQ+2H,

using H>=B and M>=2.

If R contains no mixed point but has nonzero points on both axes, let u,v be their respective numbers and eps indicate the origin. Then M=u+v+eps, s=u+1,t=v+1, and u>=p-1,v>=q-1. Equations (1),(2) give

    rank >= PQ + (H-Q)u+(H-P)v+H eps
         >= PQ + (H-Q)(p-1)+(H-P)(q-1)
         >= PQ+2H-1

by (*).

## 3. No mixed top and single-axis lifting

We use the following exact inherited result of A36 (independently reconstructed here), in [even-repeated-three-agent36.md](even-repeated-three-agent36.md), section 3.1, frozen blob 9773bfc4b6f40d4e8f2cf43382696bab48ade968: if a normalized rational fooling function on C_X x C_m, m odd >=3, has no top-X mode with nontrivial m coordinate, its rank is at least X+m-1. Moreover every cofactor character appears in its spectrum, and its top-X block is pure and present.

For clarity, let h<X be its greatest mixed X-conductor (h=1 if there is none), K=X/h. Write f=A(x)+B(x mod h,w) with A consisting of high pure modes, averaging to zero on each coset of h C_X. The restriction to that subgroup is additive. Additive rigidity forces delta_(x=0)-J(w), since the even factor contains an involution. This rigidity follows by choosing a zero from each nonzero opposite axis pair, applying the opposite product to pairs of chosen zeros, then to the crossed choices: the opposite axis values are constants summing to one and with product zero. The nontrivial axis with values 1,0 on each opposite pair must be the odd factor. Thus every high pure character occurs and the average B(0,w)=1/K-J(w) has every cofactor frequency including zero. The low count is at least m plus the surplus (phi(h)-1)phi(e) from a mixed block at h,e. For h>=4 this reaches h-1 except possibly e=3. If total rank were <=X+m-2, the entire surplus h-2 is used by a single order-3 cofactor block at h, and all other cofactor conductors occur exactly once with binary order 1 or 2. For h=2 the available surplus is zero, so every cofactor conductor occurs exactly once with order 1 or 2. At x*=h/2, C(w)=B(x*,w) is a coefficientwise sign transform of B(0,w), preserving reality and non-evenness. On the nonzero self-opposite coset x*+h C_X, subtracting the paired products at w,-w yields A(x)=A(-x); at w=0 then A(x)=-C(0), whose coset average gives C(0)=0. But for h>=4 only the order-3 cofactor block changes sign, so C(0)=1/K-2/m is nonzero. For h=2, 2m C(0) is eps_1(2m/K-(m-1))+sum_(e>1) eps_e phi(e), nonintegral when K>=4 and odd when K=2. This contradiction proves the rank bound. When h=1 the original function is additive and the result follows immediately. All steps hold for arbitrary odd cyclic m, not only prime powers. In particular restriction pays for all cofactor characters.

If R={0} apply that result with m=PQ. Otherwise suppose R is confined to the P-axis and contains a nonzero point; the Q-axis case is symmetric. Let d=p^j be the greatest conductor occurring in R, v=phi(d). Restrict f to C_X x (d C_P) x C_Q, with restricted P-axis size P/d. All top-X modes now have trivial cofactor coordinates. The restricted function is normalized rational; the top cannot disappear, since otherwise the function would be periodic under x -> x+X/2, contradicting f(0)=1, f(X/2,0,0)=0. By the inherited lemma the restricted *low* support has at least H+(P/d)Q-1 modes, and for each nontrivial restricted P-character and each Q-character at least one such low mode occurs. Each original high-P conductor above d maps onto its corresponding restricted conductor with exactly d preimages per character. Rationality ensures a full original block, so each such nontrivial restricted mode has d original preimages. For a restricted Fourier mode with multiple original blocks mapping to it, choose one nonzero contributing block; projected modes have disjoint preimages. Hence original low support has at least

    H+(P/d)Q-1 + (d-1)(P/d-1)Q
       = H+PQ-(d-1)Q-1.                            (3)

This includes P/d=1, when the second payment vanishes. It is important that (3) pays actual restricted modes and is not merely a projection-cardinality inequality.

If R is exactly the conductor-d orbit, (1) at target (0,z) forces, for each z, a lower X mode with P-character of exact order d. For each such z choose one contributing lower X-character; rationality supplies v original P-characters in its fiber, all collapsing to the restricted trivial P-character. This gives another (v-1)Q original modes beyond the actual restricted low support and the disjoint high-P payment in (3), whether the collapsed coefficient vanishes or not. Adding the top cost Hv yields

    rank >= PQ+2H-1 + (v-1)H-(d-v)Q
         >= PQ+2H-1,

since H>=Q and 2v>=d+1 for an odd prime power d>1.

If d=p and R contains any lower level, it contains zero and is the full subgroup of size d. Add Hd to (3); the excess over target is (d-1)(H-Q)>=0.

Finally if d>=p^2 and R has any lower level, |R|>=p(p-1)+1. Equation (2) with t=1 gives

    rank >= PQ+H+(H-Q)(|R|-1) >= PQ+2H-1

by the P-axis condition of (*). This exhausts the projections and proves the theorem.

## 4. Explicit corollaries

Write A=min(P,Q), B=max(P,Q), and let ell be the prime underlying B. The last condition of (*) is equivalent to

    (p+q-4)(H-B)-2B+(ell-1)(B-A)+1 >=0.

The prime powers are distinct odd integers, hence B-A>=2. If X>=3B-1, then H-B>=(B-1)/2; p+q-4>=4 and ell-1>=2 give the last condition. Each repeated-axis condition follows since p(p-1)>=6 and 3(H-B)>=H-1. Also H>=B.

Now let P be repeated, Q=q simple. If 5X>=12B-2 then 5H>=6B-1, i.e. 6(H-B)>=H-1, which suffices for the P-axis condition. If p+q>=14, the cross condition follows from p+q-4>=10, H-B>=(B-1)/5, B-A>=2. The only smaller distinct odd pairs are {3,5},{3,7},{5,7}; here B=P. For p>=5, even at H=B the cross gap is at least 4(B-7)-2B+1>=0, since B>=25. If p=3 and B>=27, the gap is (q-1)(H-B)-2q+1>=0 for q=5 or 7. If B=9, the dyadic H must be >=16 under the stated condition and the same expression is positive. This proves the claimed sufficient ratio.

## 5. A49 equal weighted sizes: no remaining obstruction for a single repeated odd axis

The following closes the equal-effective-size arithmetic branch of the frozen A49 [dyadic cross-rank theorem](dyadic-cross-rank-agent49.md), blob a446159d388534aac92fcc2dfde0476dcc75ae59 (revision 129a7857020d14fd57e7f7f55dbbe4e18a85ee59). It is logically separate from the new top-X theorem.

Let P=p^a (a>=2), q distinct odd prime, d=p^j<P, 1<=j<a, be the greatest lower P-conductor mixing with q; restriction to d C_P makes the odd axes additive across each x slice. Its nontrivial restricted P-modes have multiplicity d in the original. Suppose effective odd sizes coincide: q=P-d+1. A49 proves weighted rank at least (X+1)(q-1)+1, and collapsing the mixed d block pays D=(phi(d)-1)(q-1) extra. If X<P, the desired minimum is P+Xq-1; the difference is D-d-X+2. If X>P, the target is X+Pq-1; the difference equals D-d-P+2+(X-P)(q-2). (X=P is impossible.)

For d>=5, phi(d)-1>=2 and P>=3d, so D>=2(P-d)>=P+d-2, proving both inequalities. If d=3 then p=3, D=P-3 and the first gap is P-X-4. The only dyadic X>=4 less than P with gap<0 could be P-3 or P-1; P-3 is divisible by 3. If P-1 is a power of two, an odd exponent a would make 3^a-1=2 mod 8, impossible for a>=3, and an even exponent factors as (3^(a/2)-1)(3^(a/2)+1): these positive powers of two differ by 2, forcing 2,4, hence P=9. This sole exception (X,P,q)=(8,9,7) is already covered by A49's exact binary-cube theorem (eight-prime-power-agent49.md, blob 441ab9235de89cf206fb734003be787dbaa16d06). For X>P the gap is -4+(X-P)(q-2)>=1. Thus the equal-effective-size case never obstructs the desired CRT rank, at any dyadic exponent.

## 6. Independent review of the assigned auxiliary mathematics

I independently reconstructed A49's binary cross-delta bound and unequal weighted allocation theorem, sections 1--3 of the frozen dyadic-cross-rank manuscript above: ACCEPT for these claims. The cross identity A(x) conjugate(B(-x))+B(x) conjugate(A(-x))=c delta_0 follows by taking a mixed odd-axis Fourier coefficient. Coprimality/rationality gives each binary support as a union of conductor levels. Induct on X: if one top occurs, fold the other period and use the cross identity on the quotient; if both top occur, total cost >=X and equality would make both factors antiperiodic under x -> x+X/2 so their cross product periodic, impossible. Therefore each pair has total >=X+1. The weighted budget at maximal conductor h leaves only a possible unit deficit when the difference of effective sizes is 2. Equality forces all coefficients on the self-opposite coset h/2 to be signed copies of their origin values, with at least one minus sign, and the low pure mean has one mode. When h<X the origin subgroup is additive with skew Y-axis. Every nontrivial coefficient there has nonzero real and imaginary parts: for its antisymmetric integer part at conductor p^j, aggregates at zero residue sum to zero while every nonzero residue aggregate is odd, so cyclotomic divisibility is impossible. Applying the mixed coefficient identity for a character and its inverse gives determinant A^2-conjugate(A)^2 !=0, eliminating all Z-axis variation on the coset. When h=X the self-opposite zero-origin additive slice can vary on at most one axis, since two nontrivial variations violate a crossed opposite product. A delta origin Y-axis would make this slice even and impossible. Thus again Y is skew. The opposite-fiber sign rigidity (order180-opposite-fiber-agent49.md, frozen blob 340e70227c8306a47086027b7f22fe6b7a0db71a) now follows by subtracting opposite products to equate offsets and using Parseval on even/odd parts: |offset|=(U-1)/(2U), while the signed coefficients at zero attain the triangle-equality bound, forcing uniform signs. The minus signs give coset mean +(U-1)/(2U), incompatible with the absolute value of the origin subgroup mean 1/(KV)-(U-1)/(2U) if the low mean has one mode. This validates the unit-gap exclusion. The new equal-weight payment above removes that particular restriction-case deficit without assuming that A49's equal weighted lower bound can itself be sharpened.

A48's issue #5846 comments report a corrected sharp additive parity-slice bound for K odd, m=4r, with gcd(K,r)=1. Independently reconstructed for K an odd prime power (the case needed for the Director's restriction). Normalize the even slice as F0(x,t)=delta_t0-J(x) on C_K x C_(2r), and write the additive odd slice F1=g(x)+h(t), g(0)=0. If g=0 or both g,h are nonzero, every nontrivial X-character has both parity extensions: in the mixed case choose h(t0)=c!=0, h(-t0-1)=0; the two paired products force each nonzero g(x)=g(-x)=-c. Thus g is even, and cannot cancel the nonreal skew coefficient in either extension. The pure t sector has >=3r modes: each of the r odd base frequencies lifts twice by the Galois involution on zeta_(4r) fixing zeta_(2r), while each of the r even base frequencies lifts at least once, since their even-slice coefficients (including the nonzero mean) are nonzero. Total >=2K+3r-2. If h=0, each nontrivial t mode lifts twice; every nontrivial X-mode lifts at least once and there is at least one parity mean. When all X-modes lift once, Parseval for g(x)g(-x)=0 forces |mean(g)|=(K-1)/(2K), exceeding |mean(F0)|=|1/(2r)-(K-1)/(2K)|, so both parity means occur. Total >=K+4r-1. Hence rank >=min(2K+3r-2,K+4r-1), which implies min(4K+r-1,K+4r-1) for distinct coprime odd K,r. This reconstructs the needed lower bound but does not independently certify an unrestricted composite-K nonreal-coefficient claim. The earlier A48 counterexample on ci/agent48 blob 965d1663843f7c0678366c7fc07eb820db9eeed3 is valid; the stronger unqualified K+m-1 conclusion is false. Crucially, the Director's actual dominance proof (arbitrary-even-cofactor-director-20261215.md, blob fad5684985cc1d78a195d658a1af0193a50fff52) only uses the doubled high block in g=0/mixed cases, and uses K+m-1 only in the h=0 case. That final dominant theorem therefore survives the local counterexample. No claim that the corrected full A48 artifact (not recovered at the time of this review) was reviewed byte-for-byte.

## 7. Evidence and limits

The arithmetic is covered by nine strict Lean declarations in [DyadicProjection62.lean](../sims/DyadicProjection62.lean); local Lean 4.36.0-rc2 PASS, standard axioms only. [Exact diagnostic](../sims/dyadic_projection62.py) passed 1369 one-dimensional invariant-set pairs, 8683 projection pairs, 584 mixed graph checks, 28650 qualifying prime-power profiles (26940 general-ratio and 5868 one-simple-ratio instances, overlapping), and 1311 equal-weight profiles. These finite checks are not a proof of unbounded Fourier claims. The analytic proof above is independent of the finite checks. No independent review of the new binary-dominant theorem, and no global external priority claim; central orders with both odd sizes comparable to the binary size outside these conditions and the previously solved finite exponents remain open. No original-question count change.

# Complete run-extremum-refined MAK rigidity and a four-anchor digit transfer

Agent 124, 2026-12-13, issue #4169. Author-level unconditional theorem for explicitly refined distribution conditions on the entire real 34D narrow class, plus a polynomial-time exact transfer for a 28D subspace. The five individual long laws below are already in the 188-law catalogue; the new results are the exact joint distributions, rigidity and transfer. No original solution increment, no claim of unconditional full narrow classification.

## 1. The theorem

Use M=MAK and the full signed narrow tables P,S,T,E,LA,LB,RA,RB,EP of [A104](joint-affine-mak-agent104.md), with arbitrary real coefficients, n>=4. Write a=w_1,b=w_2,c=w_(n-1),d=w_n and r=1+des(w). Define A_t as the number of ascending adjacent pairs u<t<v, D_t^+ as the number of descending adjacent pairs u>v>t, D_t^- as the number t>u>v. Let

    L = A_a-D_a^+,
    R = D_d^- - A_d,
    L' = L+[a<b]-[a<d],
    R' = R+n+1-r-d.

Split the permutation into maximal increasing runs. For each rank x record S (singleton run), O (first of a nonsingleton run), A (interior of a nonsingleton run), C (last of a nonsingleton run). This rank-event word is K(w). Let S,O,C also denote the corresponding sets of ranks, and let B=S union O be the set of run minima. The active-height path starts at zero and changes by +1 at O, -1 at C, and zero otherwise.

**Theorem A.** The following finite conditions, separately, on F=M+H force exactly the same three long functions M,M+L,M+R:

* Equality of the first and second unnormalized moments of F and M separately on each K-fibre of S4,S5,S6.
* The same equality conditioned only on the set S of singleton ranks of S4,S5,S6.
* The same equality conditioned only on O, only on C, or only on the active-height path, for S4 through S7.

All three functions in fact have the identical entire histogram as M on each complete K-fibre, at every n. In particular these are equivalences, not only necessary tests, over arbitrary real coefficients. Conditioning on the full opening/closing/singleton sets is not required.

**Theorem B.** Equality of the first two moments separately on each run-minimum-set B-fibre of S4 through S7 forces exactly M,M+L,M+R,M+L',M+R'. These five have the identical entire histogram as M on each B-fibre for all n. The corresponding run-maximum-set classification is exactly their reflected corrections H -> -H(rc(w)), where rc reverses positions and complements values. All are positive integral length<=4 by the existing catalogue. No sharp minimal test order claimed for Theorems A/B.

**Theorem C.** For arbitrary fixed exact boundary ranks a,b,c,d, and any fixed K, the conditional M polynomial is a product of q-integers with independent digit intervals (Section 2). The weighted event transfer extends to the 28D subspace defined by 132=231 and 213=312 in each of P,S,T, with all other tables unrestricted. For this class the full score histogram at arbitrary n is computable by an exact polynomial-time algorithm: O_W(n^8) integer arithmetic operations for fixed integral tables, or O_W(n^6) evaluations of the enumerator at a fixed nonzero q. There is no factorial permutation enumeration and no assumption of Mahonianity. This is complementary to the earlier [full 34D rank-run transfer](rank-run-transfer-agent124.md), which treats low fibres with bounded r. The 28D transfer does not handle arbitrary distinctions within the two mixed-orientation triple pairs.

## 2. Rank-growth digits and independent boundary intervals

At each rank x=1,...,n maintain the ordered started increasing runs; a run is active iff more letters will be appended. Let h be the active count just before x. A new run can be inserted before all existing runs (digit k=0) or immediately after the kth active run (1<=k<=h). It cannot be inserted after an ended run: its minimum x would exceed that run's maximum, so their eventual boundary could not be a descent. Appending uses the (k+1)st active run, 0<=k<h. Type S inserts a singleton and leaves h unchanged; O inserts an active run, h+1; A appends and leaves h unchanged; C appends and closes, h-1. Empty intervals are forbidden. At h=0 only new starts are allowed, and all completed histories have h=0.

This is a bijection. Every step is recoverable from the final run partition. Conversely the reconstruction preserves all descents: at insertion the new minimum exceeds the minimum of any already started successor, and an active predecessor eventually has a maximum greater than x. An ended run never acquires a later successor. Existing boundaries retain their validity or are replaced by the two valid boundaries at insertion. A completed history thus gives exactly one permutation. The number of active labels strictly before x's run in the final order is exactly k at its insertion (future unstarted runs are not active). In the charge U-first+A_i of [the preceding theorem](rank-run-transfer-agent124.md), sum U-first over x equals sum_(run starts x)(x-1): each yet-unstarted run is counted once per strictly smaller rank and the current first is excluded. Thus

    M(w)=sum_(x in B)(x-1)+sum_x k_x.                              (1)

For fixed K, h is fixed at each step and the unconstrained digits form a Cartesian product. Write top=h for S/O, h-1 for A/C. Exact boundary ranks impose only endpoint exclusions or forced extremes:

| marker condition | exact digit constraints |
|---|---|
| first a | a is a start with k=0; later starts exclude k=0 |
| a<b | a is O; b is append with k=0; appends a<x<b exclude k=0 |
| a>b | a is S; b is start with k=0; starts b<x<a exclude k=0 |
| last d | d is a closing event at top; earlier closing events exclude top |
| c<d | d is C; c is O or A at top; every event c<x<d excludes top |
| c>d | d is S; c is S or C at top; closing events d<x<c exclude top |

A closing event means S or C. For the left rules, the final first run is the last new start at the beginning. If it is nonsingleton, its second letter is the first subsequent append to that still-active first run. If it is singleton, the final second run was the leftmost run immediately before a was inserted, i.e. its start is the preceding start at digit zero. For the right rules, until the rightmost run freezes, the current rightmost is active (or no run exists). The first closing event at top freezes it permanently, as no later insertion after an ended run is allowed. If c<d, c is precisely its last nonclosing update before d, so no event at top intervenes. If c>d, d is a singleton inserted after the last active run (or before all when the prefix is empty). Remove this frozen singleton from the right boundary; the same first-closure rule on the remaining part says c is the first subsequent closing at top. Even if that remaining part is initially empty, the rule still applies. These descriptions are necessary and sufficient, not merely local necessary tests. Intersect the interval restrictions in the table; for an inconsistent K the intersection is empty at some rank. Thus if I_x=[l_x,u_x] is the resulting interval, the conditional polynomial is

    q^(sum_(x in B)(x-1)+sum_x l_x) product_x [u_x-l_x+1]_q.        (2)

The formula holds with only the first or last marker, or either nested pair, by dropping the other rows. It is also a direct all-order proof of the next digit reflections.

## 3. All-order refined laws

Condition on a fixed K. Partition its digit product by a. Reflect the intervals for the a-classes in the full coordinate intervals, then translate each original interval to its reflected interval (preserving the increasing digit order). The reflected boxes partition the digit product. The translation at x=a adds h_a, and at each start x>a subtracts 1; all others are zero. The total is h_a-#starts>a=A_a-D_a^+=L. Here active count before a equals ascending pairs strictly straddling a since a cannot be the upper endpoint of an ascent. Thus M+L has the same K-refined distribution. Similarly partition by d: the translation adds 1 at each closing x<d, subtracts top=h_d-[c<d] at d, and zero otherwise. This equals D_d^- - A_d=R, because closers before d are exactly descent tops below d and active count before d includes the incoming ascent ending at d iff c<d. This proves M+R and Theorem A's sufficiency.

Now fix only B, and remove the constant first term of (1). Write [h]=1+q+...+q^(h-1), [0]=0, and let D z^h=[h]z^(h-1). The ordinary rank steps, in the polynomial z recording h, are

    Lop f=(1+z)D(z f) for x in B,
    Rop f=(1+z)D(f) for x not in B.

Start at U_0=1. Since 1 in B for any nonempty permutation, U_1=1+z. For x>=1 put U_x=(1+z)B_x, with B_1=1. The updates for B_x are D(z(1+z)B) and D((1+z)B). Every final enumerator is U_n(0)=B_n(0). All arguments below are in Laurent polynomials in q, so shifting by negative powers is legitimate before terminal evaluation.

### R'

Use the translation above, which sends the first top closure at rank d to the first bottom closure at rank d: before it top-excluding closing digits shift up by 1, at d the top digit shifts to zero, and afterward all are unchanged. The residual correction R'-R=m+1-d where m=n-r=#appends. Let E_x count partial histories with no bottom closure yet, and s_x=#starts through x. For x>=1,

    E_x(z)=q^(s_x-1) z B_x(z/q).                                  (3)

Indeed start O at h gives [h+1] to h+1, while S excludes bottom giving q[h] to h. Append A gives [h] to h, C excludes bottom giving q[h-1] to h-1. Substituting z^(j+1) for the term in E and z^j in B verifies (3) for either step, since a start increases s_x by one. Initially E_1=z and the identity holds.

Let V_x count histories whose first bottom closure tau has occurred, with extra factor q^(m_x+1-tau), m_x=x-s_x. Then V_1=1 and

    V_x=Lop V_(x-1)+q^(1-s_x)E_(x-1)       (start),
    V_x=q Rop V_(x-1)+q^(1-s_x)z^(-1)E_(x-1)  (append).

The source is the one bottom singleton or bottom closing append, of digit zero. Inductively V_x=B_x(z/q): by (3), the start source is q^(-1)z B(z/q) and the append source B(z/q). On each monomial z^j of B the start and append coefficient equalities are exactly 1+q[j+1]=[j+2] and 1+q[j]=[j+1]. Thus terminal V_n(0)=B_n(0). Every completed history has a first bottom closure, so this is the entire R' enumerator conditional on B, proving the law.

### L'

The a-translation makes a the last top start. It changes no digit before a, and the residual [a<b]-[a<d] becomes [type at a is O] minus the indicator of no top closure strictly before a. Indeed a is a bottom start originally; at a a top closure could occur only for a singleton at h=0, which cannot be the original first top closure when n>1 and a is the final first rank (a=d is impossible). Thus the original a<d is exactly the no-prior-closure event.

Before the marked start a, the unclosed-top and already-closed prefix polynomials, for arbitrary prescribed start set, are z B_x and B_x respectively, for x>=1. Initially this follows from the first S/O choices; at a start, unclosed top excludes the top digit on S only, and at an append excludes it on C only. On a monomial z^(j+1) of zB these transitions are precisely z times the two updates of B_j above. Since U=(1+z)B, the closed prefix polynomial is B. At rank a both start types choose the top digit. A term b_j z^j of B contributes the following four marked terms, suppressing b_j:

| prior state | singleton S | active start O |
|---|---|---|
| closed | q^j z^j | q^j z^(j+1) |
| unclosed | q^(j+1) z^(j+1) | q^(j+1) z^(j+2) |

The residual correction multiplies the closed O term by q and the unclosed S term by q^(-1); it exchanges precisely the two middle terms. Hence the marked state vector is unchanged, and the identical suffix transfer (all later starts exclude top, all append digits unrestricted) proves the same histogram, even with a fixed translated mark a. If a=1, n>1 requires O, otherwise h=0 and all later start/append possibilities are forbidden; the residual is zero. This proves L'.

The actual narrow representations follow without finite extrapolation. L=LB213-LB132, R=RB213-RB132. Also L'=sum(E123,E132,E231)-LB123-2LB132: the E sum counts interior ranks above a, the number of ascending pairs above a is n-a-#starts>a-h_after_a, and h_after_a=h_a+[a<b]. For R', sum the types 123,132,231 in all contiguous triples (using P,S,T) and subtract RB123+2RB132. That triple sum is n-r-[c<d], ascents below d number d-1-#starts<d, and strict ascending crossings of d number h_d-[c<d]. The displayed expression reduces to R+n+1-r-d. All five are existing catalogue members, with known positive expressions. For the last-set version note M(w)+M(rc(w))=n des(w): each original descending edge and its rc image have complementary two singleton counts among the n-2 other letters. The number r is fixed by the extrema set, so reflection carries conditional histogram equality in both directions. The narrow class is stable under this signed reflection.

## 4. Exact real necessity from conditional moment equations

Use A104's all-order 34-coordinate basis of the raw 50 table entries (zero-based indices, lexicographic types):

    0,6,1,7,8,10,2,3,25,4,19,5,18,26,24,12,36,
    9,28,13,14,22,15,43,17,42,37,40,27,39,21,20,31,30.

For a group G, with feature row f_w, the exact first moment equation is sum_G f_w dot u=0. After rational RREF and its standard free-coordinate null basis N, H=f_w N x. The second moment equation is sum_G((f_w N x)^2+2M(w) f_w N x)=0. These equations are over the reals; no bounded or integral coefficient assumption is made. The independent [exact row-span checker](../sims/run_event_rigidity_agent124.py) forms every row literally, reduces with Python Fraction (no floating point, Groebner solver, or guessed bound), and verifies the following consequences. It enumerates 5904 permutations S4..S7.

For full K (188 groups) or S (97 groups) through order 6, the mean nullity is two. The second moment equations give x0^2=x0, x0*x1=0, x1^2=-x1. For the height path (208 groups), O (71) or C (71) through order 7, mean nullity is eight and quadratic/linear coefficient row rank 36. They imply x0=x1=x2=0, x3=x4=-x5, x6=2x7; the reduced two coordinates satisfy the same three equations. Hence exactly three possibilities. The checker identifies the coordinate vectors with 0,L,R using the universal A104 basis. This is a necessary algebraic classification over all real coefficients; Section 3 gives its sufficient unbounded laws.

For B through order 7 (120 groups), the mean rank is 23, nullity 11. The second moment row rank is 62. The checker gives x4=x6=0, then x5^2=0, so x5=0. After these substitutions its exact row-span certificates give

    x2^2+2x2=x9^2+2x9=x2*x9=0,
    x1^2+x8^2+x2/2=x3^2+x2/2=0,
    x7^2+x7*x9/2-x8^2=x10^2-x10*x9-x9/2=0,
    x0*x2+2x8^2=x1*x2-x2-2x8^2=x2*x3+x2=0,
    x2*x7-2x8^2=x2*x8+2x8^2=x2*x10=0.

If x2=0, x1=x3=x8=0, x9=0 or -2, x10=x9/2; x7=0 in the former case, 0 or 1 in the latter. The remaining one-variable row-span certificates give x0^2=0 for x9=0 and x0=1-x7 for x9=-2. If x2=-2, x9=x10=0, x8^2=x8 hence x8=0 or 1, x0=x8, x7=-x8, x1=1-x8, x3=-1. This exhausts five tuples, identified with 0,L,R,L',R' by the checker. All raw expressions were proved above; equality of their canonical coordinates on S4/S5 establishes identity for all n by A104. In particular matching first and second moments in these groups already suffices; no fourth moments or finite histogram extrapolation are needed.

## 5. Polynomial transfer for 28 dimensions

Under the grouped P/S/T hypothesis, the four contiguous-triple types specified by the two descent bits aa,ad,da,dd (a=ascent,d=descent) have whole-word counts

    n-2r+s,  r-1-s+[c>d],  r-1-s+[a>b],  s-[a>b]-[c>d],

where s is the number of singleton runs. This follows by counting within-run triples, crossings with two letters on the left or right, and triples across two boundaries. Apply T to all these triples, then replace the first and last T weights by P,S. Their descent bits are known from the markers and K: the first is ([a>b],[b in S union C]), the last ([c in S union O],[c>d]). Hence these terms are sums of rank-event weights and a boundary constant. E,LA,RA,EP are constants given the four ranks and n.

For either threshold t=a,d and its anchored pair table, excluding pairs incident to t, the number of ascending pairs below t is #nonstarts with rank<t; ascending pairs above t are #nonclosers with rank>t. Descending pairs below t are #closers with rank<t minus [d<t]; descending pairs above t are #starts with rank>t minus [a>t]. These endpoint subtractions hold for either t since equality never contributes. The two crossing counts follow by subtracting both same-side counts from the total ascending and descending pairs, themselves n-r and r-1 minus the one incident edge of appropriate orientation. Thus arbitrary LB/RB weights also are a sum of event increments plus a constant. All H has this additive form, independent of digits. The 44 raw grouped columns have rank 28 on S4/S5, exactly the all-order dimension by A104; the row-span checker verifies it.

At rank x with h active, choose type K_x, compute its new h and boundary digit interval I_x from Section 2; multiply the current polynomial by q^((x-1)[start]+event_increment+l_x)[width_x]. Reject inconsistent intervals, and retain h=0 after n. Multiplying by the boundary constant gives the exact histogram for prescribed a,b,c,d. Sum over their n(n-1)(n-2)(n-3) distinct choices. For fixed tables, partial exponents lie in an interval of O_W(n^2) integer scores. Each q-integer convolution uses a sliding sum, O_W(n^2) additions per transition; n ranks and O(n) height states give O_W(n^4) per quadruple, hence O_W(n^8) overall. Evaluating at fixed nonzero q instead is O_W(n^2) per quadruple, O_W(n^6) overall using precomputed powers and q-integers. These are arithmetic counts, not bit-complexity bounds. Rational coefficients can be handled after clearing a fixed common denominator; real coefficient formal weights yield the same path identity, but the stated histogram complexity uses discrete integral scores.

## 6. Reproduction and scope

[Rank digit transfer](../sims/rank_digit_transfer_agent124.py) PASS all 46,224 histories S4..S8, their literal MAK score and exact conditional histograms for every four-marker fibre; independently PASS the same 46,224 signed arbitrary grouped-table scores and full four-marker histograms with deterministic seed 1244169. [Rational certificate](../sims/run_event_rigidity_agent124.py) PASS 5904 literal permutations and all exact row-span and candidate checks, no numerical linear algebra. [Lean core](../sims/RunEventRigidity124.lean) PASS ten arithmetic declarations under Lean 4.36.0-rc2 --error=hasSorry, standard axioms only. These cover q-integer recurrence arithmetic, source updates, interval translations, and the integral three-law equations; the combinatorial bijections, full real algebra, and finite rational row-span computation are proved analytically/executably, not claimed end-to-end formalized.

The five laws do not increase the catalogue: the stronger joint laws, necessary moment rigidity and the 28D polynomial-time histogram transfer are the contributions. In particular unconditional Mahonianity need not preserve any of these refinements (the existing 188 laws are far more numerous); do not apply the conditional tests as necessary gates for the unconditional residual macro shells. The next possible step is to remove the grouped triple restriction using rank growth with a bounded marked frontier, and to exploit the digit factorization for unconditional asymptotic or exact low-fibre constraints. Independent review and external priority remain pending.

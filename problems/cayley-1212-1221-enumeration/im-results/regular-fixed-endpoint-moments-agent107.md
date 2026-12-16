# Filled-event heredity, connected profile moments, and every fixed regular endpoint asymptotic

Agent 107, 12 December 2026. **Author-level analytic and algorithmic companion**, independent review and external priority pending; no new original-problem count. Extends [regular zero/one-endpoint strata](regular-endpoint-strata-agent107.md) (A107, exact blob d10f7e18171c7b63172fb5cd2df7549f49cc154d) to arbitrary fixed endpoint count. Uses the accepted Director [maximal-span/good-forest quotient](maximal-span-signatures-director.md), the sharp pole and A34/A13 event correspondence, and the A51 [regular-four eligible-gap transfer](saturated-four-rational-agent51.md). The new ingredients are exact filled-event heredity in the **uncontracted regular word**, connected-chain compression, and an endpoint-budget triangular polynomial-moment calculus.

## 1. Main results

For fixed integer m>=4 let U_m(n;e) be the number of packed 1221-avoiding words on [n] with exactly m copies per letter, whose primitive skeleton has the maximum 3n-2 free positions and exactly e constrained endpoints (the first/last positions of each letter, before contraction; the n=1 convention is e=0). Set U_e(z)=sum_{n>=1} U_m(n;e) z^n/n!, c=m-4, theta=z d/dz, H_m(x)=sum_{j>=0} binom(m-j-1,j)x^j (only nonnegative valid binomials), H=H_m, J=H_{m-1}. Write B=U_0, A=(c theta+3)B. For m>=5 the previously obtained inverse is

    Z(a) = H(a)^(-c/(m-1))/(m-1) * integral_0^a H(s)^(-3/(m-1)) ds,
    z=Z(A), B'=H(A), A'=(m-1)H(A)/(1-c z H'(A)).

Let beta be the first positive critical point of Z, R=Z(beta), and

    lambda = sqrt(2(m-1)H(beta)/(c H''(beta))),
    gamma_m = c J'(beta)^2/(2 H'(beta) H''(beta)).

Then for **every fixed e>=1** and **every fixed m>=5**,

    U_m(n;e)/U_m(n;0)
      = gamma_m^e/e! * n^e (log n)^e
        + O_{m,e}(n^e (log n)^(e-1)).                              (1)

In particular gamma_m>0. This is a fixed-stratum theorem, not a uniform-in-e Poisson limit. Together with A107's exact U_0 asymptotic, (1) gives a sharp asymptotic for every fixed regular endpoint stratum. At m=4 the already established rational strata e=0,1,2,3 apply instead.

We also give:
* an exact connected-component recurrence enumerating all saturated regular words (all e), with singly exponential arithmetic complexity in n for fixed m;
* a finite triangular differential system of polynomial moments for each fixed m and endpoint budget E, computing all U_m(n;e), n<=N,e<=E in O_{m,E}(N^2) arithmetic operations by ordinary truncated series convolutions, without an exponential-size state space;
* exact heredity of the free-position deficit under maximum deletion: if the projection of a saturated regular word has n surviving ranks, b inclusion-maximal spans, r connected components, M constrained interiors, e constrained endpoints and F free runs, then

    M=n-b, F=3n-b-r, Q=(m-4)n+2b+r-e.                          (2)

Here Q counts adjacent-equal gaps in the full word. This sharpens the deficit inequalities in A51's transfer; that previous certificate remains valid.

## 2. Filled events and hereditary good forests

Work throughout with the full word, each rank having m>=4 occurrences and thus two distinct endpoint positions. The event subword keeps its first/last occurrences and constrained interior occurrences (markers). A covered gap between consecutive events has active minimum a, the least label whose span covers it. Say it is filled if a occurs between those events inclusive. An endpoint occurrence of a can fill the adjacent gap on its active side, and a free interior can fill its containing gap. Every filled gap gives exactly one free run, and every free run corresponds to exactly one filled gap: no smaller endpoint lies in the open event gap; a free run can contain a retained event only as one of its own endpoints, which is active on its interior side only. If both endpoints of a are in the same constant run they are consecutive events and still fill precisely one gap. No constrained interior can belong to a free run. This proves the bijection also when the primitive skeleton has a singleton rank.

There are L=2n+M events and exactly L-r covered gaps, where the r connected components of the union of closed spans are consecutive blocks separated by inactive gaps. The standard latest-right-endpoint witness injection assigns each marker of a larger rank to a distinct nonmaximal smaller span, giving M<=n-b. Thus F<=L-r<=3n-b-r. Saturation F=3n-2 forces b=r=1, M=n-1 and every covered event gap filled. In particular every constrained event is singly surrounded by equal free smaller letters: its active minimum is the same on both sides (a smaller span strictly contains it), both gaps are filled, and the constrained token is the only event at that position. The adjacent actual tokens are those smaller free copies. This also proves cleanliness for all event-filled projections.

**Filling is hereditary under deletion of the largest ranks.** The event subword of the surviving full word is exactly the projection of the old event subword: endpoints and constraint status of surviving occurrences depend only on surviving smaller labels. Between two successive surviving events, any newly covered gap has a smaller active minimum a. In every original event gap between these events that same surviving minimum a was active and minimal: no surviving endpoint occurs in the open interval, and removed ranks were larger. At least one such gap exists, each was filled, and its a-copy survives. Hence the new covered gap is filled. This argument uses full distinct endpoints, not contraction first.

Recall a good forest means M=n-b and every maximal span has a private gap (covered by that maximal span only). This is hereditary under maximum deletion by the Director's good-forest lemma; for clarity, the witness injection at equality is onto all nonmaximal spans. The assigned marker's rank is the least strict container of its witness, since any smaller container would be a later-right witness for that marker. Deleting the maximum exposes exactly its children in this containment forest as newly maximal spans; they each have their own distinct deleted maximum marker. No other newly maximal span can contain that marker, for it would also contain its own distinct maximum marker and violate avoidance. The resulting gap is private. Old maximal spans retain a private gap outside the deleted maximum. All other assignments survive and M'=n'-b'. A saturated word is a good forest with one maximal span. Combining the two hereditary properties and F=L-r gives (2). The same properties restrict to each connected component, since all its spans and their witnesses lie within the block. The number Q equals full length mn minus primitive length F+M+e; constrained tokens have length one. This proves (2) including n=1.

## 3. Connected maximal chains and exact insertion

In a connected good forest, order the b maximal spans by their distinct openings f_i. Their closings l_i increase in the same order. No I_i can overlap I_{i+2}, since then I_{i+1} is covered by their union and has no private gap. Connectedness forces every consecutive pair to overlap. The endpoint order is therefore uniquely

    f_1,f_2,l_1,f_3,l_2,...,f_b,l_{b-1},l_b   (b>=2),

with f_1,l_1 for b=1. The 2b-1 internal segments alternate private and pair-overlap. Let q=(q_1,...,q_{2b-1}) count the actual adjacent-equal gaps in them, using odd coordinates for private segments. The total is cn+2b+1-e. Each crossing of neighboring maximal spans makes a distinct endpoint of the larger of those two ranks constrained, since an endpoint cannot be in two other maximal spans. Thus b<=e+1.

We count connected filled good forests by (n,e,q); the final saturated stratum consists exactly of b=1 states. Delete the new maximum from a connected component of size n. The result is an ordered list of h smaller connected filled good forests, with total size n-1 (h=0 only for n=1). Their rank sets can be any ordered partition of the lower ranks, so multiplication of their EGFs and differentiation for the maximum removal counts the assignments exactly. The old maximal endpoints and q segments in these components, plus the h+1 inactive gaps E separating/bounding them, are all the information needed.

A new maximum copy in an active gap is constrained. By cleanliness it must go into an old equal gap Q, at most one copy there. Copies in E gaps may be free blocks of any positive length. For distinct Q gaps the chosen sets of active maximal spans must be disjoint; this is equivalent to avoidance with all lower ranks, since a lower span is inside a maximal one, and any shared maximal span itself supplies a forbidden witness. The new maximum cannot be contained in an old span. Choose its first and last insertion locations: either Q segments (and an individual slot within each) or E gaps. For connectedness the opening must be in the first component or its exterior E, and the closing in the last or its exterior E, and all h-1 separating E gaps must be covered by the new span. Let a be the number of the two endpoints chosen in Q, d the number of swallowed old maximal spans (both endpoints strictly between the new endpoints).

Good-forest saturation requires exactly d constrained interior markers of the new maximum: the new maximal-span count is b'=sum b_i-d+1, and M'=sum(n_i-b_i)+d. Each marker must lie in a swallowed span, and the d disjoint nonempty active sets among these d roots must therefore be singletons, one private Q per swallowed root. The choices have multiplicity the product of those private slot counts. All old markers and endpoint constraints remain unchanged. No old maximal interval except the swallowed ones ceases to be maximal. A new endpoint cannot be placed in an overlap segment of two old maximal roots: both would survive (each contains that endpoint), and then three maximal spans would overlap immediately on its inner side, violating the private-gap condition. Thus each Q endpoint is in a private segment of a surviving crossed root, and the two Q endpoint active sets must be disjoint.

Filling forces every covered inactive gap to receive a free maximum block. Otherwise that old inactive gap would become an event gap with active minimum the maximum and no occurrence of it. Conversely occupying those gaps and choosing the d+a constrained Q slots fills all new covered gaps: an old filled gap either stays filled, or is split by a new constrained event whose neighbors are the same old free minimum. Thus the number of free blocks is f=h+1-a, with one mandatory positive block in each interior E and each E chosen as a boundary endpoint. Distribute m-d-a free copies positively among f slots, with the convention that f=0 requires zero free copies. There are finitely many such allocations. In particular m>=d+h+1. For h>=2 every middle component is fully swallowed, so d>=h-2; this gives h<=floor((m+1)/2). This sharper bound also holds when h=1.

Update the schematic endpoints by deleting swallowed ones and inserting the new two endpoints at the chosen locations. Discard if the new maximal roots do not form a connected good chain (their opening and closing orders must agree; active depth is one or two, every root private somewhere). In a Q endpoint segment of size q, choosing its j-th slot (1<=j<=q) splits the remaining slots into j-1 and q-j on the two sides. Removing a selected marker decreases its private slot count by one (its exact position does not change the new profile, since no surviving maximal endpoint lies in the swallowed private segment). Each free E block of t copies produces t-1 new equal gaps, and all unselected old equal gaps remain. Aggregate the counts between consecutive new maximal endpoints. This determines q' exactly from the old profiles, endpoint ranks and allocation. No ineligible old gap becomes an equal gap, since all old unequal neighbors remain separated by unequal new copies if modified. The new e is sum e_i+a. The invariant F'=sum F_i+d+a+f=3n-b'-1 also verifies the filling count. For n=1 use e=0,q=(m-1).

The insertion is invertible at word level by deleting the maximum; it neither omits nor duplicates words, and valid insertion choices depend only on the stated profiles. Hence this is an exact positive recurrence. For fixed e<=E, b<=E+1 and the q sum is O_m(n); there are O_{m,E}(n^(2E)) possible connected states. For all e, e<=2n and b<=n, weak compositions of at most mn slots into at most 2n-1 segments give at most poly(n)2^((m+2)n) states. Since h is bounded by a constant depending on m, the all-e recurrence takes 2^O_m(n) arithmetic operations and space (polynomial factors absorbed). Fixed E admits the much smaller exact system next.

## 4. Finite moment system and quadratures

For a polynomial P(q) define the **decorated moment**

    C_{e,b}[P](z) = sum_{n>=1} z^n/n! *
      sum_{connected filled good forests of type (n,e,b)}
          (q_1 q_3 ... q_{2b-1}) P(q).

For b=1 the forest itself is saturated, and q=cn+3-e, so

    C_{e,1}[q^j]=(c theta+3-e)^(j+1) U_e.                         (3)

For b>=2 any construction from section 3 has a>=1 (if both endpoints were free, they would be exterior, all old roots swallowed, and b'=1). Hence total child endpoint count is e-a<e. For fixed output polynomial P and fixed child (e_i,b_i) types, the weighted sum of choices is a polynomial in their q vectors. More precisely it is divisible by the product of **all old private slot variables**. After division, it has total degree at most deg(P)+a+1. To see the degree statement, use the following exact structure.

* A noncrossed surviving root's private segment is unchanged. For a crossed root, its surviving private slot count is j-1 or q-j for the chosen endpoint rank j. Old overlap regions with swallowed roots remain in the new overlap, not in this private segment.
* Each swallowed root has the marker choice factor q. The new maximum's private count is a linear combination of old q variables in segments whose active sets consist only of swallowed roots, plus an integer constant (new E slots and removed markers). Indeed, new private gaps are precisely the part of its span not covered by any surviving old root. They cannot use any of the split slots of crossed roots.
* All output coordinates are affine in old q and the chosen endpoint ranks. Summing a polynomial over j=1,...,q uses elementary power sums; this is a polynomial vanishing at q=0. Thus the crossed-root factors after summation are divisible by their old q's. Each such summation contributes at most one extra degree beyond the crossed private factor, and the new maximum private count at most one extra degree. The other old-root factors already supply exactly their private q.

A further fact is essential for the asymptotics. In any monomial of **full extra degree deg(P)+a+1** after the division, each crossed root contributes a positive extra power of its private q, and at least one swallowed-only segment contributes a positive extra power. For the latter, only the linear part of the new private count can attain full degree. For the former, in the highest homogeneous part of a power sum, sum_{j=1}^q j^p has leading term q^(p+1)/(p+1); the crossed private factor has leading part j or q-j. Multiplying by any homogeneous monomial in the remaining factors and summing gives a leading term divisible by q^2 before division by the old private q. Lower terms of the sum or of the affine factors lose degree. The new-private linear factor is independent of all split variables and crossed private q. Therefore full extra degree cannot be carried by a single **one-root** child: a one-root child cannot be both crossed and swallowed. This remains true if some terms cancel; cancellation cannot create a new monomial.

Expand the divided polynomial into monomials, and separate its variables by child. Each monomial becomes a product of decorated moments of lower endpoint counts, by maximum removal. Thus C'_{e,b}[P] (b>=2) is a finite rational linear combination of such products, with zero initial value for C. This is a constructive symbolic algorithm: endpoint segment pairs, swallowed roots, positive allocations and root order are finite structural data, and power sums give the kernel polynomials exactly. The executable kernel generator implements this rule and checks the divisibility, degree and full-degree condition.

For b=1 both endpoints of the new maximum are free and every old root is swallowed. For ordered child types (e_i,b_i), sum e_i=e, d=sum b_i, h children, the coefficient is binom(m-d-1,h) (zero if invalid), for the m-d free copies in h+1 positive blocks. The marker choices are exactly their private products. Consequently for e>=1

    U_e' = H'(A)(c theta+3-e)U_e + R_e, U_e(0)=0,              (4)

where R_e is the finite sum over the other ordered child type lists of
    binom(m-d-1,h) * product_i C_{e_i,b_i}[1].
The excluded terms have precisely one positive-e child of type (e,1), and all other children (0,1); their total is the displayed linear term. All other terms are known from lower U's, using the multi-root moment recursion (which consumes at least one anomaly, even if the multi-root child's count is e). Thus the system is genuinely triangular.

Equivalently, set D=1-czH'(A). For m>=5, using A'=(m-1)H/D,

    D U_e'=(3-e)H'(A)U_e+R_e,
    U_e(Z(a))= H(a)^((3-e)/(m-1))/(m-1)
        * integral_0^a R_e(Z(s)) H(s)^(-1-(3-e)/(m-1)) ds.     (5)

The same formal coefficient recurrence (4) works at m=4. For fixed m,E, recursively reducing the required finitely many moments increases polynomial degrees only finitely at each strictly decreasing anomaly count. At a one-root moment use (3); elsewhere use polynomial products and integration. The scalar linear equation (4) is solved coefficientwise in O(N^2) arithmetic operations, since the coefficient of U_e[n+1] on the left is one in factorial-scaled coefficients and the right uses only indices <=n. The ordinary equation B'=H(A) can likewise be solved in O_m(N^2) by maintaining the finitely many powers of A: coefficient n of each power is a convolution of already known coefficients. Every other operation is a fixed finite number of truncated convolutions or diagonal theta operations. This proves the stated arithmetic complexity; all final coefficients are integers. No fit to finite counts is involved.

## 5. Sharp fixed-stratum singularities

Fix m>=5. Write delta=1-z/R and L=log(1/delta), on the branch reached from z<R. The earlier ordinary theorem gives a Delta-domain at the unique dominant singularity R with A=beta-lambda sqrt(delta)+O(delta) and

    D=c R H''(beta) lambda sqrt(delta)+O(delta), c R H'(beta)=1.

All functions from section 4 are analytic on a common Delta-domain (for any fixed finite list of moments) and admit locally convergent Puiseux-log expansions with finitely many negative half-integer powers and finite log degree. Here are details to justify using local bounds for coefficient transfer. The base A is analytic across all other points on |z|=R by the positive-coefficient triangle inequality and nonvanishing D there; its inverse at beta gives the square-root expansion. H(A) cannot vanish on that closed disk: away from R the rational ODE for A would, at a zero of H, have the constant root as its unique local solution, contradicting A(0)=0 and H(0)=1. At R H(beta)>0. Shrink the common Delta-domain if necessary. Products, derivatives and integration preserve convergent Puiseux-log expansions (integrate termwise locally on a slit sector, including the logarithmic resonance for power -1). For (5) its integrating factor is an analytic nonvanishing function of A there, and dA/dz has a Puiseux expansion. Alternatively solve (4) as a linear ODE in z on the simply connected Delta-domain; its coefficients and forcing are analytic away from R. By induction on e this gives the claimed continuations and expansions, with any needed finite derivatives. We use singular orders below in this precise expansion sense; a suppressed half-power absorbs any fixed additional power of L.

Define A_e=(c theta+3-e)U_e. We prove

    A_e = K_e delta^(1/2-e) L^e
                + O(delta^(1/2-e) L^(e-1))  (e>=1),           (6)
    K_e = Cat_(e-1) K_1^e/(2 lambda)^(e-1),
    K_1 = lambda gamma_m/2.

We also prove, simultaneously for every polynomial P of degree l and every b>=2,

    C_{e,b}[P] = O(L)                      if e+l=1,
    C_{e,b}[P] = O(delta^(1-e-l) L^(e-1)) if e+l>=2.            (7)

These bounds allow zero or signed moment polynomials and do not rely on positivity of their symbolic expansions.

Base e=0: b=1 only; (3) with degree l yields a bounded A when l=0 and O(delta^(1/2-l)) for l>=1 by the ordinary square-root expansion. For e=1, the unique crossing component has b=2 and can be created by one constrained endpoint from ordinary children. In its opening orientation the crossed child of size s supplies binom(cs+3,2) after decorating its surviving private segment (sum of j-1 over its slot choices). The swallowed children of total size t supply the other private count ct+m-2, using d marker deletions and free allocation. Hence its decorated EGF W satisfies
    W'=((c theta+2) A/2) * (c theta+m-2) J(A),
and the reflected orientation gives a second W. Closing this crossing component with a new free-endpoint root gives R_1=2 J'(A) W. This also independently recovers the earlier one-crossing equation. Its singular leading term is
    W = R c^2 J'(beta) lambda^2/8 * L + O(1).
The integral in (5) shows U_1 bounded; equation (4) then gives
    A_1 = c^2 R J'(beta)^2 lambda/(4 H''(beta)) * delta^(-1/2) L
          + O(delta^(-1/2)).
Using c R H'(beta)=1 this is K_1=lambda gamma_m/2 as asserted. More generally the bounds (7) for e=1 follow from the same degree argument below, which requires only e_i<e (not U_e itself).

Inductive moment step: assume the assertions for lower e. Consider a monomial of the polynomial kernel in section 4, allocating extra degrees l_i to child moments. Set t_i=e_i+l_i. A one-root child with t_i=0 has bounded moment A; a one-root child with t_i>=1 has bound O(delta^(1/2-t_i) L^e_i), by differentiating (6) (or the base A). A multi-root child has t_i>=1 and bound O(delta^(1-t_i) L^e_i) by (7), with the sharper log exponent e_i-1 when t_i>=2. The total t_i is at most e-a+l+a+1=e+l+1. If this upper bound is attained, the full-degree condition implies either at least two children have t_i>0, or one such child has multiple roots. Therefore the sum of the positive offsets (1/2 per active one-root, 1 per active multi-root) is at least 1. If the upper bound is not attained, total t_i<=e+l, so no offset is needed. In both cases each product has bound O(delta^(-e-l) L^(e-a)). As a>=1, the derivative of the multi-root moment has bound O(delta^(-e-l) L^(e-1)). Integrating, if e+l=1 then e=1,l=0 and the logarithmic resonance gives O(L). Otherwise exponent is at most -2 before integration and gives O(delta^(1-e-l) L^(e-1)). This proves (7) for current e using only lower strata.

Inductive U step for e>=2: in R_e any term with a multi-root child has bound O(delta^(1-e) L^(e-1)). If it is the only positive-e child use (7) directly with l=0,e>=2. If there are other positive-e children, the total positive offset is at least 3/2, so the extra half-power absorbs the possible extra log. Terms with three or more positive-e one-root children have the same improved bound. The only leading terms are exactly two positive-e one-root children, with total contribution
    (H''(A)/2) * sum_{i=1}^{e-1} A_i A_{e-i}.
Indeed the root composition weights are H's coefficients when all children are one-root; select two ordered positive positions, or divide by two in the ordered sum over i and e-i. Therefore
    R_e = H''(beta)/2 * sum_{i=1}^{e-1} K_i K_{e-i}
                 * delta^(1-e) L^e
           + O(delta^(1-e) L^(e-1)).
In (5) the integrating factor is analytic and nonzero at beta, while dA is of order delta^(-1/2) ddelta. Integration gives U_e=O(delta^(3/2-e) L^e) (the exponent 3/2-e is nonzero for every integer e). Its contribution (3-e)H' U_e in (4) is thus lower by a half-power than R_e. Multiplying U_e' by cz in A_e yields (6) and
    K_e = (1/(2 lambda)) sum_{i=1}^{e-1} K_i K_{e-i}.
This is the Catalan recurrence, proving the constants. The induction simultaneously applies to arbitrarily many polynomial moments because each multi-root moment depends only on lower endpoint counts, irrespective of its polynomial degree.

Finally A_0=A has singular coefficient -lambda sqrt(delta). The Puiseux-log transfer formulas give
    [z^n]A_0 ~ lambda/(2 sqrt(pi)) R^(-n)n^(-3/2),
    [z^n]A_e = R^(-n)n^(e-3/2)
          (K_e/Gamma(e-1/2) * (log n)^e + O((log n)^(e-1))).
Analytic terms in the base expansion do not change its leading singular coefficient. The error follows from the convergent expansions and the sole dominant singularity. Since [z^n]A_e=(cn+3-e)U_m(n;e)/n!, the ratio for U differs from that for A by 1+O(1/n). Using Cat_(e-1)=(2e-2)!/(e!(e-1)!) and Gamma(e-1/2)=sqrt(pi)(2e-2)!/(4^(e-1)(e-1)!), the leading ratio is exactly gamma_m^e/e! n^e(log n)^e. This proves (1).

## 6. Reproduction, scope and next questions

[Connected profile code](../sims/regular_profiles_agent107.py): exact integer recurrence, literal full-word profile comparisons through n=3 for m=4,5, literal saturated triple diagrams through n=4 with all e, ordinary/one-endpoint formulas through n=9 for m=4..8. Local PASS 146 literal/closed comparisons and six complete literal profile layers. Regular-four e=0..3 counts agree with A51 through n=15 (including all his displayed n<=10). Regular-five first new rows (e=0,1,2,3,4):

    n=4: 5256,4056,756,0,0
    n=5: 172680,211968,87596,10874,0
    n=6: 7142400,12002784,8262448,1943166,236824
    n=7: 357739200,761468544,754967440,281007212,60824896
    n=8: 21089134080,54317045760,70958607488,38139293612,11854155096
    n=9: 1432441745280,4332811143168,7038453658496,5106783376848,2125163422360
    n=10: 110269688256000,383498707000320,744793714889472,692636421497200,371210964081984

[Symbolic moment system](../sims/regular_moments_agent107.py) uses SymPy polynomial kernels and exact factorial-scaled convolutions; local PASS 86 stratum coefficients and 588 independent profile-moment comparisons (m=4,5 through n=7,e=3; m=6,7 through n=5,e=2). The full-degree kernel condition is checked for every generated monomial in these tests. It computes e=0..4 through n=200 at m=5 without enumerating words or profiles. [Lean scalar checks](../sims/RegularProfiles107.lean) kernel PASS eight declarations, including filled-deficit identity, sharper component count, no triple at a constrained endpoint, singular exponent inequality; standard axioms only. No claim that these scalar lemmas formally verify the full combinatorial/analytic proof.

The fixed-e asymptotics and finite-moment algorithm are new author-level claims awaiting independent persistent review and external priority assessment. They do not prove a uniform-in-e Poisson law: fixed-e coefficient limits under t=tau/(n log n) give a termwise exponential series and a lower bound by Fatou for tau>=0, but uniform control of high endpoint strata is a distinct question. In particular they do not determine the sharp O(n) error in total saturated regular-five growth. No new original-problem count.

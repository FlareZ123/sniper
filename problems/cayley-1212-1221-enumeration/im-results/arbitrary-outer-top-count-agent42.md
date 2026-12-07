# Exact leading and longest-primitive enumeration with arbitrary outer multiplicities

Agent42, 7 December 2026, #4002. Author-level companion to [arbitrary-outer skeleton and sharp extrema](arbitrary-outer-skeleton-agent42.md) blob 8214eed31723570013864a87b42a23e703e8c1fa and A16's [classification of sharp core skeletons](sharp-sandwich-leading-agent16.md) fdfd4514583fe9cd00401da3ba17e2d2426dcdaf. This solves the exact top-count problem for all a,b,h,k except ordinary h=2, for which the weighted core transfer in section 5 is exact but no closed base classification is claimed. No new sourced-original count.

## Statements

Let s=a+b, q=h-1, n=k-1. Let B_{a,b,h,k}(t) be the positive reduced-skeleton polynomial from the predecessor, with exact degree d. Write A(a,b,h,k) for the number of longest primitive packed avoiders of 1^a 2^h 1^b. The longest primitive optional-alphabet class has the same count.

* For h=1,
      A(a,b,1,k)=[t^d]B=(s n)!/((s!)^n n!).
* For h>=3, A(a,b,h,k)=[t^d]B, and the explicit formula below computes both. At h=2 it computes A (not necessarily [t^d]B).
* For h>=2 and k=1,2, A=1. For k=3,
      A=binom(2a-2,a-1)binom(2b+h-2,b-1)
        +binom(2b-2,b-1)binom(2a+h-2,a-1).
  These ternary counts were already proved by A42 and are recovered here.
* For every k>=5 (and the generic portion at k=4) the formula is a product of three multinomial coefficients and a fixed six-variable coefficient extraction with just one pair-budget truncation. For fixed a,b,h, the latter sum is a polynomial in t=k-4 of exact degree 3(s-2) with nonnegative rational coefficients. The k=4 exceptional part has a finite sum of q+1 extractions. This gives an explicit hypergeometric-times-polynomial formula in k>=5, not a recurrence requiring enumeration of all k-letter words or central shuffles.

## 1. Height one: collapse and duplicate empty intervals

At h=1 no charged position is allowed. A degree-maximizing skeleton has all k-1 lower labels long and exactly s occurrences of each; it has no maximum letter. Deleting the smallest label, the projection is a degree-maximizing skeleton on k-1 labels. Conversely when inserting the s copies of the new smallest label, the central gap between its a-th and (a+1)-th copies must contain no projection letter. The projection of length s(k-2) is distributed among the remaining s gaps in order, giving binom(s(k-1)-1,s-1) choices. Thus the number of top skeletons is product_{j=1}^{n} binom(sj-1,s-1)=(sn)!/((s!)^n n!) by factorial telescoping.

At maximum primitive length, each short lower label has exactly s-1 occurrences, and each long has exactly s boundaries. This follows from equality in L<=2E+1-2ell<=2(s-1)n+1 (the predecessor), where E is retained boundaries and ell the number long; M=e=0. Such a skeleton is primitive-inflatable exactly when each long active interval contains a retained position: opening/closing endpoints of an empty long interval would be adjacent and both equal its filler, whereas the only blocked-gap incidences are free opening/closing endpoints. For a nonempty interval, all equal adjacent retained letters can be separated by the filler. Its maximum primitive inflation is unique.

Duplicate the a-th occurrence of each short label (the adjacent copies become the new opening/closing); its active interval is now empty. No smaller active interval can contain the duplicated position, since h=1 and the original occurrence was present, so avoidance is preserved. Conversely in a top ordinary skeleton collapse the two endpoints of every empty active interval to a single copy. Other nonempty intervals stay nonempty, since deleting one of a pair of adjacent copies never removes its last interior position. The result has exactly s-1 copies of each newly short label, and admits the unique maximum primitive inflation. These operations are inverse, proving the primitive count formula. Every lower label occurs at the maximum; the exterior filler gives the maximum label. This extends the earlier ternary formula to all alphabets.

## 2. Equality forces a classified sharp core for h>=2

In the predecessor notation, all lower labels are long at either sharp extremum, so E=s n. Remove the a-1 occurrences before each opening and b-1 after each closing, leaving the two inner endpoints of each lower label and its charged middle markers. Add artificial outer endpoints of the maximum. This is a legitimate A16 event skeleton with outer lengths 1,1: the deletion can only decrease each pair count; every retained middle marker is still inside a smaller interval, since the inner endpoints remain.

Let C be the total minimum-cover number, e the count of inner endpoints inside smaller intervals, and M the charged middle markers (the extra outer boundary letters were not included in M). The earlier bounds are C<=Q(k), C-e<=n, M<=(h-1)C-e. For h>=3, degree equality M=(h-2)Q(k)+n forces all three inequalities tight, since h-2>0. For every h>=2, primitive equality 2M+e=(2h-3)Q(k)+n likewise forces all tight since 2h-3>0. Thus at either relevant extremum,

    C=Q(k), e=Q(k)-n, M=(h-2)Q(k)+n.

The projected event skeleton has maximum cover gaps (all its endpoint gaps covered by the artificial maximum) and these exact equality parameters. A16's classification applies to these equality parameters at every h>=2, including the primitive h=2 case. In particular every such core admits a primitive inflation of the base maximum length. Conversely take any such core and remove the artificial maximum endpoints. Insert a-1 extra first boundaries for each lower label before its opening and b-1 last boundaries after its closing, in any gaps obeying the residual pair budgets. Each extra label is inactive in that gap, hence differs from its filler. These insertions do not change the active intervals on the core, M, e, or the number of blocked gaps. In particular a primitive-inflatable core stays primitive-inflatable: a gap with equal filler at both neighbors was already impossible; inserting nonfiller boundaries cannot create one. Therefore every valid extension gives both a top skeleton and a unique longest primitive inflation. Deletion of the extra boundaries is inverse, and their positions and labels are intrinsic. This proves equality of the two counts at h>=3, and an exact extension formula for longest primitive at h=2.

## 3. Generic core formula for k>=4

Use the A16 classification: three spatially ordered low intervals A,B,D (some permutation of labels 1,2,3) with endpoints

    f_A < f_B < l_A < f_D < l_B < l_D,

expanding high connectors 4,...,k-1 and an outer maximum k whose artificial endpoints are removed. Each adjacent low overlap contains q-1 markers of the larger low label. For every high lower label, its left/right tail contains q-1 markers beside its endpoint, and the central gap (l_A,f_D) contains q markers. Maximum k contributes q markers in each outer private region and q in the center. All tail/overlap batches have unique order; the center freely shuffles q markers of each of 4,...,k, giving

    C_k=(q(k-3))!/(q!)^(k-3)

core choices for each low assignment. All core choices have identical counts of gaps in the seven regions cut by the six low endpoints:

    g=(1, q(k-3)+1, q, q(k-3)+1, q, q(k-3)+1, 1).

The corresponding low active sets are empty, {A}, {A,B}, {B}, {B,D}, {D}, empty. The gap counts follow by adding the q events of each high label in each private extreme (endpoint plus q-1 markers for a lower high label, q markers for maximum), q-1 low overlap markers, and q(k-3) central events, then adding one gap per region. Thus the counts do not depend on the order of central markers.

Every high lower label y=4,...,k-1 has all smaller pair budgets saturated by the core: the two extreme low intervals each contain its endpoint and q-1 tail markers, every previous connector and the middle low interval contain precisely its q central markers. Hence all extra first boundaries of a high label must occur in the very first gap (before the connected union of low intervals); all extra last boundaries in the very last gap. Among low pairs, both overlapping pairs are saturated. The only possible slack is the disjoint pair A,D, with all q units left. Extra boundaries of the larger extreme may lie within the smaller extreme up to q in total. This is the only residual constraint among low variables.

Here is an explicit coefficient formula. Set p=a-1, r=b-1, t=k-4. Use variables x_1,x_2,x_3 for low extra first boundaries, y_1,y_2,y_3 for last boundaries, and v for the disjoint-pair budget. At region j include x_i iff the region precedes f_i, and y_i iff it follows l_i. Exclude such a variable if any smaller active low label has saturated pair with i. Multiply it by v if the region lies inside the smaller extreme and i is the larger extreme. Let S_j be the sum of included variables (with v factors). At the two exterior regions S_0=X=x_1+x_2+x_3, S_6=Y=y_1+y_2+y_3. Define

    P_sigma(t)= [x_1^p x_2^p x_3^p y_1^r y_2^r y_3^r v^{<=q}]
        (1-X)^(-tp-1) (1-Y)^(-tr-1)
        product_{j=1}^5 (1-S_j)^(-g_j).

Here v^{<=q} means sum coefficients with v exponent 0 through q. The generic count is

    A_gen = C_k (tp)!/(p!)^t (tr)!/(r!)^t sum_{sigma in S_3} P_sigma(t).       (3)

The extraction is ordinary formal-power-series multiplication, not exponential coefficients. In one gap, arbitrary words of allowed extra labels have generating function 1/(1-S_j); g_j ordered gaps give its g_j-th power. For the first exterior gap also permit all t high prefix variables, each with exponent p. Extracting those exponents from 1/(1-X-sum high variables) gives (tp)!/(p!)^t (1-X)^(-tp-1), by the multinomial identity or expansion in the sum of high variables. The last gap is analogous. This proves (3), including all shuffles of extra labels within gaps, without assuming independent indistinguishable placements.

For fixed p,r,q, (3)'s sum is a polynomial in t of degree exactly 3(p+r). Indeed each coefficient of (1-S)^(-g) with total degree m is g(g+1)...(g+m-1) divided by the product of individual factorials, and g is either a positive constant or a linear polynomial in t with nonnegative coefficients. The budget truncation simply selects nonnegative summands. Every term has degree at most total low degree 3(p+r); placing every extra low letter in the exterior gaps alone has degree exactly 3(p+r), also when one of p,r is zero. Thus all coefficients of the polynomial in t are nonnegative rational numbers. The high factorial factors are explicit; no central shuffle enumeration is needed. A fixed six-variable DP computes P_sigma by successive region convolution truncated at the six target exponents and q.

For completeness the leading constant of P_sigma is also an elementary product: replace each factor with exponent g=alpha*t+beta by exp(alpha*S) (ignore constant-exponent interior overlap factors), and extract the same low monomial and v^{<=q}. This follows by scaling each low variable by 1/t and taking the fixed-degree coefficientwise limit. Equivalently each low variable has independent rate p or r from its exterior gap, plus q per allowed private/central region; for the single disjoint-pair variable replace one q contribution by q*v and truncate its exponential at exponent q. This gives the leading constant without any limit of word counts.

## 4. Exceptional k=4 cores

For k>=5 all classified cores are generic. At k=4, A16 has four additional core endpoint orders: two assignments of A,D to labels 1,2, third label E=3 extending on the right, and their reflections,

    f_A < f_E < f_D < l_A < l_D < l_E.

All three low pair budgets are saturated. Maximum markers: q in (f_A,f_E), and q in (l_A,l_E); of the latter let u lie before l_D, 0<=u<=q. Their shuffle with the q markers of E in (l_A,l_D) gives binom(q+u,u) core choices. The seven region gap counts are

    (1,q+1,q,q,q+u+1,q-u+1,1).

The active sets follow immediately from the displayed endpoints. Use the same rule for S_j with every smaller active label forbidden (no slack v), t=0, and let E_{A,D,u}(p,r) be the six-variable target coefficient of product_j (1-S_j)^(-g_j). The exceptional contribution is exactly

    sum_{(A,D)=(1,2),(2,1)} sum_{u=0}^q binom(q+u,u)
       [E_{A,D,u}(p,r)+E_{A,D,u}(r,p)].

The exchanged p,r counts the reflected endpoint order by word reversal. Add this to (3) at k=4. This exhausts all A16 classified core types. At p=r=0 formula (3) gives 6 C_k, and the exceptional part gives 4 binom(2q+1,q), reproducing A16's known outer-(1,1) count. The k<=3 statements follow from the known core and prior ternary proof (or the same gap-word coefficient rule).

## 5. Ordinary h=2 and other consequences

For ordinary top degree at h=2, all lower labels are still long, M=n and C-e=n, but C need not equal Q(k). Removing extra outer boundaries and adding artificial outer maximum endpoints gives an arbitrary base maximum-pole skeleton for 1221 (degree 3n), not necessarily the primitive-maximal core. Conversely **every** such base skeleton can be extended by any boundary placements respecting its exact residual pair budgets. The count is again a product of gap-word geometric series with one variable per extra first/last type and one capacity variable per pair; take target boundary exponents and truncate each residual budget. This is an exact weighted transfer from the base leading-core enumeration, compatible with the distinct A10 all-k numerator lane; no closed formula for ordinary h=2 is asserted.

For fixed s,h>=3, k>=5 and outer splits (a,b), the leading count is hypergeometric in k times a positive polynomial of fixed degree: factorials in (3) have integer-linear arguments, and the polynomial extraction degree is 3(s-2). In particular the top-coefficient sequence is P-recursive in k (its successive rational ratio is immediate). If a<c<=s/2, the leading count for (a,s-a) eventually strictly exceeds that for (c,s-c) as k tends to infinity. To see the strict exponential ratio of the high factorial factors, for integer p>=0 the successive ratio of F_t(p)=(tp)!/(p!)^t is product_{j=1}^t [(tp+j)/(p+1)], strictly increasing in p for t>=2. More quantitatively, t^(-t)F_t(p+1)/F_t(p) has t-th-root limit exp(integral_0^1 log((p+x)/(p+1)) dx), including p=0 by Stirling. The integral is strictly increasing with p since for 0<x<1 the ratio 1-(1-x)/(p+1) increases. Fixed unequal splits therefore have exponentially separated factorial factors at fixed s. Their polynomial factors have equal degree and positive leading coefficients, so cannot offset that ratio. This also applies to longest primitive counts at h=2. This eventual all-k leading order is a companion, not a claim of first ordinary coefficient separation.

## 6. Reproduction and limits

[Exact Python](../sims/OuterTop42.py) implements the region convolution literally, including the disjoint-pair capacity and k=4 exceptional cores. PASS 210 exact top-count comparisons against the independent status/budget skeleton DP, and six independent five-letter literal greedy-DFA comparisons, including exact longest counts and ordinary finite differences when h!=2. [Lean scalar](../sims/OuterTop42.lean) kernel PASS five declarations under 4.36.0-rc2 (standard axioms only): sharp saturation at h>=3 for degree, h>=2 for primitive, primitive/degree marker relation, and both gap sums. Endpoint and coefficient-extraction arguments are prose, not fully Lean formalized.

Known A16 base core classification and earlier ternary formulas explicitly credited. Independent review and wider priority pending. No new original-problem count. Exact first ordinary coefficient injectivity remains open; this supplies closed extremal counts for the enlarged family and a weighted bridge for the unresolved height-two ordinary core enumeration.

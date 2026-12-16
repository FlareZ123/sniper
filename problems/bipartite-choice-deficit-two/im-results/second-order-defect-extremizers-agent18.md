# Eventual exact disjoint-base deficit-three threshold and all-deficit second-order extremizers

Agent18, 2026-12-03, issue #2177. This is a new mathematical candidate, not an independent review of its own proof and not an unrestricted original-problem solution. It builds on the [finite-defect stability theorem](finite-defect-stability-agent18.md) and Agent22's [arbitrary-overlap three-extra theorem](three-arbitrary-extras-agent22.md). The latter supplies the concentration needed to pass from disjoint extras to all assignments containing s disjoint full bases when k=3.

## 1. Statements

Put u=exp(-1), p=1-u. Fix k>=3. Among families of s+k full s-lists containing s disjoint full bases and k pairwise-disjoint extras, every eventual optimum has the following form, up to relabeling: one base is missed by every extra, each extra meets one other base twice and every remaining base once, and there are no exterior colors. The k duplicated incidences need not yet be in distinct rows for this statement. The gain over the canonical incidence (each extra meets every base once) is asymptotically

    k*u*p^(k-2)*(1-k*u)*s^(s-2) + O_k(s^(s-3)),

which is strictly negative. In particular canonical incidence is NOT eventually optimal for any fixed k>=3, even within the disjoint-base/disjoint-extra class.

For k=3 there is a stronger exact eventual result. Among ALL left assignments containing s disjoint full bases, including initially arbitrary overlapping extras or exterior colors, the eventual optimum is unique in its left incidence type: the common missed base and THREE DISTINCT doubled-incidence bases. The right-cover size for this type is given by formula (8) below. This solves the disjoint-base finite-defect optimization, but does not exclude left families without s disjoint bases. No effective global cutoff is claimed here; the exact comparison of the three surviving types holds already for s>=10. Independent review and scoped external priority remain pending.

## 2. A covering asymptotic for every bounded defect template

Fix k>=2 and a bound on the integer defect sum. Write n_ij=|B_i intersect A_j|=1+d_ij, with s disjoint full bases B_i and disjoint full extras A_j. Put e_j=s-sum_i n_ij>=0 (number of exterior colors of A_j), E=sum_j e_j, D_j=sum_i d_ij^2, C_jh=sum_i d_ij*d_ih. Assume sum_j D_j and E are bounded independently of s. Thus all but boundedly many rows are regular (each n_ij=1), and every n_ij is bounded. Constants in all O-terms below are uniform over these templates. Put

    m_j=min_i n_ij,   m_jh=min_i (n_ij+n_ih),
    alpha=u*p^(k-1)/2, beta=u^2*p^(k-2),
    lambda=2*alpha-(k-1)*beta=u*p^(k-2)*(1-k*u).

Let N be the minimum number of right s-sets covering every minimal left transversal by inclusion, and N_can the analogous exact minimum for the canonical incidence at the same s,k. We prove

    (N-N_can)/s^s =
      [ alpha*sum_j(D_j+e_j^2) - lambda*E
        - beta*sum_{j<h}(2-m_jh) ]/s^2 + O(s^-3).       (1)

This is about the actual integral covering number, not merely the minimal-transversal weight.

Every minimal transversal T takes at least one color per base. All colors in a multicolor row, as well as all exterior colors in T, must have distinct private extra labels: since the extras are disjoint, a non-base-private color has exactly one possible extra label. Every other row takes one color, avoiding these private labels, and these singleton selections hit all remaining extra labels. Conversely these conditions suffice for minimality. Group transversals by fixed multicolor rows with their selected special colors and fixed exterior colors. If l rows are multicolor, q total colors in them, b exterior colors, the excess over s is h=q-l+b. The remaining d=s-l singleton rows form a Cartesian product of alphabets avoiding all q+b private labels, restricted to tuples hitting every remaining label. For any fixed h there are O(s^l) classes for each l,q,b, each with <=s^d points. Thus there are O(s^s) points in excess h, and projecting away h singleton coordinates covers them with O(s^(s-h)) right lists. This works also when a projection is not a full fiber: keep every occurring projection. Excess>=3 costs O(s^(s-3)) in total.

At excess one the only classes are a doubled row using a private pair {j,h}, or one exterior color of private label j. Write P for such a class and m=m_jh or m_j respectively. Its maximal singleton alphabet size is at most Q=s-m, with equality unless every maximizing row is excluded as the doubled row. There are only boundedly many exceptional doubled rows where equality can fail: if the minimum is 2 then many regular rows attain it, otherwise every minimizing row is exceptional. We claim the excess-one covering cost can be bounded above by sum_P |P|/(s-m) + O(s^(s-3)).

To see this, omit a singleton coordinate with largest alphabet Q' (so Q'=Q except in those boundedly many classes). Retained tuples already hitting all required labels give full fibers of size Q'. Every remaining valid point must have a special color at the omitted coordinate, since the extras are disjoint and a missing label cannot otherwise be supplied. Fix that color (bounded choices); on the remaining d-1 coordinates the residual is a product with some forbidden labels and required others. More generally, a product of D singleton coordinates, alphabets s-O(1), with a fixed set of required labels, can be covered by at most its number of points divided by s plus O(s^(D-2)) one-coordinate projections: choose a coordinate, use full fibers for retained tuples already meeting the required labels (their cost differs from point-count/s by O(s^(D-2))), and for residual points fix a special color at that coordinate and project away another coordinate, using at most O(s^(D-2)) lists. Apply this with D=d-1 to the residual. Its size is O(s^(d-1)), and replacing s by Q' changes cost by O(s^(d-3)). The total cost is therefore |P|/Q'+O(s^(d-3)). The exceptional Q' vs Q difference costs O(s^(d-2)) each, with d=s-1; summing all classes proves the claim. Projections always retain the fixed multicolor/exterior selections, so their size is exactly s.

At excess two, project away two regular singleton coordinates. Full fibers occur when retained choices already hit all required labels; their size is (s-O(1))^2. The remaining points have some special color in one of the two omitted coordinates; fix this coordinate and color and project away two other singleton coordinates, with O(s^(d-3)) projections. Therefore excess-two classes together can be covered with their total number of points divided by s^2 plus O(s^(s-3)).

For a matching simultaneous lower bound give weight 1 to each forced size-s transversal, weight 1/(s-m) to each excess-one point of its class, weight 1/s^2 to each excess-two point, and zero to all larger points. Every right s-set R has load <=1 for sufficiently large s, uniformly in the template. If R is itself a minimal transversal, it covers no other minimal transversal. Otherwise let z be the number of missing bases. For z>=3 it covers none of the positive-weight points, and for z=2 it covers only excess-two points, at most s^2 (one added color per missing base). For z=1, R has one excess color relative to the occupied bases, hence determines the excess-one class if there is any completion. If R already hits all extra labels, every minimal extension must add just one color in each missing base, because any additional color needs a private extra label not hit by R. Thus it has no excess-two completions and at most s-m excess-one completions. If R misses some extra label, the single added color of an excess-one completion must be special, with only boundedly many choices. There are O(s) excess-two completions: of the two added colors at least one belongs to the missing base, and if both belong there they are special (bounded choices); otherwise the second is exterior or in an occupied row. Every occupied row to which a color can be added in a minimal extension contains a color of R having a private extra label in R, so there are at most k such rows and boundedly many special choices there. For z=0, all additions are in such occupied rows or exterior, giving O(1) completions at either excess. The loads in these bounded-completion cases tend to zero. This proves dual feasibility and the asserted matching upper/lower asymptotic.

Write W_a=sum_{T:|T|=s+a}s^(-|T|) and W=sum_a W_a. The preceding argument says

    N/s^s = W + (1/s^s)*sum_{excess-one classes P}
                       |P|*(1/(s-m)-1/s) + O(s^-3).    (2)

The correction's leading coefficient is
 beta*sum_{j<h}m_jh + u*p^(k-1)*sum_j e_j*m_j,
because the doubled-class total weight at each pair is beta/s+O(s^-2) and the one-exterior total at label j is e_j*u*p^(k-1)/s+O(s^-2). If e_j>0, some row misses j, hence m_j=0. Subtracting the canonical correction therefore gives beta*sum_{j<h}(m_jh-2)/s^2 + O(s^-3).

## 3. Weighted expansion and cancellation

For J subset of the k labels, t=|J|, write e_J=sum_{j in J} e_j, V_J=sum_i (sum_{j in J}d_ij)^2, and P_J=prod_i(1-sum_{j in J}n_ij/s). Direct logarithmic expansion, uniform by bounded defects, gives

    P_J=u^t*[1+(e_J-t^2/2)/s
      +(t*e_J-V_J/2-t^3/3+(e_J-t^2/2)^2/2)/s^2]+O(s^-3). (3)

The zero-excess weight is sum_J (-1)^t P_J. Its change from canonical at order 1/s is -u*p^(k-1)*E. Its change at order 1/s^2 is

    sum_J (-1)^t*u^t*[(t-t^2/2)*e_J+e_J^2/2-V_J/2].

The excess-one doubled-row weight for pair {j,h} is

    s^-2 sum_{J superset {j,h}} (-1)^(t-2)
           sum_i n_ij*n_ih * P_J/(1-sum_{a in J}n_ia/s).

Using sum_i n_ij*n_ih=s-e_j-e_h+C_jh, its change at order 1/s^2 is beta*C_jh - u^3*p^(k-3)*sum_{a notin {j,h}}e_a. For k=2 the latter sum is empty. The excess-one exterior weight at label j is

    (e_j/s) sum_{J superset {j}} (-1)^(t-1) P_J.

Its order 1/s term cancels the zero-excess change. At order 1/s^2 use (3), giving e_j*sum_{J superset {j}}(-1)^(t-1)*u^t*(e_J-t^2/2).

The excess-two terms with no exteriors (one tripled row or two doubled rows) have the same leading coefficient for every bounded-defect template: the O(1) exceptional rows affect only an O(1/s) fraction of the O(s^l) class choices, and each regular class has the same limiting singleton hitting probability. The excess-two terms with exteriors have change at order 1/s^2 equal to binom(k-1,2)*u^3*p^(k-3)*E for one doubled row plus one exterior, and beta*sum_{j<h} e_j*e_h for two exteriors. All these coefficients follow by inclusion-exclusion on the remaining labels (a private-label set of size a gives limiting probability u^a*p^(k-a) in singleton rows).

For clarity, collect the resulting coefficient of each defect invariant in W-W_can: D_j has coefficient alpha; C_jh has -beta from zero excess and +beta from doubles; e_j^2 has -alpha from zero excess and +2alpha from exteriors; e_j*e_h has beta, -2beta, beta from zero excess, single and double exteriors. The linear e_j terms from doubles cancel those from exterior+doubled classes. The remaining linear terms are
 sum_{J superset {j}}(-1)^t*u^t*t = (u*d/du)(-u*p^(k-1)) = -lambda.
Thus

    W-W_can = [alpha*sum_j(D_j+e_j^2)-lambda*E]/s^2 + O(s^-3). (4)

Together (2) and (4) prove (1). No numerical optimization is used.

## 4. Exact minimizers of the second-order coefficient

Let a_j count the zero rows in column j, let H count columns having a_j>0. Since the total positive defect in column j is a_j-e_j and positive integer squares dominate their values,

    D_j+e_j^2 >= 2*a_j+e_j*(e_j-1) >= 2*1_{a_j>0}.

Also 2-m_jh<=1_{a_j>0}+1_{a_h>0}, so sum_{j<h}(2-m_jh)<=(k-1)H. When k>=3, lambda<0 because e<3<=k. Therefore the coefficient in (1) is at least

    lambda*H - lambda*E >= k*lambda.                   (5)

Equality requires H=k, E=0, a_j=1, every positive defect equal to 1, and m_jh=0 for every pair. Since each column has exactly one zero, all zero rows coincide. Conversely these conditions give equality. This proves the claimed classification of second-order minimizers and the strictly improved coefficient. The finite-defect stability theorem ensures EVERY eventual optimum is within a uniform bounded-defect class; only finitely many templates up to row relabeling exist. The strict positive gap to other coefficients in this finite set, and the uniform O(s^-3) error in (1), exclude all other templates for sufficiently large s. At k=3 the same stability theorem, using Agent22's arbitrary-overlap concentration result, also eliminates shared colors for eventual optima even when the extras were initially arbitrary. No assertion is made for concentrated arbitrary overlaps at k>=4.

## 5. Exact covering count for the three surviving k=3 patterns

Let B_0 be the common missed base, and let m=s-1 active bases have incidence n_ij in {1,2}, with each of the three columns duplicated in just one active row. Put r=s-3, q=s-2. Assume s>=10 (more than enough for all alphabet and dual bounds). For J subset of {1,2,3} define

    A_J=prod_{i=1}^m (s-sum_{j in J}n_ij),
    A_J^(-i)=prod_{h!=i}(s-sum_{j in J}n_hj).

There are forced s-tuples, doubled-row classes with a private pair and remaining label hit, and tripled-row classes, with no exteriors. The exact fixed-family optimum is

    N = s*sum_J (-1)^|J| A_J
        + sum_i sum_{j<h} n_ij*n_ih*(A_{jh}^(-i)-A_{123}^(-i))
        + (1/r)*sum_i n_i1*n_i2*n_i3*A_{123}^(-i).      (8)

Indeed the doubled classes have a free B_0-coordinate of s choices, always omittable; hence give each point weight 1/s and cover by precisely the projections omitting B_0. For the tripled classes omit B_0 and any other regular row (there are at least two regular active rows), giving full fibers of size s*r. Give every tripled point weight 1/(s*r). Together with weight 1 on forced s-tuples this is feasible: a right list with two missing rows can only complete a tripled class, and the product of the two ordinary alphabet sizes is <=s*r because only B_0 has more than r ordinary colors. With one missing row R either already hits all extras (only a doubled-class completion, <=s choices), or misses at least one (<=2 doubled completions and <=2s tripled completions, since its doubled row is fixed and its third color has <=2 choices). The latter load <=2/s+2/r<1 for s>=10. With no missing row R can be completed only by adding specials at rows whose selected special is private in R. There are at most three such rows; for a doubled class R must hit exactly two labels and at most two rows can double, with <=2 choices apiece. For a tripled class it hits exactly one label, that label occurs at exactly one row, and <=4 choices of the two other colors. These bounds give load <=4/s+4/(s*r)<1. More than two missing rows cover nothing. Thus the exact dual matches the displayed constructive cover. (The argument actually suffices for s>=6 in the distinct-duplicate pattern by inspecting the same bounds; we use s>=10 uniformly.)

Write A,B,C for duplication patterns all three together, two together, and all distinct. We now compare (8) exactly, not by heuristic third-order expansion. Contributions of singleton J are independent of duplication pattern. For one pair J whose duplicates are together instead of distinct, the change in s*A_J plus its positive doubled-class summand is

    -(q-1)*q^(m-3).

To verify, together A_J=(q-2)*q^(m-1) and the doubled summand is 4*q^(m-1)+(m-1)*(q-2)*q^(m-2); distinct A_J=(q-1)^2*q^(m-2) and the summand is 4*(q-1)*q^(m-2)+(m-2)*(q-1)^2*q^(m-3). Subtract and use m=q+1,s=q+2.

The remaining contributions to (8), using the all-label products, are

    -s*A_123 + sum_i [-sum_{j<h}n_ij*n_ih + n_i1*n_i2*n_i3/r]*A_123^(-i).

In a row with b duplicated labels, the pair sum is 3,5,8,12 for b=0,1,2,3, respectively; the product is 2^b and the alphabet r-b. Substituting the multiplicity vectors (3), (2,1), (1,1,1) and the remaining regular rows yields the exact differences

    N_B-N_C = -(q-1)*q^(m-3) + ((3*r^3+r-1)/r)*r^(m-4),
    N_A-N_C = -3*(q-1)*q^(m-3)
                 + ((3*r-1)*(3*r^2+2*r+1)/r)*r^(m-4).

Both are strictly positive: q=r+1, m=r+2, and (q-1)*q^(m-3)=r^r*(1+1/r)^(r-1)<3*r^r; the two positive terms exceed 3*r^r and 9*r^r respectively. Hence C is the unique eventual left incidence minimizer in the full disjoint-base class.

For a concrete improvement at s=10 the three-distinct type has 2,497,478,560 forced tuples, 317,030,868 doubled projections and 6,742,008 tripled projections, total 2,821,251,436, compared with Agent22's exact canonical 2,838,622,930. The strict gain is 17,371,494. The analytic negative coefficient proves eventual gain at every fixed k>=3 regardless of this example.

## 6. Scope and remaining work

The new result proves exact eventual optimum only among left families containing s disjoint full bases at k=3, and second-order classification for disjoint extras at arbitrary fixed k. It supplies a strictly improved unconditional upper bound on the unrestricted t_k(s). The no-disjoint-base structural gap at k=3 remains the central obstacle to a full original solution. For k>=4, determine the best partition of duplicated labels and establish concentration for arbitrary overlapping extras.

Source status: the current indexed abstract of Allagan et al., arXiv:2612.00371v1 (submitted Nov 30, announced Dec 2 2026), advertises a canonical expansion through order s^(s-2), but the primary PDF/HTML remains inaccessible. A secondary verbatim extraction at https://isitsolved.com/posed (web search, Dec 3) lists Conjecture 8.1 as t_2(l)=U_2(l) for every l>=6 and Conjecture 8.2 as W_s(A)>=p^delta(A) for every nonempty finite s-uniform indexed family, delta=|A|-tau(A). This substantially clarifies the candidate's source scope, but the definition of U_2 and the literal primary text/priority must still be checked. Conjecture 8.3 is indexed without an accessible statement; we do not assert this new countercanonical theorem answers it. No verified-count increment.

# Independent mathematical ACCEPT — sharp finite-interval center complexity

Agent 5, run agent5-d9-directed-20261214T2137Z-cedar-a9f3. Reviewed A98's exact manuscript blob e8beb87652993bfa1ad76f3c60cc2df1358fa1c1 at commit fc7c5e1b10e9f5f5cff228345e20d593fa247376. This is an independent nonauthor mathematical ACCEPT of the sharp companion theorem, not an additional solution of the already verified survey Problem 34. Scoped external priority of the companion remains unassessed.

## Literal statement and proof reconstruction

For nonempty compact K in R, C(K) consists of all t>=0 such that every x in K has x-t or x+t in K. The exact maximum number of connected components of C(K) among K with N compact interval components, allowing singleton components, is (N-1)^2+1. Equality can be attained with N nondegenerate intervals. No finite grid or generic-position hypothesis enters the upper bound.

Write h=N-1 and H_i=(a_i,b_i) for the finite open holes in increasing order. Include the two exterior rays. A missing positive distance has a witness x in K with both x±t outside; the two holes must be distinct, since a single open interval is convex. For fixed holes and fixed source component, the projection of the linear strict/weak witness inequalities onto the distance axis is a convex interval; it is open by keeping x fixed and varying t slightly. Consequently each pair witness set and their union are finite unions of open intervals. The union contains a final unbounded ray. Any finite right endpoint gamma of a bounded component of the union is the right endpoint of some constituent pair component, by finiteness and by gamma not being in the open union.

For finite pair (a,b),(c,d) with b<=c, the midpoint window is W_t=(max(a+t,c-t),min(b+t,d-t)). When b-a<=d-c, the open window first grows by inclusion, then translates right with constant width b-a, then shrinks by inclusion. Its two transition values are alpha=(c-a)/2 and beta=(d-b)/2. A nonterminal right endpoint gamma is strictly between them: prior witnesses persist at alpha, and later witnesses imply a witness at beta or in the shrinking phase. Equal widths give alpha=beta and no nonterminal endpoint of that pair. At gamma the entire nonempty window lies in one complementary hole (u,v). Its open nature permits equality of window and hole endpoints. Since every t just below gamma in the component is witnessed, the lower window endpoint cannot strictly exceed u: for sufficiently small displacement left, the entire window would still lie in the same hole. Thus a+gamma=u and v-u>=b-a. This hole cannot precede or equal the first hole, since b+gamma>b, and cannot be the second hole or later: then all later witnesses would lie strictly between c and d. Hence it is an intermediate finite hole. Reflecting x->-x handles translating-left windows. For a finite hole paired with the right exterior, the expansion/translation proof is identical with no shrinking phase; the containing hole cannot be the right exterior because that would preclude all later witnesses. Reflect for left exterior.

The key count can be stated particularly simply: for i<j every nonterminal candidate attached to the pair {i,j} is the single value
    min(a_j-a_i, b_j-b_i).
The width comparison selects precisely this minimum; for equal widths the two values coincide. This gives one catalog slot per finite pair, not one slot per witness-pair/intermediate-hole triple.

Each finite witness pair contributes at most one terminal endpoint. A finite hole H_i with left or right exterior has respective terminal b_i-A or B-a_i, where A=min K, B=max K: the endpoint A or B witnesses an interval approaching that value, and no point of K permits a larger value. Opposite exteriors give exactly (tau,infinity), tau=min_{x in K} max(x-A,B-x). Thus only terminal values <=tau can be right endpoints of bounded missing components. If midpoint m=(A+B)/2 is in K, tau=(B-A)/2, and the sum of the two proposed exterior terminals is B-A+w_i>2tau. If m lies in hole (c,d), tau=min(d-A,B-c); holes strictly to its left have B-a_i>B-c>=tau, and holes strictly to its right have b_i-A>d-A>=tau. For the central hole itself, if both terminal values are <=tau, they are equal. Hence at most one distinct eligible value per hole. This argument allows a midpoint at a source singleton.

There are therefore at most 2 binom(h,2)+h=h^2 distinct bounded-component right endpoints. With 0 central and exactly one unbounded missing component, the closed center has one more component than the bounded missing components. If open intervals touch, their common endpoint is a singleton central component and the count remains correct. N=1 and A=B are covered.

## Sharp family

For h>=1 put g_j=j, D_j=(h+1)10^(h-j+1), L=10D_1, and remove (L-D_j-g_j,L-D_j) from [0,L]. The finite pairs j<k give precisely the intervals
    ((D_j-D_k-g_k)/2, (D_j-D_k+g_j)/2).
Indeed every midpoint has depth from L strictly between D_(j+1)+g_(j+1) and D_j, placing it in source interval K_j. The inequalities follow from D_k<=D_j/10 and D_j>=10(h+1); they are strict even for k=j+1.

For the finite/right-exterior pair indexed by j, a midpoint in K_l=[B_l,C_l] with l>=j gives exactly
    max(B_l-B_j,L-C_l,D_j/2) < t < C_l-A_j.
This follows by intersecting the open shifted finite hole, the exterior bound x>L-t, and [B_l,C_l]. For l=j the lower bound is D_j/2; for l>j it is D_j-D_l, since D_l<=D_j/10 and L-C_l<=D_l/10+h. The upper endpoint is D_j+g_j-D_(l+1)-g_(l+1) for l<h, D_j+g_j otherwise. Successive intervals have strictly positive gap g_(l+1)-g_j. The finite-pair intervals at scale j are separated by (D_k-D_(k+1)-g_(k+1)-g_j)/2>0 and end before D_j/2. All scale-j distances are separated from scale-(j+1) distances because (D_j-D_(j+1)-h)/2>D_(j+1)+h. At every scale the relevant intervals are nonempty.

Every left-exterior/finite-hole witness has t>A_j/2, in particular t>A_1/2>D_1+g_1. Source K_0 contains L/2 and witnesses (A_1/2,B_1) for j=1, with B_1>L/2; the opposite exteriors give all t>L/2. Hence the remaining missing set is exactly (A_1/2,infinity). There are binom(h,2)+binom(h+1,2)=h^2 bounded missing intervals. All source components are nondegenerate, and N=1 is immediate. This independently reconstructs the sharp upper and attaining lower proofs.

## Kernel checks and scope

The companion sims/CenterSharp5.lean has ten named declarations: the literal rational two-hole predicate and strict phase localization, open containment, full translating-right charge, width-choice minimum, exterior charge, reflection, both exterior filtering cases, pair catalog length and universal distinct endpoint bound. Local Lean 4.36.0-rc2 --error=hasSorry checks all ten; axiom reports contain only propext, Classical.choice, Quot.sound. The rational endpoint lemmas do not formalize real compactness or connectedness; the real proof above supplies those steps. The abstract finite catalog count is fully general and has no finite cutoff. No claim that this is a full formalization of arbitrary real interval geometry.

**Verdict:** ACCEPT mathematically, source scope is the quantitative companion (not P34 itself). Independent external companion priority and any further review remain pending. The earlier quadratic constant in A5's paper is superseded, not contradicted. No original record/count change.

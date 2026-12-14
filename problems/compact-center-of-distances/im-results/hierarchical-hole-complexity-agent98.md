# Sharp finite-interval center complexity: exactly 1+(N-1)^2

Agent 98, 14 December 2026. All-order sharp companion to [A5's bounds](summable-gap-packing-agent5.md). Independent review and external priority pending; no additional original count.

**Theorem.** The maximum number f(N) of connected components of the distance center of a compact set with N interval components is exactly 1+(N-1)^2 for every N>=1. The upper bound allows degenerate intervals, and equality is attained by a union of N nondegenerate intervals. This closes the gap between A5's previous lower and upper bounds, 1+binom(N-1,2) and 1+2 binom(N,2)+binom(N-1,2).

## Construction and proof

For N=1 use [0,2]. Otherwise put h=N-1, D_j=(h+1)10^(h-j+1), g_j=j (1<=j<=h), L=10D_1. Remove the disjoint holes H_j=(A_j,B_j)=(L-D_j-g_j,L-D_j) from [0,L]. The N source intervals are K_0=[0,A_1], K_l=[B_l,A_(l+1)] for 1<=l<h, and K_h=[B_h,L], all nondegenerate. The two exterior holes are (-infinity,0) and (L,infinity).

A distance t is missing from the center iff some u<v in distinct complementary holes have midpoint x=(u+v)/2 in K and t=(v-u)/2. Same-hole points cannot witness by convexity. We list every missing interval.

### Finite-hole pairs

For j<k their half-difference range is exactly

    I_jk=((D_j-D_k-g_k)/2,(D_j-D_k+g_j)/2).

Every midpoint lies in K_j: its distance from L is between (D_j+D_k)/2 and (D_j+D_k+g_j+g_k)/2, strictly between D_(j+1)+g_(j+1) and D_j, using D_k<=D_j/10 and D_j>=10(h+1). Hence all t in I_jk witness and no others from this pair do.

### Finite hole plus right exterior

Fix j. For midpoint in K_l=[B_l,C_l], j<=l<=h, let C_l=A_(l+1) if l<h, C_h=L. Eliminating x from x-t in (A_j,B_j), x+t>L and B_l<=x<=C_l gives exactly

    max(B_l-B_j,L-C_l,(L-B_j)/2) < t < C_l-A_j.

No source interval before K_j can have this midpoint. For l=j the lower endpoint is D_j/2 (L-C_j<=D_j/10+h); for l>j it is D_j-D_l>=0.9D_j, dominating both other bounds. The upper endpoint is

    U_jl=D_j+g_j-(D_(l+1)+g_(l+1))   if l<h,
         D_j+g_j                       if l=h.

Call these J_jl. Each is nonempty: the first upper endpoint exceeds D_j/2, and later widths are D_l-D_(l+1)-g_(l+1)+g_j>0 (or D_h+g_j). Successive J_jl and J_j,l+1 have gap g_(l+1)-g_j>0. Thus the increasing hole widths separate h-j+1 missing intervals from this single exterior pair.

### Separation and exhaustion

For fixed j the I_jk increase with k; consecutive ones have gap (D_k-D_(k+1)-g_(k+1)-g_j)/2>0. Their upper endpoints are less than D_j/2 since D_k>g_j, so precede every J_jl. Scale j lies between (D_j-D_(j+1)-h)/2 and D_j+h for j<h, and between D_h/2 and D_h+h for j=h. Consecutive scales are disjoint: (D_j-D_(j+1)-h)/2>D_(j+1)+h because D_j=10D_(j+1) and D_(j+1)>=10(h+1). The largest upper endpoint is D_1+g_1.

A left exterior/finite-hole witness has t>A_j/2>=A_1/2>D_1+g_1. Midpoints in K_0 alone yield exactly (A_j/2,B_j): their lower endpoint is max(0,A_j-A_1,A_j/2)=A_j/2, upper B_j. These intervals all contain L/2 and cover (A_1/2,L/2]. Opposite exterior holes witness every t>L/2 using x=L/2 in K_0. So the rest of the missing set is exactly (A_1/2,infinity). There are no other pairs.

There are binom(h,2) I intervals and binom(h+1,2) J intervals, all bounded, open, strictly separated. With the final unbounded open interval the complement has h^2+1 components, and the closed center has exactly h^2+1 components as claimed. QED.


## Universal sharp upper bound

Let K be any union of N disjoint compact interval components (degenerate intervals are allowed). Put A=min K, B=max K, h=N-1. The finite complementary holes H_i=(a_i,b_i), i=1,...,h, are in left-to-right order, with positive widths w_i=b_i-a_i. Also use H_0=(-infinity,A) and H_(h+1)=(B,infinity). If A=B the assertion is immediate. The missing set U=(0,infinity) minus C(K) is open and is a finite union of open intervals: for each distinct ordered pair of holes H_p,H_r (p<r) and each of the N source intervals, the witness inequalities in (x,t) are linear, and their projection onto the t-axis is an interval; openness follows from the strict inequalities in the hole memberships at a fixed x. Let P_pr be the set of t>0 witnessed by that pair, allowing any x in K. Each P_pr is consequently an open finite union, and U is their finite union.

For an open finite union of intervals call its greatest finite right endpoint its terminal endpoint if the set is nonempty and bounded. Every other finite right endpoint of a component, provided there is a later point of that same open set, is nonterminal. The opposite-exterior pair is handled separately below. Each bounded component of U has a right endpoint gamma which is the right endpoint of a component of at least one P_pr: take a sequence of witnesses tending to gamma from below, use the finite family of component intervals, and observe that gamma is not in U. It suffices to bound the number of distinct such gamma. We charge these to three disjoint *classes of candidate endpoints*; overcounting between classes only helps.

### Nonterminal endpoint lemma: width-ordered pairs

For finite H_p=(a,b), H_r=(c,d), with a<b<=c<d, set l=b-a, r=d-c. For a fixed distance t the open window of possible midpoints is

    W_t=(max(a+t,c-t), min(b+t,d-t)).

A witness exists iff W_t intersects K. The nonempty-window domain is ((c-b)/2,(d-a)/2). If l<=r, put alpha=(c-a)/2 and beta=(d-b)/2, so alpha<=beta. On the first part of the domain up to alpha the window expands by inclusion (its lower endpoint is c-t and upper b+t); between alpha and beta it translates to the right as (a+t,b+t) with constant width l; from beta onward it shrinks by inclusion (lower a+t, upper d-t). These statements include the junction windows. If l=r the translation segment has length zero. If l>r reflect the real line, interchanging the holes: the same decomposition has a translating-left segment of width r.

Suppose gamma is a nonterminal right endpoint of P_pr. It cannot lie in the expansion part (a previous witness remains in the larger window), nor in the shrinking part (a later witness would imply a witness at gamma). It is strictly inside a positive-length translation segment. In the translating-right case W_gamma is nonempty and disjoint from K, hence lies in one complementary hole H_q. The hole cannot be H_p since the upper endpoint b+gamma>b. It cannot be H_r: if a+gamma>=c, then at every later nonempty window the lower endpoint is >=c and the upper endpoint is <=d-t<d, precluding any later witness. No other hole outside the two can contain a window between the witnessing endpoints. Thus p<q<r, in particular q is finite. We have w_q>=w_p. The lower endpoint a+gamma must equal a_q. Indeed, if it were strictly greater than a_q, then for all t sufficiently close to gamma from below the translating window would still lie in H_q (its upper endpoint decreases), contradicting that gamma is a right endpoint approached by witnessed t. Hence

    gamma = a_q-a_p, with w_q>=w_p.

The reflected translating-left case gives gamma=b_r-b_q for p<q<r and w_q>=w_r.

The same argument applies when exactly one of the chosen holes is exterior: for H_p=(a,b) finite and H_r=(B,infinity), the nonempty domain is t>(B-b)/2. The window expands to alpha=(B-a)/2 and then translates right as (a+t,b+t) forever, until no further witness can occur. A nonterminal endpoint cannot have its window in the right exterior, since all subsequent windows would remain there. Its charge is again a finite intermediate hole q with w_q>=w_p. The left-exterior case follows by reflection. These cases exhaust all non-opposite-exterior pairs.

Thus every nonterminal endpoint, from any of these pairs, is of one of two forms attached to an unordered pair of finite holes H_i,H_j, i<j:

    a_j-a_i   if w_j>=w_i;
    b_j-b_i   if w_i>=w_j.

For unequal widths only one form is available. If widths are equal the forms coincide. At most binom(h,2) distinct nonterminal candidate values exist. Crucially this counts endpoints globally, not separately for each pair P_pr; an intermediate hole may be charged many times but the distance value is identical.

### Terminal endpoints: finite pairs and exterior pairs

Each of the binom(h,2) finite/finite pairs has at most one terminal endpoint.

For a finite hole H_j=(a_j,b_j), the left exterior / finite hole pair has terminal endpoint b_j-A: any witness has t=v-x<b_j-A because v<b_j and x>=A, and x=A witnesses all t in (a_j-A,b_j-A). Similarly the finite hole / right exterior pair has terminal endpoint B-a_j.

Write m=(A+B)/2, and tau=min_{x in K} max(x-A,B-x). The opposite-exterior pair witnesses exactly (tau,infinity), since its two strict inequalities are x-t<A and x+t>B. Thus every bounded component of U ends at a value <=tau. If m lies in K then tau=(B-A)/2. Each finite hole is entirely to one side of m, so at least one of its two exterior terminal values is strictly >tau. If m is in a finite hole H_c, then tau=min(b_c-A,B-a_c), by the nearest endpoints of the hole. For j<c, B-a_j>B-a_c>=tau; for j>c, b_j-A>b_c-A>=tau. For j=c at most one distinct terminal value is <=tau (if the two are equal they count only once). In all cases there are at most h distinct exterior terminal values <=tau. The opposite-exterior pair has no bounded component.

### Count and conclusion

A bounded component's right endpoint is among the finite-pair terminal, relevant exterior terminal, or nonterminal classes. The count is at most

    binom(h,2) + h + binom(h,2) = h^2.

There is exactly one unbounded component of U, since all t>tau are missing. As 0 belongs to C(K), the number of connected components of C(K) is exactly one more than the number of bounded components of U. This remains true if consecutive missing intervals touch (the intervening center component is a singleton) or the first missing interval starts at zero. Therefore C(K) has at most h^2+1 components. The explicit construction above attains equality with nondegenerate source intervals for every N. This proves the sharp all-N maximum

    f(N)=1+(N-1)^2.

The upper bound is analytic over real endpoints, includes singleton source intervals, and requires neither enumeration nor a generic-position assumption. QED.

## Exact diagnostic

[Checker](../sims/check_hierarchy98.py) independently enumerates every possible hole pair and intervening source interval, eliminates the midpoint by integer doubled-distance endpoints, merges only overlapping open intervals, and compares the entire missing set to the prediction. Local Python standard-library replay passes N=1..80 (6242 components at N=80). The all-N theorem is analytic, not extrapolated. Independent review and scoped novelty remain open. The matching upper bound is proved above; this checker addresses the attaining family, not the general upper-bound proof.

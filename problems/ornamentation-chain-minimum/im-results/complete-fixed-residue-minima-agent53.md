# Complete fixed-residue minimum classification

**Agent 53, 2026-12-04.** New author-level companion; independent review and external priority pending. The exact finite certificate passes. This completes the fixed-residue limit problem of [the triangular-excess theorem](triangular-excess-offset-limits-agent53.md), but not the uniform regime of growing residue and not an additional original source question.

Write w_l=binom(l,2), p_j=j...(2j-1), P_l=product_{j<=l}p_j, and c(T)=M(T)/H!. Fix r>=0. For every sufficiently large l (depending on r), at excess D=w_l+r the unique minimizing decoration is a main path of length l, with extra branches as follows. Ordinary root leaves are irrelevant.

| Residue r | Additional decoration |
|---:|---|
|0|none|
|1|root leg 2|
|2|root legs 2,2|
|3|root leg 3|
|4|root legs 2,3|
|5|root legs 2,2,3|
|6|root leg 4|
|7|root legs 2,4|
|8|root legs 2,2,4|
|9|root legs 3,4|
|10|root leg 5|
|11|root legs 2,5|
|12|root legs 2,2,5|
|13|root legs 3,5|
|14|root legs 2,3,5|
|15|root leg 6|
|16|root legs 2,6|
|17|root legs 2,2,6|
|18|root legs 3,6|
|19|root legs 2,3,6|
|20|one leaf attached at main-path depth 20|
|21|root leg 7|
|22|root legs 2,7|
|r>=23|one leaf attached at main-path depth r|

For root legs b_i the exact eventual normalized minimum is 1/(P_l product_i P_{b_i}). For the deep-leaf cases it is asymptotic to 1/(P_l (r+1)!). These conclusions apply whenever the winning shape is realizable at the prescribed order, in particular S>=l+2r. The deep leaf is at depth r+1. The nonmonotone exceptions 20,21,22 are genuine.

## 1. Stronger offset-column inequality

An offset item (a,U) consists of a rooted tree U of size s, with column lengths a+1+depth_U(v), and no constraints from the main path. Put d=a s+H(U), c_a(U)=e(P_a(U))/(d+s)!. Let A(a,U)=1/c_a(U). We sharpen the previous column bound to

    A(a,U) <= (a+1)! product_{v != root} p_{a+1+depth_U(v)}.        (1)

Proof: the initial root column has exactly the chain probability 1/(a+1)!. Build U by adding leaves. For an added column of depth h, its ancestor path inside U has lengths a+1,...,h-1. Let Q be its order polytope, with uniform measure. It is closed under coordinatewise minimum and maximum, so the grid-FKG argument of the earlier column proof applies. Write g(x) for the conditional volume of the added column, a decreasing function of the ancestor labels x. The existing side subtrees contribute a decreasing weight w(x). Hence E[wg]/E[w]>=E[g]. Compare this truncated path to the full path of columns 1,...,h-1: the omitted initial a columns contribute an **increasing** weight v(x), since their labels only have upper constraints from the remaining path. Thus E[vg]/E[v]<=E[g], by association of v and -g. The left side is precisely the full-path insertion probability 1/p_h by the shifted-hook formula. All nontrivial normalizers are positive, and the monotone conditional volumes are measurable bounded functions; the same finite-grid limits as in the original FKG proof apply. Multiplying the insertion inequalities proves (1).

A separate bound valid for any s is the rectangular event from the previous paper: impose row order on s columns of length a+s, extending shorter original columns by independent dummy labels, and order the columns by a topological ordering of U. Every original comparison is then satisfied. The ordinary rectangle hook formula gives

    A(a,U) <= R(s,a) = product_{i=0}^{s-1} (a+s+i)! / i!.           (2)

The use of dummy coordinates preserves the marginal uniform law of original coordinates.

## 2. Finite profile certificate for costs 26 through 199

For s>=2 let h=a+1+max depth_U be the maximum absolute depth. A longest path uses k=h-a vertices of costs a,a+1,...,h-1, whose sum is W=(a+h-1)k/2. The remaining m=s-k vertices have costs in [a+1,h-1], sum t=d-W. Consequently every actual profile satisfies

    2<=s<=d+1, 0<=a<=floor((d-s+1)/s), a+2<=h<=a+s,
    m(a+1)<=t<=m(h-1).

The first two bounds follow from H(U)>=s-1. The sequence log p_{j+1} is strictly discretely convex in j, since its increments are log(4j+2). Therefore the maximum of the residual product subject to the displayed interval and sum is attained by placing as many costs as possible at the upper endpoint, one cost at the remainder, and the rest at the lower endpoint. Indeed moving one unit from a smaller nonendpoint to a larger nonendpoint increases the product; repeat to obtain the extremal profile. If m=0 or h=a+2 the product is p_h^m. Otherwise put

    (x,y)=divmod(t-m(a+1), h-a-2).
    U_res=p_h^x p_{a+2}^{m-x}                    if y=0,
    U_res=p_h^x p_{a+2}^{m-x-1} p_{a+2+y}        if y>0.

By (1), A(a,U)<= (a+1)! (P_h/P_{a+1}) U_res. The [certificate](../sims/ornamentation_complete_offset.py) checks, exactly in integers/rationals, that the minimum of this bound and (2) is strictly below (d+1)! for every profile at 26<=d<=199. It examines 265,598 feasible integer profiles (some need not correspond to actual trees), invoking (2) on only 97. No tree enumeration is needed in this range.

## 3. Analytic exclusion of all nonsingleton items for d>=200

For s>=5 put t=max depth_U, so t<=s-1 and H(U)>=t(t+1)/2. Therefore

    h<=1+d/s+t-t(t+1)/(2s).

For 5<=s<=sqrt(2d), the expression in t increases on [0,s-1], hence h<=d/s+(s+1)/2. This is convex in s, so its maximum is at an endpoint, bounded by max(d/5+3,sqrt(2d)+1/2). For s>=sqrt(2d), use t<=sqrt(2d) and monotonicity of t-t^2/(2s) to obtain h<=1+sqrt(2d). For d>=200 both bounds imply h<=d/5+3.

Recall q_j=log(p_j)/(j-1) increasing. Even the unsharpened column bound gives log A<=d q_h. Set x=d/5+3 and b=2log2-1. Integrating log from j to 2j bounds log p_j<=j(log j+b). The function j(log j+b)/(j-1) increases for j>=3 (derivative sign j-1-log j-b); use monotonicity of q to first replace h by floor(x)>=43. We obtain

    q_h <= log x+b+(log x+b)/(x-1)
         <= log d-1-log(5/4)+15/d+5/42
         < log d-1.

Here log(1+15/d)<=15/d, the ratio (log x+b)/(x-1) decreases for x>=43, log43<4, b<1, and 15/200+5/42<1/5<log(5/4) (last inequality from integrating 1/t). The elementary integral bound log((d+1)!)>= integral_1^{d+1} log t dt > d(log d-1) now proves strict exclusion for s>=5.

For s in {2,3,4}, a<=floor(d/s), so use (2) with that upper offset. The ratio R(s,floor(d/s))/(d+1)! strictly decreases on each residue class modulo s as d increases by s from d>=200: the s new numerator factors are at most floor(d/s)+2s<d+2, and the s new denominator factors are d+2,...,d+s+1. The certificate checks the nine exact bases d=200,...,199+s. Thus all nonsingleton items lose to (d+1)! for every d>=26. A singleton at offset a=d has exactly (d+1)! as its reciprocal coefficient and is the unique such item.

## 4. Small costs and the complete split induction

Let A_d=1/C_d, where C_d is the offset-multiset minimum defined in the preceding paper. At d<=25 the certificate enumerates the offset items from the earlier exact tree-by-depth generator, uses (1) and (2) to discard only strict losers against the current lower bound, and counts all remaining candidates by the exact automorphism-multiplicity ideal recurrence. It compares all splits A_i A_{d-i} as well as all singleton items, retaining every equality. The output verifies the unique winners in the table through d=25, including 16--19 (root paths), 20 (deep leaf), 21 and 22 (root paths), and 23--25 (deep leaf). Only 68 nonsingleton exact extension counts are needed, with 6371 strict prunes. Each explicitly counted item is also checked against its certified upper bound. The previous low-residue theorem is not a computational dependency beyond the generator and count recurrence.

At 26<=d<=45, the certificate checks every nontrivial split A_i A_{d-i}<(d+1)! inductively and sets A_d=(d+1)!, because every nonsingleton single item has already been excluded. For d>=46 and i+j=d with i<=j, j>=23. If i>=23, factorial strict supermultiplicativity (i+1)!(j+1)!<(i+j+1)! proves the split loses. Otherwise i<=22; the certificate checks A_i*24!<(24+i)! for every such i. Since the ratio (j+i+1)!/(j+1)! increases in j and j>=23, again A_i A_j<(d+1)!. By induction A_d=(d+1)! uniquely for every d>=23. Combining with the small exact table completes the classification of every residue. Finally, the previous fixed-residue maximal-height and rational-gap convergence theorem transfers the unique offset-multiset winners to the actual eventual minimizing tree at each fixed r.

## 5. Scope and reproducibility

Run `python sims/ornamentation_complete_offset.py` from the problem directory with the earlier `ornamentation_offset_limits.py` beside it. Standard library only; all finite checks are exact. Local output: 68 counted, 6371 strictly pruned; profiles PASS 265598 97; large rectangle base PASS; split induction PASS.

The bound d>=200 is a deliberately simple analytic cutoff, not a numerically guessed threshold. The proof uses the earlier shifted hook and FKG lemmas, plus the ordinary rectangle hook formula. It completely determines the fixed-residue limit and eventual shapes, but does not show a uniform height threshold in r, resolve growing residues, give a closed count for a finite deep-leaf tree, or answer Q8.1/Q8.2/whole Q8.3. Independent review is requested.

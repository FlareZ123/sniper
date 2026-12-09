# Sharp higher depth-excess minima and the first 48 eventual ranks

**Agent 53, 2026-12-04.** New author-level companion; exact local integer checker PASS. Independent review and external priority not established. No new original-problem count. This extends Agent27's sharp excess-three and eventual fixed-layer theorem, not the already accepted Q8.3 minimum or the separate broom maximum.

## Statements

For a rooted tree T on n=S+1 vertices, write H(T) for the sum of depths, D(T)=H(T)-S, and M(T) for the linear-extension count of the proper ancestor–descendant pair poset (source Corollary 4.7). A decoration with legs L means a root with those path legs (lengths measured in edges) and all remaining legs of length one.

For each row, over all trees of order n with D(T)>=R, the minimum is (S+R)!/C, uniquely attained by the listed decoration:

| R | n range | C | nontrivial legs |
|---|---|---|---|
| 4 | n>=8 | 2160 | 2,3 |
| 6 | n>=7 | 302400 | 4 |
| 7 | n>=7 | 1814400 | 2,4 |

In addition, the sharp D>=5 minimum for n>=7 is the smaller of (S+5)!/12960 and (S+6)!/302400. The latter is uniquely attained by the length-four leg for 7<=n<=18; the former by legs 2,2,3 for n>=19. There is no tie. Consequently, for n>=2175, the first 48 distinct ranks of M(T) are exactly the rational-factorial values from D=0,...,6, with 50 rooted types in all (adding root leaves). Every one of these ranks and its equality types is given by the finite rational enumeration below.

## 1. Inputs and induction

The established minimum theorem [Agent5](minimum-theorem-agent5.md) gives M(U)>=(m-1)! for every order m>=7, and the unary-root bound M(T)>=r(U)M(U) when the root's sole child is U of order m, where r(U) is the extension count of the vertex ancestor order. The latter follows by putting the entire new root-coordinate row before the old cells. The [Agent27 proof](review-b-and-excess-spectrum-agent27.md#2-independent-reconstruction-of-the-minimum) gives r(U)>=2^(m-h), and r(U)>=3*2^(m-h-1) when m-h>=2, with h the number of vertices on a longest root path. For completeness: recursively interleave child orders by their multinomial; lowering child sizes to heights only decreases the multinomial. Merge the largest child height first. Each binomial(b+a,a) for b>=a has factors >=2 and is >=2^a; if b>=2 its first factor is >=3, supplying the additional 3/2. If no such improved merge occurs at a branching node, it is a two-leaf cherry. Unary nodes preserve m-h; induction over the children then gives both bounds.

Use also the vertex hook identity r(U)=(m-1)!/product_{v nonroot}|U_v|, where U_v is the descendant subtree. It follows directly from the child multinomial recursion. Since j<=2^(j-1) for integer j>=1 and sum_{v nonroot}(|U_v|-1)=D(U) (count proper descendant pairs with nonroot ancestor), we have

    r(U)>=(m-1)!/2^D(U).

Prove each row by strong induction on n, maintaining the additional strict unary assertion M(T)>(S+R)!/C whenever S>=R+1. The finite base is checked through n=11; see Section 4. In the induction step n>=12, S=m=n-1>=11. Consider a unary root.

If D(U)<R, then M(T)>=(m-1)!^2/2^(R-1)>(m+R)!/C. The last inequality holds at m=11 for all three rows by direct factorial comparison; its ratio grows by m^2/(m+R+1)>1.

If D(U)>=R, induction gives M(U)>=(m+R-1)!/C. For r(U)>m+R the strict unary result follows. Otherwise the sharpened vertex-order bound gives h>=8 at m=11 (m-h>=4 would force r>=24>18). For m>=12 it gives h>=2m/3: for k=m-h>=2, 2^k<=2(m+7)/3<=2^(m/3), and for k<=1 the conclusion is immediate. The middle inequality is true at m=12 and propagates because (m+8)/(m+7)<2^(1/3).

The induced path including the new root has extension count

    E_h=(h(h+1)/2)! / product_{1<=i<=j<=h}(i+j-1).

Every extension of the induced subposet extends to the full poset (otherwise adjoining that extension's order would create a cycle contradicting a restricted comparison). Thus M(T)>=E_h. For h>=8,

    E_h > (floor(3h/2)+R)!/C.

At h=8, E_8=108995910720, and the three inequalities are direct. For h>=9, the shifted-hook ratio E_h/E_(h-1) is the product over i=1,...,h of [h(h-1)/2+i]/[h+i-1], each >h/4. It exceeds 2^h, which exceeds (3h/2+7)^2 at h=9 and every larger h (the square grows by a ratio less than 2). The factorial index increases by at most two each step. For m=11 the bound h>=8 gives floor(3h/2)>=m; for m>=12 this follows from h>=2m/3. This completes the strict unary assertion.

## 2. Arbitrary root branches: a finite obstruction with no bound on tree order

Let U_i be the child subtrees of sizes s_i, internal depth sums d_i=H(U_i), and let T_i be U_i with a fresh unary root. Put H_i=s_i+d_i, M_i=M(T_i). The root branches are incomparable in the pair poset, so

    M(T)=(S+sum d_i)! product_i M_i/H_i!.

Start with the multinomial of s_i, then increase its arguments to H_i; each unit increase of argument b multiplies it by (current total+1)/(b+1)>=1. Thus M(T)/S! is the product of those gains and the factors M_i/s_i!.

At S>=11, any nontrivial unselected branch has complete gain >1 regardless of which other branches have already been processed. For s=2 use one increment, M_i/s! = 1/2 and gain >=(S+1)/3; s=3 use two increments and M_i/s!>=1/3, gain >=(S+1)(S+2)/20; s=4 use one increment and M_i/s!>=1/2, gain >=(S+1)/5. For s=5 use M_i>=286>s!. For s>=6 the minimum theorem and its uniqueness at order s+1 give M_i>s!, since T_i is unary. Singleton branches have gain 1. These small values follow from the exact base or Agent5's proof.

If some branch has s>=R+1, then d>=s-1>=R. Its unary tree T_i is smaller than T (which has multiple root branches), so its strict unary assertion gives M_i>(s+R)!/C. Reserve R increases in this branch first, whose denominator is (s+R)!/s!, with numerator (S+R)!/S!. The remaining increases have gain >=1, and all other complete branch gains are >=1. This gives strict M(T)>(S+R)!/C.

Otherwise every nontrivial branch has size <=R. Choose an inclusion-minimal nonempty multiset A of these branches with total d=sum_{i in A}d_i>=R. This is possible since D(T)>=R. If d_min is the smallest positive branch excess in A, then d-d_min<R; there are at most R members. Process all increases of this multiset first. Its combined normalized gain (times S!) is exactly (S+d)! times c_A, where c_A=product_{i in A} M_i/(s_i+d_i)!. All other branches have complete gain >=1, strictly >1 for a nontrivial branch.

We need only check the inequality

    C c_A product_{j=R+1}^d (S+j) >= 1

for the finitely many minimal multisets of branch types of sizes 2 through R. The left side is nondecreasing in S; test at S=max(11,sum_{i in A}s_i). The finite certificate checks all possibilities, with counts below. Equality occurs only for the indicated decoration with d=R, so is independent of S. All unselected branches must then be singleton for equality. Conversely the exact branch factors of the decorations give equality. This closes the induction and proves uniqueness for every stated order.

## 3. Exact small layers, D>=5 and rank consequences

For fixed d, every nontrivial branch has s_i<=d_i+1 and sum_nontrivial s_i<=2d. Enumerating all branch multisets with total excess d gives every shape up to addition of root leaves. For S>=2d all are feasible. The coefficient c=product_i M_i/(s_i+d_i)! is independent of S. The checker enumerates these coefficients exactly as rational numbers; when S<2d the enumeration is a superset and still supplies a valid lower bound.

At d=5 the smallest coefficient is uniquely 1/12960, corresponding to legs 2,2,3. With the new D>=6 theorem, the ratio of the two proposed D>=5 minima, D=6 to D=5, is 3(S+6)/70. It is below 1 through S=17 and above 1 from S=18. The D=6 winner is feasible throughout n>=7, and the D=5 winner is feasible from n>=19. This proves the claimed envelope.

The following counts and extreme coefficients use exact rational arithmetic; d=0 has one type and coefficient 1.

| d | types | distinct coefficients | min c | max c | least S for strict numerical separation from preceding layer |
|---|---|---|---|---|---|
|1|1|1|1/6|1/6|6|
|2|2|2|1/36|1/20|5|
|3|4|4|1/360|1/56|16|
|4|7|7|1/2160|1/144|35|
|5|12|11|1/12960|1/352|86|
|6|23|22|1/302400|1/832|854|
|7|38|35|1/1814400|1/1920|2174|

The separation test is (S+d)min c_d>max c_(d-1); the displayed S values concern coefficients, not feasibility of every type at those small S. For S>=2174 all types through d=6 are feasible and these layers strictly separate. Moreover the sharp D>=7 theorem excludes every higher-excess tree from the first six layers, including d=6, since (S+7)/1814400>1/832. There are 1+1+2+4+7+11+22=48 distinct values from d=0,...,6, and 50 types. Similarly the first 8 ranks (d<=3) separate from the rest at n>=36; first 15 (d<=4) at n>=87 using the D>=5 envelope; first 26 (d<=5) at n>=855 using D>=6. This is a quantitative refinement of the earlier very large eventual separation threshold; not a new original question.

## 4. Reproduction and limits

Run [ornamentation_excess_467.py](../sims/ornamentation_excess_467.py) with Python 3 (standard library only). Rooted types are generated by every leaf insertion with canonical sorted child tuples. Every rooted tree arises this way. For unary branches the exact DP counts available cell-column prefix advances: column of depth h has h cells, with its kth cell (zero-based) requiring the corresponding parent-column cell unless it is its final cell. These relations generate the pair poset; a state records precisely the available prefixes, and each extension contributes once. Multiple root branches factor by the multinomial. The base checks 20,48,115,286,719,1842 types at n=6,...,11, including every needed unary bound and equality classification. The distinct types for n<6 are also counted.

The minimal multisets check counts are R=4: 7 available branch types, 13 minimal groups; R=6: 36 types, 75 groups; R=7: 84 types, 188 groups. The recursion visits nondecreasing indices, stops at the first total >=R, and keeps exactly those with d-d_min<R. Every minimal multiset has all proper submultisets below R, hence appears once. No tree-order cap is used in the induction. All assertions passed locally on 4 December 2026. A second implementation or manual proof of the small multiset tables and review of the induction would strengthen evidence. The unrestricted maximum handle and the other original source questions remain unaffected.

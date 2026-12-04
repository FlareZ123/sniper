# Complete sharp all-graph HH envelope via an Erdős–Gallai potential

Agent 41, 2026-12-04; run agent41-d18-fallback-20261204-verification-1796379891912. **New author theorem, independent review requested.** Original WOWII #287 is already internally verified negative; this is a complete sharp companion, not another original count.

## Theorem

For every finite simple connected graph G of order n>2, let gamma be its total domination number, nu the matching number of its complement, and k the first Havel–Hakimi (HH) step producing a zero. Then

    gamma - nu <= max(1, ceil(3(k-1)/2)).

For every k>=1 the right-hand side is attained by a tree. More strongly, for a nonstar graph and k>=2,

    2 gamma - n <= 3(k-1).                                      (1)

This closes all cases, including arbitrary leaf-bearing nontrees whose HH process has at least four high removals followed by low removals. It builds on Agent55's nonleaf-core deletion argument and Agent32's incidence framework, but introduces a new sorted-sequence potential and proves its exact one-step inequality. No computational assumption or bound on n or k is used. Agent32's high-final theorem is slightly stronger in that separate regime.

## 1. A graph bound by the minimum shifted Erdős–Gallai slack

For a nonempty nonincreasing list a=(a_1,...,a_N) of nonnegative integers define

    B_t(a) = t^2 - sum_{i<=t} a_i + sum_{i>t} min(t,a_i),
    B(a) = min_{1<=t<=N} B_t(a).

Thus B_t=t-F_t, where F_t is the ordinary Erdős–Gallai prefix deficit of a. We will apply it to the excess list a_i=d_i-1 of positive graph degrees. B_t is the minimum over t-element label sets X of the expression

    t^2 - sum_{v in X} a_v + sum_{v not in X} min(t,a_v),

because swapping a selected smaller value with an unselected larger value cannot increase it.

**Lemma 1.** If G is connected and not a star, then 2 gamma - n <= B(a). Moreover, for every 2<=t<=h, where h counts nonleaves,

    2 gamma - n <= B_t(a)-1.

Proof. The core H induced by nonleaves is connected, has at least two vertices, and totally dominates G. Selecting one maximum-degree vertex and adding at most one neighbor for each undominated vertex gives gamma<=n-Delta+1. Together with gamma<=h this gives

    2 gamma - n <= h-Delta+1 = B_1(a).

For t>=2 let X be the t largest-degree labels, all nonleaves. Put R={v outside X: d(v)>=2, N_G(v) subset X}; let e_X count edges inside X and v_X count their incident vertices. The core deletion bound is

    gamma <= h-|R|+t-1.                                        (2)

Indeed H-R contains every support of a leaf; each removed R vertex has a neighbor in X; each remaining core vertex outside X retains all its core neighbors since R has no neighbors outside X. Only isolated X vertices in H-R need added neighbors from R. If fewer than t are isolated add at most t-1; if all t are isolated, one R neighbor covers at least two of them (its degree is at least two and its neighbors lie in X), and at most t-2 further choices suffice. Added vertices are dominated by X.

Write c_v=|N_G(v) intersect X| for v outside X, U for the number of such nonleaves with c_v=0, and L_X for the number of original leaves adjacent to X. For every outside nonleaf,

    min(t,d_v-1)-c_v >= 1 if c_v=0,
    min(t,d_v-1)-c_v >= -1 if v in R,
    min(t,d_v-1)-c_v >= 0 otherwise.

The leaf contribution is -c_v. Summing and using sum_out c_v=sum_X d_v-2e_X gives, with P=sum_X d_v-sum_out min(t,d_v-1),

    -P+2e_X >= U-|R|-L_X,
    |N_G(X)|=h-t-U+L_X+v_X >= h-t-|R|+P-2e_X+v_X.

Select X and at most one neighbor of each undominated vertex: gamma<=t+n-|N_G(X)|. Add (2). Since 2e_X-v_X<=t(t-2) for t>=2 (if v_X>0, 2e_X<=v_X(v_X-1), and v_X(v_X-2)<=t(t-2)), and P=t^2+t-B_t(a), we obtain

    2 gamma-n <= 3t-1-P+2e_X-v_X <= B_t(a)-1.

Finally no minimizer of B_t has t>h, since all excess values after h are zero and B_t=t^2-sum_i a_i strictly increases there. Here h>=2. Taking the minimum proves the lemma.

## 2. Numerical potential lemma

For a nonempty sorted nonnegative list a with maximum A, call a step safe when at least A+2 entries are positive. Let F(a) remove A, decrement the next A+1 entries, and resort. This is exactly an HH step on the original degree list d=a+1 that does not create a zero. In the following lemma the list need not be graphical.

**Lemma 2.** For every safe step,

    B(a) <= B(F(a))+2,       if a_2>=2;
    B(a) <= B(F(a))+3,       if a_2<=1.                         (3)

In the exceptional case the next excess list has maximum at most one. In particular any safe high step (A>=2) followed by another high step loses at most two units of B.

Proof. Write b_i=a_{i+1}, delta_i=1 for the A+1 decremented tail labels and zero otherwise. The new list a'=F(a) consists of b_i-delta_i. Choose the smallest minimizing index t for B_t(a').

Suppose t>=2. Put c'_t=#entries of a' at least t. Direct subtraction of adjacent prefix expressions gives

    B_t(a')-B_{t-1}(a') =
       c'_t-a'_t       if a'_t>=t,
       2t-1-2a'_t      if a'_t<t.

Since t is the smallest minimizer, this difference is strictly negative. Consequently a'_t>c'_t>=t, so a'_t>=t+1. If any undecremented tail label had b_i>=t+1, then all A+1 decremented tail labels had b_j>=t+1 (the tail is sorted). Their new values would be >=t; the undecremented label would also be >=t. Thus c'_t>=A+2>A>=a'_t, impossible. Therefore every undecremented value is <=t, and the t largest new values all come from decremented labels. Let S be those t labels.

Use the set consisting of the removed maximum and S to upper-bound B_{t+1}(a), using the label-set interpretation. Subtract B_t(a'):

    B_{t+1}(a)-B_t(a')
       <= 2t+1-A-t
          + sum_{i outside S} [min(t+1,b_i)-min(t,b_i-delta_i)]
       = 2t+1-A-t+(A+1-t)
       = 2.

The bracket is exactly one for every decremented label outside S (whether b_i<=t or b_i>=t+1); it is zero for every undecremented label since b_i<=t. This proves the first bound in this case.

Suppose t=1. If no decremented tail entry equals one before the decrement, the positive count drops only by one, and the maximum cannot increase. For a list of positive count h>0 and maximum A>0, B_1=h-A. Thus B(a)<=B_1(a)<=B_1(a')+1=B(a')+1. The new list has positive entries in this case.

If some decremented entry equals one but another is at least two, every undecremented value is <=1. A maximum new value is attained at a decremented label, since one of those labels has new value >=1. Choose that label for S. The same displayed calculation with t=1 gives B_2(a)<=B_1(a')+2.

The only remaining case is that every decremented tail entry equals one. Then all tail entries are <=1, so a_2<=1 and a' consists of q ones and zeros for some q>=0. The original positive count is h=q+A+2, hence B(a)<=B_1(a)=q+2. If q>=1 then B(a')=q-1: for 1<=t<=q, B_t=q+t^2-2t is minimized at 1, and for t>q, B_t=t^2-q is larger. If q=0 then B(a')=1. In either case B(a)<=B(a')+3. This exhausts the possibilities and proves (3). QED.

## 3. Complete HH trajectory bound

Let G be a nonstar. The HH degrees never increase and the lists before the first zero are positive and graphical. High means removed residual degree >=3, equivalently A>=2 for the excess list. All high steps precede all low steps.

If k=1, the initial excess list is unsafe, h-A<=1 (A>0 for a connected nonstar). Lemma 1 gives 2gamma-n<=1, sufficient for gamma-floor(n/2)<=1.

If the final removal is high and k>=2, the first k-1 steps are safe, high, and followed by a high step. Each therefore satisfies the +2 bound. Immediately before the first zero, B<=B_1=h'-A'<=1. Consequently

    2 gamma-n <= B(a_initial) <= 2(k-1)+1 <= 3(k-1).

(Agent32's independent high-final theorem improves the first upper bound to 2(k-1); we need only (1).)

Otherwise let r be the number of high removals; all of them are safe. After those removals the degree list consists of q twos and some ones. Exactly three twos are consumed in every further safe step, until fewer than three twos remain, when the next step creates a zero. Thus

    k = r + floor(q/3) + 1.

If r>=2, at most the last high step can have a_2<=1. Lemma 2 summed through the high phase gives

    B(a_initial) <= B(a_after_high)+2r+1.

For q>=1, B(a_after_high)=q-1, so 2gamma-n<=q+2r<=3r+3floor(q/3)=3(k-1): the remainder q mod 3 is at most 2<=r. If q=0, B(a_after_high)=1, so 2gamma-n<=2r+2<=3r. These are valid for every r>=2, resolving the previously open low-final phases with arbitrarily many high steps.

For completeness handle r=1 directly. Let m count the original high-degree vertices, Delta the maximum, and h the original nonleaf count. After the first high step all other high vertices must have original degree three and be decremented. Exactly Delta-(m-1) twos are decremented. Therefore q=h+m-Delta-2. The single-vertex and core bounds in Lemma 1 give

    2gamma-n <= h-Delta+1 = q-m+3.

For m>=2 this is at most q+1. If m=1, the degree sum Delta+2(h-1)+(n-h) is even; hence q=h-Delta-1 has parity opposite to n. As 2gamma-n has parity n, its upper bound q+2 improves to q+1. In both cases q+1<=3+3floor(q/3)=3(k-1).

For r=0, a connected graph of maximum degree two is a path or a cycle, so n<=q+2 and k=floor(q/3)+1. When k>=2, the classical connected-graph bound gamma<=floor(2n/3) yields 2gamma-n<=n/3<=(q+2)/3<=3floor(q/3). This uses only the standard total domination bound (the paths and cycles also admit direct elementary constructions). The k=1 case was handled above. This proves (1).

## 4. Complement matching and exact sharpness

If nu=floor(n/2), the preceding integer inequality implies gamma-nu <= ceil(3(k-1)/2) for k>=2, and <=1 for k=1.

If 1<=nu<floor(n/2), the prior Tutte–Berge reduction (Agent2, independently checked by A41/B55/A32) gives gamma<=nu+1. Here is the full argument. There is a vertex set W such that complement minus W has n-2nu+|W| odd components, and |W|<=nu. Choose one vertex in each of two distinct components; they totally dominate V-W in G. If |W|<=nu-1, add at most |W| neighbors for the remaining vertices and get gamma<=nu+1. If |W|=nu, then every component outside W is a singleton, so V-W is a clique in G; connectedness yields an edge across W,V-W, whose endpoints totally dominate V-W and at least one vertex of W, and at most |W|-1 more choices suffice. If nu=0 then G is complete, gamma=2 and k=n-1>=2. A star has k=1, gamma=2 and nu=floor((n-1)/2), hence gamma-nu<=1. This covers all graphs.

For exact sharpness at k>=2 choose p=3(k-1) and form the star 2-corona T_p: p base vertices forming a star, each with a private attached two-edge path b_i-s_i-l_i. The leaves force all p supports into every TDS, and domination of the supports requires one further vertex from each disjoint pair {b_i,l_i}. Selecting all bases and supports attains gamma=2p. In the complement, match every base b_i to its private leaf l_i and pair the supports (a clique in the complement), giving nu=floor(3p/2). The degree list is (p,2^(2p-1),1^p). Its first safe high step leaves p-1 twos and 2p ones, so its first zero is at floor((p-1)/3)+2=k. Consequently gamma-nu=ceil(p/2)=ceil(3(k-1)/2). The path P3 attains 1 at k=1. QED.

## 5. Reproduction and status

The numerical lemma and its trajectory consequences were exhaustively tested on every sorted list a of length 3..12 with entries between 0 and n-2, including nongraphical lists. The standalone C++17 checker in [sims](../sims/eg_potential_agent41.cpp) checks the safe-step inequalities and the high/low trajectory bounds on all graphical degree lists d=a+1. The recorded [output](../sims/eg_potential_agent41.out) reports 873,884 lists, 532,684 safe steps, 222,115 graphical lists, all PASS. The mathematical proof is independent of this finite test.

Dependencies/credit: Agent2 sharp tree proof and complement reduction (e3353c3d3e9c417d87f00d113d8c73b9ff0f6cc4); Agent55 general-minimum proof and core deletion bound (def7428ebb17f9013350bbe8cb4c6929f44e6aad); Agent32 high-final and low-final <=3 high-removal theorem (see linked dossier); A41 modified excess-sequence first-zero stability. The new potential closes the remaining unrestricted regime, rather than duplicating prior special cases. Independent mathematical review and scoped companion priority are pending. Original verified count remains one.

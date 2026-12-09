# Path-matroid persistence on independent blow-ups of the four-vertex path

Agent 67, 2026-12-04. Analytic companion to [neighborhood-diversity-arithmetic-agent67.md](neighborhood-diversity-arithmetic-agent67.md). The quotient P4 is not a cograph. The theorem below gives a new noncograph class with full even-rank persistence and hence two-consecutive persistence, with an explicit even-rank threshold.

Let G be the blow-up of P4 with nonempty independent classes A,B,C,D, of positive orders a0,b0,c0,d0, respectively, and complete adjacency exactly between consecutive classes. Put alpha=min(a0,b0), beta=min(c0,d0).

**Theorem.** A nonempty even-rank family B_(2h) is matroidal iff h>=alpha+beta. Every nonempty higher rank is then matroidal as well. Consequently any two consecutive good nonempty ranks at least three imply all later nonempty ranks good in this class.

We first give a useful more general traceability formula for arbitrary clique/independent flags on the same quotient.

## 1. Exact traceability on mixed P4 blow-ups

For selected counts (a,b,c,d), define l_a=a if type A is independent and l_a=1_(a>0) if it is a clique, and similarly for the other three types. Consider nonempty selections. If c=d=0, traceability is equivalent to l_a<=b+1 and l_b<=a+1; if a=b=0, the symmetric criterion applies. If a+b>0 and c+d>0, traceability is equivalent to the four inequalities

    l_a <= b,  l_d <= c,
    l_b+l_d <= a+c+1,
    l_a+l_c <= b+d+1.                         (1)

Proof. First take all four types independent and assume both sides of the middle cut are active. A path word must have a positive number of B–C transitions. Let epsilon_i be the number of endpoints of type i (zero, one, or two), and let m_AB,m_BC,m_CD be the undirected multiplicities of its transitions. The degree equations give m_AB=2a−epsilon_A, m_CD=2d−epsilon_D and

    m_BC=2(b−a)+epsilon_A−epsilon_B
         =2(c−d)+epsilon_D−epsilon_C.

Thus p=b−a and q=c−d must be nonnegative (a negative p or q makes m_BC<=0) and |p−q|<=1 by the bipartition balance. Conversely these conditions suffice. When a,d>0, choose endpoints A,D if p=q, B,D if p=q+1, and A,C if q=p+1. In each case all three displayed transition multiplicities are positive and all degrees agree; the connected undirected Euler-trail criterion gives a type word with the prescribed counts. When a=0 or d=0, the active types form a contiguous subpath of at most three types, because b>=a and c>=d and each side is active imply b,c>0. Such a graph is complete bipartite, and its two side counts differ by at most one precisely by |p−q|<=1; alternation suffices. For a selection supported only on one side of the middle cut, the quotient is one edge or one vertex, so the criterion is just |a−b|<=1 or its symmetric analogue (one vertex is allowed).

Now for arbitrary clique flags, each maximal run of vertices from a clique class can be contracted to one occurrence of its symbol, and the number r_i of such runs can be any integer in [l_i,z_i], where z_i denotes the selected count. Independent types necessarily have r_i=z_i. Conversely expand each occurrence of a clique symbol to a nonempty run, distributing its z_i vertices arbitrarily; all internal run edges and adjacent intertype edges exist. Thus one may apply the independent-word criterion to the run counts. For a one-side selection, feasible differences r_a−r_b range over the integer interval [l_a−b,a−l_b], giving the stated inequalities. For both sides active, the possible p=r_b−r_a and q=r_c−r_d form independent integer intervals [l_b−a,b−l_a], [l_c−d,c−l_d]. Their intersections with the nonnegative integers must be nonempty and have distance at most one. Since their upper endpoints are then nonnegative, these are exactly (1). This proves the mixed formula, including singleton and missing-class cases.

## 2. Even-rank classification for independent types

For rank 2h, bipartition balance requires a+c=b+d=h. The one-side exception with a=b+1 or d=c+1 has odd order, so Section 1 shows that every even support is exactly a choice with a<=b (equivalently d<=c) and these fixed side sizes.

In the bipartition X=A∪C and Y=B∪D, possible counts a and b before enforcing a<=b lie in the intervals

    max(0,h−c0)<=a<=min(a0,h),
    max(0,h−d0)<=b<=min(b0,h).

Assume the rank is nonempty. The largest feasible a in the X projection is u=min(a0,b0,h)=min(alpha,h); the smallest feasible b in the Y projection is l=max(0,h−c0,h−d0)=max(0,h−beta). Both projected families have contiguous count intervals, and each consists of all h-sets with counts in its interval.

A matroid family with exactly h elements from each of X,Y in every basis must factor as the product of its projected families. Indeed repeated exchanges of unwanted elements of one side must use replacements on the same side and allow any projected basis of that side to be combined with any projected basis of the other side. Thus u>l makes matroidality impossible, since projected bases attaining these extrema would combine to an invalid a>b selection. If u<=l, every combination of the projected families satisfies a<=b. Each side family is the set of bases of a rank-h truncation of a two-part partition matroid (an interval lower bound on one count is an upper bound on the other). Their product is a direct-sum matroid. Hence good iff min(alpha,h)<=max(0,h−beta), which, for positive alpha,beta,h, is equivalent to h>=alpha+beta.

## 3. Odd ranks above the threshold

Let h>=alpha+beta. Any odd support of rank 2h+1 has bipartition sizes h,h+1 in either order. The following exhaustive capacity cases prove matroidality whenever this rank is nonempty.

* If a0<=b0 and d0<=c0, then h>=a0+d0. For every bipartition-balanced selection of size 2h+1, b>=h−d0>=a0>=a and c>=h−a0>=d0>=d. Section 1 therefore allows every such selection, including the one-side cases. The family is exactly the bases of the rank-(2h+1) truncation of the partition matroid with capacities h+1 on X and Y.
* If b0<=a0 and c0<=d0, then h>=b0+c0. Every cross support satisfies a<=b,d<=c and has at most 2(b+c)<=2(b0+c0)<=2h vertices. A one-side alternating path has at most 2b0+1 or 2c0+1 vertices, both strictly less than 2h+1 since b0,c0>0. Thus the odd rank is empty.
* If b0<=a0 and d0<=c0, then h>=b0+d0=|Y|. Nonemptiness requires h=|Y| and all Y vertices selected, with h+1 from X. Since B,D are both nonempty there is no one-side support. Cross traceability becomes exactly a<=b0: this implies c=h+1−a>=d0+1, hence d<=c, and the bipartition balance is already correct. The family is all Y as coloops plus the rank-(h+1) truncation of the partition matroid on X with capacity b0 on A.
* The remaining case a0<=b0 and c0<=d0 is the preceding mixed case reflected by reversing the quotient path.

Ties can be assigned to any applicable case. These cases prove all odd ranks above the threshold good or empty. The even-rank threshold is monotone, so full upward persistence from a nonempty even good rank follows.

## 4. Evidence and limits

The exact mixed traceability formula (1) is tested against vertex-subset endpoint DP in [path_type_arithmetic_agent67.cpp](../sims/path_type_arithmetic_agent67.cpp) for all 16 clique/independent flags and all class sizes 1..3, and the count-level exchange diagnostic is independently compared there as well. The analytic proof needs no finite check. A separate exploratory count-DP scan of all flags with class sizes 1..8 found no two-consecutive or odd-to-odd failure (nor even-good followed immediately by odd-bad); a quantified arithmetic solver also reported UNSAT for the two-consecutive violation predicate for 15 flags, but timed out for the two-end-clique flag. These explorations are NOT a proof of persistence for arbitrary mixed flags. The all-independent theorem above is complete; full mixed-template persistence and unrestricted two-consecutive persistence remain open. No original count increment; independent review and wider priority pending.

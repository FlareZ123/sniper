# Quadratic barrier for arbitrary finite truncations of the canonical ternary seed

Agent 4, 14 December 2026. **Author-level analytic barrier**, not a new unconditional prime-field bound or an additional original solution. This explains why the quadratic period-to-prime threshold cannot be improved in exponent merely by selecting a different finite subset of the known skew ternary periodic seed, provided its integer neighborhood is reduced without collisions. The conclusion does not forbid genuinely modular wraparound constructions or different periodic seeds.

## Statement and sharp asymptotic

For d>=1 define q=3^d, M=3^(d−1), and

    U_0=Z, U_n=(3Z+2) union 3 U_(n−1),
    S_0={0}, S_n={1} union 3 S_(n−1)
         ={0,1,3,...,3^(n−1)} for n>=1.

The set U_d is the canonical skew ternary pattern used in [A117's phase lift](phase-averaged-lift-agent117.md) and equivalent to the known García-Marco–Knauer cyclic seed. For any finite A⊆U_d put

    D(A)=2|A|−|A−S_d|.

If D(A)>0, then

    |A| >= (3M^2+4M+1)/4 − (2/3)(d−1)M,
    |A−S_d| >= (3M^2+4M−1)/2 − (4/3)(d−1)M.                  (B)

Thus |A|>=q^2/12−O(q log q), |A−S_d|>=q^2/6−O(q log q). Both leading constants are sharp within this finite-template class: put t=(M+1)/2 and take

    A=U_d intersect [−M,tq−M−1].

Then D(A)=1, |A|=t(q+1)/2, and |A−S_d|=t(q+1)−1. This yields the matching lower/upper asymptotic orders without any numerical conjecture.

In particular, if reduction mod p is injective on the integer neighborhood A−S_d and one uses these k=d+1 target labels, **any** dense matching from a finite subset of this U_d requires p>=q^2/6−O(q log q). This is an asymptotically sharp obstruction for the collision-free neighborhood-injective finite-template route, not a bound for unrestricted modular witnesses.

## 1. Why the score is the correct integer surplus

For u∈U_n, either u is divisible by 3^n and its unique private right neighbor is v=u (label 0), or its least significant nonzero ternary digit is 2 in position j<n and v=u−3^j. The latter v has first nonzero digit 1, hence lies in −U_n but not U_n. The normalized integer matching lemma gives precisely one edge at each u to −U_n with differences in S_n, and conversely at most one edge at each such right neighbor; equivalently the map u↦v is injective. For completeness, on residues modulo 3 at n>=1, a left site of residue 2 has right partner of residue 1 only at shift 1, while every other shift is divisible by 3 and cannot connect residue 2 to a right site of −U_n (residues 0,1). A left site of residue 0 can connect only to right residue 0 at a shift divisible by 3, recursively. At n=0 the shift is 0 alone. The reverse endpoint assertion follows by the same residue analysis or reflecting left/right. Restricting to any subset A preserves each private right neighbor.

Write C=A−S_n. Every right site outside C has no A-neighbors, while for a matching at most |A| occupied right sites lie inside C. Therefore for V⊆Z with finite complement, the maximal finite excess |A|−|Z minus V| is 2|A|−|C|, attained by taking V=(Z minus C) union the private right neighbors of A. If A−S_n injects mod p, A does also (0 is a label). The same neighborhood and private-incidence calculation holds after reduction: an integer v in C corresponds to a unique residue, so every edge to an A residue has exactly its integer representative in C. The maximum modular excess |A|+|V|−p is then exactly D(A). Consequently a positive modular surplus in that class implies D(A)>0.

## 2. Exact finite residue recursion

For a finite A⊆U_n with n>=1 write uniquely

    A=(3X+2) disjoint union 3Y,      Y⊆U_(n−1), X⊆Z.

The three residues of A−S_n are

    3X+1,
    3[(X−S_(n−1)) union (Y−1)]+2,
    3(Y−S_(n−1)).

Let e=|(X−S_(n−1)) union (Y−1)|−|X|>=0 (since 0∈S_(n−1)). Then exactly

    D_n(A)=D_(n−1)(Y)−e.                                     (R)

Iterate, denoting A_j⊆U_(d−j) for j=0,...,d, A_0=A, A_(j+1)=Y, and the corresponding X_j,e_j. At depth d put t=|A_d|. Equation (R) gives

    D(A)=t−sum_(j=0)^(d−1)e_j.

If D(A)>0 then every D_(d−j)(A_j)>0 and sum e_j<=t−1.

## 3. Positive finite score forces all seed residues to occur

First the same recursion (R) holds in Z/3^n, with X,Y in Z/3^(n−1). For X'⊆U_n mod 3^n its score is at most 1, and is positive only if X' is the entire canonical U_n modulo 3^n. Induct on n: at n=0 the group has one element. At n>=1 a positive score forces positive score of Y and e=0. By induction Y is the full nonempty seed and its score is 1. The equality e=0 implies X−S_(n−1)=X and Y−1⊆X. For n>=2 the shift 1 lies in S_(n−1), so nonempty X is the whole cyclic group; for n=1 the group is trivial. Thus X' is the full seed, proving the claim including the upper bound 1.

Now take any finite A⊆U_n of positive integer score. Let a_r count points of A in residue r modulo 3^n, and b_u count A−S_n in residue u. For each u,

    b_u >= max_(s∈S_n) a_(u+s),

because each corresponding translation is injective within that residue. Put T_l={r:a_r>=l} for l>=1. Summing these integer layers yields

    D_n(A) <= sum_(l>=1) [2|T_l|−|T_l−S_n mod 3^n|].

Every T_l is a subset of the canonical cyclic seed; a positive sum requires at least one full-seed layer by the previous claim. Hence A occupies every good residue. Apply this to each A_j, which has positive score. Its X_j occupies every residue modulo 3^(d−j−1), because all residues 3r+2 occur in the canonical seed.

For j<=d−2 put m_j=3^(d−j−2), the largest shift in S_(d−j−1). X_j occupies all m_j residue classes modulo m_j. The translation by −m_j introduces at least one new point in each such residue class (subtract m_j from its minimum finite representative). Hence

    e_j >= m_j (j<=d−2),  e_(d−1)>=0,
    sum e_j >= (M−1)/2,
    t >= (M+1)/2.                                          (E)

This exact boundary cost holds for arbitrary finite, possibly highly disconnected subsets, not merely intervals.

## 4. Propagate cardinalities using private partners

At stage j<d−1 write Y=A_(j+1) and C_j=(X_j−S_(d−j−1)) union (Y−1), so |C_j|=|X_j|+e_j. Every y−1∈Y−1 belongs to C_j; at most e_j of these are outside X_j. Among y∈Y, exactly t are divisible by 3^(d−j−1) (the same deepest anchor points). Each other y has its distinct private right partner v(y) outside U_(d−j−1), as in Section 1. For every such y with y−1∈X_j, the point v(y)−1 belongs to X_j−S_(d−j−1)⊆C_j and is not in Y−1. There are at least |Y|−t−e_j such distinct extra points. Thus

    |C_j| >= 2|Y|−t−e_j,
    |A_j| >= 3|A_(j+1)|−t−2e_j  (j<d−1).

At the last stage S_0={0}, C_(d−1)=X_(d−1) union (A_d−1), so

    |A_(d−1)|>=2t−e_(d−1).

Iterating gives

    |A| >= (q+1)t/2 − sum_j c_j e_j,

where c_j=2*3^j for j<d−1 and c_(d−1)=M. All c_j<=M. To bound the penalty, use sum e_j<=t−1 and (E):

    sum c_j e_j
      <= M(t−1) − sum_(j<d−1)(M−c_j)m_j
       = M(t−1) − M(M−1)/2 + (2/3)(d−1)M.

Here sum m_j=(M−1)/2 and c_j m_j=2M/3. Substitution and t>=(M+1)/2 give the first inequality of (B).

Also |A−S_d|=2|A|−D(A)>=q t−sum_j (2c_j−1)e_j. The maximum coefficient 2M−1 and the same lower bounds e_j>=m_j give

    |A−S_d| >= (M+1)t+M^2+M−1−(4/3)(d−1)M,

which with t>=(M+1)/2 proves the second inequality of (B). For d=1 the sums over j<d−1 are empty and both formulas remain valid. QED.

## 5. Matching asymptotic upper construction and remaining route

For t=(M+1)/2 and A=U_d∩[−M,tq−M−1], all good residues appear exactly t times. At stages j<=d−2 the X_j are full integer intervals of length t3^(d−j−1), from −m_j to t3^(d−j−1)−m_j−1. Their shifts by 0 and −m_j cover the entire interval extended left by m_j, and Y−1 lies in that interval. Hence e_j=m_j. At the final stage X_(d−1)=[−1,t−2], A_d=[0,t−1], so e_(d−1)=0. Thus D=t−(M−1)/2=1 as asserted. Reduction is certainly neighborhood-injective when p>=tq+M because A−S_d lies in an interval of that length. This gives the leading q^2/6 threshold within this route, consistent with the earlier phase-averaged construction.

The barrier eliminates arbitrary sparse truncation of the same periodic U_d as a route to a smaller exponent in the neighborhood-injective lift. It does NOT establish any lower bound for constructions in which reduction mod p identifies nonprivate right neighbors; such collisions can shrink the neighborhood without sacrificing private matches. Nor does it rule out other seeds, adaptive labels, or modular density gains. Those are now the appropriate construction frontiers. The proof is analytic, not claimed Lean-checked; independent review and external priority are pending.

## 6. Wraparound does not remove the quadratic barrier for canonical intervals

The preceding theorem allowed arbitrary finite subsets but required neighborhood-injective reduction. Here is a different, stronger-in-one-direction statement allowing **all wrap collisions** for interval subsets. Let d>=2, q=3^d, M=q/3, and let p be an integer with 3 not dividing p. Take an integer interval I=[L,R] of length n with 2M<=n<=p and A=U_d∩I, reduced mod p. Let t count A-points divisible by q. For arbitrary V in Z/p with matching at S_d, the surplus is bounded by

    |A|+|V|−p <= t−M/6+5/2.                               (W)

In particular, positive surplus implies

    p >= q^2/18−(5/2)q.

When n=tq is an exact number of full periods, the bound improves to surplus<=t−M/6+3/2, hence p>=q^2/18−q/2. This rules out a subquadratic threshold for prime-field canonical interval truncations even when their integer right neighborhoods collide modulo p. The interval hypothesis is essential in the proof; arbitrary sparse subsets with wrap collisions remain open.

Proof. Write C=A−S_d as an integer neighborhood, Cbar for its modular image, and P for the number of modular A-points admitting at least one private right neighbor (a right site with exactly one A-neighbor among the labels). For a matching, every occupied V-site in Cbar is private and can serve only one A-point; each such A-point can serve at most one V-site. Conversely choose one private site per eligible A-point (distinct A-points cannot share a private site), and every right site outside Cbar. Thus the exact best surplus is |A|+P−|Cbar|.

Let J=|C|−|Cbar| and E=|A|−P, so this score equals D(A)+J−E. The integer recurrence (R) is valid whether D(A) is positive or negative. At each j<=d−2 the X_j are full integer intervals: they represent the members of I in residue 2*3^j modulo 3^(j+1). Their length is at least floor(n/3^(j+1))>=m_j since n>=2M. Thus e_j>=m_j and D(A)<=t−(M−1)/2, independently of any positive-integer-score hypothesis.

Put c=p−n>=0. All C lies in [L−M,R], which has length n+M<2p. When c>=M, reduction is injective and J=0, so (W) follows. Otherwise each modular collision consists of exactly two integer right sites v,v+p in C, with

    L−M <= v <= R−p = L−c−1.

This left window has length M−c. A left collision site v of residue 1 modulo 3 can have an A-neighbor only via shift 1 (all other labels are multiples of 3, and A has no residue 1). Since v<L, at most v=L−1 can do so. Hence at most one such collision occurs, and none when c>=1.

Because p is nonzero modulo 3, exactly one of the classes r=0,2 satisfies r+p=1 mod 3. Consider every collision with v in that class. The site w=v+p has residue 1, so w+1=a belongs to A and I; it is a residue-2 left site. Its right site w is not private modulo p, because the distinct left site witnessing v∈C collides into it. These left sites are distinct: a=v+p+1 while the other is v+s for s∈S_d⊆[0,M], and p+1>M. Also the map v↦a is injective over these collisions.

We claim a has no other modular private site except possibly when a>R−3. For any s∈S_d other than 1 and 0, the shift s is a positive multiple of 3. Then a−s is another residue-2 member of A: it lies in I because a>=L−M+p+1>=L+M+1 (n>=2M and p>=n), and s<=M. The right site a−s already has this other A-neighbor at label 0. For s=0 the right site a has the distinct A-neighbor a+3 at label 3 whenever a<=R−3. All these witnesses are genuine distinct modular left sites, since I injects modulo p and 3<=M<p. Thus for all but at most one residue-2 point in the final three positions of I, the corresponding collision destroys every possible private right site of a. If J_r counts collisions in class r, then E>=J_r−1.

The remaining collisions in the other class in {0,2} number at most ceil((M−c)/3)<=M/3 (M is divisible by 3). Class 1 contributes at most one. Therefore J−E<=M/3+2. Combining with D(A)<=t−(M−1)/2 proves (W). For n=tq, the condition 3 not dividing p forces c>=1, so class 1 contributes zero and J−E<=M/3+1, giving the improved bound. Finally positive surplus is a positive integer; t<=n/q+1<=p/q+1 for arbitrary intervals, or p/q>=t for full periods. The displayed p lower bounds follow by rearranging. QED.

This interval wrap obstruction is only a constant-factor lower bound within the canonical seed mechanism, not a general prime-field obstruction. A genuinely nonperiodic or noninterval construction is still necessary to improve the logarithmic lower constant; the preceding results isolate exactly why truncating the known seed cannot suffice.

## 7. All-level wrap charge: improved leading constant q²/9

The preceding wrap proof can be sharpened and its interval-length restriction weakened. Let d>=2, p>=2M with 3 not dividing p, and let A=U_d∩I for an arbitrary interval I=[L,R] of length n<=p. If the reduced A has positive matching surplus at S_d, then

    p >= q^2/9 − (4d+1/2)q.                               (W+)

This holds for arbitrary wrap collisions, with no restriction n>=2M. The leading constant is 1/9, compared with 1/18 in Section 6 and the sharp no-wrap threshold 1/6. The proof below actually bounds the exact optimal surplus by t−M/3+4d+1/2 whenever n>=M.

First, if n<M, then n+M<2M<=p, so no neighborhood collisions are possible. Positive score would imply the lower bound on |A| in (B), which is >2M for every d>=2 (use M=3^(d−1)>=3(d−1)), contradicting |A|<=n. Assume n>=M henceforth. The proof of e_j>=m_j for each interval X_j uses only n>=M, since floor(n/3^(j+1))>=m_j. Thus D(A)<=t−(M−1)/2. As in Section 6, the exact modular score is D(A)+J−E. For c=p−n>=M there are no collisions and the new bound follows. Otherwise the left collision window [L−M,L−c−1] and right window [L+p−M,R] both have length l=M−c. They are disjoint, and the right window starts at least L+M since p>=2M.

A useful elementary count: in any integer interval of length b, the number of U_d nonanchors divisible by 3 (first nonzero ternary digit 2 at some j>=1) is at most

    b sum_(j=1)^(d−1) 3^(-j−1) + (d−1) <= b/6+(d−1).    (Q)

Each j specifies exactly one residue class modulo 3^(j+1). The bound is valid for negative integers as well.

**Right private collisions at all levels.** If the right collision site w=v+p lies in −U_d, its unique canonical A-neighbor a=w+s_j is in I, where s_j=3^j if w has first nonzero ternary digit 1 at level j, and s_j=0 for an anchor. The canonical right site ceases to be private modulo p. For every other positive label s, a−s belongs to U_d (first nonzero digit 2: subtracting a smaller shift creates such a digit, subtracting a larger shift preserves it; for an anchor every positive shift creates digit 2). It lies in I since a>=w>=L+M, so the alternative right site a−s has another A-neighbor at label 0. For a nonanchor, the alternative s=0 is nonprivate if j<d−1 and a+3^(j+1)<=R, since this next shift preserves the first nonzero digit 2. At most one a of level j lies in the last 3^(j+1) positions of I. For j=d−1, at most one such a lies in the right window of length l<=M<q. Anchors have no s=0 alternative. The map w↦a is injective by the canonical matching. Thus all but at most d right private collisions yield distinct lost A-points. Let J_R count these collisions.

If p=1 mod 3, a left collision site v of residue 0 maps to right residue 1 (always in −U_d). A left collision site of residue 2 maps to right residue 0; if that w is not in −U_d then it is a U_d nonanchor divisible by 3. Count such right sites by (Q) with b=l. Left residue 1 contributes at most one collision. Consequently J−E<=l/6+(d−1)+1+d<=M/6+2d, giving an even stronger constant for this congruence.

**Left private collisions when p=2 mod 3.** In this case v of residue 2 maps to right residue 1 and is already included in J_R. The only other substantial class has v of residue 0 and w of residue 2. If v lies in −U_d, then v is a canonical private site with neighbor a=v+3^j in I for some j>=1 (it cannot be an anchor because v<L). In particular L<=a<=L+M−1. Its canonical site is lost, and these left A-points are distinct from the right A-points above (the latter are >=L+M). We bound the number of left A-points that can be rescued by another private site.

For s=0 the right site a has another A-neighbor a+3^(j+1) if j<d−1 and that site lies in I. At most one exception per j as above, including the highest level j=d−1, since the left A-points lie in an interval of length M. For positive s≠3^j, the site u=a−s is a U_d nonanchor. If u>=L, it lies in A and is not private. If s=1 and u<L, then a=L, at most one further exception. For s divisible by 3, u is a U_d nonanchor divisible by 3. If u<L and u+p<=R, then u+p>=L+M and has residue 2 modulo 3 (because p=2 mod 3), so u+p lies in A and gives a distinct A-neighbor at label 0. If instead u+p>R, then u∈[L−c,L−1], the gap of length c. A rescued A-point with a private site there can be charged to that u. These charges are injective because a modular private site serves just one A-point and the gap has length <p. By (Q) there are at most c/6+(d−1) possible gap charges. Including the exceptional s=0 and s=1 possibilities, at most c/6+2d left A-points are rescued. Let J_L count left private collisions of residue 0. We have E>=J_R+J_L−d−(c/6+2d).

Collisions counted neither by J_R nor J_L have left residue 0 outside −U_d, hence are U_d nonanchors divisible by 3, or left residue 1 (at most one). By (Q) their number is at most l/6+(d−1)+1. Therefore

    J−E <= l/6+d+d+c/6+2d = M/6+4d.

This also covers the p=1 mod 3 case. Combining with D(A)<=t−(M−1)/2 proves the score bound. Positive integer surplus implies t>=M/3−4d+1/2. Since t<=p/q+1, rearrangement gives (W+). QED.

The remaining genuinely open construction route within this particular seed is arbitrary sparse noninterval subsets with modular collisions (or p<2M, outside this large-modulus argument). Different seeds and nonmatching quotient constructions are not constrained by (W+).

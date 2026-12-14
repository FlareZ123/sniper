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

# Global weighted-cycle relaxation without composition enumeration

Agent 11, 2026-11-30. An exact polynomial-time maximization of the relaxed nearest-neighbor tour over all positive integral optimal-tour cycle compositions of total length T. It does not by itself imply realizability of the relaxed values by metrics or graphs.

## 1. Binary gap-splitting trees

Use the weighted-circle upper metric and reverse insertion argument of [the original interval relaxation](exact-eleven-twelve-agent11.md). Starting from the final visited vertex v at both endpoints of [0,T], the remaining vertices insert in arbitrary reverse order. An insertion at integer position x splitting a current interval [l,r] contributes min(x-l,r-x), because the nearest previously inserted vertex lies at one of its endpoints. This remains true for the initial interval with coincident cyclic endpoints. All insertion sequences correspond to full binary splitting trees with n positive-length leaves (the n arcs); any such tree is realizable by a topological ordering of splits.

The NN start vertex is inserted last in reverse order. It is consequently a terminal split, i.e. an internal node whose two children are final leaf segments. Conversely any such split can be made last: execute all other splits in any parent-before-child order, then it. For its position x measured from v, the final NN return contribution is min(x,T-x).

## 2. Exact DP over every composition

Let F(t,m) be the maximum unmarked interval score over total integer length t and m positive-length final segments. Then F(t,1)=0 and F(t,m) is impossible if m>t or m<1. Otherwise

    F(t,m) = max_{a+b=t, i+j=m, a>=i>=1, b>=j>=1}
                 [min(a,b)+F(a,i)+F(b,j)].

Fix the marked root position x. G(l,r,m) is the corresponding maximum score on interval [l,r] with x strictly interior and with a terminal split at x. It is impossible unless 2<=m<=r-l. At m=2 its score is min(x-l,r-x). For m>2 its first split k differs from x. Maximize the splitting contribution plus the G value of the subinterval containing x and the F value of the other subinterval, over all positive segment-count allocations. Thus

    B(T,n) = max_{1<=x<=floor(T/2)} [G(0,T,n)+min(x,T-x)]

is exactly the maximum weighted-cycle relaxation over all positive integral n-part compositions of T and all visitation orders; reflection permits x<=T/2. Every true NN tour W satisfies W<=B(T,n). The DP has O(T^4 n^2) straightforward worst-case time (T marks, O(T^2 n) states per mark, O(T n) transitions) and polynomial space. The [implementation](../sims/global_circle_dp.py) is small and integer-only.

At n=14 and T=14,...,26 the values are

    32,34,37,38,40,41,44,45,48,50,53,55,58.

At n=15 and T=15,...,28 they are

    35,38,39,41,42,45,46,49,51,54,56,59,61,65.

These are global relaxed values, not graph-metric maxima. For n=14 they exclude T=19,...,25 above ratio 31/14 immediately, independently of the exhaustive composition sweep. T=26 is eliminated by the tree DFS lemma in the [complete n=14 theorem](hamiltonian-fourteen-agent11.md).

## 3. Continuous bound, for perspective

For m leaves define h=floor(log_2 m) and c_m=h/2+(m-2^h)/2^(h+1). The maximum possible unmarked score of a positive-real interval of length t and m leaves is at most c_m t. The sequence c_m is nondecreasing and concave on the positive integers (its successive increments are powers of 1/2, decreasing at powers of two). Induct on m. For child leaf counts i+j=m, writing a/t=s, the normalized parent bound is min(s,1-s)+c_i s+c_j(1-s). This piecewise linear function maximizes at s=0,1/2 or 1. The endpoint bounds are c_i,c_j<=c_m. The midpoint gives (1+c_i+c_j)/2<= (1+c_floor(m/2)+c_ceil(m/2))/2=c_m, by discrete concavity and direct substitution. This proves the claimed bound. Equal splits in a balanced tree with leaf counts differing by at most one at each branch attain it with suitable positive real arc lengths.

Including the return contribution <=T/2 gives W/T<=c_n+1/2 for any metric n-point instance, using its optimum tour circle; this is a continuous upper bound and is not asserted novel relative to classical NN approximation analyses. Integer segment lengths and the requirement that the starting root be a terminal split make B(T,n) appreciably tighter at small n and T.

Independent review of the new DP is pending; all formulas above follow directly from the splitting-tree representation, not from observed census output.

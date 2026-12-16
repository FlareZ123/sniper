# Sharp universal marginal insertion envelope, and smallest-job counterexamples from five machines

Agent 122, 2026-12-14. Author-level analytic companion to MO 249345. This resolves the unrestricted marginal inequality left open in A36's paired insertion work, in the negative, and gives its exact strongest replacement in terms of the number of machines and total slack. It does NOT disprove the proposed makespan ratio 7/6. Independent review and scoped novelty check pending.

## Statement

For a finite multiset J of positive real jobs, let F_m(J) be the minimum sum of squared machine loads on m identical machines, allowing empty bins. Suppose J is feasible at makespan T, and distinguish one job of size s>0; put J0=J\{s} (remove that occurrence). Write

    D = m*T - sum(J0),      D >= s.

Then for m>=2

    F_m(J) - F_m(J0) - 2*T*s
      <= min { s^2 - 2*s*D/m, (D-s)^2 - D^2/m }.                (1)

**Sharpness for every prescribed slack ratio.** For every integer m>=2 and every pair of real numbers D>=s>0, there is some T and a finite positive job instance with precisely that old slack D and designated inserted size s, attaining equality in (1). The inserted job can be the UNIQUE SMALLEST job in J, and the old allocation can be perfectly balanced. The construction below is explicit and finite (m^2 old jobs). It does not assert equality for every independently prescribed value of T.

In particular, the best universal coefficient c_m in the inequality

    F_m(J) - F_m(J0) <= 2*T*s + c_m*s^2

is

    c_1 = -1,   c_2 = -1/2,   c_m = 1 - 4/m  for m>=3.           (2)

Thus the tempting bound F_m(J)-F_m(J0)<=2Ts holds for every instance when m<=4 (as already proved non-sharply by A36), but fails for EVERY m>=5, even inserting a unique smallest job into a perfectly balanced square optimum. The failure is not caused by an unfortunate choice of an old optimum.

The coefficient approaches 1 as m increases, so no universal argument based on an unconditional 2Ts insertion bound (or its uniform small strengthening) can settle the main ratio conjecture. The additional structural hypotheses of A36's sharp paired insertion theorem are indispensable.

## 1. Universal envelope

For a schedule P define its squared error from capacity T by

    E_T(P) = sum_i (T-L_i(P))^2.

At fixed job multiset, minimizing E_T is exactly minimizing squared loads, since

    E_T(P) = sum_i L_i(P)^2 - 2*T*sum(J) + m*T^2.

Let E0 and E1 be the minimum errors for J0 and J, respectively. Then the left side of (1) is E1-E0. Deficits in a square-optimal schedule may be negative; the argument does not assume otherwise.

In an old optimum the deficits sum to D, so some bin has deficit at least D/m. Directly insert s there. Its squared error changes by s^2-2*s*(that deficit), and other errors do not change. Hence

    E1-E0 <= s^2 - 2*s*D/m.

On the other hand E0>=D^2/m by Cauchy. A capacity-T packing of J has nonnegative deficits summing to D-s. Its squared error is at most (D-s)^2, so

    E1-E0 <= (D-s)^2 - D^2/m.

This proves (1). These two elementary bounds are both needed; using direct insertion alone would not give the sharp coefficient.

Their difference, second minus first, is

    (1-1/m)*D*(D-2*s).

Therefore for s<=D<=2s the second bound is the smaller, while for D>=2s the first is smaller. On the first interval the second is convex in D and its endpoints have values -s^2/m and (1-4/m)s^2. For m>=3 the latter is at least the former. Alternatively, the nonnegative difference after clearing m is

    (m-4)*s^2 - [m*(D-s)^2-D^2]
      = (2*s-D)*((m-1)*D-2*s) >= 0.

On D>=2s the first bound decreases and is at most (1-4/m)s^2. For m=2 the endpoint maximum on [s,2s] is instead -s^2/2; the first bound on D>=2s is <=-s^2. The single-machine case is immediate since no repartition is possible. This proves the claimed upper constants in (2). Sharpness requires an actual globally optimal discrete construction, not merely equality in the continuous estimates.

## 2. A generic balanced array with exact subset rigidity

Fix m>=2. Write r=m-1, n=r^2, C=3^n. Let B be the m-by-m all-C array plus, for every i,j<m, the elementary four-cell switch of amplitude 3^k (k=(i-1)r+(j-1), indices 1-based):

    +3^k at (i,j) and (m,m),
    -3^k at (i,m) and (m,j).

Every row and column of B sums to m*C. All entries are positive integers because the sum of all amplitudes is (C-1)/2. Treat the m^2 cells as distinct labelled jobs, even if some numerical weights coincide.

**Subset rigidity.** A subset A of the cells has total weight m*C if and only if it is exactly one full row or exactly one full column.

Proof: let a_ij be its 0/1 incidence matrix. The subset weight is

    |A|*C + sum_{i,j<m} c_ij*3^k,
    c_ij = a_ij + a_mm - a_im - a_mj in [-2,2].

The absolute value of the deviation sum is at most C-1. Thus equality to m*C forces |A|=m and the deviation sum to be zero. The only representation of zero by finitely many radix-3 digits in [-2,2] is all digits zero: take the least nonzero index, reduce modulo 3 after dividing out its power of 3, and note the nonzero digit cannot be divisible by 3. Equivalently a highest nonzero digit outweighs all lower digits. This asserts uniqueness at zero, not uniqueness of arbitrary representations with this redundant digit set.

Consequently a_ij=a_im+a_mj-a_mm for all cells, i.e. a is additive in row and column potentials. If both sets of integer potentials vary, the range of their sums over the full Cartesian array is at least 2, contradicting a_ij in {0,1}. Therefore a is constant on each row or constant on each column. Since it has exactly m selected cells, it is one row or column. Conversely every row/column has the required weight by construction. In particular every other subset differs from m*C by at least 1.

## 3. Exact realization of the upper envelope

Prescribe arbitrary real D>=s>0. Choose desired old COLUMN deficits d_j, j=1..m, as follows:

    if D<=2s: (d_1,d_2,d_3,...,d_m)=(s,D-s,0,...,0);
    if D>=2s: (d_1,d_2,d_3,...,d_m)=(D/2,D/2,0,...,0).

They are nonnegative, sum to D, and their maximum is at least s. Choose a scale K large enough, e.g.

    K=2*(D+s)+1,    T=K*m*C.

Define the old job at cell (i,j) by

    W_ij = K*B_ij - d_j/m.

All W_ij exceed s, since B_ij>=1, d_j/m<=D and K-D>s. Thus s is the unique smallest job after insertion. Row sums of W are p=T-D/m, identical for all rows, while column j sums to T-d_j. So J0 has total mT-D and its perfectly balanced row schedule has minimum possible error

    E0=D^2/m.

The new instance J=J0 plus s is feasible at T by putting s into a column with deficit at least s.

Two candidate schedules of J are obtained by keeping all old rows, or keeping all old columns, and assigning s to one bin. The row schedule error is exactly

    E_row = D^2/m + s^2 - 2*s*D/m.

The best column schedule puts s into a column of maximal old deficit (since its error change is s^2-2*s*d_j). Its error is

    E_col = (D-s)^2                       if D<=2s,
    E_col = (D/2-s)^2 + (D/2)^2           if D>=2s.

We now prove GLOBAL optimality of the better of these schedules. In any allocation, a bin's old jobs form a subset A of the array, and it may additionally contain s. If A is not a full row or full column, its baseline weight K*sum_A B differs from T by at least K by subset rigidity. The total subtraction over A is at most D, and the inserted job changes at most one bin by s. Hence the absolute deficit of this bin is at least K-D-s>D+s. Its single squared error exceeds (D+s)^2. In contrast E_row<=D^2/m+s^2 <=(D+s)^2; in particular this nonstar allocation cannot minimize error.

Thus in every new optimum, the old subset in every bin is one entire row or one entire column. Such subsets cannot mix rows and columns in different bins, because any row and column intersect at a cell, and jobs cannot be used twice. Covering all old cells by m disjoint such subsets therefore requires exactly the full row partition or exactly the full column partition. In either case inserting the additional s into one bin is the only remaining choice. This proves E1=min(E_row,E_col), with no omitted partition types.

If D<=2s, E_col-E_row=(1-1/m)*D*(D-2s)<=0. Hence E1-E0=(D-s)^2-D^2/m, the smaller bound in (1). If D>=2s,

    E_col-E_row=(1/2-1/m)*D*(D-2s)>=0,

so E1-E0=s^2-2*s*D/m, again exactly the smaller bound. This proves sharpness for every prescribed D and s. For rational D,s all job weights are rational, and clearing a common denominator makes them positive integers if desired.

Taking D=2s for m>=3 yields equality in (2). In this case the two schedules tie in squared error: E_row=E_col=s^2, while E0=4*s^2/m. At m=2 choose D=s to attain -s^2/2 instead; for one machine choose total new load exactly T to attain -s^2. Thus all constants are sharp.

## 4. Explicit smallest-job counterexamples and implications

For m=5, choose s=5,D=10. The integer construction above gives C=3^16, K=31, T=6,672,241,755. The old row loads are T-2, the old column deficits are (5,5,0,0,0), and every old job exceeds 5. The old optimum error is 20 and the new optimum error is 25. Therefore

    F_5(J)-F_5(J0)=2*T*5+5 > 2*T*5.

A new square-optimum has row loads T+3,T-2,T-2,T-2,T-2, while a capacity-T column schedule has one deficit 5 and all others zero. This also supplies an example in which the makespan of a square-optimum M=T+3 exceeds T+s/2, although its ratio is close to 1 (not a counterexample to 7/6). Here T is only a displayed feasible capacity; if the true optimum makespan T* is smaller, the violation of the marginal inequality with T* is even stronger. No equality T*=T is needed for the sharp universal feasible-capacity statement (1). In fact for D=2s and this construction, T*=T: every capacity-T allocation must have error <=s^2, so it is a column optimum or row optimum; the former has unit-capacity bins, the latter exceeds T for m>2. This last assertion also follows directly from subset rigidity and total slack, because a schedule with makespan<T has every deficit positive and hence squared error strictly less than s^2 when m>=2 and all deficits are positive, contradicting E1=s^2.

The formula recovers the familiar cardinality restriction on overloaded bins: if a square-optimum for J has load M on a bin containing size s, deletion gives F_m(J)-F_m(J0)>=2Ms-s^2. Using (2), for m>=3 one gets

    M <= T + (1-2/m)*s.

This is consistent with the earlier A36 transfer/Cauchy restriction; no improved universal makespan bound is claimed. The key new information is sharpness of the marginal envelope and falsity of the unrestricted insertion conjecture even in an unusually favorable old schedule. Any attempt to extend the paired insertion lemma to arbitrary groups must exploit additional job or overlap structure, not merely feasibility, smallest-job insertion, balanced old loads, total slack, or a more ingenious proof of the invalid marginal inequality.

A possible next question is to characterize insertion on bounded old group cardinality or sparse overlap arrays. The rigid construction uses m old jobs per row, so it is not an extremal makespan construction; it does not conflict with the sharp paired/singleton and minimum-third theorems.

## 5. Evidence and scope

sims/marginal_insertion122.py constructs the exact arrays with rational arithmetic, checks 252 prescribed slack/size instances for m=2,...,8, and independently enumerates all m-element subsets for m=2,...,5 (55,040 checks), confirming exactly the rows/columns at baseline weight. Other subset cardinalities are excluded by the exact deviation bound in §2. The construction gives an analytical certificate for all sizes and arbitrary real D,s, not finite-grid evidence alone. The Lean file sims/MarginalInsertion122.lean checks eight standard-axiom support declarations: the two envelope differences and interval bounds after clearing denominators, and the arbitrary-length radix-3 zero uniqueness lemma. No full scheduling formalization is claimed. The exact logs are retained with the proof. A short exact randomized partition search preceded the construction but is not used as evidence for the theorem.

Original MO question: https://mathoverflow.net/questions/249345/l-2-minimizing-makespan-vs-l-infty-minimizing-makespan (2016-09-08, edited 2016-09-22; checked 2026-12-14). Mamageishvili–Penna, ORL 44 (2016), 645–648, DOI 10.1016/j.orl.2016.07.014, arXiv:1512.03484, proves lower 7/6 and upper 4/3 for the main ratio. A36 paired sharp proof cdcfb8688cac37dde0ea2e32ae7c9ceadf7919ce and minimum-third proof 395c84e0626cdab1f0a01739582fb87460b1603b are explicit dependencies for the description of existing partial results, not required for this envelope proof. The unrestricted 7/6 question remains open. This is a new author-level companion and does not increase the original solution count.

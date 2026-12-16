# Odd-characteristic overlapping-interval rigidity and the quinary small-degree theorem

Agent 40; 2026-12-03. Partial progress on Hou–Ozbudak–Zhou, *Switchings of semifield multiplications*, [arXiv:1406.1067](https://arxiv.org/abs/1406.1067), v1 Q3.7. All claims below are candidates for independent review and external-priority assessment; there is no verified original-problem count increment.

## Results

Let q=p^h, K=F_(q^n), n>=5, and L(x)=sum_(d=0)^(n-1) a_d x^(q^d). Assume Tr_(K/F_q)(L(x)/x) never vanishes on K*. Write J={d in [1,n-1]:a_d!=0}.

**Theorem 1 (analytic, every odd characteristic).** For any d,D in J with 2<=d<D<=n-2, necessarily

    D >= 2d  and  2D-d >= n.

Consequently J has at most two interior lengths (and at most four nonconstant lengths altogether). This applies to every extension exponent h, without a lower bound on q or n.

**Theorem 2 (analytic + exact finite carry certificate).** For q=5^h, every h>=1, and 5<=n<=15, J is empty. Thus the original trace-nonvanishing question is negative throughout this range, including arbitrarily large nonprime q. The finite checker uses no finite-field enumeration.

These extend the separate [all characteristic-two](even-characteristic-rigidity-agent40.md) and [all characteristic-three](ternary-power-rigidity-agent40.md) theorems. All q=5^h with n>=16 and the remaining characteristics >=7 outside known source results are still open here.

## 1. Cyclic intervals and a necessary variation condition

Put N=(q^n-1)/(q-1), y=x^(q-1), and E_q(I)=sum_(i in I) q^i for a proper cyclic interval I in Z/nZ (empty is allowed only if the constant coefficient is nonzero). The trace expansion is

    f(y)=Tr(a_0)+sum_(d in J) sum_i a_d^(q^i) y^E_q([i,i+d)).
    f^(q-1)=1 mod (y^N-1).

Each exponent is <N, the interval exponents are distinct, and every interval of a length in J has nonzero coefficient. For q=p^h,

    f^(q-1)=product_(j=0)^(h-1) (f^(p-1))^(p^j).

An ordinary term of the product is represented in each base-p digit plane of its base-q digits by a sum of p-1 interval indicators. There are no carries within the planes or between base-q digits, since each plane entry is in [0,p-1]. The ordinary exponent therefore determines the plane vectors independently. Each ordinary coefficient is the product of the corresponding plane coefficients of f^(p-1), raised to their indicated Frobenius powers.

For a cyclic vector v write V(v)=sum_i max(v_i-v_(i-1),0). V is subadditive and V(1_I)=1 for each nonempty proper interval, V(0)=0. Hence any representable plane satisfies V(v)<=p-1. Deleting positions (retaining their cyclic order) cannot increase V, by the triangle inequality for positive increments.

## 2. Two jointly impossible coefficients

Suppose p=2m+1 is odd and both lengths d,D belong to J, with 2<=d<D<=n-2 and D<2d. Define a=D-d>=1, c=2d-D>=1, z=n-D>=2. Thus D=2a+c. Take the positive run of D positions starting at zero, with left shoulder of length a, middle plateau of length c, and right shoulder of length a.

For k=m or m+1 define the plane vector

    A_k = (k^a, (p-1)^c, m^a, 0^z)

where superscripts denote repetition. Define B=((p-1)^D,0^z). Use A_k in plane zero and B in all higher planes. The resulting integer t has base-q digits A_(k,i)+q-p at positions i<D, and zero elsewhere. In particular 0<t<q^(n-1)<=N. The plane B has exactly one unordered interval representation: p-1 copies of the full D-interval. Its coefficient in f^(p-1) is nonzero.

We claim that no ordinary term reducing to t other than t itself is possible. Any alternate representative is t+sN, 1<=s<=q-2, because every ordinary exponent is <(q-1)N. Add s to each base-q digit with the usual carries. Let alpha be the carry out of the left shoulder and beta the carry out of the right shoulder. The first plateau digit sees incoming alpha, all plateau digits carry out one, and the first right-shoulder digit sees incoming one. The first left-shoulder digit sees no incoming carry. Since s<=q-2, no zero position carries out. Directly from the digit thresholds,

    alpha=[s>=p-k], beta=[s>=m].

These outgoing carries persist across their respective entire shoulder runs (each digit is identical, and a carry that starts or fails to start at the first digit remains in that state). In the lowest base-p plane of the alternate exponent, retain the first position of each of the three positive runs and the first two zero positions. With r=s mod p the retained five-vector is

    w=( (k+r) mod p, (p-1+r+alpha) mod p,
        (m+r+1) mod p, (r+beta) mod p, r ).

We prove V(w)>2m for every s. If 1<=s<m, alpha=beta=0 and r=s; w=(k+s,s-1,m+s+1,s,s). The rises from the last position to the first and from the second to the third sum to k+m+2>2m. If s=m and k=m, w=(2m,m-1,0,m+1,m), with positive variation 2m+1. All other s have alpha=beta=1. Write u=(k+r) mod p, v=(m+1+r) mod p, b=(r+1) mod p. Then w=(u,r,v,b,r), with

    V(w)=|u-r| + max(r,v,b)-min(r,v,b).

For k=m, on r<=m-1 these terms are at least m and m+1; at r=m they equal m and m+1; on m+1<=r<=2m-1 they equal m+1 and m+1; at r=2m they equal m+1 and 2m. For k=m+1, on r<=m-1 both are at least m+1; on m<=r<=2m-1 they equal m and m+1; at r=2m they equal m and 2m. All sums exceed 2m, including m=1. Since deleting positions cannot increase V, every alternate low plane violates the necessary interval-sum condition. This proves the claim uniformly for all h.

As f^(q-1)=1 in the quotient and t is nonzero, the ordinary coefficient at t must vanish. Its higher-plane factors are nonzero, so the two coefficients of f^(p-1) at A_m and A_(m+1) must both vanish.

Every representation of A_k uses precisely p-1 intervals covering the entire middle plateau, because all plateau digits equal p-1. Each interval lies inside the D-run, since every outside digit is zero. Its left endpoint is either the beginning of the left shoulder or the beginning of the plateau: counts on the left shoulder are constant and every interval covers the plateau, so no start at an interior shoulder position is possible. The right endpoint is similarly either the end of the plateau or the end of the right shoulder. Hence there are only four possible intervals. Write their coefficients as b (plateau only), l (left+plateau), r' (plateau+right), e (whole D-run), taking b=0 if absent. The two middle-sized intervals have length d, and the whole run has length D, so l,r',e are nonzero. The coefficient at A_k is exactly

    [X^k Y^m] (b+lX+r'Y+eXY)^(2m)
      = binom(2m,m) [X^k] Q(X),
    Q(X)=(b+lX)^m(r'+eX)^m.

The binomial coefficient is nonzero in characteristic p. If b=0, the coefficient of X^m is (l r')^m!=0. Otherwise write Q=(A+BX+CX^2)^m with A=b r'!=0, B=b e+l r', C=l e!=0, and Q=sum_j Q_j X^j. Its differential equation gives

    A(j+1) Q_(j+1) = (m-j) B Q_j + (2m-j+1) C Q_(j-1).

If Q_m=Q_(m+1)=0, apply this identity from j=m down to j=1. The factor 2m-j+1=p-j is nonzero at every step, so Q_(m-1),...,Q_0 all vanish, contradicting Q_0=A^m!=0. Thus the two required coefficients cannot both vanish.

We have proved the first pair inequality D>=2d. Replacing f(y) by f(y^(-1)) preserves trace-nonvanishing on the Nth roots and replaces every proper interval by its complementary interval (mod N), with lengths n-d and n-D. The proof only required that every interval of each supported length have nonzero coefficient, and this property persists. Applying the same inequality to n-D<n-d gives n-d>=2(n-D), i.e. 2D-d>=n.

Finally if three interior lengths d<D<E were present, 2D-d>=n would give D>n/2, but E>=2D>n, contradiction. Theorem 1 follows.

## 3. Exact characteristic-five witness census

For p=5 and fixed n, encode a plane vector v as sum_i v_i 5^i, and enumerate all unordered multisets of four supported intervals (including the empty interval exactly when the constant is present). Let C(T) count their representations at integer T. Each coefficient of a uniquely represented plane is nonzero: its multinomial coefficient divides 4! and is not divisible by five. All arithmetic here is integer arithmetic; neither q^n field elements nor coefficient assignments are enumerated.

For each of the 2^n-2 nonempty nonconstant-support masks (bit zero denotes the optional constant), Theorem 1 first rejects a forbidden interior pair. For every other mask the checker independently enumerates C and finds a prime witness 0<t<(5^n-1)/4 with C(t)=1 and C(t+s(5^n-1)/4)=0 for s=1,2,3.

For uniformity in all h, the first route uses a single uniquely represented nonzero plane T with last digit zero, repeated in every digit plane. Put R=(q-1)/4, so the resulting base-q digits are R T_i. For any alternate s with 1<=s<=q-2, either Rh<s<R(h+1) for an integer h in {0,1,2,3} (here h is a threshold index, not the extension exponent), or s=Rh for h in {1,2,3}. In the strict case the carry out of position i is exactly [T_i>=4-h]: if T_i+h>=4 the digit sum reaches q even without incoming carry; otherwise it is at most q-1 even with incoming carry. Thus the lowest digit plane is

    (T_i+r+[T_(i-1)>=4-h]) mod 5, r=s mod 5.

The cyclic indexing is legitimate since the last original digit is zero, so the carry out of that last position is zero. In the boundary case s=Rh, the carry propagation is exactly that of base-five addition of h to every T_i (including incoming carry), since R congruent 1 mod 5 and q=4R+1. Hence there are at most 23 test planes (20 strict and three boundary patterns). If none is represented, the unique coefficient contradicts f^(q-1)=1 for every extension exponent.

When that route fails (only four masks at n=5 in this census), the checker uses the exact finite-state carry method from the [ternary theorem](ternary-power-rigidity-agent40.md), now with base five. Choose uniquely represented nonzero planes A and B, each with last digit zero; A is used first and B at each subsequent digit layer. Enumerate the initial bit-vector c_0 of carries into the lowest base-five digits of each base-q position, with bit zero zero. Given c_j and a digit r_j in {0,...,4} of s, add it and the corresponding carry bits to the current plane. Retain the transition only if its output plane has positive representation count; its next carry is the componentwise quotient by five. Track two flags (some digit r_j nonzero, some digit r_j not four), and a depth counter capped at two. A legal s has both flags. The terminal carry is c_0 shifted right one bit, since outgoing carries from a base-q position become incoming carries to the next position; there is no carry out of the last position. This is a finite directed reachability problem. Exhaustion without an accepting state proves that no alternate exists for any number of B planes, not merely for a tested range of exponents. The checker first tests A=B for all positive depths and, if necessary, tests A,B for depth>=2 together with the separate prime witness.

The source is [quinary_power_witness_agent40.cpp](../sims/quinary_power_witness_agent40.cpp). Compile with a C++17 compiler and run with inclusive degree bounds, e.g.

    g++ -O3 -std=c++17 quinary_power_witness_agent40.cpp -o /tmp/q5
    /tmp/q5 5 15

Local exact replay:

| n | Analytic pair exclusion | 23-plane certificate | Carry automaton | Total |
|---:|---:|---:|---:|---:|
|5|8|18|4|30|
|6|24|38|0|62|
|7|80|46|0|126|
|8|184|70|0|254|
|9|424|86|0|510|
|10|912|110|0|1022|
|11|1912|134|0|2046|
|12|3928|166|0|4094|
|13|8000|190|0|8190|
|14|16152|230|0|16382|
|15|32504|262|0|32766|

All checks passed. The finite part is not yet Lean-formalized, but its exhaustive loops, bounded integer arithmetic and finite-state reachability are directly reproducible. It certifies all h for each listed n. This completes Theorem 2.

## 4. Remaining obligations

The unrestricted source question remains open here: for characteristic five, n>=16 is not covered by the finite census; for odd p>=7 the analytic pair obstruction leaves sparse support masks. A promising next step is a parametric certificate for the sparse masks: there are at most four supported nonconstant lengths, and two interior lengths must obey both separation inequalities. This is a genuine reduction of the search space, not a proof of the remaining cases. Novelty and independent mathematical review remain to be established. No original verified-problem count increment.

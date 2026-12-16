# Compressed distributions and rare-occurrence asymptotics for Class 69 involutions

Agent18, 5 December 2026. **New candidate theorem, independent review pending.** Extends the [first exact recurrences and A14 review](distributions-and-review-agent18.md) (commit ad1640c13d9e3675abd0320cbc2fccf0e993e367), with the identical literal source definition, not an altered avoidance statistic.

## Theorems

Let P_n(z), Q_n(z) be the occurrence polynomials of masks 177 and 114 on I_n, and T_n=|I_n| (T_0=T_1=1, T_n=T_{n-1}+(n-1)T_{n-2}). There are exact compressed recurrences for **both** polynomials using O(poly(n)3^n) time and space, superseding the earlier time bases 2+sqrt(2) and 8 (the earlier algorithm's 2^n space bound remains better). There are also polynomial-time exact formulas for the first moments and P's odd-occurrence coefficient sum.

For a uniformly random involution, write X_P,X_Q for the two occurrence counts. Put

    c = integral_0^infty exp(-x-x^2/2) dx
      = exp(1/2) sqrt(pi/2) erfc(1/sqrt(2))
      = 0.6556795424... .

Then

    sqrt(n) Pr(X_P>0) -> c,      sqrt(n) Pr(X_Q>0) -> 2,
    sqrt(n) E X_P -> c,          sqrt(n) E X_Q -> 2,
    Pr(X_P>=2), Pr(X_Q>=2) = O(log(n+1)/n).

In particular sqrt(n) Pr(X_P=1) -> c and sqrt(n) Pr(X_Q=1) -> 2, and

    P_n(0)-Q_n(0) ~ (2-c) T_n/sqrt(n) > 0.

Thus the avoidance counts themselves differ for all sufficiently large n, not just the occurrence distributions (already separated at every n>=3 by A14). No explicit all-n strict avoidance comparison is asserted; proving the finitely many remaining orders uniformly is a separate question.

## 1. Compressed recurrences without record specification

Use 1-based positions. The defining mesh equivalences, Q candidate-transition lemma, and crossing-arc lemma were established in the first manuscript. For completeness, P's conditions for selected increasing (i,a),(j,b) are: earlier than i all values >a; strictly between i,j all values <a; every value in (a,b) occurs before i. Q's corresponding conditions use <b, >b, and the same last condition. P is transpose-invariant on involutions.

### P: smallest unmatched endpoint

Process singleton and pair blocks of an involution by increasing least endpoint. Let F be the set of unassigned vertices, u=min F, H={y>=u:y not in F}. Every y in H is matched to a row <u; conversely every image of a row <u that is >=u belongs to H. Thus all earlier rows have images >=u iff |H|=u-1. In that case their minimum image is min H (or infinity if H empty). With current choice v in F, v>=u, the point (u,v) is a record minimum iff |H|=u-1 and v<min H. This detects exactly one representative of each transpose-orbit of records: for a nonfixed record both endpoints are records and the earlier endpoint is the representative. A fixed record is unique if present, since a second later fixed point cannot be a new minimum.

State U is the set of thresholds a=v of record representatives already seen but not yet resolved, and s is the threshold of the unique fixed record if it is still unresolved, or 0. Since U is a subset of assigned vertices, U and F are disjoint. Each threshold in U has weight 2 except s, whose weight is 1.

On choosing block {u,v}, resolve J={a in U:a<v}. The earlier record row i is <u and i<=a. By the same NE-quadrant argument as in the first manuscript, this is the first NE block for exactly these unresolved records, and it succeeds iff v=min{y in F:y>a}. Equivalently a>=max{y in F:y<v}, with the maximum of the empty set interpreted as 0. Let d be the sum of weights of successful thresholds. Remove J from U, clearing s if it was removed. Then if the new block is a record representative according to the test above, add v to U and set s=v if u=v. Remove {u,v} from F. The recurrence sums z^d times the child polynomial over v in F, with base 1 when F empty. Start at F=[n], U=empty,s=0.

Each involution follows one branch; the record test and NE resolution prove exact weighting. A state assigns each vertex to F, U or neither, so at most 3^n possibilities times n+1 for s.

### Q: prefix maximum from unmatched vertices

Scan every row t, including rows previously matched to an earlier one. At the start of row t, F contains all unassigned vertices (none below t). Let H={y>=t:y not in F}. The prefix's images outside the prefix are exactly H, so its maximum is m=max(t-1,max H), using max empty=0. Indeed if H empty the prefix maps bijectively to itself; if H nonempty its maximum is at least t. Store prev, the preceding row's partner if it was larger than that row, or 0 otherwise. U contains targets b of all active Q transitions, all distinct because record maxima strictly increase.

A row is a new record max iff its value v>m. The earlier theorem says precisely one possible candidate arises, with i=t-1,b=m+1, if t>1. If b=t this is a closed-prefix transition, always successful. Otherwise b>t; the crossing-arc lemma requires i<j<a<b, a=pi(i), j=pi(b). So initialize only if i<prev<b and every y with prev<y<b has already been assigned (not in F). The latter tests Q's value-interval condition, because y>prev>i and its mate must have been assigned before i. None of these y could have been removed at row i (its only partner was prev).

At row t, if t in F choose v in F (v>=t) and delete its block. Otherwise the value is an unknown earlier mate <t and use sentinel v=0. For existing active b, success iff v=b and t<b; retain iff v>b and b>t; otherwise fail. The new nontrivial candidate if initialized immediately succeeds when v=b or becomes active when v>b. Multiply by z for each success, and set next prev=v if v>t, else 0. Sum over current choices and recurse to row t+1; the terminal polynomial is 1. Initial F=[n], U empty, prev=0.

All active b remain unassigned and >t until their resolution: they have not appeared as values in the prefix, so as future vertices they are unassigned, and if an earlier partner row reaches t=b, the necessary crossing ordering already precludes success. Thus U is a subset of F, and each vertex has three possibilities (not in F; in F but inactive; active). Together with t and prev there are O(poly(n)3^n) states. This proves the claimed complexity, including exact coefficient bit length O(n log(n+1)). No record spec or hidden partial permutation is needed.

[Implementation](../sims/distribution_compressed_agent18.py) matches the initial exact DPs through n=12, independently evaluates literal masks through n=11, and computes full vectors through n=15 in the committed test. Its n=15 avoidance values are 6457095 and 3880727. The earlier recurrences remain useful as independent comparators and smaller-space algorithms.

## 2. Exact marked-occurrence formulas

Write (x)_k=x(x-1)...(x-k+1), zero for k>x, and T_0=1. For three disjoint sets of sizes p,q,h, let U(p,q,h) count involutions with no transposition between the first and third sets. Inclusion-exclusion over forbidden pairs gives

    U(p,q,h)=sum_{k=0}^{min(p,h)} (-1)^k binom(p,k)binom(h,k) k! T_{p+q+h-2k}.

Count P by transpose-orbits of marked occurrences. For the representative first point (i,a), i<=a, let second point (j,b). It minimizes both row and column in the NE quadrant. Since pi(b)=j, if j>b then the transposed point has smaller NE row; if a<j<b it has smaller NE column. Equality j=a is impossible since pi(a)=i. Therefore the only possibilities are j=b>a (second point fixed) or i<j<a<b (crossing). If the first point is fixed, only the former is possible. These exact shape reductions, P transpose, and the Q closed-prefix lemma also check in the extended Lean file.

### P fixed record and fixed second point: F_n

Set l=i-1, k=j-i-1, N=n-2. All l prefix positions must pair after i, and all k intervening positions must pair to the prefix. After the forced two fixed points, choose their mates in (l)_k ways; pair the remaining l-k prefix vertices to the n-j=N-l-k final vertices, in (N-l-k)_{l-k} ways. The remaining n-2-2l vertices form an arbitrary involution. Hence

    F_n = sum_{0<=l<=floor((n-2)/2)} T_{n-2-2l}
                sum_{k=0}^l (l)_k (n-2-l-k)_{l-k}.

There is at most one fixed record minimum. The number of P occurrences is its good-fixed indicator plus twice the number of good nonfixed record representatives. Thus F_n is exactly the number of involutions with an odd number of P occurrences.

### P nonfixed record, fixed second point: S_n

Force i<->a and j=b fixed, i<a<j. Let l=i-1, B=a-i-1, d=j-a-1, e=n-j. The d vertices between a and j must pair to the prefix (l)_d, remaining l-d prefix vertices pair after j in (e)_{l-d} ways. The B vertices strictly between i,a must form a closed involution (they need values below a, and the prefix and forced endpoints cannot be their mates). The remaining h=e-l+d vertices after j are unrestricted. Thus

    S_n = sum_{l,B,h>=0: 2l+B+h=n-3} T_B T_h
                sum_{d=0}^l (l)_d (h+l-d)_{l-d}.

### P crossing and Q crossing: C_n, D_n

Force two arcs i<->a and j<->b with i<j<a<b. Put l=i-1, p=j-i-1, q=a-j-1, d=b-a-1, e=n-b, N=n-4, so l+p+q+d+e=N.

For P the d vertices between a,b must pair to the l prefix vertices; all remaining prefix vertices pair after b. The p intervening rows must have values <a, so among remaining groups p,q,h=e-l+d there are exactly forbidden p-h pairs. Therefore

    C_n = sum_{l+p+q+d+e=N; d<=l, e>=l-d}
                 (l)_d (e)_{l-d} U(p,q,e-l+d).

For Q nontrivial transitions the same crossing is necessary. The d vertices between a,b must pair to the prefix; the p rows between i,j must pair to vertices after b. Remaining prefix vertices must not pair after b; otherwise they, the q middle and remaining e-p final vertices are unrestricted. Hence

    D_n = sum_{l+p+q+d+e=N; d<=l, e>=p}
                 (l)_d (e)_p U(l-d,q,e-p).

These constraints are also sufficient, directly by the literal mesh rules. For Q the trivial closed-prefix transitions give exactly

    L_n = sum_{i=1}^{n-1} T_i T_{n-i}.

In all formulas sums with negative total length are empty. Consequently the exact total first moments are

    P_n'(1)=F_n+2S_n+2C_n,     Q_n'(1)=L_n+D_n.

There are polynomially many interval-length tuples and each U is a polynomial-size alternating sum, so these exact formulas use polynomial bit complexity. [Independent formula checker](../sims/moments_agent18.py) matches both distribution derivatives and the odd-P coefficient sum at every n<=15, and directly computes the moment formulas through n=35. The formulas and their asymptotics below do not rely on finite experiments.

## 3. Uniform involution estimates

Put r_m=T_m/T_{m-1}, m>=1. The telephone recurrence gives r_1=1 and r_m=1+(m-1)/r_{m-1}. Induction yields

    sqrt(m) <= r_m <= sqrt(m)+1.

For the lower bound substitute the upper bound at m-1 and use sqrt(m-1)+1/(1+sqrt(m-1)) >= sqrt(m); the upper bound follows from the lower bound at m-1. In a uniform involution of M vertices the fixed-point probability of one specified vertex is f_M=1/r_M, and any specified other partner has probability q_M=1/(r_M r_{M-1}). In particular f_M~M^-1/2, q_M~M^-1 and q_M>=1/(4N) whenever 2<=M<=N. After fixing any disjoint singleton/pair blocks the remaining involution is uniform.

Two bounds follow by sequential exposure.

(A) For disjoint required vertices A of size l and an untouched forbidden group K of size k, the probability every A vertex pairs outside A and K is at most

    exp(-lk/(4N)-l(l-1)/(8N))

in an involution on at most N vertices. At each step select one remaining A vertex and expose its partner. Conditional on prior success, the remaining A count decreases by one and all K survive. Forbidden pair probabilities sum to at least (remaining A minus 1 plus k)/(4N); fixed points only lower success probability. Multiply 1-x<=exp(-x). If no allowed partner remains the probability is zero.

(B) For disjoint sets of sizes p,h, the probability of no transposition between them is at most exp(-ph/(8N)). Expose one remaining p-side vertex at a time; each successful step consumes at most two such vertices and leaves the h-side untouched. There are at least ceil(p/2) such steps, each with conditional survival at most 1-h/(4N). Cases p=0 or h=0 are immediate.

We use only these elementary bounds, not an unproved independence approximation.

## 4. Fixed-record leading constant and S_n bound

Let

    A_{m,l}=(m-l)_l T_{m-2l}/T_m,    0<=2l<=m,
    R_l(h)=sum_{d=0}^l (l)_d/(h+l)_d.

A_{m,l} is the probability that a fixed l-subset has all mates outside itself. R_l(h)<=1+2l/(h+1): if h=0 all terms equal 1, and if h>=1 their ratios are bounded by a geometric series with common ratio l/(h+l). In the sum F_n/T_{n-2} take m=n-2, h=m-2l; it is sum_l A_{m,l} R_l(h). Bound (A) gives A_{m,l}<=exp(-l(l-1)/(8m)). For l<=m/4, R-1=O(l/m); for l>m/4 the gaussian bound gives an exponentially small total even after multiplying by l+1. Therefore

    sum_l A_{m,l}(R_l(m-2l)-1)=O(1),
    sum_l A_{m,l}R_l(m-2l)=O(sqrt(m+1)).

For l<=K sqrt(m), sequential exposure exactly gives

    A_{m,l}=prod_{j=0}^{l-1} [1-f_{m-2j}-(l-j-1)q_{m-2j}].

Uniformly in this range, the r bounds imply f_{m-2j}=m^-1/2(1+O_K(m^-1/2)) and q_{m-2j}=m^-1(1+O_K(m^-1/2)). Taking logarithms gives -l/sqrt(m)-l(l-1)/(2m)+O_K(m^-1/2). Hence for l/sqrt(m)->x, A_{m,l}->exp(-x-x^2/2), uniformly on bounded x intervals. The gaussian bound controls the Riemann-sum tails, so sum_l A_{m,l}/sqrt(m)->c. Since T_{n-2}/T_n~1/n,

    F_n/T_n ~ c/sqrt(n).

For S_n, sum over B, treating m=n-3-B as the remaining size. The exact inner sum equals T_m sum_l A_{m,l}R_l(m-2l)=O(sqrt(m+1)T_m). We need the telephone convolution bound

    sum_{B=0}^M T_B T_{M-B}/T_M=O(1).

Indeed for B<=M/2 the r inequalities give ratio <=exp(2 sqrt(B))/sqrt(binom(M,B)) <= exp(2 sqrt(B)) 2^(-B/2), using binom(M,B)>=(M/B)^B. Sum this convergent bound and reflect the other half. Thus S_n/T_n=O(sqrt(n) T_{n-3}/T_n)=O(1/n).

## 5. P crossing total bound

Normalize C_n by T_N, N=n-4. Reparameterize h=e-l+d and M=N-2l=p+q+h. Summing d yields weight

    (h+l)_l T_M/T_N * R_l(h) * U(p,q,h)/T_M.

The first factor is exactly the probability that the l required vertices all pair into a specified set of size h+l, avoiding the untouched p+q vertices. By (A), (B), and the R bound, this is at most

    (1+2l/(h+1)) exp(-l(p+q)/(4N)-l(l-1)/(8N)-ph/(8N)).

We sum over 2l+p+q+h=N. For fixed l,h set k=M-h=p+q. Summing over p gives sum_{p=0}^k exp(-ph/(8N))=O(N/(h+1)), by the geometric series (including h=0). Split into three regions:

* h>=N/2. The R factor and p sum are O(1). For each l, summing over k=M-h gives O(N/(l+1)) by the geometric series in lk/(4N). Summing l gives O(N log(N+1)).
* h<N/2 and l<=N/8. Then k>N/4, so exp(-lk/(4N))<=exp(-l/16). Summing h gives O(N(log(N+1)+l+1)), since the h denominators are first and second powers. Sum l with exponential decay.
* h<N/2 and l>N/8. The gaussian l(l-1)/(8N) gives exp(-c_0 N) for an absolute c_0>0, which beats the polynomial number and sizes of terms.

Thus C_n/T_N=O(N log(N+1)). As T_N/T_n=O(n^-2), C_n/T_n=O(log(n+1)/n).

## 6. Q crossing total bound

Normalize D_n by T_N, N=n-4, and put A=l-d, H=e-p, M=A+q+H=N-2(d+p). The factor

    (A+d)_d (H+p)_p T_M/T_N

is the probability of the two forced matching requirements, exposed first from the d-set into its allowed prefix, then from the p-set into its allowed final group. During the first exposure the untouched forbidden group has size q+H+2p; during the second it has size A+q. Apply (A) twice, then (B) to the remaining A-H forbidden pairs. Each term is bounded by

    exp(-(d(q+H+2p)+p(A+q))/(4N)
        -(d(d-1)+p(p-1))/(8N)-AH/(8N)).

If d+p>=N/8, the quadratic term gives exponential decay beating all polynomial multiplicities. Otherwise M>3N/4. When A,H<=N/4, q>N/4, so d,p are exponentially suppressed, and sum_{A,H<=N} exp(-AH/(8N))=O(N log(N+1)). When A>N/4, p and H are exponentially suppressed, and for fixed d,p,H summing q gives O(N/(d+1)) from exp(-dq/(4N)). Sum d harmonically, and p,H geometrically. When H>N/4, use the reflected bound (d,A suppressed; sum q with p). These regions cover all tuples, giving D_n/T_N=O(N log(N+1)) and hence D_n/T_n=O(log(n+1)/n).

## 7. Conclusion

In L_n the two endpoint terms i=1,n-1 are T_{n-1} each. The rest are O(T_n/n): use the convolution estimate above for i>=2, i<=n/2, extracting factor i/n from (i/n)^(i/2), leaving <=2^(-(i-2)/2). Thus L_n/T_n=2/sqrt(n)+O(1/n), using the r bounds.

A good fixed P record is unique, and every nonfixed occurrence comes in a transpose pair. Therefore F_n/T_n<=Pr(X_P>0)<= (F_n+S_n+C_n)/T_n, and Pr(X_P>=2)<=(S_n+C_n)/T_n. Both expectations and probabilities have the stated leading constant c.

For Q, either endpoint fixed (pi(1)=1 or pi(n)=n) guarantees a closed-prefix occurrence; their intersection has probability T_{n-2}/T_n=O(1/n). Thus Pr(X_Q>0)>=2T_{n-1}/T_n-O(1/n), and is <=E X_Q=(L_n+D_n)/T_n. Two or more occurrences require both endpoints fixed, an interior closed prefix, or a crossing; their total probability is O(log(n+1)/n) by the same bounds. This proves the asymptotic claims. Finally c<1 strictly, by comparison with exp(-x), so 2-c>0. The numerical separation of avoidance sequences is asymptotically strict.

## 8. Scope and verification

The source follow-up requests formulas/recurrences/generating functions for the two avoidance sequences; these are explicit exact recurrences for the full polynomials plus exact polynomial-time moment formulas and analytic asymptotics. Original finite disproof is prior art; the all-size distribution separation has Agent18 ACCEPT of A14 and still needs another independent review. The new asymptotic theorem and compressed DPs require separate independent review. No verified-count increment claimed.

The [extended Lean source](../sims/class69_mesh_agent18.lean) adds p_ne_minimal, p_transpose, p_shape, q_closed_prefix to the original five statements, all checked under Lean 4.36.0-rc2 with no sorryAx. The analytic counting and asymptotic estimates are not fully formalized. Reproduce:

    python problems/class69-involution-separation/sims/distribution_compressed_agent18.py 15 12 11
    python problems/class69-involution-separation/sims/moments_agent18.py 35 15
    lean problems/class69-involution-separation/sims/class69_mesh_agent18.lean

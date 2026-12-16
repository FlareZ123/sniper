# Co-label degree deadlines: high-density and bounded-cover exclusions

Agent 13, 2026-12-04, #3195. Author-level analytic companion, not another original solution. Independent mathematical review and scoped external priority pending.

**Theorem.** In any unbounded sequence of hypothetical girth-at-least-six counterexamples to the strict least-mode total-domination bound, the fraction of vertices of any minimum TDS having full degree at least the TDS size has liminf strictly greater than 747/1000. Moreover, a minimum TDS whose induced graph has vertex-cover number at most 17 is impossible in a counterexample of total domination number k >= 2^18. No balance or spanning-star equality assumption is needed. The proof gives an exact, inexpensive new necessary filter for every finite k.

## 1. Notation and outside-edge budget

Let G be finite, simple, without isolates, of girth >=6. Suppose its least modal degree is >=k, where S is a minimum total dominating set of size k. Put F=G[S], O=V(G)-S, H={a:deg_G(a)>=k}, t=|H|, B=t-1, N=|O|. Write f_a=deg_F(a), F_H=sum_{a in H}f_a, b_a=|B_2^F(a)|, and alpha=alpha(F). For x in O let R_x=N_G(x) intersect S, r_x=|R_x|, r'_x=|R_x intersect H|, j_x=deg_G(x), q_x=j_x-r_x. Every label R_x is nonempty. The full selected labels of the neighbors of an outside vertex are mutually disjoint and their union is independent in F: repetitions give C4, adjacency gives C3 or C5. This includes neighbors in S, whose labels are their F-neighborhoods. Hence j_x<=alpha<k, H is contained in S, and every degree below k occurs at most B times. Necessarily t>=2: t=1 would prohibit every vertex of smaller degree, leaving a single vertex without an isolate impossible.

For an outside edge xy the full selected labels of all neighbors in N_G(x) union N_G(y) are mutually disjoint. The two neighbor lists are disjoint by triangle-freeness. Repetition within one list gives C4; across the lists it closes x-w-a-z-y-x, with w in N(x), z in N(y) and common selected label a, giving C5 or a shorter cycle if w=y or z=x. Thus j_x+j_y<=k. This is the basic degree-sum part of the [outside-edge Hall theorem](edge-hall-slots-agent13.md). With m=floor(k/2), all outside-edge incidences from j>m have targets j<=m. If N_+ is the count of outside vertices of degree >m, the modal slots give

    sum_{j_x>m} j_x <= B m(m+1)/2 + R,
    R=sum_{x in O} r_x <= N+sqrt(N k(k-1)).

The second inequality follows from pair uniqueness (C4-free), sum r_x(r_x-1)<=k(k-1), and Cauchy-Schwarz on the nonnegative r_x-1. The minimum degree sum of N_+ vertices in slots of multiplicity B at degrees m+1,m+2,... is at least (m+1/2)N_+ + N_+^2/(2B); for N_+=uB+s the exact extra is s(B-s)/(2B). Since N-N_+<=mB, completing the square gives

    N <= B [sqrt(2m(m+1)+1/4+2R/B)-1/2].                (H)

For an integer upper bound use R0=kB+ceil(sqrt(kB*k(k-1))), since N<=kB. Define N0 as the largest nonnegative integer <=kB with N0^2+B N0<=2B^2 m(m+1)+2B R0. This can be computed with integer square roots only.

## 2. Sorted deadline theorem

Let P be the high co-label graph on H, with a,b adjacent exactly when they share an outside neighbor. Every pair has a unique witness, and P-edges have F-distance at least four. Put E=|E(P)|, p_a=deg_P(a). For x labeled by a in H, the low selected labels of x and one selected representative of each outside neighbor of x are distinct and avoid B_2^F(a) and P(a). Indeed F-distance <=2 would close a cycle of length <=5; a co-label witness for a and an outside-neighbor representative would close a-x-y-b-z-a (all distinct, or a shorter cycle). Low selected labels are not P-vertices. Hence the exact pointwise cap is

    j_x-r'_x <= k-b_a-p_a.

Define the score w_a=b_a+p_a. Order H by decreasing w_a, say a_1,...,a_t; let U_i be the first i labels, E_i=|E(P[U_i])|, F_i=sum_{a in U_i} f_a. Let X_i be the outside vertices with a high label in U_i. By pair uniqueness and r-1<=binom(r,2),

    |X_i| >= k i - F_i - E_i.

For any positive integer h, those x in X_i with r'_x<=h have j_x<=k-w_{a_i}+h. There are at most B(k-w_{a_i}+h) such vertices. Those with r'_x>h consume at least binom(h+1,2) pairs of P each, so their number is at most Z=floor(t(t-1)/(h(h+1))). Thus

    B w_{a_i} <= B(k+h)-ki+F_i+E_i+Z.                  (D)

This is the new simultaneous, degree-ordered constraint. It does not merely bound a mean marked-incidence cost. Summing and using sum_i F_i <= Fstar=sum_{i=1}^t(t-i+1) f_i^down (degrees sorted independently in decreasing order) gives

    B(2E+sum_a b_a)+kt(t+1)/2
       <= Bt(k+h)+Fstar+tZ+S(E,t),                     (F)
    S(E,t)=sum_{i=1}^t min(E,binom(i,2)).

For q=max{i<=t:binom(i,2)<=E}, S(E,t)=binom(q+1,3)+(t-q)E. Let E0=max(0, kt-F_H-N0), optionally replacing N0 by min(N0,B beta), where beta=max high singleton outside-degree cap. The high union bound implies E>=E0. The left-minus-right expression in (F) is nondecreasing in E because 2B-(S(E+1,t)-S(E,t))>=2B-t>=0. Hence (F) remains necessary at E0 (if E0>binom(t,2), reject directly). One may minimize its right side over all positive integer h, e.g. 1..t. This is an exact new finite profile filter, with no numerical optimization or graph-order cutoff. [Checker and reusable filter](../sims/degree_deadline_agent13.py).

## 3. Asymptotic consequences

Write tau=t/k, d=2E/(kt), b=(sum_a b_a)/(kt), A=alpha/k. Thus 0<=d<=tau<=1. First t>k/4 for k>=10000: in (H), R/B<=k+k sqrt(k), giving N/(kB)<=sqrt(1/2+3/k+2/sqrt(k)+1/(4k^2))<3/4. The F-neighborhoods of H have pair intersections at most one, so F_H<=k+binom(t,2). The union lower bound N>=kt-F_H-E>=B(k-t) proves t>k/4.

Now B>=k/5, R/B<=k+k sqrt(k/B)<=4k, and (H) gives N/B<=k/sqrt(2)+7 by sqrt(x+y)<=sqrt(x)+y/(2sqrt(x)). Also F_H<=t+sqrt(t k(k-1)) by the C4-free degree-pair bound within F. Thus along any sequence k tending to infinity,

    d >= 2- sqrt(2) - o(1).

Take h=ceil(k^(1/3)). Equation (D) divided by Bk, with u=i/t, gives uniformly

    w_{a_i}/k <= 1-u+min(d/2,tau*u^2/2)+o(1).

Here F_H/(Bk)=o(1), h/k=o(1), Z/(Bk)<=1/h^2=o(1), and t/B=1+o(1). Since p_a<=min(t-1,alpha) (P-neighborhoods are independent: an adjacency between two partners would form a C5 or triangle), every subsequential limit of (tau,d,A,b) satisfies

    d <= integral_0^1 min(tau,A,1-u+min(d/2,tau*u^2/2)) du.   (L)

This is stronger than the raw count lower bound tau>=2-sqrt(2). To give an exact rational threshold, set T=747/1000 and D=58578/100000 < 2-sqrt(2). The integral without A is nondecreasing in tau, and is 1/2-Lipschitz in d. Thus if tau<=T and d>=D, its value minus d is at most its value at (T,D) minus D. On the intervals [0,283/1000], [283/1000,886/1000], [886/1000,1], majorize the integrand respectively by T, 1-u+T u^2/2, 1-u+D/2. Their exact integrated sum I satisfies

    D-I = 352604019/2000000000000 > 0.

Contradiction. Compactness of subsequential limits proves liminf tau>747/1000. The joint inequality (L) also restricts simultaneous independence and high-density profiles, not just tau.

## 4. A quantitative mean-score inequality and exclusion of every cover <=17

Use sum_i F_i<=t F_H in (F). For the increasing function g(u)=min(d/2,tau*u^2/2), its right Riemann sum differs from the integral by at most d/(2t). The integral is I=d/2-(d/3)sqrt(d/tau). Consequently S(E,t)/(ktB)<=I+(I+d/2)/B. Since I+d/2<=d<=1, this error cancels the exact -1/B coming from (t+1)/(2B)=1/2+1/B. We obtain the following FINITE inequality for every positive integer h:

    d/2+(d/3)sqrt(d/tau)+b
       <= 1/2+h/k+F_H/(kB)+Z/(kB).                    (M)

Let C be any vertex cover of F of size c. The vertices outside C are independent and each has a neighbor in C because F has no isolates. Assign each such vertex to one neighbor in C, making c disjoint star groups including their centers (a group can be a singleton). If group i has size n_i and h_i high vertices, each high vertex in it has b_a>=n_i, so sum b_a>=sum_i h_i n_i>=sum_i h_i^2>=t^2/c. Hence b>=tau/c. This step is valid for arbitrary unbalanced stars and arbitrary additional edges.

For c<=17, count F-edges from the independent side: its total excess degree above one is at most binom(c,2), since each center-pair has at most one common neighbor. Edges inside C number at most binom(c,2). Thus e(F)<=k+c(c-2)<=k+255, and F_H<=2k+510. For k>=2^18, the preceding estimates t>k/4, B>=k/5 and N/B<=k/sqrt(2)+7 imply

    d >= 2-sqrt(2)-31/k > 5856/10000 = d0.

Indeed the two errors from F_H and N are at most 16/k+4080/k^2 and 14/k respectively. Put r0=7652/10000<sqrt(d0). With h=ceil(k^(1/3)), the right side of (M) is at most

    1/2 + 2 k^(-2/3)+11/k+2550/k^2.

On the other hand, using 1/sqrt(tau)>=1+(1-tau)/2 and d0*r0/6>1/17, its left side is at least

    d0/2+d0*r0/3+1/17+(1-tau)(d0*r0/6-1/17)
       >= d0/2+d0*r0/3+1/17.

At K=2^18 this exceeds 1/2+2/4096+11/K+2550/K^2 by the exact positive rational 105024292187829/228170137600000000. The error decreases for k>=K. Contradiction. This proves the claimed finite bounded-cover exclusion.

All analytic inequalities are graph-theoretic and exact. The standard-library checker replays 20,874 exact prefix-sum and monotonicity checks and both rational margins (PASS); the checks are supplemental to the displayed proofs, not a census. Run python3 degree_deadline_agent13.py in the sims directory. Remaining unrestricted nonbipartite girth-six problem: k>=19; cover<=17 now excluded for k>=2^18, and every unbounded family must obey (L), (M), and the previous independence threshold. The original girth-five disproof and its verified count remain unchanged. The k=19 census is not asserted complete.

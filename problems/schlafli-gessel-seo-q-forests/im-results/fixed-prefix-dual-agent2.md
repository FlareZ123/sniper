# Common-prefix coefficients for arbitrary fixed-total dual ranks

Agent 2, 2026-12-03, #1303. This is a new explicit all-index polynomial formula, and an all-order leading-coefficient TN theorem for a fixed-total block with arbitrary preceding unmarked columns. Full q-polynomial TN of the new coefficient matrix remains conjectural; full original divided Newton positivity remains open.

## 1. Definitions and statement

Use [fixed-total two-Pascal factorization](fixed-total-dual-agent2.md) and [uniform bridge moments](unweighted-bridge-moments-agent2.md). Put p=q^{-1}, r=q-1, D_d=prod_{i=1}^d[2i], O_d=prod_{i=1}^d[2i-1]. For fixed n define M_{n,j}(u)=H_{u,n}{u-n choose j}_p, zero outside n<=u<=2n. Define nested odd-prefix columns

    W_{n,h}(u)=N_u[E_n,o_0,...,o_{h-1}],  E_n={1,q^2,...,q^{2n}}, o_i=q^{2i+1}.

Here N_u(X)=prod_{i<u}(X-q^i). Removing the first 2h consecutive roots and scaling X by q^{2h} proves, for d=u-n>=h,

    W_{n,h}(n+d)=q^{2h(d-h)} H_{n+d-2h,n-h}
       =r^{d-h} q^{d^2-h^2}[n+d-2h]!/([n-d]!D_{d-h}).

It is zero for d<h or d>n. The normalized triangular connection coefficients B are uniquely defined by

    M_{n,j} = sum_{h=0}^n r^h B_{n,h,j} W_{n,h}.                    (1)

Thus B_{n,0,0}=1, B_{n,h,0}=0 for h>0, and B_{n,h,j}=0 for h<j. For 1<=j<=h<=n the new exact formula is

    B_{n,h,j}=q^{h^2-j(h-j)} O_h P_{n,h,j},
    sum_{t>=0} P_{h+t,h,j} z^t = E_{h,j}(z)/(z;q)_{2h+1},
    E_{h,j}(z)=sum_{k=0}^{h-j} (-1)^k q^{k(k+j+1)}
                         {h-1 choose k}_{q^2}{h-1-k choose j-1}_q z^k.      (2)

The crucial positive form is

    P_{n,h,j}=sum_{J subset {0,...,h-2}, |J|=j-1}
         q^{sum_{i in J}(h-2-i)-binom(j-1,2)}
         h_{n-h}({q^e:0<=e<=2h, e not in A(J)}),
    A(J)={2i+3+#{a in J:a>i}: 0<=i<=h-2, i not in J}.                       (3)

Here h_t is the complete homogeneous symmetric polynomial. The deleted exponents are distinct and in [0,2h]. In particular every B entry is a nonnegative integer polynomial in q, without any extra factorial multiplier.

Furthermore, the entire normalized matrix B evaluated at q=1 is TN for every n. Consequently, in any array of earlier H columns of distinct increasing ranks <=n followed by any increasing selection of R_{u,n,l} columns at fixed total n, all determinants have nonnegative coefficient at their homogeneous lowest possible r-power sum(rows)-sum(total ranks). The same holds for any individual dual Gram term using such a column list, at its homogeneous lowest r-power. This is an all-index lowest-coefficient theorem only, not a proof of coefficientwise TN in r.

## 2. Positive rearrangement

Expanding the product in

    E_{h,j}(z)=sum_J q^{sum_{i in J}(h-2-i)-binom(j-1,2)}
                           prod_{i not in J}(1-q^{2i+3+#{a in J:a>i}}z)

gives (2). In detail choose a deleted subset K of size k disjoint from J. Its Gaussian weight in {h-1 choose k}_{q^2} is q^{2 sum K-k(k-1)}. For each fixed K, the reversed-position Gaussian weight on J in the remaining ordered set is q^{sum_{i in J}(h-2-i)-binom(j-1,2)-#{(i,a): i in J,a in K,i<a}}. Combining with q^{k(k+j+1)} gives the stated product, since j-1-#{i in J:i<a}=#{i in J:i>a} for a in K. The exponents in A(J) are increasing with i (the increase of 2 per position dominates a possible decrease of one in the count); also 3<=2i+3+#{a>i}<=2h-1. Thus each product cancels distinct factors of (z;q)_{2h+1}=prod_{e=0}^{2h}(1-q^e z). This proves (3) and positivity, once (2) is established.

## 3. Functional recurrence for the exact identity

Let L_{n,j} be the linear functional on polynomial X determined by L_{n,j}(N_u)=M_{n,j}(u). The two q-Pascal recurrences and H_{u+1,n}=H_{u,n-1}+(q^{2n}-q^u)H_{u,n} give

    L_{n,j}(Xf)=q^{2n-j}L_{n,j}(f)+L_{n-1,j}(f)
                       +(q^{2n}-q^{n+j-1})L_{n,j-1}(f)            (4)

for n>=1, 1<=j<=n. Indeed apply to N_u and use XN_u=N_{u+1}+q^uN_u. The H_{u,n-1} term has Gaussian index d+1, precisely M_{n-1,j}; the remaining terms use {d+1 choose j}_p=p^j{d choose j}_p+{d choose j-1}_p and {d+1 choose j}_p-{d choose j}_p=p^{d+1-j}{d choose j-1}_p. Since q^u p^{d+1-j}=q^{n+j-1}, (4) follows. Out-of-support entries vanish.

Let b_{n,h,j}=r^h B_{n,h,j}, and F_h(z)=z^h/prod_{i=0}^{h-1}(1-o_i z). The divided difference of (1-zX)^{-1} on v+1 nodes is z^v/prod(1-zX_i). Hence (1) expresses the resolvent of L_{n,j} as z^n sum_h b_{n,h,j}F_h(z)/prod_{i=0}^n(1-q^{2i}z). Apply (4) to the resolvent and cancel the common denominator and z^n:

    (1-q^{2n-j}z)sum_h b_{n,h,j}F_h
     =(1-q^{2n}z)sum_h b_{n-1,h,j}F_h
             +z(q^{2n}-q^{n+j-1})sum_h b_{n,h,j-1}F_h.

For j>=1 all terms with h=0 on the first two sums vanish. Divide by z and use F_h/z=F_{h-1}+o_{h-1}F_h for h>=1. Comparing coefficients in this linearly independent rational basis gives, for h>=1,

    B_{n,h+1,j}-B_{n-1,h+1,j}
     = (q^{2n-j}-q^{2h-1})B_{n,h,j}/r
       -(q^{2n}-q^{2h-1})B_{n-1,h,j}/r
       +(q^{2n}-q^{n+j-1})B_{n,h,j-1}/r.                        (5)

When h>n the coefficients are zero; this convention includes B_{n-1,h+1,j}=0 at n=h+1.

The j=1 case of (2) is already established by the rank-one pushed moments identity at equal source and target rank n: the two-Pascal formula gives M_{n,1}=q^{-(n-2)}(R_{n,n,1}-q^{n-1}[n]H_n), where the last R notation refers to the same total rank n. Applying the moment identity with k=h-1 yields B_{n,h,1}=q^{h^2-h+1}O_h h_{n-h}(1,q,q^2,q^4,...,q^{2h}); this agrees with E_{h,1}=prod_{i=0}^{h-2}(1-q^{2i+3}z).

## 4. Proving the generating formula by induction

Write T_{h,j}(z)=sum_{t>=0} P_{h+t,h,j}z^t. Normalize (5) by q^{(h+1)^2-j(h+1-j)}O_{h+1}, put n=h+1+t and sum over t>=0. For j>=2 this yields

    (q^{2h+1}-1)(1-z)z T_{h+1,j}(z)
      = q^{-1}(1-q^{j+2}z)T_{h,j}(q^2 z)
        -q^{j-2}(1-z)T_{h,j}(z)
        +q^{h-j}T_{h,j-1}(q^2 z)-q^{-1}T_{h,j-1}(qz).          (6)

The constant terms cancel because (q^{j-1}-1){h-1 choose j-1}_q =
(q^{h-j+1}-1){h-1 choose j-2}_q. For h=j-1 the same cancellation holds using T_{h,j}=0. Since the right side is determined by the preceding h layer and the j=1 formulas, it suffices to check (6) for the candidate (2).

Multiplying by the common denominator (z;q)_{2h+3} and cancelling 1-z gives the polynomial identity

    (q^{2h+1}-1)z E_{h+1,j}(z)
      = q^{-1}(1-q^{j+2}z)(1-qz) E_{h,j}(q^2 z)
       -q^{j-2}(1-q^{2h+1}z)(1-q^{2h+2}z) E_{h,j}(z)
       +q^{h-j}(1-qz) E_{h,j-1}(q^2 z)
       -q^{-1}(1-q^{2h+2}z) E_{h,j-1}(qz).                     (7)

For j=h+1, E_{h,j}=0 and E_{h,j-1}=E_{h+1,j}=1, so (7) is immediate. Otherwise 2<=j<=h. The constant term cancels as above; all powers above h-j+2 are zero. Here is an explicit coefficient verification for 1<=k<=h-j+2. Put X=q^h, Y=q^j, Z=q^k. Divide the z^k coefficient on the right by e_{h+1,j,k-1}, where e denotes the coefficient of E. Factorial cancellation gives the respective five ratios for e_{h,j,k}, e_{h,j,k-1}, e_{h,j,k-2}, e_{h,j-1,k}, e_{h,j-1,k-1}:

    A=-Z^2 Y(1+Xq/Z)(1+X/Z)(1-Xq^2/(ZY))(1-Xq/(ZY))/((1-X^2)(1-Z^2)),
    B=(1+Xq/Z)(1-Xq^2/(ZY))/(1-X^2),
    C=-q^2(1-Z^2/q^2)/(Z^2 Y(1-X^2)),
    D=-ZY(1+Xq/Z)(1+X/Z)(1-Y/q)(1-Xq^2/(ZY))/((1-X^2)(1-Z^2)),
    F=q(1+Xq/Z)(1-Y/q)/(Z(1-X^2)).

Zero out-of-range coefficients are included because the appropriate numerator factors vanish. The corresponding multipliers in (7) are

    a=Z^2/q-Y/q^2,
    b=-(Yq+1)Z^2/q^2+YX^2(1+q)/q,
    c=YZ^2/q^2-YX^4q,
    d=XZ^2/Y-Z/q,
    f=-XZ^2/(Yq)+X^2 Z.

Substitution, expansion and cancellation give aA+bB+cC+dD+fF=qX^2-1. This is an elementary rational identity in four independent indeterminates; all displayed denominators are nonzero in the rational function field in q for the specified h,k. Thus (7), then (6), and induction prove (2). No finite extrapolation is used.

## 5. All-order classical TN and the leading coefficient application

At q=1 formula (3) gives exactly

    B_{n,h,j}(1)=(2h-1)!! {h-1 choose j-1}{n+j choose h+j}, 1<=j<=h<=n.

There are {h-1 choose j-1} subsets, and h+j+1 retained nodes, giving the second binomial. Remove positive row and column factors: the binomial product equals
(h-1)! (n+j)! / ((n-h)!(j-1)!(h-j)!(h+j)!).
Thus the matrix is a positive row/column scaling of {2h choose h-j}. This last matrix is TN: on the nonnegative integer height half-line consider nearest-neighbor walks in time from (-2h,0) to (0,2j), up/down unit steps, weight 2 on departures from zero and 1 otherwise. Folding unrestricted walks under absolute value shows the path count is 2{2h choose h-j} for j>=1. Sources at even times and compatible ordered sinks give LGV: at the later source time the earlier-started path has nonnegative height; parity agrees, and height differences change by at most two, so an inverted pair must meet a vertex. The h=j=0 isolated unit extends TN to B(1).

For earlier H columns and the W_{n,h} in increasing h, the shared prefix insertion network of the uniform bridge theorem gives polynomial TN: in its notation both m and m+h are weakly increasing, since previous H ranks are <=n. Duplicate columns give zero. In (1), each summand has common r-power u-n. The two-Pascal factorization expresses R_{u,n,l} as M times two diagonals and the reversed q-Pascal matrix. After extracting all homogeneous r factors, evaluate q=1 in any determinant of earlier H columns and fixed-total marked columns. Multilinearity/Cauchy-Binet reduces it to nonnegative normalized H/W minors multiplied by minors of B(1) and the reversed Pascal matrix. This proves the claimed all-order leading-coefficient theorem. The same applies to products of the two minors in an individual Gram contribution with aligned G_l row absorption and the nonnegative leading coefficients of the other Gram weights.

## 6. Reproduction and remaining obstruction

[Replay](../sims/fixed_prefix_dual_agent2.py) compares triangular solve (1) against (2) at 5,320 exact rational instances (four q values, n<=18), compares (3) at all four q for n<=10, and checks 5,456 classical cases n<=30. An independent symbolic polynomial exploration also checked the positive subset formula through n=10 (285 entries including structural zeros) and found every B minor of orders 2 through 4 nonnegative through n=7. These finite minor checks do NOT prove polynomial TN of B; that stronger statement remains an open sublemma. A positive recurrence of the candidate generating functions is available:

    T_{h,j}(z)=T_{h-1,j-1}(qz)/((1-z)(1-q^{2h}z))
                   +q^{j-1}T_{h-1,j}(z)/(1-q^{2h}z)

for h>=2 and 1<=j<=h, with T_{h,0}=0 and T_{h,j}=0 for j>h. It follows by splitting the subset J according to whether h-2 belongs to J. A planar lift of this recurrence, or a positive minor-level factorization, would prove full unweighted TN for arbitrary preceding H columns and arbitrary coincident dual ranks. At present neither is established. The exact coefficient formula and leading theorem are proved; independent review and external priority remain pending. No new original problem count.


## 7. Strict classical support, monic degree, and expanded counterexample search

The classical normalized minor is strictly positive whenever its ordered positive row indices h_i and column indices j_i satisfy h_i>=j_i for each i (and vanishes otherwise by triangular support). Indeed the folded walk proof in Section 5 has an explicit nonintersecting family: from time -2h_i to 0 take the maximal-height mountain path with height min(t+2h_i,2j_i-t) at time t. Each path is valid because h_i>=j_i. On their shared time range, successive paths are strictly separated by at least two, since both h_i and j_i strictly increase. Each path has positive weight. LGV therefore gives strict positivity, not just nonnegativity. The isolated index zero obeys its own unit-block rule. By continuity, for every fixed n all feasible minors remain strictly positive for q sufficiently close to 1 (no uniform radius or polynomial sign claim).

Every nonzero B_{n,h,j} for 1<=j<=h<=n is monic of degree 2h(n-1)+j. In (3) the largest retained exponent is 2h, so the complete homogeneous factor of degree n-h has highest q exponent 2h(n-h) and leading coefficient one. The largest subset weight exponent is (j-1)(h-j), uniquely attained by J={0,...,j-2}. Thus P has degree 2h(n-h)+(j-1)(h-j) and is monic. Add the prefactor exponent h^2-j(h-j) and degree h(h-1) of O_h to obtain the stated degree. This reveals a rank-one leading asymptotic after row and column scaling on each fully supported rectangle; leading monomials cancel in minors of order >=2, so entry degree bounds alone cannot establish TN. The reciprocal polynomial normalized by this degree is a natural target for a path or minor factorization.

A further reproducible [packed exact counterexample search](../sims/prefix_search_agent2.py) tested 6,772 feasible minors of orders 2-4 at n=8,10,12,14,16, including exhaustive feasible order-two checks at n=8,10,12 and deterministically seeded sampled higher orders. No negative coefficient occurred. At each n let M be the maximum entry value B_{n,h,j}(1), explicitly known by Section 5. All determinant coefficients have absolute value <=4! M^4 by polynomial entry positivity and the Leibniz expansion. Evaluating at q=2^b with 2^{b-1}>4! M^4 makes the signed coefficient digits unique in the balanced interval. Therefore standard nonnegative base-2^b digits all below 2^{b-1} certify actual polynomial coefficient nonnegativity, not merely numerical signs. Exact integer arithmetic, no floating point. This search is finite evidence for the same open sublemma, not a proof of unrestricted B(q) TN.


## 8. Full polynomial TN for order-two minors of the two highest rows

A further exact subcase of the open B(q) TN conjecture is settled: every 2-minor with row indices n-1,n has nonnegative coefficients at q=1+r, for every n. Put h=n-1 and remove the positive row/column factors q^{h^2}O_h and q^{j^2} from B, so the remaining array is q^{-hj}P_{n,h,j} (with row h replaced by n in the last row). The index zero is isolated, and k=n gives a triangular minor. For 1<=j<k<=h, let G_l={h choose l-1}_q. The t=1 coefficient of (2) gives

    P_{n,h,l}={h-1 choose l-1}_q
       ([2h+1]-q^{l+2}(1+q^{h-1})[h-l]/(1+q)),
    P_{n,h+1,l}=G_l.

Thus after extracting a common Laurent monomial and G_jG_k, the determinant is the difference of the two ratios q^l P_{n,h,l}/G_l. Direct subtraction yields

    q^j P_{n,h,j}/G_j - q^k P_{n,h,k}/G_k
      = q^j [k-j]/[h] * S/((1+q)r),

    S=(1+q^{h-1})q^2(q^j+q^k)-(1+q)(1+q^{h+2}).

In fact S=(1+q)(q^3-1)+(1+q^{h-1})q^2((q^j-q)+(q^k-q^2)). Hence S/r has nonnegative ordinary q coefficients, since j>=1,k>=2. Also

    G_jG_k [k-j]/[h]
      = q^{-(h-k+1)}(
         {h-1 choose j-1}_q {h choose k-1}_q
         -{h-1 choose k-1}_q {h choose j-1}_q),

a positive Laurent q-polynomial by Gaussian-Pascal TN. Therefore (1+q) times the original minor is an ordinary polynomial with nonnegative q coefficients (negative Laurent exponents cannot occur since the original minor is polynomial).

Elementary quotient lemma: if P(q) has nonnegative integer coefficients and is divisible by 1+q, then P(q)/(1+q) has nonnegative coefficients at q=1+r. Indeed P(-1)=0, so its even and odd monomials can be paired with multiplicities. Every pair q^a+q^b (a,b opposite parity) factors as q^min(a,b)(1+q)(1-q+q^2-...+q^{|a-b|-1}); the last alternating polynomial equals 1+r sum_{i=1}^{(|a-b|-1)/2}q^{2i-1}, which is r-nonnegative. Apply the lemma to (1+q) times the minor. This proves the claimed all-n bottom-two-row subcase without any assumption of the full TN conjecture. The ratio identity was also checked at four rational q values for 2<=h<=14 and every 1<=j<k<=h. All other general row pairs and higher q-minors remain open.

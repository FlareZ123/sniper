# Common-prefix coefficients for arbitrary fixed-total dual ranks

Agent 2, 2026-12-03, #1303. This is a new explicit all-index polynomial formula, and an all-order leading-coefficient TN theorem for a fixed-total block with arbitrary preceding unmarked columns. Sections 9–10 prove full numerical TN for all real q>=1, termwise q-factorial absorption, and a growing coefficientwise low-r band for every minor. Full q-polynomial TN and original divided Newton positivity remain open.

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


## 9. All-order numerical TN by a checkerboard-inverse divided-difference network

**New theorem (2026-12-03, Agent 2, #1303).** For every n and every real q>=1, the entire B matrix is numerically TN. Every minor with positive increasing row indices h_i and column indices j_i is strictly positive exactly when h_i>=j_i for every i (the index-zero isolated block has the corresponding separate rule). Moreover every such minor has an explicit subtraction-free rational formula in q, r=q-1, and positive q-integers. This establishes all-order numerical positivity for the common-prefix fixed-total Gram blocks, not yet unrestricted polynomial TN.

Work on the indices 1,...,n, p=1/q, q>1. Divide (1) rowwise by H_{n+d,n}; the exact lower triangular relation is P=A B, with P_{d,j}={d choose j}_p, and, for d>=h,
    
    A_{d,h}=q^(-h^2) D_d [n+d-2h]!/(D_{d-h}[n+d]!)
           =r^h p^(2hn) (p^(2d-2h+2);p^2)_h/(p^(n+d-2h+1);p)_{2h}.

The entries above the diagonal are zero (not interpreted by cancellation of an indeterminate factorial). P^{-1}_{j,d}=(-1)^(j-d)p^binom(j-d,2){j choose d}_p by the finite Gaussian binomial theorem. Let I_{j,h}=(-1)^(j+h)(B^{-1})_{j,h}, s=j-h>=0, and let (x;p)_k=prod_{i=0}^{k-1}(1-x p^i). Cancelling (p^{e+1};p)_h against the Gaussian factorials at d=h+e gives

    I_{j,h}=r^h p^(2hn) (p;p)_j/(p;p)_s
        sum_{e=0}^s (-1)^e p^binom(s-e,2) {s choose e}_p f_h(p^e),
    f_h(x)=prod_{a=1}^h(1+p^a x)/prod_{a=n-h+1}^{n+h}(1-p^a x).

Since prod_{k!=e,0<=k<=s}(p^e-p^k)=
(-1)^e p^(es-e(e+1)/2) (p;p)_e (p;p)_{s-e}, the sum is exactly (p;p)_s p^binom(s,2) f_h[1,p,...,p^s]. The crucial rescaling is G_h(x)=f_h(p^{-h}x), giving the **nested** family

    G_h(x)=prod_{a=1}^h g_a(x),
    g_a(x)=(1+p^(1-a)x)/((1-p^(n-2a+1)x)(1-p^(n-2a+2)x)).

Divided-difference scaling and binom(j,2)=binom(h,2)+binom(s,2)+hs now give

    I_{j,h}=R_j C_h K_{h,j},  K_{h,j}=G_h[p^h,p^(h+1),...,p^j],
    R_j=(p;p)_j p^binom(j,2),   C_h=r^h p^(2hn-binom(h,2)).          (8)

Set K_{h,j}=0 for j<h. Both diagonal scaling factors are strictly positive. To prove TN of K, let T_a be the block identity on heights <a and on heights a,...,n the upper triangular matrix of divided differences g_a[p^i,...,p^j]. The divided-difference product rule identifies the latter with the product of three matrices:
    
    L_{i,i}=1+p^(1-a+i), L_{i,i+1}=p^(1-a);
    U_b(i,j)=p^(b(j-i))/prod_{k=i}^j(1-p^(b+k)) for i<=j,
    b=n-2a+1 or n-2a+2.

All other entries of L and below-diagonal entries of U vanish. All the displayed weights are positive: k>=a and b+k>=n-a+1>=1. L is an upper bidiagonal positive matrix. Each U is a vertical path-column transfer: put the reciprocal weight 1/(1-p^(b+k)) at each visited height k, and p^b on a rise, giving exactly U_b(i,j). It is TN by the planar path determinant lemma (inverted ordered endpoints necessarily share a height vertex); equivalently U=diag(v) times the inverse of an upper unit bidiagonal with nonpositive superdiagonal. Block extension and multiplication preserve TN. Moreover

    K=T_n T_{n-1} ... T_1.                                         (9)

Indeed row h remains the unit row e_h through the blocks a>h, then only visits heights >=h through the remaining blocks. The divided-difference product rule over that common height range gives G_h[p^h,...,p^j] exactly. Equations (8)-(9) give TN of I by transpose and positive diagonal scaling.

For increasing subsets A,B of equal cardinality, Jacobi's complementary-minor identity with the checkerboard sign absorbed gives

    det B[A,B]=det B * det I[B^c,A^c].                              (10)

Here det B>0 by its explicit diagonal formula in (2). Thus every minor is nonnegative for q>1, and continuity proves q=1. The proof is not an extrapolation from numerical tests. The feasible minors are strictly positive: section 7 proves positivity at q=1, so a feasible complement has a nonzero path-family term in the network expansion of (8)-(10); its underlying allowed edges do not depend on q>1, and every such term is strictly positive for every q>1. The non-feasible minors vanish by triangular support.

**What the remaining polynomial problem is.** Expand (10) as nonintersecting paths in (9). The full n-path family is forced to be diagonal and visits every reciprocal vertex (a,b,i) with a<=i<=n. A family with source heights H=A^c and sink heights J=B^c therefore uses only a subset of those vertices. Divide its weight by the full-family weight; all used reciprocal factors cancel. Let u be the number of rises in the linear stages. The number of missing reciprocal vertices is exactly sum(A)+sum(B)+u: each path from h to j visits 2h+(j-h)-u_path reciprocal vertices. The number of missing linear diagonal factors is sum(A)+u. Consequently each term in (10), after p=1/q and 1-p^m=r p^m [m]_q, has the form

    r^u q^v prod_{missing reciprocal (a,b,i)}[b+i]_q
      / ( prod_{j in B}[j]!_q
          prod_{missing linear diagonal (a,i)}(1+q^(1-a+i)) ),

for an explicitly determined integer v. This is a finite subtraction-free expression, with no negative powers of r. The only possible denominators are q-factorials of missing sinks and the indicated linear factors; reciprocal path denominators have all cancelled. In particular multiplying by prod_{j=1}^n[j]!_q prod_{d=1}^n(1+q^d)^{n-d+1} and a sufficiently large q monomial gives a polynomial in q and r with nonnegative coefficients for every minor. The unweighted coefficientwise conjecture is not proved by that multiplier. Section 10 removes the q-factorial denominators term by term using the direct inverse network; the remaining precise obligation is grouped cancellation of the linear factors without destroying r-coefficient signs. The earlier exact bottom-two-row polynomial result still applies.

**Application.** In the common-prefix argument of section 5, use the full numerical TN of B(q), rather than B(1), together with (1), the common-prefix H/W network, and the two-Pascal factorization. All minors of arbitrary earlier unmarked H columns of increasing distinct ranks <=n followed by any increasing selection of fixed-total R_{u,n,l} columns are nonnegative for every q>=1. Products of such minors in their individual dual Gram terms are likewise nonnegative numerically for C>=0, subject to the existing Gram weight conventions. This is stronger than the previously established homogeneous lowest-r sign, but it does not settle the polynomial sign or general overlapping total-rank case, and the full original A=0 divided Newton problem remains open.

[Exact replay](../sims/inverse_prefix_agent2.py): 1,540 inverse entries at four rational q values and n<=10, two-sided matrix inverses, and 1,380 complementary minors through n=5 PASS. Independent review and external priority pending; no new original-problem count.


## 10. Direct inverse-path cancellation and a growing all-order low-r band

**Theorem.** For every n and every feasible minor B[A,Bcols] on positive indices, let H=max(A), M=sum_{h in A}h^2. The coefficients at r^0 and r^1 (q=1+r) are strictly positive. If H>=100, then every coefficient through degree floor(M/(50H)) is strictly positive, at arbitrary minor order and arbitrary selected columns. Infeasible minors are zero. Thus in particular the uniform low band max(1,floor(H/50)) is proved for all H, not just numerical positivity. The only possible denominators in the path terms are products of 1+q^d: the missing-sink q-factorials of section 9 cancel term by term in a different direct network.

### 10.1 Direct network and exact path weight

Let S=diag((-1)^i). Equations (8)-(9) give the transpose factorization

    B^T=diag(R^-1) V_1 ... V_n diag(C^-1),  V_a=S T_a^-1 S.

On indices <a, V_a is identity; on indices i>=a it is a product of two upper bidiagonals D_b followed by a positive upper triangular transfer W_a:

    D_b(i,i)=1-p^(b+i), D_b(i,i+1)=p^b,
    b=n-2a+2 followed by b=n-2a+1;
    W_a(i,k)=p^((1-a)(k-i))/prod_{x=i}^k(1+p^(1-a+x)).

This follows by inverting the three divided-difference factors, conjugating by S, and commuting them within the common active block. All weights are strictly positive at q>1. Each W_a is again a vertical column with reciprocal vertex weights and a rise weight. Each block extension has a planar realization, so LGV gives any minor of B as a sum over vertex-disjoint families of paths in this direct network, with the displayed source/sink scalars.

For a path from source j to sink h, it is active at precisely the layers a=1,...,h: states weakly increase, and once state<a the path remains fixed forever. Let i_a be its initial state in layer a; let u_a,v_a in {0,1} be its rises in the two bidiagonals, and s_a>=0 the number of rises in W_a. Then i_1=j, i_{h+1}=h, i_a>=a, sum_a(u_a+v_a+s_a)=h-j. Put s=sum_a s_a. Each no-rise bidiagonal supplies a factor 1-p^m; let D be the multiset of its integer labels m. The W_a vertex factors supply a multiset L of d=1-a+x, for x=i_a+u_a+v_a,...,i_a+u_a+v_a+s_a. In particular 1<=d<=h. Converting p=1/q, the exact single-path weight including the R_j^-1 and C_h^-1 scalars is

    r^s q^E prod_{m in D}[m]_q / ([j]!_q prod_{d in L}(1+q^d)),
    E=j^2+h^2-sum_a i_a+binom(h,2)-binom(j,2)+sum_a(v_a+s_a).       (11)

For clarity, the initial p exponent from the two scalars is -j^2-2hn+binom(h,2). Each layer contributes (2n-3a+2) plus the sum of indices at no-rise bidiagonals minus the sum of W_a visited indices. The latter difference is i_a-[binom(i_{a+1},2)-binom(i_a,2)]-v_a-s_a. Summing yields the negative of E in (11). The r exponent is (2h-sum(u_a+v_a))-(h+j)=s. Useful bounds are

    binom(j+1,2)+binom(h,2)<=E<=3h^2,
    sum_{d in L} d <= h(h+1)/2+sh,
    sum_{d in L} d^2 <= h^3+sh^2.                                 (12)

The first follows from i_a<=h and nonnegative rises; the others by taking one visit per layer at d<=h-a+1 and bounding the s extra visits by h.

### 10.2 Complete q-factorial absorption

Track the auxiliary integer budget b_2+i=n-2a+2+i immediately before the first bidiagonal. Passing either bidiagonal lowers the base b by one: a no-rise therefore decreases the budget by one and supplies [m] at its old budget m, whereas a rise leaves the budget fixed. After the second bidiagonal its base is n-2a; each W_a rise increases the budget by one. This is the next layer's first base. Initially the budget is n+j and finally n-h, so for every integer level m its downward crossings minus upward crossings equal the indicator n-h<m<=n+j. If U records the new budget at every W_a rise, then, as multisets,

    D={n-h+1,...,n+j} union U.

Consequently

    prod_{m in D}[m]_q/[j]!_q
      ={n+j choose j}_q prod_{m=n-h+1}^n[m]_q prod_{m in U}[m]_q,

an ordinary polynomial in q with nonnegative integer coefficients. This removes every q-factorial denominator, uniformly for each path and hence each disjoint path family. It is not true that each remaining term is polynomial: already n=2,j=1,h=2, one W rise in layer 1 and no other rises gives r q^4 [3]_q/(1+q^2), not a polynomial. Grouped cancellation of the remaining linear factors is genuinely necessary.

### 10.3 Uniform lower-band positivity by logarithmic coefficients

For a path family, multiply (11) and absorb its q-factorials as above. Write s for total W rises, E for total exponents, L for the union of linear-vertex labels. The weight is a positive-q polynomial times r^s times

    F(r)=(1+r)^E prod_{d in L} 2/(1+(1+r)^d),

up to a positive constant. Its logarithmic first coefficient is mu=E-(1/2)sum_{d in L}d. For s=0, (12) gives per path mu>=h(h-3)/4+j(j+1)/2>=1/2 for all integers h>=j>=1. This proves positivity of coefficients through degree one for every family with s=0; families with s=1 contribute positive constants at degree one. Feasible minors have positive constant by section 7, so some s=0 family occurs and both coefficients are strict.

For H>=100, put K=floor(M/(50H)) and only consider families with s<=K, since others cannot affect the requested band. There are at most H paths and M>=H^2, so sum h<=sqrt(H M)<=M/10. By (12),

    mu>=M/4-3 sum(h)/4-Hs/2>=33M/200, E<=3M,
    sum_{d in L}d^2/4 <= (51/200) H M=:Smax.

(The symbol Smax is unrelated to the checkerboard matrix S.) Write log F(r)=sum_{l>=1} a_l r^l. For any root zeta of 1+q^d, |1-zeta|>=2/d. Also sum_{zeta^d=-1}|1-zeta|^(-2)=d^2/4: using |1-zeta|^(-2)=1/(1-zeta)-1/(1-zeta)^2 and the first two logarithmic derivatives of 1+q^d at 1 proves this directly. Factoring these linear roots in the r-series gives a_1=mu and

    l |a_l| <= E+Smax (H/2)^(l-2),   l>=2.

Let f_t=[r^t]F, f_0=1. We prove f_t>=(mu/(2t)) f_{t-1}>0 for 1<=t<=K-s. The base follows from f_1=mu. For t>=2 the exact exponential-series recurrence is

    t f_t=mu f_{t-1}+sum_{l=2}^t l a_l f_{t-l}.

By induction f_{t-l}/f_{t-1}<=(2t/mu)^(l-1). Put x=2t/mu<=8/(33H), so x<=2/825 and Hx/2<=4/33. The sum of the absolute possible negative terms, divided by f_{t-1}, is at most

    E x/(1-x)+Smax x/(1-Hx/2)
      <= (6/823+102/1450) M < (33/400) M <= mu/2.

This proves the induction. Multiplication by the absorbed positive polynomial preserves the band, and r^s gives the desired indices. Summing over the finite nonintersecting families proves the theorem, with strictness again from an s=0 family. This analytic argument is uniform in n, order and all gaps; no finite-minor extrapolation.

In the common-prefix application of section 5, the H/W and Gaussian-Pascal factors already have polynomial nonnegative minors, with the common homogeneous r-power removed. Thus Cauchy-Binet now proves **both** the lowest and next homogeneous r coefficients nonnegative in every arbitrary earlier-H plus fixed-total mixed-mark determinant, and in the corresponding individual dual Gram terms. For selected B minors with sufficiently large row indices the displayed growing band also applies. No claim is made for all higher coefficients of a general Cauchy-Binet sum, since small B row indices may occur. Full unweighted polynomial TN and original A=0 remain open.

[Exact direct-path replay](../sims/prefix_lowband_agent2.py): 76,998 rational path weights at n<=7, exact budget multisets and exponent bounds, plus the exact constant inequality PASS. Independent review and priority pending; no original count increment.


## 11. All-order numerical TN also for the reciprocal range 0<q<1

**Theorem.** For every n and every real q>0, B is numerically TN, with the strict feasible-minor criterion in Section 7. The range q>=1 was proved in Section 9; the following different inverse network covers the entire remaining range. Moreover its direct inverse path expansion for the reciprocal-normalized polynomial matrix has no q-factorial denominators and no negative powers of p-1, where p=1/q>1. This is not a coefficientwise sign theorem for all degrees.

For q<1 set p=1/q>1, t=p-1, y_i=q^i. The algebraic identity (8) holds for p!=1. For s=j-h, reciprocal-node divided differences give

    G_h[p^h,...,p^j] = (-1)^s (prod_{i=h}^j y_i)
                       (y^(s-1) G_h(1/y))[y_h,...,y_j].

Indeed, for each barycentric summand the reciprocal-node denominator is (-1)^s prod_{k!=i}(y_i-y_k)/(y_i^(s-1) prod_k y_k). Now

    G_h(1/y)= y^h F_h(y),
    F_h(y)=prod_{a=1}^h (y+p^(1-a))/((p^(n-2a+1)-y)(p^(n-2a+2)-y)).

There are two denominator sign changes per factor. The signs of the original R_j and C_h in (8) are (-1)^j and (-1)^h, and cancel the reciprocal-node sign. Thus the exact checkerboard inverse is

    I_{j,h}=R'_j C'_h K'_{h,j},
    R'_j=t^j [j]!_p p^(-j), C'_h=t^h p^(2hn-h),
    K'_{h,j}=(y^(j-1) F_h(y))[q^h,...,q^j]  (h<=j).

The extra power y^(j-1), depending on the sink, separates completely by the divided-difference product rule:

    K'=K'' L,   K''_{h,k}=F_h[q^h,...,q^k],
    L_{k,j}=h_{k-1}(q^k,...,q^j)=q^(k(k-1)){j-1 choose k-1}_q.

All entries outside the upper triangle are zero. Here L is a positive row scaling of the transposed Gaussian-Pascal array and is TN by its standard path network. For K'', use the nested product K''=T'_n...T'_1, with each T'_a identity below the active range a,...,n and on that range the divided-difference matrix of the a-th factor of F_h. The factor y+p^(1-a) gives an upper bidiagonal matrix of diagonal q^i+p^(1-a) and unit superdiagonal. Each factor 1/(p^b-y), b=n-2a+1 or n-2a+2, gives the vertical-column matrix

    U'_b(i,j)=1/prod_{k=i}^j(p^b-q^k),  i<=j.

Every denominator is positive since b+k>=n-a+1>=1. These elementary matrices are positive path matrices, and their products are TN. This proves TN of I and then B by Jacobi's identity (10). Strictness follows as in Section 9: the allowed path network for every 0<q<1 is independent of q, its nonzero edge weights strictly positive, and each feasible minor is strictly positive close to q=1 by Section 7. Hence a positive path family exists throughout the interval. Together with Section 9 this proves strict feasible TN for all q>0; continuity also gives TN at q=0 (not strictness there).

### 11.1 Direct reciprocal network and factorial absorption

The direct network is obtained by signed inversion of the entire upper triangular factorization. With S the checkerboard diagonal,

    B^T=diag(1/R') (S L^(-1) S) V'_1...V'_n diag(1/C'),
    V'_a=S (T'_a)^(-1) S.

The Gaussian factor has entries

    (S L^(-1) S)_{j,k}=q^(binom(k-j,2)-k(k-1)){k-1 choose j-1}_q.

It is TN by Gaussian-Pascal inversion and Jacobi (or the weighted elementary-symmetric path array). Each V'_a consists of two upper bidiagonals with diagonal p^b-q^i=t p^(-i)[b+i]_p and unit rise (b=n-2a+2 followed by b=n-2a+1), followed by an upper vertical-column transfer whose (i,k) entry is 1/prod_{x=i}^k(p^(1-a)+q^x). All are identity off their active block and are TN. Consequently the direct network has positive disjoint path-family formulas as well.

A path starts at j, passes the initial Gaussian factor to height k>=j, then uses active layers a=1,...,h until final height h>=k. Use the same u_a,v_a,s_a, D,L and budget as Section 10, with initial height k in place of j. Set s=sum s_a. The budget starts at n+k and ends at n-h, so D={n-h+1,...,n+k} union U exactly. There are h+k+s downward crossings. Boundary scalars supply t^(-h-j), hence the net power t^(k-j+s) is nonnegative. Conversion of Gaussian coefficients from q to p and of the vertical factors gives, for the reciprocal-normalized matrix Bhat_{h,j}(p)=p^(2h(n-1)+j) B_{h,j}(1/p), the exact path weight (including its initial Gaussian entry and endpoint scalars)

    t^(k-j+s) p^E' {k-1 choose j-1}_p
     * {n+j choose j}_p * prod_{m=n-h+1}^n [m]_p
     * prod_{m=n+j+1}^{n+k} [m]_p * prod_{m in U}[m]_p
     / prod_{d in L}(1+p^d),

    E'=j+k-h+binom(j,2)+binom(h,2)-sum_a i_a+sum_a(v_a+s_a).

For the exponent, the endpoint scalars contribute j-2hn+h, the normalized row/column scaling contributes 2h(n-1)+j, the Gaussian factor contributes k(k-1)-binom(k-j,2)-(j-1)(k-j), and the active layers contribute -sum i_a+binom(h,2)-binom(k,2)+sum(v_a+s_a). Combining gives the displayed E'. The factorial absorption uses the first n+j portion of D divided by [j]!_p, exactly as in Section 10. Thus both the q>=1 and reciprocal ranges admit a direct subtraction-free rational formula with only linear factors 1+q^d or 1+p^d remaining as nonmonomial denominators. A Laurent monomial in p is allowed in the reciprocal formula. The underlying polynomial remains unresolved coefficientwise; numerical positivity on all q>0 does not imply it.

[Exact reciprocal replay](../sims/reciprocal_prefix_agent2.py): 1,540 inverse/direct entries and 1,380 complementary minors at four rational q<1 values (n<=10 and n<=5 respectively), both matrix inverse products, PASS. Independent review/priority pending; no new original count.

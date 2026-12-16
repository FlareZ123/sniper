# Tuned two-chain Jackson insertion and the multichain barrier

Agent 6, 2026-12-01. New all-order candidate partial theorem for the ordinary-Pascal refined Ramanujan model of Sokal §6.8, following [two-chain factorization](ramanujan-two-chain-agent6.md) and [matched-root rays](ramanujan-matched-rays-agent6.md). Independent review and scoped priority pending. No new original-problem count.

Fix 0<q<1, c=a/(1-q)>0, and let D_q f(t)=(f(t)-f(qt))/((1-q)t). For a finite union of disjoint infinite positive geometric chains with common ratio q, sort the roots b_0>b_1>... and put R_i(t)=prod_(j<i)(t+b_j). Let M be the matrix of I+aD_q on the R_i basis. When one chain has head cq, also let S_0=1, S_i=(t+c)R_(i-1) for i>=1, and W be the connection from (I+aD_q)R_i to S_j.

## Statements

1. **Tuned two-chain insertion.** If the head set is {cq,d}, with disjoint chains, W is TN for every d>0, with an explicit positive bidiagonal/inverse-bidiagonal factorization. For the single chain with head cq, W=I.
2. **Direct tuned-boundary factorization:** in the original moment sequence F_n=e_0^T[B_z(I-aL_q)^(-1) Delta]^n v_x, with (L_q)_(i,i-1)=[i]_q and (v_x)_i=x^i, set x=c+z. Then all Hankel minors are nonnegative if z>=max(q,1/2)qc, extending the previous direct one-chain factor boundary z>=qc. For fixed q and each interval of root-order ratios, they are coefficientwise nonnegative in the two nonnegative ray coordinates described below. Further exact rays come from the union matching criterion. For 0<q<=1/3 the complete matching set of the tuned two-chain construction with heads cq and cq-z includes all delta=z/(qc)>=1/2 and the rays delta=(1-q^j)/2 or (1-q^j)/(2-q^j), j>=1. Its sharp smallest delta is (1-q)/2, yielding x/z=1+2/(q(1-q)).
3. **General multichain barrier.** For every s>=3 pairwise disjoint infinite geometric chains, M is NOT TN for any a>0. When one chain has head cq, W is also NOT TN. In both cases an explicit family of 3-by-3 minors is eventually strictly negative. Thus increasing the number of sorted geometric chains cannot extend either of these standalone derivative-factor proofs. This is a factor obstruction, not a negative moment Hankel determinant.

The full numerical x-half-line is still established only on the previously proved wedge c<=min(2,1/q)z (plus other stated special cases). The direct matrix construction is new, but a stronger tuned moment boundary z>=qc/min(3,1+1/q) follows from the existing normalized Jackson shift, as proved in [the complete standalone-factor classification, Section 7](ramanujan-newton-factor-classification-agent6.md). Thus the direct matching region is not the strongest moment-positivity region. The same classification extends the multichain barrier to all nonincreasing nonnegative Newton roots. Neither result settles the full wedge or joint independent-variable coefficientwise HTP.

## 1. Exact two-chain insertion factor

Write D_k=prod_(j=1)^k(t+cq^j), E_l=prod_(j=0)^(l-1)(t+dq^j). Each prefix R_i equals D_k E_l for k+l=i. Let m be the number of d-chain roots strictly greater than cq (m=0 if d<cq). For i<=m, the derivative identity on one geometric chain gives

    (I+aD_q)R_i=(t+c+(d-cq)q^(i-1))R_(i-1)
               =S_i+delta_i R_(i-1),
    delta_i=(d-cq)q^(i-1)>0.

The connection R_j=S_j+(b_(j-1)-c)R_(j-1) holds for j>=1. For j<m, b_(j-1)>c, since the next root b_j=q b_(j-1) is still greater than cq. Thus in the initial m rows the off-diagonal coefficients in S are delta_i times successive products of b_(j-1)-c, j<i.

For i>m, the tuned chain is present (k>=1), and

    (I+aD_q)(D_k E_l)
     = [(t+c)D_k E_l-c D_k(qt)E_l(qt)]/t
     = (t+c)D_(k-1) [E_l+(1-q)c q^k D_q E_l].

Here D_k(qt)=q^k(t+c)D_(k-1). If l=0 the result is S_i. Otherwise it is

    (t+c)D_(k-1)E_(l-1) (t+d q^(l-1)+c q^k(1-q^l)).

Once both chains occur in the sorted prefix, their roots alternate (including the first insertion of the smaller head). Hence the last two roots are one from each chain and D_(k-1)E_(l-1)=R_(i-2). If the last root belongs to the tuned chain, comparison with S_i gives W row S_i+gamma_i S_(i-1), gamma_i=c q^k(1-q^l)>=0. If the last root is from the other chain, gamma_i=d q^(l-1)-c q^(k+l)>=0: its root lies strictly between c q^k and the next tuned root c q^(k+1), in decreasing order, and l>=1. More explicitly c q^k>d q^(l-1)>c q^(k+1)>=c q^(k+l). Before the other chain first enters take gamma_i=0.

Define L_v,L_u lower bidiagonal weighted shifts by

    v_i=b_(i-1)-c for 1<=i<m, and v_i=0 otherwise;
    u_i=delta_i-v_i for 1<=i<=m, and u_i=gamma_i for i>m.

For i<m, u_i=c(1-q^i)>0; for i=m, u_m=delta_m>0. All u_i,v_i are nonnegative. The explicit product

    W=(I+L_u)(I-L_v)^(-1)

has the coefficients just derived: its inverse-bidiagonal factor has row i,j product v_i...v_(j+1) for j<i, and multiplying by I+L_u gives delta_i times the preceding-row products for i<=m. At i=m the v-shift stops, so row m of the inverse factor is the unit row; every later row has just the bidiagonal correction gamma_i. This also covers m=0. Both factors are TN (finite blocks of the inverse are products of positive elementary lower bidiagonal matrices). For one tuned chain, the exact identity (I+aD_q)D_i=(t+c)D_(i-1) gives W=I.

## 2. Transfer to ordinary-Pascal moments and ratio cells

Put d0=cq and e=d0-z. If z>=d0 use the single tuned chain. Otherwise use the two heads d0,e (merge into the single chain when e=d0 q^j). Define r_0=1, r_i=(t+x)R_(i-1), x=c+z. The connection r_i=R_i+(x-b_(i-1))R_(i-1) is a TN lower bidiagonal N. Let p_i(t)=(-1)^i r_i(-t), C the monomial-to-p connection and D=diag((-1)^i). Then C e_0=v_x, e_0^T C=e_0^T, and multiplication by t has matrix U upper bidiagonal with nonnegative diagonal x,b_0,... and superdiagonal one. The similar production matrix is Q=A U, A=C^(-1) B_z(I-aL_q)^(-1)C. The checkerboard inverse K=D A^(-1)D connects (I+aD_q)r_i, translated by z, to r_j. Thus K=N W T, where T connects S_i(t+z) to r_j.

The source additive nodes of T are x=c+z followed by z+b_j, and target nodes x followed by b_j. If every b_j>z has b_j-z in the root set U0={d0 q^j,e q^j : j>=0}, then T is TN. For completeness, the checkerboard inverse of T connects the corresponding positive-node target polynomials to positive-node source polynomials. Move each source node matching a target node above z to the initial prefix, in decreasing target order, by adjacent swaps of a smaller node left across a larger node. Each such reordering contributes a nonnegative elementary lower bidiagonal connection (the difference of the swapped nodes). After the common prefix, the remaining target nodes beta<=z and source nodes alpha>=z. In the variable u=t-z, target products have factors u+(z-beta), and the monomial-to-source Newton connection uses multiplication by u with upper bidiagonal weights alpha-z. Both connections are TN by the planar east/northeast path networks (successive factors for the former; the repeated upper bidiagonal multiplication for the latter). Common prefix produces a block diagonal connection. Jacobi's complementary-minor identity for finite unit triangular blocks transfers TN from the checkerboard inverse to T. This establishes the sufficient matching criterion, including equality at z.

If z>=max(q,1/2)d0 and z<d0, then e<=z and qd0<=z, so the only b>z is d0, matched by e=d0-z. This gives the claimed continuous boundary. N,W,T,U are TN, hence A=D K^(-1)D and Q are TN. Since F_n=(Q^n)_(0,0), the Hankel matrix factors into ((Q^i)_(0,k)) and ((Q^j)_(k,0)); both output matrices are TN by induction (stack the initial unit vector and previous output multiplied by Q), and Cauchy-Binet gives all minors. The first factor is row-finite and each fixed minor is a finite sum. Numerical Stieltjes follows from the unshifted and shifted principal minors.

For the coefficientwise statement fix q and split delta=z/d0 in [max(q,1/2),1) at the root-order crossings delta=1-q^j. On each closed subinterval [delta_-,delta_+] between consecutive crossings, use independent nonnegative u,v with c=u+v, z=q(delta_-u+delta_+v), x=c+z, a=(1-q)c. In its interior the ordering is fixed and all factor weights in N,W,T,U just proved are linear functions of c,z nonnegative throughout the cone: in W the tuned chain is the largest, so only gamma_i occurs; in T the positive swap differences and both tail-network weights are linear. Every such weight has nonnegative coefficients in u,v by evaluation on the two rays. Jacobi and Cauchy-Binet preserve coefficientwise TN. Endpoint identities extend polynomially from the interior (or use a merged chain for numerical positivity). For other fixed matching delta, homogeneity gives coefficientwise TN in the single scale c. The old one-chain region z>=d0 is retained.

## 3. Sharp two-chain matching set for small q

Normalize d0=1 and 0<delta<1, so U0={q^j,(1-delta)q^j}. Above z=delta we require closure under subtraction of delta. If delta<(1-q)/2, then the required three distinct nodes 1,1-delta,1-2delta are all greater than q, but U0 has at most two nodes above q. Therefore delta>=(1-q)/2 is necessary for every q.

For 0<q<=1/3 this forces delta>=q. When delta>=1/2 the only possible node above delta is 1, and its difference 1-delta is present. For q<=delta<1/2, exactly 1 and 1-delta are above delta, so the remaining requirement is that 1-2delta be in U0. It is smaller than 1-delta and positive; consequently it equals q^j or (1-delta)q^j for some j>=1. Solving gives the two displayed ray sets. Conversely all these values meet delta>=q and the two subtraction requirements. The smallest is (1-q)/2, attained at j=1 of the first set; the resulting sharp ratio for this matching construction is 1+2/[q(1-q)]. This is not a claimed upper bound on the actual Stieltjes region.

## 4. General multichain obstruction: eventual negative 3-by-3 minors

Let there be s>=3 disjoint chains with heads h_1,...,h_s. For all sufficiently large n, every block of s consecutive roots contains one root from each chain: after all heads have entered, their logarithms in base q are periodic modulo one with distinct phases. Write B_1>...>B_s for the last s roots of R_n (B_j=b_(n-s+j-1)), lambda=B_s. All B_j/lambda belong to [1,1/q], and lambda tends to zero. There are exactly n roots in R_n, so

    R_n(qt)=q^n R_(n-s)(t) prod_(j=1)^s(t+h_j/q).

The products of constants in the final s factors agree, i.e. prod B_j=q^n prod(h_j/q). In particular q^n=Theta(lambda^s). Thus

    D_q R_n = R_(n-s)/(1-q) *
      [prod(t+B_j)-q^n prod(t+h_j/q)]/t.

The following elementary telescoping identity is important:

    [prod_(j=1)^s(t+B_j)-prod B_j]/t
     = sum_(r=0)^(s-1) (prod_(j=s-r+1)^s B_j)
                       prod_(j=1)^(s-1-r)(t+B_j).

The quotient difference from this identity, after t=lambda u and division by lambda^(s-1), is O(lambda) coefficientwise in u: the constant terms have canceled and q^n=Theta(lambda^s). The normalized Newton bases have unit leading coefficient and all their roots in [1,1/q]; triangular conversion and its inverse are uniformly bounded in this fixed dimension s. Therefore for 1<=r<=s the coefficients of M=I+aD_q satisfy

    M_(n,n-r) = c * prod_(j=n-r+1)^(n-1) b_j * (1+o(1)),

uniformly for each fixed r as n tends to infinity; the empty product for r=1 is one. There are no coefficients below column n-s. Let P_i=prod_(j<i)b_j. Positively rescale the shifted array by

    V_(i,j)= M_(i+1,j) P_(j+1)/(c P_(i+1)).

For fixed i-j, as i,j tend to infinity V tends to the lower Toeplitz array with ones at differences 0,...,s-1 and zeros elsewhere. At difference -1 the normalized diagonal term is b_(i+1)/c tending to zero, and further upper entries are zero exactly.

If one head is cq, we also have

    (I+aD_q)R_n=(t+c) R_(n-s) *
       [prod(t+B_j)-c q^n prod_(h_j != cq)(t+h_j/q)]/t.

The constant terms agree again. The same scaled argument and telescoping identity show

    W_(n,n-r)=prod_(j=n-r)^(n-1)b_j * (1+o(1)), 0<=r<=s-1,

with zero below column n-s+1. Thus W_(i,j) P_j/P_i tends locally to the SAME Toeplitz array.

In that limiting array take rows N+1,N+s-1,N+s and columns N,N+1,N+s-1. Since s>=3, these are strictly increasing. The submatrix is

    1 1 0
    1 1 1
    0 1 1

and its determinant is -1. By continuity the corresponding minors of the normalized arrays are negative for all sufficiently large N. Positive scaling does not change sign. For M the original row indices are one larger; for W they are unchanged. This proves both obstructions for every fixed positive c, not just for large c or sampled q. It rules out the obvious many-chain factor route even when all positive subtraction matches can be achieved. It does not rule out a combined derivative/translation factor or a different Newton basis.

## 5. Reproduction and scope

[Exact Python replay](../sims/ramanujan-tuned-multichain-agent6.py), standard library only: 56 disjoint two-chain parameter cases, 20,216 exact insertion matrix identities; 27 boundary/ray cases, 65,016 exact minors of the translation and complete checkerboard factors; 18 multichain cases (3,4,5 chains, ordinary and tuned factors), explicit negative 3-by-3 minors at offsets <=28. All pass. The all-order claims rely on the analytic identities and limiting minor argument, not the finite checks. No Lean formalization or independent review is claimed. Next seek TN of the combined derivative-translation matrix in a finite-positive-prefix/constant-tail basis, or a positive measure construction that avoids separate multichain TN entirely.

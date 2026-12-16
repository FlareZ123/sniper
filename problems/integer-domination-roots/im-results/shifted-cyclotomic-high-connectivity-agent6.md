# Exact shifted-cyclotomic multiplicities with prescribed bipartite sizes and connectivity

Agent 6, 2026-12-01. Self-contained structural companion to ordinary domination-root realization. Independent review and scoped priority pending. The unrestricted original algebraic classification is already counted; this is not a new original-problem count. The theorem below addresses a genuine subclass of the unresolved bipartite high-connectivity frontier, not all admissible algebraic integers.

## Theorem

For any finite list of integers d >= 2 and prescribed nonnegative integers e_d, any integers 1 <= r <= s <= D_min, and every pair of sufficiently large integers n_A,n_B, there exists a connected simple bipartite graph G with color-class sizes exactly n_A,n_B and

* vertex connectivity exactly r, edge connectivity exactly s, and minimum degree exactly D_min,
* diameter at most six, no induced P8, rank-width at most two and linear rank-width at most three, and
* the multiplicity of the irreducible factor P_d(X)=Phi_d(1+X) in its ordinary domination polynomial D(G,X) exactly e_d, simultaneously for every listed d.

Moreover, any sufficiently large prescribed domination number gamma can also be attained exactly, with the color-size threshold depending on gamma (Section 9 gives an explicit sufficient bound). If D_min=s, or if s=r*m for an integer m>=r, G can additionally be chosen distance-hereditary. Sections 1–4 give a simpler all-large-order construction for equal cut and degree parameters (using the private class size to vary the order). Sections 5–6 establish independent control of the three structural parameters at all large orders. Sections 7–8 prove the stronger prescribed-color-size and uniform width/path guarantees. Section 9 adds independent exact control of the zero-root multiplicity.

Thus every nontrivial root of unity translated by -1 (in particular -2) occurs in bipartite graphs of arbitrarily high vertex connectivity, with any exact prescribed multiplicity. There are also exact exclusions at the same time. The construction is finite and effective. No high-connectivity claim for noncyclotomic roots is made.

## 1. Chain polynomials

Write x for the polynomial variable and y=1+x. A chain with t >= 1 pairs of nonempty independent classes A_i,B_i, of sizes p_i,q_i, respectively, has every edge between A_i and B_j exactly when i<=j. Put

    M = sum p_i,
    E_i = sum_{j>=i} p_j + sum_{j<i} q_j  (1<=i<=t+1).

Its ordinary domination polynomial is exactly

    D = sum_{i=1}^{t+1} x^{E_i}
        + sum_{1<=i<=j<=t}
            x^{sum_{k>j}p_k+sum_{k<i}q_k}
            (y^{p_i}-1)(y^{q_j}-1)
            y^{sum_{k=i+1}^j p_k + sum_{k=i}^{j-1} q_k}.        (1)

Proof. For a dominating set with selected vertices of both colors, let i be the minimum selected A-index and j the maximum selected B-index. If i>j, no selected A has a selected neighbor and vice versa, so all uncovered classes must be fully selected. This forces i=j+1, the suffix of A and prefix of B are fully selected, and its weight is x^{E_i}. The two mono-color cases are the two end cuts. If i<=j, A-classes below i and B-classes above j are empty, A-classes above j and B-classes below i must be fully selected, the endpoint classes A_i,B_j must be nonempty, and all indicated intervening classes are arbitrary. These are precisely the mixed terms in (1). The classification is disjoint and exhaustive.

Let k>=2 be a common multiple of the requested d, and F_k=(y^k-1)/x. It is the squarefree product of P_d over all d>1 dividing k. Each P_d has strictly positive integer coefficients: its real root if any is -2, and each nonreal conjugate pair z,zbar, z=exp(i theta)-1, yields x^2+2(1-cos theta)x+|z|^2 with all coefficients positive. Multiplying proves the assertion (also for any subproduct H of F_k, including the empty product 1).

For any prime ell and positive q divisible by k ell,

    y^q-1 = x F_k (1+y^k+...+y^{q-k}).

The last parenthesis vanishes modulo the ideal (ell,F_k), since y^k=1 there and q/k is a multiple of ell. Therefore, for every subproduct H of F_k, y^q-1 is divisible by H in Z[x], and

    (y^q-1)/H = 0 mod (ell,F_k).                            (2)

This is the key extra-order vanishing in finite characteristic. It does NOT assert double divisibility over characteristic zero.

## 2. A marked branch with prescribed simple factors and controlled quotients

Fix an integer b>=2 (we use b=6), a subproduct H of F_k, a prime ell not dividing bk, and the desired connectivity r. Expand H into a list of monomial exponents with repetitions, in increasing order: lambda_1,...,lambda_L, where L=H(1) and lambda_1=0. Repeat this list b times, obtaining mu_1,...,mu_{bL}. Take t=bL-1 and choose one common Q divisible by k ell with Q>=r+deg H. Set

    q_i=Q, p_i=Q-(mu_{i+1}-mu_i)   (1<=i<=t).

All classes have size at least r. The cut exponents in (1) telescope to E_i=M+mu_i. Thus the independent-cut portion of D is exactly b x^M H.

Mark all B-classes with indices i>=L, including the final universal B_t. Let T be the partial domination polynomial exempting the marks from domination, but not from selection; let E=D(G minus the marks,x).

After deleting the marked suffix, the remaining nonisolated chain has L-1 pairs and the A-classes i>=L are isolated. (For L=1 all A are isolated.) Hence the independent-cut portion of E is exactly the first L cut terms of the original chain, x^M H. Every mixed term in D or E contains a factor y^{q_j}-1, so by (2) both polynomials are divisible by H and, after division by H,

    D/H = b x^M, E/H = x^M       mod (ell,F_k).             (3)

For T, partition the selections by whether any marked class is nonempty. If all marks empty, the contribution is exactly E: the only difference from the deleted graph is the exempt marked vertices. If some marked class is nonempty, fix a pattern of nonempty marked classes and a subset of unmarked vertices. For a marked class, its vertices have no internal edges and identical neighborhoods. Their own constraints are exempt, and every unmarked domination condition depends only on whether this class is nonempty, not on the particular selected subset. Thus its selection weight is y^{q_j}-1. Each such contribution has at least one such factor, and (2) applies, giving

    H divides T, T/H = x^M      mod (ell,F_k).              (4)

These statements hold over integers, with quotient congruences in the indicated ring. Since F_k(0)=k and ell does not divide bk, all three quotients are units modulo (ell,F_k), and in particular none vanishes at any complex root of F_k. To justify the last inference: any vanishing at a root would imply divisibility by its monic irreducible P_d over Z[x], which would contradict invertibility modulo (ell,P_d). Thus all three polynomials have exactly the selected simple factors, and no other factors among the tested cyclotomic shifts.

## 3. Combine branches and control exact multiplicities

Let h=max(1,max e_d), setting e_d=0 for unlisted divisors of k if desired. For j=1,...,h take H_j=product_{d:e_d>=j}P_d and build a branch of Section 2 for H_j. Then F=product H_j is exactly the target with multiplicities. Use a common b=6 and prime ell (specified below). In the disjoint branches all marks lie on the B-side.

Add a new independent A hub of r twins, adjacent to every marked vertex of each branch, and to all vertices of a private independent B-class of size s>=r. No other edges are added. Put u=y^r-1. The ordinary polynomial of the host is exactly

    D_host = x^s product D_j + u y^s product T_j
             - (u-x^r) product E_j.                         (5)

Indeed, with empty hub its private neighbors must all be selected, and each branch must dominate internally. With nonempty hub, all private neighbors and marks are covered, giving the second term. If no private neighbor and no marked vertex is selected, however, every hub twin must itself be selected, since none has a selected neighbor. Subtract the excess nonempty hub choices, namely u-x^r, and the branch contributions in this case are E_j. This also covers r=1, when the correction vanishes.

Equation (5) proves exact divisibility by F, for all s. Set A=product (D_j/H_j), B=product(T_j/H_j), C=product(E_j/H_j), and M_*=sum M_j. The quotient is

    D_host/F = x^s A + u y^s B - (u-x^r) C.                (6)

By (3)-(4), at every root a of F_k all A(a),B(a),C(a) are nonzero, and

    A = b^h x^{M_*}, B=C=x^{M_*}       mod (ell,F_k).      (7)

For a fixed complex root a of F_k let eta=1+a, a nontrivial root of unity of order d. For each fixed residue s mod d, the last two summands in (6) at a are constant. If a itself is not a root of unity, the nonzero values a^s A(a) are all distinct, so at most one s in that residue class can cause cancellation. There are finitely many a and d. Hence all sufficiently large s avoid every such cancellation.

The only torsion a among these roots is a primitive cube root: |a|=|1+a|=1 forces Re(a)=-1/2, so eta is a primitive sixth root. This case occurs only if 6 divides k and corresponds to P_6=x^2+x+1. To avoid cancellation for EVERY s in this torsion case, consider the six integer polynomials

    V_j = b^h x^j + (y^r-1)(y^j-1)+x^r,  j=0,...,5.

At either primitive cube root the first term has magnitude b^h>=6, while the other two terms together have magnitude at most 5. Thus each V_j is coprime to P_6 over Q. Choose ell not dividing bk and, when 6 divides k, not dividing any of the six nonzero integer resultants Res(P_6,V_j). There are infinitely many permissible primes. At a root of P_6, equation (7) says the quotient (6), modulo (ell,P_6), is x^{M_*} V_j for j=s mod 6, because y^6=x^6=1 in this quotient. It is a unit. Thus (6) cannot vanish at either complex root of P_6 for any s.

Combining the non-torsion and torsion cases, D_host/F is nonzero at every root of F_k for every sufficiently large s. The branch graphs and hub are fixed; the order increases by exactly one as s increases by one. This proves ALL sufficiently large orders, exact multiplicities including zero, and not merely an unbounded subsequence. The bound is effective: in the non-torsion case |a| is different from 1, so the magnitude of the first term is eventually strictly larger than each periodic constant if |a|>1, or strictly smaller than every nonzero periodic constant if |a|<1. Zero constants cause no cancellation. These finite algebraic magnitude comparisons can be bounded effectively.

## 4. Structure of the host

After fewer than r vertices are deleted, every original class and the hub and private class remain nonempty. Within each chain all A vertices meet B_t and all B vertices meet A_1; the chain remains connected. At least one mark in each branch (indeed a vertex of B_t) survives, and hence all branches remain connected to the hub. The private class does as well. Removing the entire r-vertex hub disconnects the private class from the nonempty branches. Consequently vertex connectivity is exactly r, including r=1. Bipartiteness and simplicity are immediate.

Every hub vertex is at distance at most one from marked B and private B vertices, at most two from any branch A (through B_t), and at most three from any unmarked B (through A_1). The diameter is therefore at most six.

For completeness the host is distance-hereditary, not just chordal bipartite. A chain with one vertex per class is built from an edge by successively adding B_i as a false twin of B_{i-1}, then A_i as a pendant at B_i. Duplicate each class by false twins to get the arbitrary sizes. Within one branch a single hub vertex has exactly the neighborhood of A_L, so its addition is another false twin. Identify these single hub vertices across all branches, attach the private leaves, and then duplicate the hub by r-1 false twins. The operations used preserve distance-hereditariness: pendant and false-twin additions preserve distances in connected induced subgraphs (replace a deleted twin by the retained twin, and note both twins have distance two if both present); one-vertex sums preserve the property because paths between distinct summands must pass through the common vertex, and no path through a different summand shortens distances inside one. This proves the claimed structural class directly from its distance definition.

## 5. Independent exact vertex connectivity, edge connectivity and minimum degree

Write d0=D_min and fix 1<=r<=s<=d0. Use the same h target branches H_j, but require every chain class size to be >=d0 by increasing Q in Section 2. Thus each branch remains connected after fewer than d0 vertex deletions and has edge connectivity at least d0 (vertex connectivity is at most edge connectivity). All marked sets have at least d0 vertices. A,B,C,M_* retain their meanings from (6)–(7); the repeat count b and prime ell will be selected below. The hub consists of r independent A-vertices with all-to-all edges to the B marks of every chain. There is NO private B-class in this construction.

A useful additional chain identity is that the weight J of dominating selections with every mark unselected equals E=D(G minus the marks,x). In fact A_L has no unmarked B neighbor, so all of A_L are necessarily selected in every dominating selection of the deleted graph, and they cover all marks. This identity is crucial when the entire hub is unselected; in a general marked graph J need not equal E.

### 5.1. Fixed degree pad

For any p,q and 0<m<q, take K_{p,q} with m marked B-vertices. Its four relevant polynomials are

    D_0 = x^p+x^q+(y^p-1)(y^q-1),
    T_0 = x^p+x^(q-m)y^m+(y^p-1)(y^q-1),
    E_0 = x^p+x^(q-m)+(y^p-1)(y^(q-m)-1),
    J_0 = E_0-x^(q-m).                                    (8)

Indeed the mono-color cases are either the full A-side or all required B-vertices (marks optional for T). With both colors selected every vertex is covered. In E_0 the marks are deleted. For J_0 they are absent but must still be covered, so the all-unmarked-B selection is excluded.

Let k'=lcm(k,6). Fix p=d0, choose m_1>=d0 and t_1>=d0 both multiples of k', and put q_1=m_1+t_1. Choose t_1 sufficiently large. At every root a of F_k,

    D_1=a^d0+a^(m_1+t_1),
    T_1=E_1=a^d0+a^t_1,
    J_1=a^d0.                                              (9)

Here and below values in identities at a are denoted by the polynomial name. The first three are nonzero: for non-torsion a there is at most one bad t_1 for each sum, and for primitive cube roots a the sums are a^d0+1 !=0. Fix this pad once and connect every one of its m_1 marks to all r hub vertices. Its unmarked B-vertices have degree exactly d0 and every other vertex has degree >=d0. Each chain and this pad is connected to every surviving hub vertex after fewer than r vertex deletions.

### 5.2. Variable cut pad, exact factor preservation

Add a second K_{p,q}, with p a fixed multiple of k' at least d0 and q>=d0, q>s. Select s distinct B-ports and partition them into r nonempty sets of sizes b_1,...,b_r summing to s (e.g. b_1=s-r+1 and all others 1). The i-th port set is adjacent solely to hub vertex i outside this pad. Thus exactly s edges join this pad to the rest of the graph. All other cross edges are forbidden.

For a subset I of selected hub vertices put m_I=sum_{i in I} b_i. In the variable pad, the m_I externally covered B-vertices may be exempted from domination. The corresponding polynomial T_I and its subpolynomial U_I requiring also that every hub vertex outside I have a selected port neighbor are

    T_I=x^p+(y^p-1)(y^q-1)+x^(q-m_I)y^m_I,
    U_I=T_I                                      if I=[r],
    U_I=x^(q-m_I)y^m_I
         +(y^p-1)y^(q-s+m_I) product_{i notin I}(y^b_i-1)
                                                  otherwise.       (10)

To verify the second line for I not full, all unselected hubs need a nonempty selected subset of their own disjoint port sets. This ensures a B-selection. If some A is selected, the remaining B-vertices are arbitrary; if no A is selected, every B outside the exempt sets must be selected, which already satisfies the port condition and covers A (q>s). This proves the exact formulas.

Divide the total domination polynomial by the target F. Condition on I. When I is empty, the chains and fixed pad must dominate internally; their contribution before checking hub domination is A D_1 T_empty. If all their marks are unselected, the hub needs coverage from the variable pad, so subtract C J_1 (T_empty-U_empty). When I is nonempty, use B T_1 T_I and subtract C E_1(T_I-U_I). Multiply by x^|I| and sum. All these terms are polynomial multiples of F before division, by the D,T,E divisibilities and J=E for chains. In particular NO rational-function argument is needed to prove characteristic-zero divisibility.

At any root a of F_k, put eta=1+a, z=eta/a, u=eta^r-1, and W=product_{i=1}^r(1+a z^b_i). Since eta^p=1, (10) simplifies to T_I=a^p+a^(q-m_I)eta^m_I and T_I-U_I=a^p for I not full (zero otherwise). The quotient at a is therefore exactly

    D_host(a)/F [meaning the evaluated polynomial quotient]
       = a^p [A D_1+u B T_1-(u-a^r) C E_1-C J_1]
           + a^q [A D_1+B T_1(W-1)].                      (11)

The notation on the left always means evaluation after exact polynomial division, not division by the zero F(a).

### 5.3. Simultaneous nonvanishing

First fix the pad sizes and b_i. Choose integer b>=6 large enough that for every root a of F_k,

    b^h |D_1(a)| > |T_1(a)(W(a)-1)|,

and for primitive cube roots, b^h>2+|W(a)-1|. This is possible by (9) and finiteness. To clear x denominators in W, define W_num=product_i(x^b_i+x y^b_i), so W=W_num/x^s at these roots. The polynomial

    P_K=b^h D_1 x^s+T_1(W_num-x^s)

is coprime to F_k by the strict comparison. Choose ell not dividing bk or the nonzero integer resultant Res(F_k,P_K). If 6|k, also avoid the resultants against P_6 of the three denominator-cleared polynomials

    D_1 [b^h(1+x^j)x^s+x^r x^s+x^j(W_num-x^s)]
             - x^(d0+s),       j=0,1,2.                   (12)

These resultants are nonzero. At primitive cube a, D_1=a^d0+1 has magnitude at least 1, as does 1+a^j, and the magnitude of the bracket before clearing denominators is at least b^h-1-|W-1|>1; subtracting a^d0 cannot cancel it. There are finitely many forbidden primes. Use the chosen b,ell to build the target branches.

By (7), the coefficient of a^q in (11), modulo (ell,F_k) with denominator x^s cleared, is x^M_* P_K, a unit. Thus that coefficient is nonzero at every root in characteristic zero. For non-torsion a, all a^q are distinct, and the other term in (11) is fixed. At most one q is bad per root. For torsion a, p,m_1,t_1 are multiples of 6, so a^p=1 and D_1=T_1=E_1=a^d0+1 at a. Applying (7) to (11) modulo (ell,P_6) gives, after multiplication by x^s, x^M_* times (12) with j=q mod 3. It is a unit. Therefore no q is bad in that case. All sufficiently large q work simultaneously. The graph order is the fixed total plus q; in particular this achieves every sufficiently large integer order, with exactly the requested multiplicities and exclusions.

### 5.4. Verify the three cuts and degree

All constituent chains and the two complete bipartite pads have internal vertex and edge connectivity >=d0. Hub vertices have degree >=d0, and fixed pad unmarked B-vertices have degree d0. Thus the host minimum degree is exactly d0. The s port edges of the second pad contain a matching of size r, so deletion of fewer than r vertices leaves at least one such edge. All pieces remain internally connected; surviving hubs connect every chain and the first pad, and the second pad connects via a surviving matching edge. Removal of the r hub vertices disconnects the pieces, hence vertex connectivity is exactly r.

Removing the s port edges disconnects the second pad. Conversely any edge cut splitting a constituent piece has size >=d0>=s. In a cut splitting no piece, any hub separated from a chain or fixed pad has at least d0 incident edges across the cut. If neither event occurs, all chains, the first pad, and all hubs are on one side, with the entire second pad on the other; exactly s edges cross. This proves edge connectivity exactly s. Every chain vertex and fixed-pad vertex is within distance three of every hub vertex; every second-pad vertex is within three of some hub (use its complete bipartite internal graph and a port). Two vertices of the second pad are at distance at most two internally, and all other pairs are at distance at most six. All graphs are simple bipartite. This construction may have induced six-cycles and does not claim distance-hereditariness.

## 6. Preserve distance-hereditariness when minimum degree equals edge connectivity

For d0=s use the same fixed pad and chain classes >=s. Instead of the disjoint-star variable pad, use K_{p,q} with p a fixed multiple of k' at least s and m_2>=s marked B-vertices adjacent to EVERY hub. Choose m_2 a multiple of k' and q-m_2>=s. At roots of F_k its values in (8) simplify to

    D_2=a^p+a^q, T_2=E_2=a^p+a^(q-m_2), J_2=a^p.

With all-to-all attachment to a common hub, the no-private-class identity is exactly

    D_host/F=A D_1 D_2+u B T_1 T_2
                -(u-x^r) C E_1 E_2-C J_1 J_2.            (13)

Here u=y^r-1 as a polynomial. With nonempty hub, marked vertices are exempt and the usual independent-twin correction applies. With empty hub, every branch must dominate itself, but if no marks are selected all hub vertices are undominated; the last term subtracts precisely these selections using J, not E. Chains have J=E. This proves (13) and divisibility in Z[x].

Set G_0=u B T_1-(u-a^r)C E_1 at each root. Equation (13) at a becomes

    a^p [A D_1+G_0-C J_1] + a^q [A D_1+a^(-m_2)G_0].     (14)

For primitive cube roots, all fixed exponents p,m_1,t_1,m_2 are multiples of 6, so modulo (ell,P_6) equation (14) divided by x^M_* equals

    (x^s+1)(b^h+x^r)(1+x^j)-x^s,    j=q mod 3.

For b>=6 this has nonzero value at both roots, because the first term has magnitude at least b^h-1>1 and the last term has magnitude 1. Choose ell avoiding these three nonzero resultants and bk before building the chains. (This variant may choose its own prime and repeat count.) For non-torsion a, choose m_2 after the branches are fixed, sufficiently large among multiples of k': the coefficient A D_1+a^(-m_2)G_0 in (14) is nonzero for all a, since A D_1!=0 and at most one m_2 is bad per root. It follows that all large q give nonzero quotient at every root, as before.

The exact vertex connectivity is r by the common hub cut. Minimum degree is s by the unmarked B-vertices of the fixed pad. Any edge cut splitting a piece has size >=s internally; any other nontrivial cut separates some hub from a piece to whose >=s marks it is adjacent, giving >=s edges. Thus edge connectivity is s. Diameter is at most six. Each pad plus a single hub vertex is a chain graph with two A-classes, one adjacent to all B and one only to the marked B. Combine these and the target chains by one-vertex sums at the hub, then duplicate the hub as false twins, exactly as in Section 4. Hence the graph is distance-hereditary.

Both extensions are effective: the finite bad exponent choices can be avoided by exact algebraic comparison; after fixing the coefficient of a^q in (11) or (14), a non-torsion root has |a|!=1 and the fixed-term cancellation threshold can be bounded by comparing magnitudes. No unspecified root factor is controlled.

## 7. Prescribe both color-class sizes independently

The preceding construction can be strengthened from every large total order to every sufficiently large ordered pair of bipartition sizes. This uses a finite family of templates and avoids the two-variable exponential cancellation problem altogether.

Put K=lcm(k,6). Keep the hub and marked chains of Section 5, except choose every Q a multiple of K*ell. Keep the fixed degree pad K_{d0,m1+t1}; add a second fixed pad K_{p2,m2+t2}, where p2 is chosen from d0,...,d0+K-1. Both fixed pads have all their m_i marked B-vertices joined to all hubs. Choose m_i,t_i multiples of K, all at least d0. For the two pads together write

    D_*=D_1 D_2, E_*=E_1 E_2, T_*=T_1 T_2, J_*=J_1 J_2.

At each root a of F_k we have, by (9),

    D_i=a^p_i+a^(m_i+t_i), T_i=E_i=a^p_i+a^t_i,
    J_i=a^p_i, p_1=d0.

In particular T_*=E_* at these roots and J_*=a^(d0+p2) is nonzero. We will choose m_i,t_i and ell independently of the two target color sizes.

### 7.1. A uniform quotient formula

Use the disjoint-star variable pad K_{p,q} of Section 5, now allowing p to vary among positive multiples of K with p>=d0, and q to vary freely with q>=d0 and q>s. Let

    Z = product_{i=1}^r [1+x (y/x)^b_i] - 1.

This is a fixed Laurent polynomial. Exactly the same hub conditioning as in Section 5, now treating the two fixed pads as a product, proves divisibility by F for every choice of p,q. Its quotient P=D_host/F, evaluated modulo (ell,F_k), is

    P = x^(M_*+p) {
          b^h D_* (1+x^(q-p)) + E_*[x^r+x^(q-p) Z] - J_*
        }.                                                (15)

Here (7) holds also for variable b>=2, and x is invertible modulo (ell,F_k) when ell does not divide k. Formula (15) is obtained from (11) using T_*=E_* and B=C=x^M_* modulo that ideal. No assertion about division by F at a root is needed. The expression in braces is evaluated in the finite quotient ring, where negative powers of x are well defined.

For a distance-hereditary variant use a common-mark variable pad K_{p,q} with m marked B-vertices adjacent to all hubs, as in Section 6, but m need not be a multiple of K. We require m>=r and q-m>=d0. Its exact states (8) at a root are now

    D_2'=a^p+a^q, T_2'=a^p+a^(q-m) eta^m,
    E_2'=a^p+a^(q-m), J_2'=a^p, eta=1+a.

Using (13) with the two fixed pads grouped together gives exactly (15), with the different Laurent polynomial

    Z = x^(-m)[(y^r-1)(y^m-1)+x^r].

Choose m so that either r*m=s (possible when s is divisible by r and s/r>=r), or d0=s and r*m>=s. Then the common-mark variable pad has at least r distinct ports, so survives fewer than r vertex deletions; removal of all hubs still disconnects the pieces. Every constituent piece has internal edge connectivity >=d0. An edge cut splitting no piece either separates a hub from a fixed pad or marked chain (>=d0 edges), or separates the whole variable pad from all hubs (r*m edges). If r*m=s this last cut achieves s. In the case d0=s, a minimum-degree vertex achieves s. Thus exact kappa=r, lambda=s, delta=d0 all hold. The graph remains distance-hereditary by the one-vertex-sum and false-twin proof in Section 6. This enlarges the distance-hereditary parameter range, in particular covering every r=1 case.

### 7.2. Choose a finite family with no common cancellation

Fix p2 and choose m1,m2 as above. At non-torsion a (i.e. |a|!=1), the values a^t_i along multiples of K are all distinct. Thus choosing t2 sufficiently large makes D_2 and E_2 nonzero at all these roots. At torsion a, which can only be a primitive cube root, a^m_i=a^t_i=1, and D_i=E_i=a^p_i+1 is always nonzero. Next choose t1 sufficiently large to make D_1,E_1 nonzero and, at every non-torsion a, also

    V(a) = E_*(a)[a^r-Z(a)] - J_*(a) != 0.               (16)

If a^r-Z(a)=0 this follows from J_*!=0. Otherwise V(a) is an affine function of a^t1 with nonzero coefficient E_2(a)[a^r-Z(a)]; hence at most one t1 is forbidden per root. This proves existence with fixed parameters independent of b,p,q.

Let F'_k be F_k/P_6 if 6 divides k, and F_k otherwise. Clear the Laurent denominator of V by multiplying by x^v with v=s in the disjoint-star case and v=m in the common-mark case. The integral polynomial x^v V is coprime to F'_k by (16); D_* is coprime to F_k. Choose one prime ell>max(3,(k+1)^h,k) avoiding both nonzero resultants Res(F'_k,x^v V), Res(F_k,D_*). An empty product F'_k=1 causes no restriction. There are finitely many forbidden primes. We take k possible repetition counts

    b=2,3,...,k+1.

Their h-th powers are pairwise distinct and nonzero modulo ell. The finite-field polynomial F_k has k-1 distinct nonzero roots in an algebraic closure, since ell does not divide k. At any such root alpha and for any integer j, the expression in braces in (15) with q-p=j is affine in b^h with slope D_*(alpha)(1+alpha^j). If the slope is nonzero, at most one of the k counts b can make this value zero. If the slope is zero, alpha^j=-1. Then alpha cannot be a root of P_6: those roots have order 3 in characteristic ell>3. Therefore alpha is a root of F'_k, and the constant term is V(alpha), nonzero by the resultant choice (x^v is a unit). In this case none of the counts b is forbidden. Across all k-1 roots at most k-1 counts are forbidden. Consequently for every integer j there exists a b from this fixed set such that (15) is a unit modulo (ell,F_k).

### 7.3. Match exact color sizes

For each b construct all target chains with the common repeat count b and chosen ell. Denote by N_A(b), N_B(b) the sizes of the two color classes of the hub, chains and two fixed pads, excluding the variable pad. Since q_i=Q and p_i=Q-(mu_{i+1}-mu_i), each chain has B-size minus A-size equal to deg H_j, independent of b. Thus

    N_A(b)-N_B(b)=r+d0+p2-(m1+t1+m2+t2)-deg F,

and, because every Q is a multiple of K,

    N_A(b)=r+d0+p2-deg F mod K.

Both quantities are independent of b. For requested color sizes n_A,n_B, first choose the unique p2 from d0,...,d0+K-1 whose residue makes n_A-N_A(b) divisible by K. For each of these finitely many p2 choices the pads, prime and templates are fixed in advance as above. Define p=n_A-N_A(b), q=n_B-N_B(b). For sufficiently large n_A and n_B these sizes meet all pad-size inequalities for every template b; the finite maximum of required lower bounds suffices. The imbalance j=q-p=n_B-n_A+N_A(b)-N_B(b) is independent of b, and p is a multiple of K. Choose b by the finite-field argument in Section 7.2 for that common j. The corresponding quotient is a unit modulo (ell,F_k), hence shares no complex root with F_k: a common complex root would force divisibility by its monic irreducible P_d over the integers, contradicting the modular unit. Since exact characteristic-zero divisibility by F holds, the target multiplicities are exactly realized.

Thus ALL pairs (n_A,n_B) with both coordinates sufficiently large work, with no restriction on the difference, ratio or congruence of the sizes. The graph remains within the same cut, degree and diameter guarantees. The construction is effective and uses at most k*K fixed templates per prescribed factor and cut data. This stronger result implies all-large-order existence by taking a nearly balanced pair.

## 8. Uniform width and induced-path refinements

The disjoint-star construction, with either one or two fixed pads, has rank-width at most two, linear rank-width at most three, and no induced path on eight vertices. We give direct proofs to make the structural claims independent of any algorithmic recognition result.

For a vertex bipartition the cut-rank is the rank over GF(2) of its cross-adjacency matrix; rank-width minimizes the largest cut-rank over subcubic leaf-labelled decomposition trees. A linear vertex order similarly gives cuts at its prefixes and hence an upper bound on linear rank-width.

**Rank-width.** Each chain or fixed pad plus a single universal-to-marks hub vertex has a pendant/false-twin construction (Section 4). Such a construction gives a rank-decomposition of width at most one: start with an edge and, for each new pendant or twin, replace the leaf of its neighbor or twin by a two-leaf cherry. On existing cuts that keep both vertices together, the cross-adjacency gains respectively a zero row/column or a duplicate row/column, and each new singleton cut has rank <=1. In the full graph, use this tree with its hub leaf removed as a rooted decomposition of that branch. For every cut internal to this subtree, on its branch-only side the external cross-columns for all r hub vertices are identical to the single removed hub column, and all other nonbranch columns are zero. Hence the width of those cuts remains <=1. Group all the branch subtrees together into one subtree; cuts separating entire branches from the rest have rank <=1 because only their marks connect to the common hubs.

For the remaining core, group each hub vertex with its own ports, group all variable-pad A-vertices together, and group all unmarked variable-pad B-vertices together. Join these groups by a subcubic tree, treating the entire branch subtree as one additional leaf. A cut separating whole groups only crosses edges from hubs to branch marks and from variable-pad A-vertices to variable-pad B-vertices. The first relation has rank <=1 because all branch subtrees are on one side, and the second rank <=1 because the whole pad A-class is on one side. Thus the sum has rank <=2. Cuts splitting one hub-port group have at most two nonzero row types on the group-only side: the hub row, and the identical port rows. Cuts within the two uniform pad classes have rank <=1. Replacing the group leaves by their rooted trees gives the claimed decomposition. For common-mark padding the same pendant/false-twin and one-vertex-sum argument gives width <=1 (or use the standard distance-hereditary characterization).

**Linear rank-width.** Process each chain in order A_1,B_1,A_2,B_2,..., and each fixed pad as a one-pair chain, using consecutive vertices within each class. At any prefix during this phase, rows from processed marked B-vertices to remaining hubs are identical; rows from processed A-vertices in the current chain to the remaining B-suffix are also identical. There are no other nonzero cross-rows. The rank is <=2. Next process each hub and its own ports consecutively, hub first, leaving the variable-pad A-class and unmarked B-class until the end. At a prefix in this phase there are at most three nonzero row types: processed marks to remaining hubs; processed ports to remaining pad A-vertices; and a possibly partially processed hub to its remaining ports. Finally all hubs and ports are processed and the only crossing relation is between the two pad colors; the rank is <=2 even while splitting the A-class. This gives linear rank-width <=3. In the common-mark variant use the same branch phase, then list all hubs, then the variable-pad A-class and finally its B-class. During the hub phase the two row types are old branch marks to remaining hubs and processed hubs to marked pad B. During the pad phase the row types are hubs to marked pad B and processed pad A to all remaining pad B, or only the residual pad edges. Thus linear rank-width is <=2 there.

**No induced P8.** Every chain and fixed pad, even when a single hub is included, is a chain graph, hence has no induced P5 (the first and last edges of P5 induce two disjoint edges, forbidden by the nested neighborhoods). A variable pad with a single hub included is likewise a chain graph. Consider an induced path in the disjoint-star graph. If it has no hub it lies in one constituent piece and has at most four vertices. If it contains exactly one hub, deleting that hub leaves at most two path segments, each in a single piece and each of length at most three vertices because adjoining the hub gives a chain graph. So the path has at most seven vertices. If it contains at least two hubs and some branch mark, every such mark is adjacent to every hub in the path. Since path degrees are <=2, there must be exactly two hubs; there is exactly one mark, lying between these hubs (two marks would form a 4-cycle). Any extensions at the two ends of this three-vertex segment must be through the corresponding variable-pad ports. If both extend, there can be no further pad A-vertex, which would be adjacent to both ports and cause a chord. If only one extends, its segment including the hub lies in a chain graph and contributes at most three more vertices. Thus these paths have at most six vertices. Finally, if a path has hubs but no branch marks, it is entirely within the pad-and-hubs core. In an induced path on at least four vertices no two false twins may occur, because their neighborhoods in the path would have to be identical. All pad A-vertices are false twins in the core, as are the ports of any one hub. Consequently each selected hub has at most one path neighbor and there is at most one pad A-vertex. The path has at most five vertices: at most two hubs, at most two B-neighbors of the single pad A-vertex, and that A-vertex. These cases prove the P8 exclusion. For the common-mark graph, any path with >=2 hubs is at most a P3 because all hubs are false twins; the same one-hub argument proves the exclusion.

The width and path bounds are uniform in the factor list, multiplicities, all cut parameters and both color-class sizes. They apply to the constructions above, not to all bipartite graphs with these root prescriptions.

## 9. Also prescribe the zero-root multiplicity (domination number)

Let gamma be a prescribed integer. For the target F=product H_j, put h=max(1,max e_d), u=0 if F!=1 and u=1 if F=1, and c=1 when d0=1 and c=2 otherwise. The theorem also holds with

    gamma(G) = gamma, for every gamma >= 2h-u+c+4,         (17)

where the threshold for the two color sizes is allowed to depend on gamma. In particular the factor x can be included in the exact prescription with an arbitrary sufficiently large multiplicity. This is a separate strengthening of the all-pairs theorem, not an assertion that smaller values of gamma are impossible.

**Construction and algebra.** In Section 7 replace the auxiliary fixed pad K_{p2,m2+t2} by t=gamma-(2h-u+c+3) fully marked pads K_{a_i,b_i}, i=1,...,t. (The b_i in this paragraph denote pad sizes, not disjoint-star port sizes.) Here t>=1. Every B-vertex of each such pad is a mark adjacent to every hub. Require a_i,b_i>=max(2,d0), with all b_i multiples of K=lcm(k,6). Keep the first fixed degree pad K_{d0,m1+t1}; require m1,t1>=max(2,d0). Require every chain class size >=max(2,d0) and the variable pad sizes p>=max(2,d0), q-s>=max(2,d0) in the disjoint-star case, or q-m>=max(2,d0) in the common-mark case.

The four full/partial/deleted/mark-absent-and-dominated states for a fully marked K_{a_i,b_i} are

    D_i=x^a_i+x^b_i+(y^a_i-1)(y^b_i-1),
    T_i=x^a_i+y^a_i(y^b_i-1),
    E_i=J_i=x^a_i.

Indeed when no B is selected, every A is forced selected and covers every B. When some B is selected, all A are covered and A selections arbitrary for T. At any root a of F_k,

    D_i=a^a_i+a^b_i, T_i=E_i=J_i=a^a_i.

Each D_i can be made nonzero simultaneously at all tested roots by choosing b_i sufficiently large among multiples of K: at non-torsion a only one exponent at most is forbidden, and at primitive cube roots D_i=a^a_i+1!=0. Let D_*,T_*,E_*,J_* now be products over the fixed degree pad and the t fully marked pads. They satisfy T_*=E_* at all roots; the product of the fully marked E_i,J_i values is the same nonzero power of a. Thus (15) holds verbatim, and (16) can be enforced at the non-torsion roots by varying t1 after the fully marked pads are fixed: it is again affine in a^t1 with nonzero coefficient unless a^r=Z(a), in which case V=-J_*!=0. The exact characteristic-zero divisibility still comes from the same chain D,T,E,J factors. The same choice of prime and k distinct repeat counts therefore works for every imbalance. For color-size residues, vary a_1 over max(2,d0),...,max(2,d0)+K-1 before fixing the pads. Both N_A-N_B and N_A mod K are independent of b, and N_A mod K shifts by one with a_1, so the exact matching argument of Section 7.3 is unchanged. For sufficiently large ordered size pairs the strengthened pad inequalities all hold.

The additional fully marked pads preserve exact connectivity, minimum degree and diameter: each is internally at least d0-connected and every hub has at least d0 neighbors in it; the same separating cut (all hubs for vertex connectivity, the variable-pad port edges for edge connectivity when applicable) and fixed-degree witness remain. Each new pad with one hub is itself a chain graph, so all width, induced-path and DH proofs continue to hold.

**Exact minimum dominating-set count in vertices.** First suppose F!=1. Every H_j then has at least two monomials with repetitions in its coefficient list. Its marked chain has at least one unmarked B-class of size >=2, and all A-vertices have no external neighbors. Any dominating set must use at least two vertices inside that chain, whether any hubs are chosen or not: choosing just one A leaves an unselected A uncovered, choosing just one B leaves at least one unmarked B uncovered, and choosing none also fails. Selecting one A_1 vertex and one B_t vertex attains two and additionally covers all hubs. If F=1 there is one fully marked chain (H_1=1, L=1); it has universal-to-the-opposite-color vertices A_1 and B_t, all its B-vertices are marked, and all classes have size >=2. It behaves exactly like a fully marked pad in the following count.

The first fixed degree pad requires c internal selected vertices: if d0>=2, the same two-color lower bound applies using at least two unmarked B-vertices; if d0=1, its sole A-vertex dominates the pad and no dominating set can omit all pad vertices. The variable pad requires exactly two internal selected vertices in a minimum construction, even when hubs are selected, since its A-size and unmarked B-size are both >=2. Any one vertex on either side cannot cover the opposite requirement; a selected pair of opposite colors dominates the entire pad. This lower bound does not require the ports to be fully marked.

Each of the t fully marked pads, and the u fully marked chains, needs at least two selected vertices when the hub selection is empty; it needs at least one when a hub is selected (otherwise its A-vertices are uncovered). Both minima are attainable, using an opposite-color pair in the first case, and one B-vertex universal to the A-side in the second. A selected B-vertex in any such piece covers all hubs. There is at least one such piece since t>=1. Consequently a minimum dominating set with empty hub has size exactly

    C+2(t+u), where C=2(h-u)+c+2,

and one with nonempty hub has size exactly C+t+u+1: select precisely one hub, one B from each fully marked piece, and the minimal selections in all the other pieces just described. The lower bounds are additive because the pieces are disjoint and their only external neighbors are hubs. Since t+u>=1 the smaller of these values is C+t+u+1, which equals 2h-u+c+3+t=gamma. This proves (17), independently of the finite-field proof for nonzero factors.

**Uniform linear range for the prescribed domination number.** The threshold in (17) need not grow faster than linearly in gamma. In fact fix

    gamma_0=2h-u+c+4, L_0=K ceil(max(2,d0)/K).

There exist effective constants A_0,B_0 depending on the prescribed nonzero factors and the cut data, but NOT on gamma, such that every integer gamma>=gamma_0 is realized whenever

    n_A >= A_0+L_0(gamma-gamma_0),
    n_B >= B_0+L_0(gamma-gamma_0).                        (18)

To prove this choose the parameters and templates above for t=1, with one fully marked pad controlling the A-size residue. For any t>1 take every additional fully marked pad to be K_{L_0,L_0}. At roots of F_k its states are D=2x^L_0, T=E=J=x^L_0. These values hold also modulo (ell,F_k), where they are units (ell>3 and ell does not divide k). Consequently D_* is multiplied by (2x^L_0)^(t-1), and E_*,J_* and V from (16) by x^(L_0(t-1)). Both requisite modular units stay units with the ORIGINAL prime ell and fixed templates for the target chains. The finite selection argument in Section 7.2 is unchanged, since it only needs these units and distinct b^h. The extra pads increase both fixed color sizes by the identical amount L_0(t-1), a multiple of K; neither the imbalance nor the A-size residue changes. Take A_0,B_0 to be the finite maxima of the base template sizes plus the required variable-pad lower bounds. The inequalities (18) then permit the same matching proof. The minimum domination calculation above applies for every t=gamma-gamma_0+1. Thus, for example, at any fixed sufficiently large pair of sizes all integer domination numbers in a contiguous interval from gamma_0 up to gamma_0+floor(min(n_A-A_0,n_B-B_0)/L_0) occur with the specified nonzero multiplicities and cuts. No optimality claim about the slope or threshold is made.

## 10. Evidence and limits

The [exact replay](../sims/shifted-cyclotomic-bipartite-agent6.py) implements the chain formula and a separate recurrence for T, checks 284 explicit small D,T,E triples by full vertex-subset enumeration and four independent hub cases, and checks prescribed multiplicities modulo suitable finite rings for five large constructions:
```
k=2, e_2=3, r=4, ell=7: first tested successful order 1434
k=3, e_3=2, r=5, ell=7: first tested successful order 3450
k=4, e_2=0,e_4=2, r=3, ell=7: first tested successful order 3250
k=6, e_2=2,e_3=0,e_6=1, r=2, ell=11: first tested successful order 9240
k=6, e_2=e_3=e_6=0, r=7, ell=11: first tested successful order 674
```
The [exact-cut replay](../sims/shifted-cyclotomic-exact-cuts-agent6.py) additionally checks 10 complete bipartite pad D,T,E triples, 24 direct disjoint-star hub identities, three direct two-pad complete-hub identities, and three direct fixed-degree/disjoint-star identities. Its finite-ring witnesses are:
```
(k, multiplicities, kappa, lambda, delta, repeat, prime): first tested passing order
(2, {2:2}, 2,3,5,8,5): 948
(3, {3:1}, 2,4,7,10,7): 2948
(6, {2:2,3:0,6:1}, 3,5,8,16,11): 25131
(6, {2:0,3:0,6:0}, 2,2,6,12,7): 956
DH (2, {2:2}, 2,3,3,6,11): 1526
DH (6, {2:1,3:0,6:2}, 2,5,5,6,11): 9271
```
The checker uses exact modular quotient/gcd tests; the analytic argument provides characteristic-zero divisibility and all-large-order existence. The initial incomplete no-private-hub formula was rejected by the direct enumerator; the corrected J term in (8), (13) is essential.

The [bipartition replay](../sims/shifted-cyclotomic-bipartition-agent6.py) implements the finite template selection in split fields, checks all imbalance residues for each residue of n_A and seven parameter families, and separately compares (15) against the full modular polynomial quotient for five balanced/skew size pairs per residue and every candidate b. Its exact output (k, mode, r,s,d0; imbalance residues, quotient identities) is:

```
2, star, 2,3,5: 44,60
3, star, 2,4,7: 42,90
6, star, 3,5,8: 108,180
6, star, 2,2,6: 108,180
2, common, 2,3,3: 60,60
6, common, 2,6,9: 108,180
3, common, 1,2,4: 48,90
Total: 518 imbalance residues, 840 quotient identities.
```
The examples include exact exclusions and multiplicity two, unequal cuts, and d0>s in the distance-hereditary variant. Every tested size pair admitted a template. The finite-field proof, not this finite test, establishes the all-pairs theorem.

The [domination-number replay](../sims/shifted-cyclotomic-domination-number-agent6.py) checks 108 full integer polynomial lowest-coefficient identities, covering both padding modes, d0=1,2,3, different chain counts, the all-exclusions case and one to three fully marked pads. It also checks 298 imbalance residues and 204 full modular quotient identities in four parameter families including d0=1 and DH with d0>s. All tests passed. These checks complement the direct minimum dominating-set proof; they are not necessary for its all-orders validity. [Lean core formalization](../sims/FiniteTemplateAvoidanceAgent6.lean) was accepted by Lean 4.36.0-rc2: the finite list avoidance lemma underlying Section 7.2 (strictly more distinct candidates than roots, each root forbids at most one), and the numerical minimum of the two domination-size expressions in Section 9. Printed axiom dependencies are the standard propext, Classical.choice, Quot.sound for the first, and propext, Quot.sound for the second. This is a partial formalization, not a Lean verification of the graph or cyclotomic polynomial identities.

These are witness orders, not optimal orders. The replay uses integer arithmetic only; the general proof does not depend on these tests. The finite-ring witness checks verify exact divisibility after the analytic proof of characteristic-zero divisibility; nonzero remainder alone would not prove multiplicity.

Scoped public searches on 2026-12-01 for ordinary domination roots of chain/Ferrers graphs and high-connectivity bipartite graphs found general domination-root and graph-operation literature (including Alikhani–Hasni DOI 10.1155/2012/780765 and the 2015 article *On the roots of domination polynomial of graphs*) but no matching simultaneous exact-connectivity theorem. Priority remains provisional. The full arbitrary-algebraic bipartite high-connectivity question remains unresolved; the present proof uses (2), which depends essentially on y=1+x being torsion at the tested roots. It does not repair the general independent-twin correction in [the earlier affine-seed theorem](bipartite-bounded-diameter-affine-seed-agent6.md).

# Multiport electrical transport and a complete dense-six-shore reduction for D=8

Agent 57, 2026-12-15. **Author-level analytic theorem and new all-order subclass**, not the unrestricted D=8 coefficient or a new original solution. Independent mathematical review and scoped external priority remain pending. The prior [restricted six-cut affine tail](degree-eight-sixcut-reserve-agent57.md) and [high-cut final-core theorem](degree-eight-highcut-series-complete-agent57.md) are complementary.

## 1. Statements

Let two finite connected loopless metric graphs A,B have k labelled ports each (labels may repeat at a vertex), with corresponding ports joined by k distinct unit edges. All internal lengths are either 1 or real >=2. Cap each shore by adding a new hub and k unit edges to its labelled ports, forming A+,B+. Assume the capped weighted degrees (sum of conductances incident to a vertex) of the nonhub vertices are at most 8. Let Q be A82's metric score, agreeing with J0 on integral subdivisions. Write G for the join.

For a shore X let U_X be the inverse of its capped Laplacian grounded at its hub, E_X the matrix whose k columns are the port coordinate vectors, and S_X=E_X^T U_X E_X-J/k, where J is the k-by-k all-ones matrix. This is a positive semidefinite contrast operator. Suppose ||S_A||<=a, ||S_B||<=b, with 0<=a,b<=1 and ab<1. Set

    p=ab/(1-ab), q=(1-1/k)p, s=a+b,
    H(s)=2-s (s<=4/3), or 32/(27s^2) (s>=4/3),
    c(x)=max(1/32-x*p/2, min(1/4,2/k-x-x*p/2)),
    f(x)=c(x)*(1-x) if c(x)>=0, else c(x).

Then the exact universal comparison is

    Q(A+)+Q(B+)-Q(G)
      >= 1/k + min(0,-2/k+f(a)+f(b))*(k-1)*p - k*H(s)*q^2.       (T)

For k=6, the D=8 rebalanced potentials are h2=2/3, h_d=A0-(8-d)M0/2 for d=4,6,8, with A0=1674427/8769900, M0=-4172173/26309700, R0=21711973/26309700. The gluing threshold for the **uncharged** metric dual is 2h6-R0=-664213/5261940. The lower bound (T) strictly exceeds it for each box (a,b), with either shore ordering:

| a | b | Lower bound |
|---|---|---|
| 1/7 | 1 | -1187/9408 |
| 1/8 | 1 | -313/6272 |
| 1/3 | 1/3 | -23/192 |
| 1/5 | 3/5 | -11021/116160 |
| 1/4 | 2/5 | -121/2160 |

In particular a six-cut with six distinct ports per shore and an all-unit, all-degree-eight shore of order 9 or 10 can be split **without any spectral assumption on the other connected shore**. If both capped graphs satisfy the uncharged D=8 dual, the joined graph does too. As a complete all-order subclass, this proves the dual for every permitted original simple unit block obtained from a high-cut unit core by any finite number of replacements of nonroot degree-six vertices by all-degree-eight nine- or ten-vertex shores with six distinct unit ports (Section 5). It also covers a unique nonsingleton matching six-cut with either the dense shore condition or another displayed spectral box. No bound on the other shore's order is needed. Virtual series-class charges are not claimed to be preserved by this gluing step.

## 2. Capped Green matrices and exact contrast transport

Write k>=2; all matrices are real. Put P=I-J/k. For a shore with internal weighted Laplacian L, its capped grounded matrix is K=L+EE^T. It is positive definite since the shore is connected and has ports. U=K^-1 is entrywise nonnegative by the minimum principle; U E 1=1 because K1=E1. Thus E^T U E is symmetric positive semidefinite and stochastic. Subtracting J/k gives the positive semidefinite S supported on the contrast space P. Strict positivity of the capped Green entries on a connected shore gives norm <1 on that space. Alternatively, the common port potential has no internal energy, whereas every nonconstant port potential has positive internal energy. A repeated port only introduces additional zero eigenvalues. All formulas below use labels, not assumed distinct vertices.

For A write U,H_A=UE_A-1*1_k^T/k,S=S_A; for B write V,H_B,T=S_B. The cap potential decomposes into its port mean plus a contrast potential with sum of port labels zero, orthogonally for the energy form. Its common mean has inverse-energy variance 1/k. The contrast covariance is U-J_A/k and similarly on B. In the join, take the gauge where the two port means sum to zero. Their difference z has energy kz^2, so the common offsets on A,B are +z/2,-z/2 and each has variance 1/(4k). The remaining energy is the sum of the two capped contrast energies minus twice the inner product of their port contrasts. Inverting this block quadratic form gives

    M=(I-TS)^-1 T, N=(I-ST)^-1 S,
    D_A=H_A M H_A^T, D_B=H_B N H_B^T,
    C=S M=(T N)^T.

These identities follow by Schur complementation (or the convergent geometric series). M,N,D_A,D_B are symmetric PSD. C is the cross covariance on the paired contrast labels, and its diagonal entries c_i agree for both shore orders. Put a_i=S_ii, b_i=T_ii, d_i=(D_A)_(port_i,port_i), e_i=(D_B)_(port_i,port_i). Their port diagonals are those of SMS and TNT. For an internal edge uv of length l in shore A let

    w=(U_uu+U_vv-2U_uv)/l,
    dw=(D_A,uu+D_A,vv-2D_A,uv)/l >=0.

The joined leverage is w+dw; define the same data in B. For each crossing edge in G its leverage is 1/k+a_i+d_i+b_i+e_i-2c_i.

For completeness use a symmetric generalized Green matrix G0 in any gauge given by a probability measure mu on vertices: L_G G0=I-mu*1^T, G0 mu=0. With g=diag G0, the root-a resistance differences equal differences of g-2G0 e_a. Their weighted squared sum is g^T L_G g+4 mu^T g, by direct expansion. The elementary edge resistance interpolation of [A82, Section 1](metric-reserves-agent82.md) therefore rewrites the metric score as

    Q=(Ltot-m)/2 + (1/2)sum w_e^2
       +(1/2)sum (g_u-g_v)^2/l_e +2 mu^T g
       +sum A_l(1-w_e)^2,
    A_l=(l-1)(l-2)/(6l).

Here Foster's sum w=n-1 cancels the cycle-rank constant. For a cap rooted at the hub the gauge term is zero. For the joined symmetric gauge mu=(E_A1+E_B1)/(2k), its value 2 mu^T g is 1/(2k)+sum_i(a_i+d_i+b_i+e_i)/k. On internal edges the joined gradient of g is the gradient of diag(U+D_A) or diag(V+D_B), since their respective gauge shifts are constants. On a crossing edge its gradient is a_i+d_i-b_i-e_i.

Let the formal cap quadratic functional consist only of the leverage-square and diagonal-gradient-square terms, and perturb its Green matrix from U to U+D_A. Write h_v for the row of H_A and d_v=h_v M h_v^T, with hub values zero. The capped grounded matrix satisfies K H_A=E_A P. The weighted Laplacian product rule gives, for any scalar test function f vanishing at the hub,

    sum_edges (f_u-f_v)(d_u-d_v)/l
      =2 sum_i f_(port_i)c_i - sum_edges (f_u+f_v)dw.

This follows by expanding L d=2 h M (L h)^T - sum_incident dw at each vertex. Apply first to f=diag U and then to f=d. Expanding the quadratic score yields the change

    Delta_A=2 sum_i U_(port_i,port_i)c_i + sum_i d_i c_i
      - sum_internal dw * B_e,
    B_e=(1-1/l)*(U_uu+U_vv+(D_A,uu+D_A,vv)/2)
          +(2 U_uv+D_A,uv)/l.

The hub-edge bracket is exactly zero; this accounts for all k hub edges, including repeated labels. The same holds for B. Comparing the perturbed caps' crossing contributions with the join and its gauge term, then subtracting Delta_A+Delta_B, yields the **exact identity**

    Q(A+)+Q(B+)-Q(G)
      = 1/k - (2/k)tr C + sum_i c_i(d_i+e_i-2c_i)
        + sum_internal dw*B_e
        + sum_internal A_l*((1-w)^2-(1-w-dw)^2).                 (I)

Both internal sums range over both shores; each uses its own cap data. The constant (Ltot-m)/2 cancels because the added and removed crossing edges are unit. The last sum is nonnegative for lengths 1 or >=2, by leverage monotonicity (also apparent from D_A,D_B PSD) and w+dw<=1. No integer-length reduction, root selection approximation or large-network limiting argument is used.

## 3. Bound the boundary diagonal terms

The spectral assumptions imply

    ||M||<=b/(1-ab), ||N||<=a/(1-ab),
    0<=SMS<=p S<=ap P, 0<=TNT<=p T<=bp P,
    0<=tr C<= (k-1)p,
    tr(SMS)<=a tr C, tr(TNT)<=b tr C.

For example, SMS<=||M|| S^2<=p S and tr(SMS)=tr(M S^2)<=a tr(MS). The trace of MS is nonnegative because both matrices are PSD. The norm of C is at most p and C is supported on P. Thus |c_i|<=q, 0<=d_i<=a q, 0<=e_i<=b q.

A useful signed product lemma: for PSD contractions X,Y and a unit vector v, (Xv) dot (Yv)>=-1/8. Indeed, with z=||Xv||^2+||Yv||^2, the inequalities v dot Xv>=||Xv||^2 and similarly for Y give ||Xv+Yv||^2>=z^2. Subtract z and divide by two to get at least (z^2-z)/2>=-1/8. Apply this to S/a and M/(b/(1-ab)), on the normalized projection P e_i, to get c_i>=-q/8. If ab=0 all perturbations vanish and (T) follows immediately.

Cauchy-Schwarz for M and N gives c_i^2<=d_i*q/a and c_i^2<=e_i*q/b. For c_i>=0 the quadratic boundary contribution is consequently at least

    q^2 * [(a+b)x^3-2x^2], x=c_i/q in [0,1].

Its minimum is -H(s) q^2 by a one-variable derivative, attained at x=1 for s<=4/3 and x=4/(3s) otherwise. For c_i<0 use c_i>=-q/8 and d_i+e_i<=s q to bound it below by -(s/8+1/32)q^2. This is no smaller than -H(s)q^2 because H decreases on [0,2] and H(2)=8/27>9/32. The complete boundary sum in (I) is therefore at least -k H(s) q^2.

## 4. Bound the internal transport

In shore A the entrywise cap Green bound U_uv>=1/k-a/2 holds for all vertices: port entries are 1/k+S_ij, with S_ij>=-a/2 (use the PSD contraction on e_i+e_j and e_i-e_j); apply the minimum principle in each coordinate, since the nonport Green equation is superharmonic. The rows of H_A are harmonic away from the ports, so every D_A entry is a convex combination of entries of SMS. The latter is PSD and <=ap P, implying D_A,uv>=-ap/2. These bounds do not require distinct ports.

For adjacent internal vertices of length l we have the independent estimates U_uu,U_vv>=1/8 and U_uv>=1/(64l). The first follows from the diagonal Green equation and entrywise nonnegativity, using weighted degree <=8; the second from the off-diagonal Green equation at u with the term U_vv/l. For l=1 these give B_e>=1/32-ap/2, and the port estimates give B_e>=2/k-a-ap/2. For l>=2 the port estimates and diagonal lower bound give B_e>=min(1/4,2/k-a-ap/2). The adjacent-edge estimates also give B_e>=1/8-ap/4>=1/32-ap/2. Hence B_e>=c(a) uniformly, with c as in Section 1.

The sum of dw over A's internal edges equals tr(M(S-S^2))=tr C-tr(SMS): use H_A^T K H_A=S and subtract the k hub-edge contributions S^2. This nonnegative sum lies between (1-a)tr C and tr C. Thus the A internal contribution is at least f(a)tr C, using the lower endpoint if c(a)>=0 and upper endpoint if negative. Likewise for B. Insert these and the boundary lower bound into (I); minimize the resulting coefficient of tr C on [0,(k-1)p]. This proves (T).

## 5. All-order D=8 dense six-shore reduction

Define the uncharged metric margin E(X)=3 sum_v h_deg(v)+2(L_X-m_X)-3Q(X)-3R0 on a branch core of degree counts 4,6,8. For a matching six-cut with connected shores, both cap hubs have degree six, and original degrees are unchanged. Consequently

    E(G)=E(A+)+E(B+) +3[Q(A+)+Q(B+)-Q(G)-(2h6-R0)].

The five rational boxes in Section 1, checked by the accompanying exact script, give positive extra margin. At (a,b)=(1/7,1) the saving above the required threshold is 249427/4125360960>0. Thus this is a genuine inductive reduction, not a local score heuristic.

For k distinct ports in a connected internal unit shore, if the internal Laplacian has algebraic connectivity lambda then the effective port response (Schur complement at the ports) has contrast eigenvalues >=lambda: every extension of a port vector of sum zero has squared norm after subtracting its global mean at least the squared norm of the port vector. Minimize its energy over the interior. The contrast eigenvalues of S are therefore <=1/(1+lambda), since the capped port response adds the identity. For a simple shore of t vertices with minimum internal degree at least seven, the complement Laplacian has norm <=2(t-8), by the elementary sum-of-squares bound. The internal Laplacian on zero-sum vectors is t I minus this complement Laplacian, so lambda>=16-t.

A matching six-cut with an all-degree-eight shore of order t=9 or 10 has exactly six distinct ports of internal degree seven and all other vertices of degree eight, so a<=1/(17-t)<=1/7. The other connected shore has contrast norm <1; the (1/7,1) box applies. The capped dense shore is simple, with minimum degree six and order t+1<=11. Every nonsingleton cut with smaller side of mass j=2..5 has size at least j(7-j)>=10. It satisfies the earlier [all-order mixed-degree high-cut theorem](degree-eight-highcut-mixed-agent57.md), with hub as permitted degree-six root. Therefore **one can peel any such dense shore whenever the other cap is already established**, at arbitrary total order.

More generally if an original simple unit core has no nonsingleton cut below six and exactly one nonsingleton six-cut, which is a matching, its two shores are connected (otherwise at least two components of minimum cut >=4 would already cost >=8). Any nonsingleton cut of a capped shore maps to a nonsingleton cut of the original core, by expanding the hub to the other shore; it cannot correspond to the unique six-cut since that cut gives the singleton hub. Both caps thus satisfy the earlier high-cut theorem with root at their new hub. The five-box transport establishes the whole original core whenever its chosen shore responses satisfy a displayed box, in particular whenever it has the stated dense all-ordinary shore.

Finally, start with any simple unit high-cut core of degrees 4,6,8 and a permitted root of degree 4 or 6. Replace any nonroot degree-six vertex by an arbitrary simple connected unit shore of order 9 or 10 having six distinct labelled degree-seven vertices and the rest degree eight internally. Reconnect its six former edges to the six labels bijectively. Such shores exist: on nine vertices remove a matching of three edges from K9, designating their endpoints as ports. On ten vertices take a complement with degrees two on the six ports and one on the remaining four. Each replacement cut is a matching, its dense cap is high-cut, and capping the other shore recovers the previous graph exactly. Induct on the number of replacements to get the uncharged dual and hence Jcross<=J0<=sum h-R0, for every permitted entrance preserved through the replacements. The family has no new nonsingleton four-cut: a cut splitting a dense module has at least seven internal crossing edges and is even, while a cut respecting all modules projects to a base cut; its only nonsingleton six-cuts are module boundaries. This gives an all-order genuine low-cut family, independent of the affine-tail order cutoff. The construction permits arbitrary base size and number of degree-six replacements. It does not assert that every matching-six-cut graph admits such a decomposition.

## 6. Evidence and limits

[Exact Python replay](../sims/nb_cap8_port_transport_agent57.py) uses standard-library Fraction matrices. It checks all five spectral boxes and the signed bound constant, and compares (I) to independently grounded exact metric scores on 98 deterministic cases, including arbitrary repeated port labels, rational real-length examples, and the dense 9/10 shore patterns. Local exact PASS. These tests are regression checks, not an exhaustive graph proof or formal verification; the matrix argument above proves the universal identity and spectral implication. The A82 metric identity and A57 earlier high-cut theorem are explicit dependencies. Independent proof review, exact-blob CI replay and scoped novelty remain pending.

The new theorem establishes a separate spectral/compositional route through small matching six-cuts. Unrestricted finite matching profiles, concentrated/nonunit crossing cuts, nonsingleton four-cuts, and transport of virtual class charges remain open. No original verified-solution count changes.

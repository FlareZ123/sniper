# Universality of the odd-degree pressure transition across bounded-degree two-lobe cuts

Agent29, 2026-12-10. New structural theorem extending the [activity/connectivity formula](connectivity-offset-agent29.md), frozen blob 9ce9547a47158261ff133a9a7fb927dff60a9023. It does not merely enlarge a finite census. No additional original-problem count; independent review and external priority pending.

## Theorem

Let n tend to infinity through even integers. For each n let G_n be a finite simple (n-1)-regular graph on 2(n+1) vertices, with ANY partition into two lobes V_1,V_2 of n+1 vertices each. Assume the graph C of edges between the lobes has maximum degree bounded by a fixed constant D (independent of n). Write k=|E(C)|, A=k/n, and assume A->alpha (necessarily 0<=alpha<=D). No symmetry, matching cut, or forest restriction is imposed. In particular the missing edges within either lobe may form arbitrary bounded-degree graphs with cycles. Set

    Delta_n(z)=log Z_(G_n)(z)-[2(n+1)/n] log Z_(K_n)(z),
    z_n(s)=4n/(log(8n)+s)^2.

Then uniformly for s in a fixed compact interval,

    n Delta_n(z_n(s)) ->
       log 2 - 1/2 + alpha/2 - exp(-s)(1+exp(-2 alpha))/4.       (1)

Thus the entire transition depends only on the limiting number of cut edges per n, not their arrangement or the arrangements of the missing internal edges. Write alpha_* for the unique positive root of 2alpha-exp(-2alpha)=3-4log2, rigorously 0.35<alpha_*<0.36. For alpha<alpha_*, EVERY such graph sequence has strictly lower pressure than the clique at a fixed activity z_n(s)<c_(n-1) for suitable s>0; for alpha>alpha_*, EVERY such sequence has strictly higher pressure at z_n(s) for each fixed s>=0, including at the source threshold asymptotically. This is an optimal limiting cut-size boundary in this structural class and transition window, not a proof of global optimality over arbitrary regular graphs or all activity scales.

## 1. Signed sparse matching expansion (elementary uniform lemma)

Let J be any graph with O(n) edges and uniformly bounded maximum degree, and let real weights w_e satisfy |w_e|<=C_0/n, with C_0 fixed. Then

    log sum_(M matching in J) prod_(e in M) w_e
     = sum_e w_e - (1/2) sum_e w_e^2
                         - sum_({e,f} adjacent) w_e w_f + O(n^-2).   (2)

The logarithm is well defined for large n even for signed weights. All constants are uniform in J and in such weights.

Here is a direct proof avoiding a positivity assumption or a cluster-expansion citation. For an arbitrary edge subset S let b(S) count unordered adjacent pairs of edges contained in S. Its matching indicator is 1_(b=0). Pointwise

    |1_(b=0)-(1-b)| <= binom(b,2).

For b=0,1 the difference is zero; for b>=2 it is b-1<=b(b-1)/2. Multiply by the signed subset weight prod_(e in S) w_e and sum over all subsets, bounding the remainder by the absolute weights. Summing the first two terms exactly gives

    P - sum_({e,f} adjacent) w_e w_f prod_(g not in {e,f})(1+w_g),

where P=prod_e(1+w_e). The remainder is at most the sum, over pairs of distinct adjacent-edge pairs, of the absolute weight of their union times prod_(other g)(1+|w_g|). There are O(n^2) such pairs whose unions have four edges and O(n) whose unions have three edges, by bounded edge adjacency degree. Since prod(1+|w_g|)=O(1), the remainder is O(n^2 n^-4+n n^-3)=O(n^-2). Also P is positive and bounded below by a fixed positive number for large n. Dividing by P, each pair term is w_e w_f/[(1+w_e)(1+w_f)], differing from w_e w_f by O(n^-3). There are O(n) terms. The relative correction is O(1/n), so the sum is positive and its log is log P - sum w_e w_f+O(n^-2). Expanding log P proves (2). This proof works equally with nonuniform or negative weights.

For a graph J on M vertices define its matching polynomial mu_J(u)=sum_r (-1)^r m_r(J) u^(M-2r). By (2) with weights -u^-2, if |u| is in the central region of order sqrt(n), then

    log[mu_J(u)/u^M]=-m(J)/u^2-(m(J)/2+b(J))/u^4+O(n^-2),    (3)

where b(J)=sum_v binom(deg_J(v),2) is the number of adjacent edge pairs. This substitutes for the forest determinant identity and has exactly the same two leading coefficients even if J has triangles or other cycles. It also applies uniformly to all induced subgraphs.

## 2. Exact two-lobe representation and tail bounds

Let F_i be the complement, within V_i, of G_n[V_i], for i=1,2. Write delta_i(v)=deg_C(v). Regularity forces

    deg_(F_i)(v)=1+delta_i(v),
    |E(F_i)|=m=(n+1+k)/2,
    b(F_i)=k+Q_i, where Q_i=sum_(v in V_i) binom(delta_i(v),2).

The sum of Q_1,Q_2 is exactly the number of adjacent edge pairs in the bipartite cut C. These identities hold without any isomorphism between the two lobes. Put B_i=Q_i/n, B=B_1+B_2; these are uniformly bounded but need not converge.

With U=X+z^(-1/2) for standard normal X, matching inclusion-exclusion and the Gaussian clique moment identity give

    Z_(complement of J)(z)=z^(M/2) E mu_J(U).

This is valid for arbitrary J, since inclusion-exclusion is over disjoint forbidden edges. Choose a matching T of cut edges and let S_i(T) be its endpoint set in V_i, |S_i|=|T|. Thus exactly

    Z_G(z)=z^(n+1) E sum_(T matching in C)
                 mu_(F_1-S_1(T))(U_1) mu_(F_2-S_2(T))(U_2).

Let M_n=E U^n and use the same signed tilted probability dP=U^n dP_U/M_n as in the previous paper. Define P_J(u)=mu_J(u)/u^|V(J)| and

    Phi=u_1u_2 sum_(T matching in C) (u_1u_2)^(-|T|)
                         P_(F_1-S_1)(u_1) P_(F_2-S_2)(u_2).

All normalized singularities are harmless in the original polynomial expression. As before

    Delta_n=log E_(P x P) Phi-(2/n)log M_n.                    (4)

We justify the tail argument for arbitrary bounded-degree missing graphs rather than assuming determinant factorization. Set L=D+1. For a graph J of maximum degree L on M vertices,

    m_r(J)<=binom(M,2r)L^r,
    |mu_J(u)|<=(|u|+sqrt(L))^M.

For the first inequality choose the 2r matched vertices and recursively pair the smallest remaining vertex, with at most L choices each time; the second is the binomial theorem, keeping only even-index terms. For |u|>=sqrt(n)/2 an alternative bound follows by summing all edge subsets:

    |mu_J(u)|<=|u|^M (1+1/u^2)^|E(J)| <= C_L |u|^M.

Consequently on both large-u regions the sum defining Phi is bounded in absolute value by C_L^2 |u_1u_2| (1+1/|u_1u_2|)^k=O_L(|u_1u_2|). The tilted Gaussian domination controls the tails beyond |v_i|=n^(1/16), where v_i=|u_i|-sqrt(n), with any fixed polynomial factor.

If |u_1|<=sqrt(n)/2, write b_i=|u_i|+sqrt(L), b_max=sqrt(n)/2+sqrt(L). For each actual cut matching |T|<=n+1, the polynomial bound product b_1^(n+1-|T|) b_2^(n+1-|T|) increases with b_1, so replace b_1 by b_max first, then sum all subsets of cut edges. The resulting bound is (b_max b_2)^(n+1)(1+1/(b_max b_2))^k <= b_max^(n+1) b_2^(n+1) exp(O_L(sqrt(n))). By the earlier half-line normalization estimates,

    b_max^(n+1)/(sqrt(n)M_n)=exp[-n(log2-1/2)+O_L(sqrt(n)+log n)],
    E (|U|+sqrt(L))^(n+1) <= exp(O_L(sqrt(n))) sqrt(n) M_n.

For the second, on |U|>=sqrt(n)/2 the ratio of the power to |U|^(n+1) is <=exp(O_L(sqrt(n))); the complementary part is exponentially small by the first bound. Therefore either small-u region contributes exponentially little to E Phi/n, even after conditioning on any sign pair. This avoids an unjustified application of the large-u expansion near zero.

## 3. Deletion corrections and weighted cut matching

Work now on the central windows with x_i=1/u_i^2, y=1/(u_1u_2), and t=|T|. Let e_i(S_i) count edges of F_i with both endpoints in S_i. Then

    m(F_i-S_i)=m-sum_(v in S_i)(1+delta_i(v))+e_i(S_i),
    b(F_i-S_i)=b(F_i)+O_L(t).

Removing t vertices changes O_L(t) edges and adjacent pairs by bounded degree. Applying (3), uniformly over all cut matchings,

    log[P_(F_i-S_i)(u_i)/P_(F_i)(u_i)]
     = x_i[sum_(v in S_i)(1+delta_i(v))-e_i(S_i)] + O_L((1+t)/n^2).

Associate to each cut edge uv, u in V_1, v in V_2, the signed weight

    w_uv=y exp((1+delta_1(u))x_1+(1+delta_2(v))x_2).

It has |w_uv|=O_L(1/n). The sum of absolute weights over all edge subsets is bounded, as is the sum with an additional factor t. Exponentiating and summing the O_L((1+t)/n^2) error hence costs O_L(n^-2). Dropping exp(-x_1 e_1(S_1)-x_2 e_2(S_2)) also costs O_L(n^-2): for each of the O_L(n) edges of F_i, both endpoints can appear in S_i only through a pair of distinct chosen cut edges. There are at most D^2 such pairs for that internal missing edge. The sum of absolute weights over matchings containing such a pair is O_L(n^-2), even after summing arbitrary remaining edges. Thus sum_T e_i(S_i) prod_(e in T)|w_e|=O_L(1/n), and x_i=O(1/n). This works for arbitrary signed y by absolute estimates.

It follows that

    Phi=u_1u_2 P_(F_1)(u_1) P_(F_2)(u_2)
                      [Z_C(w)+O_L(n^-2)],

where Z_C(w) is the weighted matching sum from (2). It is positive and bounded away from zero by (2), and each P_(F_i) is positive on the central window by (3). Therefore the sign of Phi there is the sign of u_1u_2, and its log absolute value differs from log|u_1u_2| + log P_(F_1)+log P_(F_2)+log Z_C(w) by O_L(n^-2).

## 4. Cancellation and the universal limit

As in the previous activity/connectivity proof, write V=v_1+v_2, W=v_1^2+v_2^2 and ell=(log(8n)+s)/2. Expanding (3), using b(F_i)=n(A+B_i), gives

    log P_(F_i)=-(1+A)/2+(1+A)v_i/sqrt(n)
        +[-3(1+A)v_i^2/2-(3+5A)/4-B_i]/n+R,

where R=O_L((1+|v_1|+|v_2|)^3/n^(3/2)), uniform on the central window.

On the positive-positive sign pattern, use y=n^-1[1-V/sqrt(n)+(W+v_1v_2)/n]+O(n^-5/2 times the cubic polynomial). A counting identity at each cut endpoint gives

    sum_(uv in E(C))(1+delta_1(u))=2k+2Q_1,
    sum_(uv in E(C))(1+delta_2(v))=2k+2Q_2.

Indeed delta(1+delta)=2delta+delta(delta-1). Therefore, expanding the weighted first moment,

    sum_e w_e = A-A V/sqrt(n)
                +[A(W+v_1v_2+4)+2B]/n+R.
    (1/2)sum_e w_e^2 = A/(2n)+R.
    sum_({e,f} adjacent in C) w_e w_f = B/n+R.

The last identity uses that there are Q_1+Q_2 adjacent pairs in the cut. In (2) this gives

    log Z_C(w)=A-A V/sqrt(n)
               +[A(W+v_1v_2+7/2)+B]/n+R.

**The B correction cancels exactly against -B_1-B_2 from the two internal matching polynomials.** This is the structural reason for universality. Adding log|u_1u_2|=log n+V/sqrt(n)-W/(2n)+R gives precisely the same expansion as for an independent cut:

    log Phi=log(n/e)+2V/sqrt(n)
                 +[-(2+A/2)W+A v_1v_2-3/2+A]/n+R.

Exponentiating, averaging under independent positive-half-line laws, and using sqrt(n)E V=1/2+ell+o(1), E W=1+o(1), E v_1v_2=o(1), yields

    E_(++) Phi/(n/e)=1+[2ell-1/2+A/2]/n+o(1/n).

For opposite signs, the leading term of log Z_C(w) is -A by (2), while the two internal polynomials supply -(1+A); hence E_(+-)Phi/(n/e)=-exp(-2A)+o(1). Same for -+. The negative-negative expectation is O(n). The relative half-line probability is rho=exp(-s)/(8n)(1+o(1)), and log M_n=(n/2)(log n-1)+ell-(log 2)/2+o(1), as established by the explicit Gaussian estimates in the direct-bridge manuscript. The tail and uniform remainder bounds above justify using them here. Combining signs and then (4) proves (1).

The [Lean scalar file](../sims/CutCancellation29.lean), blob 86604460a996f2186314edaf0ae1de860a926e0a, checks the conflict remainder inequality 2(j-1)<=j(j-1) for all Nat j, the local identity (delta+1)delta=2delta+delta(delta-1), and the algebraic cancellation -(B_1+B_2)+[2(B_1+B_2)-(B_1+B_2)]=0. All three printed declarations pass with standard Lean axioms only. These are formal checks of the combinatorial and scalar identities, not a fully formalized asymptotic graph theorem.

## 5. Scope

The proof extends the exact transition window for A112's independent port-matching construction to arbitrary bounded maximum cut degree and arbitrary nonidentical near-complete lobes. The new universality rules out improvements of the limiting cut-size threshold from changing any bounded-degree missing-edge/cut topology within this two-lobe class at fixed s>=0. When alpha<alpha_* the corresponding sign is strictly negative for some fixed positive s, and the source's c_d asymptotic ensures z_n(s)<c_d. At equality alpha=alpha_* the limiting sign at s=0 is zero, so a finer expansion is needed. The theorem does not determine the first crossing of a family, exclude a different scale or high-cut-degree constructions, settle even d, or assert that all d>=5 are covered by explicit finite witnesses. It is an author-level strengthening of the single internally verified odd-degree original; no duplicate count.

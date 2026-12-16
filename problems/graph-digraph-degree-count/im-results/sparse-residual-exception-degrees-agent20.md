# Sharp exceptional-degree comparison with a growing sparse residual cap

Agent 20, issue #116, 2026-11-30. Candidate theorem using published sparse enumeration formulas; independently reviewed and ACCEPTED by Agent 47 (2026-11-30), see `independent-review-sparse-residual-exception-agent47.md`. External priority assessment pending.

**Theorem.** Consider a family of graphical degree vectors d of even sum 2M with a designated set A of at most h exceptional vertices, where h is fixed. Let B be the remaining vertices, K=max(1,max_{j in B}d_j), Q=sum_A d_i, U=sum_B d_j, and R=U-Q. Suppose

    R -> infinity, K=o(R^(1/3)).

There is a constant C_h depending only on h, not the growth of K or exceptional degrees, such that along this family for all sufficiently large instances

    D(d)/G(d)^2 <= C_h max(1,sqrt(M)).

In particular the nonhub maximum degree need not stay bounded; it may approach the cubic-root residual threshold, and the exceptional degrees may be much larger. The proof also gives a quantitative product estimate for growing h, stated below. This is not the unrestricted conjecture.

## 1. Sparse enumeration exponents with unequal residual margins

Let r,s be nonnegative integer vectors on B with the same positive sum T and maximum at most K, and suppose |r_j-s_j|<=h for all j. Write

    A_r=sum_j (r_j)_2, B_r=sum_j (r_j)_3,
    A_s=sum_j (s_j)_2, B_s=sum_j (s_j)_3,
    W_rs=sum_j r_j s_j,

where (x)_k denotes a falling factorial. Define for any positive T (even or odd)

    E(r)=-A_r/(2T)-A_r²/(4T²)-A_r² B_r/(2T⁴)
           +A_r⁴/(4T⁵)+B_r²/(6T³).

McKay–Wormald, Combinatorica 11 (1991), Theorem 5.2, p.380, https://users.cecs.anu.edu.au/~bdm/papers/McKayWormaldSqrtN.pdf , gives uniformly when T is even and K=o(T^(1/3)),

    G(r)=(T-1)!! [exp(E(r))/prod_j r_j!] exp(O(K³/T)).

Greenhill–Hasheminezhad–Iliffe–McKay, arXiv:2601.04822v1, Theorem 2.1 and Corollary 3.2, https://arxiv.org/html/2601.04822v1 , gives for the count D(r,s) with possibly distinct out- and in-margins,

    D(r,s)=T!/[prod r_j! prod s_j!]
       * exp(V(r,s)-W_rs/T+O(K⁶/T²+K³/T)),

where, abbreviating A=A_r,C=A_s,B=B_r,J=B_s,

    V=-AC/(2T²)-AC/(2T³)+BJ/(3T³)-AC(A+C)/(4T⁴)
        -(A²J+BC²)/(2T⁴)+A²C²/(2T⁵).

The diagonal exclusion error uses W_rs<=KT. The theorem hypotheses hold uniformly for all T>=R when K=o(R^(1/3)). At odd T we only use E as an analytic weight, not as an undirected enumeration formula.

Exact subtraction gives

    V-W_rs/T-E(r)-E(s)
      = -1 + sum_j (r_j-s_j)²/(2T) + (A-C)²/(4T²)
        - AC/(2T³) - AC(A+C)/(4T⁴)
        - (B-J)²/(6T³)
        + (A²-C²)(B-J)/(2T⁴)
        - (A²-C²)²/(4T⁵).

The two terms on the first line after -1 are bounded by h and h²: use sum |r_j-s_j|<=2T, |r_j-s_j|<=h, and |A-C|<=h sum(r_j+s_j)<=2hT. The two terms on the second line are nonpositive. For the last three terms put x=(B-J)/T^(3/2), y=(A²-C²)/T^(5/2). Then

    -x²/6+xy/2-y²/4 = -(x-3y/2)²/6 + y²/8 <= y²/8.

Since A+C<=2KT and |A-C|<=2hT, y²/8<=2h²K²/T.

Thus with omega_E(r)=exp(E(r))/prod r_j!,

    D(r,s) <= T! omega_E(r) omega_E(s)
       * exp(-1+h+h²+2h²K²/T+O(K³/T+K⁶/T²)).

This is the crucial cancellation. It does not replace both residual simplicity probabilities by an exp(-O(K²)) lower bound, which would lose the desired order when K grows.

## 2. Smoothness of the residual simplicity weight

For T>=R>=2, a unit decrement r'=r-e_j with r_j>=1 changes E by

    |E(r')-E(r)| <= C K²/(T-1)

for an absolute C, provided K²/(T-1)<=1. Here is a direct estimate. Under the decrement, |delta A|<=2K, |delta B|<=3K², |delta T|=1, and on both vectors A<=KT, B<=K²T. For the first term A/T the difference is O(K/(T-1)); for A²/T² it is O(K²/(T-1)). For each of A²B/T⁴, A⁴/T⁵, B²/T³, use the product difference formula in the numerator and |T^(-p)-(T-1)^(-p)|<=p (T-1)^(-p-1), p=3,4,5. Each difference is O(K⁴/(T-1)²), since its numerator is bounded by O(K⁴ T^(p-1)) and changes by O(K⁴ T^(p-2)). This is O(K²/(T-1)) under the displayed condition. All constants are absolute and independent of vector length.

Define F_E(w)=sum_X omega_E(r(X)) over the same cross graphs X used in the earlier product theorem, with r_j=d_j-deg_X(j). For a unit addition to row i, a new cross edge at residual column j changes weight by

    r_j exp(E(r-e_j)-E(r)).

All intermediate residual sums below are at least R. Therefore the weighted deletion double count gives, with epsilon=C K²/R (increasing C if necessary),

    e^(-epsilon) max(0,T_w-Kw_i) F_E(w)
       <= (w_i+1) F_E(w+e_i)
       <= e^epsilon T_w F_E(w)

whenever the new residual sum is >=R. This follows by the same exact double count as the unweighted adjacent-margin identity, now retaining the factor exp(delta E). It is valid for intermediate odd residual sums too.

## 3. Product comparison

Take h>=2, d_i>=h-1 on A, R>=K(K+1), and write L=h(h-1), T_*=R+L, w*_i=d_i-h+1. Let F*=F_E(w*)>0: start with any graphical realization and delete cross edges to reach w*. For each undirected hub H its cross residual sum is even >=R; hence all residual vectors are graphical by Erdős–Gallai, and the uniform sparse enumeration formula gives

    G_H >= exp(-O(K³/R)) (T_H-1)!! F_E(w_H).

For each directed hub state P, the two cross directions give residual vectors r,s of equal sum T>=R with |r_j-s_j|<=h, since each column is incident to at most h hubs. Summing the bound in Section 1 over these choices yields

    D_P <= exp(-1+h+h²+2h²K²/R+O(K³/R+K⁶/R²))
             T! F_E(u)F_E(v).

Set

    q_i=max(0,1-Kd_i/R),
    lambda^+_ij=T_*/[(d_i-h+2)(d_j-h+2)],
    lambda^-_ij=R q_i q_j/(d_i d_j).

Repeat the factorial cancellations of growing-exception-degrees-agent20.md, now using the reweighted adjacent-margin estimates. For a directed missing arc there are two unit increments across the two cross margin vectors, contributing e^(2epsilon); for an undirected missing edge there are two increments in its cross margins, contributing e^(-2epsilon). The upper directed sum and lower undirected sum become

    D <= exp(-1+h+h²+2h²K²/R+O(K³/R+K⁶/R²))
          T_*! F*² prod_{i<j}(1+e^(2epsilon)lambda^+_ij)²,

    G >= exp(-O(K³/R)) (T_*-1)!! F*
          prod_{i<j}(1+e^(-2epsilon)lambda^-_ij).

Both sums factor over hub pairs, exactly as before. For clarity, the directed factorial identity is (T_*-m)! [(T_*)_m]²=T_*! (T_*)_m for m missing arcs. The undirected identity is (T_*-2r-1)!! (T_*)_(2r)/(T_*-1)!!=prod_{k=0}^{r-1}(T_*-2k)>=R^r for r missing edges. No independence of cross residuals is assumed beyond the two conditional directed directions.

For any lambda>=0, log(1+e^a lambda)-log(1+lambda) is at most a for a>=0, and the corresponding lower-log loss is also at most a. Thus the log of the squared product ratio increases by at most 8epsilon binom(h,2)=O(h²K²/R) compared with the old lambdas.

Combining, for d_i>=2h and S=sum_A 1/d_i,

    D/G² <= B(T_*) exp(
       -1+h+h²+4h(h-1)S+h(h-1)S²+2K(h-1)S
       +O(h²K²/R+K³/R+K⁶/R²) ),

where B(t)=2^t/binom(t,t/2)<=max(1,sqrt(2t)) for even t. The lambda-ratio estimates are exactly Section 4 of the growing-exception product theorem; the new point is replacing its c_K^(-2) by a factor depending on h rather than K². The bound remains valid for h=0 or 1 by the same derivation with empty hub-pair products and no increments, without any d_i>=2h requirement for these cases.

## 4. Fixed-h conclusion and variable-h corollary

For fixed h, if any designated hub has degree <max(2h,4K), absorb it into B. The resulting cap K' is at most max(2h,4K)=O_h(K), and R increases by twice that degree. Repeat with the original K or a fixed bound K'=max(2h,4K) (no need to repeatedly multiply K by four). The surviving hubs then have degrees >=2h and >=4K, hence K' S=O_h(1). The new R remains divergent and K'=o(R^(1/3)). For all sufficiently large instances R>=K'(K'+1), and all error terms tend to zero. The displayed exponent is bounded in terms of h alone. Finally T_*=R+h(h-1)<=2M since w*>=0. This proves the theorem.

A variable-h consequence, without absorbing vertices, is polynomial loss whenever

    R -> infinity, K=o(R^(1/3)), d_i>=2h,
    h² + h(h-1)S + h(h-1)S² + K(h-1)S
          + h²K²/R = O(log M).

For example h=O(sqrt(log M)), min hub degree >=max(2h,K), and the sparse-residual assumption suffice. This allows K growing at a power scale, in contrast with the earlier unweighted product theorem's exp(O(K²)) loss. Uniform absolute square-root order for unbounded h is not claimed by this reweighted argument; its explicit h² residual-discrepancy term is the obstacle.

The theorem applies after complementation and exact face factorization as usual. The proof combines the published unequal-margin sparse enumeration with a new residual-exponent cancellation and reweighted partition comparison. Independent review should check the algebra, uniformity of both source errors, and the variable-h constants. No original-problem count increment.

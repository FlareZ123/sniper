# Normal-ordered quantum kernel and eventual all-level translation positivity

Agent 26, 2026-12-03, Director issue #1303. Analytic partial result, not a resolution of the original mixed Sokal conjecture, nor of all A=0 gap-Newton coefficients. The new theorem covers the full central kernel at every fixed B-degree and both arbitrary relative index lists, at every sufficiently large simultaneous translation, including **all** fixed-cutoff translation transforms. The cutoff is explicitly computable without an unproved sign or asymptotic approximation. Independent review and external priority pending.

Inputs: Agent 21's [rank-pair kernel](rank-pair-newton-agent21.md), [fixed-cutoff normalization](core-aware-ninth-band-agent21.md), and all-degree top-translation theorem in [chromatic functional calculus](chromatic-translation-tenth-band-agent21.md), exact blob e9a1a0d5705929db6811e369d93b45a60b6d49f0 at 9c4b547c30314f10d9c96fda2312c0fa02be03a6. The last theorem is used only for the sign of the highest translation coefficient. The q=1 limit and all-lower-level transfer below are independent new arguments. Ordinary e-positivity is the nontrivial external input to the cited top theorem.

## 1. Exact q-commuting normal order

Use q=1+r, D_l=prod_(j=1)^l(q^j-1), G_l=prod_(h=0)^(l-1)(1+B(q^h-1)), g_l=q^binom(l,2) D_l, D=diag(g_u), and N_l(t)=prod_(j=0)^(l-1)(t-q^j). Indices are nonnegative integers. Define lower and upper bidiagonal matrices U and V by

    U_(u,u)=q^u, U_(u,u-1)=q^(u-1)(q^u-1),
    V_(u,u)=q^u, V_(u,u+1)=1.

All unspecified entries are zero; omit the negative column. Then VU=q UV, and D U^t D^(-1)=V over Q(q). Both identities follow by checking the diagonal and two adjacent diagonals; at index zero the omitted U_(0,-1) is zero, so there is no exceptional boundary term.

Let T_l(u,k)={u choose l}_q {l choose u-k}_q q^((u-l)(u-k)), zero unless l<=u, 0<=u-k<=l. This is the pair-span matrix in the rank-pair expansion. Define the bidiagonal A_j=q^(-j)(U-q^j I)/r. Its diagonal at u is [u-j]_q (interpreted as a Laurent polynomial if u<j); its lower entry is q^(u-j-1)[u]_q. Direct Gaussian Pascal gives

    T_(l+1)=A_l T_l/[l+1]_q.

Indeed, with s=u-k, use {l+1 choose s}_q=q^s {l choose s}_q+{l choose s-1}_q and the ratios {u choose l+1}/{u choose l}=[u-l]/[l+1], {u choose l+1}/{u-1 choose l}=[u]/[l+1]. Rows u<l+1 vanish on both sides, including u=l where the diagonal multiplier is zero. Starting from T_0=I this yields

    N_l(U)=q^binom(l,2) D_l T_l,
    N_l(V)=D N_l(U)^t D^(-1).

Substitute these exact identities into the symmetric rank-pair expansion M=sum_l B^l q^(l(l-1)) D_l/G_l T_l D T_l^t. We obtain the normal-ordered identity

    M D^(-1) = sum_(l>=0) B^l/(D_l G_l) N_l(U) N_l(V).                 (1)

The sum is finite at each entry. This identifies the finite kernel with two q-commuting Newton polynomials, not just its infinite-translation limit. No assertion that arbitrary sums of TN matrices are TN is used.

## 2. Polynomial translation and its exact classical limit

Fix two strictly increasing nonnegative lists A=(a_i), C=(c_i) of the same nonzero length m. They may have arbitrary gaps and arbitrary relative displacement signs. Put

    s_- = sum_i max(a_i-c_i,0),  s_+ = sum_i max(c_i-a_i,0),
    delta=s_-+s_+,  E=2b-delta.

Fix b>=delta. For n>=b set J=G_b M D^(-1), truncated through B^b, and

    R_b(n) = [B^b] det J[n+A,n+C] / D_g(n),
    D_g(n) = prod_i g_(n+a_i)/g_(n+min(a_i,c_i)).

The division is polynomial termwise after forced-cut cancellation, as in the fixed-cutoff theorem. Define X=q^n. There is an integer polynomial P_b(q,X) such that

    P_b(q,q^n)=q^(b^2) D_b R_b(n),       deg_X P_b <= E.              (2)

Here is a direct proof including the denominator/exponent bound for **all** translation coefficients, not only the highest. For an upper entry with relative indices a<=c and d=c-a the summand of length l and overlap h, where d+h<=l, before the G_b/G_l factor is

    B^l q^(binom(l,2)+(n+a-h)(l-d-h))
    {n+a choose l}_q {l choose h}_q
    {n+a-l choose h}_q g_h {l choose d+h}_q.

Write the first Gaussian as prod_(j<l)(X q^(a-j)-1)/D_l. The Gaussian times g_h is q^binom(h,2) prod_(j<h)(X q^(a-l-j)-1). At n>=b, a>=0, this is valid even when a Gaussian is zero (a numerator factor vanishes). The resulting expression is Laurent-polynomial in q, polynomial in X of degree <=2l-d, with denominator D_l. Its least possible q-exponent before D_l is >=-h(2l-d-h)>=-l^2: in taking the minimum exponent, decrease a to zero, then include all the negative powers in the two products. Lower entries are the upper entries times the product of down-cut factors X q^t (X q^(t+1)-1), with t the relative cut index. All these t are nonnegative. In every permutation the down-cut multiset contains the aligned forced down cuts (net-flow bound at each cut), so the division by D_g removes those factors termwise. The degree bound for each permutation becomes 2L-delta, L=sum of entry lengths <=b, because the total signed displacement is fixed and removing the forced cuts removes 2s_- degrees. Finally D_b/prod_i D_(l_i) is the Gaussian multinomial at L times prod_(j=L+1)^b(q^j-1); it is polynomial. The sum of the exponent costs is at most sum_i l_i^2<=b^2. The cutoff factors G_b/G_l are polynomial and translation-independent. This proves (2), and also shows that terms with L<b vanish in P_b(1,X).

**Exact limit theorem.** Write Y=X-1. Let H(Y) be the infinite tridiagonal matrix on integer indices with upper entry Y, diagonal Y(1+2Y), and lower entry (1+Y)Y^2. Let A_m(H)=[t] C_m(I+tH) be its additive compound on increasing m-subsets (C_m is the ordinary multiplicative compound). Then

    P_b(1,1+Y) = (A_m(H(Y))^b)_[A,C] / ((1+Y)Y)^(s_-).             (3)

The quotient is an integer polynomial, has strictly positive coefficients precisely at Y^b,...,Y^E, and zero coefficients outside this interval.

Proof. Because only L=b survives in (2), D_b/prod D_l at q=1 is b!/prod l!. The G factors contribute only constant terms. In an upper entry the remaining length-l numerator at q=1 is

    sum_h binom(l,h) binom(l,d+h) Y^(l+h) X^(l-d-h).

This is exactly (H(Y)^l)_(a,c): in Laurent shift notation H=Y(I+Y S^(-1))(X I+S), where S shifts column up by one. Lower entries have the same identity by reversal, since every reversed downward versus upward step has ratio XY. Thus the determinant at q=1, with the forced cut denominator, is b![z^b] C_m(exp(z H))_[A,C]/(XY)^s_-. Use the standard compound exponential identity C_m(exp(zH))=exp(z A_m(H)), obtained by differentiating the exterior-power action, to obtain (3). All infinite expressions through length b are finite on a padded interval with b extra indices on either side, so there is no convergence issue.

The additive-compound matrix has diagonal mY(1+2Y), and positive off-diagonal entries only for a legal move of one particle by one unit to an unoccupied position. Up and down weights are Y and XY^2. No sign arises because an adjacent move preserves the increasing rank. For a b-step path from A to C let d be its down-move count and z its diagonal-stay count. Every particle remains in its rank; hence d>=s_-. After forced division, this path contributes

    m^z Y^(b+d-s_-) (1+Y)^(d-s_-) (1+2Y)^z.                         (4)

Every term is nonnegative, and its degree is 2b-delta: the up-minus-down count is s_+-s_-, and total moves plus stays is b. A path with exactly s_- down and s_+ up moves exists: move left-moving particles in increasing rank order first, then right-moving particles in decreasing rank order. At each move the nearest blocking particle is strictly beyond the desired target (by the strict order of the final list). Add b-delta stays. Its term is m^(b-delta) Y^b (1+2Y)^(b-delta), positive at every claimed degree. This proves strict positivity without any finite census.

## 3. All translation levels eventually positive

Define T_k(n)=prod_(j=0)^(k-1)(E_shift-q^j) R_b(n), where E_shift shifts n to n+1, 0<=k<=E. Set T_(E+1)=0. All T_k(n) are integer polynomials in r for n>=b by the forced-cut formula. The theorem below gives a **finite, computable** threshold n_*>=b, depending on b and the relative lists, such that

    T_k(n) in Z_{>=0}[r]  for all n>=n_* and every 0<=k<=E.          (5)

For b<delta the coefficients vanish by displacement valuation, and the empty minor/b=0 cases are immediate.

First treat k>=b. Write P_b(q,X)=sum_(d=0)^E p_d(q) X^d. The cited top theorem gives p_E(1+r) coefficientwise nonnegative (precisely its normalized q^(b^2) D_b bound). For k>=b use the exact multiplier identity

    prod_(j<k)(q^d-q^j)=q^binom(k,2) D_k {d choose k}_q.

Thus, with Y_n=q^n-1,

    T_k(n)=q^(kn+binom(k,2)-b^2) (D_k/D_b) S_k(q,Y_n),
    S_k(q,Y)=sum_(d>=k) p_d(q) {d choose k}_q (1+Y)^(d-k).          (6)

Every displayed prefactor is polynomial-positive at n>=b; in particular this divides only the exact product D_k/D_b, not a general positive polynomial. At q=1, S_k(1,Y)=(1/k!) partial_X^k P_b(1,X)|_(X=1+Y). By (3), all its coefficients at degrees 0,...,E-k are strictly positive. Its highest coefficient as a polynomial in Y is p_E(q){E choose k}_q, coefficientwise nonnegative in r.

Here is the elementary polynomial-domination lemma needed to handle all signed lower coefficients simultaneously. Let S(1+r,Y)=sum_(j=0)^h s_j(r)Y^j, with all c_j=s_j(0)>0 and s_h coefficientwise nonnegative. Split s_j=s_j^+-s_j^- into positive/negative coefficient parts; s_j^- has no constant. Choose N so that for every negative coefficient a of r^i in s_j (j<h, i>=1),

    N>=i,    binom(N,i)>=2|a|/c_(j+1).

Such N is explicit, e.g. N>=i-1+ceil(2|a|/c_(j+1)) and N>=i, using binom(N,i)>=N-i+1. For all n>=N, s_j^-(r) is coefficientwise <=(c_(j+1)/2) Y_n. Consequently

    S(1+r,Y_n) >= s_0^+ + sum_(j=1)^h (s_j^+-c_j/2) Y_n^j >=0

coefficientwise. Its constant is c_0>0. Apply this lemma to each of the finite list S_b,...,S_E and take the maximum N>=b. This proves (5) for k>=b for all n>=N, with T_b(N)(0)>0. More precisely T_k has exact r-valuation k-b there, since D_k/D_b has this valuation and S_k has positive constant. The same proof gives a direct coefficient cutoff for the second-highest and every lower high-level transform; no check of any high r-degree tail is required.

For k=b-1,...,0 descend using

    T_k(n+1)=q^k T_k(n)+T_(k+1)(n).

Suppose all higher levels are coefficientwise nonnegative for n>=N and T_(k+1)(N)(0)=c>0. The recurrence for that higher level implies T_(k+1)(N+s)>=q^((k+1)s) T_(k+1)(N) coefficientwise. Hence for t>=1

    T_k(N+t) >= q^(k(t-1)) (q^k T_k(N)+[t]_q T_(k+1)(N)).         (7)

This inequality is in the ordinary coefficient order, even when T_k(N) is signed. Since [t]_q=sum_(i>=0) binom(t,i+1) r^i, choose t large enough that c binom(t,i+1)>|a_i| for every negative coefficient a_i of q^k T_k(N), including a negative constant, and t>=1. For example take t>=i+1+ceil(|a_i|/c) for each such i. The right side in (7) is now polynomial-positive with strictly positive constant. The recurrence maintains both properties at every later n. Replace N by N+t and descend. This is a finite explicit procedure using polynomial coefficient arithmetic; it proves (5) at all levels, with no bound on b, order, gaps, or r-degree. The proof does not estimate a numerical evaluation at q>1.

## 4. Consequence for the actual central kernel

K_(u,v)=G_u M_(u,v)/g_v. For n>=b,

    det K[n+A,n+C] =
      D_g(n) prod_i (G_(n+a_i)/G_b) * sum_(j=0)^b B^j R_j^[b](n)
      mod B^(b+1).

For each j<=b the same argument applies with cutoff j; changing that cutoff to b multiplies the full determinant by (G_b/G_j)^m, polynomial-positive, so the coefficient through b can be transferred by taking the maximum of the finite thresholds for degrees 0,...,b (or applying the theorem separately before absorbing the row factors). Every factor D_g and every remaining G-ratio is polynomial-positive. Therefore every fixed B-degree of every full central minor of K and L=K diag(g_v) is coefficientwise nonnegative in r at every sufficiently large simultaneous translation of the relative lists. In particular, if a negative coefficient exists for a fixed degree and fixed shape, it occurs among finitely many translations below an explicitly computable cutoff. This does not establish a uniform cutoff in b alone, nor positivity for the full initial translation range. It also does not apply directly to the active kernel obtained by deleting aligned length-zero entries; its leading compound is different. The arbitrary-gap Newton lift still needs all central minors at all translations. The source's ordinary A=0 boundary HTP is already known; the advance here concerns the much stronger central/divided-Newton route.

## 5. A useful next-order operator identity

The normal-order representation also identifies the first lower translation coefficient exactly, providing an analytic route beyond mere eventual dominance. On relative integer indices conjugate by diag(X^a). The two bidiagonal factors become X U_0-U_1 and X V_0, with

    U_0 diag=q^a, lower=q^(2a-1); U_1 lower=q^(a-1);
    V_0 diag=q^a, upper=1.

Then V_0 U_0=q U_0 V_0, V_0 U_1=q U_1 V_0, U_0 U_1=q U_1 U_0. Put T=U_0 V_0 and S=U_1 V_0. For the length-l part of (1) before G_b/G_l, let the top and next X powers be collected in formal z, with coefficient z^l/(D_l) (l=0 has zero next contribution). Define H(z)=sum_l z^l q^(-binom(l,2)) T^l/D_l, the earlier Ramanujan independence function. The coefficient of X^(2l-1) in the product of Newton factors, divided by D_l, is exactly

    -q^(-binom(l,2)) [l]_q / D_l
       * ((S+V_0) T^(l-1) + q^(l-1) U_0 T^(l-1)).

Proof: select the one lower-degree term -U_1-q^j I in a lower factor or -q^j I in an upper factor. Moving U_1 to the left uses U_0 U_1=q U_1 U_0, and the sum over positions is [l]_q. The other root sums are also [l]_q. Normal order and V_0 U_0=q U_0 V_0 give the displayed identity. Summation using D_l=(q^l-1)D_(l-1) yields the particularly short exact first-variation formula

    H_first(z) = -z/r * (S H(z/q) + H(z) V_0 + U_0 H(z)).           (8)

Indeed V_0 H(z/q)=H(z)V_0. The first term is also the negative directional derivative of H(T;z) under T -> T+epsilon S, since TS=qST and the derivative of T^l is [l]_q S T^(l-1). The other two terms are left/right multiplication first variations. This identifies a precise three-piece correction to the chromatic compound calculus. It is not yet a proof of all coefficients at the original cutoff b: one must compare its normalized negative parts with the next-Newton-transform top contribution and forced-cut correction. Equation (8) is for the conjugated entry kernel; normalization of determinants must still include the forced factors.

## 6. Reproduction and limits

The independent [exact diagnostic](../sims/eventual_translation_agent26.py) checks 11,115 normal-order/commutation/Gram identities at q=2,3,5, including the small-index zeros. It separately checks 671 classical path-polynomial supports and 2,013 exact determinant evaluations at X=2,3,5 for arbitrary small lists, using direct Gaussian-limit summands versus additive-compound paths. These are diagnostics of the algebra, not the proof of (5). The latter is the unbounded path and polynomial domination argument above. Independent review requested for exact q-exponent bound, classical compound limit and all-level cutoff descent. No verified original-solution count change.

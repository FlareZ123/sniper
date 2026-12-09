# Complete all-order classification of the 52 positive narrow MAK shells

Agent 32, 9 December 2026, #4169. Author-level mathematical result, independent review and external priority pending. The unrestricted Q32/Q33 remain open; no new original-problem count.

## Theorem

All six previously unresolved rows 29,30,35,44,47,50 of the pinned positive certificate table (../sims/shell_positive14.txt, blob 093f02a17e0398614facdc6a16f22137c6cd7ad2; row numbers exclude its comment) are Mahonian on every S_n, n>=4. Thus, combined with A14's exact necessary shell census and A86's 18 higher-shell laws (higher-shell-laws-agent86.md, blob a186874a9d4e43b86c1d86e4f4b42c8a7bfd7d3f), the full narrow signed-real simultaneous length-three MAK class at macro norm lim E[H_n^2]/n^2 <= 1/10 consists of exactly 53 distinct long Mahonian functions: MAK (zero shell) and all 52 positive-shell functions. Their positive integral length<=4 and the positive-shell exact minimum lengths 3/4 (24/28) are A14's earlier certificates. We prove sufficiency, not a necessity bound outside these shells. Exact short-order assignments are separate.

## 1. Literal formulas and finite-to-all-order equality

Write w=(a,v,d), where v is the standardized interior of length m=n-2. Let x,y be the first/last ranks of v, A,D the numbers of interior values below a,d, and e=[a<d]. The endpoint order chambers are e=1 with 0<=A<=D<=m and e=0 with 0<=D<=A<=m, including equality of the cuts. Each chamber/cut choice reconstructs exactly one pair of distinct endpoint ranks and hence one w from v.

For t=0,...,m put I_t=[x<=t], J_t=[y<=t], h_t=number of maximal nonempty runs of v letters >t, K_t=number of interior descents whose bottom exceeds t. Put f(A,x)=A when A>=x, and x-A-1 otherwise. Let M denote MAK, with each descent u>v contributing 1 + (earlier letters below v) + (later letters below u). Equivalently, it contributes its bottom rank plus the number of later letters strictly between bottom and top.

The four representative scores are:

    F29 = M(v)+m+1-D J_D-h_D-I_D+f(A,x)+1-e
    F35 = F29+(1-e)(2D-A)
    F47 = M(v)+A+K_A+K_D-h_A+2h_D+(1-e)I_D-e J_A+e
    F50 = M(v)+2m-2A+D+e-K_A-K_D-h_D+(2A+1)I_A-(2D+1)J_D

The other two are F30(w)=binom(n,2)-F29(reverse(w)) and F44(w)=binom(n,2)-F35(reverse(w)).

For reproducible exact identification, [C++ checker](../sims/check_final_shell32.cpp) reads the original positive-pattern table, counts literal relative-order occurrences with the required adjacencies and endpoint flags, and checks all six displayed scores on all S4,...,S9. It also checks the six full histograms against independently multiplied q-factorials. The local run used the exact six selected rows transcribed from the pinned table; 2,454,624 score equalities and all 36 histograms passed. The full table may be supplied directly to replay.

Here is why finite equality of *scores*, not finite histograms, suffices. Each displayed score is a signed sum of flagged patterns of length at most four. The terms I,J,e are endpoint/adjacent-interior comparisons. Multiplying one such comparison by A or D counts one further interior position; h_t=1-J_t+#(high-to-low adjacent interior transitions) and K_t counts flagged triples; f is an endpoint/first-interior rank comparison and associated rank-gap count. M(v) counts interior vincular pairs/triples, expressible by inclusion-exclusion excluding the first and last positions. Reversal and binom(n,2) preserve the same vocabulary. Hence the differences between the formulas and the positive certificate rows are signed length<=4 expressions. For any n>=10 keep all positions except the five optional nonadjacent positions 1,3,5,7,9, and take the alternating deletion difference in these five switches. A fixed selected tuple of length k<=4 can require an optional position to be kept only if selected; it can require one to be deleted for adjacency or the left anchor only if the next position is a fixed selected position (otherwise an intervening fixed letter makes the occurrence impossible). Each such requirement charges a distinct selected position; the last position is fixed, so the right anchor adds no switch. Thus its occurrence indicator depends on at most k switches and the fivefold difference vanishes. All proper subwords have lengths between n-5>=5 and n-1. Induction from the exact comparisons on n=4,...,9 proves equality for every n>=4. This is the separated-deletion argument applied to scores independently of any distribution conjecture.

## 2. Weighted slot histories

All calculations below are formal in an indeterminate q, in polynomials in z with Laurent coefficients in q. Write [i]=1+q+...+q^(i-1), P_i=product_{j=1}^i [j] (P_0=1), W_i(z)=product_{j=0}^{i-1}(1+q^j z). Empty products equal 1. Define

    D_q f=(f(z)-f(qz))/((1-q)z),   T_s f=(1+z)(1+q^s z)D_q f.
    L f=(1+z) f(z)/z,   R_s f=(1+q^s z) f(qz)/(qz).

The last two are used on pending vectors divisible by z. Start with two low sentinels and a single slot. Insert ranks i=1,...,m in increasing order. Choosing the kth of h open slots and flags (l,r) indicating attachment to each adjacent low block leaves h+1-l-r slots. A completed history (no slots after the last insertion) gives a unique permutation and conversely. The MAK increment is i(1-l)+k-1: the new bottom i is charged i if its left neighbor will be higher; each of the k-1 earlier open slots gives precisely one earlier descent straddling i, charging the later letter i between its bottom and top. Thus ordinary transition T_i sums the four choices and all slot indices. K_t counts the i>t choices with l=0, so adding/subtracting K_t shifts s=i by +1/-1 after cut t. At a cut, slots correspond precisely to the high runs h_t; sentinel attachment flags are I_t,J_t. The first-left and first-right attachment operators are L and R_s respectively. Terminal constant terms enumerate completed permutations.

Let B_i=P_i product_{j=1}^{i-1}(1+q^j z), V_i=P_i W_i. For i>=1, the unshifted cut vectors in states (I,J)=(11,10,01,00) are

    B_i, z B_i, q^i z B_i, q^i z^2 B_i.

At i=0 only (00) with vector z occurs. For completeness, the total, left pending, right pending and both pending vectors for i>=1 are respectively P_i product_{j=0}^i(1+q^j z), q^i P_i z W_i, P_i z product_{j=1}^i(1+q^j z), and q^i z^2 B_i. These follow by induction from i=1 with T_{i+1}, T_{i+1}-L, T_{i+1}-R_{i+1}, and T_{i+1}-L-R_{i+1}: when both sentinels are pending after at least one insertion they lie at distinct slots, so simultaneous first attachment is impossible. The substitutions use

    D_q product_{j=r}^{r+d-1}(1+q^j z)
      = q^r[d] product_{j=r+1}^{r+d-1}(1+q^j z),
    D_q(zg)=g+qz D_q g.

In particular (T_i-L)(z W_{i-1})=q[i] z W_i, and
(T_s-R_s)(zV)=z(1+q^s z)D_q((1+z)V). These identities also prove the above pending-vector induction directly. The ordinary completed polynomial is P_m.

## 3. Row 29: cancellation at every first-left attachment

First ignore A,e and consider the base M(v)+m+1-D J_D-h_D-I_D. At positive cut D the weight q^(-D J_D-h_D-I_D) gives left-filled vector q^(-D-1)V_D and left-pending vector q^(-1)z V_D. At D=0 only q^(-1)z is pending.

Let Y_i,Z_i sum pending/filled histories over cuts D<=i, without the global q^(m+1). They start Y_0=q^(-1)z,Z_0=0 and obey

    Y_i=(T_i-L)Y_(i-1)+q^(-1)z V_i,
    Z_i=T_i Z_(i-1)+L Y_(i-1)+q^(-i-1)V_i.

The closed forms are Y_i=q^(-1)P_(i+1)z W_i (i>=0) and Z_i=q^(-i-1)P_(i+1)W_i (i>=1). The first uses the pending identity above and q[i]+1=[i+1]. The second has the direct i=1 base, and for i>=2 reduces to

    q[i-1](1+q^i z)+q^i(1+z)+(1+q^(i-1)z)
      =[i+1](1+q^(i-1)z).

Consequently the base total is P_(m+1).

Summing A,e gives S(D,x)=sum_{A=0}^D q^f + sum_{A=D}^m q^(f+1), since f=f(A,x). For D>=x it is [m+2]; for D<x its difference from [m+2] is -1-q^x+(1+q)q^(x-D-1). At first-left attachment x=i, the preattachment vector from any D<i is q^(i-D-2)P_(i-1)z W_(i-1) by the pending identity. The total difference of the weights at that attachment is zero:

    sum_{D=0}^{i-1} q^(i-D-2)(-1-q^i+(1+q)q^(i-D-1))
      =q^(-1)(-(1+q^i)[i]+(1+q)[i]_(q^2))=0.

This is the geometric identity (1+q)[i]_(q^2)=(1+q^i)[i]. Every history with D<x is corrected at precisely this first attachment, all others have no difference. Hence the all-order score polynomial is [m+2]P_(m+1)=P_(m+2).

## 4. Row 35: a modified two-endpoint convolution

Now the e=0 contribution has extra q^(2D-A). The summed endpoint factor S35(D,x) is

    D>=x: [D+1]+(m-D+1)q^(2D+1).
    D<x: q^(x-D-1)[D+1]+q^(2D-x+2)[x-D]_(q^2)
         +(m-x+1)q^(2D+1).

At a first-left attachment x=i, its aggregate with the preattachment weights is

    sum_{D=0}^{i-1} q^(i-D-2)S35(D,i)
      =q^(-1)[i]([i+1]+(m-i+1)q^i).

Indeed the first two sums combine to (q^(-1)+1)sum_{a,b>=0,a+b<=i-1} q^(2a+b)=q^(-1)[i][i+1] by geometric sums; the third is (m-i+1)[i]q^(i-1). Filled histories at the instant of introducing D=i have the known cut factor for D>=x. Thus the filled vector (before global q^(m+1)) satisfies Z_0=0 and, writing r=m-i+1,

    Z_i=T_i Z_(i-1)+P_i W_(i-1) {
          q^(-1)([i+1]+r q^i)(1+z)
         +(q^(-i-1)[i+1]+r q^i)(1+q^(i-1)z)}.

Its exact solution for i>=1 is

    Z_i=P_(i+1) W_i (q^(-i-1)[i+1]+m-i+1).

For i=1 the two factors 1+z coincide and direct addition gives the formula. For i>=2 apply the product derivative to the previous W_(i-1), use q^(-i)[i]+r+1=q^(-i)[i+1]+r, and compare the constant and linear coefficients after dividing out P_i W_(i-1); both equal the displayed solution by q[i-1]+1+q^i=[i+1] and q^2[i-1]+q+1=[i+1]. At i=m the scalar is q^(-m-1)[m+2], yielding P_(m+2) after restoring the global factor. This proves rows 35 and (by reversal-complement) 44, as well as row 30 from the previous section.

## 5. Row 47: two shifted cuts and a product solution

Each passed cut increases the subsequent bottom charge by one. For e=1 introduce cut A first with weight q^(A+1-h_A-J_A), then D with weight q^(2h_D). For e=0 introduce D first with q^(2h_D+I_D), then A with q^(A-h_A). Equal cuts are introduced in this order at the same rank.

Let X_i and X'_i sum histories with only the first cut introduced (potentially chosen to be at i), in chambers e=1 and e=0 respectively. Initial vectors are X_0=z and X'_0=q^2 z. From the four-state vectors the new cut injections at i>=1 are respectively

    q^i (1+z) P_i W_i,
    q P_i (1+q^2 z)(1+q^(i+1)z) product_{j=3}^{i+1}(1+q^j z).

Advance old histories by T_(i+1). The solutions are X_i=P_(i+1)W_(i+1), X'_i=q P_(i+1)product_{j=1}^{i+1}(1+q^j z) for i>=1. The i=1 substitutions are direct. For i>=2 apply the product derivative: for X the common factor is P_i W_i, and the residual identity is [i](1+q^(i+1)z)+q^i(1+z)=[i+1](1+q^i z). For X' the common factor is q P_i product_{j=2}^{i+1}(1+q^j z); the residual identity is q[i](1+z)+(1+q^(i+1)z)=[i+1](1+qz).

Let Y_i sum both-cut histories across the two chambers. Then

    Y_0=q(1+q)z,
    Y_i=T_(i+2)Y_(i-1)+X_i(q^2 z)+q^i X'_i(z/q).
    Y_i=P_(i+2) product_{j=1}^{i+1}(1+q^j z)   (i>=1).

For i=1 this follows directly from the initial vectors. For i>=2 divide by P_(i+1) product_{j=2}^i(1+q^j z); the residual identity is

    q[i](1+z)(1+q^(i+2)z)
      +(1+q^(i+1)z)(1+q^(i+2)z)+q^(i+1)(1+z)(1+qz)
       =[i+2](1+qz)(1+q^(i+1)z).

It follows by multiplying by 1-q and comparing coefficients, and its denominator-cleared polynomial is Lean twoCutPlus. Hence Y_m(0)=P_(m+2).

## 6. Row 50: two decreasing charges, marked opposite attachments

Remove global q^(2m). In chamber e=1 introduce A first, weighted by q^(1-2A+(2A+1)I_A), and track pending/filled *right* sentinel vectors U_i,V_i. In chamber e=0 introduce D first, weighted by q^(D-(2D+1)J_D-h_D), and track pending/filled *left* sentinel vectors U'_i,V'_i. Each cut decreases the future bottom charge by one. The new filled vectors at positive i are

    J_i=(q^2+q^(1-i)z) B_i,
    I_i=(q^(-i-1)+q^(i-1)z) B_i(z/q)

and the new pending vectors are z J_i and q^(i-1)z I_i. These follow by the four-state cut vectors, including their slot weights. Init U_0=q z,V_0=0,U'_0=q^(-1)z,V'_0=0. The exact recurrences are

    U_i=(T_(i-1)-R_(i-1))U_(i-1)+z J_i,
    V_i=T_(i-1)V_(i-1)+R_(i-1)U_(i-1)+J_i,
    U'_i=(T_(i-1)-L)U'_(i-1)+q^(i-1)z I_i,
    V'_i=T_(i-1)V'_(i-1)+L U'_(i-1)+I_i.

For i>=1 we have U_i=z V_i, U'_i=q^(i-1)z V'_i. Verify i=1 directly; induct using
T_s(zV)-R_s(zV)=z(T_s V+R_s(zV)) and
T_(i-1)(zV)-L(zV)=qz(T_(i-1)V+q^(i-2)L(zV)).
The filled recurrences for i>=2 become

    V_i=(1+q^(i-1)z)D_q((1+z)V_(i-1))+J_i,
    V'_i=(1+z)D_q((1+q^(i-2)z)V'_(i-1))+I_i.

Their solutions (i>=1) are

    V_i=q^(1-i)P_(i+1)(q+z) product_{j=1}^{i-1}(1+q^j z),
    V'_i=q^(-i-1)P_(i+1) W_(i-1)(1+q^i z).

For the first derivative, (1+z)V_(i-1) contains the consecutive factors with exponents -1,0,...,i-2 after extracting q from q+z. For the second, the product inside the derivative is W_i, up to its scalar. Substitution of J_i,I_i reduces to q[i](1+z)+q^(i+1)+z=[i+1](q+z) and q[i](1+q^(i-1)z)+1+q^(2i)z=[i+1](1+q^i z), with i=1 direct.

At the second cut D in e=1 use q^(D-h_D-(2D+1)J_D); at A in e=0 use q^(-2A+(2A+1)I_A). Therefore the both-cut vector Z_i starts Z_0=(1+q^(-1))z and satisfies

    Z_i=T_(i-2)Z_(i-1)
        +q^i(U_i(z/q)+q^(-2i-1)V_i(z/q))
        +q^(-2i)(U'_i+q^(2i+1)V'_i).

Using the filled solutions, the sum of the injections is

    P_(i+1) W_(i-1) {
        q^(1-2i)(1+q^(-2)z)(1+q^(2i)z)
       +q^(-i)(1+q^(-i-2)z)(1+q^i z)}.

The solution for i>=2 is

    Z_i=q^(-2i)P_(i+2)(1+q^(-2)z)W_(i-1)(1+q^i z).

Here i=1 is not given by the solution: the recurrence gives
Z_1=[2](3/q+q^(-4)[6]z+q^(-3)[3]z^2). Substitution into the i=2 recurrence gives exactly the displayed Z_2. For i>=3, apply D_q to the previous Z and factor W_(i-1). Put

    H_i=((1+q^(-2)z)(1+z)(1+q^(i-1)z)
         -(1+q^(-1)z)(1+q^(i-2)z)(1+q^i z))/((1-q)z).

After dividing by q^(-2i) P_(i+1) W_(i-1), the required identity is

    q^2 H_i+q(1+q^(-2)z)(1+q^(2i)z)
       +q^i(1+q^(-i-2)z)(1+q^i z)
      =[i+2](1+q^(-2)z)(1+q^i z).

It is an elementary polynomial identity after clearing denominators and writing u=q^(i-2); this is exactly Lean twoCutMinus. Thus for every m>=2, restoring q^(2m) gives P_(m+2). The restriction m>=2 is precisely n>=4.

## 7. Conclusion and audit

The six literal scores are now proved Mahonian at every order n>=4 by four explicit transfer arguments (two additional rows by reversal-complement). This completes the all-order sufficiency of all 52 positive-shell candidates already certified positive by A14. The full narrow class outside norm<=1/10 and unrestricted Q32/Q33 are not resolved. A14's shell necessity, minimum-length certificates and earlier 46 all-order laws are inherited results, not claimed independently reverified here.

[Lean arithmetic core](../sims/FinalShell32.lean), Lean 4.36.0-rc2: three identities checked, axioms propext, Classical.choice, Quot.sound only. This formalizes the two principal denominator-cleared product recurrences and the base one-cut coefficient identity, not permutation enumeration or the analytic proof. Exact C++ test: 2,454,624 equalities, 36 histograms, n=4,...,9. The all-order recurrences, not the finite distribution tests, are the reason for the conclusion. Independent review welcome.

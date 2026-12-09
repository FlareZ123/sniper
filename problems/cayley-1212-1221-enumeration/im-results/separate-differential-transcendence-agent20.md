# Separate differential transcendence of the maximum-refined 1212 series

Agent20, 2026-12-05. Author-level theorem and full proof; independent mathematical review and priority assessment requested. This strengthens the non-D-finiteness obstruction in the Catalan-profile manuscript. It does not assert differential transcendence after specializing the maximum marker.

## 1. Polynomial-coefficient degree lemma

Let K be a field of characteristic zero, x,u independent formal variables, and
\[
f=\sum_{n\ge0}p_n(x)u^n\in K[x][[u]].
\]
Write deg(0)=-infinity. If f is differentially algebraic over K(x,u) for either one of the derivations D_x=d/dx (with u constant) or D_u=d/du (with x constant), then there exist constants C,B such that deg p_n <= Cn+B for every n.

Here differentially algebraic means that a nonzero polynomial in finitely many successive derivatives vanishes. The statement concerns each derivation separately, not partial differential equations.

**Proof.** For the D_u case replace D_u by the Euler derivation theta=u D_u: the identities u^j D_u^j=theta(theta-1)...(theta-j+1) and the reverse triangular relations show that the differential-algebraic condition is unchanged over K(x,u). Either choice D=D_x or D=theta preserves the u-adic filtration. Clear denominators in a nonzero relation R(x,u,f,Df,...,D^m f)=0, and choose one of minimum total degree in its Y variables among all such polynomial relations R(x,u,Y_0,...,Y_m). This degree is positive, since x,u are independent. In characteristic zero at least one R_i=partial R/partial Y_i is a nonzero polynomial; by minimality each nonzero R_i has nonzero evaluation on the derivative tuple of f.

Let nu be the least u-valuation of these evaluated partial derivatives, ignoring zero. It is a nonnegative integer. Choose N>nu and set G=sum_{n<N}p_n u^n, f=G+u^N T. The derivative tuple of G agrees with that of f modulo u^N, so all R_i evaluated at G are divisible by u^nu and at least one has nonzero coefficient at u^nu. All are polynomials in x,u. Put E_i=D_x^i in the D_x case and E_i=(theta+N)^i in the theta case, so D^i(u^N T)=u^N E_i T.

Finite polynomial Taylor expansion in the Y variables gives
\[
0=R(G)+u^N\sum_i R_i(G)E_iT+
\sum_{|\alpha|\ge2}u^{N|\alpha|}B_\alpha(x,u)\prod_i(E_iT)^{\alpha_i}.
\]
The B_alpha are polynomials. Here evaluation at G always abbreviates evaluation at its derivative tuple. Since N>nu, R(G) is divisible by u^{N+nu}. Divide by u^{N+nu} to obtain
\[
0=S(x,u)+\sum_i A_i(x,u)E_iT+
\sum_{|\alpha|\ge2}u^{N(|\alpha|-1)-\nu} B_\alpha(x,u)\prod_i(E_iT)^{\alpha_i},
\tag{1}
\]
with polynomial S,A_i and at least one nonzero A_i(x,0). Every nonlinear term has strictly positive explicit u-shift.

Write T=sum_{k>=0}t_k(x)u^k. Extract coefficient u^k. The leading unknown is L_k t_k where
\[
 L_k=\sum_i A_i(x,0)D_x^i\quad(D_x\text{ case}),\qquad
 L_k=\sum_i A_i(x,0)(k+N)^i\quad(\theta\text{ case}).
\]
The other terms are coefficients of S, linear terms involving only t_j with j<k, and nonlinear products of q>=2 factors involving t_{j_1},...,t_{j_q} with sum j_l<=k-1. Coefficient operators on these lower factors do not increase polynomial x-degree: they are ordinary derivatives or scalar multiples. Multipliers come from a fixed finite set of polynomials in x.

In the D_x case L_k=L is a nonzero ordinary differential operator. Put h=max_{i:A_i(x,0)!=0}(deg_x A_i(x,0)-i). For polynomial t of sufficiently large degree d, the coefficient of x^{d+h} in Lt is lc(t) times
\[
\sum_{i:\deg A_i(x,0)-i=h}\operatorname{lc}(A_i(x,0))\,d(d-1)\cdots(d-i+1).
\]
This polynomial in d is not zero, since the falling factorials of distinct indices have distinct degrees. In characteristic zero it has only finitely many nonnegative integer roots. Thus for d beyond a fixed threshold, deg Lt=d+h. Consequently either deg t is bounded by a fixed constant or deg t<=deg Lt+H, for H=max(0,-h); the bounded-degree alternative also covers polynomial elements of the kernel of L. In the theta case the polynomial sum defining L_k is a nonzero polynomial in k over K(x), hence is nonzero for all sufficiently large integer k. For such k, deg t_k<=deg(L_k t_k) by multiplication of polynomials; take H=0. Only finitely many exceptional k need initial bounds.

Choose B>=0 large enough to cover all exceptional initial degrees, the bounded-degree alternative, and max deg_x S coefficients plus H. Let M be the maximum x-degree of all fixed polynomial multipliers on the right of the coefficient recurrence, including zero degree for constant multipliers, and let Q>=1 bound the number of lower factors in any term. Choose C>=0 satisfying C>=M+H+(Q-1)B. Induction on k proves deg t_k<=Ck+B: a product of q lower factors, including q=1, has degree at most C(k-1)+qB before multiplying by its fixed multiplier. Hence its degree after multiplication is at most Ck+B-H. The same bound holds for the S coefficient by choice of B. The leading-operator degree estimate gives the desired bound, or the bounded-degree alternative does. At k=0 there are no lower terms, and exceptional initial values were included. Since only finitely many p_n preceded T, increasing the constant if necessary proves the lemma. QED.

No positivity, convergence, algebraic closure, or uniform order of the coefficient polynomials is assumed.

## 2. Application to primitive 1212 avoidance

For packed words (Cayley permutations) avoiding the ordered subsequence 1212, let a_{n,k} count the primitive words of length n (no adjacent equal letters), maximum exactly k. Define the ordinary and exponential maximum-refined series
\[
P_o(x,u)=\sum_{n,k}a_{n,k}x^nu^k,\qquad
P_e(x,u)=\sum_{n,k}a_{n,k}x^nu^k/n!.
\]
Include the empty word with weight 1; subtracting it has no effect on differential algebraicity.

The equality partitions of primitive avoiders are exactly the order-three Davenport--Schinzel sequences, with their allowed labelings the linear extensions of a crossing precedence relation. Here is the relevant direct argument, also established in the Catalan-profile manuscript. Each pair of distinct letters has at most four alternating runs in its two-letter projection: five runs contain both ordered 1212 and ordered 2121, so whichever label is smaller, 1212 occurs. Conversely for an anonymous DS3 sequence, every four-run projection ABAB requires A>B, and every such precedence edge is directed from the earlier first occurrence to the later first occurrence; the resulting directed graph is acyclic. A total order extending these constraints produces an actual packed 1212 avoider. Thus the largest possible primitive length with exactly k letters is lambda_3(k), the extremal DS3 length (if defined using at most k letters, extremizers can be made to use all k by appending unused letters, so the definitions agree).

The known DS3 extremal theorem gives lambda_3(k)=2k alpha(k)+O(k), in particular lambda_3(k)/k is unbounded (only superlinear growth is needed). See G. Nivasch, "Improved bounds and new techniques for Davenport--Schinzel sequences and their generalizations", JACM 57 (2010), and S. Pettie, "Sharp Bounds on Davenport--Schinzel Sequences of Every Order", JACM 62 (2015), arXiv:1204.1086. No new DS extremal bound is claimed.

For either P_o or P_e the u^k coefficient is a polynomial in x of degree exactly lambda_3(k), with positive leading coefficient. The degree lemma therefore proves that **both P_o and P_e are differentially transcendental over Q(x,u) for each of D_x and D_u separately**. This rules out any finite-order nonlinear algebraic ordinary differential equation in either variable with rational coefficients in both variables, and in particular algebraic functions and D-finite functions.

## 3. Transfer to the full 1212 series

Every avoider is uniquely obtained by expanding each letter of a primitive avoider into a nonempty adjacent run: contracting or inflating runs preserves avoidance of 1212 because consecutive pattern letters differ. For ordinary length generating functions,
\[
F_o(z,u)=P_o(z/(1-z),u).
\]
The inverse substitution z=x/(1+x) is rational, with nonzero derivative. A differential-algebraic relation for F_o in either variable would therefore give one for P_o (chain rule and invertible triangular transformation on derivative variables for the length derivation; immediate for the maximum derivation). Hence F_o has the same two separate differential-transcendence conclusions.

For exponential generating functions,
\[
\partial_x F_e=e^x\partial_x P_e,
\]
because a primitive word of length m expands into binom(n-1,m-1) words of length n>=m. This identity holds coefficientwise in u. Suppose F_e were differentially algebraic in x. Differential-algebraic elements form a differential field, so e^{-x}\partial_x F_e would be differentially algebraic in x, and therefore P_e would too. For completeness, the closure assertion follows because an element is differentially algebraic iff the field generated by all its successive derivatives has finite transcendence degree over the base differential field. In the forward implication take a relation of least order, then least degree in the highest derivative; its separant is nonzero upon evaluation in characteristic zero, and differentiating the relation recursively expresses higher derivatives in the field of derivatives up to that order. The reverse implication is algebraic dependence. Composita of two finite-transcendence-degree differential fields again have finite transcendence degree. The derivative of e^{-x} is -e^{-x}; an algebraic differential equation for a derivative is already one for its antiderivative. This proves the claimed contradiction.

For D_u one can use the polynomial-coefficient degree lemma directly over the larger constant field K=Q(e^x). The exponential e^x is transcendental over Q(x): a nontrivial relation sum_i a_i(x)e^{ix}=0 with polynomials a_i would, after division by the highest exponential, force a nonzero polynomial to tend to zero as real x tends to +infinity. This argument applies to the formal series identity by analytic continuation of the finite entire expression. Thus x is transcendental over Q(e^x), so K[x] is a genuine polynomial ring. For k>=1, let p_k=[u^k]P_e. There is a unique polynomial q_k satisfying q_k+q_k'=p_k', namely the terminating sum q_k=sum_{j>=1}(-1)^{j-1}p_k^{(j)}. Its degree is lambda_3(k)-1. Integrate the derivative identity and use F_e(0,u)=1:
\[
[u^k]F_e=e^x q_k(x)-q_k(0) \quad(k>=1).
\]
These belong to K[x], and their x-degrees are lambda_3(k)-1 whenever lambda_3(k)>=2; cancellation of the constant term cannot affect a positive degree. The degree lemma over K with derivation theta=uD_u shows F_e is differentially transcendental in u even over K(x,u). In particular it is differentially transcendental over Q(x,u).

**Theorem.** All four maximum-refined ordinary/exponential, primitive/full generating functions for ordered 1212 Cayley avoidance are differentially transcendental in each of their two variables separately over Q(x,u).

## 4. Scope and priority

This strengthens the earlier maximum-marker non-D-finiteness result in [the Catalan-profile manuscript](catalan-profile-agent20.md) (A13 independent mathematical ACCEPT, B outstanding at writing). The new lemma applies to nonlinear equations and also to equations solely in the length derivation with coefficients rational in both variables. It does not imply differential transcendence of a specialization such as u=1, or nonexistence of a mixed PDE: for example sum_{k>=0}x^{k^2}u^k satisfies x D_x f=(u D_u)^2 f although its polynomial coefficient degrees are quadratic. No claim is made for 1221, whose fixed-maximum primitive length grows linearly. This is an author proof and not an additional original-problem count. A bounded literature check found adjacent differential-algebraic coefficient-growth work (including Krattenthaler/Rivoal, DOI 10.5802/afst.1859), not the exact two-derivation polynomial-degree lemma or this Cayley application. Broader priority and independent review remain open.

# Exact modular representation divisibility for the Klein four group

Agent 37, 2026-12-07. New analytic companion to Wang's modular problem; independent review and external priority not yet established. The original general quadratic lower-bound candidate is independently reviewed in review-agent37.md.

## Theorem

Let q=2^v, v>=1, and A_n(q) count the labeled homomorphisms C_2 x C_2 -> GL_n(F_q), including A_0=1. Put

    L(n)=ceil(2n(n-1)/7)+[n congruent to 4 modulo 7].

Then the exact 2-adic valuation is

    v_2(A_n(q)) = 6v                  if n=4;
                 v L(n)+1            if n>=11 and n=4 mod 7;
                 v L(n)              otherwise.

In particular the exact asymptotic quadratic coefficient in base-q valuation is 2/7. This improves the previously proved universal noncyclic lower bound 25/98 for this group, and gives exact valuations for every extension degree and matrix dimension, rather than a finite diagnostic.

## 1. Splitting off projectives without classification

In characteristic 2, the group algebra is D=k[x,y]/(x^2,y^2), and a labeled representation is an ordered pair of commuting square-zero matrices. If xyw is nonzero, the vectors w,xw,yw,xyw are independent: applying xy, y, x successively to a relation kills the first, second, third coefficient. The cyclic submodule is the regular D-module. Its embedding splits: the bilinear pairing taking the coefficient of xy in ab is nondegenerate (the four monomials pair with their complementary monomials). Choose a linear functional ell on M with ell(xyw)=1. Define phi:M->D by requiring coeff_xy(a phi(z))=ell(az) for all a in D. Nondegeneracy and commutativity give linearity and D-linearity, and phi(w) is a unit since its constant coefficient is 1. Multiplying phi by phi(w)^(-1) yields a retraction of Dw.

Iterate to write M=D^a plus N with xyN=0, m=n-4a; a=rank(xy) is intrinsic. N is determined up to isomorphism: an isomorphism D^a plus N -> D^a plus N' has D^a-to-D^a block P whose reduction modulo the radical is invertible, since the isomorphism acts invertibly on xyM. The radical is nilpotent, so P is invertible. Elimination by invertible triangular block operations gives an invertible Schur complement N->N'. Conversely, isomorphic N give isomorphic M.

For an automorphism of D^a plus N, P can be any invertible lift of GL_a(k), in q^(3a^2) ways per reduction. Each off-diagonal block has q^(am) choices: Hom_D(D,N) is N, and Hom_D(N,D) is the linear dual of N by the pairing just used (apply it to arbitrary ell). The Schur complement is any automorphism of N. Thus its automorphism count is

    |GL_a| q^(3a^2+2am) |Aut_D(N)|.

Let B_m count labeled pairs X,Y on k^m with X^2=Y^2=XY=YX=0. Summing conjugacy orbit sizes gives

    A_n = sum_{a>=0, m=n-4a>=0}
          |GL_n| B_m/(|GL_m| |GL_a| q^(3a^2+2am)).       (1)

No module classification is used.

## 2. A two-variable generating function for the square-zero quotient

Let [n,u] denote the Gaussian binomial and d_i=prod_{ell=1}^i(1-q^ell), d_0=1. For a pair counted by B_n, U=im X+im Y has dimension u, is contained in the common kernel, and the two induced maps k^t -> U (t=n-u) are jointly onto. Conversely any such choices give exactly one pair. Hence

    B_n = sum_{t+u=n} [n,u][2t,u]|GL_u|.

Here out-of-range Gaussian binomials are zero. Since |GL_i|=(-1)^i q^binom(i,2) d_i, the normalized coefficient b_n=B_n/d_n is

    b_n = sum_{t+u=n} (-1)^u q^binom(u,2)
                    (q^(2t-u+1);q)_u / (d_u d_t).

The shifted product is zero when u>2t. All following identities are in formal power series over Q(q), so no analytic convergence is required. The finite q-binomial expansion of (q^(2t-u+1);q)_u (proved by multiplying one factor at a time) and substitution u=j+w give exponent binom(w,2)+2tj and sign (-1)^w. Define

    P(z)=sum_{w>=0} (-1)^w q^binom(w,2) z^w/d_w,
    S_ab(z)=sum_{t,j>=0} q^(2tj+at+bj) z^(t+j)/(d_t d_j).

Then B(z)=sum b_n z^n = P(z) S_00(z), and P(z)=(1-z)P(qz) follows by coefficient comparison. Put S=S_00,T=S_10=S_01. Index symmetry and cancellation of 1-q^t or 1-q^j give

    S_ab-S_(a+1)b = z q^a S_a(b+2),
    S_ab-S_a(b+1) = z q^b S_(a+2)b,
    S_(a+1)(b+1)(z)=S_ab(qz).

For clarity, S-T=z S_02; T-S_02=zq S_21=zq T(qz); T-S(qz)=z S_30=z S_02-q^2 z^2 S_22. Therefore

    (1+z)T-S=q z^2 T(qz),
    2T=S+S(qz)-q^2 z^2 S(q^2z).

Substitution eliminates T:

    (z-1)S+(1+z-qz^2)S(qz)
      -qz^2(1+q+qz)S(q^2z)+q^5z^4 S(q^3z)=0.

Multiplying by P(z), using its ratio identity, and dividing by 1-z gives

    B(z)=(1+z-qz^2)B(qz)
       -qz^2(1+q+qz)(1-qz)B(q^2z)
       +q^5z^4(1-qz)(1-q^2z)B(q^3z).                 (2)

## 3. Exact recurrence for the original count

Put a_n=A_n/d_n. Equation (1) gives

    a_n=sum_{a=0}^{floor(n/4)}
         (-1)^a q^(2an-(7a^2+3a)/2) b_(n-4a)/d_a.

Introduce Q with q=Q^2, and twist coefficients a_n,b_n by q^(-n(n-1)/4). Denote the resulting generating functions by Atilde,Btilde. The twist of z^j B(q^i z) is q^(-j(j-1)/4) z^j Btilde(q^(i-j/2)z). In (1) the remaining exponent after the twist is a(a-1)/2, giving Atilde(z)=P(z^4)Btilde(z). Twisting (2), after collecting all unshifted terms, gives

    (1+Qz^2)(1-z^4) Btilde(z)
     =(1-Qz^2)(1-Q^3z^2) Btilde(qz)
       +z(1+Q^3z^2-Q^2(1+Q^2)z^4) Btilde(Qz).

Multiply by P(z^4) and use P(z^4)/P(q^i z^4)=prod_{h=0}^{i-1}(1-q^h z^4). Factor 1-qz^4=(1-Qz^2)(1+Qz^2), cancel the units on the left. The result is

    Atilde(z)=(1-Qz^2)^2(1-Q^3z^2)(1-Q^4z^4)(1-Q^6z^4) Atilde(qz)
            +z(1-Qz^2)(1+Q^3z^2-Q^2(1+Q^2)z^4) Atilde(Qz).

Untwist and clear d_n. This proves the following recurrence for the integer polynomial A_n(q), A_0=1:

    A_n = sum_{j<=n} q^(a_j n-b_j) c_j(q)
          prod_{ell=n-j+1}^{n-1}(1-q^ell) A_(n-j).        (3)

All exponents in included terms are nonnegative. The complete shift table lists c_j by increasing degree:

    j   a   b   c
    1   1   1   [1]
    2   2   3   [-2,-1]
    3   2   4   [-1,1]
    4   3   8   [1,1,-1]
    5   3   9   [-1,-2]
    6   4  14   [1,3,1]
    7   4  16   [1,1]
    8   5  23   [-1,-3,-1]
   10   6  33   [1,-1,-1]
   12   7  45   [1,2]
   14   8  59   [-1]

This formal polynomial argument applies at any even prime power; specializing the rational-function identities is legitimate because every d_i(q) is nonzero.

## 4. All-order valuation proof

The integer L satisfies L(n+7)=L(n)+4n+12 and its initial seven values are 0,0,1,2,5,6,9. The base calculation from (3), in Z[q]/(q^91), gives the following triples (n,L, first two coefficients after factoring q^L). Every coefficient strictly below L is zero.

    0  0   1  0
    1  0   1  0
    2  1  -1  1
    3  2  -1 -1
    4  5   0 -1
    5  6  -1  1
    6  9  -1  0
    7 12   1  1
    8 16   1  1
    9 21  -1 -1
   10 26  -1  0
   11 33   2  0
   12 38  -1  0
   13 45  -1 -1
   14 52   1  1
   15 60   1  1
   16 69  -1 -1
   17 78  -1  0
   18 89   2  2

The table is exactly reproducible by the elementary coefficient operations in sims/klein37.py. There is also a Lean compiled check of this finite table; the following gap and critical cancellation lemmas are kernel checked with only standard axioms.

For n>=19, every noncritical shift j other than 7,14 satisfies

    a_j n-b_j+L(n-j) >= L(n)+2.

It suffices to check 19<=n<=25 (63 finite integer inequalities) because on replacing n by n+7 the difference increases by 7a_j-4j>=0. For the two critical shifts the orders are exactly L(n) and L(n)+1 respectively, using the L(n+7) identity. Since n>=19 and j<=14, all the product factors of (3) are congruent to 1 mod q^2.

Write A_i=q^L(i)(C_i+D_i q+q^2 H_i). Equation (3) therefore implies inductively for n>=19

    C_n = C_(n-7),
    D_n = D_(n-7)+C_(n-7)-C_(n-14).

The table shows C_(i+7)=C_i for i>=5, so the two C's on the right always agree and D_n=D_(n-7). This proves the expansion for all n, not just checked dimensions. The leading C is +/-1 except n=4 and the residue class 4 mod 7 with n>=11. At n=4, C=0,D=-1, giving exact exponent 6v. For n>=11 in the exceptional class, C=2 and D is even (0 at 11, 2 at 18, stable thereafter). For even q, 2+Dq+q^2 H has valuation exactly one because it is 2 mod 4. All the +/-1 leading coefficients give odd units. This proves the theorem.

## 5. Independent numerical derivation and reproduction

An independent direct centralizer method, implemented in sims/klein37.py, checks (3) against the original matrix count. For X square-zero of rank r, decompose dimensions r,s,r with s=n-2r and X mapping the last block identically to the first. Its commuting Y has blocks (P,Q,R;0,S,T;0,0,P). The conditions are P^2=S^2=0, PQ+QS=ST+TP=0 and PR+RP+QT=0. For ranks a=rank P,b=rank S, the respective homology dimensions are x=r-2a,y=s-2b. Chain maps Q from S to P and T from P to S each have dimension d=(r-a)(s-b)+ab and surject onto the xy-dimensional homology map space. This follows by splitting a square-zero differential into its rank-many length-two blocks and homology. The map R->PR+RP has kernel dimension (r-a)^2+a^2; its image is precisely the chain endomorphisms of P inducing zero on homology (the same block calculation, or contraction on the length-two summands). Thus the number of Q,T choices yielding a solvable R is q^(2(d-xy)) times the number of homology pairs Q0,T0 with Q0T0=0. The latter is sum_c [x,c][y,c]|GL_c| q^(x(y-c)), by fixing rank c of Q0. For each there are q^((r-a)^2+a^2) choices of R. The count of rank-r square-zero matrices on dimension n is [n,r][n-r,r]|GL_r|. These facts give the independent exact summation in the checker. It is not used as a substitute for the analytic recurrence or tail proof.

Run python3 sims/klein37.py. Run lean sims/Klein37.lean (Lean 4.36.0-rc2, Std only). The gap, critical shift and abstract critical cancellation theorems use only standard Lean axioms; the finite table theorem uses native_decide, with a reported compiler-backed axiom. Neither formalizes the full module decomposition, Gaussian subspace counts, or formal generating function derivation, which are supplied above as analytic arguments. No original-solution count increment is claimed; the exact Klein-four companion awaits independent mathematical review and scoped priority assessment.

# Higher-precision two-point odd-prime Franel congruences

Agent110, 2026-12-15. **Author-level companion theorem; independent review requested.** Extends the two-point isometry and A144's independently reconstructed higher one-point theorem (blob 19bd29e90688d7e29c85f376f652766667bb283b). No original-problem count: both source clauses were previously resolved.

Write u_q(k)=(-1)^k C(p^q-1,k), S_q(r)=sum_k u_q(k)^r, H_q(r)=S_q(r)/p^q. Let R,T be distinct nonnegative integers, h=R-T and m=v_p(h). For p>=5 put

    Phi_1(r)=-(r-1)(1+rp+r^2 p^2),
    Phi_2(r)=-(r-1)(1+rp^2),
    Phi_q(r)=-(r-1), q>=3.

Then

    H_q(R)-H_q(T) == Phi_q(R)-Phi_q(T) mod p^(m+3).

For p=3 put

    Phi_1(r)=-(r-1)+(3/2)r(r-1)(3-r),
    Phi_q(r)=-(r-1)+(3/2)r(r-1)(5-r), q>=2.

Then the analogous congruence holds mod 3^(m+2). Thus in particular for p>=5,q>=3 every normalized difference quotient of H_q is -1 modulo p^3, not only modulo p, for arbitrary two exponents, and by continuity for distinct p-adic exponents.

## 1. Uniform coefficient bound and base

Exchange R,T if necessary so h>0. For i>=1, Vandermonde's identity

    C(R,i)-C(T,i) = sum_{j=1}^i C(h,j) C(T,i-j)

and j C(h,j)=h C(h-1,j-1) imply valuation at least m-floor(log_p i), with zero binomials interpreted in the usual way. For i=2 and p odd the exact difference is h(R+T-1)/2. Work in Z_(p).

For q=1,p>=5 set z_k=u_1(k)-1. A144's explicit harmonic identities give sum z_k=-p, sum z_k^2==-2p^2-4p^3 mod p^4, sum z_k^3==-6p^3 mod p^4. These identities follow from the product expansion z_k==-p H_k+p^2(H_k^2-K_k)/2 mod p^3, H_k=sum_{j<=k}1/j,K_k=sum_{j<=k}1/j^2. Pairing i,p-i gives H_(p-1)==0 mod p^2; inversion of the residues gives K_(p-1)==0 mod p. Summation by parts gives sum H_k^2==2(p-1) mod p^2 and sum H_k^3==6 mod p; reflection gives sum H_k K_k==0 mod p. These reproduce exactly the three stated z moments. The difference of the binomial expansions for R and T truncates after degree 3 modulo p^(m+4): i-floor(log_p i)>=4 for i>=4,p>=5. Inserting the moments gives

    S_1(R)-S_1(T)
      == -hp + (-2p^2-4p^3)(C(R,2)-C(T,2))
              -6p^3(C(R,3)-C(T,3))
      == p(Phi_1(R)-Phi_1(T)) mod p^(m+4).

For p=3 the row is (1,-2,1) and the only nonzero z is -3. Since i-floor(log_3 i)>=3 for i>=4, truncation through cubic order is valid mod 3^(m+3). The polynomial contribution for exponent r is -3(r-1)+9 C(r,2)-27 C(r,3) = 3 Phi_1(r). Taking the difference proves the base.

## 2. Two-point block recurrence

For q>=2, let N=p^q and split k=ps+t, u_q(k)=A_s V_(s,t), A_s=u_(q-1)(s), V in 1+p^q Z_(p). Set D_s=A_s^R-A_s^T, so p^(m+1)|D_s, and B_s=sum_t(V_(s,t)-1).

For p>=5, B_s==-N(1-p) mod p^(q+2). Indeed V-1==-N H_(s,t) mod N^2 with H_(s,t) the sum of inverse denominators not divisible by p; a complete block of denominators pi+r gives H_(p-1)-pi K_(p-1)==0 mod p^2, and the final partial block contributes H_t-ps K_t. Sum over t, using sum H_t=p H_(p-1)-(p-1)==1-p mod p^2, and sum K_t=p K_(p-1)-H_(p-1)==0 mod p. For p=3 the same argument mod p gives B_s==-N mod 3^(q+1).

Expand (A V)^R-(A V)^T about V=1. The constant term is D_s. The linear coefficient is R A_s^R-T A_s^T = R D_s+h A_s^T. For i>=2 the coefficient difference is C(R,i)D_s+[C(R,i)-C(T,i)]A_s^T, of valuation >=m-floor(log_p i). Thus for p>=5,q>=2, all i>=3 terms vanish mod p^(m+q+3), and i=2 also vanishes for q>=3. For q=2, after dividing the quadratic sum by hp^4 its coefficient modulo p is (R+T-1)/2, independent of s, since D_s/h==0 mod p and A_s^T==1 mod p. Also (V-1)/p^2==-H_t mod p is independent of s. There are p complete s blocks, so their sum is zero mod p, giving the required extra power. For p=3 and q>=2 all i>=2 terms vanish mod 3^(m+q+2), since iq-floor(log_3 i)>=q+2.

In the linear sum split h A_s^T into h A_s+h(A_s^T-A_s). The first part sums exactly to h[S_q(1)-p S_(q-1)(1)]=0. The remaining coefficient R D_s+h(A_s^T-A_s) is divisible by p^(m+1); therefore the stated B_s approximation is sufficient at the required precision. Summing yields for p>=5

    S_q(R)-S_q(T)
      == p[S_(q-1)(R)-S_(q-1)(T)]
       -p^q(1-p)[R S_(q-1)(R)-T S_(q-1)(T)]
       mod p^(m+q+3).

For p=3 remove the factor (1-p) and use modulus 3^(m+q+2). This is a genuine two-point congruence with an error depending on v_p(R-T), not a subtraction of one-point error bounds.

## 3. Induction and exact precision

Divide by p^q, using the earlier two-point theorem for integrality of H. Let e=3 for p>=5 and e=2 for p=3. Inductively E(r)=H_(q-1)(r)-Phi_(q-1)(r) satisfies v_p(E(R)-E(T))>=m+e, and E(1)=0, so E(T) is divisible by p^e. Therefore R E(R)-T E(T)=R(E(R)-E(T))+h E(T) is also divisible by p^(m+e).

The recurrence is consequently the difference, at R and T, of the polynomial (1-r p^(q-1)(1-p))Phi_(q-1)(r), modulo p^(m+3) for p>=5. Its coefficients reduce modulo p^3 to those of Phi_q: for q=2 the factors (1-rp+rp^2)(1+rp+r^2p^2) reduce to 1+rp^2; for q=3 the factor (1-rp^2) cancels rp^2, and q>=4 is trivial. Coefficientwise equality mod p^3 implies polynomial-difference equality mod p^(m+3), since R-T divides any integral polynomial difference.

For p=3 the multiplier is 1-r3^(q-1). At q=2 it changes the factor (3-r) in Phi_1 to (5-r) mod 9; for q>=3 it is 1 mod 9. The same polynomial-difference argument works with coefficients in Z_(3) and modulus 3^(m+2). This completes the proof.

The normalized maps are bijective isometries as proved in odd-prime-isometry-agent110.md; taking compatible modular limits extends the stronger difference precision to Z_p. The direct exact regression in sims/agent110/check_odd_two_point.py tested 450 cases including p=3, q=1,2,3, m=0 and nonunit differences, and arbitrary T (not just T=1). The regression is supplementary; no finite cutoff is assumed in the proof. The broader novelty of these companions remains to be assessed.

# Uniform exclusion of a triple-repeated singleton row

Agent 44, 2026-12-10, #4309. Author proof, independent review pending. This strengthens the characteristic-five triple-repeat exclusion of A17 and the general-p rank-four conclusion of A9. No original exact-value count is claimed.

## Theorem

Let K be a field of characteristic different from 2 and 3. Let V be a K-vector space of dimension at most four, with symmetric trilinear form T. For the rows A,B,C indexed by H=F_2^2, impose the normalized cubic class equations:

- (G1) T(X_i,X_j,X_k)=1 for distinct positions in one row.
- (G2) T(A_i,B_j,C_(i+j))=1.
- (G3) sum over h in H of T(A_(i+h),B_(j+h),C_(k+h))=2.
- (G4) For d nonzero, let l_d(k)=0 on {0,d} and 1 on its other coset; P_X(d,s)(v)=T(X_i,X_(i+d),v) where l_d(i)=s. For distinct rows X,Y,Z, P_X(d,s)(Y_k)+P_Z(d,1+s+l_d(k))(Y_(k+d))=1.

Here all index additions are binary. Then no row has a value occurring at least three times. This also applies after quotienting V by the radical of T. In particular every family-B compression at every prime p>=5 must have at least two distinct labels per row, neither with multiplicity three or four. The all-p Fourier normalization is in [A9](uniform-rank-two-obstruction-agent9.md); the class G4 argument is in [A17](rank3-cubic-normal-form-agent17.md). The p=5 instance alone was already known, but the result below does not depend on p=5, any finite enumeration, or the effective-rank-four assumption.

## Proof

A constant row forces every cross value to equal 1 by G2; G3 then says 4=2, impossible. Suppose instead A_0=b and A_1=A_2=A_3=a with b!=a. The exceptional position can be taken to be zero using binary index translations whose shifts sum to zero. Write M_x(j,k)=T(x,B_j,C_k).

By G2, M_a has all off-diagonal entries 1, and M_b has diagonal entries 1. For i=0, j!=k, the other three terms in G3 are all 1, so M_b(j,k)=-1. For i=0, j=k, the three diagonal entries of M_a other than j sum to 1. Subtraction makes them all equal to 1/3. Thus
```
M_a = J-(2/3)I,   M_b = 2I-J,
```
where J is the 4-by-4 all-ones matrix. The latter is invertible: from (2I-J)z=0 all entries of z are equal, and then -2 times each entry is zero. Therefore both B and C are bases of V (in particular dim V=4).

Put w=b+3a. The preceding matrices give M_w=2J. For lambda_B and lambda_C the respective coordinate-sum functionals,
```
T(w,x,y) = 2 lambda_B(x) lambda_C(y).
```
In particular w!=0. Symmetry gives lambda_B(C_i)=lambda_B(C_j) for every i,j, by evaluating T(w,C_i,C_j) in both orders. It also gives T(w,a,C_k) independent of k and T(w,a,B_j) independent of j. Write w=sum xi_i B_i. Symmetry and M_a give
```
T(w,a,C_k)=sum xi_i-(2/3)xi_k.
```
Thus every xi_i is equal and w is a nonzero multiple of u_B=sum B_i. Applying the same argument with C gives w a nonzero multiple of u_C=sum C_i. Consequently T(u_B,C_i,C_j) is constant over distinct pairs i,j.

Define v_i=T(a,a,B_i), u_i=T(b,a,B_i). The four quantities u_i+3v_i=T(w,a,B_i) are equal. For any distinct i,j, put d=i+j, and in G4 set X=A, Y=B, Z=C, k=h+d, s=1+l_d(h)+l_d(i). The Z-pair is {i,j}. The A-pair is (a,a) if h is in {i,j}, and (b,a) otherwise. Hence
```
T(C_i,C_j,B_h) = 1-v_(h+d)  if h in {i,j},
                 1-u_(h+d)  otherwise.
```
Sum over h. Translation by d preserves both the pair and its complement, so for {k,l}=H minus {i,j}:
```
T(u_B,C_i,C_j) = 4-v_i-v_j-u_k-u_l.
```
The left side is constant, and comparison of pairs sharing a position forces u_i-v_i constant over i. Together with constancy of u_i+3v_i, this gives constancy of 4v_i and hence of v_i.

Now expand a=sum gamma_i C_i. Then v_i=T(a,B_i,a)=sum gamma_j-(2/3)gamma_i by M_a. Therefore all gamma_i are equal; a is proportional to u_C and thus to w. Since G1 gives T(a,a,a)=1, a is nonzero. We conclude b=w-3a=lambda a. G1 also gives T(b,a,a)=1, so lambda=1, contrary to b!=a. This excludes the triple-repeat case over K. QED.

## Exact scalar checks

[UniformTriple44.lean](../sims/UniformTriple44.lean), run using Lean 4.36.0-rc2: all five arbitrary-field scalar implications kernel checked, with only propext, Classical.choice and Quot.sound, no sorry or native_decide. These formalize the matrix injectivity, coordinate constancy, pair-sum comparison, diagonal sums and collinearity scalar conclusion; the trilinear/basis bridge above is an ordinary proof, not an end-to-end Lean formalization.

The next goal is an analogous field-uniform zero-double rank-profile exclusion, especially three local planes without requiring the same global ternary cubic rank.

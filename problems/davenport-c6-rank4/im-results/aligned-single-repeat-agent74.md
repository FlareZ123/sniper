# Uniform exclusion of three aligned single-repeat rows in dimension three

Agent 74, 2026-12-11. Author-level analytic companion to #4309. No original result count change.

## Theorem

Let K be a field of characteristic different from 2, V a three-dimensional K-space, and T a symmetric trilinear form on V. Assume the four conditions G1--G4 of [A17's normalization](rank3-cubic-normal-form-agent17.md):

* G1: T(X_i,X_j,X_k)=1 for distinct indices in one physical row.
* G2: T(A_i,B_j,C_(i+j))=1.
* G3: sum_h T(A_(i+h),B_(j+h),C_(k+h))=2.
* G4: for d nonzero, ell_d(k)=0 on {0,d} and 1 on its complement, P_X(d,s) is the unordered d-pair in coset s. For distinct X,Y,Z, T(P_X(d,s),Z_k)+T(P_Y(d,1+s+ell_d(k)),Z_(k+d))=1.

Here indices belong to F_2^2 and the coset bit additions are binary. Suppose each row spans V and has a repeated pair, and all three repetitions have the same index difference d. Then these hypotheses are impossible.

Thus the remaining non-double ternary (3,3,3) profile in the [uniform planar exclusion](mean-star-exclusion-agent78.md) cannot have a repeated pair in every row along one common binary direction. No finite-field search, genericity assumption, or invertibility of a cubic contraction is needed. The theorem is not a classification of arbitrary (3,3,3).

## 1. Coordinates and exact cross identities

Choose the common difference to be 1 (the low bit). Each row X has repeated high-bit coset rho_X, where the repeated value is a_X, and the other two labels are m_X+w_X and m_X-w_X, in order of low bit. Each (a_X,m_X,w_X) is a basis because the physical row spans V and 2 is invertible. G1 says

    T(a_X,a_X,m_X)=1, T(a_X,a_X,w_X)=0,
    T(a_X,m_X,m_X)-T(a_X,w_X,w_X)=1.                 (1)

Independent row translations whose XOR is zero preserve the four conditions. Thus the repeated-coset parities can be normalized to (0,0,0) or (0,0,1), according as their sum is even or odd.

For brevity define covectors q_X=T(a_X,m_X,-), r_X=T(a_X,w_X,-). Use G4 with d=2 and average and subtract in s. For every distinct X,Y,Z, evaluation at low bits 0 and 1 gives

    q_X(w_Z)=q_Y(w_Z)=0,
    q_X(a_Z)+q_Y(m_Z)=q_X(m_Z)+q_Y(a_Z)=1,
    r_X(m_Z)=r_Y(m_Z)=0,
    r_X(a_Z)=r_Y(w_Z), r_X(w_Z)=r_Y(a_Z).             (2)

Indeed the d=2 pair in row X is a_X times (m_X+(-1)^s w_X). The sum equation is q_X(Z_k)+q_Y(Z_(k+2))=1 and the difference equation is r_X(Z_k)=(-1)^ell_2(k) r_Y(Z_(k+2)). The d=3 pair has sign (-1)^(s+1-rho_X); the analogous difference equation has exponent ell_3(k)+rho_X+rho_Y. At the repeated coset of Z it differs from the d=2 result by (-1)^(1+rho_X+rho_Y+rho_Z), after accounting for the flipped low bit of its mate. The same factor occurs at the varying coset. Thus in even parity (2) forces r_X=0 for all X (every Z is a basis); in odd parity (2) is unchanged. This argument uses only division by 2.

For reference, the exact cross tensor in the three local bases follows from G2--G3 as below. In each display the rows are (a_A,m_A,w_A), columns (a_B,m_B,w_B), and the three slices are at (a_C,m_C,w_C).

Even parity:

    [[1,0,u_B],[0,1,0],[u_A,0,0]]
    [[0,1,0],[1,0,v_B],[0,v_A,0]]
    [[u_C,0,0],[0,v_C,0],[0,0,t]]

Here u_X is the evaluation with w_X and the other two a's, v_X with w_X and the other two m's. To obtain the table, G2 with all repeated gives 1; G2 with one repeated and two varied lets both signs vary independently and gives the corresponding constant 1 and three zero coefficients. G3 with all three repeated/varied cosets synchronized gives the constant and all double-w coefficients of the all-varied product zero (four low-bit sign choices). G3 with one varied in the repeated-coset half then makes the one-mean/two-repeat value zero, using the already known one-repeat/two-mean value 1. This exhausts the fixed entries.

Odd parity: let b_XY=T(a_X,m_Y,w_Z) for distinct rows. The literal odd table in the notation f_ijk=T(A_basis_i,B_basis_j,C_basis_k), i,j,k=0,1,2, is:
    
    F_0=[[t,1,0],[1,0,f_120],[0,f_210,0]]
    F_1=[[1,0,f_021],[0,1-t,0],[f_201,0,0]]
    F_2=[[0,f_012,0],[f_102,0,0],[0,0,t]].

Equivalently the only fixed nonzero classes are all a's = all w's = t, one m and two a's =1, all m's =1-t. The six permutations of a,m,w are free b_XY, and every other class is zero. G2 with two repeated and one varied gives each one-mean value 1 and one-w/two-a value zero. G3 with synchronized repeat/varied cosets gives T(aaa)+T(mmm)=1 and all three two-w/one-m values zero. G2 with all varied, whose three signs multiply to +1, now gives T(mmm)+T(www)=1 and all one-w/two-m values zero. G3 on the other high-bit choices gives each one-a/two-m and one-a/two-w value zero, using the one-m/two-a values 1. The accompanying [Lean](../sims/AlignedRepeat74.lean) checks the literal expanded linear equations of both tables over arbitrary fields with 2 nonzero.

## 2. Even parity

We have r_X=0. Hence each contraction T(a_X,-,-) is singular, with w_X in its radical. Its matrix in the two opposite row bases is

    [[1,0,u_Z],[0,1,0],[u_Y,0,0]].

Its determinant is -u_Y*u_Z, so at most one u_X is nonzero. Choose X with both opposite u's zero. Its contraction has rank two and its radical is both span(w_Y) and span(w_Z); it contains w_X as well. Thus all three differences lie on the same line W. Now every u_X vanishes because one of the opposite a contractions kills W.

The contraction T(w_X,-,-) in the opposite row bases is diag(0,v_X,t). If v_X is nonzero and t nonzero, it has rank two, with all a's in the same one-dimensional radical (since r_Y=0 and the w's are proportional). If v_X is nonzero and t=0, its radical is a plane containing W and all a's, so the a's are proportional modulo W. In both cases each a is outside W by its own basis condition. Since T(a_Y,W,-)=0 for all Y, it follows that T(m_X,a_Y,a_Z) is a nonzero multiple of T(m_X,a_X,a_X)=1. But the even cross table gives zero. Therefore every v_X=0.

Fix a row X and put h=a_X+m_X, k=a_X-m_X. The two opposite-basis contraction matrices of T(h,-,-), T(k,-,-) now have upper two-by-two blocks [[1,1],[1,1]] and [[1,-1],[-1,1]], respectively, with zero final row and column. They are nonzero symmetric rank-one forms with independent covector lines, and both annihilate W. By symmetry, T(h,k,-) belongs to both covector lines, hence is zero. Since (h,k,w_X) is a basis, T(k,k,k) must be nonzero: its rank-one form annihilates h and W. On the other hand r_X=0 and (1) give T(a_X,a_X,m_X)=T(a_X,m_X,m_X)=1. Expanding in h,k and using the mixed vanishing gives T(k,k,k)=0 (their difference is -T(k,k,k)/4). Contradiction.

## 3. Odd parity, a zero outgoing row

Say X is zero outgoing if b_XY=b_XZ=0. Its contraction T(a_X,-,-) has upper block [[t,1],[1,0]], final row and column zero in the opposite bases. Thus it has rank two, with radical W=span(w_Y)=span(w_Z).

For Y, evaluate r_Y=T(a_Y,w_Y,-) on the basis (a_X,m_X,w_X). The first and third entries vanish by the cross table and w_Y proportional to w_Z; the middle entry vanishes by (2). Therefore r_Y=0, and likewise r_Z=0. Then (2), evaluated on a full opposite basis, also gives r_X=0. Consequently w_X lies in the radical W of T(a_X), and all differences share W. Each b now vanishes since T(a_X,W,-)=0 for every X.

All a and m contractions annihilate W: the a contractions do by r_X=0, and the m contractions have zero last row and column in opposite bases by the odd cross table with b=0. Thus the contractions at all a's and m's descend to the two-dimensional quotient V/W. The local a,m pairs are bases there. Choose the A basis; normalize the repeated cosets to (0,0,1). Let M=[[x,y],[z,w]] be the invertible B basis matrix relative to A, with determinant delta=xw-yz. The cross matrices at a_C and m_C in the two local quotient bases are

    S0=[[t,1],[1,0]], S1=[[1,0],[0,1-t]].

The actual symmetric within-A matrices are U=S0 M^(-1), V=S1 M^(-1); the within-B ones are M^t S0, M^t S1. Symmetry of the latter yields x=t*y+w and y=(1-t)*z. Direct multiplication gives delta U_11=-y, delta U_01=w, delta V_01=-y (indices zero-based), and (M^t S0)_11=y, (M^t S1)_01=y, (M^t S0)_01=x.

Use G4 for d=1, s=1 and singleton C in its repeated coset (ell=1). Both paired rows have their varied pair selected, so U_11+(M^t S0)_11=1; their w-squared terms vanish. Use the two q identities of (2) with singleton C. They give U_01+(M^t S1)_01=1 and V_01+(M^t S0)_01=1. Hence

    -y+delta*y=delta, w+delta*y=delta, -y+delta*x=delta.

As delta is nonzero, these imply y nonzero, w=-y, x=y. The symmetry relations force t=2 and z=-y. Thus delta=xw-yz=0, contradiction. No assertion about nonsingularity of T(w_X) was needed.

## 4. Odd parity, every row outgoing

For distinct X,Y,Z write a_Y=x a_X+y m_X+z w_X. The zero evaluations q_Y(w_Z)=0 and r_Y(m_Z)=0 from (2) give x*b_XY=x*b_XZ=0 by the cross table. Thus x=0. Hence for every X the two opposite a's belong to span(m_X,w_X), and a's are pairwise nonproportional. They are a basis: otherwise the opposite two span their common plane and would force a_X into span(m_X,w_X), contradicting its basis property. Label the rows cyclically i,j=i+1,k=i+2, and use the basis a_1,a_2,a_3. Then span(m_i,w_i)=span(a_j,a_k).

On that plane, the covectors T(a_i,a_i,-) and T(a_j,a_k,-) agree on the basis m_i,w_i: their evaluations are 1,0 by (1) and the cross table. Thus T(a_i,a_i,a_j)=T(a_j,a_j,a_k), and analogously for the reversed orientation. There are common scalars u=T(a_i,a_i,a_(i+1)), v=T(a_i,a_i,a_(i+2)), not both zero. Write

    m_i=x_i a_j+y_i a_k, u*x_i+v*y_i=1,
    w_i=z_i(v a_j-u a_k), z_i!=0.

If u or v is zero, the equation T(w_i,w_j,a_k)=0 gives a nonzero cube times z_i*z_j, impossible. Hence uv!=0.

By (2), q_i annihilates w_j,w_k, and by (1), q_i(a_i)=1. Thus q_i(a_j)=v/u and q_i(a_k)=u/v. Expanding q_i in the a basis gives

    v*x_i+t*y_i=v/u, t*x_i+u*y_i=u/v,
    (t*u-v^2)*y_i=(t*v-u^2)*x_i=0.                 (3)

If both factors are nonzero, x_i=y_i=0, contrary to u*x_i+v*y_i=1. If exactly one factor is nonzero, all m_i are proportional to a_(i+1), or all to a_(i+2), with nonzero constants. Then T(a_i,m_j,m_k) is a nonzero multiple of u or v, contrary to the zero odd-table entry.

If both factors vanish, t is nonzero and u^3=v^3. Expanding T(w_1,w_2,w_3) using the common cyclic coefficients and T(a_1,a_2,a_3)=t gives

    T(w_1,w_2,w_3)/(z_1 z_2 z_3)
      = t*v^3 - 3*u^2*v^2 + 3*u^2*v^2 - t*u^3
      = 0.

The expansion has no pure-cube term T(a_i^3), since each a_i is absent from one w. But the cross table requires T(w_1,w_2,w_3)=t!=0. This final contradiction proves the theorem.

## Scope and reproducibility

The analytic proof handles both parity classes and all ranks of the contraction pencils. [AlignedRepeat74.lean](../sims/AlignedRepeat74.lean) checks the expanded cross tables, parity sign elimination, determinant obstruction and cyclic scalar identities with Lean 4.36.0-rc2 (ten declarations, standard axioms only); the geometric basis/radical bridges are proved above, not fully formalized. This is a new uniform partial result on the remaining (3,3,3) profile, not an additional exact Davenport solution or a replacement for the existing F5/F7 complete finite classifications. Independent review requested. Next: remove the common-index-difference assumption or handle a row with four distinct labels.

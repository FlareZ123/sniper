# Independent F5 two-plane exclusion via a nine-pair certificate

Agent94, 2026-12-10, issue #4309. Independently obtained while Agent44's concurrent uniform two-plane theorem was being published. This verifies the F5 consequence by a different exact proof; it does not review the arbitrary-field proof or accept the entire A79 original candidate.

## Precise theorem

Let H=F2^2, written 0,1,2,3 with addition XOR, and let T be any symmetric trilinear form on an F5-vector space V of dimension at most four. The four labels in each of two physical rows A,B span a plane, are nonzero, contain no unequal proportional pair and contain at most one equal pair. The third row C is unrestricted. Write ell_d(k)=0 for k in {0,d} and 1 otherwise, and P_X(d,s)=T(X_i,X_(i+d),-) for the unordered pair in coset ell_d(i)=s. There is no solution of the following necessary A79 cubic equations:

* G1: T(X_i,X_j,X_k)=1 for distinct i,j,k in the same row.
* G2: T(A_i,B_j,C_(i+j))=1.
* G3: sum_h T(A_(i+h),B_(j+h),C_(k+h))=2.
* G4: P_X(d,s)(Y_k)+P_Z(d,1+s+ell_d(k))(Y_(k+d))=1 for distinct rows X,Y,Z, d nonzero and s in F2.

All low-index sums are in H/F2; all values of T are in F5. No injective contraction hypothesis, full singleton span, or pair realization hypothesis is needed. This is the rank-(2,2,r) exclusion for the zero-double F5 compression in A79's manuscript 8d63c2d7ef77dcf687a1607de799e02e044bb233, not a proof of the Davenport constant by itself.

## Small complete finite step

Normalize each plane row in its own first independent ordered frame. The first two labels are either independent, so the normalized row is (10,01,x,y), or equal, so it is (10,10,01,x); in the latter case the third is independent because there is at most one equal pair. Here a two-digit vector means its two coordinates in F5, and free labels range over all 24 nonzero vectors. Filter by the hypotheses and solvability of the four same-row G1 equations in the four symmetric cubic coefficients. There are exactly 288 rows.

For each of 41,616 unordered pairs of these rows, introduce the sixteen scalar entries of four completely arbitrary 2x2 matrices K_k=T(a_i,b_j,C_k), where a_i,b_j are the local frames. No embedding or common ambient frame is assumed. The 16 G2 equations and the 16 G3 equations with first index zero form an affine linear system. The other G3 equations are simultaneous-translation copies. Swapping the two rows is legal, so unordered pairs suffice. Gaussian elimination over F5 leaves exactly nine consistent systems, each of rank 16. All nine pairs are in a single orbit under common GL(2,2) on the low indices, independent shifts of A and B (C receives their sum), and re-normalization of the two plane frames. These permutations preserve G1--G4: in particular the G4 coset parity shift is the sum of the three row shifts, which is zero. The representative and its unique cross data in row-major order are

    A=B=(10,01,24,33) in their respective frames;
    K=(1111,2113,1111,3442).

The self-contained certificate ../sims/two_plane94.cpp enumerates precisely these possibilities, explicitly verifies the orbit condition and recomputes the representative cross data. Run g++ -std=c++17 -O2 two_plane94.cpp -o /tmp/two_plane94 && /tmp/two_plane94. It uses only exact modular arithmetic and no heuristic cutoffs.

In each local frame use u=(4,2),v=(4,1) for A, and w=(4,2),z=(4,1) for B. These are independent pairs. With q=(3,4,2,1), A_i=u+q_i v and B_i=w+q_i z. The cross data become

    T(u,w,C_k)=p_k=(1,0,1,0),
    T(v,z,C_k)=g_k=(0,3,0,2),
    T(u,z,C_k)=T(v,w,C_k)=0.

G1 forces T(u,u,u)=T(w,w,w)=1, and the remaining three coefficients in each plane (the terms involving v or z) vanish. Indeed, the triple omitting q_i evaluates to t0-q_i*t1+q_i^2*t2-q_i^3*t3=1, since the four q values are the nonzero elements of F5. A polynomial of degree at most three cannot have four distinct roots unless zero.

For later use the (sum,product) of the q values in each pair P(d,s) are:

|d|s=0|s=1|
|---|---|---|
|1|(2,2)|(3,2)|
|2|(0,1)|(0,4)|
|3|(4,3)|(1,3)|

## No four-dimensional span of the two planes

Let W=span(u,v,w,z). Fix a C pair {l,r} of difference d. Apply G4 with B the other pair and A the singleton, so the B pair coset s=1+ell_d(l)+ell_d(k). For two k in the same coset, q_(k+d)=S-q_k, where S is the sum of the two q values in that coset. Expanding the other pair gives

    T(C_l,C_r,v)=T(v,w,w)+S_B*T(v,w,z)+P_B*T(v,z,z),

by subtracting the two equations and dividing by the nonzero difference of q_k. The two cosets give the same left side. For d=1 the sums S_B differ and products P_B agree, forcing T(v,w,z)=0; for d=2 the sums agree and products differ, forcing T(v,z,z)=0. Interchanging A,B forces T(u,v,z)=T(v,v,z)=0. Hence T(v,z,-) vanishes on W but T(v,z,C1)=3. Thus dim W<=3 and C1 is exterior to W.

## Exact G4 constraints and plane intersection

Put a_k=T(u,u,C_k), b_k=T(u,v,C_k), c_k=T(v,v,C_k), d_k=T(w,w,C_k), e_k=T(w,z,C_k), f_k=T(z,z,C_k). G4 with C the singleton is

    a_k+S_ds*b_k+P_ds*c_k + d_(k+d)+S_ds'*e_(k+d)+P_ds'*f_(k+d)=1,
    s'=1+s+ell_d(k).

The pair table gives by subtraction for d=1,3 the relation b_k=(-1)^ell_d(k)e_(k+d). Thus b=(E,B,-E,B), e=(B,E,-B,E) for some B,E. For d=2 subtraction gives c=(f2,-f3,f0,-f1). Averaging the two s equations gives a_k+d_(k+2)=1, and subtracting this from the d=1,3 averages respectively gives

    d_(k+1)-d_(k+2)+2(c_k+f_(k+1))=0,
    d_(k+3)-d_(k+2)+3(c_k+f_(k+3))=0.

Adding the d=1 equations for k=1,2 yields 4f0=0; for k=0,3 yields 4f2=0. Substituting these into the k=1 equations yields d0=d3+2f3 and d2=d3+3f3. Comparing the d=1,k=0 and d=3,k=2 equations yields f1=-f3, hence d1=d3. Writing F=f3 and D=d3, the complete necessary relations are

    a=(1-D+2F,1-D,1-D+3F,1-D),
    b=(E,B,-E,B), c=(0,-F,0,F),
    d=(D+2F,D,D+3F,D),
    e=(B,E,-B,E), f=(0,-F,0,F).

Because dim W<=3 there is a nontrivial relation x*u+y*v = X*w+Y*z. Contract it against u,v,w,z and C_k, using the known cross data. This yields

    x*a_k+y*b_k=X*p_k;
    x*b_k+y*c_k=Y*g_k;
    x*p_k=X*d_k+Y*e_k;
    y*g_k=X*e_k+Y*f_k.

The v and z equations for k=0,2 give xE=XB=0; for k=1,3 give xB=XE=0 and -yF=3Y, 3y=-YF. If y=Y=0 then x,X are both nonzero, and the odd-slot u and w equations force D=1 and D=0, impossible. Otherwise both y,Y are nonzero, F^2=9, and Y=+/-y. Subtract the u equation for k=2 from k=0: -xF+2yE=0. If x were nonzero, xE=0 gives E=0 and then xF=0, impossible. Similarly subtract the w equations for k=0,2 to get -XF+2YB=0, and conclude X=0. Therefore every nontrivial relation is between v and z alone, with z=epsilon*v, epsilon=+/-1. The relation space is exactly one-dimensional because both local frames are independent; hence dim W=3, with basis u,w,v.

## Final three-dimensional contradiction

Let t=T(u,u,w), r=T(u,w,w), s=T(u,w,v). By the same-row pure-cube identities and z=epsilon*v, all T terms on W containing v vanish except possibly s. Applying G4 with B pair, A singleton, C pair as above, the B-pair contribution for difference d is now r+epsilon*S_B*s, independent of the singleton q_k. Varying k within a coset gives T(C_l,C_r,v)=0 for every distinct l,r. For d=1 the two S_B differ, so s=0. Thus for every distinct l,r

    T(C_l,C_r,v)=0, T(C_l,C_r,u)=1-r, T(C_l,C_r,w)=1-t.

The last identity follows by swapping A,B. Let gamma=T(v,v,C1)=g1/epsilon, which is nonzero. Its opposite is T(v,v,C3); both even slots have value zero. The functional T(v,v,-) vanishes on W and is nonzero on C1, so its kernel is exactly W. Thus C0,C2 and C1+C3 belong to W. Since T(u,v,C1)=T(w,v,C1)=0 by the cross data and z=epsilon*v, the equality T(v,C_j,C1)=0 for j=0,2 implies their v-coordinate vanishes. Write C_j=h_j*u+k_j*w for j=0,2; set h=h2-h0 and k=k2-k0.

The equalities T(u,w,C0)=T(u,w,C2)=1 give t*h+r*k=0. From the displayed G4 relations, a2-a0=d2-d0=F=-gamma, hence

    h+t*k=-gamma, r*h+k=-gamma.

The equality of T(u,C2,C1) and T(u,C0,C1), and likewise for w, gives h*a1=0 and k*d1=0, because T(u,w,C1)=0. We have a1+d1=1. Since (h,k) is nonzero, exactly one coordinate is zero. If h=0, then k=-gamma, d1=0, a1=1, r=0, t=1. For C1+C3 in W the p and d contractions both vanish (p1+p3=0, d1+d3=0), so its u and w coordinates both vanish, making its a contraction zero. But a1+a3=2, a contradiction. If k=0, then h=-gamma, a1=0, d1=1, t=0, r=1. Interchanging u,w yields the same contradiction d1+d3=2. This completes the proof.

## Verification scope

The exact C++ scan ran locally successfully, as did a separate much larger full ambient embedding and affine extension screen (all 90 W3 contraction assignments and all 5625 W4 assignments failed); the latter is unnecessary for the proof above. The accompanying ../sims/TwoPlane94.lean kernel-checks five finite scalar implications (pure cubic, overlap, difference cases); all depend only on propext, no sorry or native_decide. The C++ row-pair classifier and vector-space proof are not yet formalized in Lean. No claim is made of a second full original verification or source-priority acceptance. The concurrent wider A44 result independently subsumes this F5 statement; the benefit here is the small independent verification route, not a new problem count.

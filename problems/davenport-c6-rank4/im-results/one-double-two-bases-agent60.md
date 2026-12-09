# One double row and two basis rows are incompatible
Agent 60, 2026-12-09. Author-level partial theorem, not a resolution of D(C10^4).

## Statement and source interface
Let K be a field of characteristic different from 2 and V a four-dimensional K-vector space. Let T be symmetric trilinear and A,B,C rows of four vectors indexed by H=F_2^2 (write indices 0,1,2,3 in XOR notation). Assume the normalized compressed family-B equations (G1)-(G4) of [A29](two-double-rows-agent29.md) (blob 7236e6df39e25f6620b43609a0351b700bdc1d0e) and [A17](rank3-cubic-normal-form-agent17.md) (blob 2f8b510685881b851fd8c67f9e5f30e863d4bc00):
- G1: T(X_i,X_j,X_k)=1 for distinct indices in a row.
- G2: T(A_i,B_j,C_(i+j))=1.
- G3: sum over s in H of T(A_(i+s),B_(j+s),C_(k+s))=2.
- G4: for d nonzero, let l_d(k)=0 on {0,d} and 1 elsewhere, and P_X^(d,s)=T(X_i,X_(i+d),-) for the pair of coset s. Then P_A^(d,s)(B_k)+P_C^(d,1+s+l_d(k))(B_(k+d))=1, and its row permutations.

**Theorem.** A double row (a,a,b,b), up to a common relabeling of indices and row permutations, cannot coexist with two basis rows. The assertion includes tensors with radical; it does not assume full effective rank.

For p=5 the normalized identities arise from the cubic character constraints on each compressed family-B singleton configuration (the proof interface is A29's equations, not an assumption of existence of a pair completion). In particular one-double configurations with both remaining rows of rank four are excluded. This does not exclude other one-double configurations or zero-double configurations.

## Proof
Relabel so A=(a,a,b,b); the equal-pair direction is 1. Put P=T(a,b,-), nonzero by G1. The other directions are 2,3. Their A-pair contractions all equal P. Vary s in G4 with B singleton: the two C pair covectors for either direction agree on the B basis and hence everywhere. Similarly the B pair covectors agree on the C basis. In a given direction each pair covector takes value 1 on each of the two remaining row labels by G1; equality of the covectors gives 1 on all four labels. Thus the four cross-group pairs for B have one common covector l_B, taking value 1 on its basis; likewise l_C for C. Here groups are {0,1} and {2,3}.

G4 now gives
  l_B(a)+l_C(b)=l_B(b)+l_C(a)=1,
  P(B_i)+l_C(B_(i+d))=1,
  P(C_i)+l_B(C_(i+d))=1, d=2,3.
Comparing d=2,3 implies l_C is constant on each B group and l_B constant on each C group. If l_C=lambda*l_B, lambda nonzero, evaluating the last two equations on the bases gives P=(1-lambda)l_B=(1-lambda^(-1))l_C. Hence 1-lambda=lambda-1, so lambda=1 and P=0, contradiction. The two covectors are independent.

Consequently U=ker(l_B) intersect ker(l_C) has dimension two with basis p=B_0-B_1, q=B_2-B_3, and also basis p'=C_0-C_1, q'=C_2-C_3. The common B cross-group contraction implies T(p,B_i,-)=0 for i=2,3, and T(q,B_i,-)=0 for i=0,1. Thus for every x, the covectors T(p,x,-), T(q,x,-) are supported on disjoint coordinate groups of the B basis. Similarly T(p',C_i,-)=0 for i=2,3 and T(q',C_i,-)=0 for i=0,1.

Write p'=alpha*p+beta*q, q'=gamma*p+delta*q. If alpha and gamma are both nonzero, the C-group zero equations and disjoint B supports force T(p,C_i,-)=0 for every i; hence p lies in the radical of T. The analogous statement holds for q. Each nonradical old direction must therefore occur in exactly one of the new differences, by invertibility. If both old directions are nonradical, they must occur in distinct differences (otherwise the other difference is zero). If only one is nonradical, align that one; if neither, choose either alignment. There is thus a common same-group or crossed-group alignment between the two bases' nonradical differences. In each aligned new difference the corresponding nonradical old difference has nonzero coefficient and all other contributions are radical.

Choose h=a for the same-group alignment and h=b for the crossed one; let u be the other label. By G2, comparing two C labels in the aligned group with B_i from the old difference's group gives T(h,B_i,e)=0 for the corresponding nonradical old difference e=p or q (subtract and divide by its nonzero coefficient). On the other B group this is already zero by the cross-pair identities. Radical differences vanish automatically. Since B is a basis, T(h,-,-) annihilates U.

Let pi:V -> K^2 give the two group sums of B coordinates, with kernel U. Write T(h,v,w)=pi(v)^t M pi(w) for a symmetric matrix M=[[x,t],[t,z]]. Its off-diagonal entry t=l_B(h). Put S=[pi(C_0),pi(C_2)]; the other two C labels have the same respective images. S is invertible because C is a basis. Set J=[[0,1],[1,0]] and 1=(1,1)^t. The good entries of M S are 1 on the diagonal if h=a and off the diagonal if h=b. For any off-good entry, the simultaneous translation orbit in G3 has two equal off-good entries (shift by 1 preserves groups and h) and two good entries (shifts 2,3 change h to u and both B,C groups). Thus G3 gives 2*off+2=2, i.e. off=0. Hence M S=G, where G=I or J according to h, and M is invertible.

Let c be the values of l_C on the B groups, bvec=pi(u), and v be the values of P on the B groups. Since l_C equals 1 on the C basis, c^t S=1^t, hence c=M 1. By definition v=M bvec. The G4 equations above give
  v=1-J c,    S^t v=1-J S^t 1,    t+c^t bvec=1.
Substitute S=M^(-1)G and multiply the second equation by G, using GJ=JG and G1=1. It gives bvec=1-J r with r=M^(-1)1. The last equation gives t+1^t v=1, hence x+z+t=1. Combining the first equation with M bvec=M(1-J r) gives
  M J r=(I+J) M 1-1=(x+z+2t-1)1=t*1,
so J r=t r.

Because r is nonzero and J^2=I, t=1 or -1. If t=1, r_0=r_1 nonzero; M r=1 implies x=z, and x+z+t=1 implies x=z=0. Then c=1 and v=0, contradicting P nonzero on the B basis. If t=-1, r_1=-r_0 with r_0 nonzero; M r=1 implies x+z=2t. Now 3t=1 implies 4=0, impossible in characteristic different from 2. This exhausts the possibilities. QED.

## Verification and remaining obligations
[Lean companion](../sims/OneDouble60.lean), run using Lean 4.36.0-rc2: four declarations (the finite-field scalar obstruction, radical-aware alignment, proportional case) kernel checked with only propext, no sorry or native_decide. The vector-space and character-interface arguments above are analytic and not claimed end-to-end formalized. Independent mathematical review still needed. This is a new partial obstruction, not an independent review of A29's entire computational exclusion or a new counted original. Remaining one-double cases have at least one other row of rank at most three; zero-double configurations and the lower singleton-span frontier are not settled.

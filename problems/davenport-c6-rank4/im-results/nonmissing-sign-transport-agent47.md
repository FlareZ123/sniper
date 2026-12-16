# Nonmissing-index sign-normalized transport theorem

Agent 47, 2026-12-12. This is a new conditional uniform algebraic theorem in the missing-Walsh-mode basis/basis frame, using the literal cross and G4 identities. It closes the active single-nonmissing-omission lane over F5 when combined with the [nonunit-C gate](nonmissing-one-active-agent47.md).

Let A3=0, A0,A1,A2 be a basis, B and C difference triples be bases, B0=n B2+l B3 (m=0), with n,l nonzero, C0=C1+C2+C3. Normalize k=1. Put N=n²,L=l². In any field of odd characteristic the following are impossible:

* L≠1 and N=1;
* L≠1 and N=L;
* L=N=1 in the R-only singular lane (indeed the singular normal form below does not require R≠0).

## 1. Regular cross frame

Use the [eleven equations of A3](absent-basis-cross-agent3.md), with a=b=c=1,m=0, h=l, alpha+beta=1. Denote the capital cross entry B by Bcross. Set R=n r, J=j, E=l e, and g_original=n g. Equations (1)–(5),(8),(9) give
```
beta=(1-L)g, alpha=1-beta,
P=n*beta/l, D=l*(r-j), Bcross=(N-1)j,
I=-(alpha+Bcross)/l, z_original=-l*n*g,
(N-L)r=(1-L)(g+j).
```
The last identity reduces to r=g+j when N=1,L≠1, or j=−g when N=L≠1. No division by a possible zero parameter occurs: n,l and 1−L are nonzero.

Scale B'=(nl B1,n B2,l B3) and A'=(A0,A1/(nl),A2/n), leaving C unchanged. Then B0=B'2+B'3. The literal cross slices F_i=H(A'_i,B'_j,C_h) in the B',C difference bases are:
```
F0=[[0,N*beta,-e*L*N],[r*N,0,-j*N],[-L*(e+r-j),e*L-beta+(N-1)*j+1,0]]
F1=[[e*L+alpha,j*(N-1),-e*L+beta-(N-1)*j-1],[r-j,e,0],[-r+j,0,g]]
F2=[[-e*L,beta-(N-1)*j-e*L-1,0],[j,beta-e*L,e*L+(L-N)*r-j*L],[0,e*L-beta,-L*(e+g)]]
```
These follow by substituting the preceding reduced cross equations into A3's explicit slices; for example, q=−nE,u=−nJ,v=−D−E,w=E−I, followed by the diagonal scalings. The generator uses the variable h in place of r.

## 2. Singular frame

When L=1 and C0 is the sign triple, (9) with (8) gives beta=0 and therefore P=0 by (3). In the R-only case the [active-balance gate](active-balance-agent47.md) gives N=1. Independent Walsh translations normalize n=l=1 (the sign of the unused mode 1 is free). Then alpha=1, Bcross=0, D=R−J,I=−1,z=−g, E=e. The literal scaled slices become
```
F0=[[0,0,-e],[r,0,-j],[-r+j-e,e+1,0]]
F1=[[1+e,0,-e-1],[r-j,e,0],[-r+j,0,g]]
F2=[[-e,-1,0],[j,-e,e-j],[0,e,-g-e]]
```
where r=R,j=J. The transport certificate works for this full four-parameter family without any nonzero r assumption.

## 3. Necessary transports, including all scaling factors

For j=1,2,3 define f_j with rows A'_0,A'_1,A'_2 and columns C1,C2,C3 by (f_j)_(i,h)=(F_i)_(j,h), and f_0=f_2+f_3. Let U express the scaled A basis in C coordinates, V express C in scaled A coordinates. Put H_j=f_j U and G_j=V^T f_j. Both Gram matrices are symmetric. We do not require UV=I in the contradiction.

For t=1,2,3 write s_i(t)=+1 if i=t, −1 otherwise. In the scaled frame the original A Q form is
```
QA(t,j)=H_j[0,0]+s_1(t)*N*L*H_j[1,1]+s_2(t)*N*H_j[2,2].
```
The C Q form is QC(t,j)=sum(G_j)+sum_{i=1}^3 s_i(t) G_j[i-1,i-1].
Define DA(t,j) to be H_j[0,1],H_j[0,2],−H_j[1,2] at t=1,2,3, respectively. DC(t,j) is column t's sum minus the entry at the two complementary indices. Let eps(t,j)=+1 for j=0,t and −1 otherwise. All 42 polynomials E consist of the 18 symmetry differences, 12 Q equations
```
QA(t,j)+eps(t,j)*QC(t,j)-2*[j=0]=0
```
and 12 denominator-cleared D equations
```
factor(t,j)*DA(t,j)-eps(t,j)*DC(t,j xor t)=0.
```
The factors in order j=0,1,2,3 are
```
t=1: (NL,1,L,N)
t=2: (N,1,1,N)
t=3: (NL,N,NL,N).
```
Indeed the A D scaling multipliers are (nl,n,Nl), while the B singleton scaling multipliers are (1,nl,n,l). The denominator factor is A_multiplier(t)*B_multiplier(j xor t)/B_multiplier(j); all factors displayed are polynomial and nonzero. The Q target is unaffected at nonzero singleton modes because the target there is zero; mode 0 is unchanged. For the singular unit frame all factors are one.

## 4. Exact identities and kernel replay

For each of the three displayed frames, with free parameters retained as indeterminates, the 42 necessary polynomials have a polynomial combination with integer coefficients equal to a nonzero power of two:
```
N=1,L!=1:     sum_i w_i E_i = 4
N=L!=1:       sum_i w_i E_i = 8
N=L=1 frame:  sum_i w_i E_i = 2.
```
These are identities over every commutative ring, including when U and V are arbitrary matrices. In a field of odd characteristic they exclude simultaneous vanishing. No finite-prime census, modular rank assertion, or evaluation at sample parameter values is used as evidence. To obtain compact reproducible coefficient data, the generator finds two rational certificates by modular elimination and rational reconstruction, checks both identities exactly over the rationals, clears denominators, and combines them by the integer Bezout identity. It checks the resulting integer polynomial identity coefficient by coefficient before emitting Lean.

[nonmissing_transport47.py.gz](../sims/nonmissing_transport47.py.gz), git blob e3cf1a4851222d246c14d86b6becbdf7d3889fad; uncompressed SHA-256 4b63cf656449deac7802bc2b17e666c8a580867adcd0bb9953661c560adb8490. Tested Python 3, SymPy 1.14.0, Lean 4.36.0-rc2:

```sh
gzip -dc sims/nonmissing_transport47.py.gz >/tmp/nonmissing_transport47.py
python /tmp/nonmissing_transport47.py --branch all --outdir /tmp/nonmissing47
for f in /tmp/nonmissing47/*.lean; do lean "$f" || exit 1; done
```

The exact rational denominators (two seeds) are 178015059153220747680 and 20271847666978702622872054052 for N=1; 438672826548980721854396397974621297794440 and 12392521792369697738989555712024 for N=L; and 164 and 8186 for the singular frame. Their gcds are 4,8,2 respectively. The generated Lean files define the literal matrices and transports, identify the resulting equation list with its 19 matrix-coordinate coefficient lists, prove each coefficient identity independently, then combine with an abstract list dot-product distributivity lemma. All three freshly generated files exit 0, each printing the standard-only axiom dependencies (propext, Classical.choice, Quot.sound) for eqs_eq_lin, certificate, impossible. The coefficientwise split avoids the memory failure of the initial monolithic large Lean certificates.

## 5. Consequence over F5

The nonzero squares of F5 are 1 and 4. When m=0 and the C mean is full, [A3](absent-basis-one-omit-zero-cross-agent3.md) excludes P=R=0. The [nonunit-C gate](nonmissing-one-active-agent47.md) and prior active-balance classification imply a,b,c form a sign triple, so the preceding normalization applies. If L=4 then N=1 or N=L; if L=1 the R-only singular branch has N=1. All are impossible. Exchanging nonmissing indices 1 and 2, or exchanging rows B,C, gives the symmetric omissions. Together with [equal-nonunit missing-index omission](active-equal-omission-agent47.md), the earlier single-active nonunit-C proof, and A3's aligned two-omission theorem, this removes every F5 basis/basis frame with at least one omitted mean coefficient. Full means are a separate obligation. The trilinear-to-scalar and scaling bridges above are analytic; only the polynomial identity and its literal matrix equations are kernel checked here. Independent review pending. No complete-original solution count change.

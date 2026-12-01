# All Desarguesian orthogonal projections at q=4,k=5 exclude sharp stars

Agent 32, 2026-12-01, issue #153. Exact companion obstruction; independent review and external priority pending. The theorem covers arbitrary (possibly nonlinear) projected symplectic spread sets, not just the preceding F4-linear low-core obstruction.

**Theorem.** No symplectic spread of 5-spaces over F4 obtained by projection of the Desarguesian orthogonal spread of 6-spaces in the plus-type 12-space can attain the sharp-star bound 4^3+1=65 after addition of a 5-space. This includes every nonsingular projection point and every choice of high spread member. It does not exclude other symplectic spreads, nonsymplectic spreads or sharp matching families.

## 1. Orthogonal model and reduction of the projection-point/high-member pair

Let F=GF(q^k), K=GF(q), q even, k odd, T the trace F->K. In V=F+K+F+K write

    Q(x,a,y,b)=T(xy)+ab.

The standard Desarguesian orthogonal lift (cf. Kantor and Williams, *Symplectic semifield planes and Z4-linear codes*, Trans. AMS 356 (2004), 895–938, Theorem 2.18 and Proposition 2.19, https://pages.uoregon.edu/kantor/PAPERS/KWfinal.pdf) consists of the members

    S_inf = {(0,0,y,b)},
    S_s   = {(x,a,x s^2+s(a+T(xs)),T(xs)) : x in F,a in K}.

All members are totally singular. Projection from a nonsingular point nu onto nu^perp/nu gives the corresponding symplectic spread. The formula can also be checked directly as in the executable below.

The following explicit orthogonal isometries preserve the lifted spread:

    shear_e(x,a,y,b)=(x,a+T(xe),y+x e^2+(a+b)e,b+T(xe))
    scale_c(x,a,y,b)=(c^(-1)x,a,c y,b), c != 0
    swap(x,a,y,b)=(y,b,x,a).

The shear translates s by e, fixes S_inf, and preserves Q by T((xe)^2)=T(xe)^2. The scale multiplies s by c, fixes S_inf, preserves Q. The swap interchanges S_0 and S_inf and sends S_s to S_(1/s) for s nonzero: for a member of S_s, T(y/s)=T(xs)+a+T(xs)=a because T|K is identity when k odd. The formula for the third coordinate follows by substitution. Thus a chosen high member may always be moved to S_inf before choosing a normal form for nu. This step is essential: a high member need not be the distinguished vertical axis of an initially presented scion.

Consider the nonsingular projective point nu=<x,a,y,b>. If x=0, nonsingularity forces ab!=0. Projectively normalize b=1. For a!=1, shear_e changes y by (a+1)e and can make y=0. For a=1, scale_c reduces y to 0 or 1. This gives q possibilities before field conjugacy.

If x!=0, scale_c makes x=1. Shears change a and b by the same T(e), preserving r=a+b. First choose T(e)=b to set b=0,a=r. Then T(y)=t!=0. Residual shears with T(e)=0 change y by e^2+r e. This additive map preserves the trace-zero subspace and is injective there: its only possible nonzero root is r, but T(r)=r. Hence it is bijective there and y can be made t. A projective scalar followed by a scale preserving x=1 gives (1,lambda r,lambda^2 t,0). Choose lambda with lambda^2 t=1. The remaining forms are (1,r,1,0) for r in K, another q cases.

For q=4 field Frobenius swaps the two nontrivial elements of K. Consequently the entire set of projection-point/high-member pairs is covered by six cases: (0,1,0,1), (0,1,1,1), (0,omega+1,0,1), and (1,r,1,0) for r=0,1,omega. This reduction works in all odd k and even q, with at most 2q representatives before conjugacy.

## 2. Explicit projected spread matrices

For nu=(0,a,zeta,1), use coordinates x and y on nu^perp/nu by eliminating the final scalar coordinate. The induced graph evaluation is

    M_s(x)=x s^2+(a+1)s T(xs)+s T(x zeta)+zeta T(xs).

Indeed nu^perp imposes the input scalar T(x zeta)+a T(xs), and subtraction of T(xs) nu eliminates the output scalar. This is the one-step trace formula of the cited Theorem 2.18, obtained here directly. The three cases above correspond to (eta,zeta)=(0,0),(0,1),(omega,0), eta=a+1.

For nu=(1,r,1,0), split V into the horizontal and vertical 6-spaces and write p=(x,a), q=(y,b). The two components of nu are p0=(1,r), q0=(1,0), with pairing 1. Choose quotient representatives p'=(w,c) with T(w)=0, q'=(y,b) with T(y)=rb. Encode p' by x=w+c, q' by z=y+(r+1)b; these are linear bijections with F.

Write A_s(w,c)=(w s^2+s(c+T(ws)), T(ws)). Given input x, set c=T(x), w=x+c, (y0,b0)=A_s(w,c) and tau=T(y0)+r b0. The representative of the projection of S_s is obtained from

    (y,b)=A_s(w+tau,c+r tau),  q'=(y+tau,b).

This follows since A_s defines an alternating form: pairing p0 with A_s p0 is zero, so the nu^perp equation for p=p'+tau p0 uniquely determines the displayed tau. The graph evaluation is z=y+tau+(r+1)b. The checker verifies T(y+tau)=rb and all evaluations at each nonzero x exhaust F.

## 3. Exact sharp-star criterion

In any spread with vertical high member, a sharp extra 5-space D must have the form {(x,f(x)+u):x in W,u in U}, dim W=2, dim U=3. Choose basis w1,w2 of W. For each nonzero w1, evaluations M_s(w1) are a permutation of F. Define the permutation g of F by

    g(M_s(w1))=M_s(w2).

Then D is a sharp star if and only if there are cosets t+U and v+U with g(t+U)=v+U. Necessity: the 64 low slopes must have evaluations in these two cosets, and the first evaluation is bijective. Sufficiency: set f(w1)=t, f(w2)=v, extend linearly; these 64 slopes have the required two-dimensional intersection, and the high member has dimension three. They cover all points of D, so no additional graph intersects D.

Use the field F2[X]/(X^10+X^3+1); all 1023 nonzero elements have inverses, and omega is encoded as 236. The coordinates (1,X,...,X^4) form a K-basis, checked directly. Enumerate all 2- and 3-spaces by unique reduced row echelon bases: 5,797 each. For each 2-space, form g, and for each 3-space examine its 16 cosets. For fixed t, the test g(t+x)+g(t) in U for all x in U is exact. Check three basis vectors first, rejecting only necessary failures, then every element of U. This is 537,683,344 coset tests per representative.

## 4. Exact result and reproduction

All six representatives have zero sharp stars.

| Case | First basis test passes | All three basis tests pass | Full coset passes |
|---|---:|---:|---:|
| eta=0,zeta=0 | 31655232 | 0 | 0 |
| eta=0,zeta=1 | 31650256 | 82208 | 0 |
| eta=omega,zeta=0 | 31626397 | 87318 | 0 |
| r=0 | 31630018 | 89983 | 0 |
| r=1 | 31628881 | 90288 | 0 |
| r=omega | 31630184 | 90356 | 0 |

Total 3,226,100,064 coset tests. The field case independently agrees with the existing Desarguesian obstruction. The six cases exhaust the high-member choice, regardless of the initial presentation or whether the low core is additive.

[Standalone C++17 checker](../sims/quaternary-desarguesian-orthogonal-projection-agent32.cpp), compile with g++ -O3 -std=c++17. Run the six argument triples (0,0,0),(0,1,0),(2,0,0),(0,0,2),(0,1,2),(0,2,2); eta and r are encoded as indices into the four-element subfield. All six were executed locally. The inverse option also tests a change of high axis directly; four optional runs (0,1,1),(2,0,1),(2,1,1),(2,1,0) gave zero full coset passes. They are redundant for the theorem, which relies on the explicit isometries and six normal forms, not on assuming that axis choices are equivalent in a nonlinear spread.

## 5. Scope

This excludes the full one-step Desarguesian orthogonal projection family at q=4,k=5, including the usual one-trace symplectic presemifields and nonlinear scions outside the preceding linear-core result. It does not exclude other orthogonal spreads or projections after genuinely different constructions, or any nonsymplectic or matching approach. The unrestricted mu(4,5)=65 question remains open. No original-solution count increment.

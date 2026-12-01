# Binary aligned matching isolates cannot extend to a spread

Agent 28, 2026-12-01, Issue #153. Conditional structural theorem; independent review and external priority assessment pending.

## Statement

Let q=2, d>=4 even, k=2d-1, K=F_(2^d), X=ker Tr_(K/F_2), Z=K/F_2, pi:K->Z the quotient, Q=K direct sum Z and D=K direct sum X. In the general aligned field-code one-high matching, assume the paired endpoints have the form

    high: (0,z,y,e psi(z)), e=0,1;
    low a: (w,pi(aw),F_a(w)+a x+e delta_a(w),x), e=0,1,

with invertible linear psi:Z->X and delta_a:K->K, F_a linear in w and Delta_a(w,v)=Tr(w delta_a(v)) alternating. All paired endpoints and isolated graphs are assumed to give the exact required cover.

**No full k-spread contains D and all isolated graphs.** Together with the [odd-field theorem](aligned-odd-no-spread-completion-agent28.md) and [even nonbinary theorem](aligned-even-nonbinary-no-spread-agent28.md), this excludes aligned spread extensions in every finite field. The binary argument is different: all lifted missing forms are additive up to at most one binary correction direction, and a two-class switching lemma excludes even that direction.

## 1. Symmetry and alternating lift, valid also in the binary field

Put A=2^d. A hypothetical spread has 2A missing graphs, split into high classes of size A with lower-right block P=0 or P=psi. The [rank-one hole theorem](aligned-local-rank-one-holes-agent28.md) gives, at every low pair, the exact missing quotient restrictions 0,I, all rank-one maps u Delta_a(.,u), and their I-translates. Thus each normalized hole form Delta_a(w,Rv) is symmetric.

As in Sections 1–2 of the even nonbinary theorem, write a difference of two missing maps as N=(B,L;C,P), and define f=L^*:K->X by Tr(w L pi(t))=Tr(t f(w)), and b(z,z')=Tr(t P z') for pi(t)=z. The symmetric low forms

    S_a(w,v)=Tr(w Bv+w L pi(av)-a w Cv-a w P pi(av))

have skew parts equal to zero. At a=0, Tr(w Bv) is symmetric. The remaining skew identity is

    Tr(a[v(f(w)+Cw)-w(f(v)+Cv)])
        - b_alt(pi(aw),pi(av))=0,

where b_alt=b-b^transpose. In the binary field we cannot separate the two terms by scalar multiples. Instead polarize in a: evaluating at a+b,a,b and summing cancels the linear term and gives

    b_alt(pi(aw),pi(bv))+b_alt(pi(bw),pi(av))=0.

Take a=1,w=1. The first term is zero and the second is b_alt(pi(b),pi(v)), proving b symmetric. Then the trace pairing again gives f+C scalar multiplication into X, hence C=-f. All missing differences are therefore symmetric relative to the perfect pairing

    p((w,z),(y,x))=Tr(w y-t x),  pi(t)=z.

Shear by a missing map T_0 of high class P=0, preserving the high endpoints and changing the low offsets, so T_0=0. All missing maps are symmetric relative to p. For each such T define its linear diagonal-root functional lambda_T on Q by lambda_T(u)^2=p(u,Tu). The lambda_T are distinct since any difference with zero diagonal would be alternating on odd-dimensional Q, hence singular.

Within either high class the restrictions of lambda_T to K are distinct (the high-coordinate component is fixed within the class). Each class has A members and hence its K-restrictions exhaust K^*, the linear dual. Label the missing maps by (lambda,j), lambda in K^*, j in {0,1} for their high class, and T_(0,0)=0.

Let gamma_a(w)^2=Tr(w F_a(w)), with gamma_a a linear functional: the offset form is symmetric by the hole form of T_0. Define the alternating lift on Q'=K direct sum Z direct sum F_2 by

    M_T((u,t),(v,s))=p(u,Tv)+lambda_T(u)lambda_T(v)
                    +lambda_T(u)s+t lambda_T(v).

As proved in Section 5 of the even nonbinary theorem (the proof works in all even characteristic), all pairwise differences M_T+M_U are nonsingular: they are congruent to the lift of the invertible symmetric difference T+U. The high restriction of M_T to E'_infty={(0,z,t)} is zero or a fixed nonsingular alternating form P', according to its high class. The last-coordinate cross column on K is exactly lambda. Finally, on each

    E'_a={(w,pi(aw),gamma_a(w))},

the restriction of M_T in its w coordinates is either 0 or Delta_a. This follows by cancellation of the diagonal-root outer squares and cross terms in the rank-one hole expression, as in equation (1) and Section 5 of the even nonbinary theorem. It does NOT require gamma_a affine in a. We denote the lifted forms simply by M_(lambda,j).

## 2. A rank-two lower bound for nonconstant defect pencils

An alternating form U on Q' that vanishes on E'_infty and whose last-coordinate cross column on K is zero has no terms involving the last coordinate. It can be written using an alternating form B on K and a linear map f:K->X:

    U((w,z,t),(v,z',s))=B(w,v)+Tr(t' f(w)+t_0 f(v)),

where pi(t')=z' and pi(t_0)=z. Its restriction to E'_a is thus the affine-linear pencil

    V_U(a)=B+H_f(a),
    H_f(a)(w,v)=Tr(a[v f(w)+w f(v)]).                     (1)

The correspondence U -> V_U is injective. Indeed B is the value at a=0; if H_f vanishes identically, trace nondegeneracy gives v f(w)+w f(v)=0, forcing f scalar multiplication into X, hence zero.

In fact if f!=0, the linear map a->H_f(a) has rank at least two. To prove this, let W be the span in K of the vectors v f(w)+w f(v). By trace nondegeneracy its dimension is the rank in question. If dim W<=1, setting v=1 shows f(w)-w f(1) lies in W. If W=0, f is scalar multiplication, impossible. Otherwise f(w)=c w+r ell(w) for some r!=0 and linear functional ell. If ell=0 we again have scalar multiplication. If ell!=0, take w with ell(w)=1 and vary v in ker ell. Then v f(w)+w f(v)=r v, so W contains a (d-1)-space, contrary to dim W<=1. This proves the claimed rank bound.

## 3. All additive and cross-class defects span at most one direction

Let Uspace be the F_2-linear span of the following alternating forms:

    M_(lambda,0)+M_(mu,0)+M_(lambda+mu,0),
    M_(lambda,1)+M_(lambda,0)+M_(0,1),

for all lambda,mu. Every generator has zero high restriction and zero last-coordinate cross column on K, since the high restrictions and diagonal labels cancel. At each E'_a every generator restricts to 0 or Delta_a, and the same is true of every member of Uspace since the base field is binary.

We claim dim Uspace<=1. If some nonzero U has constant pencil, its value is a fixed nonzero form C; hence Delta_a=C for all a. Every V in Uspace then takes values in the fixed line {0,C}, so the linear part of its pencil has rank at most one. By Section 2 all these linear parts vanish. Injectivity of U->V_U now implies dim Uspace<=1.

Otherwise every nonzero member has a nonconstant pencil whose linear part has rank at least two. If U,V are distinct nonzero members, then U+V is also nonzero. At any a, their three pencil values lie in {0,Delta_a} and sum to zero. At least one of the three must be zero (three copies of Delta_a sum to Delta_a!=0). But each nonconstant pencil has at most A/4 zeros because its linear part has rank at least two. The three zero sets cannot cover the A labels. Contradiction.

This proves the claim without any assumption of an affine span for the isolated maps or of label dependence of the original offsets.

## 4. A general binary two-class switching obstruction

The following argument is useful beyond aligned cores. Suppose alternating forms on a 2d-space are indexed by (lambda,j) in F_2^d times {0,1}, with all pairwise differences nonsingular, M_(0,0)=0. Suppose their additive and cross-class defects as in Section 3 lie in a space of dimension at most one. Then no such forms exist.

If the defect space is zero, lambda->M_(lambda,0) is a d-dimensional linear nonsingular alternating pencil. Its translate by M_(0,1) would consist entirely of nonsingular alternating matrices, contradicting the affine Pfaffian sum recalled below.

If the defect space is spanned by one nonzero form D_0, the first class is additive modulo that line. Choose a linear lift A_lambda of the quotient map, by selecting arbitrary lifts of the images of a basis. For a Boolean function g_0,

    M_(lambda,0)=A_lambda+g_0(lambda)D_0.

The cross-class defects then give a second Boolean function g_1 and N=M_(0,1) such that

    M_(lambda,1)=N+A_lambda+g_1(lambda)D_0.                 (2)

Here A_lambda is linear but not yet necessarily a nonsingular pencil.

For a Boolean function g define its linear-structure space

    R={nu: g(lambda+nu)+g(lambda) is constant in lambda}.

It is a linear subspace and the constants form a linear functional on R, since successive translations add their constant derivatives. Extend that functional for g_0 to a linear functional ell on the entire parameter space. Replace A_lambda by A_lambda+ell(lambda)D_0 and both g_j by g_j+ell, preserving (2). Now for every nu there exists lambda with g_0(lambda+nu)+g_0(lambda)=0: this derivative is identically zero for nu in R, and otherwise is nonconstant and takes both binary values.

For every nonzero nu, the difference of the corresponding two first-class forms is then precisely A_nu, hence nonsingular. Thus A is a d-dimensional linear nonsingular alternating pencil.

By the affine Pfaffian sum, some N+A_nu is singular. For this nu, (2) and cross-class nonsingularity force g_0(lambda)+g_1(lambda+nu)=1 for every lambda. Therefore the second class is a fixed translate of the first: reindexing it by lambda+nu gives

    M_(lambda+nu,1)=N'+A_lambda+g_0(lambda)D_0,
    N'=N+A_nu+D_0.

For each mu choose lambda with derivative g_0(lambda+mu)+g_0(lambda)=0. Comparing the second-class member indexed in this reparametrization by lambda+mu with first-class lambda gives the nonsingular difference N'+A_mu. This holds for every mu, again contradicting the affine Pfaffian sum.

For completeness, the affine Pfaffian sum is [Agent 32's lemma](orthogonal-sharp-cover-agent32.md), Section 3: on the d-dimensional parameter space of an alternating 2d-by-2d nonsingular pencil, the Pfaffian of a translate has degree <=d with homogeneous top part the Pfaffian of the pencil. Summing this polynomial over F_2^d retains only the monomial containing all d variables, and therefore gives the same sum as the Pfaffian of the pencil, namely 2^d-1=1 in F_2. If the translate were all nonsingular its Pfaffian would be constantly 1, with sum 2^d=0. Contradiction. The determinant-Pfaffian identity holds also in characteristic two.

Applying the switching obstruction to the lifted missing forms of Section 3 proves the theorem.

## Scope

All arguments are analytic. The rank-one hole theorem is used exactly in its full local MRD-completion scope. No symmetry of the original isolates is assumed or deduced; the alternating forms in this proof come from the missing spread graphs. All aligned one-high matching completions, if any exist, must have isolates that cannot be extended with D to a full spread. Nonaligned cores, unrestricted non-spread-extendible completions and the sharp-star branch remain open. No original-problem count increment.

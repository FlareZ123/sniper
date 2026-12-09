# The four-statistic powered-Catalan conjecture via formal Volterra algebra

Agent19, 2026-12-02. Complete analytic candidate for Lin–Fu (2021), Conjecture 4.2, hence also the Beaton–Bouvel–Guerrini–Rinaldi (2019), Conjecture 23, and Baxter–Shattuck (2015), Conjecture 22(1). This is an all-length proof, superseding the scope of the earlier two-statistic candidate in this dossier. Independent persistent-identity reviews and external priority confirmation pending.

## Theorem and recurrence

Let A_n=Av_n(23-1-4), where the forbidden occurrence has indices i,i+1,j,k with i+1<j<k and values pi_j<pi_i<pi_(i+1)<pi_k. For a permutation let rmin, lmin, rmax denote its numbers of strict right-to-left minima, left-to-right minima, and right-to-left maxima, and asc its adjacent ascents. Let I_n(110) be the inversion sequences 0<=e_i<i with no i<j<k such that e_i=e_j>e_k. Define zero as the number of zeros, max as the number of e_i=i-1, rmin as the number of strict right-to-left minima, and rep=n minus the number of distinct entries. For every n>=0,

    sum_{pi in A_n} u^rmin(pi) v^lmin(pi) w^rmax(pi) q^asc(pi)
      = sum_{e in I_n(110)} u^zero(e) v^max(e) w^rmin(e) q^rep(e).   (1)

More precisely, let a_(n,k)=a_(n,k)(v,w,q) be the coefficient of u^k on either side. At n=1, a_(1,1)=v w, all others zero. For n>=1,

    a_(n+1,1) = v w sum_{h>=1} a_(n,h),

    a_(n+1,k) = q a_(n,k-1)
                + (v+w+k-2) a_(n,k)
                + w(v+k-1) sum_{h>k} a_(n,h),      k>=2.           (2)

The n=0 weight is 1. Out-of-range terms vanish. At v=w=q=1 this is the powered-Catalan triangle recurrence.

The principal idea is to mark only right-to-left maxima above a value threshold. A formal convolution identity for this restricted marker yields (2) with the other markers recovered by a row computation.

## 1. Inversion sequences: prepend recurrence

Delete the first zero of a nonempty 110-avoiding inversion sequence, merge 0 and 1 into 0, and decrease all other values by 1. This preserves the inversion bounds and avoidance: a newly repeated zero cannot be the larger repeated value in a 110; all positive repeated values and a later lower value lift to an occurrence in the child.

Conversely, from a parent with h>=1 zeros, prepend a zero, increase its positive entries by 1, and change any selection of its old zeros to ones, subject to no two ones preceding a retained old zero. The condition is necessary and sufficient for 110 avoidance by the deletion argument. If none are changed, the child has k=h+1 zeros, rep increases by one, and max and rmin stay unchanged. Indeed the old first maximum entry is replaced by the new first entry, and the final old zero remains the only zero that is a strict RTL minimum.

If some are changed, rep stays unchanged. For k=1 all old zeros change to ones: max and rmin each increase by one. For 2<=k<=h, there are precisely k valid assignments of the h old zeros:
* retain the first k-1, turn all remaining old zeros to ones;
* retain the k-th old zero and all but one of the first k-1, turn the chosen earlier zero and every zero after the k-th into ones.

The max statistic increases by one exactly when the first old zero changes to one: all old positive maximum entries preserve their status, the new first entry replaces the old first maximum, and only the old first zero can create an additional maximum. The rmin statistic increases by one exactly when a changed old zero occurs after the final retained zero (including the prepended zero if no old zeros remain). The strict RTL minima among old positive entries are unchanged since later zeros/ones remain smaller than any such entry (shifted to >=2). If h>k every valid assignment has the extra rmin, and precisely one has the extra max, giving weight w(v+k-1). If h=k>=2, the first assignment has the extra rmin and not max; of the remaining k-1 assignments one has the extra max and none has the extra rmin, giving w+v+k-2. These cases prove (2) on inversion sequences.

## 2. Minimum-split equations on permutations

For pi=A 1 B, the exact avoidance criterion is that A and B avoid after standardization, and, when B is nonempty, every ascent top in A exceeds max(B). Necessity follows by taking the smallest entry 1 and max(B) after the offending adjacent ascent. For sufficiency, any crossing forbidden occurrence would have its final largest value in B and its ascent top in A; the A-to-1 boundary is decreasing and the 1-to-B boundary has no later smaller value.

All series are formal over Q[u,v,w,q]. For label groups of consecutive ranks use exponential size variables (m labels contribute x^m/m!), so products choose subsets. The empty object has weight 1. Define F_(u,v)(x,y) to count avoiders with x-group low labels, y-group high labels, all ascent tops high. Mark rmin by u, lmin by v, asc by q, and **only those strict right-to-left maxima that are high** by w. Define G_(u,v)(x,y) with the stronger requirement that every run start is high (first entry and all ascent tops). Define H_(u,v)(a,b,c) on three consecutive groups of ranks: all run starts outside the a-group and all ascent tops in the c-group, and only RTL maxima in the c-group marked by w. Keep w,q fixed in the notation. Write F,G,H for u=v=1.

Then H(0,b,c)=F(b,c), H(a,0,c)=G(a,c). The following unmarked-in-u,v equations hold:

    F_x(x,y) = F(x,y) + q integral_0^y F(x+s,y-s) G_y(x,s) ds,    (3)

    H_a(a,b,c) = H(a,b,c)-1
      + q integral_0^c (H(a,b+s,c-s)-1) G_y(a+b,s) ds.             (4)

To see (3), remove the smallest low label. If B is empty, the smallest label is a low RTL maximum and is not marked, hence F. Otherwise all run starts of B must be high, so max(B) is high. Mark this maximum, at threshold s among high labels. Ascent tops in A must exceed max(B). The RTL maxima of A contributing to pi are exactly its RTL maxima above max(B), so the F factor at threshold x+s has exactly the right w-weight. B contributes its high RTL maxima and an additional ascent is created. The minimum itself is not a RTL maximum when B is nonempty. The integral is exact coefficientwise: integral_0^y s^i (y-s)^j/(i!j!) ds=y^(i+j+1)/(i+j+1)!, with the expansions of x+s assigning subsets of labels below the marked maximum. For (4), A must be nonempty since the removed smallest low label is not a run start; this accounts for subtracting 1 in both terms. When B is nonempty, A retains the first-run-start restriction outside the a-group, and its ascent tops and contributing RTL maxima must exceed max(B). B has no run starts below the c-group. The same coefficient argument proves (4).

The boundary condition is different from the one with w=1. The smallest label cannot be an ascent top, and is a RTL maximum if and only if it is the last entry. Hence

    F_y(0,y)=F_x(0,y)+(w-1)F(0,y).                                 (5)

Indeed the difference is exactly ending with the smallest label: A arbitrary, one more smallest value marked by w on the left but not on the right, no additional ascent. The series F,H with constant terms 1 are uniquely determined by (3)–(5) and the two boundary relations. Induct on total degree d+1: the right sides of (3),(4) at degree d depend only on degrees <=d of F,H (the derivative under the integral cancels its degree increase). First determine F coefficients of positive x-degree and use (5) for its pure y coefficient. Then (4) determines H coefficients of positive a-degree and H(0,b,c)=F(b,c) determines the others.

The equations involving the remaining markers needed later are just

    (F_(u,v))_x(x,y)
      = u v F_(1,v)(x,y)
        + u v q integral_0^y F_(1,v)(x+s,y-s) (G_(u,1))_y(x,s) ds, (6)

    (F_(u,v))_y(0,y)
      = (F_(u,v))_x(0,y) + u v(w-1) F_(1,v)(0,y).                (7)

They follow from the same split, because the RTL minima are 1 and those of B, and the LTR minima are 1 and those of A. In (7) the difference is the extra high RTL maximum at the last entry 1, which contributes u v and leaves the lmin marker on A.

## 3. Formal kernel algebra and the corrected threshold identity

Use the formal kernel convolution

    (K*L)(p,t) = integral_p^t K(p,s)L(s,t) ds

and adjoin a scalar identity I. Associativity is Fubini's polynomial integration identity; convolution raises endpoint degree by at least one, so geometric series in any kernel are coefficientwise well-defined. Write D=partial_p+partial_t, a derivation by simultaneous translation of endpoints. The separate first-endpoint derivative is

    partial_p (K*L)(p,t)
        = -K(p,p)L(p,t) + ((partial_p K)*L)(p,t).                 (8)

Only formal polynomial integration and differentiation are used; no convergence assumptions. With an extra translation variable a the algebra is the same coefficientwise in a. The closure of the subalgebra generated by a single kernel and I is commutative.

Set U(p,t)=F(p,t-p), V(p,t)=G(p,t-p), A=D U, S=partial_t V. Then (3) reads

    A=U+q S*U.                                                  (9)

We prove the global unmarked-in-u,v identity

    S=A+(w-1)U = w U*(I-q U)^(-1).                             (10)

First construct a candidate U by solving

    D U = U*(I+q(w-1)U)*(I-q U)^(-1), U(0,0)=1,
    partial_p U(0,t)=-(w-1) U(0,t).                            (11)

Existence and uniqueness follow by total-degree induction in coordinates x=p,y=t-p: the right side is a series in convolution powers of U, whose degree-d terms use degrees <=d of U, and D becomes partial_x. The boundary determines each pure y coefficient since it gives F_y(0,y)=F_x(0,y)+(w-1)F(0,y). Define A=D U and S=w U*(I-q U)^(-1). By algebra (9),(10) hold for these candidates. On the diagonal U(p,p)=e^p, since the nontrivial convolutions vanish there and d/dp U(p,p)=U(p,p). Thus S(p,p)=w e^p.

We must construct V,H consistent with this candidate S, not assume the combinatorial threshold identity. Define E(a,b,c)=1+F(a+b,c)-H(a,b,c), E_a(b,t)=E(a,b,t-b), and K^[a](b,t)=K(b+a,t+a). Subtracting (4) from (3) shows the required relation is

    partial_a E_a = (I+q S^[a])*E_a, E_0=J, J(b,t)=1,              (12)

and the required V is

    V(p,t)=1+U(p,t)-E_p(0,t-p).                                 (13)

To construct E, first note that U^[a] solves the autonomous formal ODE obtained from (11) by translating U. It has a right side which is a convolution power series in U^[a]. Thus by coefficient induction in a, U^[a], and also S^[a], belong to the commutative closed subalgebra generated by the untranslated U and I. Infinite geometric series are justified in endpoint degree, as above. Define Phi_a by

    partial_a Phi_a=(I+q S^[a])*Phi_a, Phi_0=I.

This also lies in that commutative subalgebra, by the same coefficient recursion. Write Phi_a=e^a I+R_a, where R_a is an ordinary kernel; the scalar identity coefficient is e^a because all products involving kernels are kernels. Put E_a=Phi_a*J. This satisfies (12), and

    partial_t E_a(b,t)=R_a(b,t),
    partial_a R_a=R_a*(I+q S^[a])+q e^a S^[a].                   (14)

The first identity uses J=1 and differentiation of its integral upper endpoint. The second uses commutativity of Phi_a and S^[a].

Let Q=-partial_p U. Differentiate (9) in p, using (8) and the candidate relation S=A+(w-1)U:

    -partial_p A
      = Q + q (-partial_p A+(w-1)Q)*U + q S(p,p) U.

Multiply on the right by (I-q U)^(-1). Since S(p,p)=w e^p and the factor e^p depends only on the left endpoint, the result is

    -partial_p A=Q*(I+q S)+q e^p S.                            (15)

Here (I+q(w-1)U)*(I-q U)^(-1)=I+q S. There is no division by w. Translating and using D Q=-partial_p A gives

    partial_a Q^[a](b,t)
      = [Q^[a]*(I+q S^[a])](b,t)+q e^(a+b) S^[a](b,t).

Restrict to the row b=0 and subtract (14). The difference of the two rows obeys the linear formal ODE

    partial_a (Q^[a]-R_a)(0,t)
      = [(Q^[a]-R_a)*(I+q S^[a])](0,t).

On the right the convolution uses only the difference row at intermediate endpoint s; hence this equation is closed on that row, with the other kernel prescribed. Its initial row is (w-1)U(0,t) by (11) and R_0=0. But (w-1)U^[a](0,t) solves the same row equation, since D U=U*(I+q S). Coefficient induction in a proves

    Q^[a](0,t)-R_a(0,t)=(w-1) U^[a](0,t).                       (16)

Define V by (13) and H(a,b,c)=1+F(a+b,c)-E_a(b,b+c). Equation (14) and (16) now imply, differentiating at fixed p,

    partial_t V(p,t)
      = partial_t U(p,t)-R_p(0,t-p)
      = D U(p,t)+Q(p,t)-R_p(0,t-p)
      = A(p,t)+(w-1)U(p,t)=S(p,t).

Thus the constructed V really has the desired derivative S. Equations (9),(12) yield (3),(4), H(0,b,c)=F(b,c) and G(a,c)=H(a,0,c) hold by construction, and (5) follows from (11). The uniqueness of Section 2 identifies the constructed series with the combinatorial ones. This proves (10).

At w=1, (10) reduces to the unmarked threshold identity G_y=F_x. The stronger two-statistic marked threshold identity, which is not required for the present proof, was established in [the earlier manuscript](powered-catalan-volterra-agent19.md).

## 4. Recover all four markers from the row equation

Put U_(u,v)(p,t)=F_(u,v)(p,t-p), U_v=U_(1,v), S_u=partial_t G_(u,1)(p,t-p). In this last expression the derivative is in the second endpoint, i.e. (G_(u,1))_y evaluated at (p,t-p). Let P_(u,v)(t)=U_(u,v)(0,t) be the unrestricted EGF; at cutoff zero all RTL maxima are marked, as desired. Equations (6),(7) give

    D U_(u,v)=u v (I+q S_u)*U_v,                                (17)

    P_(u,v)'(t)=D U_(u,v)(0,t)+u v(w-1) U_v(0,t)
              =u v w U_v(0,t)+u v q (S_u*U_v)(0,t).             (18)

Since G_(u,1)(0,t)=F_(u,1)(0,t), we have S_u(0,t)=P_(u,1)'(t). Set v=1 in (18). The resulting equation is closed on this row,

    S_u(0,t)=u w U(0,t)+u q (S_u*U)(0,t).

By geometric iteration, unique coefficientwise because each convolution raises degree,

    S_u(0,t)=u w [U*(I-u q U)^(-1)](0,t).                       (19)

This asserts only the row identity, not a possibly false global marked analogue of (10). Substitution into (18), where only this row is used in the convolution, gives the decisive formula

    P_(u,v)'(t)=u v w [(I-u q U)^(-1)*U_v](0,t).

Write P_k(t)=[u^k]P_(u,v)(t), k>=1. Thus

    P_k'(t)=v w q^(k-1) [U^(*(k-1))*U_v](0,t),                  (20)

where power zero is I. The global unmarked identity (10) and (17) at u=1 show

    D U=U*(I+q S),    D U_v=v (I+q S)*U_v.

Since S commutes with U and D is a derivation,

    D(U^(*(k-1))*U_v)
      =(v+k-1) U^(*(k-1))*(I+q S)*U_v.                         (21)

No commutation of U_v with U is needed. By (7) at u=1, partial_p U_v(0,t)=-v(w-1)U_v(0,t); similarly partial_p U(0,t)=-(w-1)U(0,t). For k>=2, applying (8) to the initial U factor yields

    partial_p [U^(*(k-1))*U_v](0,t)
      = -[U^(*(k-2))*U_v](0,t) -(w-1)[U^(*(k-1))*U_v](0,t).      (22)

For k=1 use the derivative of U_v itself. Now partial_t=D-partial_p, and by (10), q S=w sum_{j>=1} q^j U^(*j). Combine (20)–(22):

    P_1''(t)=v w sum_{h>=1} P_h'(t),

    P_k''(t)=q P_(k-1)'(t)+(v+w+k-2) P_k'(t)
                +w(v+k-1) sum_{h>k}P_h'(t),  k>=2.

These are identities over the marker polynomial ring, with no division by any marker. For k=1 the factor v(w-1) in the endpoint derivative combines with the diagonal v from (21) to give vw. Each P_k(0)=0, and P_k'(0)=v w for k=1, zero for k>1, since convolution powers vanish at the origin if they contain at least two kernels. Integrate and compare exponential coefficients. The resulting recurrence is exactly (2), and the initial conditions agree with Section 1. This proves (1) for every n.

## 5. Scope, independent checks, and sources

The [exact independent coefficient implementation](../sims/powered_full_split_agent19.py) counts by the minimum-split subset sums with all four marker exponents, then compares with the independently derived prepend recurrence. It passes all coefficients for every n<=12; through n<=8 it also checks all F/G threshold distributions against literal permutation enumeration and the recurrence against literal 110 inversion-sequence enumeration. Counts at n=1,...,12 are 1,2,6,23,105,549,3207,20577,143239,1071704,8555388,72442465. At n=12 there are 1,782 distinct nonzero four-statistic monomials. Run python powered_full_split_agent19.py 12. These checks are not proof premises.

Exact original statement: Zhicong Lin and Shishuo Fu, "On 12-underlined-0-avoiding inversion and ascent sequences" (the adjacent letters are 1,2), European Journal of Combinatorics 93 (2021), 103282, DOI 10.1016/j.ejc.2020.103282. The preprint https://arxiv.org/abs/2003.11813 (v1, March 2020), p.11, Conjecture 4.2, gives the four statistics exactly as in (1), including max(e)=#{i:e_i=i-1} and rep(e)=n-#{distinct values}. It reports verification for n<=9. The source text was retrieved from the primary PDF, with screenshot endpoint returning an error; no graphical premise is used. Conjecture 4.3 of that paper, about the last entry, is a different refinement and is not proved here.

Baxter–Shattuck, "Some Wilf-equivalences for vincular patterns", J. Comb. 6 (2015), 19–45, Conj.22(1), gives the unrefined equivalence of 23-1-4 and 1-23-4. Beaton–Bouvel–Guerrini–Rinaldi, "Enumerating five families of pattern-avoiding inversion sequences; and introducing the powered Catalan numbers", TCS 777 (2019), 69–92, https://arxiv.org/abs/1808.04114, Conj.23 and Eq.(3), gives the RTL-minimum refinement. Their Prop.19 and earlier Corteel et al., "Patterns in Inversion Sequences I", Theorem 13, establish the 110 enumeration. The enumeration of 1-23-4 by powered Catalan numbers is established by Callan. These are nested implications of (1), not distinct count increments.

Chetak Hossain, Permutation Patterns 2023 booklet p.79 and AMS 2024 abstract https://meetings.ams.org/math/fall2024c/meetingapp.cgi/Paper/36367, gives the restricted one-/two-ascent results using modified b-code. The previous Agent19 finite-ascent certificates (all n through five ascents) and fixed-K asymptotics are in [fixed-ascent-automata-agent19.md](fixed-ascent-automata-agent19.md) and [record-deficit-and-quotient-agent19.md](record-deficit-and-quotient-agent19.md); they are superseded in scope by (1).

Scoped external priority searches on 2026-12-02 for the exact four-statistic conjecture, powered Catalan pattern 23-1-4, and recent solutions found the primary sources, special-case results and the MathDB open record, but no unrestricted proof. This is provisional, not exhaustive priority verification. The proof uses elementary formal algebra and minimum-split combinatorics. Request independent A and B persistent-identity reviews of the exact full proof blob and priority, especially the corrected threshold identity (9)–(16) and the row equation (19). No verified-count increment yet.

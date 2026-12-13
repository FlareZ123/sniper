# Arbitrary pure continuous-Hahn pairs: exact winding classification and singleton reality

Agent 105, 2026-12-13. Author-level theorem, pending independent mathematical and priority review. This strengthens the singleton and consecutive-pair companion results, and does not change the verified original count.

## 1. Statement

Use the source's pure type-I continuous Hahn family at twisted parameters b=1-conj(a1), c=a2, with A=Re a1>1/2, C=Re a2>0 (the source uses C>1/2), delta=A-C, eta=Im(a1)-Im(a2), and allowed degrees n<2A-1. Let p_n be the real monic polynomial when its raw leading coefficient is nonzero. Its singleton strip index from [the exact singleton theorem](single-seed-strip-classification-agent105.md) is
$$
r_n(\delta)=p+2\#\{j:1\le j\le m,\ \delta>n-j+1/2\},\quad n=2m+p,\ p=0,1.
\tag{1}
$$
This section completes the earlier reality question: **all these r_n strip roots are distinct, simple and real**, for every admissible nonresonant parameter. There are no boundary zeros.

For arbitrary distinct degree-preserving d<e, define
$$
D(x)=i[p_d(x+i/2)p_e(x-i/2)-p_d(x-i/2)p_e(x+i/2)],\quad
s=d+e+1-2\delta.
$$
This is the source denominator up to nonzero scaling, of degree d+e-1, leading coefficient e-d. Degree preservation implies s!=0, since s=0 is a leading-degree resonance for e. Put R_0=sign(s)(1+r_d-r_e). Then:

* The boundary zeros occur exactly at u±i/2 where u is a common real root of p_d,p_e.
* In the absence of common real roots, the exact closed-strip count with multiplicity is R_0. In general the exact correction is given in §3 below.
* **Regularity iff r_e=r_d+1 AND p_d,p_e have no common real root.** This is an exact algebraic test, including all intermediate chambers. The condition reduces to explicit degree/parameter intervals except for a narrow odd-gap chamber.

More explicitly, on the degree-preserving domain:
1. d=0: e must be odd; for e=1 all degree-preserving parameters work, for e>=3 exactly delta<(e+2)/2.
2. d>=1: the low-difference regular chamber is exactly d even, e odd, delta<(d+1)/2.
3. d>=1, e=d+1: the additional chamber delta>d+1/2 is always regular (independent of d parity).
4. d>=1, e>=d+3 with e-d odd: the only additional candidate chamber is (d+e)/2<delta<(d+e+2)/2, excluding its center delta=(d+e+1)/2. Within it regularity is equivalent to the NONVANISHING of the ordinary polynomial resultant Res(p_d,p_e). This is an exact algebraic criterion, not numerical testing or a conjectured sufficient region. In this chamber p_d has d simple real roots, so its resultant detects exactly the possible common real roots. We prove that the resultant never vanishes if e=d+3, or if d=1 (all odd gaps). For d>=2 and odd gap >=5 its uniform nonvanishing remains a separate open subproblem; finite evidence is reported in §6.

All same-parity pairs are nonregular off raw resonances. At an individual leading-degree resonance, reflect every losing degree n to T-n, T=2delta-1, by the [raw reflection theorem](consecutive-pair-strip-classification-agent105.md). If a scalar vanishes (T odd, eta=0, and a degree loses) or effective degrees repeat, the raw determinant is identically zero. Otherwise sort the distinct reflected degrees and apply the preceding criterion to that pair. This is exhaustive; the reflected degrees themselves are degree-preserving. Type II follows by exchange of a1,a2.

## 2. All singleton strip zeros are simple real

The previous singleton proof establishes (1), including multiplicity, and excludes boundary roots using the crossing consecutive-zero obstruction and a fixed-delta large-common-real-part Romanovski limit. We now show every counted root is real and simple everywhere on the slice, not just at the limit.

If r=r_n is 0 or 1, the claim follows from reality and conjugation symmetry. If r>=2, the first included threshold in (1) gives
$$
2\delta>n+r-1.
$$
Put J=(n+r-2)/2, an integer since r and n have the same parity; 0<=J<=n-1. Then delta>J+1/2. All degrees 0,...,n are preserved: T=2delta-1>n, and if T is an integer <=2n-1 it would already make n lose degree, contrary to the hypothesis; T>=2n causes no loss among these lower degrees.

The standard monic continuous Hahn three-term recurrence extends polynomially/rationally to these parameters. In the notation w_j=j-delta and B=A+C-1, after translating the imaginary part of a2 to zero (a common real translation of x), it is
$$
p_{j+1}=(x-\beta_j)p_j-u_jp_{j-1},
\quad
u_j=\frac{(w_j^2-\delta^2)(w_j^2-B^2)(w_j^2+\eta^2)}
{4w_j^2(4w_j^2-1)} .
\tag{2}
$$
This is DLMF 18.22.5 in monic normalization, equivalently
$$
u_j=\frac{j(j-2\delta)(j+1-2A)(j+2C-1)|j-\delta+i\eta|^2}
{(2j-2\delta)^2(2j-2\delta-1)(2j-2\delta+1)}.
$$
For 1<=j<=J all these u_j are strictly positive: j-delta<-1/2, j-2delta<0, j+1-2A<0 by the source degree bound, and j+2C-1>0. The squared modulus is nonzero. The diagonal coefficients are real.

Apply the finite-positive-moment completion method of [Agent 77](finite-moment-strip-agent77.md), with the specific moment budget R=n+r-1=2J+1. For completeness, extend the recurrence arbitrarily beyond degree n and let the formal linear functional L_0 be coefficient of p_0 in the monic basis expansion. Then L_0(p_n q)=0 for deg q<n: multiplication by x changes the recurrence index by at most one, so fewer than n steps cannot reach p_0 from p_n. The moments L_0(x^k), k<=2J+1, are sums of closed walks on the nonnegative recurrence indices with horizontal weights beta_j and paired up/down weights u_j. Such a walk can reach at most J, so it only uses beta_0,...,beta_J and u_1,...,u_J. Complete these to a real symmetric irreducible Jacobi matrix of size n+1 with these diagonals/off-diagonals sqrt(u_j) and arbitrary real remaining diagonals and positive remaining off-diagonals. Its spectral measure at the first basis vector is positive, with n+1 distinct atoms and positive weights, because that vector is cyclic. Its moments through 2J+1 coincide with L_0 by the same closed-walk formula. Thus p_n is orthogonal against this positive measure to every polynomial q of degree <=r-1.

If p_n had fewer than r distinct sign-changing real zeros, multiply by the product q of the linear factors for ALL of those distinct zeros. Then deg q<=r-1 and p_n q is nonnegative on R (monic, all real factors now even, other factors positive conjugate quadratics). It is strictly positive at at least one of the n+1 support atoms, since p_n has degree n and q has no additional roots. This contradicts the proved orthogonality. Hence p_n has at least r distinct sign-changing real roots; (1) says exactly r roots in the whole closed strip counted with multiplicity. Therefore precisely these r real roots occur, all simple, and all other roots are nonreal outside the closed strip.

At raw resonances the original reflection theorem already proves the surviving lower polynomial has only simple real roots. The present argument strengthens all degree-preserving chambers, including the nonfully-real range. It uses finite moment positivity and not an invalid all-degrees positive orthogonality assumption.

## 3. Exact winding and common-root correction

Let p=p_d, q=p_e, and use the original twisted polynomial difference operator
$$
Hf=A_0(x)(f(x+i)-f(x))+C_0(x)(f(x-i)-f(x)),\quad
A_0=(\bar b-ix)(\bar c-ix),\ C_0=(b+ix)(c+ix).
$$
The eigenvalues are E_n=n(n+1-2delta). Put K=E_d-E_e=(d-e)s. Directly expand D at shifted arguments and use the two eigen-equations:
$$
A_0(x)D(x+i/2)-C_0(x)D(x-i/2)=iKp(x)q(x).
\tag{3}
$$
For real u, A_0(u) and C_0(u) are conjugates. Since e>=1, A>1 by e<2A-1, and C>0, A_0 has one root strictly above and one strictly below the real axis; neither A_0 nor C_0 vanishes on R. For real u define Z(u)=A_0(u)D(u+i/2). Equation (3) gives Im Z=Kpq/2. If p,q have a common real zero then D(u±i/2)=0. Conversely if only p vanishes at u and D(u+i/2)=0, the shifted two-column determinant forces p(u+i)=0, conjugation forces p(u-i)=0, contradicting the crossing zero-run obstruction of the singleton theorem. The q-only case is identical. This proves the boundary characterization.

For each singleton define the real rational function
$$
g_p(u)=\Im(A_0(u)p(u+i))/p(u)
$$
and similarly g_q. Its numerator never vanishes at a real root of p: the real part of A_0 p(u+i) is zero there by the eigen-equation, and a vanishing imaginary part would force the same forbidden crossing run. By §2 every real pole is simple. **Each residue is strictly negative.** One can either use the signed pole signature theorem in [the mixed-pair proof](mixed-pair-strip-classification-agent105.md), J(g_p)=-r_d, or prove this directly: the simple roots vary continuously in order along the convex fixed-delta slice, the residues cannot vanish, and at the common-real-part large-t anchor, x=ty,
$$
p(u+i)/p'(u)=i+O(1/t),\quad A_0(u)/t^2\to-(1+y^2)
$$
at each root u/t tending to a simple real Romanovski root y. Thus all residues are negative at the anchor and everywhere. The constant singleton has no poles.

Away from real seed zeros, the same eigen-equations give
$$
Z(u)/(p(u)q(u))=g_q(u)-g_p(u)+iK/2.
$$
Set F=Re Z/Im Z=2(g_q-g_p)/K. Its leading behavior is F(u)~2u/s, by the degrees and leading coefficients of A_0,D,p,q. Let J(F) sum the signs of its real odd-order pole Laurent coefficients, even-order poles contributing zero. In fact all uncanceled poles here are simple.

First assume no common real zeros. Z then has no real zeros. The total continuous argument change as u traverses R is -pi times the number of roots of D in the closed strip. Indeed the factor A_0 contributes zero (one root in each half-plane), and for the factors of D(u+i/2) a root below the upper boundary contributes -pi, one above +pi; conjugate roots outside the strip cancel. On the other hand arccot F in (0,pi) gives argument modulo pi. Its unwrapped change is -pi sign(s)+pi J(F): the endpoint difference comes from F~2u/s and a positive odd pole requires a +pi correction to the arccot jump, a negative pole -pi. Since the poles of g_p,g_q are disjoint and each residue is negative,
$$
J(F)=\operatorname{sign}(K)(-r_e+r_d)
=\operatorname{sign}(s)(r_e-r_d).
$$
The exact count is therefore R_0=sign(s)(1+r_d-r_e).

For the common-root case, list the distinct common real zeros u_j. At each let a_j<0 and b_j<0 be the simple-pole residues of g_p and g_q. Define nu_j=1 if a_j!=b_j, otherwise 2. The upper-boundary multiplicity of D at u_j+i/2 is exactly nu_j: pq has a double zero, and F has a simple pole precisely if the residues differ; the imaginary constant K/2 ensures exact order two when the pole cancels. Conjugation gives the same lower multiplicity. Remove the real factors (u-u_j)^nu_j from Z(u) before computing its argument change. F is unchanged, and the argument factor count now equals -pi(R_closed-sum nu_j), since exactly the upper-boundary factors were removed and their lower conjugates remain. It follows that
$$
R_{\rm closed}=\operatorname{sign}(s)-J(F)+\sum_j\nu_j
=R_0+\sum_j[\nu_j-\operatorname{sign}(K)\operatorname{sign}(b_j-a_j)] .
\tag{4}
$$
Here sign(0)=0. The contributions from a common pole in the disjoint signed sum cancel because both singleton residues are negative. Each displayed correction is 0 or 2. The exact open-strip count is (4) minus 2 sum nu_j. In particular any common root rules out regularity, and in its absence the regularity criterion is exactly R_0=0, equivalently r_e=r_d+1. This also shows that if R_0=0 and there is a common root, it has simple upper/lower boundary roots and there are no open-strip roots.

## 4. Explicit intervals and resultant

Write L_delta=2 ceil(delta-1/2), an even integer. The counting formula (1) is equivalently
$$
r_n=\max(n\bmod 2,\ \min(n,L_\delta-n)).
\tag{5}
$$
Indeed j is included iff n-j<=ceil(delta-1/2)-1; counting the allowed j gives the clamped linear expression (5).

For d<e, equality r_e=r_d+1 forces opposite parity. If r_d=0, then d even, e odd; for d>0 (5) gives delta<=(d+1)/2, with equality a degree resonance. In that region r_e=1 automatically. No common real roots are possible. For d=0, r_0=0 for all delta; r_e=1 exactly for e=1 or for odd e>=3 and delta<=(e+2)/2, excluding the resonant endpoint. This proves cases 1 and 2 of the statement.

If r_d>=1, then r_e>e mod 2. Hence r_e=min(e,L_delta-e); if r_d<d, (5) gives r_d>=L_delta-d> L_delta-e>=r_e, impossible. Thus r_d=d and r_e=d+1. For e=d+1 this is the high chamber delta>d+1/2, and the [consecutive-pair theorem](consecutive-pair-strip-classification-agent105.md) proves absence of common real roots (spectral commutator). For e>=d+3 the equality requires L_delta=d+e+1, equivalent to (d+e)/2<delta<=(d+e+2)/2. The upper endpoint is an e resonance (reflection to d+1); the center is also an e resonance (reflection to d), and the lower endpoint is an e resonance when d>=1 (reflection to d-1). The open two-sided interval excluding center is exactly the allowed candidate chamber. Here p_d has d real simple roots, so the common-root condition is exactly Res(p_d,p_e)=0. This resultant can be computed without root approximations from the denominator-cleared terminating series (source (2.21)). There are no additional candidate chambers.

## 5. Removing the resultant in two infinite subfamilies

### 5.1. Every gap-three pair

Suppose d>=1, e=d+3, and write h=d+2, delta=h+v with 0<|v|<1/2. Use the recurrence (2), and the explicit diagonal
$$
\beta_j=\frac{\eta}{2}\left[-1+\frac{\delta B}{w_j(w_j+1)}\right].
\tag{6}
$$
For verification, the x^(n-1) coefficient of H x^n is n eta(n+2C-1) after setting Im a2=0 by translation, whereas E_n-E_(n-1)=2(n-delta). Thus the subleading coefficient of monic p_n is n eta(n+2C-1)/(2(n-delta)); subtracting successive subleading coefficients gives (6).

In this window all recurrence coefficients needed are defined. u_j>0 for 1<=j<=d, and u_h<0. At any real root u of p_d, p_(d+1)(u)=-u_d p_(d-1)(u)!=0 by backward recurrence. Two more recurrence steps give
$$
p_{d+3}(u)=p_{d+1}(u)[(u-\beta_{h-1})(u-\beta_h)+|u_h|].
$$
The quadratic factor is strictly positive for EVERY real u. Indeed
$$
(\beta_{h-1}-\beta_h)^2=\frac{\eta^2\delta^2B^2}{v^2(1-v^2)^2},\qquad
4|u_h|=\frac{(\delta^2-v^2)(B^2-v^2)(v^2+\eta^2)}{v^2(1-4v^2)}.
$$
Here delta>1 and B>1 since B=delta+2C-1 and d>=1. If eta=0 the difference of diagonals is zero. Otherwise the ratio of the second display to the first is strictly greater than
$$
\frac{(1-v^2)^4}{1-4v^2}>1.
$$
The first inequality uses delta,B>1 and 1+v^2/eta^2>1; the second follows by expansion (1-z)^4-(1-4z)=z^2(6-4z+z^2)>0 for z=v^2 in (0,1/4). Thus the quadratic discriminant is negative and its leading coefficient positive. No common real root is possible. This proves the entire gap-three regularity window, not just generic regularity.

### 5.2. Every pair starting at degree one

Suppose d=1 and e>=4 even, with (e+1)/2<delta<(e+3)/2 excluding the center. Apply the source zero-index equivalences of (A.3)–(A.5), in the raw nonvanishing form derived in the mixed-pair proof. First take the inverse of deleting II0: at parameters (a1-1/2,a2+1/2) use I degrees {0,e-1}, II degree {0}. The nonzero deletion factor is a positive integer product. Then delete I0: at (a1-1,a2+1) the new set is I {e-2}, II {1}. The extra nonzero factor is e+2-2delta, precisely excluding the center. All active degree bounds hold: e-2<2(A-1)-1 by e<2A-1, and 1<2(C+1)-1 since C>0; A-1>1/2 follows from e>=4 and the original bound. Set delta'=delta-2. The mixed-pair theorem applies, with even I degree e-2, odd II degree 1, and
$$
1-(e-2)+2\delta'=2\delta-e-1>0,\quad
\delta'<(e-1)/2.
$$
Thus the mixed pair is regular. Its seeds are degree-preserving: the original e resonance endpoints and center are excluded, and delta' lies strictly below the first I resonance; the II degree 1 resonance would require delta'=-1. This proves the entire candidate window for d=1 and every odd gap, via nonzero scalar equivalence. If starting d=1,e=2 the consecutive theorem already applies.

## 6. Remaining narrow problem and finite evidence

For d>=2 and odd gap e-d=2k+1>=5 in the candidate window, formula (2) gives a useful precise reduction. Put h=(d+e+1)/2, delta=h+v, 0<|v|<1/2. The recurrence tail indexed by j=d+1,...,e-1 has size 2k and positive links except for u_h<0. At a real root of p_d, p_e/p_(d+1) is exactly the determinant of xI minus this tridiagonal tail. Consequently a proof that this tail determinant is positive on the real axis would remove the resultant entirely. At gap three this is the quadratic above. No such general positivity theorem is asserted yet.

Exploratory floating-point evidence (not part of any proof): [purepair-tail-search.py](../sims/purepair-tail-search.py) samples the actual p_d roots and tail eigenvalues. The two deterministic runs observed no nonpositive tail value in 472,408 tested p_d-root evaluations and no scaled-imaginary part below 1e-10 among 23,515 randomly sampled tail matrices (the smallest observed scaled magnitude was approximately 4.74e-10). These ranges use C>1/2, broad imaginary differences and v in (-.499,.499); they do not prove absence of real zeros or a uniform lower bound, especially near ill-conditioned resonances. The exact resultant criterion does not depend on these experiments.

## 7. Verification status

Source: Odake, PTEP 2019, 123A01, [DOI](https://doi.org/10.1093/ptep/ptz124), (2.21),(2.22),(3.1),(3.6),(3.31),(3.35),(A.3)–(A.5); recurrence DLMF §18.22. The new proof uses the prior singleton index, finite positive Jacobi moment completion, exact discrete two-seed identity (3), a signed pole winding argument, and explicit recurrence discriminant/zero-degree reduction. It is not a claim that the remaining resultant is uniformly nonzero for arbitrary gaps. Eight [auxiliary Lean checks](../sims/PurePair105.lean) pass Lean 4.36.0-rc2 with -DwarningAsError=true and only standard axioms; they check the spectral factor, finite moment budgets, central scalar inequalities and mixed-window arithmetic. Analytic winding, determinant and moment bridges are proved in prose. Independent review and comprehensive novelty assessment remain pending.

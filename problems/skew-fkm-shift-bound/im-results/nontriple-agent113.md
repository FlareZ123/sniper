# Complete three-row incomplete-overlap theorem (A113)

**Author proof, 2026-12-13; independent review pending.** For a connected skew diagram of three nonempty rows of lengths p,q,r, let x,y be the positive adjacent overlaps, u=p-x, v=r-y, z=x+y-q, a=q+u+v and A=a-1. If z<=1, its unscaled normalized weak order polynomial N! Omega(t), N=p+q+r, is in the nonnegative integer shift monoid with cap max(a,height-1). In fact A suffices whenever all rows have length at least three. This closes the whole incomplete-overlap and single-cell-triple-overlap region, with no bound on any row, overlap or overhang. Together with the previous proper triple-overlap theorems, only untreated zero-middle-deficit triple boundaries remain for connected three-row shapes. No original-problem count change.

The proof uses the classical four-term determinant, degree-four double-root and degree-three single-root reductions, the earlier arbitrary-length coefficient inequalities, and an exact rational grid plus finite integer carry. Scripts: [signs](../sims/NonTripleSigns113.py), [mass](../sims/NonTripleMass113.py), [one overhang](../sims/NonTripleOneSide113.py), [zero deficit](../sims/NonTripleZeroDeficit113.py).

## 1. Four-term identity and a low-budget theorem

By the [A31 small-row theorem](two-cell-middle-agent31.md) and its cited outer-row results, assume p,q,r>=3. The [three-row ribbon theorem](three-row-ribbon-agent31.md) covers x=y=1, so x+y>=3. Put i=q-x, j=q-y, P=q+u, R=q+v. The skew shape is (a,R,r)/(i+v,v,0). In the Kreweras determinant the lower-left binomial index is z-2<0, so that entry is zero even when z=1. Write W(c,l)=product_{h=0}^{l-1}(t+(c+h)s), H_l=W(1,l-1), and use homogeneous variables t,s. The four-term formula is
    N! Omega/t = D0 t^2 H_p H_q H_r - B1 t(t-s) H_P H_x H_r
      - B2 t(t-s) H_p H_R H_y + C0(t-s)(t-2s) H_a H_x H_y,
where D0=N!/(p!q!r!), B1=N!/((P+1)!(x-1)!r!), B2=N!/(p!(R+1)!(y-1)!), C0=N!/((a+2)!(x-1)!(y-1)!). These are integer multinomials. This is precisely Section 1 of [A31's middle-density theorem](middle-density-agent31.md), blob b676d77ddb7725209f65a395f69083f36bd0ffba, and remains valid at z=1.

In fact A31's entire general sufficient criterion (Sections 2-3) extends to z=1: when A>=30, x+y>=3 and p,q,r>=3, the monoid result follows from
    S(1+1/A+3/((A+1)(A+3)))<=1,
where alpha=pq/[P(P+1)], beta=rq/[R(R+1)], S=alpha+beta. The only place the proof uses x+y<=q beyond the four-term determinant is its estimate theta1+theta2<=a/(a+2), where theta1=P(P+1)r/[a(a+1)(a+2)] and theta2=R(R+1)p/[a(a+1)(a+2)]. At z=1, p+r=a+1, P,R<=a, giving theta1+theta2<1 as well. The adaptive split then still has (3+4/A)theta1 theta2/(theta1+theta2)<3/4+1/A; all subsequent exchange errors and inequalities are unchanged (in the small x+y cases the bound P+r=a+y is still exact). Thus the original constructive argument works verbatim with this strict bound. No assumption of the theorem's middle-density special cases is used.

In particular the budget S<=1-4/(3a) suffices for A>=30: the difference of 1 and the product of this bound with the criterion factor is (A^3-4A^2+10A+3)/(3A(A+1)^2(A+3))>0. For i,j>=1, uv>=q^2 implies this budget by A77's elementary estimate: q/P+q/R<=1 and each normalized ratio is at most q/P or q/R times 1-2/(a+1). For i=0 or j=0 the same implication holds for q>=4, even dropping both deficits: S<=q/(P+1)+q/(R+1). At fixed a and uv>=q^2 the inequality 3a[(P+1)(R+1)-q(P+R+2)]>=4(P+1)(R+1) is weakest at uv=q^2. There it is equivalent to 3a(a-q+1)>=4(qa+q^2+a+q+1); at a>=3q its difference is increasing and at a=3q equals 2q^2-7q-4>=0. For q=3,u>=q,v>=u,a>=31 the crude S<=6/7 suffices. Thus by rotation u<=v, every u>=q case is covered by the old budget or the finite width-a<=30 remainder. We may assume u<q for the new sign arguments.

## 2. Positive overhangs and a double-root reduction

Assume 1<=u<=v and j>=1, allowing i=0. Extract the common permitted word t H_x H_y H_q W(q,v-k), where k=min(j,v), w=max(j,v). At t=A,s=Z-1 write L(c,m)=product_{h=0}^{m-1}(Z+(A-c-h)/(c+h)). The remaining quotient degree is d=k+u+2. With U=L(x,u), U'=L(q,u), V=L(y,k), V'=L(R-k,k), T_u=L(R,u), gamma=pqr/[a(a+1)(a+2)], Y=A+1-Z, Z0=A+2-2Z, put K0=A^2, K1=-A Y, K2=Y Z0. The normalized quotient is
    E=V B+V'(beta U K1+gamma T_u K2), B=U K0+alpha U' K1.
Its endpoint coefficients are f_m=D0 (x)_u (y)_k [Z^m]E/A^d, by the factorial cancellations in Section 1 (the common word leaves normalized ratios unchanged). Since U>=U' and A-alpha(A+1)>=1, B=A(AU-alpha Y U')>=A U coefficientwise, with top coefficient alpha A. Indeed alpha<=q/(P+1) and a=P+v imply A-alpha a>=u+v-1-q(v-1)/(P+1)>=u. Retain epsilon=1/(16A^2) of VB.

Use exactly the [double effective-root lemma](double-root-agent113.md), pinned blob 11ef518d097619cf28edb815e6e4bb6c2fa73465, Section 2: V'=H_v V_p, U'=H_u N_p, T_u=Z Q_p, where
    H_v=Z+(u+k-1)/(R-k), V_p=L(R-k+1,k-1),
    H_u=Z+(u+v-1)/q, N_p=L(q+1,u-1), Q_p=L(R,u-1),
    J_v=H_v+4 A k w/[(2y+k-1)(2R-k-1)],
    J_u=H_u+4 A u i/[(2x+u-1)(2q+u-1)].
The effective-root comparisons V>=J_v V_p and U>=J_u N_p follow from the positive paired-root gap sums and the same two Cauchy-Schwarz inequalities; i=0 gives equality in the U comparison. After replacing (1-epsilon)V B, the multiplier of U is (1-epsilon) J_v A^2 - beta A Y H_v, coefficientwise nonnegative since A-beta(A+1)>=v>=1 and epsilon A<1. Hence
    E>=epsilon V B + V_p(N_p K+Q_p C),
    K=(1-epsilon) J_u J_v A^2 - beta A Y J_u H_v - alpha(1-epsilon)A Y H_u J_v,
    C=gamma Z H_v Y Z0.
All inequalities are coefficientwise. Put T=K+C, Delta=N_p-Q_p>=0, n=u-1 and d_N=A(v-1)/[(q+1)R]. By the [arbitrary-length derivative bound](../sims/LowIPeel77.lean), Delta_(b-1)<=d_N b (N_p)_b. Thus N_p K+Q_p C=N_p T-Delta C. Its coefficients are nonnegative if
    G_l=T_l-d_N n (C_(l+1))_+>=0 (l=1,...,4),
    T_0>=0,
    T_0-d_N n(C_1)_+ + G_1 nmin>=0,
where nmin=v/(q+u-1), c_+=max(c,0), and absent coefficients are zero. Indeed after shifting the derivative charges, each constant contribution at index b has lower factor T_0-d_N b(C_1)_+. One neighboring G_1 term supplies at least G_1 b nmin/n, by the adjacent ratio lemma (`Redistribution113.lean`, adjacent). This gives an affine lower bound on 0<=b<=n whose endpoints are the two inequalities above. Each neighboring term is used only once. If n=0, Delta=0 and only T_0,G_l>=0 are needed. This is the one-dimensional version of the earlier bilinear redistribution.

The exact checker clears the same positive common denominator as the double-root theorem. Its `cert` computes T,C and the five degree-index inequalities plus the last corner (six polynomials per cone). Coefficient signs decide each positive-part branch, otherwise both branches are checked. The cones cover the whole domain as follows. For z<=0 set c=q-x-y>=0, so i=y+c,j=x+c. With positive x,y,u,v, u<=v,u<q, there are six cases: v<=x; x<v<=j and u<=x; x<u<=v<=j; v>=j and u<=x; v>=j and x<u<=j; j<=u<=v. In each, the ordered differences and the residual c or y are nonnegative. For the last case write u=j+W and y=W+1+T, valid since u<q=j+y. These are precisely `params(1)` through `params(6)`. For z=1,i,j>=1 use the twelve orderings of (i,j,u,v) with u before v, q=i+j+1. As in the double-root theorem, use the cap W=u-max(i,j)<=min(i,j)=1+X when u follows both i,j, replacing negative W^h monomials by their lower bounds with one factor of W replaced by 1+X. Three such inequalities require this transformation; all resulting coefficients are nonnegative. For z=1,i=0,j=q-1, x=q,y=1, use u<=v<=j and u<=j<=v, `params(7)` and `params(8)`. All twenty cones pass, 120 sign polynomials, 2,320,041 nonzero monomials before cap transformations, three capped inequalities. Therefore E>=epsilon VB throughout the domain. The top coefficient is positive (only gamma V'T_u K2 reaches degree d).

## 3. Other boundaries

### One overhang, u=0,v>=1,i,j>=1

By rotation only this order is necessary. Now U=U'=T_u=1, k=min(j,v)>=1, and B=A^2+alpha K1 is a linear polynomial with constant at least A and top alpha A; alpha=x/(q+1), A-alpha(A+1)>=1 since x<=q-1 and A>=q. Use the same V effective root with H_v=Z+(k-1)/(R-k), J_v as above. Then
    E>=epsilon V B + V_p[(1-epsilon) J_v B+H_v(beta K1+gamma K2)].
The bracket has degree three. Its four coefficients are nonnegative by exact expansions in `NonTripleOneSide113.py`, nine cones: for z<=0 use v<=x, x<v<=j, v>=j; for z=1 use the six orderings of (i,j,v). All 36 polynomials, 22,078 nonzero coefficients pass without caps. The top endpoint is positive as above. If i=0 in this case, x=q,y=1,p=q, so A31's [aligned-pair theorem](aligned-equal-pair-agent31.md) already applies. If j=0 then x=1,p=1, an earlier small-row case.

### Zero middle deficit j=0, positive overhangs

Here y=q,x=1,z=1, k=0. The p>=3 assumption gives u>=2. Keep the orientation u<=v. The quotient is E=U B+alpha U' K1+gamma T_u K2, with B=A^2+beta K1, beta=q/(R+1). Again B has constant >=A and top beta A since A-beta(A+1)=a(v+1)/(R+1)-1>=v. Use epsilon U B as reserve; U>=J_u N_p yields the residual N_p K+Q_p C with
    K=(1-epsilon)J_u B+alpha H_u K1, C=gamma Z Y Z0.
Exactly the same one-dimensional redistribution applies with l=1,2,3. Write u=2+X,i=u+Y1,v=u+W (u<q=i+1), giving the whole domain. The five sign polynomials, 3,461 nonzero coefficients in `NonTripleZeroDeficit113.py` pass; hence the reserve and positive top follow. Note the reserve multiplier is beta, not alpha, on this boundary.

### Both overhangs zero

Then x=p>=3,y=r>=3, q>=5, m=x+y<=q+1, A=q-1. The quotient is degree two, divided by D0:
    T0=A^2-m A q/(q+1)+xy q/(q+2),
    T1=m A/(q+1)-xy(3q+1)/((q+1)(q+2)), T2=2xy/((q+1)(q+2)).
If m<=q, T0> -1+9q/(q+2)>1. If m=q+1, xy>=3(q-2), giving T0>=-A+q=1. From xy<=m^2/4, T1>=m(q^2-9)/[4(q+1)(q+2)]>=1/2 for q>=5,m>=6. Finally D0=binom(N,q)binom(m,x)>=20 binom(N,4)>=5q^4/6>=4A^3. Thus D0 T0/A^2,D0 T1/A^2>=2(A-1), T2>0; the integer carry in Section 5 suffices. This covers all double-zero-overhang cases not already small rows.

## 4. Quantitative reserve and exact infinite-size grid

For the remaining cases let m_U,m_V be the products of min(s,A-s) over the intervals [x,x+u-1], [y,y+k-1], with empty product one. Every coefficient of each raw interval is at least its minimum product. For u>=1, (x)_u B has coefficients at least alpha A m_U in every degree 0,...,u+1 (degrees through u from B>=A U, top alpha A(x)_u). For u=0 the same holds with m_U=1. For j=0 replace alpha by beta. Hence in all cases every non-top endpoint satisfies
    f_m>=D0 lambda m_U m_V/[16 A^(k+u+3)],
where lambda=alpha except j=0 where lambda=beta. Put M0=D0 m_U m_V/A^(k+u). For u<q, alpha>=1/(2q) (also u=0); beta>=1/(2q) at base v=u<q. With d=k+u+2<=A (q>=3, if v=1 then k,u<=1), M0>=32 q A^5 suffices for f_m>=d(A-1).

At index h=0,...,u-1 both x+h>=h+1 and A-x-h=i+u+v-1-h>=h+1; similarly for V since j+v>=2k. Thus m_U>=u!,m_V>=k!. Let b0=max(p,r), m0=min(p,r)>=u. Exact factorial cancellation gives
    M0 = [product_{h=1}^k (p+r+h)/A][product_{h=k+1}^q (p+r+h)/h]
        [product_{h=1}^u (b0+h)/A][product_{h=u+1}^{m0} (b0+h)/h]
        * (m_U/u!)(m_V/k!).
It suffices first to handle v<=j and v=u>=j (base v=max(j,u) for the tail). Then A<3q. For q>=80 the following exact grid certifies M0>=32*3^5 q^6 in the high-budget region S>1-4/(3a).

Use floor grid indices I,J,U0,V0 of i/q,j/q,u/q,v/q with g=16. Since i+j>=q-1, I+J>=g-2 for q>=80. In the first base region V0<=J,K=V0; in the second V0=U0>=J,K=J. The second includes j=0; the first includes u=0. Set xlo=(g-I-1)/g,xhi=(g-I)/g, ylo,yhi analogously. Put Ulo=U0/g,Vlo=V0/g,Uhi=(U0+1)/g,Vhi=(V0+1)/g. Omit cells guaranteed to satisfy the old budget, using the exact same upper bounds for alpha,beta as the double-root theorem Section 5: maximize (1+c-I/g)/(1+c)^2 on the U interval, at the clamped point 2I/g-1, and symmetrically for beta. If their sum<=1-4/(3*80), the cell is old-budget.

Because alpha<=(x/q)+1/4 and beta<=(y/q)+1/4 (t/(1+t)^2<=1/4), high budget implies (x+y)/q>1/2-4/(3q). Define
    Alo=1+Ulo+Vlo-1/80, Ahi=1+Uhi+Vhi,
    nlo=max(xlo+ylo,1/2-4/(3*80))+Ulo+Vlo,
    Blo=max(nlo/2,xlo+Ulo,ylo+Vlo,K/g),
    Mlo=max(U0,min(g-I-1+U0,g-J-1+V0)).
These are lower/upper bounds for A/q, lower bounds for (p+r)/q,b0/q, and g*m0/q>=Mlo. In a block (h q/g,(h+1)q/g] the four binomial groups give lower factors
    (nlo+h/g)/Ahi                     h<K,
    min(1,(nlo+K/g)/Ahi)              h=K,
    1+nlo/((h+1)/g)                   K+1<=h<g,
    (Blo+h/g)/Ahi                     h<U0,
    min(1,(Blo+U0/g)/Ahi)             h=U0,
    1+Blo/((h+1)/g)                   U0+1<=h<Mlo.
The boundary min handles uncertain inclusion of the potentially subunit first and third group. The omitted factors of the second and fourth groups are >=1. For (lo,hi,c)=(xlo,xhi,U0),(ylo,yhi,K), h<c, multiply by max(1,min(Alo-hi-(h+1)/g,lo+h/g-1/80)/((h+1)/g)); these are guaranteed lower raw improvement ratios by the same block argument as the double-root theorem. This defines rational bases c_h>0. Then M0>=product c_h^n_h(q), n_h(q)=floor((h+1)q/g)-floor(h q/g). `NonTripleMass113.py` checks each of 1,771 retained cells at q=80,...,95 (28,336 exact inequalities), and verifies (product c_h)*80^6>=96^6. Increasing q by 16 increases all block counts by one; the target growth ratio decreases. Thus the claimed bound is proved for all q>=80, not sampled.

For v>=max(j,u), k=j and both raw intervals are fixed, so their minimum products are nondecreasing. Here r=A-(j+u-1), n0=x+y+1, and the same reciprocal convexity argument gives
    A d(log D0)/dA >= j+u-1 + 2 n0 A/(2A+n0+1).
At a high-budget base, n0>q/2-1/3 and q>=80, A>=q (v>=1 and if u=0 then v=j>=1), so the fraction is >8. Therefore D0/A^(j+u+5) is nondecreasing, giving the required reserve for alpha constant. For j=0, lambda=beta=q/(R+1), its logarithmic derivative is -A/(R+1)>-2 because v>=u; the same bound proves D0 beta/A^(u+5) nondecreasing. If the base is old-budget, beta is nonincreasing for R>=2j while the threshold increases. Hence the large-size argument covers the entire tail.

## 5. Exact small-size remainder and unscaled carry

The three finite checkers enumerate q=3,...,79, all x,y>=1, x+y<=q+1, and both overhangs with p,r>=3. They exclude ribbon x=y=1 and the already established aligned/small-row boundaries. Rotate to u<=v. For u<q, enumerate v<j individually and then v>=max(j,u,3-y) (also v>=1 for the one-overhang case). Use the old budget only when a>=31, or compare the literal reserve bound to d(A-1), or evaluate the integer four-term quotient directly at t=A,s=Z-1 and apply the endpoint conductor. In the last fallback, perform actual signed Euclidean carry. For u>=q, use the direct endpoint/carry for every finite a<=30 (never the reserve, whose signs were certified only for u<q). All larger widths satisfy the old budget by Section 1.

A tail closes as soon as the old budget holds, or both
    2 n0 A >=5(2A+n0+1), D0 alpha m_U m_V >=16 d A^(j+u+4)
(and for j=0 replace 5 by 7 and alpha by beta). The second gives f_m>=dA; the first and derivative bound above ensure D0 lambda/A^(j+u+4) nondecreasing. The tail reserve persists. Before closure, handle each individual v as above. For i,j>=1,u>=1 old budget holds no later than max(ceil(q^2/u),31-q-u). For u=0, v>=max(q^2,31-q) yields alpha<=(q-1)/(q+1), beta<=1/(q+1), hence old budget. At a zero deficit and positive u, v>=q^2+31 ensures S<=q/(q+2)+1/(q+1)=1-q/((q+1)(q+2))<=1-4/(3a). Thus all loops have proved finite bounds. Every tested tail closed.

The conductor is the exact integer radix carry of the earlier proofs: expand in signed integer words t^(d-b)(t+s)^b, descend b with A(t+s)=(A-1)t+(t+A s), retain Euclidean residues 0,...,A-1. Total loss at each non-top endpoint is <=d(A-1) by the binomial probabilities per level, and the top loss is <1. Final endpoint multiplicities are integers and nonnegative. When the conservative loss bound fails, the script executes the carry and asserts every endpoint nonnegative instead. All shifts in the quotient and extracted common word are permitted.

Exact totals, in order (prior-budget individual, reserve, endpoint, direct carry, reserve tails, prior-budget tails):

    both positive, i,j>=1: 73506882 3105494 28507 9872 78913 4900061
    one positive, i,j>=1:   2662614  413170  3934  267  9471   69531
    zero middle deficit:      38489   40320  1628  321  1466    4617

These are disjoint finite parameter cases and proved infinite tails, not merely sampled endpoints. Together with Section 3 double-zero proof and prior A31 small-row/ribbon/aligned cases, all incomplete and single-cell triple overlaps are covered. Independent nonauthor review and scoped external priority remain pending. The effective-root, derivative and adjacent-ratio lemmas inherit the Lean-checked rational declarations; the determinant bridge, expansions, mass grid and conductor are not claimed fully formalized. Run `python3 sims/NonTripleSigns113.py --workers 4`, `python3 sims/NonTripleMass113.py --workers 4`, `python3 sims/NonTripleOneSide113.py --workers 4`, `python3 sims/NonTripleZeroDeficit113.py --workers 4` from the problem directory with Python 3 and SymPy. No original count change.

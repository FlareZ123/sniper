# All-orbit layer-cake theorem and uniform inactive cost bands

Agent147, issue #6140, 2026-12-15. **Author-level proof, independent review requested.** New general mean theorem for all finite orbit orders; new ratio bounds in low and near-supercritical inactive costs, plus larger active orbit orders.

## 1. Mean envelope for every finite orbit order

Model and scaling as in [active-phase proof](zhai-active-phase-diameter.md). Let q>=1, m>=1, p generate Z/m, a>0, h=q*a, q*u=z+phi, 0<=phi<1. For component n=0..q-1, write the relative spatial coordinate ell+s (ell mod m, 0<=s<1). For cycle j>=0 put
B_j(s)=j*h+{s-j*phi},
d_j=d_(n+j*q)(ell-j*z-ceil(j*phi-s)),
where d_N is the forward integer distance to A_N={0,p,...,N*p} mod m. The literal cost excluding n*a is W=min_j(B_j+d_j). The auxiliary cost is f(s)=min_{j>=0} B_j(s), mean M, diameter H. Define tail envelope
b_j(s)=min_{k>=j} B_k(s)=j*h+f({s-j*phi}).
Then b_j=min(B_j,b_(j+1)), b_j is nondecreasing and tends to infinity, and c_j=b_(j+1)-b_j=c({s-j*phi}), c=b_1-f>=0.

Since W>=b_0, the following layer-cake identity is exact:
W-b_0=sum_{j>=0} I_j, where I_j=min(c_j,(W-b_j)_+).
If c_j=0, I_j=0. Otherwise b_j=B_j, so W<=B_j+d_j implies I_j<=d_j. Also n*a+W<=D. Therefore

    I_j <= min(c_j,d_j,(D-n*a-b_j)_+).

If A_(n+j*q) covers the grid then d_j=0 and the summand vanishes. Summing and integrating, translate s by -j*phi mod 1 and permute ell by the corresponding integer shift (which may depend on s). Reindex N=n+j*q, and note n*a+b_j=N*a+f({s-j*phi}). This yields the **diameter-truncated mean envelope**

    mu <= M+(q-1)*a/2
          + (1/(q*m))*sum_{N=0}^{m-2} sum_{ell=0}^{m-1}
            integral_0^1 min(d_N(ell), c(s), (D-N*a-f(s))_+) ds.       (E)

No restriction m<=2q+1. No independence assumption on the translated hole sets. The scalar tailIncrement is certified in AllOrbit147.lean.

Dropping the D term yields an untruncated envelope. For inverse step p' mod m, let T_j(ell)=min_{i=0..j-1} p'*(ell-i) mod m (nonnegative representatives), Q_j=sum_ell T_j(ell). Then d_N(ell)>=j iff N<T_j(ell), since distance >=j means no anchor in ell,ell-1,...,ell-j+1. Define F_j=integral min(j,c(s)) ds, F_0=0. Summing integer-distance layers gives

    mu <= M+(q-1)*a/2+(1/(q*m))*sum_{j=1}^{m-1} F_j*(Q_j-Q_(j+1)).  (U)

Q_m=0. This extends A78's untruncated mean formula from m<=2q+1 to EVERY finite m, by an exact layer-cake argument rather than an assumption that all cycles beyond the first are full. The case m=1 has an empty sum. Q_j are triangular gap sums of the inverse rotation A'_(j-1).

For active phi>h, B_1-s<=1-(phi-h)<1 and c=max(0,b_1-s)<=1-(phi-h). Integral c=h because b_1=h+f shifted. Thus F_j=h for j>=1, Q_1=m*(m-1)/2:

    mu <= M+(q+m-2)*a/2.                                           (A)

Also, in (E) the integer distance is only a nonzero indicator. If V(y)=integral (y-f(s))_+ ds, then
integral min(c,(y-f)_+) = V(y)-V(y-h),
so (E) simplifies to a sum with weights (m-N-1) and this difference of stop-loss transforms. This is a new D-dependent envelope for arbitrary m, not a conjectured full ratio result.

## 2. Extended active range q>=50, m<=13q/5

For q+2<=m<=2q+1 the prior active theorem holds for q>=3. For 2q+1<m<=13q/5, set r=m-q-1 and n=floor((r-3)/3). Then 0<=n<q. At fixed s, first-cycle holes count r-n; at most 2(n+1) cells have d_0<=1. Since r-n>2(n+1), choose d_0>=2 and d_1>=1 simultaneously, irrespective of z,p,s. For active delta=phi-h>0, B_2-B_0<=2(1-delta)<2 and B_2-B_1<=1-delta<1, so both earlier routes cost at least B_2. Every later route k>=2 costs at least b_2, whether or not its grid is full. Thus D>=H+(2q+n)*a.

Use (A), R_q=2/3-1/(6q^2)>=1999/3000 and lambda=((q+m-2)/2-R_q*(2q+n))/q. Since n>=(m-q-6)/3, m<=13q/5, q>=50, lambda<=3/25 (linear inequality, certified). If the auxiliary prefix has >=3 anchors, A18 gives M<=7H/12 and h<=H/2, hence M+lambda*h<1999H/3000. For two anchors, delta=phi-h<=1/2, M=1/2-delta*(1-phi), H=max(phi,1-delta). Fix delta: on phi<=1-delta compare at equality; on phi>=1-delta compare both endpoints 1-delta and 1. At balanced point the strict inequality M+(3/25)*h<1999H/3000 is a quadratic with positive minimum (complete square using 6000delta-1279). At phi=1 the bound is immediate. The exact scalar inequality is extendedActiveTwo. This proves strict R_q throughout the enlarged range. No need for k>=2 to cover the grid.

## 3. Uniform low inactive cost: 0<h<=1, phi<=h

For q+2<=m<=2q+1 set r=m-q-1, t=h-phi. Then f(s)=s, c(s)=t+1_{s<phi}. F_1=h-phi*t, F_j=h for j>=2. Let k=min(p',m-p') (positive), X=k*(m-k)/m, so Q_1-Q_2=k*(m-k). By (U),

    mu <= 1/2 + h*(q+m-2)/(2q) - (X/q)*phi*t.                   (L)

For the diameter, define n2=min(q-1,m-k-2). Some cell in A_n2 has d_n2>=2: the inverse two-anchor set {0,p'} has largest gap m-k, so some arrival T_2=m-k-1>n2. Full-grid comparator is s+min(d_n,t+1_{s<phi}); its supremum on such cell is 1+h. Actual cost is no smaller, hence D>=1+h+n2*a.

For m=2q+1 we also need a refined joint-hole bound. A prefix of n+1 anchors has at most min(k,n+1) nonunit gaps: there are at least (n+1-k)_+ adjacency pairs because indices differing by k (with appropriate sign) map to adjacent residues. Hence at most (n+1)+2*min(k,n+1) cells have d_n<=2. At any s the missing first-cycle cells count r-n. Define
n3=max(floor((r-4)/4),floor((r-2k-2)/2)).
When n3>=0 this is less than q, and one of the two respective counts 3(n+1), n+1+2k is strictly less than r-n at n=n3. Thus there is a cell with d_0>=3,d_1>=1 at every s, independently of shifts. Here cycles k>=2 are full. For s approaching phi from below (or 1 from below if phi=0), beta_1=t+1, beta_2=t for phi>0, and both t if phi=0. At this simultaneous hole, min(d_0,beta_1+d_1,beta_1+beta_2)=beta_1+beta_2, giving D>=1+h+t+n3*a. For s with {s-phi} approaching phi from below, beta_2=t+1 and d_0>=3>=beta_1+1, d_1>=1 imply cost>=s+beta_1+1. This gives D>=1+h+phi+n3*a (phi=0 is already covered). Therefore

    D>=1+h+max(t,phi)+n3*a.                                      (J)

### r<q, q>=4
Write b=q-r>=1, d=max(0,k-r), n2=q-1-d. Ignore the nonpositive defect in (L). The difference from R_q*(1+h+n2*a) is affine in h, negative at h=0. At h=1, multiplied by q, it is
(1-3b+4d)/6 + 1/(2q) - (1+d)/(6q^2).
If b=1, k<=q and k=q is not primitive mod 2q, hence d=0. If b=2, d<=1. If b=3, d<=1 since k=q-1 is not primitive mod 2q-2. If b>=4, d<=(b+1)/2. In all cases 1-3b+4d<=-1, so expression is negative for q>=4. This proves the low inactive range m<=2q.

### r=q, q>=10
Now m=2q+1, n2=q-1. Let s0=(n3+1)/q=max(floor(q/4),floor(q/2)-k)/q, and s=min(phi,t)/h in [0,1/2]. Then 0<s0<1/2, (L) has defect (X/q)*s*(1-s)*h^2, and D lower bound from n2 and (J) is
1+h*(2-1/q+max(0,s0-s)).
For fixed s, the difference between (L) and R_q times this lower bound, divided by h, is increasing for 0<h<=1: derivative is (R_q-1/2)/h^2-(X/q)*s*(1-s)>0 since X/q<=m/(4q), and R_q-1/2>m/(16q) for q>=3 (2q^2-3q-8>0). It suffices to check h=1, where multiplying by q reduces to
C_q < X*s*(1-s)+R_q*q*max(0,s0-s),
C_q=1/6+1/(2q)-1/(6q^2)<13/60.
On s>=s0 the right side is increasing; on [0,s0] it is concave, so check 0,s0. At zero R_q*q*s0>=R_q*floor(q/4)>13/60. If k=1, X>=20/21 and s0>=7/20, so X*s0*(1-s0)>=13/60. If k>=2, X>=38/21 and s0>=7/40, so the product exceeds 13/60. This proves strict bound uniformly for q>=10, including the extremal orbit order. All smaller q=2,3 were addressed separately; q=4,5 are covered by further local exact continuous-cell calculations; remaining small q=6..9 can be checked by the existing exact certificate (CI matrix).

## 4. Near-supercritical inactive costs h>=m-1, q>=5, q+2<=m<=2q+1

For h>=m use the pinned A12 supercritical theorem. Suppose m-1<=h<=m. Put delta=m-h. Since t=h-phi>=m-2, every component n>=1 has max d_n<=m-n-1<=m-2, so the zero-cycle route is exact there. In component 0, choose the last cell d_0=m-1. The full-grid comparator supremum is m if t>=m-1; otherwise t=m-2+alpha, alpha+phi=2-delta, giving m-1+max(alpha,phi)>=m-delta/2. Hence e=(m-D)_+<=delta/2.

Let P_n be sum of squared circular gap lengths of A_n, T_n sum of cubes, G_n largest gap. At insertion i=1..q-1, split gap L_i into b_i,c_i, Delta_i=P_(i-1)-P_i=2*b_i*c_i; L_i*Delta_i=(2/3)*(T_(i-1)-T_i). For i>=2, D>=(i-1)*a+L_i. For i=1, L_1=m and add deficiency e. Since D>=(q-1)*a+G_(q-1), and G_(q-1)*P_(q-1)>=T_(q-1), telescoping yields
sum_{n=0}^{q-1} P_n
<= (D/a+1)*m^2 - 2*m^3/(3a) - T_(q-1)/(3a) + e*Delta_1/a.
Proof: sum P_n=q*P_(q-1)+sum_i i*Delta_i; use the split identity and final component inequality. Also T_(q-1)>=m^3/q^2 by convexity (q positive gaps).
The actual mean is no larger than the zero-cycle mean A*h+sum P_n/(2qm), with A=(q-1)/(2q), B=(1-1/q^2)/6, R_q=1/2+B, c=m/(2h), V=Delta_1/(2hm)<=c/2. Substitution gives
mu-R_q*D <= -delta*(A-2c*B)+(c-R_q)*(D-m)+V*e.
For q>=5, c<=7/12<R_q. If D>=m, the last two terms are nonpositive. Otherwise (c-R_q)*(D-m)=(R_q-c)*e. Since e<=delta/2, V<=c/2 and c>=1/2, the positive error is at most delta*(R_q-1/4)/2. For q=5, A-2cB>=2/5-(7/6)*(4/25)=16/75>(33/50-1/4)/2. For q>=6, A-2cB>=5/12-8/(7*6)=19/84>5/24>=(R_q-1/4)/2. Thus mu<=R_q D. Scalar highCostTransfer proves the final implication.

## Summary and frontier
This establishes the untruncated and diameter-truncated mean bounds for all finite orbit orders, strict active ratio through m<=13q/5 for q>=50, low inactive bands for all q>=10 in q+2..2q+1, and near-supercritical band for q>=5. It does not settle the middle-cost inactive regime for large q, general m, unequal costs, different residues, or the original Zhai endpoint. Prior exact sharp q=2 counterexample to R_2 remains valid. Dependencies: A18 active-prefix theorem pinned at 94b5d6c8764d0ff30adc1e7464f0cafcb82067be; A12 pinned bbc0bf17f6cdef1f4a3604c22dcc9f61bae255b1. Eight rational scalar Lean lemmas pass strict local Lean 4.36.0-rc2 with standard axioms only. No full-real integration formalization claimed.

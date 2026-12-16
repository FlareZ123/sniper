# The critical large-q transition rho=c q^2: explicit connected frontier

Agent 25, 2026-12-01, issue #1169. Analytic companion, independent review/priority pending. Extends [the wide intermediate wedge](wide-growing-rho-frontier-agent25.md) through its first genuinely new critical scale.

## Theorem

Use q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v in (0,1+rho], r=rho/q and z=(y-u)/v. The rescaled moments are m_0=1, m_n=K h_n for n>=1, where h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), h_1=1.

Let c=rho/q^2 vary in any compact interval [c_-,c_+] contained in (0,infinity). Uniformly over c and physical K, for sufficiently large q the full Stieltjes set of y>=0 is one closed interval [0,u+v z_*], with
z_*/q^7 = ell(c)+o(1).
Here ell(c) is the unique positive root of
R_c(L)=c^2(c+3)-L - c^2(c+4)^2 L^4/T_c(L)=0,
T_c(L)=(L+1)^4(L+c+1)-L^5.
The endpoint is independent of K, the unshifted operator remains strictly positive through the relevant range, and the shifted operator has a simple transversal one-dimensional kernel at z_*. The coefficient expansion
T_c(L)=(c+5)L^4+(4c+10)L^3+(6c+10)L^2+(4c+5)L+c+1
has strictly positive coefficients. Therefore T_c(L)/L^4 strictly decreases on L>0, R_c strictly decreases with derivative <=-1, and its root is simple, strictly between 0 and c^2(c+3).

The limiting root interpolates between the adjacent power scales:
ell(c)~3c^2 as c->0, and ell(c)~2c^(3/2) as c->infinity.
The latter is an asymptotic of the limiting function, NOT a claim uniform for growing c with q; the next wedge still needs a proof.

## 1. Uniform polynomial and product bounds

Use A,B,D,E,G,F,P,U,V,W,N and X_n=z+q^n,H=z+r q^2 from the wide-wedge manuscript. Add
J_3=h_7-h_4^2, Q=A J_3-E^2.
Thus A=h_3-h_2^2, B=h_4-h_2h_3, D=h_5-h_3^2, E=h_5-h_2h_4, G=h_6-h_3h_4, F=AD-B^2, P=AG-BE, U=h_2h_4-h_3^2, V=h_2h_5-h_3h_4, W=h_2h_6-h_4^2, N=UW-V^2. The identity VA-BU=h_2 F remains exact.

Fix M>1+max_[c_-,c_+] c^2(c+3). Throughout z<=M q^7 and r=cq, h_n is comparable to (z+r q^n) X_n^(n-2) for each fixed n>=2, h_2 comparable H, h_6 comparable r q^6 X_6^4, and uniformly for n>=7 h_n comparable r q^(n(n-1)). For the last estimate reorder factors: the first normalized factor is comparable to r and the remaining product is between 1 and exp((n-2)z/q^n+r/(q-1)), uniformly bounded. For h_6 the ratio z/(r q^6)<=M/c_- is bounded. Constants may depend on c_-,c_+,M. Lower bounds h_n>=r q^(n(n-1)) hold.

The [exact replay](../sims/check-critical-rho-q2-agent25.py) verifies the leading q-exponents of every z coefficient after r=cq. For A,B,D,E,F,P,U,V,W,N these are exactly those obtained by adding the r- and q-exponents in the wide-wedge table, with possibly additional terms of the same degree. Each leading coefficient is a polynomial in c with strictly positive coefficients, except the highest z coefficients of F,P,N which are negative. Hence the same comparisons (2),(3) of the wide-wedge paper hold, uniformly for the present range:
A comparable r q^3 X_3, B comparable r q^4 X_4^2,
D,E comparable r q^5 X_5^3,
U comparable r q^4 H X_4^2, V comparable r q^5 H X_5^3,
N comparable r^2 q^16 H^2 X_4^2 X_6^3,
|P|<=C r^2 q^15 X_3 X_6^3,
|F|<=C r^2 q^13 X_3 X_5^2.                                  (1)
For N and P the negative highest terms are still smaller by O(z/(r^2 q^6))=O(1/q), since r=cq. For F, the four positive lower coefficients yield a lower bound comparable to J=r^2 q^13 X_3 X_5^2 for z<=delta q^7 and sufficiently small delta>0. All these estimates are uniform.

On compact L=z/q^7 intervals in (0,infinity), the following exact leading limits hold in C^1 (also checked by the replay):
A/q^11 -> c L,
F/q^36 -> L^3[c^2(c+3)-L],
P/q^45 -> c^2(c+4)L^4,
Q/q^54 -> c^2 L T_c(L).                                    (2)
In the finite polynomial F all coefficients below degree 4 are positive for sufficiently large q, and degree 4 is negative. Thus F/z^4 strictly decreases for z>0; (2) at L=M proves F<0 for every z>=M q^7. This permanent finite shifted determinant exclusion also applies beyond the controlled tail range.

We use the same strict log-convexity and nonnegative first-pivot cross differences as proved in the wide-wedge paper. In particular all tail norm bounds below are valid without assuming full PSD.

## 2. Initial shifted positivity below a small fixed scale

For 0<=z<=delta q^7 use exactly the two-pivot construction of the wide-wedge manuscript §2, normalizing tail indices j>=3 by sqrt(h_(2j+1)). The tail T is I+O(q^-1). The first pivot row has squared norm o(1) from the same estimates there. The second pivot row at j=3 satisfies
E^2/(A h_7)<=C q^-35 X_5^6/X_3=O(q^-8+delta^5),
and its remaining squared norm is o(1): the j=4 bound O(q^-63 X_6^8/X_3) and the Gaussian j>=5 bounds are unchanged, since X_6<=C q^7. Thus the tail after both pivots is bounded below by I/2 for small enough delta and large q.

The final raw head index 2 has scalar F/A. Its cross w_3=P/(A sqrt(h_7)) obeys
A w_3^2/J<=C q^-28 X_6^6/X_5^2=O(q^-2+delta^4).
The remaining sum A sum_(j>=4) w_j^2/J=o(1) by the same bounds as in §2 of the wide-wedge paper, which use only X_6<=C q^7 and the uniform product estimates for n>=7. For small delta, (1) and the positive lower coefficients of F give F>=eta J for some fixed eta>0. Decreasing delta further makes the exact Schur loss at most eta J/(2A). This proves strict positivity of the infinite shifted operator through z<=delta q^7. The estimate is uniform over c in its prescribed compact interval.

## 3. Critical shifted scale: keep two residual head coordinates

Now take L in [delta,M]. After eliminating raw indices 0 and 1 (pivots 1 and A), retain head indices 2 and 3. Normalize tail indices j>=4 by sqrt(h_(2j+1)). The tail after both pivots is I+o(1): the first pivot row norm is o(1), and the second pivot row estimates for j>=4 are unchanged from §2. No smallness is asserted for the former j=3 correction. Instead the remaining raw two-by-two head is exactly
[[F/A, P/A],[P/A,Q/A]].
Congruence by diag(q^(-25/2),q^(-43/2)) and (2) give the limiting head
M_c(L)=[[L^2(c^2(c+3)-L)/c, L^3 c(c+4)],
        [L^3 c(c+4), c T_c(L)]].

Its cross to the normalized infinite tail has norm o(1), also for its L derivative. For head index 2 this follows from the wide-wedge j>=4 estimates A sum w_j^2/J=o(1) with J comparable q^36 and A comparable q^11 on the compact interval. For index 3 the raw cross is
w_(3,j)=[h_(j+4)-h_4 h_(j+1)-(E/A)(h_(j+2)-h_2 h_(j+1))]/sqrt(h_(2j+1)).
Here E/A<=C q^16. At j=4 the first term squared is bounded by h_8^2/h_9=O(q^41), and the second by C q^32 h_6^2/h_9=O(q^29); dividing by q^43 gives o(1). For j>=5 all numerator indices are >=7; the first squared ratio is O(r q^(-2j^2+12j+24)), at j=5 exponent 34 before the factor r, decreasing thereafter. The second uses O(r q^(-2j^2+4j+4)) times C q^32. After division by q^43 both sums are o(1). The raw differences are bounded by their first terms by log-convexity.

For derivative bounds, log L derivatives of fixed h_n with n<=7 are bounded by (n-1)/delta, and for n>=8 by (n-1)q^(7-n). The same holds for second log derivatives with constants depending on delta. Use the exact finite polynomial limits and positive leading coefficients for A,B,E, and differentiate individual terms in the j>=4 cross estimates (subtracted products are bounded by the first moment term). This yields the same summable majorants for derivatives. Thus the normalized tail and pivot rows are operator-norm C^1, the inverse tail and derivative are bounded, and the Schur correction to the scaled two-by-two head is o(1) in C^1. The actual limiting Schur complement is precisely M_c(L), not a finite-section assumption.

The lower right limiting diagonal c T_c(L) is uniformly positive; its exact counterpart is positive for large q. Eliminate it. The resulting scaled scalar divided by the positive L^2/c converges in C^1 to
R_c(L)=c^2(c+3)-L-c^2(c+4)^2 L^4/T_c(L).
This follows directly from the displayed limiting head. As noted in the theorem, R_c'(L)<=-1. Its unique zero depends continuously on c and lies in a fixed compact subset of (0,M); choose delta smaller than its minimum. Uniform C^1 convergence gives exactly one simple zero of the true scalar, with the correct signs throughout [delta,M], uniformly over c. The first pivots, tail and lower-right head diagonal remain positive, so this is a one-dimensional shifted kernel and transversal crossing. The initial result and F's permanent negative witness exclude any additional component. The threshold is independent of K.

## 4. Unshifted positivity

The unshifted proof in the wide-wedge manuscript §3 applies throughout z<=M q^7 with the bounds (1). For clarity, none of its estimates needs r/q->0 once the finite polynomial comparisons and product bounds hold. The raw pivots h_2,U/h_2 are positive, and the remaining raw index 3 diagonal N/(h_2 U) is comparable r q^12 X_6^3. Tail indices j>=4 have T=I+O(q^-1). The two pivot correction row bounds and the relative remaining row bound use only X_6<=C q^7 and r comparable q, so remain o(1): specifically the first j=4 squared bound is O(q^-2/r^2); the second j=4 is O(q^-48 X_6^8/X_4^2)=O(q^-6); the head3-to-j=4 squared terms divided by its diagonal are O(q^16/X_6^3) and O(q^-56 (V/U)^2 X_6^5), both o(1) as before. The j>=5 Gaussian sums are unchanged. Here V/U<=C q X_5^3/X_4^2<=C q^8, and for z>=q^5 it is <=C q z.

For index zero K<=1+rq and X_3/H<=max(1,q/r)<=C (equivalently <=C' q/r on the compact c interval). Thus K/h_2=O(q^-1), K A^2/(h_2 U)=O(q^-3), and by VA-BU=h_2F the raw cross to head3 is F/U with |F/U|<=C q^12, giving relative squared coupling K(F/U)^2/(N/(h_2 U))=O(q^-5). Its cross to the tail is bounded exactly as in the wide proof by these two small ratios times the pivot correction row norms. The final normalized head on 0,3 is I+o(1), with cross norm o(1); its infinite Schur complement is positive. Hence the unshifted operator does not determine the endpoint.

Combining with the known numerical mixed positive-law/thinning theorem for y<=u gives the claimed full connectedness. At the endpoint the infinite shifted form is PSD; finite support is impossible from superexponential moment growth. The Stieltjes criterion applies to both forms.

## 5. Limiting interpolation

For c->0, 0<ell(c)<C=c^2(c+3), and the correction term in R_c at L=ell(c) is O(c^2 C^4)=o(c^2), since T_c>=1. Therefore ell(c)~3c^2.

For c->infinity let L=t c^(3/2) with t>0 fixed. Put S=T_c(L)/L^4=c+5+(4c+10)/L+O(c/L^2). The identity
c^2(c+4)^2=(c+5)c^2(c+3)+c^2
gives
R_c(L)=-L + [c^2(c+3)(S-(c+5))-c^2]/S.
Consequently R_c(t c^(3/2))/c^(3/2)->4/t-t, uniformly on compact t>0. Strict monotonicity brackets the unique root, proving ell(c)~2 c^(3/2). This predicts a new scale z~2rho^(3/2)q^4 for rho/q^2 growing, but uniformity of that regime is not assumed.

## Evidence and open directions

The checker verifies seven exact weighted limits, 55 coefficient leaders and positivity of T, and the pivot identity VA-BU=h_2F. All passed locally. The proof uses the actual infinite operators; no finite numerical truncation decides positivity. General connectedness and original coefficientwise problem remain open; no count increment. Next target: uniform rho/q^2->infinity regime and further critical scales, ideally a structural general monotone frontier proof. Independent review and external priority pending.

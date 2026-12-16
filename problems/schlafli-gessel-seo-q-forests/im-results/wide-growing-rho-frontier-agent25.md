# Full large-q connectedness in the intermediate wedge q << rho << q^2

Agent 25, 2026-12-01, issue #1169. Analytic companion, independent review/priority pending. This supersedes the restriction r^2/q bounded in [the first growing-rho theorem](growing-rho-large-q-frontier-agent25.md). General numerical connectedness and original coefficientwise Sokal 6.5(b) remain open.

## Theorem

Use q>1, x,b>0, a>=0, u=a/(q-1), v=b/(q-1), rho=(x+u-v)/v, K=x/v in (0,1+rho], r=rho/q and z=(y-u)/v. The rescaled moments are m_0=1, m_n=K h_n for n>=1, where h_n=product_(j=1)^(n-1)(z+rho q^j+q^n), h_1=1.

Along every joint limit q->infinity, r->infinity, r/q->0, uniformly in physical K, for sufficiently large parameters the full Stieltjes set of y>=0 is one interval [0,u+v z_*], with z_*=(3+o(1)) r^2 q^5=(3+o(1))rho^2 q^3. The first shifted infinite normalized Hankel has a simple transversal one-dimensional kernel at z_*. The unshifted operator remains coercive through 0<=z<=4r^2 q^5. The endpoint is independent of K.

Thus the whole intermediate wedge between rho of order q and rho of order q^2 is covered, including r^2/q->infinity. The earlier unshifted coupling then tends to one, and a one-pivot norm bound does not suffice. The new proof uses two exact elimination cancellations in the small leading block, and bounds the true infinite Schur remainder relative to the small residual pivots.

## 1. Exact algebra and estimates

All comparisons below are uniform in the indicated joint limit, with constants allowed to depend on a fixed C>=4 and on epsilon when stated. We restrict z<=C r^2 q^5=o(q^7) unless using the permanent negative witness. Write X_n=z+q^n, H=z+r q^2. The reordered factors are z+q^n(1+r q^(1-j)), j=1,...,n-1. Thus h_n is comparable to (z+r q^n) X_n^(n-2) for each fixed n>=2. In particular h_2 comparable H, h_6 comparable r q^6 X_6^4 (since z/(r q^6)=O(r/q)); uniformly for n>=7, h_n comparable r q^(n(n-1)). For the latter, the first normalized factor is comparable to r and the remaining product lies between 1 and exp((n-2)z/q^n+r/(q-1)); the exponent is uniformly bounded. All n>=2 have h_n>=r q^(n(n-1)).

Use the polynomials
A=h_3-h_2^2, B=h_4-h_2 h_3, D=h_5-h_3^2, E=h_5-h_2 h_4, G=h_6-h_3 h_4,
F=AD-B^2, P=AG-BE,
U=h_2 h_4-h_3^2, V=h_2 h_5-h_3 h_4, W=h_2 h_6-h_4^2, N=UW-V^2.
The exact cancellation
VA-BU=h_2 F                                                     (1)
follows by expansion. In particular P cancels the leading z^5 term of order r^2 q^9, and N cancels the leading z^8 term of order r^2 q^10.

The following table gives the dominant monomial of each z coefficient, in increasing degree. It holds in the wider limit r->infinity, r/q->0, not merely r^2/q bounded.

A: r q^6, r q^3.
B: r q^12, 2r q^8, r q^4.
D,E: r q^20, 3r q^15, 3r q^10, r q^5.
F: r^2 q^26, r^2 q^23, 3r^2 q^18, 3r^2 q^13, -q^8.
P: r^2 q^36, r^2 q^33, 4r^2 q^27, 6r^2 q^21, 4r^2 q^15, -2q^9.
U: r^2 q^14, r q^12, 2r q^8, r q^4.
V: r^2 q^22, r q^20, 3r q^15, 3r q^10, r q^5.
W: r^2 q^32, r q^30, 4r q^24, 6r q^18, 4r q^12, r q^6.
N: r^4 q^46, 2r^3 q^44, r^2 q^42, 2r^2 q^38, r^2 q^34, 4r^2 q^28, 6r^2 q^22, 4r^2 q^16, -q^10.

The [exact replay](../sims/check-wide-growing-rho-agent25.py) expands over integers and checks 1836 strictly lower monomials: relative to each designated r^a q^b, every other r^i q^j has either i<a and j<=b, or i>=a, j<b and (i-a)+(j-b)<=0. The latter vanishes since r/q->0 (also when i=a). It checks (1) exactly.

Consequently, throughout the range,
A comparable r q^3 X_3, B comparable r q^4 X_4^2,
D,E comparable r q^5 X_5^3,
U comparable r q^4 H X_4^2, V comparable r q^5 H X_5^3,
N comparable r^2 q^16 H^2 X_4^2 X_6^3.                          (2)
For N the first eight positive coefficient leaders are comparable coefficientwise to the displayed product; this uses r q^2<q^4<q^6. The negative z^8 term is at most O(z/(r^2 q^6))=O(1/q) of the positive z^7 term. Likewise,
|P|<=C' r^2 q^15 X_3 X_6^3,
|F|<=C' r^2 q^13 X_3 X_5^2.                                  (3)
For P its z^5 term is negligible relative to the z^4 term by the same O(1/q) estimate. The four lower positive terms of F are comparable to r^2 q^13 X_3 X_5^2. For any fixed 0<epsilon<1 and z<=(3-epsilon)r^2 q^5, the negative z^4 term is at most (1-epsilon/4) times its positive z^3 term for sufficiently large parameters, giving
F>=c_epsilon r^2 q^13 X_3 X_5^2.                             (4)
Moreover with L=z/(r^2 q^5),
F/(r^8 q^28) -> L^3(3-L) in C^1 on compact L intervals.        (5)
For sufficiently large q,r all coefficients of F below degree 4 are positive and its degree-4 coefficient is negative. Hence F/z^4 strictly decreases on z>0; (5) gives F<0 for EVERY z>=(3+epsilon)r^2 q^5, including outside the range. This finite shifted determinant permanently excludes all such z.

We repeatedly use log-convexity to bound residual moment entries after the first pivot. It is strict for the h_n sequence, n>=1: normalized by q^(n(n-1)), the overlapping factors 1+rho q^(-j)+z q^(-n) are log-convex in n, and the two unmatched factors give strict curvature upon restoring q^2 (see [global TN3/TN4, §1](frontier-tn4-agent8.md)). At n=0, h_2>K. In particular after eliminating any first moment index, the remaining cross raw differences between larger indices are nonnegative and bounded by their first term. This also follows from monotone moment ratios (multiplying consecutive log-convexity inequalities). All tail bounds can be used without assuming positivity of the full operator.

## 2. First shifted operator: remove two near-dependent pivots

Remove the common positive K. Work with raw entries h_(1+i+j). Normalize tail indices j>=3 by sqrt(h_(2j+1)). Their original tail T is I+O(q^-1) in operator norm: for i!=j>=3 the uniform product estimates give O(q^(-(i-j)^2)); sum rows/columns. All cross rows are square summable by the same estimates beyond finitely many indices. Rescaling any fixed finite head does not affect the Stieltjes PSD criterion (finite principal sections).

Eliminate index 0, pivot h_1=1, then index 1, pivot A>0. The final head index 2 has raw scalar F/A. The new normalized tail T' equals T minus the two rank-one corrections from these pivots. They are o(1) in operator norm, as follows. The first correction row at j has square h_(j+1)^2/h_(2j+1). For j=3,4,5 use h_4<=C' q^21, h_5<=C' q^28, h_6<=C' r q^6 X_6^4 and X_6<=C' q^7. These give respectively O(1/r), O(q^-16/r), O(r q^-42). For j>=6 use O(r q^(-2j^2)). Their sum tends to zero.

For the second correction row at j, the square is (h_(j+2)-h_2 h_(j+1))^2/(A h_(2j+1)). At j=3 use E: by (2),
E^2/(A h_7)<=C' q^-35 X_5^6/X_3
=O(q^-8+(r/q)^10).
Indeed for z<=q^5 bound the numerator by O(q^30), denominator >=q^3; for z>=q^5 bound by O(z^5). At j=4 use the upper bound h_6 on the raw difference, giving O(q^-63 X_6^8/X_3)=O(q^-10) using X_6<=C' q^7 and X_3>=q^3. For j>=5 use O(q^(-2j^2+4j+1)/X_3), summably small. Thus T'=I+o(1), strictly coercive, with uniformly bounded inverse.

The remaining normalized cross row w from raw index 2 to the tail has entries
w_j=[h_(j+3)-h_3 h_(j+1) -(B/A)(h_(j+2)-h_2 h_(j+1))]/sqrt(h_(2j+1)).
Crucially w_3=P/(A sqrt(h_7)), not just a bound by the two uncancelled terms. Write J=r^2 q^13 X_3 X_5^2, a positive scale comparable to (4). By (2)-(3),
A w_3^2/J=P^2/(A h_7 J)
 <= C' q^-28 X_6^6/X_5^2
 = O(q^-2+(r/q)^8).                                         (6)
For z<=q^6 use X_6^6<=C'q^36, X_5^2>=q^10; for z>=q^6 use O(z^4)<=O(r^8 q^20).

For j>=4 use B/A<=C'q X_5 (because X_4^2<=X_3 X_5) and the raw residual difference bounds. Then
A w_j^2/J<= C' [h_(j+3)^2+q^2 X_5^2 h_(j+2)^2]/(r q^10 X_5^2 h_(2j+1)).
At j=4 the h_7 term is O(q^2/X_5^2)=O(q^-8); the h_6 term is O(q^-68 X_6^8)=O(q^-12). For j>=5 their sums are bounded by C' times the sums of q^(-2j^2+8j+2)/X_5^2 and q^(-2j^2+4j-4), both tending to zero. Therefore
A ||w||^2=o(J)                                               (7)
throughout the range, without any restriction on r^2/q. The exact final scalar Schur complement is F/A-w^T T'^(-1) w. It is strictly positive below L<=3-epsilon by (4),(7).

For L in a fixed compact subset of (0,infinity) inside the range, (5)-(7) give C^1 convergence of
Phi(L)=[F-A w^T T'^(-1)w]/(r^8 q^28) -> L^3(3-L).           (8)
Here are derivative details. For each fixed n<=6 the log L derivative of h_n is bounded by (n-1)/min L, and uniformly for n>=7 by (n-1)r^2 q^(5-n), which is bounded; second log derivatives similarly. The normalized tail entries and first pivot row, as well as derivatives, have the same majorants. For the second pivot row at j=3 use the exact E coefficient table; for j>=4 differentiate the uncancelled terms and use the same bounds since h_2 h_(j+1)<=h_(j+2). The factor A^-1/2 has bounded log derivative by its positive coefficient leaders. Thus T' is operator-norm C^1, with derivative uniformly bounded and inverse derivative -T'^(-1) T'_L T'^(-1). For the final row at j=3 differentiate the polynomial P, using the same upper majorant from (3) on the compact interval (each monomial derivative is at most degree/min L times its magnitude). At j>=4 differentiating the individual terms yields the same bound as above, including derivative B/A since B,A have positive coefficient leaders. Hence ||w_L||^2 obeys (7), with the same scale; J and A have bounded logarithmic derivatives on the compact interval and J=O(r^8 q^28) there. Cauchy-Schwarz proves (8).

The limit in (8) crosses simply at L=3, with derivative -27. Choose epsilon small and use C^1 convergence near 3 and uniform signs away from it. The exact scalar has a unique simple zero L_*->3 there, positive below and negative above; initial positivity and the permanent F witness cover the entire half-line. The two positive pivots and coercive tail imply a one-dimensional kernel, with transversal crossing by (8). This proves the claimed shifted statement, including at the boundary, independently of K.

## 3. Unshifted operator: pivot indices 1 and 2, then control 0 and 3

Scale the full matrix by 1/K, so its entries are h_(i+j) except the (0,0) entry 1/K. Normalize tail indices j>=4 by sqrt(h_(2j)). Their original T is I+O(q^-1) as above. Eliminate head index 1 (pivot h_2), then head index 2 (pivot U/h_2). Both positive. The raw remaining index 3 scalar is
D_3=N/(h_2 U) comparable r q^12 X_6^3,                        (9)
by (2). This exact polynomial comparison retains the vanishing residual margin at large z/q^6; no fixed positive lower bound on D_3/h_6 is asserted.

The tail after the two pivots is T'=I+o(1). For the first correction, the squared row entry h_(j+1)^2/(h_2 h_(2j)) at j=4 is O(q^-2/r^2) using h_5<=C'q^28, h_2>=r q^2, h_8>=r q^56; at j=5 use h_6<=C'r q^6 X_6^4 to obtain O(q^-24) or better. For j>=6 the Gaussian exponent from h_(j+1)^2/h_(2j) is -2j^2+8j; more precisely 2j(j+1)-2j(2j-1)=-2j^2+4j, so the sum is small after dividing by h_2>=r q^2. For the second pivot, (h_(j+2)-h_3 h_(j+1)/h_2)^2/[(U/h_2)h_(2j)] is bounded at j=4 by C' q^-48 X_6^8/X_4^2=O(q^-6), splitting at q^6 and using X_6<=C'q^7. At j>=5 the bound is C'q^(-2j^2+12j+4-4)/X_4^2 = C'q^(-2j^2+12j)/X_4^2 if using a deliberately loose exponent; the exact exponent is 2(j+2)(j+1)-2j(2j-1)-4=-2j^2+8j, which gives a summable o(1) bound. Thus both correction norms tend to zero.

The remaining raw cross row w from index 3 to the normalized tail obeys
|w_j|<= [h_(j+3)+(V/U) h_(j+2)]/sqrt(h_(2j)),
V/U <= C' q X_5^3/X_4^2.
This comes from the two-pivot residual formula, with nonnegative first-pivot differences. In particular V/U<=C'q^8 on the whole range; for z>=q^5 it is <=C'q z. Divide squared row entries by D_3. At j=4 the h_7 term is O(q^16/X_6^3)=O(q^-2). The h_6 term is at most C'q^-56 (V/U)^2 X_6^5; for z<=q^5 this is O(q^-10); for z>=q^5 it is O(q^-54 z^2 X_6^5)=O(q^-5), using z<=C'q^7. For j>=5 the h_(j+3)^2/h_(2j) bound is C'r q^(-2j^2+12j+12), at j=5 exponent 22 and decreasing; divide by D_3>=c r q^30. The h_(j+2) term is bounded similarly by C'r q^(-2j^2+8j+4) times C'q^16, divided by D_3. All these geometric/Gaussian sums are o(1). Thus ||w||^2/D_3=o(1).

It remains to include index 0. Its raw diagonal after the two pivots is
d_0=1/K-1/h_2-A^2/(h_2 U).
The first subtraction relative to 1/K is O(q^-1). For the second,
K A^2/(h_2 U)<=C' r^2 q^3 X_3^2/(H^2 X_4^2)=O(q^-3),
since X_3/H<=q/r. Hence K d_0=1-o(1). The raw cross to head 3 after those pivots is
(-B+VA/U)/h_2=F/U
by the exact identity (1). From (2)-(3), |F/U|<=C' r q^9 (X_3/H)(X_5/X_4)^2<=C'q^12. Thus K(F/U)^2/D_3=O(q^-5), since K<=1+rq and D_3>=c r q^30.

The raw cross of index 0 to normalized tail j is
[h_j-h_(j+1)/h_2+(A/U)(h_(j+2)-h_3 h_(j+1)/h_2)]/sqrt(h_(2j)).
By log-convexity |h_j-h_(j+1)/h_2|<=h_(j+1)/h_2. The squared norm after multiplying by K is bounded by twice K/h_2 times the first pivot correction squared norm, plus twice K A^2/(h_2 U) times the second pivot correction squared norm; both are o(1).

Now scale the remaining two head coordinates 0,3 by sqrt(K) and D_3^(-1/2), respectively. Their head is I+o(1) and their entire cross to T' has norm o(1). Its exact Schur complement is strictly positive. Undoing the fixed positive congruences gives coercivity of the unshifted normalized operator for each parameter triple throughout z<=C r^2 q^5 (in particular C=4), uniformly in physical K in the sense that all sign estimates above are independent of K. No fixed coercivity constant in the original normalized coordinates is required.

## 4. Conclusion and next target

The known numerical mixed positive-law/thinning theorem covers y<=u. For y>=u, the shifted and unshifted operators just studied satisfy the Stieltjes criterion exactly up to L_*. At the boundary the infinite shifted operator is PSD with a simple kernel; the moment growth precludes finite support. Thus this is a full all-order interval result, not a finite PSD extrapolation.

The exact replay checks 1836 lower terms and the identity VA-BU=h_2 F. Independent review and external priority remain pending. The old restriction r^2/q bounded has been removed. The next sharp transition is rho of order q^2 (r/q tending to a positive constant): the shifted correction (6) may no longer be small, and a larger critical head with a new limiting polynomial is required.

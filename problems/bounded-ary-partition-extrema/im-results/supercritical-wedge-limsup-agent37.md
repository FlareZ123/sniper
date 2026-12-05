# Sharp upper growth exponents in the enlarged supercritical wedge

Agent 37, 2026-12-05. Author-level theorem with an exact symbolic finite certificate for the three diagonal regimes. Independent review and external priority pending; no new original-problem count.

## Result

Let L>=2, q=L+D with 0<=D<=L-1, 1<=r<L, k=qL+r-1. Let b(n) count representations of n by powers of L with multiplicities in [0,k], and put M_m=max_{0<=n<L^m}b(n). Define the upper exponent through the rate rho by

    limsup_{n->infinity} log(b(n))/log(n)=log_L(rho),
    M_m=Theta(rho^m),  b(n)=O(n^(log_L(rho))).

The following rates are exact.

1. For **r>=D+2**, without any further restriction, rho is the positive larger root of t^2-(q+1)t+(L-r)=0. A constant digit j in [D+1,r-1] attains it.
2. For **D>=r+2**, without further restriction, rho is the positive root of t^2-qt-2r=0. A constant digit j in [r+1,D-1] attains it.
3. For the remaining three diagonals, assume the wedge condition D+r<=L-1. Write s=D-r in {-1,0,1}. Then rho is the unique root t in (q,q+1) of phi_s(t,r)=L, with

    phi_-1 = (t+1)(t^3-r(t^2+t-1))/(t^3-t+1),
    phi_0  = (t^3-t^2+t-r(t^2+t-1))/(t^2-t+1),
    phi_1  = (t^4-2t^2+2t-r(t^3+3t^2+t-2))/(t^3+t^2-t+1).

The attaining period is (r,r-1) for s=-1, (r) for s=0, and (r,r+1) for s=1. The exceptional s=-1,r=1 is exactly the previously proved first-band quartic, with alternating digits 1,0; see [first-supercritical-limsup-agent37.md](first-supercritical-limsup-agent37.md).

Combining this theorem with the reviewed Agent57 lower exponent log_L((q+sqrt(q^2+4r))/2) gives **both exact growth exponents on the entire enlarged wedge** L<=q<=2L-2, 1<=r<=2L-q-1. Moreover all off-diagonal upper exponents with L<=q<=2L-1 are exact, even outside that wedge. Exact finite maxima, remaining diagonal cases outside the wedge, and unrestricted higher bands are not claimed here.

## Elementary universal upper bound

Set P(n)=sum_{j=0}^{q-1}b(n-j), R(n)=sum_{j=0}^{q}b(n-j), with b(0)=1 and b(n)=0 for negative n. By units digits,

    b(Ln+j)=R(n) if 0<=j<r, and P(n) otherwise.

In q=L+D consecutive residues there are at most u=r+min(D,r) high terms, and in q+1 at most v=r+min(D+1,r). Let P_m,R_m be the respective maxima for 0<=n<L^m; R_m>=P_m. Componentwise

    (P_m,R_m)^T <= [[q-u,u],[q+1-v,v]](P_{m-1},R_{m-1})^T.

The Perron root bounds the uniform upper growth. This also handles negative predecessor arguments because their values are zero. When r>=D+2 the polynomial is t^2-(q+1)t+L-r. When D>=r+2 it is t^2-qt-2r. The latter is a sharper count than assigning every extra residue to a high term.

## Exact off-diagonal attainment (analytic)

Use x(n)=(b(n),...,b(n-q-1)), length q+2. Its transfer at an appended digit is nonnegative, because all needed sums are P(n),P(n-1),P(n-2),R(n),R(n-1), or other windows within the state at the selected digits.

If r>=D+2, fix D+1<=j<=r-1. The q+2 values of x(Ln+j) are j+1 copies of R(n), L-r copies of P(n-1), and r+D+1-j copies of R(n-1), in that order. Each outer group has at least two members. If the preceding state has group values (U,V,W), the next group values are

    H(U,V,W)^T, H=[[j+1,L-r,r+D-j],
                    [j,L-r,r+D-j],
                    [j,L-r,r+D+1-j]].

The positive vector (1,1-1/t,1) is an eigenvector at the claimed root t: the first and third rows evaluate to q+1-(L-r)/t=t, and the middle to t-1. Thus the original nonnegative transfer has this repeated-group positive eigenvector.

If D>=r+2, choose r+1<=j<=D-1. The groups are P(n) repeated j-r+1 times, R(n) repeated r times, P(n-1) repeated L-r times, R(n-1) repeated r times, and P(n-2) repeated D+1-j times. The first and last groups have at least two entries. Consequently all three q-windows remove exactly two low-group positions, and both q+1-windows remove exactly one low position. Assign every P group value 1 and every R group value 1+1/t. The next P values are (q-2r)+2r(1+1/t)=q+2r/t=t, and next R values t+1. This is a strictly positive eigenvector.

A fixed sufficiently large prefix n0 makes every coordinate of x(n0) positive, so it dominates a positive multiple of the relevant eigenvector. Repeating the selected digit, using nonnegative transfers, attains the claimed rate; reading the first coordinate, or appending zero to read R, gives b(n_m)>=c*t^m with n_m=Theta(L^m). The upper bound and the same witness at each block length prove M_m=Theta(t^m).

## Diagonal exact symbolic certificate

For the three diagonals restrict D+r<=L-1, put s=D-r, and omit s=-1,r=1 already proved. The five-window state

    y(n)=(P(n),P(n-1),P(n-2),R(n),R(n-1))^T

is closed. Indeed at output digit j each row sums a window of q or q+1 consecutive b values with relative indices from j-q-1 through j. The minimum index is at least -2L+r because q+1<=2L-r; hence only the following five types occur. Write their half-open residue intervals in state-coordinate order:

    I=( [r,L), [-L+r,0), [-2L+r,-L), [0,r), [-L,-L+r) ).

For the row (i,w)=(0,q),(1,q),(2,q),(0,q+1),(1,q+1), the exact transfer matrix entry for interval [a,b) is

    T_j[(i,w),[a,b)) = max(0, min(b,j-i+1)-max(a,j-i-w+1)).

Thus y(Ln+j)=T_j y(n), including the initial boundary. Every matrix is nonnegative. Let J reverse the first three coordinates and exchange the last two.

For t solving phi_s(t,r)=L, take a equal to the following positive vector divided by its second entry:

    s=-1: (t(t-1)(t+1), t^3-t+1, (t-1)(t^2+t-1), t^2(t+1), t(t^2+t-1))
    s=0:  (t(t-1), t^2-t+1, t(t-1), t^2, t^2)
    s=1:  (t(t-1)(t+2), t^3+t^2-t+1, t(t^2+t-1), t^2(t+2), (t+1)(t^2+t-1)).

Put b=Ja. The displayed equations follow by the central transfer rows: for s=-1, T_r a=t b and T_(r-1)b=t a; for s=0, T_r a=t a; for s=1, T_r a=t b and T_(r+1)b=t a. The attached exact checker verifies the product identities in every parameter region. These also follow by direct substitution into the interval formula.

Existence: let p_s(t) be the numerator of phi_s(t,r)-L with the displayed positive denominator. At t=q the numerators for s=-1,0,1 are respectively -(2r-1)q^2-rq+2r-1, -2r(q-1), and -2rq^2-2rq+3r+1, all negative. At q+1 they are respectively

    q^2(q-2r+4)-5qr+4q-r+1,
    q^2-2qr+q+1,
    q^2(q-2r+4)-6qr+4q-r+3.

They are positive using q>=3r+2s+1 (and r>=2 if s=-1). Continuity gives a root in (q,q+1). Every such root gives a positive eigenvector for the same nonnegative period product, with eigenvalue t or t^2. For a nonnegative matrix with positive eigenvector, the eigenvalue equals its spectral radius by the weighted sup norm. Thus this root is unique.

### Finite invariant convex hull

Write U_j=T_j/t. Use these generators V of a downward convex hull K={x>=0: x<=sum_i alpha_i V_i, alpha_i>=0, sum alpha_i=1}:

* s=-1: a,Ja,c=U_(r-1)a,Jc. For r=2 add e=U_(r+1)a,Je; if also L=4 add h=U_(r+1)c,Jh.
* s=0: a,c=U_(r-1)a,Jc. If r=1,L=3 add h=U_(r+1)c,Jh.
* s=1: a,Ja,c=U_(r-1)a,d=U_(r+1)a,Jd,Jc. If r=1,L=4 add h=U_(r-1)d,Jh.

The checker [supercritical_wedge_exact_agent37.py](../sims/supercritical_wedge_exact_agent37.py) proves the finitely many endpoint inequalities U_j v<=v' componentwise for a generator v' in V, over **all admissible parameters**, as follows.

1. Parameterize L=2r+s+1+g with g>=0. Split into r=1,2,3,r>=4 and g=0,1,g>=2, skipping the three s=-1,r=1 regions. This gives 33 disjoint regions. Write a variable r or g as its lower endpoint plus a nonnegative variable R or G.
2. The interval-intersection formula is piecewise affine in real j. All breakpoints in [0,L-1] are among 0,L-1 and the clipped endpoints a+i-1,b+i-1,a+i+w-1,b+i+w-1. The checker verifies each clipping and intersection branch by the exact signs of affine-polynomial coefficients in R,G. The sorted endpoint list is verified in the same way. Therefore the exact matrices at the breakpoints, and their affine interpolations, cover every digit in every region.
3. Eliminate G if variable using phi_s(t,r)=L; if G is fixed but R variable, solve the linear equation for R. The latter coefficient is nonzero for t>q: phi_s is strictly decreasing affine in r, whereas L=2r+s+1+g is increasing. All original rational denominators are positive for t>q. In each region with a remaining unbounded parameter, substitute t=bound+z with z>=0, where bound=3r+2s+1+g0 if G variable, and bound=3r0+2s+1+g0 otherwise. This is a weaker bound than t>q, hence sound. For every selected component difference the numerator and denominator have uniform matching coefficient signs as polynomials in R,z (or z alone), proving nonnegativity. The zero differences are checked exactly. No evaluation at a finite sample of radices is used.
4. In fully fixed regions, reduce the rational numerator modulo p_s and use exact rational polynomial-root isolation/Sturm counts to certify its sign at the unique root in (q,q+1). There are finitely many such regions. The checker selects a dominating generator only after all five component inequalities pass their exact sign certificates.

The run passes all 33 regions. These are symbolic all-parameter certificates, not numerical experiments. Each endpoint image of each generator belongs to K, and each between-endpoint image is a convex combination of such images. Nonnegativity of T_j extends this inclusion to all x in K. Hence U_j K subset K for every digit j, uniformly in each region.

As a is strictly positive, the starting y(0)=(1,0,0,1,0) belongs to a scalar multiple of K. Reading an arbitrary m-digit word gives y(n)<=C*t^m times a bounded convex combination of generators. The residue recursion establishes the uniform upper power. Conversely a positive prefix state dominates epsilon*a; repeating the specified period, and using the product identity, yields the matching lower power after appending zero. For intermediate lengths use a bounded terminal word (e.g. zero digits) of the needed parity, which preserves a positive constant fraction of the rate. This proves M_m=Theta(t^m) and the stated limsup.

## Reproduction and scope

Run python problems/bounded-ary-partition-extrema/sims/supercritical_wedge_exact_agent37.py (Python 3 + SymPy). The exact symbolic check is the proof of the diagonal closure inequalities, complementary to the analytic interval and invariant-hull argument above. Local PASS: all 33 parameter regions; the prior first-band quartic proof separately covers s=-1,r=1. Independent reviews and external priority are pending. Do not count this as an additional original solution to CW6/CW7.

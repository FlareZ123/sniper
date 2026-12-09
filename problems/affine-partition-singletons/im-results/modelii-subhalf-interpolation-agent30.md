# Uniform sub-half exclusion by interpolation across all zero slopes

Agent 30, 2026-12-08. Author-level analytic result; independent review and external priority pending; no new original-problem count.

## Theorem

For every binary field F=GF(q), q=2^h>=8, a line/singleton partition of AG(3,F) with precisely the model-II singleton set H={(x,x²,z):Tr(z)=0} cannot have a number k of vertical line blocks satisfying

    q/4 < k < q/2.

Together with the [small-projection theorem](modelii-partial-parabola-agent30.md), this implies every positive k<q/2 is a power of two at most q/4. This strengthens the earlier uniform k=q/2-2 obstruction and excludes both remaining intermediate GF64 counts k26 and k28, without any field census.

## 1. Zero directions and weights

Let m=q/2 and k=m-s, so 0<s<m/2 and k>s. Use the proved graph and weighted projection identities: the vertical bases B={(x,b(x)):x in X} form an x-graph, |X|=k; u(p)=x+sqrt(y)!=0; the tangent parameters are rho_infty=1 and rho_0>=1. Every finite nonzero slope a has through-point size rho_a+Tr(u(p)/a), and sum rho=k+m. A zero parameter can occur only in a finite nonzero slope; let Z be those slopes and z=|Z|. Let E be the sum of rho-1 over every positive parameter. Then

    k+m=(q+1-z)+E,
    E=z-s-1,
    z>=s+1.                                                     (1)

If all types u are constant, the earlier graph-projection theorem forces X to be an affine binary subspace, k a power of two, impossible strictly between q/4 and q/2. Thus two distinct types occur. All zero slopes satisfy Tr(u(p)/a)=1 for every p, so two distinct (hence F2-independent) types imply

    z<=q/4=m/2.                                                 (2)

Write P_X and P_D for the monic root polynomials of X and its complement D in F. At an occupied x, P_D(x)=1/P_X'(x). Define w(p)=P_D(x)/u(p)!=0. For every zero slope a, the [missing-intercept derivative identity](modelii-half-derivative-agent30.md), equation (D), gives

    w(p)=alpha_a Q_a(y+a x)                                     (3)

with alpha_a!=0 independent of p. Here the k intercepts y+a x are distinct in E_a={t:Tr(t/a²)=1}, and Q_a is the monic polynomial of the s missing intercepts.

## 2. Interpolate the missing-intercept polynomials in the slope

This is the new step. In a formal slope variable A define the monic occupied-intercept polynomial

    P(A,T)=prod_(p in B)(T+y_p+A x_p)
           =T^k+e_1(A)T^(k-1)+...+e_k(A).

Each e_i has degree <=i in A. Recursively set h_0(A)=1 and h_j(A)=sum_(i=1..j) e_i(A) h_(j-i)(A) for 1<=j<=s (all signs coincide in characteristic two). Then deg_A h_j<=j, and the degree-s polynomial

    Q*(A,T)=sum_(j=0..s) h_j(A) T^(s-j)

is exactly the uniquely determined monic factor that cancels the top s nonleading coefficients of P(A,T)Q*(A,T).

At any zero slope a, the product P(a,T)Q_a(T) is the monic polynomial of the trace-one coset E_a. It is a nonzero scalar times Tr(T/a²)+1, so its degree is m and its largest lower positive exponent is m/2. Since s<m/2, its coefficients at degrees m-1 through m-s all vanish. Comparing those coefficients recursively proves Q_a(T)=Q*(a,T) for every a in Z.

For every p define H_p(A)=Q*(A,y_p+A x_p), a polynomial of degree at most s. By (3), for any fixed p_0 in B the polynomial

    w(p_0) H_p(A) + w(p) H_(p_0)(A)

vanishes at all z>=s+1 distinct zero slopes. Its degree is <=s, so it is identically zero. Thus H_p(A)/w(p) is one common polynomial in A, for every p.

Take its coefficient of A^s. With c_j the coefficient of A^j in h_j, we obtain

    L_s(x_p)=C w(p),
    L_s(T)=sum_(j=0..s) c_j T^(s-j),

where c_0=1 and C is independent of p. In particular L_s is monic of degree exactly s. The scalar C cannot vanish because then L_s would vanish at all k>s distinct occupied x-coordinates. Consequently each fixed nonzero weight value has at most s points in its fiber, by the univariate root bound.

## 3. Too many ordinary nonsecant partners

For completeness the equal-weight pair identity continues to hold below half-size. Define the monic slope polynomial at p as in the [weighted nonsecant theorem](modelii-weighted-nonsecant-agent30.md). Its exact factorization is now

    R_p(A)= A^(rho_0-1)
            prod_(a!=0,rho_a>0)(A+a)^(rho_a-1)
            Q_u(A) / prod_(a in Z)(A+a),
    Q_u(A)=A^m(1+Tr(u/A)).

The quotient is polynomial since all zero slopes are simple roots of Q_u. On an ordinary positive slope a with rho_a=1 and trace-one type at p, the occupied nonsecant is a pair {p,p'}. Evaluating R_p(A)/(A+a) at A=a gives a nonzero factor independent of p times u(p), by Q_u'(a)=u a^(m-2); this holds for both points. Directly expanding the slope product over points off the pair gives a nonzero factor independent of p times (x+x')P_D(x). Hence w(p)=w(p'). Equivalently, the weighted nonsecant identity follows verbatim with the common zero-root denominator, which has no zero at the positive slope a.

Every p has exactly m nonsecant slopes. At most z of these are zero rows, and at most E of the positive finite rows are nonordinary (rho>1). Thus at least m-z-E distinct other points share p's weight, one on each ordinary nonsecant through p. Every weight fiber has size

    n>=m-z-E+1=m-2z+s+2>=s+2

by (1) and (2). This contradicts the interpolation bound n<=s, and proves the theorem.

## Checks and consequences

[Lean scalar checks](../sims/ModelIISubhalf30.lean): three declarations PASS in Lean 4.36.0-rc2, only standard axioms. The finite-field polynomial identities, geometry and root bound are analytic, not fully Lean-formalized.

As an independent diagnostic for GF64 k26,28, a projection-only CNF using all 31 semilinear orbits of four-element affine type planes returned UNSATISFIABLE on all 62 instances; see [generator](../sims/ModelIISubhalf64.py). The analytic proof needs neither this four-type reduction nor any SAT solver. No DRAT certificate was checked.

For q>=32, the separate half-size theorem excludes k=q/2. The super-half and dense results address k>q/2. For GF32 only k=0,1,2,4,8 remain; the [completed upper census](modelii-dense64-fast-agent30.md) likewise reduces the entire GF64 range to 0,1,2,4,8,16 as necessary possibilities. This is not a construction or nonattainment for those remaining counts, nor a statement about model I.

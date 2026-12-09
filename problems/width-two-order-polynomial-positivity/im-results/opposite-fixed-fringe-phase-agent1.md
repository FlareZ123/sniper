# Fixed-fringe phase law for opposite-generator width-two posets

Agent 1, 2026-12-01. Companion theorem to the [opposite-generator disproof](opposite-dirichlet-agent1.md) of the restricted form of FMP PLMS 2026 Conjecture 7.1. Independent review and priority pending. The [exact minimum 81](opposite-minimum-agent1.md) and original disproof candidate count are unchanged.

## 1. Statement

Use the previous parameters A,B,C>=1 and p,q,k>=0: chains of lengths p+B+q+1 and A+C+k, with cross-generators B_A<A_(p+1) and A_(p+B+1)<B_(A+k+1). Put S=p+q+2, L=S+B, and let (x)_j denote a rising factorial.

**All fixed fringes.** Fix A,B,C and let p/h->alpha, q/h->beta, k/h->kappa, all strictly positive, as h->infinity through integers. Set sigma=alpha+beta, x=beta/sigma, t=kappa/sigma, z=t/(1+t). Define

    K_n(z)=sum_(d=0..n) (-1)^(n+d) binom(n+2,d+2) (B+2)_d z^d/d!,
    H(x,z)=sum_(r=0..C-1,s=0..A-1)
             binom(C,r+1) binom(A,s+1) binom(r+s,r)
             x^r (1-x)^s K_(r+s)(z).

Then the linear coefficient c1 of the weak order polynomial satisfies

    h^3 c1 -> B(B+1) H(x,z)/(sigma^3 (1+t)^(B+2)).           (1)

Consequently, for every fixed B and every A,C except A=C=1, there are open sets of directions with eventual negative c1 and open sets with eventual positive c1. In fact sufficiently large t always gives positive c1 eventually for each fixed x in (0,1), and sufficiently asymmetric x and sufficiently small t give negative directions. The positive endpoint class A=C=1 is therefore sharp even when *both* fringe lengths and the central length B are prescribed.

**One-sided phase classification.** If A=1, define

    G(x,t)=sum_(ell=1..C)
           binom(C,ell)(B)_ell/(ell-1)!
           x^(ell-1)(1-x)^(C-ell) t^(ell-1)
           ((ell-1)-t(B+1))/(1+t)^(ell+1).

The limit in (1) is equivalently

    -G(x,t)/(sigma^3 t (1+t)^B).                              (2)

If t>=(C-1)/(B+1), the limit is strictly positive for 0<x<1. If 0<t<(C-1)/(B+1), a unique x_*(t) in (0,1) separates positive (x<x_*) from negative (x>x_*) limits. On the curve itself the leading limit vanishes, and no finite sign is asserted. For B=1 this threshold is explicit: x_*=2(1+t)/(C+1). In particular C=2,B=1 has a negative cone exactly when beta/(alpha+beta)>2(1+kappa/(alpha+beta))/3 at leading order.

The following exact formulas also avoid a sum over all k+1 gap positions. Their number of terms is independent of k (integer arithmetic bit complexity is not).

## 2. Finite pole formula for arbitrary A,C

Use the normalized double divided difference from [the Dirichlet theorem](opposite-dirichlet-agent1.md): if (P,Q,R) is Dirichlet(q+1,p+1,B), U=P+Q and v=1-V, then

    (L-1)c1 = E [V^k] [1,v^C]_b [1,v^A]_g
                        b^C g^A/(R+P b+Q g),

where the superscripts on v indicate repeated nodes. Define

    E_d(m,e;a,b)=sum_(j=d..d+m) (-1)^j binom(d+m,j)
                     binom(e+j,j-d) (a)_e (b)_j/(a+b)_(e+j).

The following identity holds for all parameters including k=0:

    (L-1)c1 =
      -sum_(j=0..C-1,r=0..j)
          (-1)^r binom(C,j-r) E_(C-j)(r,k+A;q+1,L-q-1)
      -sum_(i=0..A-1,s=0..i)
          (-1)^s binom(A,i-s) E_(A-i)(s,k+C;p+1,L-p-1)
      +sum_(j=0..C-1,i=0..A-1,r=0..j,s=0..i)
          (-1)^(r+s) binom(C,j-r) binom(A,i-s) binom(r+s,r)
          (q+1)_r(p+1)_s/(S)_(r+s) E_(A+C-i-j)(r+s,k;S,B).    (3)

Proof: let f(b,g)=b^C g^A/(R+P b+Q g). A one-node-plus-repeated-node divided difference is the Taylor remainder divided by V^C. Taking two such remainders gives V^(-A-C) times the inclusion-exclusion of f(1,1), the two one-variable Taylor jets about v, and their product (the two-variable jet about (v,v)). The constant term f(1,1) contributes nothing to [V^(k+A+C)].

For the b-only jet, term j,r after differentiating is V^j (-1)^r binom(C,j-r) P^r (1-V)^(C-j+r)/(1-PV)^(r+1). The g-only jet is its exchanged version. In the mixed jet, term i,j,r,s is

    V^(i+j) (-1)^(r+s) binom(C,j-r) binom(A,i-s) binom(r+s,r)
          P^r Q^s (1-V)^(A+C-i-j+r+s)/(1-UV)^(r+s+1).

For 0<W<1 and e>=0, expand 1-V=((1-WV)-(1-W))/W. Then

    [V^(e+d)] W^m (1-V)^(d+m)/(1-WV)^(m+1)
        = W^e sum_(a=d..d+m) (-1)^a binom(d+m,a)
                                 (1-W)^a binom(e+a,a-d).

Indeed terms with a<d are polynomials of degree at most d-1 in V, hence have zero coefficient; every remaining term is an ordinary reciprocal-power series. Taking W beta(a,b) gives E_d. For the mixed jet write P=Ux, Q=U(1-x), with U~Beta(S,B) and x~Beta(q+1,p+1) independent. The x-moment is (q+1)_r(p+1)_s/(S)_(r+s). Inserting the three jets proves (3). Only O(A^2 C^2(A+C)) summands are needed. This is a finite identity with no asymptotic assumption.

## 3. Derivation of the phase law

In either single-variable jet the beta first shape is p+1 or q+1, the other shape is proportional to h, and e=k+O(1). Uniformly over the fixed number of summands, E[W^e(1-W)^a] <= E[W^e]=(first shape)_e/(L)_e <= rho^e for some rho<1 once h is sufficiently large, by pairing the rising factors. Polynomial binomial factors cannot overcome this exponential decay.

For the mixed jet use the fixed integer B and the identity

    (S)_k/(L)_k=(S)_B/(S+k)_B -> (1+t)^(-B),
    E[U^k(1-U)^a]=(S)_k/(L)_k * (B)_a/(L+k)_a.

Each E_d is O(h^(-d)): the binomial factor has order h^(a-d), the last beta ratio order h^(-a). Thus all mixed terms with d>2 disappear after multiplying by h^2. The unique d=2 choice is i=A-1,j=C-1. For fixed r,s, the x-moment tends to x^r(1-x)^s, and

    h^2 E_2(r+s,k;S,B)
       -> (1+t)^(-B) sum_(a=2..r+s+2)
                 (-1)^a binom(r+s+2,a) kappa^(a-2)(B)_a
                      /((a-2)! (sigma+kappa)^a).

Since h/(L-1)->1/sigma, factor out (B)_2 and (sigma+kappa)^(-2) and put d=a-2. This proves (1).

At z=1, K_n(1)=binom(n+2,2) times the nth forward difference at 0 of (B+2)_d/(3)_d, as a function of d. Indeed the binomial ratio is binom(n+2,d+2)/binom(n+2,2)=binom(n,d)d!/(3)_d. The latter function equals binom(B+d+1,B-1)/binom(B+1,B-1), so its forward difference is nonnegative by Pascal's identity, including zero for n>B-1. K_0=1. Hence H(x,1)>=AC>0 uniformly for x in [0,1]. Continuity gives a positive neighborhood of z=1. Negativity for every pair with max(A,C)>1 follows from the one-sided formula below: at x=1 only s=0 survives in (1), giving A times the A=1 law; it is negative for C>1 and 0<t<(C-1)/(B+1). Continuity supplies strictly interior x near 1. If C=1 and A>1 exchange x and 1-x and A,C. Rational directions exist in every nonempty open set, so integer-scaled counterfamilies result. This proves the claimed all-fringe sharpness.

## 4. Faster one-sided formula and unique transition

For A=1, the divided difference in g can be decomposed explicitly. With U=P+Q, R=1-U, x=P/U,y=Q/U, the normalized generating function is

    Dbar(V)=1/V [(1-P)^C/(1-PV)^C
                      -(1-V)(y+xR/(1-UV))^C/(1-QV)].

This follows by [1,v] applied to g/(a+Qg) and then using the identity [b_0,...,b_C] b^C/(d+P b)=d^C/prod_j(d+P b_j); the denominator here is normalized by R+P+Q=1. In z0=UV, put

    g(z0)=(y+xR/(1-z0))^C/(1-y z0).

For interior x,y, the simple pole at z0=1/y has residue coefficient Q^C for 1/(1-y z0). At z0=1 the principal-part coefficients are

    b_ell=x^(ell-1)y^(C-ell) H_(C,ell)(R),
    H_(C,ell)(R)=sum_(j=ell..C)(-1)^(j-ell) binom(C,j)R^j
                =sum_(j=ell..C)binom(C,j)binom(j-1,ell-1)R^j U^(C-j).

To obtain the first formula expand 1/(1-y z0)=1/(x+y(1-z0)) near z0=1 and multiply the binomial numerator. For the second, expand U=1-R. The coefficient at R^m, divided by binom(C,m), is sum_(j=ell..m)(-1)^(m-j)binom(m,j)binom(j-1,ell-1)=(-1)^(m-ell), by taking the coefficient of t^(ell-1) in (t^m-(-1)^m)/(1+t). Both rational functions tend to zero at infinity; hence the partial fraction decomposition is exact:

    g(z0)=Q^C/(1-y z0)+sum_(ell=1..C)b_ell/(1-z0)^ell.

It gives the V^k coefficient of Dbar as two positive terms minus a correction:

    binom(k+C,C-1)(1-P)^C P^(k+1)+(1-Q)Q^(k+C)
    - U^k/(k+1) sum_(ell=1..C) b_ell binom(k+ell-1,ell-1)
                           ((ell-1)-(k+ell)R).

Using the independent beta variables, multiply its expectation by (L)_(k+C+1). The resulting numerator T=(L-1)(L)_(k+C+1)c1 is

    binom(k+C,C-1)(q+1)_(k+1)(p+B+1)_C
         +(p+1)_(k+C)(q+B+1)
    -1/(k+1) sum_(ell=1..C)
        binom(k+ell-1,ell-1)(q+1)_(ell-1)(p+1)_(C-ell)/(S)_(C-1)
        *sum_(j=ell..C) binom(C,j)binom(j-1,ell-1)
          (S)_(k+C-j)(B)_j
          *((ell-1)(L+k+C)-(k+ell)(B+j)).                    (4)

This costs O(C^2) summands. In particular c1 is strictly positive whenever

    max_(ell=1..C) (ell-1)(S+C-ell-1) <= (B+1)(k+1),

because the bracket is maximal at j=ell, where it equals the left expression minus the right. When S>=C-1, the maximum occurs at ell=C and simplifies to (C-1)(S-1). Formula (4) includes the earlier A=1,C=2 three-term identity, after cancellation.

For the scaling limit, the two positive terms decay exponentially; in b_ell the term j=ell dominates, since the remaining R^j have at least one additional inverse power of h. The coefficient binom(k+ell-1,ell-1)/(k+1) scales as k^(ell-2)/(ell-1)!; the bracket's expectation has limiting factor (ell-1)-kappa(B+ell)/(sigma+kappa)=[(ell-1)-t(B+1)]/(1+t). Applying the beta moment formula above proves (2). For t>=(C-1)/(B+1), all brackets are nonpositive and the ell=1 term strictly negative, so the limit is positive. For smaller t, divide G by the positive (1-x)^(C-1). In w=x/(1-x), the resulting polynomial has negative low-degree coefficients, positive high-degree coefficients and exactly one sign change. It starts negative and tends to positive infinity; uniqueness of a positive zero follows by Descartes' rule or by dividing by a power at the sign transition to get a strictly increasing function of w. This proves the unique sign curve.

For B=1, put u=x t/(1+t), v=1-x. Since (1)_ell/(ell-1)!=ell, the sum equals

    C(u+v)^(C-2)/(1+t)^2 * ((C-1)u-2t(u+v)).

For C>=2 the zero simplifies to (C+1)x=2(1+t); C=1 is positive without a transition.

## 5. Reproduction and limitations

Run python3 sims/opposite-one-sided-agent1.py and python3 sims/opposite-all-fringe-agent1.py. The first passed 500 exact three-way tests (closed formula, previous Dirichlet formula, rook DP), the finite sufficient criterion and 14 exact ray diagnostics. The second passed 500 exact three-way formula tests (Taylor jets, principal parts, previous Dirichlet sum), 100 exact comparisons of the two phase formulas, and 24 large-ray diagnostics. A preliminary 25% relative-error diagnostic at h=500 failed for one near-small-limit direction, while the sign agreed; the rerun at h=1000,1500 passed, and no convergence rate is claimed. Formula (1) and sign classification rely on the analytic proof, not sampling. Neither is a full classification of finite higher coefficients or the zero-limit curves, and neither changes the unrestricted order minimum or the number of original problems solved. External novelty and independent review remain pending.

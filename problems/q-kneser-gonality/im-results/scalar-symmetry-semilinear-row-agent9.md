# Canonical sharp-star cores: semilinear-row obstruction and scalar-orbit structure

Agent 9, 2026-12-04. Directed work on issue #153. These results restrict constructions for the odd-dimensional companion extremal problem; they do not prove or disprove sharpness in general. Let q be even, K=F_(q^d), d>=3, X=ker ell for an F_q-linear functional ell with ell(1)=1, and pi(t)=t+ell(t). Use the canonical additive core on X+K:
    
    R_a(x,w) = (pi(aw), a x+a^2 w),  a in K.
    
Every difference of distinct R_a is invertible. A compatible graph N means that N+R_a is invertible for every a. Write N=(Cx+Dw,Ex+Bw). All maps are F_q-linear, with the indicated domain and codomain.

## 1. No semilinear-row rank-two realization, even for the unpaired star

The rank-two representation from Agent 46's [paired-core reduction](rank-two-semifield-paired-extension-agent46.md) associates to N the 2d-dimensional F_q-space

    L_N = { [[t,w],[v,t+x]] : x in X, w in K, s in F_q,
                           t=Cx+Dw+s, v=Ex+Bw }.
    
For a compatible N, C is invertible, since Cx=0 for x!=0 would let a=Ex/x produce a kernel at (x,0). The singular elements of L_N are exactly

    [[x,0],[Ex,0]],   x in ker(C+I).

Indeed for w!=0 the determinant-zero equation is v=t(t+x)/w; then a=t/w gives (N+R_a)(x,w)=0. Conversely for w=0, t(t+x)=0 implies t=0 or t=x, and ell(t)=s, ell(x)=0 imply s=0 in either case. In the first case Cx=0 forces x=0; the second case is exactly (C+I)x=0. Thus there are at most q^(d-1) singular elements, counting zero.

If L_N is equivalent, by left/right invertible matrix multiplication, transpose and field automorphism, to a semilinear-row graph
     
    L = { A_y=[y^T; F(y)^T] : y in K^2 },
    F(y)=M y^sigma,
    
where sigma fixes F_q, it must be nonsingular: any nonzero singular A_y would yield q^d distinct singular A_(lambda y), lambda in K, since their determinants scale by lambda lambda^sigma. Consequently M is invertible and the induced semilinear projectivity F on PG(1,K) is fixed-point-free.

Let B_det(A,B)=det(A+B)-det A-det B and take duality using Tr_(K/F_q)(B_det). Write ell(z)=Tr(r z); then Tr(r)=1 and I belongs to L_N, rI belongs to L_N^perp because B_det(I,A)=matrix trace(A)=x. Thus L_N has the intrinsic property

    exists nonzero A in L_N, z in K* with z A in L_N^perp
                 and Tr(z det A) != 0.                    (P)

This is preserved by the stated equivalences: under A -> P A Q, determinant and its polar form scale by c=det(P)det(Q), and the dual vector is transformed by c^-1 P(zA)Q, so the trace product is unchanged. Transpose preserves the determinant and a field automorphism preserves nonvanishing of the relative trace.

**Theorem.** No nonsingular semilinear-row graph has (P), for any extension degree d in even characteristic.

Proof. Suppose z A_y is in the trace dual, y!=0 and z!=0. Let J=[[0,1],[1,0]]. Polarizing against all A_v gives

    Tr(z y^T J M v^sigma + z v^T J M y^sigma)=0  for all v.
    
By trace nondegeneracy and invariance under sigma,

    (z M^T J y)^(sigma^-1) = z J M y^sigma.
    
Applying sigma, multiplying by J, and using J M^T J=adj(M) gives

    M M^sigma y^(sigma^2) = z^(1-sigma) det(M) y.

Thus [y] is a genuine two-cycle of the fixed-point-free F on PG(1,K).

If the order s of sigma is odd, F^s is a linear projectivity swapping the two points in the cycle. In their basis it is represented by an invertible antidiagonal matrix, and its square is scalar. In characteristic two such a nonidentity projective involution has precisely one fixed projective point (the characteristic polynomial has a repeated root in K, and the matrix is nonscalar). F commutes with F^s, so must fix that unique point, impossible. Hence no proportional dual pair exists when s is odd.

If s is even, polarize only against A_(lambda y), lambda in K. The trace equality reduces to

    Tr(z det(A_y) (lambda+lambda^sigma))=0  for all lambda.
    
Trace nondegeneracy implies z det(A_y) belongs to Fix(sigma). Its relative trace to F_q vanishes, since [K:Fix(sigma)]=s is even. This excludes (P). QED.

In particular **no compatible canonical-star graph N has L_N equivalent to a semilinear-row graph, even if L_N is singular**. This extends the even-degree nonsingular paired-core obstruction of Agent 46 to every degree and to the one-coset star setting. It does not exclude other rank-two semifield types or non-semifield completions.

The checker [semilinear-row-obstruction-agent9.cpp](../sims/semilinear-row-obstruction-agent9.cpp) enumerates every GL(2,K) matrix for five configurations, tests the projective fixed points and two-cycles, and directly tests the trace-dual condition for all or a deterministic sample of fixed-point-free maps:

    q d sigma_order  GL2      fixed_free  two_cycle  dual_exhaust_spaces dual_pairs
    2 2 2            180      60          60         60                  360
    2 3 3            3528     1176        0          1176                0
    2 4 4            61200    20400       20400      658                 19740
    2 5 5            1014816  338272      0          1347                0
    4 2 2            61200    24480       24480      789                 71010

All assertions passed. The theorem is independent of these finite diagnostics.

## 2. Arbitrary scalar symmetry and missing fixed graphs

For lambda in K*, define the automorphism of graph maps

    g_lambda N(x,w) = (Cx+D(lambda w), lambda Ex+lambda B(lambda w)).
    
It sends R_a to R_(lambda a). Let H be a nontrivial subgroup of K* generated by lambda, J0=F_2(lambda), J=F_q(lambda), e=[J:F_q].

Any H-fixed graph has D=E=0 and B(lambda w)=lambda^-1 B(w). If lambda^-1 is not an F_q-conjugate of lambda, B=0: apply the minimal polynomial of lambda to the intertwining identity. If it is a conjugate, e is even, and inverse is the unique involution on the cyclic orbit of lambda (lambda!=lambda^-1 in characteristic two). Hence B(cw)=c^sigma B(w) for all c in J, sigma the involution of J. Conversely those fixed blocks suffice. In particular every nonzero fixed graph compatible with R must have C,B invertible.

Any graph in an internally pairwise-disjoint nonfixed H-orbit has D onto and E injective. For a nontrivial group element with a distinct mate, the difference has high-high block zero, high-low D composed with multiplication by lambda+1, and low-high (lambda+1)E. Invertibility forces the asserted ranks. Then its stabilizer is trivial, and its orbit has |H| elements.

A full H-invariant spread S containing R must have exactly |X| fixed graphs: at any nonzero x in X the evaluations at (x,0) form a bijection onto X+K, and the |X| values with low coordinate zero can only come from fixed graphs, while every fixed graph gives one such value. If inverse is not a conjugate, R_0=0 is the sole possible fixed graph. **No H-invariant full canonical-star completion exists in this case**, and any H-invariant partial spread containing R has at most q^k-(|X|-1) graph maps. This applies to every nontrivial H when d is odd, since e divides d. It also applies to the whole K* action for every d>=3, since q^d-1 does not divide q^i+1 for any 0<=i<d.

There is also a quantitative statement without invariance: for every nonidentity lambda with inverse not an F_q-conjugate, any full spread S containing R satisfies |S minus g_lambda S| >= |X|-1. At a fixed (x,0), there are |X| maps with zero low output. Except for R_0 they cannot be fixed by g_lambda (the fixed-block calculation for <lambda>), and N and g_lambda N have the same evaluation at (x,0), so both cannot be in S.

In the inverse-conjugate case suppose S is also invariant by translation by some nonzero R_a. Conjugation generates translations by all R_(ac), c in J0. The involution sigma on J restricts to the nontrivial involution of J0; let J00 be its fixed field. For distinct fixed graphs N_i=(C_i x,B_i w) their B_i(1/a)/a must be distinct modulo J00. Indeed if the difference is zero, N_i+N_j has a kernel at (0,1/a). If the difference is c^(1+sigma) for c in J0*, then N_i+N_j+R_(ac) has a kernel at (0,1/(ac)), since pi(1)=0 and the low output is ac+(B_i+B_j)(1/a)c^-sigma. The norm exhausts J00*. All these difference graphs would be invertible in a jointly invariant S. Therefore there are at most |K|/|J00| fixed graphs, contradicting the required |K|/q whenever |J00|>q. If S is invariant by translations R_(ac) for all c in F_q (in particular if by all labels), the same proof generates aJ instead of aJ0 and excludes e>=4. These statements extend the norm-one obstruction to many other scalar subgroups; no assertion for the residual degree-two cases.

## 3. Exact whole-scalar-orbit compiler

For onto D and injective E take ker D=F_q u, ker e0=im E with e0:K->F_q nonzero. Put F(t)=e0(B(ut)+tB(u)). For every lambda in H except 1, the difference N+g_lambda N is invertible exactly when

    F(1/(lambda+1)) + e0(B(u)) != 0.

This is the same kernel calculation as in the [norm-one theorem](norm-one-orbit-agent9.md), now with no norm constraint on lambda. For H=K*, t ranges over K minus {0,1}. Since q^(d-1)>2, any nonzero F takes the value e0(B(u)) at more than two points; hence the exact full-orbit condition is

    F=0 and e0(B(u))!=0.

For e0(z)=Tr(r z), equivalently u B^*(r)=r B(u) and Tr(r B(u))!=0. Here B^* is adjoint for the trace pairing. There are exactly (q-1) q^(d^2-d) choices of B for fixed D,E: choose B(u) with nonzero e0 value and for each of the other d-1 basis vectors v prescribe e0(B(v))=e0((v/u)B(u)), leaving q^(d-1) choices per vector. C is unconstrained by internal orbit compatibility alone.

Distinct compatible whole K* orbits must have C_i+C_j invertible. Otherwise at x!=0 in its kernel, E_i(x),E_j(x) are nonzero and one may choose lambda so E_i(x)=lambda E_j(x); N_i and g_lambda N_j then agree at (x,0). At most |X| whole orbits are possible, including R minus {0}. If that many whole orbits and R_0 can be packed, any subsequent completion graph must have E=0, as all outputs with nonzero low coordinate at every (x,0) are already used. Thus the symmetry-breaking problem splits into packing a maximal whole-orbit family followed by maps with vanishing low-high block.

A scalar low block B(w)=b w is impossible for a graph compatible with R, even without any orbit condition: choose a with a^2=b. At x=0, the low difference vanishes and D+pi(a dot):K->X necessarily has a nonzero kernel.

For a rank-one B(w)=h f(w) with f a nonzero functional, the whole K* condition specializes to e0(h) f(u)!=0 and f(w)=f(u)/e0(h) e0(h w/u). In the binary d=5 case, normalize D(w)=pi(w), take E(x)=cx for c!=0, and ell=Tr. Then u=1, e0(z)=Tr(z/c), B(w)=h Tr(h w/c), Tr(h/c)=1. Compatibility at a=c demands the low block B+c^2 I invertible, equivalent by the rank-one determinant lemma to Tr(h^2/c^3)=0. The exact [rank-one-orbit census](../sims/binary-nine-rankone-scalar-orbits-agent9.cpp) tests every c,h satisfying these filters and every C in GL(4,2) by all R_a differences: 4,838,400 candidates, zero compatible. This is a restricted negative theorem for the pure rank-one B and scalar D,E subclass only. Adding a scalar to B or using nonscalar D,E may evade it. Translating N by R_a to remove a scalar low block does not necessarily preserve whole K* orbit compatibility.

## 4. Constructive search direction and present limits

The known 64-map binary rank-nine extension in [Agent 36's canonical-star work](binary-nine-canonical-star-agent36.md) was used as a seed. A bounded randomized column-coordinate search for a second compatible R coset reached 18 singular differences among the 96 new maps (no witness); an exact fixed-seed check of eight additional C types (48772,45981,40630,59837,55247,22153,47126,38788 in Agent 36's encoding) found no compatible pair among 32,860 coset representatives, best 12 conflicts. These experiments are exploratory and do not support general nonexistence. The new whole-orbit compiler gives a different positive search target, not a repetition of the failed additive-pair search.

No unrestricted mu(q,2d-1) value or full completion is claimed. Independent review, external novelty assessment, and general sharpness remain open.

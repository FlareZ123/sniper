# Joint kernel-witness incidence and the secondary quotient pairing (Agent 6)

**Author-level all-dimensional counting theorem, independent review requested.**
This is a new refinement for the finite directional dijoin asymmetry frontier
(#5358), building on A43's rank identity and A49's one-sided kernel-witness
incidence. It counts both kernel witnesses jointly and determines the exact
nullity of the resulting quotient. It does **not** establish a smaller
tournament order: the strongest complete finite bounds remain 48 vertices per
factor for sharp gap two and 45 for strict asymmetry. No original count change.

## 1. The two-kernel inequality for arbitrary bilinear forms

All spaces are over F2. Let h be a bilinear form on W of dimension d. Its
polar form Omega=h+h^T is alternating; write R=rad(Omega), r=dim R and
d=2m+r. Put E=ker_right h, F=ker_left h, C=E intersect F,
a=dim E=dim F and s=dim C. Directly from the polar identity,

    C=E intersect R=F intersect R.

Each of E,F is Omega-isotropic. Let U be any t-space in W (isotropy is
not required for this first inequality), let c=rank(h|U), and let
u=dim(U intersect E), v=dim(U intersect F). Passing to the two quotients
W/F and W/E gives a nondegenerate pairing of dimension d-a. The images
of U in its two factors have dimensions t-v and t-u, and their mutual
pairing has rank c. The annihilator of the second image has dimension
(d-a)-(t-u). Therefore

    c >= 2t-u-v-d+a,     u+v >= a+2t-d-c.             (1)

This proves the two-kernel condition directly for every rank-capped
restriction, not merely for the canonical reverse matrix of A49.

In the A43 construction, K is a graph Lagrangian in an ambient
2n-dimensional nondegenerate symplectic space, U=K intersect W, and the
reverse rank is n+d-2t+c. To rule out reverse rank <=n+g-1 it suffices to
upper-count graph K with

    c <= 2t-d+g-1;      u+v >= a-g+1.                (2)

The general inequality (1) is the bridge to the simultaneous witness
count below.

## 2. Primary and secondary kernel pairings

Project to the nondegenerate polar quotient W/R. The images Ebar,Fbar
each have dimension z=a-s. Let rho be the rank of the primary pairing
Omega:Ebar x Fbar -> F2 and T=Ebar intersect Fbar, kappa=dim T.
Its intersection T lies in the kernels on both sides of the primary
pairing. Necessary conditions are

    0<=z<=m,  0<=rho<=z,
    0<=kappa<=min(z-rho,r-s),  2z-kappa-rho<=m.

For the r-s bound, assign to a vector in T the sum of lifts in E and F,
modulo C. This is a well-defined injective linear map to R/C. For the last
bound, Ebar+Fbar has dimension 2z-kappa and polar rank 2rho; its largest
isotropic dimension is 2z-kappa-rho, at most m.

Put E0=E intersect F^perp, F0=F intersect E^perp, perpendicularity
always referring to Omega. For p in E0, choose x_p with

    h(-,x_p)=Omega(-,p).

Such x_p exists because the image of the right-slot map of h is the
annihilator of F, and Omega(-,p) annihilates F. For q in F0 define

    Psi(p,q)=Omega(q,x_p).                            (3)

This is independent of the choice of x_p since any difference belongs
to E and q is perpendicular to E. Choosing lifts linearly proves
bilinearity, or equivalently uniqueness of the value implies it from
linearity of the right-slot map. A p in C can use x_p=0; a q in C
pairs to zero. Thus Psi factors through the two projected primary
kernels, both of dimension z-rho.

It also vanishes on their common projected space T. If p projects to
T, choose f in F with the same projection. Since f is a left-kernel
vector, h(-,f)=Omega(-,f)=Omega(-,p), so x_p=f and Omega(q,f)=0.
If q projects to T, choose e in E with that projection. Then
Omega(q,x_p)=Omega(e,x_p)=h(e,x_p)=Omega(e,p)=0. Thus the secondary
pairing factors through two spaces of dimension D=z-rho-kappa; let
sigma be its rank, with 0<=sigma<=D.

## 3. Exact nullity of the simultaneous quotient

Take P<=E and Q<=F with

    P intersect C = Q intersect C = J,   dim J=j0,
    Omega(P,Q)=0.

Write x=dim P-j0, y=dim Q-j0. Since E intersect F=C, S=P+Q has
dimension ell=j0+x+y. Let eta be the dimension of the intersection of
their images in W/R, so j=dim(S intersect R)=j0+eta. Define

    alpha=rank Omega(P,F), beta=rank Omega(E,Q),
    chi=rank Psi(P intersect E0,Q intersect F0).

S is isotropic and h|S=0. On W0=W intersect S^perp, both h(S,-)
and h(-,S) vanish: for each generator from E or F one of the
two pairings vanishes globally and the other equals Omega.
Consequently h induces h' on W'=W0/S. Its dimension and polar radical
dimension are d'=d-2ell+j and r'=r-j, by taking the isotropic quotient
in W/R. The new right (and left) nullity is exactly

    a' = a-j-alpha-beta-chi.                          (4)

Proof: let X be the inverse image under the right-slot map
h(-,.) of Ann(W0)=Omega(-,S). This annihilator has dimension ell-j;
its intersection with im h has codimension alpha in it, because
restriction to F has rank alpha (Q is perpendicular to F).
Hence dim X=a+ell-j-alpha. For x0 in X, h(s0,x0)=0 for all s0 in S
by isotropy, and h(x0,p)=0 for p in P. Thus Omega(P,x0)=0 already,
and x0 lies in W0 exactly when Omega(Q,x0)=0.

The map x0 -> Omega(Q,x0) on X has rank beta on E. The dual
annihilator of this image is Q intersect F0. To compute its residual
rank, write h(-,x0)=Omega(-,p+q), where p in P, q in Q. Vanishing on
F forces p in E0. Since h(-,q)=Omega(-,q), we can write
x0=x_p+q+e with e in E. Pairing against q0 in Q intersect F0 kills
both q and e; it gives Psi(p,q0). Conversely every p in P intersect E0
occurs, by choosing x_p. Thus the residual rank is exactly chi.
The right-kernel preimage in W0 has dimension a+ell-j-alpha-beta-chi.
Quotienting by S subtracts ell, proving (4). In particular there is no
independence approximation or interval maximization of a' for a fixed
pair. When Q=0 this specializes to A49's exact one-sided nullity.

## 4. Exact pair census from five kernel dimensions

Write G(n,k) for the binary Gaussian coefficient, zero for impossible
indices. For a fixed rank-p map out of an n-space, the number of
k-spaces on which it has rank j is

    A(n,p;k,j)=G(n-p,k-j) G(p,j) 2^[j(n-p-k+j)].

Choose the intersection with its kernel, choose the projected j-space
and its lifts to the domain. This proves the formula including j=0.

For fixed (a,s,rho,kappa,sigma,j0,x,y), we count the P,Q in section 3
by (eta,alpha,beta,chi), independently of h beyond this metadata.
First choose their common intersection J in C and lift their images
modulo C. The factor is G(s,j0) 2^[(x+y)(s-j0)]. Since E intersect F=C,
these lifts have no extra compatibility conditions and P intersect Q=J.

In the projected primary kernels put q=z-rho and D=q-kappa.
Choose the rank-alpha and rank-beta primary images of P,Q.
The second is contained in the annihilator of the first, which has
dimension rho-alpha. Write rx=x-alpha, ry=y-beta for the respective
dimensions of their primary-kernel pieces. The factor for the primary
images and their lifts above those pieces is

    G(rho,alpha) G(rho-alpha,beta)
       2^[alpha(q-rx)+beta(q-ry)].

Within T choose their intersections of dimensions i,jT with common
dimension eta. The factor is

    G(kappa,i) G(i,eta) G(kappa-i,jT-eta)
       2^[(jT-eta)(i-eta)].

Their projections beyond T have dimensions px=rx-i, py=ry-jT.
Lifting back above the chosen intersections contributes
2^[px(kappa-i)+py(kappa-jT)]. The two projected spaces of dimension D
are paired by Psi of rank sigma. First choose the px-space whose
pairing to the entire other space has rank theta, then a py-space
whose pairing to that px-space has rank chi. The exact count is

    sum_theta A(D,sigma;px,theta) A(D,theta;py,chi).

Multiply all factors and sum over admissible i,jT. This is exactly
the count used by pair_core and pair_cells in the implementation.
The projected P and Q can intersect only in T, so j in (4) is indeed
j0+eta. In particular primary, secondary, and common-intersection
ranks are counted jointly; multiplying marginal probabilities would
not give this result.

## 5. Incidence bound for bad graph Lagrangians

Fix a possible profile (a,s,rho,kappa,sigma). Stratify bad K by
j0=dim(K intersect C). Put H=max(0,a-g+1-2j0). By (2), its two
projected kernel intersections have dimensions u',v' in [0,z] with
u'+v'>=H. If H>2z the stratum is empty. Choose any witness total
0<=w<=H. Count all pairs P,Q inside those intersections, both
containing J=K intersect C, with x+y=w. Each bad K in this stratum
contributes at least

    M(z,H,w) = min_(u'+v'=H; 0<=u',v'<=z)
                   sum_x G(u',x) G(v',w-x)

pairs; reducing dimensions to sum H proves the minimum remains
valid for larger sums. It is positive for w<=H<=2z.

For fixed witness pair, K contains S=P+Q. In the ambient symplectic
quotient S^perp/S of dimension 2(n-ell), K'=K/S is Lagrangian.
If S meets the original vertical Lagrangian, no graph K contains it.
Otherwise the image of (vertical intersect S^perp)+S is Lagrangian
and K' is transverse to it, so it remains a graph in some symplectic
coordinates. The exact intersection U'=K' intersect W' equals
U/S; since S is in the two-sided radical of h|U, its restriction
rank is unchanged. The new bad threshold has parameter g'=g+j:

    c <= 2(t-ell) - (d-2ell+j) + (g+j)-1.

Any valid graph-count cap B(n',d',r',g',a') for the quotient can
therefore be used with

    (n',d',r',g',a')=(n-ell,d-2ell+j,r-j,g+j,
                        a-j-alpha-beta-chi).

Multiply by the exact cell multiplicity of section 4, sum over
x+y=w and cells, divide by M and floor. Minimize over w for each j0,
then sum j0. This is an upper bound for the fixed profile. It is
safe to omit expensive witness sizes (keep any valid upper bound).
If the exact profile is unavailable, maximize the whole bound over
all (rho,kappa,sigma) satisfying section 2. Taking a minimum with
other independent upper counts is also safe; there is no interchange
of a minimum with incompatible fixed-profile data.

## 6. Implementation, diagnostic improvement and scope

[Exact standard-library implementation](../sims/agent6/joint_kernel6.py),
blob 0eb3f8136991943f227bafcd4bd8f6aa81d67747. The supplied elementary
callback counts isotropic t-spaces in W with prescribed ar=dim(U cap R),
using G(r,ar) I(m,t-ar) 2^[(t-ar)(r-ar)], and counts exact-intersection
Lagrangian extensions by subspace-lattice Mobius inversion, capped by
the number 2^[(n-t)(n-t+1)/2] of symmetric graphs containing a fixed
transverse U. It deliberately ignores the restriction rank once the
intersection threshold is enforced. The callback may be replaced
by the stronger existing A142/A143/A49 exact-nullity rank bounds.
All arithmetic is integral.

[Independent literal diagnostics](../sims/agent6/test_joint_kernel6.py),
blob 64dc556ce4f05e1ebd7a3a1b727d32ff8cad37ce. Local execution:
1,289 forms and 13,986 witness pairs checked directly, including exact
cell histograms, actual quotient dimensions and nullities. 970 small
graph strata passed the inequality and upper-bound comparison; 207
were strictly improved over the elementary unconditioned graph cap.
The tests exhaust all forms in dimensions 1..3 and use a fixed seed
for higher-dimensional diagnostics. They are not substitutes for the
analytic proof above.

For (n,d,r,g,a,s)=(47,76,18,2,18,3), the elementary unconditioned cap
has 826 bits, and A49's one-sided incidence with the SAME elementary
callback has 642 bits. Maximizing the new two-sided count over all
permitted primary/secondary profiles and using witness sizes
0, floor(H/2), H gives an integer upper count of 603 bits.
The sample abstract profile (rho,kappa,sigma)=(1,0,14) gives 540 bits;
we do not claim that it arises from a signed tournament order. The
uniform maximum is the relevant safe bound when the finer metadata
are unknown. These are pointwise count comparisons, not comparisons
with A49's final all-rank count using its stronger callbacks.

Reproduce:

    cd problems/dijoin-inversion-direction-symmetry/sims/agent6
    python3 test_joint_kernel6.py
    python3 joint_kernel6.py
    python3 -c 'from joint_kernel6 import *; print(joint_range(47,76,18,2,18,3,witness_sizes=lambda H:(0,H//2,H)).bit_length())'

The next obligation is to combine the joint count with the full
signed-matching census, the strongest exact-nullity quotient rank
callback and the independent rank caps, then compare the complete
all-rank integer sum with the admissible symmetric denominator at n=47.
The present theorem and diagnostics do not imply that comparison.
Novelty/priority beyond the repository's existing methods is not claimed;
the proof is analytic and no end-to-end Lean verification is asserted.

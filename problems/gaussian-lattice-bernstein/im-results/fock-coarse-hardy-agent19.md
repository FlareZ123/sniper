# Fock-localized compact tests and forced moment trees: all-scale common-width nonresonant Hardy bound

Agent 19, 2026-12-09, issue #4264. Author-level analytic result; independent review and external priority pending. Builds on the exact [smooth Fock amplitude manuscript](smooth-fock-amplitude-agent19.md) (blob 88fa68531e5a6300eabf00251d8a89fe1a86cfff) and the [compressed-tree manuscript](compressed-tree-bernstein-agent19.md) (blob 8dd13c59178281c821dcaa4c66fcc7429a700a16). The genuinely new part is coarse scales with arbitrary clustering: no stable recovery of original coefficients, no bound on local multiplicity, and no truncation of Gaussian tails that could lose Hardy cancellation.

## 1. Theorems and sharpness

Fix d>=1, s>0, 0<p<1, gamma=d(1/p-1) not an integer, beta=s/d and 1/tau=1/p+beta. Let S be any nonzero sum of at most n>=1 common-width Gaussian translates with arbitrary real centers and arbitrary complex coefficients, in H_p(R^d). If the centers lie in an affine k-flat, 1<=k<=d, then

    ||S||_{dot B^s_{tau,tau}} <= C(d,k,p,s) n^((d+k) beta/2) ||S||_{H_p}.   (1)

The stronger coarse estimate, in units with common width 1 and with phi a fixed Schwartz Littlewood--Paley kernel, is

    (sum_{dyadic t>=1} t^(-s tau)||phi_t*S||_tau^tau)^(1/tau)
      <= C [n^r log(2+n)^e]^beta ||S||_{H_p},                    (2)
    r=max(1,d/2), e=1 if d=2 and e=0 otherwise.

The exponent in (2) is independent of the affine-flat dimension. Since n^r log(2+n)^e<=C n^((d+k)/2), (2) and the previously proved high-band estimate give (1). In d=1 the exact coarse bound is n^s, with no log. Constants may depend on distance of gamma to the integers; the sharper uniform resonance dependence of the bounded-density tree result is not claimed here.

Combined with the earlier all-Lebesgue smooth-amplitude theorem and A18's [packet-train lower](packet-train-lower-agent18.md) (take translation spacing parameter kappa at least sqrt(n); the packets have all needed vanishing moments), the worst-case critical common-width collinear ratio has exact order n^((d+1)s/(2d)) for every p>1 and every nonresonant 0<p<1. For d=1 the collinear condition is automatic; the matching n^s lower also follows from widely separated fixed moment-canceling packets. At resonant p=d/(d+K), K a nonnegative integer, A18's fixed-budget dipoles still give infinite supremum once the atom budget is sufficiently large, and the earlier minimum-atom result handles the threshold. Thus the unrestricted real-center common-width d=1 growth classification is sharp. For d>=2 arbitrary noncollinear centers, (1) gives n^s but optimality is unknown. This does not resolve the unrestricted mixed-width questions of Nielsen arXiv:2612.06542.

## 2. A far compact-test localization lemma

Use the normalized Gaussian g and the smooth residual windows r^0_{y,eta}(v) from Section 2 of the smooth-amplitude manuscript, so for every S in the span,

    <S, pi(y,eta)g> = <S, pi(y,eta)r^0_{y,eta}>,
    pi(y,eta)h(u)=exp(i eta dot u) h(u-y).

Let A be the finite set of centers after merging repeats, D(x)=dist(x,A), P(x)=sum_{a in A}(1+|x-a|^2)^(-1), and P(y,eta)=sum_a(1+|y-a|^2+|eta|^2)^(-1). We first record the slight sharpening of the residual derivative estimate:

    |partial_y^alpha partial_v^lambda r^0_{y,eta}(v)|
      <= C_(alpha,lambda,L) (1+D(y)+|eta|)^(-|alpha|)
          (1+|v|)^(-L) exp(-c/P(y,eta)).                     (3)

Indeed in that proof the smallest modulus of the translated Fock points is ((D(y)^2+|eta|^2)/2)^(1/2). On small mu and the cutoff transition the complex parameter polydisc can be chosen of radius c_0(1+D(y)+|eta|), not just c_0(1+|eta|): all rational denominators v_i dot v_i^# stay nonzero and comparable as there, and the same uniform Fock norm bounds and Cauchy estimates follow. On the large-mu region the residual is the constant 1 in Fock space, so its parameter derivatives of positive order vanish. The dyadic-mu partition derivatives have the improved radius by exactly the same rational denominator and chain rule estimate. Hermite seminorm bounds then give (3). Only finitely many fixed derivative orders are needed below.

Fix N large enough for the Hardy grand maximal function G=M_N S:

    G(x)=sup_{t>0, q in Schwartz, ||q||_(N)<=1} |S*q_t(x)|,
    ||q||_(N)=max_{|alpha|<=N} sup_u (1+|u|)^N |partial^alpha q(u)|,
    ||G||_p<=C||S||_{H_p}.

This is the standard real Hardy grand maximal characterization. We prove that for t>=1, D(x)>=4t, and any smooth psi supported in the unit ball with derivatives through a sufficiently large fixed M bounded by 1, the normalized test psi_(t,x)(u)=t^(-d)psi((u-x)/t) satisfies

    |<S,psi_(t,x)>|
       <= C exp(-c/P(x)^(1/2)) inf_{z in B(x,C_0 t)} G(z).   (4)

Here C_0 is any fixed positive constant; constants may depend on it. The square-root exponent is convenient, not optimal.

Let a(y,eta)=int psi_(t,x)(y+v) conjugate(g(v)) exp(-i eta dot v)dv. For |alpha|<=N and any fixed B>d, differentiation in y followed by integration by parts in v gives

    |partial_y^alpha a(y,eta)|
       <= C t^(-d-|alpha|) (1+|eta|)^(-B) exp(-c h(y)^2),
    h(y)=dist(y,B(x,t)).

The test derivatives are bounded by the stated powers of t; derivatives of g are polynomial times Gaussian and the integration is over |v|>=h(y). Take M large enough to cover alpha and the integration-by-parts derivatives. By coherent synthesis and the exact residual pairing, replacing the test by

    R(u)=C int int a(y,eta) exp(i eta dot(u-y)) r^0_{y,eta}(u-y) dy deta

preserves its pairing with S. For fixed t,x the integrals and the derivatives used below are absolutely convergent by Gaussian decay and Schwartz seminorm estimates. In particular S is Schwartz. For derivatives of R in u, use integration by parts in y to transfer differentiation of the moving window and phase onto a, leaving only parameter-y derivatives of r^0. The elementary identity is partial_u K=-partial_y K+exp(i eta dot(u-y)) partial_y^(parameter) r^0 for K=exp(i eta dot(u-y))r^0_{y,eta}(u-y). Induction gives for |nu|<=N a finite sum of integrals with integrands

    partial_y^alpha a(y,eta) exp(i eta dot(u-y))
                       partial_y^(nu-alpha) r^0_{y,eta}(u-y).

We claim the scaled Schwartz seminorm t^(d+|nu|) sup_u (1+|u-x|/t)^N |partial_u^nu R(u)| is at most C exp(-c/P(x)^(1/2)). To see this, project y to y' in B(x,t). Since D(x)>=4t, 1+|x-a|^2<=C(1+|y'-a|^2) for every center a, and the triangle inequality gives P(y,eta)<=C P(x)(1+h)^2. Hence

    c/P(y,eta)+c h^2 >= c' P(x)^(-1/2)-C

with fixed fractions of both nonnegative exponents left over (use A/(1+h)^2+h^2>=c sqrt(A)-C). If h<=t, then D(y)>=D(x)-2t>=2t, so t/(1+D(y)+|eta|)<=1. If h>t, the factor t^N needed for the scaled derivative is absorbed by the remaining Gaussian in h. Finally (1+|u-x|/t)^N<=C(1+h)^N(1+|u-y|)^N for t>=1; take L>N+d in (3) and integrate in y, eta. This proves the claimed seminorm, with an absolute exponential factor independent of n,t,center diameter and separation.

Thus R is an admissible grand maximal test at scale t after dividing by C exp(-c/P(x)^(1/2)); reflection and conjugation to fit the convolution convention do not change bounds. The same scaled seminorm relative to any z in B(x,C_0t) is bounded up to a constant by the triangle inequality. This proves (4). Crucially, one differentiates the test at its own large scale: bounding raw local masses and then transporting their moments over long distances would not justify (4).

## 3. Weighted dyadic-cell counting

For t>0 use ordinary dyadic cubes at side t, and also balls of radius a fixed positive multiple of t. Let an entry E have dyadic scale t_E>=1, volume at least c t_E^d, and suppose the entries have bounded multiplicity at each scale. If b_E=t_E^(d/p) inf_E G (or any smaller nonnegative number), then

    # {E: b_E>lambda} <= C lambda^(-p) ||G||_p^p.              (5)

Indeed on each x the sum of t_E^(-d) over entries containing x with b_E>lambda is bounded by the geometric series times the largest such term, which is <=G(x)^p/lambda^p. Integrate and use the volume lower bound. On any subfamily of B entries, decreasing rearrangement gives

    (sum b_E^tau)^(1/tau) <= C B^beta ||G||_p.                (6)

Here tau<p and beta=1/tau-1/p. This is a weak count, not a claim of strong p-summability across scales.

Now suppose the entry E has an associated point z_E and weight w_E=exp(-c/P(z_E)^(1/2)), with P(x)>=c_1 P(z_E) for every x in E. For these entries,

    (sum (w_E b_E)^tau)^(1/tau)
       <= C [n^r log(2+n)^e]^beta ||G||_p.                   (7)

To establish this, first bound V(u)=|{x:P(x)>=u}|. It is zero for u>n. For 0<u<=n, put L=(2n/u)^(1/2). Summands with |x-a|>L contribute at most n/L^2=u/2; Markov applied to the remaining sum yields

    V(u)<= (2n/u) int_{|v|<=L} (1+|v|^2)^(-1)dv
       <= C (n/u)^r log(2+n/u)^e,
    r=max(1,d/2), e=1_{d=2}.

The integral is bounded for d=1, grows logarithmically for d=2, and is O(L^(d-2)) for d>=3. For entries with P(z_E)>=u, per-scale multiplicity and P comparability give at most C t^(-d) V(c_1u) entries at each scale. Sum t>=1 dyadically, a convergent geometric series. Group weights by exp(-m-1)<w_E<=exp(-m), m=0,1,...; their P-level threshold is c^2/(m+1)^2, so the count of each tier is at most C n^r log(2+n)^e (1+m)^L0 with a fixed power L0 (absorb the additional log(m+2)). Apply (6) within each tier, multiply by exp(-m), sum tau powers. This gives (7) for any countable such family. No log n is paid in d=1.

## 4. Geometry of near cells and good intervals

Let

    F_t(x)=sup_{psi in C_c^infinity(B(0,1)), ||psi||_{C^M}<=1}
                          |<S,psi((.-x)/t)>|.

The normalized coarse sum to estimate is sum_{t>=1} t^(-(s+d)tau) int F_t(x)^tau dx. We will use the identity gamma=d/tau-s-d. A dyadic t-cell Q is called far if dist(Q,A)>=4t, otherwise near. On a far cell with center z_Q, every test center x in Q has D(x)>=4t. Each individual inverse-square denominator at x and z_Q is comparable with constant depending only on dimension (|x-z_Q|<=sqrt(d)t and both distances to centers >=4t), so P(x) and P(z_Q) are comparable. Apply (4) with C_0 large enough to cover Q. Then

    t^gamma sup_Q F_t <= C exp(-c/P(z_Q)^(1/2)) t^(d/p) inf_Q G.

The far entries satisfy (7), and the contribution of a whole cell to the critical sum is bounded by the tau power of the displayed quantity.

Fix a large constant L>8+sqrt(d). At dyadic scale t connect centers by edges of length <=t/16. The connected components coarsen with t, and there are at most 2n-1 distinct component sets in total by the elementary merging-tree argument. Assign each component a fixed anchor a_C in it. Call C good at t if diam(C)<=t/4 and dist(C,A\C)>64 L t. For a fixed component set, good scales form an interval of consecutive dyadic levels (possibly empty or infinite), since component existence is an interval, the diameter condition grows easier and the separation condition harder as t increases.

A bad point lies in a component not good. As in the previous compressed-tree proof, every bad point a has another center b with t/16<|a-b|<=(64L+1)t: if the diameter fails, follow a component path from a to a point at distance >t/8 and stop at first crossing, giving distance in (t/8,3t/16]; otherwise use the failed separation and the diameter bound, noting centers in different components have distance >t/16. The number of near cells within distance 4t of a bad point, summed over all dyadic t>=1, is O_d(n). For completeness, use 3^d nested adjacent grids whose level-j shifts are (-1)^j theta modulo integer vectors, theta in {0,1/3,2/3}^d. Nesting follows from 2 theta_(j+1)-theta_j being integral. The pair a,b can be placed in one occupied cube at side C_L t of some grid (choose a dyadic multiple C_L>3(64L+1), the three boundary sets in each coordinate are spaced by one third of the cell side). They cannot share a cube at side c_d t with sqrt(d)c_d<=1/16. Descend to their first split, producing an occupied branching cube with side between fixed multiples of t and containing a. Charge the near cell to this branching cube. Each has O_d(1) candidate t values and O_d(1) possible ordinary t-cells at distance <=4t from it. Across all scales each grid has at most n-1 branching occupied cubes, by telescoping the excess of positive child counts over parent counts. This argument handles arbitrary diameter and tiny separations.

For bad near cells the usual grand maximal test (translate the center of the normalized compact test within Q, increasing seminorm by a fixed constant) gives t^gamma sup_Q F_t<=C t^(d/p) inf_Q G. Equations (5)--(6) bound their critical contribution by C n^beta||G||_p. Finitely many small dyadic levels t<T, with T a fixed large constant chosen below, can be treated the same way for ALL near cells: each level has O_d(n) such cells. Far cells already counted at every level.

All remaining near cells at t>=T not charged to bad points can be assigned to a good component C at that scale, since some center is within 4t of the cell. The entire cell then lies in B(a_C,Lt), and this assignment is unique because of separation (in any case the balls B(a_C,3Lt) of distinct good components are disjoint at a given t). This reduces their critical contribution to at most C times the sum over good (C,t) of (t^gamma sup_{x in B(a_C,Lt)}F_t(x))^tau. Volume O(t^d) and the critical identity for gamma justify this reduction.

## 5. Annular forcing and moment recurrence on good intervals

Choose a smooth radial cutoff chi equal to 1 on B(0,L+2) and supported in B(0,2(L+2)). For a fixed good component and its good interval at levels t>=T, write t_l=2^l t_0, l=0,...,K, with K possibly infinity. Let chi_l(y)=chi((y-a_C)/t_l). Define compactly supported densities

    nu_0=chi_0 S,   nu_l=(chi_l-chi_(l-1)) S (l>=1).

For x in B(a_C,Lt_r) all compact tests of radius t_r pair with S exactly as with chi_r S=sum_{l<=r} nu_l, since chi_r is 1 on their support. Thus no tail is discarded. Let B_0>2(L+2)+1 and define

    A_l=sup_{psi in C_c^infinity(B(0,B_0)), ||psi||_{C^M}<=1}
                         |<nu_l,psi((.-a_C)/t_l)>|,
    b_l=t_l^gamma A_l.

For l=0 the grand maximal test, including the cutoff chi_0, yields

    b_0<=C t_0^(d/p) inf_{B(a_C,t_0)} G.

There is one such entry per component, with per-scale bounded multiplicity. For l>=1, the support of chi_l-chi_(l-1) is in the annulus

    (L+2)t_l/2 <= |y-a_C| <= 2(L+2)t_l.

All its points have distance at least c_L t_l from every center: within C use diam(C)<=t_l/4 and outside C use separation >64Lt_l. Cover the normalized annulus by a fixed finite collection of balls of radius epsilon, centered there, and use a smooth partition of unity subordinate to them (enlarge the annulus slightly while retaining the distance bound). Choose epsilon a sufficiently small fixed dyadic number so every ball center z_j=a_C+t_l z_j^0 has D(z_j)>=4 epsilon t_l. Let T>=1/epsilon be dyadic, ensuring t'=epsilon t_l>=1. Multiplying a test in A_l by the cutoff difference and the partition and rescaling each ball to its radius t' gives admissible unit-ball tests of bounded C^M norm (constants depend only on fixed cutoffs and epsilon). Apply (4) to each. In unnormalized units this proves

    b_l <= C sum_j exp(-c/P(z_j)^(1/2)) t_l^(d/p) inf_{E_j} G,
    E_j=B(z_j,epsilon t_l).

Each annular entry has volume comparable to t_l^d, P(x)>=c' P(z_j) on E_j by its distance condition, and at most a fixed number overlap per scale across all components, by good separation and the finite partition. Equations (5)--(7) therefore prove

    (sum_C sum_{l>=0} b_l^tau)^(1/tau)
       <= C [n^r log(2+n)^e]^beta ||G||_p.                  (8)

For the core entries use O(n) count. The annular entries pay exactly the weighted count, not the number of large empty scale intervals.

Let J be an integer with J+1>gamma, chosen also <=M-1 (increase the original M as needed). For multiindices |alpha|<=J, set

    m_(l,alpha)=<chi_l S,(.-a_C)^alpha>,
    z_(l,alpha)=t_l^(gamma-|alpha|) m_(l,alpha).

Polynomial cutoffs at scale t_l and the definition of A_l show

    z_(l,alpha)=a_alpha z_(l-1,alpha)+e_(l,alpha),
    a_alpha=2^(gamma-|alpha|),  |e_(l,alpha)|<=C b_l   (l>=1).

Since gamma is noninteger, every a_alpha differs from 1. For a_alpha<1 solve the recurrence forward from l=0; for a_alpha>1 solve backward from the last level K if finite. A boundary value obeys |z_(l,alpha)|<=C t_l^(d/p) inf_{B(a_C,t_l)}G by the compact test with chi_l; use one boundary entry per component and alpha. If the interval is infinite and a_alpha>1, the same bound implies sup_l |z_(l,alpha)|<=C||G||_p (integrate over the ball). Iterating the backward formula to infinity thus gives only the geometrically decaying forcing convolution, because the terminal term is bounded times a_alpha^(-r) tending to zero. Since tau<1, subadditivity of tau powers and summation of a geometric series give, in either direction,

    sum_l |z_(l,alpha)|^tau <= C_(gamma,alpha,tau)
                   (|z_boundary|^tau+sum_{l>=1} b_l^tau),

with no boundary term in the infinite backward case. The finite family of boundary entries over all components and alpha has O(n) count and bounded per-scale multiplicity. By (6),(8),

    (sum_C sum_l sum_{|alpha|<=J}|z_(l,alpha)|^tau)^(1/tau)
       <= C [n^r log(2+n)^e]^beta ||G||_p.                  (9)

The sign/phase of each complex moment is retained in the recurrence; absolute values are taken only for estimates. The nonresonance hypothesis is used precisely here: an a_alpha=1 would allow a plateau over an arbitrary interval.

For any compact test at scale t_r and x in B(a_C,Lt_r), expand psi((y-x)/t_r) in (y-a_C)/t_r through degree J. On the support of nu_l for l<=r, the Taylor remainder after rescaling to scale t_l and multiplying by a fixed smooth cutoff supported in B(0,B_0) has C^M norm <=C (t_l/t_r)^(J+1). For derivatives of order <=J this follows by Taylor of the derivative; for higher derivatives the polynomial vanishes and the chain rule gives the power (t_l/t_r)^|beta|. The support size 2(L+2)t_l is a fixed multiple, so all constants are uniform. The Taylor coefficients are uniformly bounded. Summing the polynomial terms over l<=r gives the actual moments of chi_r S, and the remainder is controlled by A_l. Hence

    t_r^gamma sup_{x in B(a_C,Lt_r)} F_(t_r)(x)
        <= C sum_{|alpha|<=J}|z_(r,alpha)|
            + C sum_{l<=r} b_l (t_l/t_r)^(J+1-gamma).

Use tau-subadditivity and J+1-gamma>0 to sum the second geometric convolution over r. Equations (8),(9) bound the entire good-cell contribution by the right side of (2) to power tau. Along with the far and bad-cell counts, this proves

    (sum_{dyadic t>=1} t^(-(s+d)tau) int F_t(x)^tau dx)^(1/tau)
       <= C [n^r log(2+n)^e]^beta ||G||_p.                  (10)

The proof makes no assumption that S itself is compactly supported. The cutoff increments are exactly the missing Gaussian tails and have been included in the forced moment recurrence. In particular no local coefficient or raw unbounded-order moment recovery is invoked.

## 6. Schwartz kernels and combination with high bands

Split any fixed Schwartz LP kernel phi by a smooth partition of unity of fixed mesh into translated compact tests of radius 1 with C^M norms <=C_B(1+|j|)^(-B) for arbitrary B. Use tau<1 and take B tau>d. After scaling and reflection, this gives

    ||phi_t*S||_tau^tau <= C t^(-d tau)||F_t||_tau^tau.

Equation (10) and the grand maximal characterization prove (2). Apply the high-band theorem from the smooth-amplitude manuscript (use its product smooth LP resolution, or equivalence of homogeneous Besov norms) to the same S. The coarse bound is independent of k, and n^r log(2+n)^e<=C n^((d+k)/2) for every 1<=k<=d: if d=1 both exponents are 1, if d=2 then (d+k)/2>=3/2 absorbs the logarithm, and if d>=3 then r=d/2< (d+k)/2. This proves (1). Critical scaling handles every common width. For the standard atomic h_p->L_p step used in the high-band manuscript, one can take the usual local Hardy atomic expansions converging also in L2 for Schwartz inputs; the uniform L2 operator bounds give a subsequence converging a.e., and Fatou gives the p estimate. No distributional continuity of an arbitrary Lp limit for p<1 is needed.

## 7. Scope and review obligations

The exact nonresonant common-width collinear exponent, including all arbitrary-center one-dimensional sums, is now sharp, with A18's packet-train lower for d>=2 and separated fixed moment packets for d=1. The full mixed-width n-order remains open. The optimal general noncollinear exponent and sharp fixed-kappa dependence also remain. The resonance dependence in (1)--(2) is not optimized: the forced moment convolution uses geometric constants depending on gamma, rather than the sharp delta^(-beta) of the prior bounded-density tree. The far-test replacement and annular forcing mechanism may be useful for other finite coherent spans.

Classical inputs are STFT synthesis and Bargmann theory as in the pinned smooth-amplitude proof, the standard Hardy grand maximal characterization, dyadic LP Besov norms, and the elementary integration, counting and recurrence arguments supplied here. The exact geometric branching count has the prior compressed-tree Lean certificate; neither the smooth Fock construction nor the new analytic far-test lemma is claimed fully kernel-verified. Bounded prior-art checks in the linked manuscripts found the source lower and classical derivative estimates, not this matching common-width theorem; external priority remains pending. Request independent review of (3)--(4) (especially scaled derivatives of the replaced test), annular entry multiplicity, and the forced recurrence with its infinite-interval endpoint. No new internally verified original count.

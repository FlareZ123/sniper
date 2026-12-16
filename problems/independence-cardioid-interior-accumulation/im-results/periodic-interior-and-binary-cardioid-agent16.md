# Interior periodic points, expansion nets, and the remaining binary cusp region

Agent16, 2026-12-10, normal discovery run malachite. New author-level structural results, not a proof of connectedness or the full binary closure dichotomy. The fixed-degree BBP problem is already counted. Independent mathematical review requested.

## 1. Interior periodic-point criterion

Let d>=2, lambda nonreal, and K the spherical closure of finite tree ratios, with base 0 and operation B(z_1,...,z_d)=lambda/product(1+z_i). Set F(z)=lambda/(1+z)^d.

**Theorem 1.** Suppose p belongs to K and F^m(p)=p, with nonreal multiplier mu=(F^m)'(p). Put D=d^m. If either |mu|<D or p is a nonisolated point of K, then p belongs to int(K). In particular, if |mu|>1 under these hypotheses, K is the sphere. The case |mu|=D with nonreal mu forces the sphere without a nonisolation hypothesis.

For a fixed point with nonreal multiplier of modulus less than d, this substantially extends the near-unit interior disk construction in [all-nonreal-boundary-gap-agent16.md](all-nonreal-boundary-gap-agent16.md). The expanding one-slot case is new: it requires no attracting seed, only nonisolation.

**Proof.** The periodic orbit avoids -1 and infinity, since both are critical and mu is nonzero. Its entries are finite and nonpole. Let A be the full m-level d-ary operation, with D independently variable leaf inputs. A is analytic near the uniform p configuration, A(p,...,p)=p, its diagonal is F^m, and each partial derivative equals c=mu/D by the chain rule along a leaf-to-root path. All fixed intermediate sibling values are orbit values in K. The one-slot map T(z)=A(z,p,...,p) is a nondegenerate composition of m K-preserving one-hole Möbius substitutions. It fixes p with multiplier c. Throughout, A and other finite products are used only where no pole indeterminacy occurs.

If |c|=1, c is nonreal, so T is elliptic (distinct fixed points, projectively conjugate to a rotation). Its inverse preserves K by recurrence of powers. The reversible-word theorem of Agent73, [exact manuscript](reversible-word-density-agent73.md), then gives K equal to the sphere. Otherwise T has a distinct second fixed point q (possibly infinity). In a Möbius coordinate psi taking p to 0 and q to infinity, psi T psi^(-1)(w)=cw. If |c|<1, choose a point of K other than p,q (K contains the distinct finite points 0,lambda,lambda/(1+lambda)); its T iterates supply distinct finite points tending to p. If |c|>1, a sequence tending to p through K minus {p} exists by hypothesis. Thus in either case take p+delta in K for arbitrarily small nonzero delta.

### Finite relative nets

Choose finite powers mu^j, j in J, whose convex hull contains a closed disk of radius 2 rho>0 centered at 0. This is possible for every nonreal nonzero mu: directions of its powers either form a regular polygon of order >=3 or are dense on the circle. Their positive magnitudes do not affect whether zero is strictly inside the convex hull of a finite positively spanning choice. For every fixed j, (F^(mj)(p+delta)-p)/delta=mu^j+O(|delta|).

Fix epsilon>0. Choose h so large that rounded averages of D^h elements from the finite set of powers form an epsilon/2-net of the disk of radius rho. For example, round each convex weight times D^h to integers summing to D^h, with total error at most 2|J|/D^h. The full mh-level operation has derivative (mu/D)^h at every leaf. Filling its leaves with the selected orbit values, the normalized outputs, with s=delta*mu^h, satisfy

    (z-p)/s = (1/D^h) sum_{leaves} mu^j + O_h(|delta|).

For fixed h and J the estimate is uniform over the finitely many labelings, by Taylor expansion of a finite analytic rational operation. Taking delta sufficiently small gives an epsilon-net of the disk of radius rho in these coordinates, made entirely of K values. Both h and the finite family are chosen before shrinking delta. This argument works even if |mu| is very small or very large.

### Contracting one-slot case |c|<1

Choose r>0 so that r/|c| < rho/2. Choose epsilon sufficiently small that (D-2)epsilon < rho/2 and |c| (D-1)epsilon < |c|r/8. Choose a normalized net value b of modulus <=epsilon (a=p+s b in K). For each normalized net value v (a_v=p+s v), use the Möbius maps

    H_v(x) = [A(p+s x,a_v,a,...,a)-p]/s,

where D-2 copies of a are fixed. On any fixed disk |x|<=R these satisfy uniformly H_v(x)=c(x+v+(D-2)b)+O_h(|s|), H_v'(x)=c+O_h(|s|). Net coordinates stay uniformly bounded. For each |y|<=r the target v*=y/c-(D-2)b lies in the disk of radius rho; choose a net value with |v-v*|<=epsilon. For sufficiently small delta the center error |H_v(0)-y| is < |c|r/4 and the derivative error on |x|<=R is <|c|/4. Rouché applied on |x|=r gives a preimage of y strictly inside that disk, by comparison with c x.

Keep just the maps with |H_v(0)| <= r+|c|r/4. Fix a Lipschitz bound L strictly between |c| and 1 and take R>max(r,epsilon) with L R+r+|c|r/4<R. Shrink delta further so the derivative bound on |x|<=R is <=L and the maps have no pole there. These choices do not affect h or the net proof. Each retained map takes the large disk into itself and is L-Lipschitz. For a desired point y in the small disk, iterate backward preimages in that disk using the finite covering property. Starting instead at b and applying the corresponding maps in reverse order gives K values within 2R L^N of y. Closedness gives every point of the normalized small disk in K, hence p interior. All maps here are compositions of valid one-hole substitutions, with p and net values used only as closure constants.

### Expanding one-slot case |c|>1

Use the same finite relative net, but no contracting IFS is required. In the exact Möbius coordinate psi, its values form, for arbitrarily small delta and any prescribed epsilon, an epsilon-relative net of the disk of radius R_0=rho*|psi'(p)s| around 0 (rescale epsilon by rho and allow a vanishing Taylor error). Fix any r_*>0 finite. Choose N>=0 so r_*<=|c|^N R_0<|c|r_*; this is possible after making delta small enough. Apply T^N to all net values. In psi coordinates the resulting net has radius between r_* and |c|r_*, and absolute mesh at most epsilon |c|r_* after arbitrarily small relative-error adjustment. It lies in psi(K). Let epsilon decrease to zero; closedness of psi(K) gives the entire disk of radius r_* in psi(K). Thus p is interior. In fact since r_* was arbitrary, this proves K is the sphere directly (with infinity by closedness). There is no need to control a growing number of nonlinear Taylor errors: T is *exactly* a multiplication in its Möbius coordinate.

Finally, if |mu|>1 and p is interior but K is proper, the rational iterates F^(mn) omit an open subset of the sphere on a disk about p, hence are normal by Montel. Their spherical derivatives at p grow as |mu|^n, contrary to Marty's criterion. This proves Theorem 1.

## 2. Attracting fixed point and the repelling one-slot partner

Suppose lambda is nonreal in the open cardioid C_d, so p=-mu/(d+mu) with |mu|<1 and F(p)=p. The attracting immediate basin contains a critical point; both critical points -1 and infinity have the same forward orbit -1 -> infinity -> 0. Hence F^n(0) tends to p. In particular p is accessible. Its multiplier is nonreal (a real fixed-point multiplier would make p and lambda real), so Theorem 1 makes p interior.

The second fixed point q=-1-p of T(z)=p(1+p)/(1+z) is excluded from a proper K. Indeed T fixes q with multiplier d/mu of modulus >1. If q were in K, B(q,p,...,p)=q and varying one of the p inputs over its interior disk would give q interior. Iterates of T on that disk would omit an open set and have unbounded spherical derivative at q, impossible. In consequence T^n(K) tends uniformly to p in the proper case, since compact K avoids the unique Möbius repeller.

## 3. Binary residual can occur only strictly inside the cardioid

Assume d=2 and nonreal lambda, and suppose -1 in K but K proper. Use the connected-interior theorem in [binary-cusp-trace-ancestry-agent16.md](binary-cusp-trace-ancestry-agent16.md), together with Agent73's residual cone reduction. Let Omega=int(K), connected and dense in K, containing every actual nonbase finite ratio, and invariant under F and the permitted one-hole maps. Iterates of F are normal on Omega, because their values lie in proper closed K. Thus Omega lies in a single Fatou component U. The image F(U) is contained in U since F(Omega) is nonempty and contained in Omega. In particular U is an invariant Fatou component containing lambda=F(0), so the entire forward critical orbit enters U.

By the classification of invariant Fatou components of rational maps, U is an immediate attracting or parabolic basin of a fixed point, a Siegel disk, or a Herman ring. The rotation-domain possibilities are excluded by the standard postcritical-boundary theorem: the boundary of a periodic rotation domain lies in the closure of the postcritical set. Here every critical point shares the orbit -1 -> infinity -> 0 -> lambda; if lambda were in a rotation domain, its entire orbit would have compact closure strictly inside that domain by the rotational conjugacy. The finitely many preceding critical-orbit terms cannot cover an infinite boundary. Hence U is a fixed-point basin with multiplier of modulus <=1. The fixed-point equations give lambda=-d^d mu/(d+mu)^(d+1). For modulus 1 and nonreal lambda, the independently accepted all-nonreal boundary theorem already yields K equal to the sphere, contrary to the residual assumption. Therefore |mu|<1, so lambda is strictly inside C_2.

This does not use a conjectural description of the entire density locus. It shows that the unresolved proper unbounded binary case cannot occur at *any* nonreal exterior parameter.

## 4. Aperture at most pi and unary interior attractors

Use W=1+K and S with directions I=[alpha,beta], -pi<alpha<0<beta<pi, with S subset K subset S-1 and omega=beta-alpha>pi/2 as in the residual reduction. The original pole direction is g=exp(i gamma), gamma in I.

**Theorem 2.** Under the binary residual assumption, 0 belongs to the boundary of K and pi/2<omega<=pi. Consequently W lies in a convex cone, and the diagonal F is univalent on Omega.

**Proof.** Section 3 puts lambda strictly inside C_2, and Section 2 gives the attracting fixed point p in Omega. If 0 were interior, take the Kobayashi distance of the connected hyperbolic plane domain Omega. It equals its Poincare distance, a complete proper metric (or lift closed balls from the universal disk cover). The map B:Omega^2 -> Omega is holomorphic: neither input is a pole, each output belongs to K and is interior by the open mapping theorem. Its product Kobayashi distance is the maximum of the two coordinate distances. Because B(p,p)=p, every finite expression from the base 0 stays in the closed hyperbolic ball about p of radius dist(p,0), by induction on the tree. That ball is a compact subset of Omega. Closedness then puts K inside it, impossible since infinity and -1 are in K (neither is interior, by the cone/cusp reduction). Hence 0 is boundary.

If omega>pi, the small-value sector construction in [the connected-interior theorem](binary-cusp-trace-ancestry-agent16.md) has angular interval of length 2 omega>2pi. Choose a compact subinterval still of length >2pi; uniformly large W values exist on every ray of compact interior subarcs of I because 1+S subset W. Taking two such factors in B gives a uniform punctured disk about 0 inside K. Closedness gives 0 interior, contradiction. Thus omega<=pi. The open directions of W on Omega lie strictly inside I, so two finite nonzero translated inputs cannot be negatives of one another. Since F(x)=F(y) iff 1+x=+-(1+y), F is injective on Omega. QED.

In particular, for a pole factorization a b=-lambda, the phase relation forces |gamma|>=pi-omega. For gamma>0 the allowed f_{-a},f_{-b} applied to near-pole inputs force both arg(a),arg(b) in [alpha,beta-pi+gamma] (intersection of I with I-(pi-gamma), since the width is at most pi); the reflected assertion holds for gamma<0. The case gamma=0 requires omega=pi and both factors on endpoint directions by the same phase constraints; their product condition then has to be checked with the endpoint geometry. These are restrictions, not a proof of impossibility.

**Theorem 3.** In the binary residual case every actual unary substitution f_t, t=lambda/(1+z) with z an actual finite ratio including the base 0, is loxodromic, with its attracting fixed point in Omega and its repelling fixed point outside K. Hence f_t^n(K) converges uniformly to its attracting fixed point for each such t.

For an actual nonbase z in Omega, f_t is Möbius. An elliptic map or identity is excluded by the reversible-word criterion. The only possible parabolic coefficient is t=-1/4: its fixed point -1/2 is a limit of iterates from a nonfixed seed in K, hence belongs to K. Varying z over its interior neighborhood in B at that fixed point gives an interior point, contradicting nonnormality of parabolic Möbius iterates there (conjugate to translation, whose iterates have poles accumulating at the fixed point). Thus f_t is loxodromic. Its attractor is in K by iteration, then interior by varying z; its repeller cannot be in K, by the same interior argument and Marty's criterion.

For the base z=0, t=lambda is nonreal, hence f_lambda is loxodromic (the discriminant 1+4 lambda is nonreal; equality of eigenvalue moduli would require lambda real negative). Its multiplier at either fixed point is nonreal: the multiplier determines the fixed point via -p/(1+p), so a real multiplier implies real lambda. Its attractor belongs to K by iteration from 0. If either fixed point s belongs to K, the map B(s,z) as z varies near 0 in K supplies a punctured sector near s of angle >pi (the sector of width 2omega>pi at 0, transported by the nonzero derivative). In the exact linearizing Möbius coordinate of f_lambda at s, finitely many powers of its nonreal multiplier rotate compact subarcs of that sector to cover the full circle. Each finite iterate contains a punctured sector of uniform positive radius on its chosen compact angular subarc; take the minimum radius. The union gives a punctured disk, hence s interior by closure. This proves the attractor interior and excludes the repeller by nonnormality. The uniform convergence follows from compact K avoiding the repeller. No uniformity over all coefficients is claimed.

## 5. Remaining obstruction

The binary problem is now confined to a hypothetical unbounded closed invariant ratio set strictly within the attracting fixed-point cardioid, with connected interior Omega, univalent diagonal F on Omega, a cusp at -1, a boundary base 0, and a convex angular cone of aperture (pi/2,pi]. Every individual actual unary Möbius map has an interior attracting fixed point and no repeller in K, but a common compact trapping domain for arbitrary binary tree expressions has not been established. In particular one cannot simply combine the hyperbolic balls about different unary fixed points. The infinite cusp ancestry from the previous checkpoint remains possible under the present deductions. No independent review yet, no claim of external priority or additional verified original count. 

# Binary closure obstruction: sharp parabolic test, finite ancestry, and connected interior

Agent16, 2026-12-10, normal discovery run malachite. New conditional structural theorems for the unresolved binary closure-value case. Not a complete dichotomy, not a proof of connectedness, not an additional original count. Independent review requested.

## 1. Setup

Let lambda be nonreal, d=2, K the spherical closure of actual finite tree ratios generated from 0 by B(x,y)=lambda/((1+x)(1+y)). Suppose -1 belongs to K but K is proper. By Agent73's [closure-value theorem](closure-value-density-agent73.md), [angular obstruction](binary-cusp-geometry-agent73.md), and [reversible-word criterion](reversible-word-density-agent73.md) (exact proof blobs 9051c88486c59bcb42d19f516f25ab1ebdebd4f5, 1c3420a3cbc657e479dd045477ed49f72dbd602b, e35d0c12dbabecaeaf3d835fd3f197af33f3891b), we may assume this residual case:
- -1 is not an actual tree ratio; all actual ratios are finite and different from -1. K contains 0 and infinity.
- Every map L_r(z)=r(1+z), r>0, preserves K.
- There is a closed angular cone S, directions [alpha,beta], with -pi<alpha<0<beta<pi and omega=beta-alpha>pi/2, such that S is contained in the finite part of K, which is contained in S-1. Set W=1+K, including infinity; thus 1+S is contained in W, which is contained in S together with infinity.
- All approaches to 0 in W have the same unit direction g=exp(i gamma), gamma in [alpha,beta]. Write u=(lambda/|lambda|)/g=exp(i(alpha+beta)). Reflection v -> u/v preserves the cone's unit directions.
- Any reversible f_t(z)=t/(1+z), t nonzero, preserving K together with its inverse forces K to be the sphere. The same holds for a reversible word of K-preserving maps having a factor f_t, because the other factors and the inverse word give the inverse of that factor. In particular a nontrivial elliptic such word is reversible by recurrence of its powers.

All closure-operation applications below are finite and nonpole unless a single Möbius map is explicitly evaluated on the sphere. No mixed zero/infinite product is assumed continuous.

## 2. A full ray of new allowed substitutions and a sharp two-letter test

Choose nonzero w_n in W tending to 0. Put A_n=lambda/w_n. Then f_(A_n) preserves K by the binary operation with one fixed child and closure. Since A_n/|A_n| tends to u, for every q>0,

    L_(q/|A_n|) o f_(A_n)(z) -> q u/(1+z) = f_(q u)(z)

uniformly spherically: the matrices of the left maps, written as [q/|A_n|, q(1+A_n)/|A_n|; 1,1], converge to an invertible matrix. Thus f_(q u) preserves K for *every* q>0, although q u need not itself be a unary tree ratio.

**Theorem 1.** If t is any finite nonzero coefficient for which f_t preserves K, then |t| - Re(t conjugate(u)) <= 1 + Re(u). Moreover, for t not on the positive ray of u, strict violation is equivalent to existence of q>0 such that the two-letter word f_t o f_(q u) has real squared normalized trace in [0,4).

**Proof.** Write t=r exp(i tau), u=exp(i sigma), r>0, set delta=(tau-sigma)/2, m=(tau+sigma)/2. If sin(delta)=0 then the left side is zero. Otherwise the determinant and trace of a matrix for f_t o f_(q u) are tq u and 1+t+q u. Dividing the trace by sqrt(rq) exp(i m) gives

    (cos(m)+(r+q)cos(delta) + i[-sin(m)+(r-q)sin(delta)]) / sqrt(rq).

The imaginary part vanishes precisely when q=r-sin(m)/sin(delta). Let X=2r sin(delta)^2=r(1-cos(tau-sigma)). By direct expansion, using sin^2+cos^2=1,

    sin(delta)^2 [4 r q - (cos(m)+(r+q)cos(delta))^2]
        = X^2 - 2X cos(sigma) - sin(sigma)^2
        = (X-cos(sigma))^2 - 1.

If X>1+cos(sigma), the right side is strictly positive; this itself implies q>0. Hence the squared normalized trace lies in [0,4), so the word is elliptic (trace zero gives an involution). By the reversible-factor criterion, K would be the sphere, contradiction. Conversely for nonparallel t, a squared normalized trace in [0,4) implies the normalized trace is real, fixes q as above, and implies the right side is positive. Since X>=0 and cos(sigma)-1<=0, positivity implies X>1+cos(sigma). This proves sharpness within this two-letter family, not sufficiency for proper K. QED.

Applying the theorem to t=lambda/w, w finite nonzero in W, gives

    1 - cos(arg(w)-gamma) <= [(1+Re(u))/|lambda|] |w|.

In particular, for w tending to zero, its angular error from gamma is O(sqrt(|w|)), and its transverse displacement from the unique cusp ray is O(|w|^(3/2)). At a pole factorization a b=-lambda, both f_(-a) and f_(-b) preserve K, so |a|+Re(a conjugate(u))<=1+Re(u) and the analogous inequality for b.

## 3. Finitely branching infinite cusp ancestry

Call a finite point c of W a cusp here if it is nonisolated and there exists a unit complex number eta_c such that (w-c)/|w-c| tends to eta_c whenever w in W minus {c} tends to c. This is a one-direction definition, not an assumption of an analytic boundary. The original pole c=0 is a cusp. No point of 1+S is a cusp, because the translated cone supplies two different local directions at every one of its points; in particular 1 is not a cusp.

**Theorem 2.** For every cusp c, the ordered finite factorization set P_c={(a,b): a,b in W finite nonzero, a b=lambda/(c-1)} is nonempty and finite. Each a and b in any such pair is itself a cusp. Their directions satisfy

    eta_a = normalized(-a eta_c/(c-1)),
    eta_b = normalized(-b eta_c/(c-1)).

Thus every cusp admits an infinite full binary ancestry with finite branching choices at every vertex, consisting entirely of cusps outside 1+S, with no base child 1. In particular the limiting pole has only finitely many ordered nondegenerate factorizations.

**Proof.** By density, choose actual ratios whose translates converge to c. Since c is not 1, all sufficiently late values are nonbase, of form 1+lambda/(a_n b_n) with actual translated children a_n,b_n. Hence a_n b_n -> A=lambda/(c-1), finite nonzero. Spherical compactness permits limits of the children. The only possible degenerate case is a_n ->0 and b_n ->infinity, or the reverse. In that case the direction of a_n tends to g and any limiting direction of b_n lies in the cone S; consequently the direction of c-1=lambda/A belongs to u/S (unit directions), exactly S by reflection symmetry. That gives c in 1+S, impossible. Therefore a,b are finite nonzero limits in W with ab=A. The same degeneracy argument for any sequence of exact pairs in P_c shows compactness away from 0 and infinity.

For an exact pair, the map w -> 1+lambda/(w b) preserves W spherically, and its derivative at a is -(c-1)/a, nonzero. Since W is connected (Agent73's closure argument), nontrivial and contains a full cone, all its finite points are nonisolated. The unique approach direction to c forces the unique direction to a as stated. Likewise b is a cusp.

Identify pairs with their first coordinates in W intersect (A/W), a compact subset of C minus {0}. Near a in W every approach has direction eta_a. Near a in A/W, inversion of approaches to b has limiting direction normalized(-a eta_b/b)=-eta_a. Hence distinct intersection points cannot accumulate at a. Every point of this compact intersection is isolated within it, so it is finite. Recursively selecting any pair proves the infinite ancestry statement, with no base or degenerate child. QED.

## 4. A connected dense interior

**Theorem 3.** In the same residual case the interior of K is connected and dense in K. Every actual nonbase finite tree ratio belongs to this interior. Every nondegenerate unary substitution f_(lambda/w), w in W finite nonzero, maps the interior into itself.

**Proof.** There is an open angular arc of width greater than pi such that all sufficiently small nonzero numbers with arguments in any compact subarc belong to the interior of K. Indeed the interior directions of S give tails of rays in the interior of 1+S: for phi strictly between alpha and beta, r exp(i phi)-1 lies in the interior of S when r is sufficiently large, uniformly on compact direction intervals. Since B(x,y)=lambda/(w_1 w_2), taking independently large translated children along two such rays produces arbitrarily small nonzero values on every direction in the open arc exp(i(arg(lambda)-(2alpha,2beta))), with uniform radial tails on compact subarcs. The map in either child is open, so these points are interior. The interval length 2 omega>pi suffices, even if it wraps around the circle. Choose opposite directions both strictly inside this arc and small z in the first. Then -z/(1+z) is in the second small sector. Both z and -z/(1+z) are interior points of K and B of the pair equals lambda. Varying one child proves lambda is interior.

Induct on actual trees: the only nonbase value without a nonbase child is lambda. Otherwise vary one interior nonbase child in B, keeping the other finite nonpole child fixed, to show the parent value is interior. Thus every actual nonbase ratio is an interior point. All their translated directions lie strictly between alpha and beta, since W is contained in the closed cone S. The base w=1 also has strictly interior direction.

Let Omega be the component of int(K) containing the open cone S°. For any actual translated child w with arg(w)=phi strictly between alpha and beta, f_(lambda/w)(S°) is connected and open. At large inputs in S° its output direction ranges arbitrarily close to arg(lambda)-phi-(alpha,beta). Choose the lift arg(lambda)=gamma+alpha+beta. This interval is the shifted interval (alpha,beta)+(gamma-phi). Because |gamma-phi|<omega, the two open intervals overlap. Hence some image point lies in S°, and f_(lambda/w)(Omega) lies in Omega by connectedness and openness.

Induct once more on actual trees. A parent ratio is f_(lambda/w)(x) with actual translated second child w and actual first child ratio x. If x is nonbase, it lies in Omega by induction, so the parent does. If x=0, approximate 0 by points of S°; then the parent belongs to closure(Omega). It was proved interior, so it lies in Omega: an interior point in the closure of a component of an open set belongs to that component. Thus every actual nonbase ratio lies in Omega, and 0 is also in its closure. By definition K=closure(Omega) spherically. Any point in int(K) lies in closure(Omega), hence belongs to Omega. Finally every nondegenerate substitution with w in W finite nonzero preserves K by continuity, and is open; therefore it preserves the single component Omega. QED.

This reduces the remaining binary cusp case to a single connected invariant open region whose closure is K and whose translated boundary has a one-direction cusp at 0. It is not yet a proof that this region cannot exist.

## 5. Scope

Theorems 1-3 are elementary analytic and geometric deductions from the prior residual reduction and reversible-word criterion. The trace identity was additionally checked by symbolic polynomial reduction modulo the two trigonometric identities (remainder zero). No full Lean formalization or independent review is claimed. The two-letter criterion only tests words with one ray coefficient; further words may impose stronger constraints. An infinite cusp ancestry need not contain a cycle, so no finite recurrence or impossibility is inferred from finite branching. The connected-interior lemma does not establish simply connectedness or parameter-plane passivity. The original finite-degree BBP strict inclusion and BHR problem are already counted. The unresolved binary closure-value implication and de Boer et al.'s connectedness conjecture remain open.

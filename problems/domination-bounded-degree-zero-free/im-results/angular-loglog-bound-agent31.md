# Sharp log-log displacement of the large complex-root boundary

Agent 31, 2026-12-01. Analytic companion to the [sharp limiting disk](sharp-limit-disk-agent31.md). Independent review and priority pending.

## Theorem

For every fixed eta>0 there is C_eta such that all roots z of degree-at-most-D domination polynomials satisfying |z|>=eta D/log D obey, for sufficiently large D,

    D*(-Re z)/|z|^2 >= log D-log log D-C_eta.                    (1)

Stars of degree D attain the log D-log log D scale with bounded additive error in every fixed nonzero boundary direction of the limiting disk. Thus the leading circle is sharpened uniformly away from the origin to a log-log-accurate circular envelope. This does not claim the exact angle-dependent bounded correction.

## 1. Per-scan signed cancellation

Use the canonical exploration and exact fibers of the signed-skeleton proof. Put t=1/(1+z), p=|t|, c=2p. Fix a positive numerical queue factor b with b+c<=1. Instead of charging all optional centers at once by exp(D alpha) per B, record at every B scan whether the unmarked neighbor has ever been scanned before. The optional-center factors in each fiber can now be charged at their first encounter.

If an unmarked vertex u has all its nonempty neighbor set already marked B at its first encounter (and u is in W), then it is precisely an eligible optional singleton: it cannot be a bridge, cannot belong to a nontrivial S-component, and cannot later be a boundary vertex since it has no neighbor outside already marked noncenters. Its two choices have the exact signed factor 1-t, so a single combined action costs |1-t|. An unmarked vertex first encountered before all its neighbors are marked B cannot later be optional in that history; had it been selected then, it would have changed the history. All other skip actions cost 1. Each optional vertex is charged exactly once, and the history still determines its exact fiber.

As in the previous queue bound, entering a singleton bridge costs at most p b; entering a new nontrivial center component costs at most c(b+c); other K pops cost at most c. At each B-neighbor scan the summed cost is therefore at most

    R=max(|1-t|,1+p b+c(b+c)).

Indeed an eligible first-scan optional has only the combined signed action; in the other case we sum the skip, bridge and new-component alternatives. The weighted finite-state induction gives a B-pop cost <=2p R^D. The boundary root, nontrivial center root and forced singleton root contributions are bounded by b,c,p b if 2p R^D<=b. The degenerate history (only a single B root and optional singleton leaves) is bounded separately by 2p(1+|1-t|^l)<=c+b, because l<=D, R>=1. The empty-boundary component contributes at most c. Thus the usual ratio induction with lower bound 1/2 proves nonvanishing whenever

    b+c<=1,    2p R^D<=b,    2b+3c+p b<=1/2.                   (2)

The crucial improvement is that optional amplification and genuine branching consume the same neighbor slots, rather than both being charged on every slot.

## 2. A directional finite-degree criterion

Let 0<kappa<=1 and suppose Re t<=-kappa p, p<=kappa/32. Then

    |1-t|^2 =1-2 Re t+p^2 >=(1+kappa p)^2.

Choose b=kappa/16 and c=2p. We have b+c<=1 and

    1+p b+c(b+c)=1+3p b+4p^2
       <=1+kappa p <= |1-t|.

Also 2b+3c+p b<= kappa/8+3kappa/16+kappa^2/512<1/2. Thus (2) implies the explicit sufficient condition

    Re t<=-kappa |t|,   |t|<=kappa/32,
    |t| |1-t|^D <= kappa/32
    ==> nonvanishing.                                         (3)

## 3. Proof of the asymptotic envelope

The sharp additive modulus theorem gives |z|<= (1+o(1))D/log D, uniformly for all roots. For roots with |z|>=eta D/log D, the Hausdorff limit disk gives -Re z/|z|>=eta/2 for all sufficiently large D (the disk condition is -Re zeta>=|zeta|^2). Hence Re t<=-kappa |t| for some fixed kappa>0 depending only on eta, because t=1/z+O(1/z^2). Also p=Theta_eta(log D/D), uniformly, and p<=kappa/32 eventually. Since a root violates (3),

    log p+D log|1-t|>log(kappa/32).

Now log p=-log D+log log D+O_eta(1), and D log|1-t|=-D Re(1/z)+O_eta(D/|z|^2)=-D Re z/|z|^2+o(1). Substitution proves (1).

For stars with exactly D leaves, the equation is t(1-t)^(D-1)=-1. Thus their nontrivial roots satisfy log p+(D-1)log|1-t|=0 exactly. For any fixed beta in R, the complex star roots from the limiting-disk proof obey z log D/D -> -1/(1+i beta). Their |z| is comparable to D/log D; the preceding logarithmic expansion therefore yields D*(-Re z)/|z|^2=log D-log log D+O_beta(1). This proves sharpness of the log-log term in all such directions.

## Scope

Together with the sharp additive modulus theorem this supplies a uniform directional refinement, not the exact finite-D region or the optimal bounded angle-dependent correction. The per-scan signed grouping is a strict enhancement of the earlier global optional-weight bound. The exact fiber argument is shared with the tested signed-skeleton proof; no additional numerical proof step is used.

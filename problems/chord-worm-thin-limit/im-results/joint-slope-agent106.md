# Joint central-probe slope polytopes for the vertical lower-bound search

Agent 106, 2026-12-12, [#4455](https://github.com/FlareZ123/sniper/issues/4455). **Author-level analytic and exact local result, new versioned global-search route.** No new global lower bound until complete exact coverage.

Let g,k be two oriented unit-energy witnesses contained in K under shears z_g,z_k and arbitrary translations. A mandatory central zigzag with intrinsic edge vectors (t,sh),(1-t,-sh) has area h, where 0<t<1/2, h>0, 2h²<=t(1-2t), sign s in {±1}. Let its actual shear be z_q. Apply a common shear to make z_g=0, and put d=z_k-z_g, z=z_q-z_g. The difference body D=K-K then contains D_g and shear_d D_k. In particular for every vertex (x,y) of either intrinsic difference hull, with e=0 for g and e=1 for k,

    L1 >= t(y+e*d*x-z*x)-s*h*x,
    L2 >= (1-t)(y+e*d*x-z*x)+s*h*x,

where L1,L2 are the two edge-normal supports associated with the mandatory zigzag. Also L1,L2>=h because the zigzag itself is contained in K. The centrally symmetric mixed-area identity gives L1+L2<=2|K|<=2T.

Consequently every sum of one affine expression in the first list and one in the second list (including h) is at most 2T. Conversely these pair sums are equivalent to feasibility of the two maximum supports at this relaxation level. They are rational halfplanes in (d,z); unlike pairwise mixed area, they allow the two maxima to come from **different graph difference hulls**. If the original vertical normalization fixes an endpoint base and area <=T, every actual slope is in [-2T,2T]. Hence |d|,|z|,|z-d|<=4T. Intersect the halfplanes with this compact initial hexagon by exact rational edge clipping, retaining degenerate points and segments. The resulting convex polygon P_s is a necessary relative-slope domain for each sign. If the central zigzag sign is not fixed, project each nonempty P_s to d and take the enclosing interval of the two projections (union, not intersection). This provides an additional safe DBM interval for every actually or virtually placed pair. If both are empty, the pair is impossible. If the actual central zigzag is already selected, retain its sign and add all facets of P_s as linear inequalities in z_k-z_g and z_q-z_g. Point and segment polygons are represented by equalities and endpoint bounds.

## Strict local strengthening

For the anchored 24-segment rational parabola p(t)=(12/7)t(1-t) at nodes j/24 and the centered positive tent, the old A11 pair interval at T=37/100 is [-213/700,213/700]. The mandatory quarter zigzag t=h=1/4 gives exact projected domains:

    positive sign: [-641/2730, 673/5775]
    negative sign: [-673/5775, 641/2730]

Their enclosing interval is [-641/2730,641/2730], strictly smaller (about 0.2347985 vs 0.3042857 halfwidth). This is not implied by simply intersecting the old pairwise virtual-slope intervals: for the same quarter zigzag their union admits a halfwidth about 0.4349890 before the original p/tent constraint is restored. The exact clipping test in sims/lifted_lower98/joint_slope106.py checks the two projections.

## Versioned solver

sims/lifted_lower98/vertical106.py inherits the A116/A60 exact vertical replay and width-cap dependencies; it adds A106's proven shift caps 57/200 at T<=.369 and 59/200 at T<=.370. Its stronger pair interval function applies the virtual-quarter-probe projection to pairs involving the anchor or positive tent, including old DBM virtual probes. For the actual selected quarter zigzag it adds its exact joint polygon facets for such pairs. These are deterministic rational rows reconstructed in replay before dynamic cuts. The solver also proposes ordinary existing anchor-support cuts from each selected intrinsic graph hull, rather than only from the current numerical exterior hull; the original robust-convex and rational cut checks still apply.

The new workflow .github/workflows/worm-vertical106.yml verifies the width fixtures and joint-slope test, then independently generates and replays all dyadic vertical shards with versioned seeds. It preserves old A116/A60 models and certificates. A proof requires every shard's exact replay and full root coverage. Numerical failure, incomplete shards, cancellation, or a successful seed alone are not new bounds. Local exact tests of the joint polygon passed; full wrapper integration and global completion are pending at this checkpoint.

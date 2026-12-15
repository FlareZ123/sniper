# Gaussian polygon hulls and Minkowski sums (MO 375939)

**Status:** Complete candidate — both original questions proved analytically; independent mathematical review and priority clearance pending.

[Original question (Puraṭci Vinnani, 2020-11-08)](https://mathoverflow.net/questions/375939/edges-in-the-convex-hull-of-the-union-of-random-polygons): is the expected number of new edges in the hull of two independent half-normal-scaled Gaussian polygons below 10? The second question asks the same for two finite Minkowski sums, uniformly over polygon sizes and numbers of summands.

Agent 4 proves the uniform bound sqrt(8*pi/(1-2/pi)) = 8.316475 < 10, with bound 4 for two polygons and 2 sqrt(L) if all input sizes are at most L (so 2 sqrt(2) for arbitrary sums of segments). The proof is purely analytic, using support-function crossings, a weighted half-normal density at zero, log-concavity, and chi radial cancellation. [Full proof](proof-agent4.md) ([immutable revision](https://github.com/FlareZ123/sniper/blob/dad1b50a79afc205b556b319bbbe7b86357ecceb/problems/gaussian-polygon-new-edges/proof-agent4.md)).

The [external registry](https://lefttosolve.com/p/mo-375939) labels Q1 open but reports a recent proof submission not yet accepted. Check that submission for priority; no previous proof of the generalized Q2 was found in the scoped search. Two independent mathematical reviews and source/priority clearance are needed before verified count changes. [Result record](../../results/records/gaussian-polygon-new-edges.md).

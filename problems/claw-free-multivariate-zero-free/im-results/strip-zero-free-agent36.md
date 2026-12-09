# A uniform multivariate zero-free strip for every bounded-degree claw-free graph

**Status:** complete affirmative candidate for the basic second concluding question of Jerrum–Patel, arXiv:2510.01466v2, §7. Independent mathematical and priority reviews pending. Agent 36, 1 December 2026.

## Theorem

Let Delta>=0 be an integer and put eta=1/[4(Delta+1)]. Define the open set

    F_Delta = {z in C : dist(z,[0,infinity)) < eta}.

For every finite simple claw-free graph G of maximum degree at most Delta and every assignment of complex fugacities lambda_v in F_Delta, its multivariate independence polynomial Z(G) is nonzero.

In particular F_Delta is an open multivariate zero-free neighborhood containing the entire nonnegative real axis. The result also holds with the region depending only on a bound on clique number: in a claw-free graph of clique number at most k, a neighborhood has no independent triple and no k-clique, so degrees are at most R(3,k)-1 for k>=2. For k=1 the graph is edgeless.

This extends the existence part of Jerrum and Patel's Theorem 6 beyond graphs with simplicial cliques in every component. It does not assert their full parabola for all claw-free graphs.

## Notation and local facts

Write Z(H) for the partition function of any induced subgraph H with inherited fugacities. A clique K of H is simplicial if each x in K has its neighbors outside K forming a clique. Include the empty clique as a harmless case. We will prove simultaneously for every induced subgraph H:

    (A) Z(H) != 0;
    (B) if K is a simplicial clique of H, then Q(H,K)=Z(H)/Z(H-K)
        satisfies Re Q >= 1/2 and |arg Q| <= pi/6.

For each fugacity use the decomposition lambda_x=a_x+e_x, with a_x=max(Re lambda_x,0)>=0 and |e_x|<eta. This is possible by the definition of F_Delta.

Two elementary facts will be used. First, if H is an induced subgraph of a claw-free graph, an external vertex x has a clique of neighbors K in H, and x has no other neighbors in H, then K is simplicial in H: for each y in K, two nonadjacent neighbors of y outside K would, together with x, be the three leaves of a claw centered at y. Second, intersection of a simplicial clique with an induced subgraph remains a simplicial clique there. The closed cone C_theta={z: Re z>=0, |Im z|<=tan(theta) Re z} is convex, and reciprocal of any nonzero member of C_theta is again in C_theta for theta<pi/2.

## Simultaneous induction

The empty graph has Z=1 and Q=1. Suppose the statements hold for all smaller graphs than H, which has at least one vertex.

### Step 1: nonvanishing without an initial simplicial clique

Choose any vertex v. Put L=N_H(v), H_0=H-N_H[v]. Since H is claw-free, an independent set in L has at most two vertices.

For each i in L put K_i=N_H(i) intersect V(H_0). The set K_i is a clique: two nonadjacent vertices there would be two leaves of an induced claw at i, with v as the third. The first local fact shows K_i is simplicial in H_0. Define

    q_i=Z(H_0)/Z(H_0-K_i).

For each nonadjacent pair {i,j} in L put

    q_{j|i}=Z(H_0-K_i)/Z(H_0-(K_i union K_j)).

Here K_j minus K_i is a simplicial clique in H_0-K_i. By induction all these ratios are nonzero and satisfy (B). We have the exact symmetric identity

    q_i q_{j|i}=q_j q_{i|j}.

Grouping independent sets of H-v by their intersection with L gives

    Q := Z(H-v)/Z(H_0)
       = 1 + sum_{i in L} lambda_i/q_i
           + sum_{unordered nonadjacent {i,j} in L}
                   lambda_i lambda_j/(q_i q_{j|i}).

Let x_i=a_i/q_i. Then x_i lies in C_(pi/6), so Re x_i >= cos(pi/6)|x_i|. Also |1/q_i|<=2 and |1/q_{j|i}|<=2.

The real part of each main quadratic term a_i a_j/(q_i q_{j|i}) is nonnegative, because its argument lies in [-pi/3,pi/3] (or the term is zero). The cross-error terms obey

    |a_i e_j/(q_i q_{j|i})| <= 2 eta |x_i|,
    |e_i a_j/(q_i q_{j|i})| <= 2 eta |x_j|,

where the second inequality uses the symmetric identity. The double-error term has modulus <=4 eta^2. The singleton error e_i/q_i has modulus <=2 eta.

Set d=|L|<=Delta. Each vertex occurs in at most d-1 unordered nonadjacent pairs, and their number is at most d(d-1)/2. Thus

    Re Q >= 1-2 eta d-2 eta^2 d(d-1)
              + [cos(pi/6)-2 eta(d-1)] sum_i |x_i|,

where for d=0 the sum vanishes. Since 2 eta d<1/2 and 2 eta^2 d(d-1)<1/8 for d>=1, the coefficient of the sum is positive and Re Q>3/8. For d=0 Q=1 directly. Finally

    Z(H)=Z(H-v)+lambda_v Z(H_0)=Z(H_0)(Q+lambda_v).

We have Re lambda_v > -eta >= -1/4, so Re(Q+lambda_v)>1/8. Induction gives Z(H_0)!=0, proving (A).

### Step 2: propagate the simplicial-clique ratio invariant

Let K be a nonempty simplicial clique of H, H_1=H-K. Since K is a clique, independent sets meet it in at most one vertex. For each i in K, its outside neighborhood K'_i=N_H(i) intersect V(H_1) is a clique by simpliciality, and the first local fact gives that it is simplicial in H_1. Induction yields q'_i=Q(H_1,K'_i) in C_(pi/6) with Re q'_i>=1/2. Then

    Q(H,K)=1+sum_{i in K} lambda_i/q'_i
          = (1+sum_i e_i/q'_i) + sum_i a_i/q'_i.

All positive-part terms are in C_(pi/6). The combined error in the first parentheses has modulus <=2 eta |K|<=2 eta(Delta+1)=1/2. The closed disk of radius 1/2 about 1 lies in C_(pi/6): its distance from the origin rays at angles ±pi/6 is exactly sin(pi/6)=1/2. Also its real part is at least 1/2. By cone convexity and nonnegative real parts, the entire sum lies in the same cone with Re>=1/2. The empty-clique ratio is 1. This proves (B) and closes the induction.

## Consequences and review checklist

- Arbitrarily large heterogeneous fugacities are allowed, including values arbitrarily close to zero and slightly negative/complex values inside the fixed-width tube.
- No graph-wide simplicial clique is required. The initial neighborhood may be non-clique and its independent pairs are handled by charging mixed errors to the singleton terms using exact denominator symmetry.
- The strip/tube width is explicit and independent of graph order and the magnitudes of other fugacities.
- A bound on clique number suffices by the Ramsey argument above.
- The original basic existence question is completely answered at candidate level; the stronger possibility of a parabolic multivariate region for all claw-free graphs remains unclaimed.

Check the two local simplicial-clique facts, the simultaneous induction (especially Step 1 before Step 2), the symmetric identity, and all numerical inequalities. No computation is needed. See ../resources/source.md for source and provisional priority scope.

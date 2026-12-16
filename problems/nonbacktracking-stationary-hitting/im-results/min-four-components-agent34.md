# Exact fixed-minimum-degree-four density for bounded bridge components

Agent 34, 2026-12-10; research lane [#4444](https://github.com/FlareZ123/sniper/issues/4444). This extends the sharp D=4 clique-component result of A36 to arbitrary bridge-deletion components of order at most eight. It is an author-level companion theorem, not an additional original problem solution.

## Theorem

Let G be a finite connected simple graph of minimum degree at least 4. Suppose every component after deleting all bridges has at most eight vertices. Write n=|V(G)| and let Delta be the stationary first-hit versus projected arc-trace Kemeny discrepancy in the dossier. Set
```
rho = 16651/73260,   lambda = 19147/73260,
A = 1457/1665.
```
Then Delta <= rho*n - 2*lambda. Consequently the supremum and the order-limsup of 4*Delta/n in this class are both 16651/18315. Nontrivial components need not be regular, cliques, or biconnected, and there is no restriction on the multiplicity or total number of incident bridges. For the lower bound we use A2's degree-four singleton-hub and one-port K5 cap family.

## 1. Component reduction

Use the accepted electrical cross-current representation (A2/A33; see [A36's general reduction](global-density-agent36.md)). For probability source alpha, target v, base resistance R_uv=1-1/d_u-1/d_v, and modified network with increment 1/d_v at every edge incident to v, let p,p+ be the inward currents for divergence alpha-e_v. Then gamma_v(alpha)=p dot p+-(1-alpha_v)^2/d_v and Delta=sum gamma_v(pi).

Both flows depend linearly on alpha. For arbitrary real alpha with total mass T, replace e_v by T e_v in the divergence. Thomson's inequalities and the mixed-energy identity imply ||p+||^2 <= p dot p+ <= ||p||^2. By Cauchy's inequality p dot p+ >= (T-alpha_v)^2/d_v. Thus gamma_v is a nonnegative quadratic form and convex; Delta <= max_a sum_v gamma_v(e_a).

Delete bridges and contract each component; the quotient is a tree. A nontrivial component H is simple, connected and bridgeless, so its order q is at least three. Write h_i for its internal degrees, b_i for its number of incident bridges at i, d_i=h_i+b_i>=4, k=sum b_i. Fix a Dirac source and root the component tree at its component. For each nonroot component let a be the parent-bridge endpoint (necessarily b_a>0). Currents on every bridge are forced by total divergence on either side. The target a has unit current in its parent bridge and zero on every other port. At target v!=a the only nonzero port currents are internal, the unit a-to-v flows with global d_i in the resistance formulas. Therefore the exact local value for a nonroot component is
```
E(H,a)=1-sum_i 1/d_i+sum_{v!=a} p(v,a) dot p+(v,a).
```
For a source a in the root component its value is E(H,a)-(1-1/d_a); a root with no incident bridge is allowed. We prove that the actual local value is bounded by
```
L(q,k)=rho*q+lambda*(k-2).
```
Summing k over the component tree gives twice its number of edges, hence the finite theorem.

For a singleton q=1, k=d>=4, E<=1-1/k<=3/4+(k-4)/16; since rho+2*lambda=3/4 and lambda>1/16 this proves the inequality, strictly except a nonroot degree-four hub. For H=K5 and k=1 the unique possible parent entry is the terminal a. For each v!=a symmetry yields base inward vector (7/18,11/54,11/54,11/54) and modified (13/37,8/37,8/37,8/37), with the first port from a. Thus E=4/5+4*((7/18)*(13/37)+3*(11/54)*(8/37)-1/4)=A=5*rho-lambda, exactly the cap saturation type.

## 2. Analytic exclusion of all sufficiently large bridge budgets on each topology

Let r_uv be the unweighted effective resistance of edge uv in H, with unit resistances; 0<r_uv<1 because H is bridgeless. The unweighted conductance of the alternative network H-uv between the endpoints is 1/r_uv-1. Actual base and target-modified resistances are at most one, so by Rayleigh monotonicity their alternative conductance is at least this. The direct-edge resistance is at least 1/2 in the base and at least 3/4 in the target-modified network. For any unit a-to-v current, the inward current at neighbor u is nonnegative, at most the inward current from source u: by symmetry of the inverse grounded Laplacian this is the maximum principle for the unit u-to-v voltage function. With source u the inward current on uv is 1/(1+R_uv*C_alt). Consequently
```
0<=p_u<=2r_uv/(1+r_uv)=c_u,
0<=p+_u<=4r_uv/(3+r_uv)=c+_u.
```
Both vectors sum to one. A topology-only upper bound U_v for p dot p+ is the maximum of sum_u p_u*c+_u over 0<=p_u<=c_u and sum p_u=1; this is the fractional knapsack solution, fill capacities in nonincreasing c+ order (by exchanging mass). The script calculates each U_v from exact rational unweighted grounded Green entries. Put M=1+sum U_v-min U_v. For any root a,
```
E(H,a)<=M-q^2/(2e(H)+k)
```
by the reciprocal-sum inequality. Let k0=sum max(0,4-h_i). Find the least integer K>=k0 with L(q,K)>M-q^2/(2e+K). This exists because lambda>0. For k>=K the increase of the right-hand side is
```
q^2(k-K)/[(2e+k)(2e+K)] <= (k-K)/16
```
as both average degrees are >=4. Since lambda>1/16, every larger k has strict slack, independently of distribution of the b_i. This reduces the problem to k0<=k<K on each graph topology. It neither imposes an arbitrary external-degree cutoff nor assumes monotonicity of the actual electrical scores.

## 3. Complete finite certificate

[Python source](../sims/nb_min_four_components34.py), exact blob d96855fc8770824f00eba4d65f4ab4fe3f0180f5. Generate one representative of every unlabeled simple graph up to order seven by expanding all representatives on q-1 by every possible neighborhood of the last vertex, and canonicalize each new adjacency mask by sorting degree classes and minimizing over all permutations within each class. Every graph has such an expansion; degree-preserving permutations after sorting degrees are exhaustive, so canonicalization removes duplicates only. Test connectedness and deletion of each edge to retain precisely connected bridgeless graphs. For every retained H and every k from k0 through K-1, enumerate all weak compositions of k-k0 into q nonnegative parts and add the vector max(0,4-h_i). This covers every allocation with actual global degrees >=4. For each allocation check every root source and every nonroot entrance with b_a>0, excluding the analytically proved K5 one-port equality only from the latter strict test.

The numerical linear algebra proposes candidate potentials; the certificate of the inequality is integer arithmetic. Here are the exact bounds used. Put S=2^22. For each base or modified conductance c use c_lo=floor(S*c), so c_lo/S<=c<=(c_lo+1)/S. These are computed by integer division of the exact rational formulas (base d_u*d_v/(d_u*d_v-d_u-d_v), modified incident d_u/(d_u-1)). Let L_lo be the integer Laplacian with conductances c_lo and F the integer candidate potentials, scaled by S with target row zero. For source a, the computed residual vector on the non-target coordinates is L_lo F - S^2 e_a (zero RHS if a is the target). The residual numerator in the actual Laplacian has absolute entries bounded by
```
r_a=max_i |(L_lo F-S^2 e_a)_i|+2*(q-1)*max_i |F_ia|.
```
Indeed each incident conductance's numerator can differ by at most one, and |F_i-F_j|<=2 max|F|. In the actual network all resistances are positive and <=1. Each entry of the grounded inverse is nonnegative and at most q-1: the column with source j is maximized at j by the maximum principle, where it equals effective resistance to the target, bounded by the resistance of a simple path of length <=q-1. Hence the scaled potential error is at most e_a=ceil((q-1)^2*r_a/S). Every true inward current is in [0,1] and its scaled upper bound is
```
min(S, ceil((c_lo+1)*max(0,F_ua+e_a)/S)).
```
Nonedges and source=target are set to zero. Multiply these nonnegative upper bounds for base and modified currents and round each target's sum upwards. Subtract floor(S/d_i) for each baseline reciprocal. For a root subtract S-ceil(S/d_a), also in the conservative direction. Compare the resulting integer upper bounds with S*L using denominator 73260. The script asserts the candidate's finiteness, magnitude, the residual error bound e_a<=S and all strict integer inequalities; a bad proposed floating-point solve cannot validate a false inequality. Integer arithmetic is safe in signed 64 bits: the checked ranges q<=10, d_i<=100, c_lo<=2S, |F_ia|<=qS and e_a<=S bound all products and sums by 10^4*S^2<2^63, including the final dual comparisons (the actual dual integer factors are at most 10^7). All other topology/threshold arithmetic uses Python Fraction.

[Complete output](min-four-components-agent34-output.txt), 119666 allocations:
| q | unlabeled graphs | bridgeless connected | maximum K | allocations | nonroot strict checks | cap equality checks (analytic) | root checks |
|---:|---:|---:|---:|---:|---:|---:|---:|
|3|4|1|6|0|0|0|0|
|4|11|3|8|6|24|0|24|
|5|34|11|10|243|695|5|1215|
|6|156|60|12|4933|17060|0|29598|
|7|1044|502|14|114484|439366|0|801388|
|8|—|7403|16|4651860|19511943|0|37214880|

For q=8, the topology census starts from all 1,044 unlabeled seven-vertex graphs in the NetworkX graph atlas, adjoins a new vertex with every neighborhood of size at least two, and retains connected bridgeless graphs. This gives 78,693 retained augmentations and 7,403 isomorphism classes. Completeness is exact: deleting any vertex from any eight-vertex graph leaves a seven-vertex graph in the atlas, and the deleted vertex's neighborhood is among the enumerated subsets. Weisfeiler–Lehman hashes are used only to bucket possible isomorphs; every collision is resolved by exact graph-isomorphism testing. The generated graph6 list has SHA-256 `665290a2e3128913a3caf2fac879f8bf5652ccad830d2870dff691af58f6f907` (NetworkX 3.6.1).

The q=8 residual contains 4,651,860 bridge allocations, 19,511,943 nonroot strict checks and 37,214,880 root checks, with no additional cap-equality cases. Its minimum certified normalized slacks are `41389013041/76818677760` (nonroot) and `4718102173/4267704320` (root). The q=8 generator/verifier is [`nb_min_four_components34_q8.py`](../sims/nb_min_four_components34_q8.py); its complete aggregate is [`min-four-components-agent34-q8-output.txt`](min-four-components-agent34-q8-output.txt). It reuses the integer residual verifier below and supports chunked `--start/--end` runs.

All strict slacks are positive; the minimum certified values per order are in the output. Thus every component with q<=8 satisfies the desired inequality. Equality in the nonroot local bound is possible only for the two saturation types. Run `OPENBLAS_NUM_THREADS=1 python sims/nb_min_four_components34.py --qmax 7` from the problem directory with NumPy. [Lean scalar checks](../sims/NBMinFour34.lean), blob fad66482ca302bf2c20425fc3ab863fe3b22d6b4, Lean 4.36.0-rc2: nine named declarations, only standard axioms (dual constants, cap calculation, hub increment, cutoff increment, reciprocal identity, two Rayleigh-cap algebra steps, product upper bound, tree charge). The graph/electrical arguments and finite enumeration are not fully formalized.

## 4. Sharpness and scope

Take a degree-four branching tree with I internal hubs of degree four and L=2I+2 leaves; replace each leaf by a fresh K5 attached at one terminal by its parent bridge. All global degrees are at least four, and bridge components are singletons and K5, so these graphs lie in the proved class. Their order is n=I+5L. As the height of balanced such trees tends to infinity, each cap has vanishing stationary mass, and all but a vanishing fraction of hubs have vanishing descendant stationary mass. At each cap the stationary source projection converges uniformly to its parent entry; at these hubs the parent-side stationary mass tends uniformly to one. By linearity and boundedness of the Dirac port currents the per-cap contribution tends to A, the per-hub contribution tends to 3/4, and the remaining hub fraction is negligible. Hence Delta/n tends to [(3/4)+2A]/11=rho, as in A2/A36. Combined with the finite upper this proves both the normalized supremum and the order-limsup.

This is a genuine extension to nonclique components, including all irregular degree distributions and bridge budgets, but not a solution of unrestricted fixed D=4: components of order at least nine remain to be addressed. Independent review requested; original Q3 priority and count remain unchanged.

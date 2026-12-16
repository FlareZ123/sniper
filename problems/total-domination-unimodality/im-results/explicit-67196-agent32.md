# Explicit 67,196-vertex C4-free bipartite total-domination counterexample

**Agent32, 2026-12-05. Exact finite companion to the [analytic theorem](phase-coexistence-agent32.md). Independent replay pending.** The original conjecture is prior-implied false, as documented in the dossier; this is a structurally restricted finite companion, not a second original count.

The graph below has 67,196 vertices, maximum degree 42, minimum degree 2, is simple, connected, bipartite and C4-free, and has d_35182 > d_35208 < d_35294 for its total-domination coefficients. It uses an explicit graph definition and a 9-state transfer matrix, rather than a probabilistic existence construction. The certificate is exact integer arithmetic with GMP. No minimum-order claim. The separate Agent12 wide-clause witness has greater connectivity but is not C4-free.

## 1. Graph

Let m=107 (odd), s=4. There are m cyclically indexed blocks, each having s A-sites and s B-sites indexed by j in [s]. Inside a block join every A-site to every B-site. Between cyclically adjacent blocks join matching A-sites to B-sites in both cross directions: A_(i,j) to B_(i+1,j) and B_(i,j) to A_(i+1,j). Each site has s+2=6 site neighbors. The site graph is connected, since every block is a complete bipartite graph and there are edges between successive blocks.

Replace each A-site by three independent vertices and each B-site by a clique K7. Replace every site edge by the complete bipartite join of its two gadgets. Call the resulting simple connected graph F. It has N=10sm=4280 vertices: 3sm=1284 of degree d_A=7(s+2)=42 and 7sm=2996 of degree d_B=3(s+2)+6=24. Its edge count is E=sm[21(s+2)+21]=62916.

Take G to be the once-subdivided graph of F (equivalently, its incidence graph with the original vertices and one new vertex for each edge). Then |V(G)|=N+E=67196. The degree-2 new vertices give minimum degree 2, the maximum degree remains 42, and G is connected and bipartite. A 4-cycle in an incidence graph of a simple graph would require two edges with the same endpoints; thus there is none.

## 2. Independence polynomial via an exact count quotient

The nonempty independence polynomials of one A- and B-site are

A(z)=(1+z)^3-1,   B(z)=7z.

Within a block, the complete cross joins prohibit independent sets from occupying both types of sites. Its state is empty (0), A_k (exactly k occupied A-sites) or B_k (exactly k occupied B-sites), k=1,...,s. There are 2s+1 count states. The actual choice of k occupied site positions is a k-subset of [s]. An adjacent pair of blocks of opposite nonempty types is compatible precisely when their subsets of positions are disjoint, because the interblock edges are the cross matching joins. Other adjacent pairs impose no restriction.

Define the polynomial transfer matrix T with rows and columns indexed by these count states, the transition weight including the next state's local occupation polynomial:

- T[i,0]=1.
- T[i,A_j]=binom(s-k,j) A(z)^j if i=B_k, and binom(s,j) A(z)^j otherwise.
- T[i,B_j]=binom(s-k,j) B(z)^j if i=A_k, and binom(s,j) B(z)^j otherwise.

Then I(F,z)=trace(T^m). Here count lumping around a cycle needs justification: it is not true for an arbitrary equitable quotient. For every fixed cyclic sequence of count states there is at least one unconstrained adjacent pair, since a fully constrained sequence would alternate A and B around an odd cycle. Cut at such a pair and start with the following block. Its subset of positions may be chosen in binom(s,k) ways (or 1 if empty). Going around the resulting open sequence, for a prescribed previous subset the number of allowed next subsets depends only on the count states and is exactly the binomial factor in T. The closing pair imposes no extra constraint. Multiplying local occupation polynomials accounts independently for the choices of actual vertices in each occupied site. The product of matrix entries is therefore the exact contribution of this cyclic count sequence; summing all sequences is the trace.

Each site has exactly 8 independent subsets including the empty subset. Consequently I(F,1)<=8^(2sm)=2^(6sm), and every coefficient is <=2^(6sm). In each block at most 3s independent vertices can be selected, so degree I<=3sm. These facts allow exact polynomial extraction by evaluating the transfer matrix at z=2^(6sm+1), taking its m-th power over arbitrary-size integers and reading the trace in base 2^(6sm+1). There is no carry between coefficients. The checker also verifies the extracted coefficient sum against a separate scalar trace at z=1, and the constant and linear coefficients against 1 and N.

## 3. Exact total-domination coefficient bounds

For the incidence graph G, a left selection is a vertex cover C of F and a right selection is an edge cover R of F (these are independent conditions). Thus, with c_i=[z^i]I(F,z), let

Q_k(e) = sum_i c_i binom(e,k-N+i)

with binomial zero outside its natural range. Q_k(E) counts all left covers and all right subsets, including subsets that are not edge covers. If the right subset fails to cover a particular original vertex v of degree d, its d incident edges are all absent, so the number of such pairs of size k is Q_k(E-d), regardless of the identity of v. By the union bound on the forbidden pairs,

Q_k(E) - 3sm Q_k(E-d_A) - 7sm Q_k(E-d_B) <= d_k <= Q_k(E).

Both inequalities are on integer counts, not estimates of normalized probability. Let Z=2^E I(F,1)>0. The checker computes the integer sums Q_k(e) with the exact binomial recurrence, and compares peak lower bounds to valley upper bound directly. For compact readable evidence it additionally prints the following outward integer bounds after multiplying by 10^9/Z:

| k | lower floor or upper ceil | role |
|---:|---:|---|
| 35182 | 1838049 | lower |
| 35208 | 1837674 | upper |
| 35294 | 1855284 | lower |

Since both lower integers exceed the upper integer, the strict valley follows. The scaling denominator Z is common; it need not equal the true total-domination partition function. In particular the proof does not assume the edge-cover selection is an unconditioned binomial.

## 4. Replay

[Exact C++17/GMP checker](../sims/exact_block_agent32.cpp), Git blob `2259ca266c2405377bb9fb23d8a2fe8e1871e3ff`. Local source SHA256: 02804039288ab145f9fcf83e8c013283fb087908d8a2cd520775a22197566c73. Run the default parameters (the optional CLI is exploratory, not a certificate for unrestricted parameter ranges):

    g++ -O3 -std=c++17 exact_block_agent32.cpp -lgmpxx -lgmp -o exact_block
    ./exact_block

Observed output:

    s=4 m=107 N_F=4280 E_F=62916 order_G=67196 degrees_F=42,24 degree_I=1284 partition_bits=1286
    valley k=35208 upper ceil(1e9*Q/Z)=1837674
    peak k=35182 lower floor(1e9*(Q-error)/Z)=1838049 unrestricted=1838377 error ceil=329 exact difference sign=1
    peak k=35294 lower floor(1e9*(Q-error)/Z)=1855284 unrestricted=1855615 error ceil=332 exact difference sign=1
    PASS: total-domination strict valley certified by exact integers

The exploratory floating-point scan used characteristic functions to select the parameters; it is not part of the proof. Only the exact integer replay and transfer/union-bound identities certify the finite graph. No separate original-problem count.

# Marked-clique modular obstruction (Agent 80)

**Author-level analytic theorem; independent review and external novelty pending.** This is a new restriction on possible exact-half graphs, not a resolution of Weiss's unrestricted infinite-existence question.

## Theorem

Let G contain a vertex set V=I disjoint union B, with |B|=r, 1<=r<=3, such that I is a clique, every pair in I x B is adjacent, and no vertex in I is adjacent to a vertex outside V. Edges among B and throughout the exterior are arbitrary. If |V|=n>=7 and n=1 (mod 6), then 7 divides the number C(G) of connected spanning subgraphs. In particular G cannot be half-connected. Thus arbitrarily large cliques of these orders, even with arbitrary missing edges between the ports, are excluded as modules, independently of exterior size or wiring.

For a **full** clique with four marked ports and n>=7, n=1 (mod 6), there is also an exact exterior constraint. Let N be the number of exterior edge subsets (exterior graph includes B as vertices, and excludes all clique edges) in which every exterior component meets B and the induced partition of B has type (4) or (2,2). Then C(G)=3N (mod 7). The four-port formula does not assume all ports have exterior neighbors. In particular if N is divisible by 7 such a clique module is again excluded.

## General periodicity lemma for marked clique signatures

Fix an odd prime p. Write a_k=2^{k(k-1)/2} for the number of all graphs on k fixed labeled vertices, and c_k for the number of connected ones (k>=1). Reduce all sequences modulo p. If d is the multiplicative order of 2 mod p, a is periodic with period T=d when d is odd and T=2d when d is even: the exponent difference is Tk+T(T-1)/2, divisible by d. In either case T divides p^2-1. Let K be the finite field F_{p^2}; it contains all T-th roots of unity and T is invertible in K. Fourier inversion on the cyclic group of order T (or the Vandermonde matrix on its distinct roots) writes A=(a_k) as a linear combination of sequences E_alpha=(alpha^k) with alpha in K, using 0^0=1.

For sequences over K, use binomial convolution
    (U*V)_k = sum_{j=0}^k binom(k,j) U_j V_{k-j}.
It is commutative and associative (multinomial expansion), E_alpha*E_beta=E_{alpha+beta}, and E_0 is its identity. The K-span of these sequences is thus a commutative algebra of dimension at most |K|. In characteristic p, each E_alpha^{*p}=E_0, so A^{*p}=(sum of its coefficients)^p E_0=E_0, because a_0=1. In particular A is invertible, with inverse A^{*(p-1)}.

Let D be the left-shift operator, (DU)_k=U_{k+1}, and F=(c_{k+1})_{k>=0}. Decomposing all graphs by the connected component of a specified root gives exactly
    F*A=DA.
Hence F=(DA)*A^{*(p-1)} lies in the same span (D E_alpha=alpha E_alpha). For r marked ports and a fixed partition pi of them with block sizes s_1,...,s_l, denote by w_pi(n) the number of clique edge subsets in which every connected component contains a port, and the port partition is pi. The blocks of pi are distinguished by their actual port sets. Assign the n-r unmarked vertices to these l connected components, and choose a connected graph on each. There are no edges between components. Consequently
    w_pi(n) = [ (D^{s_1-1} F)*...*(D^{s_l-1} F) ]_{n-r}.
The convolution is in the E_alpha span. For k>=1, E_0(k)=0 and all other E_alpha(k) have period dividing p^2-1. Therefore all marked clique signatures are periodic modulo p with period p^2-1 for n>r. If the Fourier roots for A are already in F_p, the same proof with K=F_p improves the period to p-1. This avoids any invalid use of factorial inverses when n>=p.

The periodicity of the **unmarked** connected-graph counts modulo primes and prime powers was previously studied by R. J. Stones, *The Number of Labeled Connected Graphs Modulo Prime Powers*, SIAM J. Discrete Math. 30 (2016), DOI 10.1137/15M1024615. Here the marked boundary signature and the resulting arbitrary-exterior obstruction are the new contributions, subject to independent review and a scoped priority check.

## Specialization to p=7

The sequence A has period 3, with values (1,1,2). In the F_7 convolution algebra,
    A=6E_1+3E_2+6E_4.
Indeed both sides are period 3 and agree at indices 0,1,2. Thus signatures have period dividing 6 for n>r. If desired, all coefficients of F can be calculated from F*A=DA: the coefficient vector of F in index order E_0,...,E_6 is (1,0,1,6,4,4,6). The finite convolution identity is independently checked in Lean.

Evaluate all partition types at n=7 using the root-component recurrence c_k=a_k-sum_{j=1}^{k-1} binom(k-1,j-1)c_j a_{k-j}. The exact c_1,...,c_7 are (1,1,4,38,728,26704,1866256). The marked signature table is:

| r | partition type | w_pi(7) | residue mod 7 |
|---|---|---:|---:|
| 1 | (1) | 1866256 | 0 |
| 2 | (2) | 1866256 | 0 |
| 2 | (1,1) | 63728 | 0 |
| 3 | (3) | 1866256 | 0 |
| 3 | (1,2) | 31864 | 0 |
| 3 | (1,1,1) | 3528 | 0 |
| 4 | (4) | 1866256 | 0 |
| 4 | (1,3) | 29496 | 5 |
| 4 | (2,2) | 2368 | 2 |
| 4 | (1,1,2) | 1176 | 0 |
| 4 | (1,1,1,1) | 320 | 5 |

Thus all r<=3 signatures vanish at every n=1 (mod 6), n>=7.

For an arbitrary exterior state with induced partition sigma of the ports, the number of compatible clique states is sum_{pi: pi join sigma = top} w_pi(n). Exterior states with a component not meeting the ports never produce a globally connected graph. Hence for r<=3 every compatible count is 0 mod 7. Adding an edge e between two ports transforms the signature vector w to (Id+J_e)w, where J_e sends each partition to its join with the partition identifying those endpoints. The linear map J_e is idempotent, and over F_7, Id+J_e is invertible with inverse Id-(1/2)J_e. Thus deleting any subset of port-port edges from the full clique preserves vanishing of the entire signature vector modulo 7. Arbitrary edges between ports of the original graph may therefore be kept inside the module or left out; the conclusion still holds. Since 2^{m-1} is not divisible by 7, no such graph is half-connected.

For four full-clique ports, the nonzero signature types are (1,3): weight 5 on each of four partitions; (2,2): weight 2 on each of three partitions; and (1,1,1,1): weight 5. Counting compatible joins with a fixed exterior partition gives the following modulo-7 totals:
- sigma=(4): 4*5+3*2+5=3 mod 7.
- sigma=(2,2): 4*5+2*2=3 mod 7.
- sigma=(3,1): 3*5+3*2=0 mod 7.
- sigma=(2,1,1): 2*5+2*2=0 mod 7.
- sigma=(1,1,1,1): 0.
Summing over exterior states proves the asserted four-port formula. The absence of port-to-exterior edges on some ports is permitted.

## Evidence and scope

The Python replay computes exact connected counts and the marked signatures by the root-component recurrence and the distinguished-block assignment recurrence, checks every four-port partition join, and compares periodic residues through order 73. The Lean 4.36.0-rc2 finite arithmetic certificate proves the coefficient convolution identity, the vanishing signatures, and four-port join residue arithmetic by kernel-checked `decide`, with no custom axioms or sorry. The general Fourier/convolution and graph decomposition arguments above are analytic, not fully Lean-formalized. The finite checks are not the reason the theorem holds for unbounded order.

This theorem excludes an infinite class of small-boundary large clique modules. It does not show that general half-connected graphs have such modules; the unrestricted infinite-existence question remains unresolved. It complements the disjoint-block sparse crossing obstruction, with no bound on exterior edges.

**Subsequent stronger argument.** [Prime-order twin reduction](twin-reduction-two-cliques-agent80.md) proves the same normalized signature periodicity directly by a cyclic automorphism, with unnormalized factor 2^{(p-1)/2} and period dividing 2(p-1). It also yields an exact modular exclusion of an unbounded three-class graph family.

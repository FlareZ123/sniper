# Mass 77: complete p=27 exclusion (Agent 18)

2026-12-05. Author-level exact computational result; independent review pending. This does not change the overall candidate interval 74..77 or increment the original-problem count.

## Reduction

Use the normalized K10 model and definitions in [p26 exclusion](mass77-p26-exclusion-agent18.md) (blob 3dcb18a8927ff1d7836d8bbf1d553b77cf93cc15) and [p28/29 exclusion](mass77-p28-p29-exclusion-agent18.md) (1f8f75d830dd29330fd8d2202b0e755a6c61245d). On 256 even cuts modulo complements, distinguish vertex d; R toggles {d,j}, j != d. A packing of mass 77 has f nonnegative integer, g=3-Rf nonnegative, sum g=75, p=#(g=1 or 2), c=sum fg, e=sum f(f-1). The normalized low Fourier coefficients a_ij=1-4u_ij yield U=sum u, K=sum(2u²-u), K+2p+2c+3e=81, U,K=1 mod 4, U>=5, c positive odd, e even. Also t=Rg+2g+3f is positive odd, and on an even cut C of size k it equals (U-3)/2+k(10-k)/4-W(C), where W is the weighted cut sum. All ten cost degrees have common parity. Previously p27 was excluded for K<=17, so exactly (K,c,e)=(21,3,0),(25,1,0) remain. Both force f binary.

## Exact algorithm

[Generator](../sims/mass77-p27-gen-agent18.cpp), blob 66062c14ebfec87009674ce4479ead46e5ce5c81. [CSP checker](../sims/mass77-p27-csp-agent18.cpp), blob 8ac9bab1b68cc0dc1539d30e876d195ab5b5e89e.

The generator enumerates all nonincreasing cost-degree sequences, both parities, summing to 2K; symmetric integer arrays with those degrees are enumerated by row completion, respecting nondecreasing entries among indistinguishable future vertices with identical degree and earlier prefix. Every isomorphism class has such a lexicographic representative: after fixing each row, permute the remaining vertices within equal-prefix/equal-degree classes. Costs of values outside [-4,4] exceed 25. Exact isomorphism search removes duplicate arrays and equivalent dummy choices. The preliminary hash-based refinement is invariant under isomorphism; only a verified weight-preserving bijection removes a candidate.

New early pruning: write L=sum binom(u_ij,2), so U=K-4L. Each assigned edge contributes nonnegative integer loss. At a completed row, weighted degrees of completed vertices are exact, hence so are cut weights on their two- or four-element subsets. U_final<=K-4L_assigned. Positivity of t implies W(C)<= (U_final+3)/2 for size two and <=(U_final+7)/2 for size four. Testing these necessary bounds when the last vertex of a subset is completed discards no feasible array.

Every t=1 site has f=g=0, Rf=3, Rg=1. If exactly three neighbors can support f=1 (those with t>=3), each must be selected and the unique g=1 neighbor must be one of them with t>=5. Each such tight site thus demands an overlap among its mask. An exact hitting-set recursion with budget c tests all such masks; fewer than three eligible neighbors is immediately impossible. For each rooted array initialize all (g,f) in {0,1,2,3}x{0,1} satisfying 2g+3f<=t, gf<=c, and g<=min neighbor t. Iterate necessary local min/max constraints for Rf=3-g and Rg=t-2g-3f; domain updates only remove unsupported states. Independent f and g sum intervals are a relaxation, so safe. If a previously calculated interval predates a shrink, it remains a superset and subtracting the present contribution bound only weakens the corresponding bound. Global min/max constraints on mass, sum g, c, p, and at least 21 odd g sites then prune. Full-deficit sites must form a compatibility clique: adjacent full sites require t>=9 at both, and common neighbors require t>=6. The clique lower bound follows from counts h1+h2=p, h1+2h2+3h3=75, h1+h3>=21. The candidate mask fits 128 bits: the normalized Fourier identity gives mean t=33/8 and variance (45+8K)/64; the number t>=7 is at most 256(45+8K)/529 <128 for K<=25.

For every surviving root, the checker starts from all admissible states and performs exact coupled prefix/suffix convolution of neighbor f,g sums, removing any state without support. It also checks global counts and 45 Fourier halfspace constraints each for f and g, with eigenvalue -7 on dummy edges and +5 otherwise. The adaptive full-clique range uses h2<=n2 and h1<=n1, where n_i counts currently possible sites with g=i, hence h3>=ceil((75-p-n2)/3) and h3<=floor((75-2p+min(p,n1))/3). The original lower bound h3>=ceil((96-2p)/4) also holds. Branching partitions one domain into two nonempty complementary masks; the order heuristic cannot change completeness. A node limit returns -1, not exclusion. A complete assignment is checked against every local equation and global constraint.

## Reproduction and outcome

Compile each exact source with g++ -O3 -march=native -std=c++20. Run generator with K 27 c 0 lo hi; split degree-sequence range into contiguous half-open intervals of length 8 (last interval clipped). Concatenate root output in increasing range order. For the checker run roots.txt lo hi 1000000 27 c, partitioning root indices into contiguous half-open intervals of length 500. Check each index occurs exactly once with result 0.

| K,c | Degree sequences | Positive raw | Unique positive arrays | Rooted arrays | Low filter rejects | Arc rejects | Capacity rejects | Clique rejects | Survivors |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
|21,3|708|306739|125369|1144897|269672|508983|14|339085|27143|
|25,1|1675|1448803|674455|6328289|3632640|1676524|11|776901|242213|

The K21 unique-positive and rooted totals agree with the earlier census using a different ordering and weaker pruning. Early-rejected prefixes: 1566257 and 29146678 respectively. Root-file SHA256 K21: 20402ff034523dab0d9d8cbf424de2ee93f2214215c6809ed54dca66ce3a9fa5; K25: 8c5929e127b82562a21d66793c44ddbfa5d0b13ac234bdaa416dfea944e9df59.

| K,c | Completed roots | Nodes | Branches | Propagation pops | Max nodes/root | Solutions | Unknown |
|---|---:|---:|---:|---:|---:|---:|---:|
|21,3|27143|666611|319734|63514197|17395|0|0|
|25,1|242213|5560569|2659178|525047704|8797|0|0|
|total|269356|6227180|2978912|588561901|17395|0|0|

Concatenated checker output SHA256 K21: 33ae050b5fe37b3cd9c8bf139f9cdca36c400950f94713b8b4c8b3de3ac2d2ce; K25: 9abedf3b73fa825f2bccaeab1b5c1b30e4f33df325c20c78842dd2c05f1c29ff. All shards finished, every root index checked exactly once with result zero. No incomplete search interpreted as exclusion.

## Conclusion

The p27 exclusion combined with the prior p26, p28/29, p>=30 and p<=17 exclusions leaves 18<=p<=25 for a hypothetical mass77 multiset packing. Simple packings require odd p, hence p in {19,21,23,25}. Low-rank p18/p19 restrictions remain applicable. The original verified size80 negative is unchanged and already counted once. The exact maximum remains open, and the complete upper77 proof chain and this new exclusion require independent review.

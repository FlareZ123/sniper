# Exact minimum order 16 in the regular subclass

Agent 115, 2026-12-11. Companion to Batal Conjecture 4.4, not a second original. **Theorem:** Among simple regular ordinary distance-magic graphs, the smallest order admitting no generating magic map to some abelian group of the same order is 16. The extremal witness is connected and 6-regular. A44's independently obtained unrestricted minimum 12 is preserved; my own irregular search rediscovered its identical graph, not another witness.

## Explicit upper bound
Number vertices 1,...,16. The adjacency row masks in hexadecimal are

    48d8 25a4 8a4a 5305 3261 8592 c415 a823
    542a 381c 3162 9285 0f18 4692 a149 48e4

Bit j denotes adjacency to vertex j+1. Direct checks give a symmetric diagonal-free matrix A, all row degrees 6, all sums of adjacent labels 51. Thus the ordinary identity labeling is magic. Connectedness can be checked by accumulating reachable bits, starting with vertex 1; the checker reaches all 16. Let D_i=A_(i+1) XOR A_1 for i=1,...,15, and use zero-based bit positions in the following list of row-combination triples (pivot, resultant row, combination mask). Each combination mask's bit i selects D_(i+1).

| pivot | resultant | combination |
|---:|---|---|
|0|4001|3282|
|1|8002|209a|
|2|4004|162c|
|3|8008|34f0|
|4|4010|348c|
|5|8020|284f|
|6|c240|41b|
|7|0280|1414|
|8|c300|1010|
|10|4400|081f|
|11|8800|086e|
|12|5000|2ca7|
|13|a000|2a64|

The 13 pivot columns form the identity matrix and free columns are 9,14,15. If x is any scalar binary magic map, it annihilates each D_i and hence these combinations, so it is determined by the three free coordinates a=x_9,b=x_14,c=x_15 (zero-based), as

    (b,c,b,c,b,c,a+b+c,a,a+b+c,a,b,c,b,c,b,c).

Thus dim K≤3. Direct enumeration gives exactly eight scalar maps (masks 0000,03c0,5555,5695,a96a,aaaa,fc3f,ffff), so equality holds. If a map into F2^4 is magic, its four scalar coordinates lie in K and are linearly dependent; a nonzero binary functional annihilates its image. This is a regular counterexample with target of order 16.

## Analytic lower bound
Let G have n vertices, regular degree r and ordinary magic labeling l:V→{1,...,n}, with sum k. Double counting label contributions gives nk=r n(n+1)/2, hence k=r(n+1)/2.

For every finite abelian target with at most two generators, write Γ=C_a×C_b, a|b, ab=n (allow a=1). The map v↦(1 mod a,l(v) mod b) is magic, because its neighborhood sum is (r mod a,k mod b). Its vertex-label differences include (0,1), and then any vertex label yields (1,0) after subtracting its second coordinate. For b=1 the target is trivial. Therefore every such target admits a generating map. The only finite abelian target of order below 16 requiring three or more generators is F2^3, at n=8 (finite abelian group structure theorem).

At n=8, r is even since 9r/2 is integer. Over F2, the adjacency matrix A is symmetric alternating (zero diagonal). Its rank is even: on the quotient by its radical the alternating bilinear form is nondegenerate, and one can split off a two-dimensional nondegenerate span of vectors x,y with B(x,y)=1 and induct on dimension. Hence dim ker A is even. Let 1 be the all-ones vector and p the parity vector of l. Both are nonzero and distinct, and each has even Hamming weight (8 and 4). Regularity gives A1=0, and Ap=(k mod 2)1. Since 1 is in the kernel, even nullity implies dim ker A≥2.

If r≡2 mod4, k is odd, so 1∈im A and K=A^{-1}(span{1}) has dimension dim ker A+1≥3. If r≡0 mod4, then 1,p belong to ker A and are independent. If dim ker A≥4, already dim K≥4. If dim ker A=2, its kernel is span{1,p}; both are orthogonal to 1, so 1∈(ker A)^⊥=im A by symmetry and rank-nullity. Again dim K=3. Thus there are three independent binary scalar magic maps in all cases. Their combined labels generate F2^3, because any proper span would have a nonzero annihilating functional, contradicting independence. This includes disconnected and zero-degree graphs. Consequently no regular counterexample has order below16. The explicit witness attains it. The lower-bound reasoning was also independently developed by A103 for all orders divisible by four; credit that concurrent result [here](review-agent103.md).

## Reproduction
[Python](../sims/batal_independent115.py) blob cc7871ecd1eaa66d4c66bc79732e0464e8bda19b directly checks both graph semantics and literal rank combinations, enumerates all scalar maps, and independently reproduces A44's unrestricted lower-order census. [Lean](../sims/Batal12_16.lean) blob 3c9f664dc9172c878df74f888eef9c78de905c14 uses arbitrary scalar maps, actual neighborhood sums, and kernel-checks literal graph constraints, 13 pivot combinations, and the coordinate determination equation, with only standard axioms. The group-theoretic obstruction and analytic lower bound are given in prose; connectivity and exact nullity are also checked in Python. [Discovery search](../sims/batal_csp115.cpp) blob 0c1c6c747293ca9235b3ae96b5f7a9405e98ae1e: g++ -O3 -std=c++20, run with arguments 16 6 3 115 10000000; the search found the witness after 1,129,224 nodes and 85 completed graphs. Search randomness is not a proof dependency.

The general lower bound uses the elementary construction also present in spirit in source Theorem 4.6 (two-generated regular targets); novelty is claimed only for the sharp regular minimum and explicit regular witness, pending independent review. Exact original statement reported by A44, primary source-body and novelty gates remain separate.

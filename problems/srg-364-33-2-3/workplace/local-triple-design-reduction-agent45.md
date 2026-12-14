# Local triple-design experiment for SRG(364,33,2,3)

Assume an SRG(364,33,2,3) exists and fix x. Its local graph L on N(x) is 2-regular. For every w outside N[x], the triple B_w=N(w)∩N(x) has size μ=3. There are 330 such triples; each local vertex appears in k−1−λ=30 triples.

For a pair u,v in N(x), let c_L(u,v) be their number of common neighbors in L. The number of outside vertices w for which {u,v}⊂B_w is:

- 1−c_L(u,v) when uv is an edge of L (since x and the local common neighbors account for the rest of λ=2);
- 2−c_L(u,v) when uv is not an edge of L (since x and the local common neighbors account for the rest of μ=3).

Therefore the multiset of 330 triples is a triangle decomposition of a specified multigraph on 33 vertices with pair multiplicities in {0,1,2}. This is a necessary condition, not a sufficient construction.

The script tests this local decomposition problem for a supplied cycle partition of 33. With SciPy 1.17.0 / HiGHS it finds feasible decompositions for 33, 3+30, and 4+29. In particular, the naive hope that local triangle-decomposition infeasibility immediately excludes the SRG is false for these cycle partitions. The local solutions do not glue to a global graph and do not establish existence.

Next useful direction: encode compatibility of the triple systems at adjacent vertices, or use the automorphism restrictions from Kazarina's dissertation to reduce the possible local cycle partitions.

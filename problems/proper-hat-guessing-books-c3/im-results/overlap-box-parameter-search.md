# Bounded exact search of one-overlap box parameters

**Classification:** reproducible finite parameter search; not a global optimality theorem.

The search enumerates every nondecreasing support-size vector (2\le m_1\le\cdots\le m_k\le k+3), every pair of coordinate supports that may intersect, and every intersection size (0\le t\le\min(m_r,m_s)). It evaluates the exact product, projection cardinalities, Hall deficiency, support size, and cost for the full product with equal shared-endpoint tuples deleted. All arithmetic is integer-exact in the searched range.

## k=3

- Size vectors: 35
- Parameter cases: 385
- Best positive-deficiency construction: `{"k":3,"sizes":[3,3,4],"sharedPair":[1,3],"overlap":1,"tuples":33,"deficiency":1,"support":9,"cost":42,"baseProduct":36}`

## k=4

- Size vectors: 126
- Parameter cases: 2898
- Best positive-deficiency construction: `{"k":4,"sizes":[4,4,4,5],"sharedPair":[1,2],"overlap":1,"tuples":300,"deficiency":5,"support":16,"cost":316,"baseProduct":320}`

## k=5

- Size vectors: 462
- Parameter cases: 18942
- Best positive-deficiency construction: `{"k":5,"sizes":[4,5,5,6,6],"sharedPair":[2,4],"overlap":1,"tuples":3480,"deficiency":14,"support":25,"cost":3505,"baseProduct":3600}`

## k=6

- Size vectors: 1716
- Parameter cases: 113256
- Best positive-deficiency construction: `{"k":6,"sizes":[5,6,6,6,7,7],"sharedPair":[5,6],"overlap":2,"tuples":50760,"deficiency":108,"support":35,"cost":50795,"baseProduct":52920}`

## k=7

- Size vectors: 6435
- Parameter cases: 637065
- Best positive-deficiency construction: `{"k":7,"sizes":[6,7,7,7,7,7,9],"sharedPair":[1,2],"overlap":1,"tuples":885969,"deficiency":343,"support":49,"cost":886018,"baseProduct":907578}`

## k=8

- Size vectors: 24310
- Parameter cases: 3427710
- Best positive-deficiency construction: `{"k":8,"sizes":[7,7,8,8,8,9,9,9],"sharedPair":[6,7],"overlap":2,"tuples":17837568,"deficiency":5824,"support":63,"cost":17837631,"baseProduct":18289152}`

The results are optimal only within the stated parameter domain. They do not rule out smaller witnesses that are not full products with a single shared pair of coordinate supports. Reproduce with `node problems/proper-hat-guessing-books-c3/sims/overlap_box_parameter_search.js`.

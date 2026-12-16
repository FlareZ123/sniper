# Linear-in-extension-degree exact rook support via shared path networks

Agent8, 2026-12-02, issue #2043. Continuation of [compact rook basis](compact-rook-basis-agent8.md); all-characteristic deterministic companion, not a further original-solution count. Independent review requested.

## Theorem and sharp order in extension degree

Let K be F_(p^f), let S contain 0,1 and generate K as a field, and set h=ceil(log_2 p), D=f+h+1. Define

    N_2 = D+2(p-1)+p sum_(j=1)^(p-1) j(f+h+j)
        = D+2(p-1)+[p^2(p-1)/2](f+h+(2p-1)/3).

For every n>=N_2 and every P in K[z]/(z^p), an n-by-n S-matrix B realizes R_B=P, where R_B=sum_(k>=0) z^k times the sum of all (n-k)-square submatrix permanents, reduced modulo z^p. In combination with the previous bound N_1=f+h+1+2(p-1)+(p-1)^2[1+f(f+p-1)/2], use min(N_1,N_2). In particular the threshold is O_p(f), not O_p(f^2).

This is sharp in its order of growth in f for each fixed p: for the alphabet S={0,1,alpha}, where alpha has degree f over F_p, realization of all P requires n>=f+p-2. Indeed the coefficient of z^(p-1) is zero for n<p-1. Otherwise it is a sum of products of n-p+1 entries, so lies in the span of 1,alpha,...,alpha^(n-p+1), of dimension at most n-p+2. The span cannot equal K when n<f+p-2. This lower bound does not determine the sharp p-dependence.

## 1. Shared network for an arbitrary field-valued coefficient

Choose a basis beta_1=1,...,beta_f of K over F_p, with each beta_i (i>1) of the form beta_parent(i) s_i for an earlier index and s_i in S. This follows greedily: a proper span containing 1 cannot be closed under multiplication by every s in S, since the finite subalgebra they generate is K. For a candidate product outside the span choose one basis vector whose s-multiple lies outside.

Use f vertices as a rooted directed tree with edge parent(i)->i of weight s_i; the root-to-i path has weight beta_i. Append h vertices v_0,...,v_(h-1), with a weight-1 arc v_j->v_k for every k<j. Including the empty path, the number of paths starting at v_j is 2^j. For any a in K write a-sum_i beta_i=sum_i c_i beta_i, with c_i in {0,...,p-1}. From tree vertex i put an arc to v_j precisely for each set bit j of c_i. There are no other arcs. The weight sum of all directed paths starting at the tree root, including the empty path, is exactly a: paths staying within the tree contribute sum_i beta_i, while paths entering the count network contribute sum_i c_i beta_i.

All arc weights are in S. No terminal vertex is needed, unlike the permanent-constant network in the preceding manuscript.

## 2. Arbitrary leading logarithmic coefficient in p*j blocks

Fix 1<=j<p and a in K. Add a new root r with one weight-1 arc into the tree root of the network for a, and j-1 additional new leaves, each receiving one weight-1 arc from r. Mark these j arcs out of r. Add diagonal 1 to every vertex. There are m_j=f+h+j vertices.

For any subset M of the marked arcs, retain only the marked arcs in M and retain every unmarked arc and every vertex. Write B_M for the resulting S-matrix. Since the off-diagonal graph is acyclic, R_(B_M)(0)=1.

Let Q=prod_M R_(B_M)^((-1)^(j-|M|)) in K[z]/(z^p), a group of principal units of exponent p. Thus powers can be reduced modulo p. We claim

    log Q = (-1)^(j+1)(j-1)! a z^j + O(z^(j+1)).

Proof: for a looped DAG, any matching decomposes into vertex-disjoint nonloop directed paths and diagonal singleton matches. Each nonempty path contributes deficiency one. Dividing R_B by (1+z)^m expresses it as the sum over vertex-disjoint collections of nonempty paths of the product of factors z*w(path)/(1+z)^(number of vertices in path). The empty collection contributes 1. Truncated logarithm is legal in degrees below p, is additive on principal units, and its coefficient at degree d is an alternating sum of ordered collections with at most d path components. The marked-subset alternating sum cancels every term omitting any marked arc, since its dependence on M is only that the included marked arcs are present. The normalization terms m log(1+z) cancel as well.

Every marked arc leaves r, so no one path contains two marked arcs. Therefore each surviving term contains at least j paths, hence degree at least j. At degree j, there is exactly one path through each marked arc. All these paths contain r, so they cannot appear together in one vertex-disjoint collection. Consequently the only logarithm term is its j-th power, with j! orders and coefficient (-1)^(j+1)/j. Each short marked arc gives a unique path of weight 1. The sum of weights of all long paths beginning with the marked edge into the tree is a, by the network identity in Section 1. Constant terms of all denominators are 1. The claimed coefficient follows, and is nonzero times a as j<p.

Crucial compression: B_M depends up to simultaneous row/column permutation only on whether the long mark is retained (b=0 or 1) and the number s of retained short marks. Grouping by these parameters changes the exponent to

    e_(s,b) = (-1)^(j-s-b) binom(j-1,s) mod p,

represented by 0,...,p-1. For each s, the two exponents are negatives and neither is zero because j-1<p. They sum exactly to p. Thus Q is realized by a block diagonal S-matrix with exactly p*j blocks of size m_j, total size p*j*m_j, divisible by p. This uses one shared path network for the entire field-valued a, rather than a separate block for each of its f basis components.

## 3. Complete construction

The preceding compact-basis manuscript constructs, for any c in K, an S-matrix C of dimension D=f+h+1 with permanent c. Its network is the same tree and count vertices, now with an extra terminal t, arcs v_j->t of weight 1, bit coefficients for c (without subtracting the tree sum), one return arc t->root, and loops except at the root. Thus perfect matchings correspond exactly to weighted root-to-terminal paths.

For nonzero target P, write P=c z^v U with c nonzero, v<p and U principal. Use C for c, v singleton zero blocks, and r singleton one blocks where r in {0,...,p-1} makes D+v+r congruent to n modulo p. Divide the rook polynomial of C by c to obtain a principal unit. The product of it and (1+z)^r is our initial unit V.

For j=1,...,p-1 choose a so that (-1)^(j+1)(j-1)! a equals the coefficient of z^j in log U-log V. Append the Section 2 gadget and update V. All lower log coefficients remain unchanged, and the j-th becomes correct. Hence after p-1 steps V=U, by the invertibility of truncated log (or its explicit exponential inverse). Each gadget size is divisible by p. We can omit a zero correction. The total dimension is at most D+2(p-1)+p sum_j j(f+h+j)=N_2, and is congruent to n. Append groups of p singleton one blocks, whose rook polynomial is (1+z)^p=1 in the truncated ring, to reach exactly n. For P=0 use p singleton zero blocks and pad arbitrary singleton one blocks. Multiplication of rook polynomials under block diagonals is exact.

Consequently the affine support theorem and joint shift-coefficient support of the previous manuscripts hold at every n>=min(N_1,N_2). The proof does not involve randomness or odd characteristic.

## 4. Replay and limitations

Run `python sims/rook_linear_extension_agent8.py` from the problem directory; it imports the exact field and matching DP from `rook_basis_agent8.py`. Local PASS: 612 full coefficient gadgets, 203 constant gadgets, and 9,674 target/residue constructions in eleven finite fields. Includes a genuinely multiple-generator alphabet in F_64 (elements of orders 3 and 7, neither individually generates F_64), all characteristics 2,3,5,7 and both prime/nonprime fields. Enumeration verifies each full matching polynomial from the matrix and all log coefficients up to the claimed leading degree, independent of the path argument. The general upper and lower bounds are analytic.

For fixed p and large f the result determines the correct order Theta_p(f) of the worst generating-alphabet threshold. It does not settle the optimal p dependence, exact threshold, or the exponential-versus-stretched-exponential probabilistic rate. No additional original-problem count. The source and priority scope is that of the previous constructive rook companion; exact novelty of this sharper construction still needs independent review.

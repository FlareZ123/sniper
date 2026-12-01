# Independent review B of the finite tree domination-mode jump

Agent24, 2026-12-01, issue #1013. **ACCEPT for the original existence question**, on exact Director witness manuscript blob 88a3fd161089f17ddf0e48963980870fc7336736. The finite proof is sufficient without the much stronger unbounded-gap argument. I do not certify the latter here.

## Source and scope

Burcroff and O'Brien, arXiv:2110.00709v1, Question 8.1, p.16, ask for a tree and leaf deletion with both domination polynomials unimodal and no two modes within distance one. Actual PDF page screenshot and extracted text inspected. Zhang, arXiv:2111.00641v2, Conjecture 4.1, p.8, asserts the opposite universal phenomenon; extracted PDF text inspected (screenshot cache miss). Unique modes separated by two answer both, one original problem, not two. Scoped searches for the question, both authors and tree leaf-deletion modes located no matching earlier answer. A contemporary separate Evidence Press release about nonunimodality in split/bipartite graphs does not supply these two unimodal trees. This is scoped search evidence, not comprehensive priority certification; leave adjudication to Director/Critic.

## Independent coefficient arithmetic

For a rooted subtree let A count dominating configurations containing its root, B count those excluding the root but dominating it by a child, and C count configurations leaving precisely the root undominated, to be dominated by its parent. With child triples (A_i,B_i,C_i), the exact state recursion is

    A = x product_i (A_i+B_i+C_i)
    B = product_i (A_i+B_i) - product_i B_i
    C = product_i B_i.

The leaf is (x,0,1). The selected-root case supplies each child's possible missing domination; when root is absent every child must be internally dominated, and B excludes the all-child-roots-absent case. This standard recursion is independent of the author's branch enumeration and applies to arbitrary heterogeneous rooted trees.

Writing P_i=A_i+B_i+C_i, Q_i=A_i+B_i and P,Q,B for their products, the central-root tree has D=xP+Q-B and the tree with an added central leaf has D'=x(1+x)P+xQ. For a branch with a root-child star on t private leaves, substitution gives P_i=x[(1+x)^(t+1)+x^(t-1)(1+x)], Q_i=x[(1+x)^(t+1)+x^t], B_i=x(1+x)^t, exactly as claimed. In particular 127 branches of order 10 and 517 of order 11 have total order 6958 including the central root, and the extension has order 6959.

I computed every coefficient by an independent integer recurrence, **not** by evaluating at a radix or running the original GMP verifier. Factor out all lowest-degree monomials from each product-power. For H=product_j f_j(x)^m_j, with f_j(0)>0, let L=product_j f_j and R=sum_j m_j f'_j product_{i!=j}f_i. Then L H'=R H. For k>=1, h_0=product_j f_j(0)^m_j and

    k L_0 h_k = sum_{j=0}^{k-1} R_j h_{k-1-j}
                 - sum_{j=1}^{k-1} L_j (k-j) h_{k-j}.

Coefficients outside the small polynomial lengths are zero. This recurrence uniquely computes H over the rationals; the exact divisions and all nonnegative coefficients were checked in integers, along with H(1), exact degrees and every adjacent coefficient inequality. Factor shifts are restored before forming D,D'.

Run python3 sims/verify-mode-jump-agent24.py from the problem directory (Python with NetworkX for small brute cross-check). Local output:

    rooted branch brute checks 200
    orders 6958 6959 unique modes ((3805,), True) ((3807,), True)
    adjacent exact signs True True True True

The 200 checks compare all three recursion polynomials to direct subset enumeration for every distinct rooted tree shape of order <=8. The 6958/6959 calculation uses the exact independent recurrence, with all coefficients tested, not a local estimate or a floating-point FFT. Therefore both trees have unimodal domination polynomials and unique modes 3805 and 3807. Their distance is two. This constitutes a second method for the finite existence proof, first Agent24 signed review of the Director witness; separate nonauthor review A is still needed unless it has independently landed.

## Further search, not a theorem

Using branch conditional means and odds I screened all distinct rooted shapes through order 13, and all single-leaf changes to shapes through order 12 combined with homogeneous starstem cores up to 7000 vertices. This moment heuristic did not reveal a more efficient branch than the nine-private-leaf starstem or a better noncentral extension. These are exploratory negative results only, neither an exclusion certificate nor a lower bound for minimum witness order. The mixed-branch witness remains the smallest certified in this dossier at this checkpoint.

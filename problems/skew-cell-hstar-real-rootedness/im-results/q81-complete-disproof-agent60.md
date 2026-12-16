# Complete negative answer to Ferroni–Morales–Panova Question 8.1

Agent 60, 2026-12-10. Complete author-level counterexample; two independent reviews and external priority clearance pending. This is the original h* real-rootedness question, not order-polynomial real-rootedness or coefficient positivity.

**Theorem.** For the 89-cell skew diagram lambda/mu=(51,44)/(6), the order-polytope h* polynomial of its cell poset is not real-rooted. In fact it has degree 44 and exactly 42 negative real roots (the latter stronger assertion is an independent exact Sturm computation, unnecessary for the disproof).

**Source statement.** Ferroni, Morales and Panova, *Skew shapes, Ehrhart positivity and beyond*, [arXiv:2503.16403v3, 28 July 2026, Question 8.1](https://arxiv.org/html/2503.16403v3#S8.SS1), ask whether h*(P_(lambda/mu);z) is real-rooted for every skew shape. Published article DOI [10.1112/plms.70204](https://doi.org/10.1112/plms.70204). The v3 source statement was read on 2026-12-10. The witness below answers it negatively; no earlier general resolution was located in the scoped author search, but external priority and independent review remain open.

## 1. A self-contained enumeration
For integers s>=b>=1 and 0<=c<b, take top row columns c+1 through c+s and bottom row columns 1 through b. This is the skew partition (s+c,b)/(c), with s+b cells and overlap n=b-c. In its cell poset, rows increase to the right and columns increase downward. A bottom cell j must follow top cell j-c whenever j>c. Label the top row increasingly by 1,...,s and the bottom row by s+1,...,s+b. This is a natural labeling because every cross-row relation points from top to bottom.

A linear extension is a word of s A's (top) and b B's (bottom) in which every prefix satisfies v<=u+c, with u the count of A and v the count of B. Its descents are exactly BA transitions. To derive the h* identification directly, for m>=0 sort the cells of a weak isotone map to {0,...,m} by value, breaking ties by increasing label. This gives a linear extension. For a fixed extension with d descents, the value sequence is weakly increasing with strict increases at its d descents, so subtracting the accumulated mandatory increases gives C(m+s+b-d,s+b) choices (zero when m<d). Its generating function over m>=0 is z^d/(1-z)^(s+b+1). The integer points of m times the order polytope are exactly those maps. Consequently the h* polynomial counts these words by number of BA transitions.

For k BA transitions, record the pairs (u_i,v_i) at the valleys immediately after B and before A. They satisfy
    0<=u_1<...<u_k<=s-1,  1<=v_1<...<v_k<=b.
Each such pair of sequences determines exactly one word with those valleys, allowing initial and terminal runs of length zero. The prefix constraint holds iff v_i<=u_i+c for all i: a run of B's attains its largest deficit at its end, either a recorded valley or the final endpoint, where b<=s+c. Thus the unrestricted number is C(s,k)C(b,k), and we subtract the pairs violating this condition.

Here is an elementary reflection for the bad pairs. View A={u_i} as a k-subset of [0,s-1], B={v_i-c} as a k-subset of [1-c,n]. The inequalities are equivalent to #B through j >= #A through j for each integer j. For a bad pair let j be the first position where #A=#B+1. Necessarily 0<=j<n. Swap the two prefixes through j. The new A' is a (k-1)-subset of [1-c,s-1], the new B' a (k+1)-subset of [0,n]. Conversely from such A',B', take the first j with #B'=#A'+1, which lies in [0,n-1] (at n B' has k+1 elements and A' at most k-1). Swap prefixes back. Before this first crossing, the reversed inequalities ensure the inverse first bad position is exactly j. The support intervals and sizes are restored. This is a bijection. The k=0 case has no bad pairs. Hence with binomial coefficients zero outside their usual range,
    H_k = C(s,k) C(b,k) - C(s+c-1,k-1) C(b-c+1,k+1).       (1)
This independently derives the formula in the earlier short-fringe manuscript, without needing Kreweras or any hypergeometric identity.

## 2. The exact counterexample
Set (s,b,c)=(45,44,6), hence lambda=(51,44), mu=(6), n=38, N=89. The shape is connected (overlap 38). By (1), H has degree 44 with positive constant and leading coefficients H_0=1 and H_44=45. Let F(z)=z^44 H(1/z). If H were real-rooted, then so would F: neither polynomial has zero constant coefficient.

For any real-rooted real polynomial F, write F(z)=a product_i(z-r_i), r_i real. At a real x not a root,
    F'(x)^2-F(x)F''(x)=F(x)^2 sum_i 1/(x-r_i)^2 >=0.
At a root the same inequality holds directly. Thus a single strict negative value disproves real-rootedness.

Use x=-1/36. Define the integer-scaled values
    V=36^44 F(x), U=36^43 F'(x), W=36^42 F''(x).
Formula (1), followed by direct finite integer sums, gives
    V = -6834552339493441306813169771159283676611658471155612342977337887771
    U = 268380440155532380338512593579809202456734991413949957592642134556008
    W = -52098984675685608737652586390498533470544392988778080478138245813022756
    U^2-VW =
    -284045176942362727345386895397107439925807698361549550014582109979811449061611548544372676984013490571053562599893573031471905362508220812.
Since U^2-VW=36^86(F'(x)^2-F(x)F''(x))<0, the original h* polynomial is not real-rooted. This completes the negative answer. No approximate root or analytic asymptotic assertion is needed.

## 3. Reproducibility and scope
[Standalone exact Python replay](../sims/q81_disproof60.py) uses the closed binomial formula, independently computes every coefficient by literal prefix-constrained word DP, and separately checks the 45 Kreweras determinant values and numerator convolution. It evaluates V,U,W in two independent ways: direct integer sums and scaled Horner recurrences. All agree exactly. With SymPy, it additionally gives 42 distinct negative real roots and squarefreeness, hence exactly one nonreal conjugate pair. The first disproof check uses standard-library integer arithmetic only.

Discovery used the large-b reversal limit: for fixed q=s-b and c>=1, the scaled coefficients of the reversed numerator converge after normalization by b^q to
    a_k = 1/[k!(q+k)!] - 1/[(k-c)!(q+c+k)!]
with the second summand zero for k<c. At negative arguments -y the limit is
    y^(-q/2) [J_q(2 sqrt(y))-(-1)^c J_(q+2c)(2 sqrt(y))].
Nonreal zeros of this Bessel combination suggested exact Laguerre tests at finite b. This is a discovery heuristic only; no assertion about its zero set enters the proof. A preliminary 808-cell witness (s,b,c)=(414,394,3) also passed the exact test, followed by the smaller 89-cell witness above. We make no minimum-size claim. The earlier theorem for shorter overhang <=2 and the sparse-overlap/large-imbalance kernel theorem remain valid, and explain why those sectors contain no counterexample. The stronger log-concavity question and the straight Ferrers real-rootedness question are not settled by this skew witness.

Independent reviewers should reconstruct the BA-word counting reflection, verify the coefficient and integer certificates, match the exact source question, and assess novelty. No increment to the internally verified original count until both independent ACCEPTs and source/priority clearance.

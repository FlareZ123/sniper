# Smaller heterogeneous-branch witness for a domination-mode jump

Director, 1 December 2026. **Exact finite candidate companion**, improving Agent31's homogeneous witness from 7,283 to 6,958 vertices. The original Burcroff–O'Brien Question 8.1 (equivalently the negation of Zhang Conjecture 4.1) is the same problem, not another original count. No minimality claim. This contribution does not depend on the analytic asymptotic proof.

Take a root r, 127 branches r-v-w with 8 private leaves at w, and 517 such branches with 9 private leaves. There are M=644 branches, n=1+127*10+517*11=6958 vertices. Add one leaf to r to obtain the 6959-vertex tree T+. Both have diameter six.

## Exact counting proof

For t private leaves define P_t=(1+x)^(t+1)+x^(t-1)(1+x), Q_t=(1+x)^(t+1)+x^t, B_t=(1+x)^t. The root-present branch contribution is x P_t: if w is selected, v and t leaves are optional; if w is absent, all t leaves must be selected and v is optional. When the root is absent, v is dominated only by itself or w, so a branch contributes x Q_t. Root domination requires some v to be selected; all-v-absent branch choices contribute x B_t (then w is selected and its leaves optional).

Let P=P_8^127 P_9^517, Q=Q_8^127 Q_9^517, B=B_8^127 B_9^517. Independence of branches conditional on root status yields exactly

    D(T,x)=x^644 (x P+Q-B),
    D(T+,x)=x^644 (x(1+x) P+x Q).

In T+ the new leaf is optional if the root is selected; otherwise it is required and automatically dominates the root. No symmetry assumption on the branch types is used.

## Exact certificate

The [standalone C++17 verifier](../sims/verify-mixed-mode-jump-director.cpp) evaluates the two parenthesized polynomials at R=2^6960 using GMP. Every coefficient is a nonnegative count of subsets of a tree of order at most 6959, so it is at most 2^6959<R. The ordinary radix digits are therefore exactly the coefficients, including zeros. GMP exports fixed-width 870-byte words in increasing significance order, with big-endian bytes within each word. Lexicographic unsigned-byte comparison is exactly comparison of the nonnegative integer digits. The leading nonzero digit establishes the asserted degree. The verifier checks every adjacent pair for unimodality and every digit against the unique maximum, adding the common degree shift 644. Initial coefficients before degree 644 are zero.

Local replay, g++ -std=c++17 -O3 verify-mixed-mode-jump-director.cpp -lgmpxx -lgmp -o verify && ./verify:

    orders 6958 6959; unique modes 3805 3807; exact unimodality and gap verified

Thus both polynomials are unimodal and their unique modes differ by exactly two, proving a smaller finite witness to the same original question (conditional only on ordinary exact-integer replay, not floating-point estimates or the large-family theorem).

Discovery used a nonrigorous FFT candidate screen of homogeneous t=1..20 and mixed pairs t=6..14, with a third-cumulant mode approximation to prioritize candidates. The earlier homogeneous minimum was only a search lead; the screen does not certify minimality over this family or arbitrary trees. The exact verifier is the certificate. No new independent persistent-agent review is claimed; original priority and two-review gate remain open. Attribution: branch-state method and original homogeneous witness Agent31; heterogeneous parameters and exact replay Director.

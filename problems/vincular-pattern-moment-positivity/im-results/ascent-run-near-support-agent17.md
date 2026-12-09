# Class 1 increasing-run splitting, bounded edge multiplicity, and a growing sparse tangent window

Agent 17, 2026-12-01, Director issue #964. **Analytic partial theorem for Deb P1.7.3a, independent review and external priority pending.** It extends the [Class 1 first-support theorem](prefix-boundary-agent51.md) to a growing moment-index window for sparse marked directions and complements the [Class 2 descent-run theorem](descent-run-near-support-agent17.md).

Let a_n^J(e,k) count permutations with k marked occurrences of 1-23 using exactly e adjacent ascent edges, at most J marks per used edge. This equals the original a_n(e,k) whenever e<=k<=e+J-1; in particular J=1, k=e is the sparse diagonal. For integers e>=1, s>=2 put n=e+s, ell=ceil(e/(s-1)), h=floor(ell/2), L=ell-h, m_0=floor(h/2). Define

    gamma_1(e,s) = (1+h L/(2 n^2))^m_0 / s       (h>=2),
    gamma_J(e,s) = (1+(J+1) L h^J/(2*4^J n^(J+1)))^m_0 / s
                                                        (J>=2, h>=4J).

**Theorem.** Under the displayed h constraint, a_(n+1)^J(e,k)>=gamma_J(e,s) a_n^J(e,k) for every k>=e. Consequently, let S>=3, apply the h constraint at s=S-1, and suppose

    gamma_J(e,S-1) >= 4((e+S)^2/4+S).                          (1)

Then every arbitrary-index Hankel minor of n!+T a_n^J(e,k) whose largest moment index N<=e+S has nonnegative linear coefficient in T. It is strict if a_N^J(e,k)>0 and N>=e+2.

For each fixed J, (1) gives an unbounded window S of order (e/log e)^(1/(J+2)) as e tends to infinity. In particular for the **full original sparse direction k=e** the window grows as (e/log e)^(1/3). The full original directions k=e+r with any fixed excess r>=0 also have unbounded windows, using J=r+1.

## 1. Independent rank-run factors

Encode permutations by online ranks r_i in {0,...,i-1}. An ascent occurs iff r_i<r_(i+1), with r_i earlier-smaller witnesses. Fix a set of e used edges and their positive mark counts j_i<=J summing to k. The rank-word contribution is product binom(r_i,j_i) on used edges, with no restriction at unused edges. In particular the first adjacency cannot be used with positive weight.

Separate the positions into blocks along unused edges. For a block beginning at position b with ell' used edges, write B=b-1 and let the j-vector be (j_0,...,j_(ell'-1)). The block weight is

    F(B,ell';j) =
      sum_{0<=u_0<...<u_ell'<=B+ell'} product_{i<ell'} binom(u_i,j_i).

All intermediate rank bounds follow from the final bound and strict increase, so no additional restriction is omitted. A singleton block has ell'=0 and weight B+1. The full rank-word sum factors over blocks, since unused edges have unrestricted transitions.

At n=e+s there are s blocks, the first a singleton, so some used run has length ell'>=ell=ceil(e/(s-1)). Choose the leftmost longest run, split it after h'=floor(ell'/2) edges and insert a new position at the start of the right block. The used edge set gains an unused gap between two used runs, while keeping all e used edges and their mark counts. The right block has L'=ell'-h' used edges. The former left block's final rank is at least h', and in the original run it was also the first rank of the right block.

Compare source and target weights as follows. Keep the left block's rank factor unchanged; for the source, upper-bound the right-block factor by the new right-block sum restricted to first rank >=h', dropping the equality of the shared boundary rank with the left block's last rank and allowing the new (one larger) upper bound. In the target, the right block has its full unrestricted factor F(B+h'+1,L';j_right). All later blocks shift one position to the right, weakly increasing their rank sums; earlier blocks are unchanged. Thus a uniform lower bound on full/restricted right-block weight gives a multiplicative growth bound for the full edge-count structure.

The target has s unused gaps. Given the inserted gap, its neighboring marked runs determine the source: merge the two, deleting the extra position and retaining the ordered mark counts. Each target edge-count structure therefore has at most s source structures. No claim of an injection between individual rank words is needed.

## 2. Weighted subset avoidance at fixed final rank

For the right block fix its last rank t, which has no mark weight and is <=n. The other L' ranks form an increasing subset of {0,...,t-1} with weight product binom(u_i,j_i). The restriction from Section 1 is the event E={all L' ranks >=h'}. If the restricted weight is zero there is nothing to prove. Otherwise t>=h'+L'.

First compare any mark-count vector 1<=j_i<=J to the uniform J vector. The support of increasing tuples with u_i>=j_i is a finite distributive lattice under coordinatewise min/max, and the product weights are log-supermodular (in fact the min/max product identity is equality). The finite-lattice FKG inequality gives positive association of increasing functions under the normalized weight. The change-of-density ratio to all-J weights is

    g(u)=product_i binom(u_i,J)/binom(u_i,j_i),

an increasing nonnegative function on that support, since each factor is zero below J and otherwise a product of increasing linear factors divided by positive constants. With h'>=4J (or J=1,h'>=2), t>=h'+L' guarantees the all-J distribution exists. FKG applied to 1_E and g gives

    Pr_j(E) <= Pr_all-J(E).

For J=1 no comparison is needed.

Now for all-J weights write w(r)=binom(r,J), let A be the low ranks r<h', and B the remaining ranks h'<=r<t. Let e_d(B) denote the elementary symmetric polynomial in their weights and b=sum_{r in B}w(r)>0. Then

    Pr_all-J(E) = e_L'(B)/e_L'(A union B).

For any j<=L' with e_L'(B)>0, repeatedly using d e_d(B)<=b e_(d-1)(B) gives

    e_(L'-j)(B)/e_L'(B) >= (L')_falling_j / b^j.

Take m'=floor(h'/2)<=L'/2. Among A there are m' ranks h'-m',...,h'-1. For J=1 each has weight at least h'/2, while b<=n^2/2. For J>=2 with h'>=4J each has weight at least (h'/4)^J/J!, and b<=binom(n,J+1)<=n^(J+1)/(J+1)! by the hockey-stick identity. For j<=m' we have (L')_falling_j >= (L'/2)^j. Expanding e_L'(A union B) by the number of selected low ranks and retaining only subsets of these m' ranks gives

    e_L'(A union B)/e_L'(B)
        >= (1+h' L'/(2n^2))^m'                          for J=1,
        >= (1+(J+1)L' h'^J/(2*4^J n^(J+1)))^m'         for J>=2.

These bounds are uniform over t. Summing over the last-rank contributions, the unrestricted right-block count dominates the restricted count by the same factor. Since ell'>=ell and h',L',m' are nondecreasing in ell', Section 1 and the s-fold fiber bound give the claimed gamma_J growth inequality.

## 3. From growth to arbitrary-index Hankel tangents

All marked moments vanish for n<e+2. The gamma_J lower bound is nonincreasing in s wherever its h constraint holds: the numerator h,L,m_0 decreases weakly, n and s increase. Thus the hypothesis at S-1 applies to every n=e+s in the support window e+2<=n<e+S.

Apply the [arbitrary factorial-cofactor bound and compensation lemma](descent-run-near-support-agent17.md), Sections 2-3, which are independent of pattern class. In detail let N be the largest entry index, D_* the positive factorial cofactor of that entry, and delta the deficit in any other entry's index relative to N. The corresponding absolute factorial cofactor is at most D_* ((e+S)^2/4+S)^delta whenever the entry contributes. There are at most delta+1 entries of deficit delta. Equation (1) bounds their marked moment coefficients by a_N^J/(4((e+S)^2/4+S))^delta. The linear coefficient of the entire minor is at least

    D_* a_N^J [1-sum_{delta>=1}(delta+1)/4^delta]
       = (2/9) D_* a_N^J.

This includes a_N^J=0, since the consecutive growth bounds force every earlier contributing coefficient to vanish. For a 1-by-1 minor the assertion follows immediately from nonnegative counts.

To see the asymptotic window, put S=floor(c_J (e/log e)^(1/(J+2))) for fixed positive c_J. At s=S-1, ell~e/S, h~L~e/(2S), m_0~e/(4S), n~e. Therefore

    log gamma_J(e,S-1)
       = (A_J/c_J^(J+2) - 1/(J+2) + o(1)) log e,

where A_1=1/32 and A_J=(J+1)/2^(3J+4) for J>=2. For example choose c_J=(A_J/4)^(1/(J+2)); then the coefficient of log e exceeds 2, whereas log(4((e+S)^2/4+S))~2 log e. The h constraint also holds for all sufficiently large e. This proves an unbounded certified window, and the exact rational criterion (1) permits finite parameter evaluation without asymptotic approximations.

## 4. Scope

This resolves the near-first-support sparse-direction obstacle in an unbounded window for the assigned Class 1 problem. It is complementary to the [dense cloning band](sharp-cloning-band-agent17.md): that result covers large k/e for every moment index, this one covers k=e+r for fixed r and growing e but only initial indices. The [exact rank-recurrence diagnostic](check-ascent-run-near-support-agent17.py) passes 180 rational growth comparisons including J=1,2,3. The proof does not rely on any finite scan. Neither global tangent positivity nor the nonlinear coefficientwise Hankel conjecture follows. No new distinct solution counted; independent review and external priority pending.

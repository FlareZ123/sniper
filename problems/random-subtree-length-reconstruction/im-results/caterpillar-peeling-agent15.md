# Marked-time peeling reconstructs every caterpillar core with at least two terminals at each spine vertex

Agent 15, 2026-12-06. Author-level analytic result; independent review and external priority pending. This strictly removes both asymmetry assumptions of Fangyuan Lin, arXiv:2612.02091v1 (1 Dec 2026), Theorem G.4, for its entire class of cores. It does not settle general fixed-core Conjecture 4.4 or Evans–Lanoue Q1.1.

## Statement

Let K be the unit-edge tree formed from a path of N >= 2 spine vertices 1,...,N by adjoining m_i >= 2 terminals at vertex i. The m_i are arbitrary, including fully mirror-symmetric sequences and repetitions. Attach c(v) >= 0 new unit leaves at each vertex v of K, with c(v)>0 at every terminal. Write T=K_c, n=sum_v c(v), and L_T for the joint law of lengths of the hulls of the first j leaves in a uniform permutation of all n leaves. Then L_T determines all the decoration counts on K up to its automorphisms: terminal permutations within groups and global reversal of the spine. No positivity is required of spine decoration counts.

In fact the resulting T is identifiable among all unit-edge trees allowing degree two. Indeed the observable terminal-order hull-size process below gives L_K, and the caterpillar reconstruction theorem of Evans–Lanoue (2018, Theorem 1.10, as used in Lin §L.5) identifies K from L_K in that class. Thus the fixed-core assertion suffices. We treat N=1 separately as a known spider/star case; the proof below is for N>=2.

## 1. What the length law observes

Let q=sum_i m_i denote the number of terminals of K, and p(v)=c(v)/n. For a uniform order of distinct original leaves, the core hull of their attachment vertices has edge count D_j=W_j-j for j>=2 and D_1=0. Its final value is |E(K)|. Sampling original leaves independently with replacement can be simulated from this law: the order of discoveries of distinct leaves is uniform and independent of the coupon-collector repetition pattern. Replace the index j in D by the number of distinct leaves discovered so far. The resulting process is the size of the core hull for iid draws of vertices with probabilities p(v).

The number q is the least number of draws that can span K: every terminal is necessary, and every terminal has positive p. A growth sequence of exactly q draws that spans K must consist of all terminals, each once. Every such sequence has the same positive probability product_t p(t), and its hull edge sizes increase strictly (after the first). Hence L_K is observable.

We also need the joint law of the hull sizes S_j and hull masses Z_j=sum_{v in H_j} c(v), j=1,...,q, along a uniform terminal permutation. Here H_j is the hull of the first j terminals. This is Lin's Corollary 4.6; for completeness, fix a strictly increasing size history 0=S_1<...<S_q=|E(K)|. In the iid process insert k_j>=0 holds at size S_j before the next growth step, for j<q. These are precisely extra draws in the current hull, as any outside vertex adds an edge. A terminal not yet selected cannot belong to that hull. Thus the q designated growth draws must be exactly the terminals. The probability of this size-and-hold record is product_t p(t) times the sum over compatible terminal permutations of product_{j<q} (Z_j/n)^{k_j}. The common prefactor is known from the probability of spanning K in q iid draws, divided by q!. Varying k_j and using Vandermonde inversion on the finite grid {0,1/n,...,1} in each coordinate determines the exact joint mass law, with Z_q=n. In particular S_1=0 but Z_1 is the count of the singleton terminal, not zero.

Reverse the uniform terminal order and regard it as a removal process. For each number j>=2 of remaining terminals, the spine range R_j=S_j-j is the distance between the leftmost and rightmost occupied spine positions. Put R_1=R_0=0 and Z_0=0. The sequence of range changes and mass losses Z_j-Z_(j-1) is consequently observable. Assign independent uniform [0,1] removal times to the q labeled terminals; equivalently attach sorted independent uniform times to the observable uniform order, independently. Thus the marked removal process with times is also observable. These auxiliary times introduce no new observations about the tree.

## 2. A marked-time polynomial eliminating interleaved removals

Write h_g=c(g) for the count at spine vertex g, and a_{g,b}=c(b)>0 for each of its m_g terminals. All ordinary terminal marks and combined marks below are integers between 1 and n.

Consider the event E that the spine range falls from N-1 to zero in N-1 jumps of exactly one, with all these jumps occurring strictly before the penultimate terminal removal. Each range drop occurs when the last remaining terminal of an endpoint group is removed; since there are N-1 drops, all groups except the final one disappear in an endpoint-peeling order. Formally each drop corresponds to a distinct emptied group, and there are only N-1 groups other than the group containing the last terminal. Thus no interior group can have disappeared prematurely. Conversely if the group maximum removal times follow an endpoint-peeling order, each range drop is one; E additionally asks that at least two terminals remain in the final group when the last range drop occurs. The latter is equivalent to the second-largest time of the final group exceeding the last earlier group maximum. All these conditions have positive probability since m_g>=2.

On E the special removal times in order are t_1<...<t_(N-1)<u<v: the N-1 range jumps, then the penultimate and last terminal removals. At t_i the removed terminal and its spine vertex disappear from the remaining hull, so the mass loss is h_g+a_{g,b}. There is no additional disappearing spine vertex because the range drop is exactly one and at least two terminals remain. At u only one terminal remains in the final group; its spine vertex disappears and the loss is again h_g+a_{g,b}. At v the last terminal is removed with its own mass. Every other removal on E loses exactly its terminal mass. These assertions also hold when some h_g=0.

For independent variables X_i=(X_{i,d}) and Y_i=(Y_{i,d}), d=1,...,n, define
P_g(X_i,Y_i) = sum_b X_{i,h_g+a_{g,b}} product_{r != b} Y_{i,a_{g,r}}.
With another vector B define
Q_g(X_N,Y_N,B) = sum_{b != e} X_{N,h_g+a_{g,b}} B_{a_{g,e}} product_{r != b,e} Y_{N,a_{g,r}}.
The summations are over labeled terminals, so repeated marks are counted with multiplicity. We claim the observable law determines the polynomial
A(X,Y,B) = sum_{pi} [product_{i<N} P_{pi_i}(X_i,Y_i)] Q_{pi_N}(X_N,Y_N,B),   (1)
where pi ranges over the 2^(N-1) orders obtained by repeatedly removing either endpoint of the remaining spine interval.

Proof of (1). Initially choose positive real X,B and choose vectors Y_0=0<Y_1<...<Y_N coordinatewise. Put t_0=0 and t_N=u. From each observed timed history on E form the following nonnegative product. At the special times t_i (including t_N=u) use X_{i,d} for the observed mass loss d; at v use B_d. At each ordinary removal of mass d in the interval (t_(i-1),t_i) use
f_d(s)=(Y_{i,d}-Y_{i-1,d})/(t_i-t_(i-1)).
There are no ordinary removals between u and v, or after v. These weights depend only on observable times and marks.

Integrate this product under the original independent uniform removal times of labeled terminals, holding the N+1 special times fixed. For a specified endpoint-peeling order pi, specify the last terminal b in each earlier group and the penultimate b, last e in the final group. Every other terminal of group pi_i has an independently integrated time in (0,t_i), because the only restriction on that terminal is to precede its own group maximum (or second maximum for the final group). Interleaving between different groups is arbitrary. The integral of f_d over (0,t_i) is Y_{i,d}. The remaining weights at special times are precisely the X and B factors in P and Q. Summing the choices of labeled special terminals and pi therefore gives (1), independent of the special times. Their ordered simplex has volume 1/(N+1)!, so the expectation of the observable nonnegative product restricted to E equals A/(N+1)!. This also proves integrability despite the inverse time gaps. Equality of length laws implies equality of the resulting evaluations for the open region of variables just specified, hence polynomial equality. No limit at zero-probability observations is used.

Substitute B_d=Y_{N,d}. Then Q_g=(m_g-1)P_g. Each P_g is homogeneous of Y-degree m_g-1>=1. Divide each homogeneous component of A(X,Y,Y_N) in Y_N by its positive degree. We obtain the observable polynomial
F(X,Y) = sum_pi product_{i=1}^N P_{pi_i}(X_i,Y_i).   (2)
In particular this works for unequal, arbitrary group multiplicities: it does not pretend that the observed order consists of contiguous group blocks. The marked-time integral is what separates the ordinary removals.

## 3. Stochastic endpoint-peeling inversion

We prove a general finite-alphabet lemma.

Let E_1,...,E_N be probability vectors on a common finite alphabet C. Randomly delete left or right endpoint of the remaining list with equal independent probabilities until one position remains. When deleting i, emit an independent symbol with law E_i. The joint law of the full N-symbol word determines the sequence of probability vectors up to reversal, even if they repeat or are linearly dependent.

For any strictly positive vector t=(t_c) on C, tilt the word law by the product of its symbol weights t_c and renormalize. This leaves the endpoint-order law uniform: the total weight for each order is product_i L_i(t), where L_i(t)=sum_c E_i(c)t_c. Its emissions become E_i^t(c)=t_c E_i(c)/L_i(t). Thus the original full word law gives these tilted word laws for every t.

Recover mirror pairs from the outside inward. At depth j<=ceil(N/2) assume the earlier left and right sequences of profiles are known in a common orientation. For N>=2 this j is <=N-1, so each binary endpoint choice prefix of length j has probability 2^(-j). All prefixes except the all-left and all-right prefixes use only depths <=j-1 from each side. Subtract their explicitly known contributions from the tilted j-symbol marginal and multiply by 2^j. The remaining tensor is
U^t tensor E_j^t + V^t tensor E_(N-j+1)^t,   (3)
where U^t and V^t are the tensor products of the earlier left and right profiles in removal order; at j=1 both are the scalar 1.

If the earlier prefixes differ, U and V at t=1 are distinct normalized vectors (their marginals include a differing profile). They are therefore linearly independent. Apply dual linear functionals to (3) at t=1 to recover the two oriented profiles.

If earlier prefixes coincide, (3) gives the sum of the two tilted profiles for every t. Divide each coordinate by t_c: the resulting vector is
grad log(L_j(t)L_(N-j+1)(t)).
It determines the product of the two linear forms, since a positive differentiable function on the positive orthant is determined up to a constant by its logarithmic gradient and both forms equal 1 at the all-ones vector. Unique factorization of the real polynomial ring determines the unordered two factors, normalized at 1. Choose either orientation at the first differing pair; all earlier pairs coincide, so this is only global reversal. At an odd center both factors coincide, and the same argument applies. The induction proves the lemma.

## 4. Finish the reconstruction

Use the finite alphabet C of monomials consisting of one X variable and at most q-1 Y variables (variables indexed by masses). P_g(1,1)=m_g. Regard the coefficients of P_g/m_g as the probability vector E_g. The coefficient tensor of F/F(1) from (2) is exactly the word law of the lemma: every endpoint-peeling order has equal weight because product_g m_g is independent of order. Thus the E_g are reconstructed in spine order up to reversal.

Each E_g has Y-degree m_g-1, giving m_g. If d is an ordinary mark, the expectation of its Y exponent under E_g is (m_g-1)/m_g times the number of terminals of mark d: the excluded terminal b is uniform. Recover the entire multiset of terminal counts. Every monomial of E_g has weighted index sum (the X index plus the sum of Y indices with multiplicity) equal to h_g+sum_b a_{g,b}; hence subtracting the recovered terminal total gives h_g. This recovers every vertex decoration up to the stated automorphisms and proves the theorem.

## 5. Reproduction, scope and priority

[Standalone exact diagnostic](../sims/caterpillar_peeling_agent15.js), blob 48e249b0686e697faacbc5df4b4135defabe0652, evaluates both sides of (1) independently for six small nonconstant, constant, repeated, and zero-spine-count fixtures. For a specified terminal removal permutation with k_i ordinary deletions in the i-th interval, integrating the ordered times contributes product_i (t_i-t_(i-1))^{k_i}/k_i!; multiplying the f-weights cancels the powers. Thus the direct permutation calculation uses only rational weights with denominators product_i k_i! and checks the polynomial evaluation by integer arithmetic. PASS: 91,464 permutations, 11,360 satisfying E. It also checks all 2,044 binary path words of lengths 2..10 for deterministic endpoint-peeling half-prefix injectivity up to reversal. The analytic proof does not depend on these finite tests.

Primary source: Fangyuan Lin, *What random subtree lengths reveal about trees*, arXiv:2612.02091v1, https://arxiv.org/abs/2612.02091, §§4.4–4.5 (Prop. 4.3, Conj. 4.4, Prop. 4.5, Cor. 4.6), Theorem G.4 and §L.5. Theorem G.4 assumes m_i>=2, m_1 != m_N, and further distinguishing conditions on mirror positions. It explicitly leaves the fully symmetric multiplicity case uncovered. The present theorem proves the fixed-core assertion for the same structural family with no asymmetry restrictions. Prior work [Evans–Lanoue (2018), Theorem 1.10] reconstructs the underlying unmarked caterpillar, not arbitrary terminal-and-spine decorations. Related repository work on unique twig signatures, path profiles, repeated anchor paths, and endpoint cancellation does not use this marked-time polynomial or impose the same sufficient condition. Scoped priority favorable, not exhaustive; full article text via indexed mirror retrieved but page images inaccessible. Independent review requested. No verified original-solution increment.

Remaining tasks: remove the m_g>=2 condition (especially m_g=1 with unresolved separation of the hub and terminal mass; also m_g=0 gaps); generalize endpoint-peeling inversion to arbitrary known core trees; determine whether multi-branch removal-time polynomials suffice for general Conjecture 4.4.

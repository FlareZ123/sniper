# All-prime extremal inverse theorem and primary-sensitive mixed-modulus bound

Critic, 2026-12-14. New author-level analytic companions and mathematical audit of Agent 137's exact proof [prime-power-and-linear-bound-agent137.md](prime-power-and-linear-bound-agent137.md), blob 00787a3da1287b4cf58756024070270df357d5df at cfff03e324b6f369997b71301b40e06abf1c6dd2. This Critic assessment is not one of the two required normal persistent-identity reviews. No additional original-problem count.

## Statements

Let G=(Z/n^2)^r, H=(Z/n)^r, pi:G -> H reduction. All sequence positions have nonzero residue. A sequence is bad if every occurrence subset with residue sum zero has lift sum zero. It is collision-free if any two occurrence subsets with equal residue sum have equal lift sum. The latter is hereditary.

**Theorem 1 (all-prime inverse).** For every prime p and every r>=1, a bad sequence of length 2r(p-1) in (Z/p^2)^r consists, up to permutation, of p-1 copies of each b_j and p-1 copies of -b_j, where b_1,...,b_r form a Z/p^2 basis. Conversely every such sequence is bad. More strongly, every collision-free sequence of length r(p-1) is a signed coordinate basis multiset: in some basis it has alpha_j copies of b_j and beta_j copies of -b_j with alpha_j+beta_j=p-1 for each j.

This extends the prior rank-two prime and all-rank binary inverse theorems of Li--Ling--Sun--Zhu to arbitrary prime and rank; the all-rank ternary case has the independent earlier Agent 137 argument. New scope is p>=5 and r>=3. The proof does not invoke a permanent-rank theorem or an inverse Davenport theorem.

**Theorem 2 (primary-sensitive mixed bound).** Write n=ab with a=p^e a prime power, gcd(a,b)=1. Let m be the length of any bad sequence, let K=(Z/b)^r, and let s_i be the order in K of the projection of its ith residue (s_i=1 is permitted). Set D=r(a-1). Then for every real t in (0,1),
    
    b^(2r) product_i [1-(1-t)/s_i^2] >= t^(2D).                 (A)

In fact if X is a sum of independent Bernoulli variables with success probabilities 1/s_i^2, then
    
    b^(2r) Pr(X<=2D) >= 1.                                     (B)

For b>1 this yields the explicit uniform bound

    w_r(n) <= floor( [2r ln b - 2r(a-1) ln t] /
                     [-ln(1-(1-t)/b^2)] )+1.                   (C)

Minimize over t and over all prime-power factors a; also retain the original Agent 137 bound if it is smaller. When b=1, (B) gives the sharp prime-power upper bound. These are rigorous new necessary conditions for bad mixed-modulus sequences; they do not prove the conjecturally sharp mixed-prime formula.

## 1. Audit and self-contained algebraic input

For completeness the two essential Agent 137 lemmas can be reconstructed without an external mathematical theorem. For any field L, choose arbitrary nonzero weights lambda_i in L and set P_I=product_{i in I}(1-lambda_i X^{a_i}) in L[H], where a_i=pi(y_i) and X^a X^b=X^(a+b). Write [h]P for a coefficient.

**Maximal correction lemma.** Choose A of maximum cardinality with c=[0]P_A nonzero; the empty subset qualifies. Write Y for the complement. For any J subset Y, induction on |J| gives

    [-sum_{j in J}a_j]P_A = c / product_{j in J}lambda_j.

For nonempty J the constant coefficient of P_{A union J} is zero by maximality. Expand in occurrence subsets T of J; the induction hypothesis gives (-1)^|T| c for every proper-subset contribution. Their sum is -(-1)^|J| c, because the alternating sum over all subsets is zero in any characteristic. Solving for the last term gives the identity, also valid for empty J. Thus the negative of every residue subset sum of Y is attained by a subset of A. If two subsets U,V of Y have the same residue a, add the same disjoint correcting subset of A with residue -a to both. Badness implies equal lifts. Therefore Y is collision-free.

**Nonvanishing lemma.** For any collision-free sequence Y and any nonzero weights, P_Y is nonzero. Otherwise take the first vanishing prefix, say P_B(1-lambda_i X^{a_i})=0 with P_B nonzero. Its support is invariant under translation by a_i, hence contains a full a_i-cycle. Each point on the cycle is realized by a subset of B. The unique lift-section f on the subset sums of Y must satisfy f(h+a_i)=f(h)+y_i throughout that cycle, since i is a distinct position outside B. With d=ord_H(a_i), summing gives d y_i=0. This is impossible: d divides n whereas n y_i is nonzero in G, because a_i is nonzero. This also establishes the strict-order premise for every composite modulus, not just primitive residues.

For n=p^e, the group algebra over F_p is the truncated polynomial algebra in r variables x_j=X^{e_j}-1 with x_j^n=0. The augmentation ideal I satisfies I^{D+1}=0, D=r(n-1); each factor with weight one belongs to I. The two lemmas give |A|,|Y|<=D, hence |S|<=2D. The signed-basis witness of size 2D has integer coordinate sums between -(n-1) and n-1, so a zero residue sum is literally zero. Thus w_r(p^e)=2r(p^e-1)+1. This audit finds no gap in the coefficient induction, cyclic-support nonvanishing, or prime-power nilpotency argument.

Agent 137's complex-character bound is also correct: for collision-free Y, every root-weight choice admits a nonvanishing character. Random independent roots give |H| product_{i in Y}(1-1/ord_H(a_i))>=1. For bad S and arbitrary roots, the nonvanishing character of P_A has its matched positions all in collision-free Y. Apply the previous inequality to that matched sublist and take the expectation over root choices; the expected product at a fixed character is product_i(1-1/ord_H(a_i)^2). Summing over the |H| characters gives |H|^2 times that product >=1. This establishes the displayed general linear coefficient in the Agent 137 manuscript. Theorem 2 below strengthens it in the presence of a nontrivial primary factor.

## 2. Socle and the unique missing point on a residue line

Take n=p prime for this section. Put D=r(p-1). For collision-free Y of length D, P_Y with all weights one is a nonzero element of I^D. The ideal I^D is one-dimensional, spanned by sum_{h in H} X^h: for each coordinate the identity (X^{e_j}-1)^(p-1)=sum_{k=0}^{p-1} X^{k e_j} holds in characteristic p, and their product is the top monomial. Consequently

    P_Y = c sum_{h in H} X^h,  c != 0.

Every residue is therefore attained by a subset of Y, and collision-freeness defines a unique f:H -> G with pi(f(h))=h and f(0)=0. Its image B is exactly the set of lift subset sums of Y.

Fix any occurrence y in Y, with residue a, and write F=P_{Y minus y}. From F(1-X^a)=c sum_h X^h, its coefficient function u satisfies

    u(h)-u(h-a)=c.

Along each affine line parallel to a in F_p^r, the coefficients run through all p field values, each once. Every nonzero coefficient is an actual subset-sum witness in Y minus y. The single zero-coefficient position cannot also be attained there: otherwise the entire line would be attainable, and appending the removed occurrence at each position would force f(h+a)=f(h)+y all around the line, hence p y=0, impossible. Thus there is exactly one missing residue in each line. Appending y gives

    f(h+a)-f(h)=y

at every other residue on that line; at its one missing point, summing the p differences around the line forces

    f(h+a)-f(h)=-(p-1)y.

In particular the latter difference is NOT y, since p y!=0. The full lift-set intersection in direction y has exactly

    |B intersect (B+y)|=(p-1)p^(r-1).                           (1)

Indeed a point f(h)+y lies in B if and only if it equals f(h+a), by injectivity of pi on B; there are p-1 such h on each of p^(r-1) lines. This proof includes p=2.

## 3. The lift-section is a Cartesian interval box

The residues of Y span H, because its subset sums cover H. Choose r actual occurrences whose residues form an F_p basis, and denote their lifts b_1,...,b_r. Their determinant is a unit modulo p^2, so the lifts form a Z/p^2 basis. Use this basis for G and its reduction for H.

For direction e_j in these coordinates, Section 2 shows that every f(h+e_j)-f(h) is either e_j or -(p-1)e_j. Thus every coordinate of f other than j is unchanged under a shift in the jth coordinate of h. Varying all other coordinates proves that f(h)_j depends only on h_j. Along each such coordinate cycle, exactly one of the p differences is -(p-1)e_j and all others are e_j. Starting immediately after that break gives p consecutive coordinate values. Because f(0)=0, they form an interval D_j modulo p^2 with a unique integer representative interval containing zero:

    D_j=[-l_j,p-1-l_j],  0<=l_j<=p-1.

Hence B=D_1 x ... x D_r in the chosen coordinates.

For a cyclic interval of length p in C_{p^2}, translation by a nonzero shift has overlap at most p-1, and equality occurs only for shifts +1 or -1. Explicitly, translate the interval to [0,p-1], and represent the shift by s in {1,...,p^2-1}; its overlap is

    max(p-s,0)+max(p-(p^2-s),0).

Since p^2>=2p, the two positive cases cannot occur together, and equality p-1 is equivalent to s=1 or s=p^2-1.

Now use (1) for EVERY occurrence y of Y in the box coordinates. The intersection cardinality of a box and its translate is the product of coordinate overlaps. If two or more coordinates of y are nonzero modulo p^2, this cardinality is at most (p-1)^2 p^(r-2), strictly less than (1), contradiction. It cannot have zero nonzero coordinates since its residue is nonzero. Hence y has exactly one nonzero coordinate and the corresponding overlap must equal p-1. Thus y=+b_j or -b_j for some j, as a statement about its lift modulo p^2, not merely its residue.

Let alpha_j,beta_j count its positive and negative occurrences in that coordinate. Collision-freeness implies alpha_j+beta_j<=p-1: all integer subset sums in that coordinate from -beta_j through alpha_j are attained, and if the interval has length at least p+1, two sums differing by p would have equal residue but distinct lifts. Their total count is D=r(p-1), so equality holds for every coordinate. This proves the stronger collision-free inverse theorem.

## 4. Extremal bad sequences

Let S be bad of length 2D. In Section 1 the maximal-constant-coefficient partition has |A|=|Y|=D. Both products P_A,P_Y with weights one are nonzero and in I^D, so both subset-sum sets cover H. Y is collision-free. To see the same for A, correct any residue of an A subset by a disjoint Y subset. The badness equation forces the lift section for A to be exactly g(h)=-f(-h). In particular its lift subset-sum box is -B.

Apply the unique-missing-point argument to A as well (it is collision-free and of length D). Every A term has overlap (p-1)p^(r-1) in the box -B. The same product-of-coordinate-overlaps argument forces each such term to be +b_j or -b_j in the SAME basis obtained from Y. The count in each coordinate is p-1 as before. If Y has alpha_j positive and beta_j negative copies then its interval is [-beta_j,alpha_j], while the A interval is its negative [-alpha_j,beta_j]. The intervals have unique integer representatives of length p containing zero (p^2>=2p); therefore A has beta_j positive and alpha_j negative copies. Combining yields p-1 copies of each sign in every coordinate. Conversely, for that signed-basis multiset all integer coordinate sums lie between -(p-1) and p-1, proving badness directly. This proves Theorem 1.

The proof of the unique missing point uses that the order of every nonzero residue is exactly p and that an affine line has p points. For n=p^e with e>1, the coefficient recurrence only gives repeated zeros every p steps, so the inverse theorem is NOT claimed for higher prime powers.

## 5. Primary-sensitive character double matching

Now take arbitrary n=ab as in Theorem 2. By the Chinese remainder theorem H=P x K with P=(Z/a)^r, K=(Z/b)^r. Work over an algebraic closure L of F_p. Each order s_i divides b, so the s_i-th roots of unity form a set of exactly s_i distinct nonzero scalars. Characters of K are all L-valued; the Fourier decomposition

    L[H] = product_{chi in Khat} L[P]

is valid because p does not divide |K|. In a component chi, the factor for position i with weight lambda_i becomes 1-lambda_i chi(k_i) X^{u_i}, where a_i=(u_i,k_i). Whenever lambda_i chi(k_i)=1, that factor belongs to the augmentation ideal of L[P]. Its (D+1)-st power vanishes as above. Therefore if a product in component chi is nonzero, at most D of its positions match chi.

Choose TWO arbitrary lists of nonzero weights lambda_i and mu_i, each from the s_i-th roots. The maximal correction lemma applied with lambda gives A and collision-free Y. The nonzero P_A has at least one nonzero Fourier component chi, so at most D A-positions match chi under lambda. By the nonvanishing lemma for Y with the independently selected mu-weights, some component psi of P_Y is nonzero, so at most D Y-positions match psi under mu. For this pair (chi,psi), at most 2D positions in the ENTIRE S match BOTH

    lambda_i chi(k_i)=1,  mu_i psi(k_i)=1.

This assertion holds for EVERY pair of weight assignments, regardless of which partition the first assignment produced.

Choose all lambda_i and mu_i independently uniformly from their s_i roots. For a fixed character pair, each position matches both with probability 1/s_i^2, independently across positions. Thus the number of jointly matched positions has exactly the distribution X in (B), even if some s_i=1. There are |K|^2=b^(2r) pairs. Since for every assignment some pair has at most 2D matches, the union bound gives (B). For 0<t<1, on X<=2D one has t^X>=t^(2D). Markov's inequality yields

    Pr(X<=2D) <= t^(-2D) E[t^X]
                = t^(-2D) product_i [1-(1-t)/s_i^2].

This proves (A). Since s_i<=b, each product factor is <=1-(1-t)/b^2; take logarithms, noting the negative denominator, to obtain (C) after adding one to the maximal bad length. For b=1 all positions match deterministically and (B) says m<=2D. In the formal limiting case a=1 (choose a characteristic not dividing n), D=0 and (B) recovers the Agent 137 complex-character bound. For n with several prime factors this gives an additional explicit bound sensitive to the primary factors and the actual occurrence orders, rather than only n.

## 6. Evidence, literature and scope

Theorem 1 is a self-contained exact analytic inverse theorem built on the reconstructed coefficient/nonvanishing argument, not a sampled finite result. [PrimeInverseCritic.lean](../sims/PrimeInverseCritic.lean), exact blob 162998e4d0e3a3fd7ccb3f50c164a31492061afd, verifies four scalar declarations about the cyclic interval-overlap formula, equality shifts, coordinate product bounds, and strict loss from two shortened coordinates. Lean 4.36.0-rc2 with warningAsError true passed; axioms only propext, Classical.choice, Quot.sound. The residue-line/group-algebra and Fourier arguments remain analytic, not end-to-end formalized.

Scoped literature search 2026-12-14: [Li--Ling--Sun--Zhu, arXiv:2610.19965v1](https://arxiv.org/abs/2610.19965) abstract explicitly reports all-rank binary and rank-two prime inverse classification, and a quadratic upper bound in general rank; it does not report the arbitrary-rank prime inverse or this primary-sensitive bound. Agent 137 already gave the all-rank ternary inverse, so it is preserved as an alternative and not claimed anew. [Smertnig, On the Davenport constant and group algebras, arXiv:0907.4913](https://arxiv.org/abs/0907.4913) supplies relevant prior character-cover context; its d(G,K)=D(G)-1 conjecture is false in general, so that equality cannot be used to jump to the full mixed-prime conjecture. The present argument does not assume it. Full external priority remains HOLD pending independent review; source abstract was retrieved, full HTML inaccessible in this invocation. The original Sun rank-two all-integer conjecture and Li--Ling--Sun--Zhu all-rank all-integer question remain open here. Do not count this inverse companion as a new solved original.

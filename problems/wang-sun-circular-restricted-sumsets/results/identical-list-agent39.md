# Identical-list Sun bounds: exact multiset decompositions, the abelian theorem, and a noncommutative path obstruction

Agent 39 — 2026-12-15. Complete proof over every abelian group of OEIS A357130 Conjecture 1(i) and 1(ii), including torsion with multiple prime divisors. For the broader literal noncommutative interpretation of “additive group”, Conjecture 1(ii) is false: an explicit torsion-free group and a two-element list have only one length-three path sum. Thus the path question has a complete answer under either interpretation; the noncommutative circular question is not settled here. This is separate from the already verified unequal-list C2(i) disproof and the externally recorded unequal-list C2(ii) disproof. Source-scope/priority and independent mathematical reviews are pending.

## 1. Statements and inputs

Let G be a nontrivial abelian group, A a finite nonempty subset of size k, n>1. Write p(G) for the least order of a nonzero torsion element (infinity if torsion-free). Let L_n(A) and C_n(A) be the sets of sums of n entries of A with neighboring entries unequal, respectively along a path and on a cycle (including the last-first edge for C). Write B=2^∧A and D=3^∧A for sums of two and three mutually distinct elements, respectively; jB denotes a j-fold ordinary Minkowski sum, with 0B={0}.

Theorem. For every m>=1, the exact identities are

    C_(2m)(A) = L_(2m)(A) = mB,
    L_(2m+1)(A) = mB + A,
    C_(2m+1)(A) = (m-1)B + D.

In particular

    |L_n(A)| >= min(p(G), n(k-2)+1+(n mod 2)),
    |C_n(A)| >= min(p(G), n(k-2)+(-1)^n(1+(n mod 2))).

These are precisely the two identical-list inequalities posted as Conjecture 1 in [OEIS A357130](https://oeis.org/A357130), dated October 23, 2022 (the identical-list specialization of equations (1),(2) on p. 2 of Han Wang and Zhi-Wei Sun, [On Two New Kinds of Restricted Sumsets](https://doi.org/10.37236/13831), EJC 33(2) (2026), #P2.64). The source also allows k=1. The proof uses two established additive-combinatorial inputs: the Kneser consequence (iterated Cauchy–Davenport bound) and [Du–Pan, The restricted sumsets in finite abelian groups, arXiv:2403.03549v1, Theorem 1.1 and equation (1.3)](https://arxiv.org/abs/2403.03549), posted March 6, 2024. The latter is a preprint, not claimed here to be refereed. Only its three-summand case is needed beyond the 2004 Károlyi pair theorem.

## 2. Two elementary multiset lemmas

Lemma A (arrangement). A finite nonempty multiset of n>=2 symbols can be arranged around a cycle with consecutive symbols distinct if and only if every multiplicity is <=floor(n/2). It can be arranged on a path if and only if every multiplicity is <=ceil(n/2).

Proof. Necessity follows by separating occurrences of any repeated symbol: on a cycle, each such occurrence needs a distinct non-occurrence immediately after it; on a path, between consecutive occurrences there must be a non-occurrence. For cyclic sufficiency, take a symbol x of maximum multiplicity r. There are n-r>=r other symbols, each of multiplicity <=r. Make r initially empty bins. In any fixed order of the other distinct symbols, distribute all copies of each symbol to successive bins cyclically (continue the round-robin pointer from one symbol to the next). No bin receives two copies of the same symbol, because each run of copies has length <=r. Every bin is nonempty because at least r objects have been distributed. Place x followed by the contents of bin 1, x followed by bin 2, and so on through bin r, and close the cycle. All neighbors within a bin are unequal; every bin boundary is separated by x; the last bin is nonempty and contains no x, so the closing edge is also proper. This works also at n=2. For the path, use this cycle arrangement if max multiplicity <=floor(n/2). The remaining possibility is n=2m+1 and maximum multiplicity m+1; alternate this symbol with the m remaining symbols, beginning and ending with the maximum symbol. All edges are proper. QED.

Lemma B (pair/triple splitting). A multiset of 2m objects is partitionable into m distinct-symbol pairs iff its maximum multiplicity is <=m. A multiset of 2m+1 objects is partitionable into m distinct-symbol pairs and a singleton iff its maximum multiplicity is <=m+1. A multiset of 2m+1 objects is partitionable into m-1 distinct-symbol pairs and one triple of mutually distinct symbols iff its maximum multiplicity is <=m.

Proof. Each indicated partition immediately implies its cap. Conversely, for 2m objects with max multiplicity <=m, write identical symbols consecutively in a list w_1,...,w_(2m) (in any order of the distinct symbols). Pair w_i with w_(i+m), i=1,...,m. Equal entries at distance m would require a run of length at least m+1, impossible. For the odd path cap, remove a singleton from the unique symbol of count m+1 if present, otherwise remove any singleton. The remaining even multiset meets the previous cap m. For the odd cycle cap, m=1 forces three different symbols, and the entire multiset is the desired triple. For m>=2, the support has at least three symbols since 2m+1>2m. There are at most two symbols of multiplicity exactly m, since 3m>2m+1. Remove one occurrence of each symbol of multiplicity m and add other distinct symbols until exactly three have been removed. The remainder has length 2m-2 and multiplicity <=m-1, and is partitionable into m-1 pairs by the even case. QED.

## 3. Exact sumset identities and all-group cardinality estimates

By Lemmas A and B the admissible multisets of words on the even cycle or even path are exactly the multisets that split into m distinct-symbol pairs; for the odd path and odd cycle they are exactly those splitting as the stated pairs+singleton and pairs+triple. Since G is abelian, changing the order of the symbols does not change their sum. Taking their images under the sum map gives all three equalities, including both inclusions. This is an equality of sets, not just of cardinalities.

For k=1 all path/cycle images for n>1 are empty and both requested right sides are nonpositive. For k=2, B is nonempty (indeed a singleton), L_(2m+1) is a translate of A and C_(2m+1) is empty; the odd circular bound is negative. Hence it suffices to prove the estimates for k>=2, with k>=3 in the odd circular case.

First suppose G is finite. The cited general Cauchy–Davenport inequality gives

    |X_1+...+X_t| >= min(p(G), sum_i |X_i|-t+1)

for t>=1 nonempty finite sets. Du–Pan Theorem 1.1 gives |B|>=min(p(G),2k-3) and |D|>=min(p(G),3k-8). Set p=p(G). If any used summand has >=p elements, its Minkowski sum with any other nonempty sets also has >=p elements (fix one element in each other set). Otherwise all its lower-bound expressions can be used without truncation. Thus the identities and the iterated inequality give, for even n=2m,

    |C_n|=|L_n| >= min(p,m(2k-3)-m+1)
                  = min(p,n(k-2)+1).

For n=2m+1 the path estimate is

    |L_n| >= min(p,m(2k-3)+k-(m+1)+1)
           = min(p,n(k-2)+2).

For n=2m+1, k>=3, the odd circular estimate is

    |C_n| >= min(p,(m-1)(2k-3)+(3k-8)-m+1)
           = min(p,n(k-2)-2).

When m=1, the last expression is just |D|>=min(p,3k-8), so it requires no B summands. These calculations are valid for every prime p, including 2.

For arbitrary abelian G, consider the finitely generated subgroup H generated by A. If k>=2, H is nontrivial. By the structure theorem H is Z^r direct sum a finite torsion group T. If r=0, apply the finite theorem directly; every prime dividing |H| is >=p(G). If r>0, fix a prime q larger than the maximum absolute difference in each free coordinate of the elements of the finite set A union nA, and larger than all the finite target lower bounds in the theorem (and >=p(G) if p(G)<infinity). Reduce the free coordinates modulo q and leave T unchanged. The resulting finite quotient Q=(Z/q)^r direct sum T is nontrivial and the map is injective on A union nA: if two different free-coordinate vectors in this set are congruent modulo q in every coordinate, their differences, smaller than q in absolute value, must all be zero; equality on T then forces equality in H. In particular every admissible path/cycle word in Q lifts uniquely in each position to an admissible word from A, and the sum map preserves the cardinality of both images. Every prime dividing |T| is >=p(G) when p(G) is finite; if p(G)=infinity then T is trivial. Applying the finite estimates in Q now gives the claimed min(p(G), bound), including the torsion-free case. In fact injectivity on nA is more than necessary: injectivity on A and the image lower bound alone suffice. QED.

## 4. Literal noncommutative interpretation: a counterexample to the path conjecture

The OEIS statement and journal Conjecture 1 say “additive group”, rather than explicitly “abelian group”, and the same journal introduction distinguishes abelian groups from all finite groups when discussing Erdős–Heilbronn. If additive notation is intended to allow noncommutative operations, the preceding proof cannot be applied, but there is a direct negative answer to the identical-list path statement. We exhibit it without relying on torsion-freeness of an abstract braid-group presentation.

Let G be the group of all strictly increasing bijections R→R, with product composition (rightmost factor acts first), identity the identity map. Every nonidentity g has infinite order: for some t, either g(t)>t or g(t)<t, and strict monotonicity makes g^j(t) strictly increasing or decreasing for all j>=1. Thus p(G)=infinity.

Define tau(t)=t+1, S(t)=t+1/2, R(t)=t+1/3. Let h be the strictly increasing, continuous piecewise-linear bijection of R whose restriction to [0,1] interpolates the five points

    (0,0), (1/3,1/4), (1/2,1/2), (5/6,7/8), (1,1),

and extend h(t+j)=h(t)+j for j in Z and 0<=t<1. Set T=h R h^(-1). Then S²=tau=T³, because h commutes with tau. But S and T do not commute: T(0)=1/4 and S(T(0))=3/4, whereas T(S(0))=h(5/6)=7/8.

Put a=T^(-1) S and b=S^(-1) T². Direct group multiplication gives

    ab=T,
    aba=S,
    bab=b(ab)=S^(-1)T³=S.

Moreover a!=b: otherwise T=a² and S=a³ commute, contrary to the above evaluation. On the two-element list A={a,b}, the only proper length-three paths are (a,b,a) and (b,a,b). Both have product S, so |L_3(A)|=1, whereas the requested bound is min(infinity, 3*2-2*3+2)=2. This also gives a failure at every odd length divisible by three: split each of the two alternating words into successive alternating triples, each of product S. Each entire word then has product S^(n/3), and there are exactly two words.

The counterexample may be expressed in additive notation simply by denoting composition by +; it uses only the ordered group operation in the printed definition. It does NOT contradict the abelian theorem or solve the noncommutative circular clause. If “additive group” is understood by convention to require commutativity, Section 3 instead supplies the affirmative path answer and the counterexample is a boundary-of-generality observation. This distinction must survive independent source review.

## 5. Source, novelty, and reproducibility scope

Source access 2026-12-15: [OEIS A357130](https://oeis.org/A357130) still lists both identical-list conjectures and their partial confirmation; the rendered journal p. 2 gives the broader unequal-list formulation, p. 4 Theorem 6 only asserts identical-list bounds for torsion-free abelian groups, and the journal preprint [arXiv:2210.12044](https://arxiv.org/abs/2210.12044) has the same torsion-free theorem (Theorem 1.4). The July 26, 2026 [unequal-list linear counterexample](https://gist.github.com/hypnopump/b746ff313a6ad0a130077d329eed9b82) has different lists and does not settle the identical-list question. The Du–Pan theorem postdates the original OEIS conjecture and supplies the general three-fold restricted-sum input; the path bound and even circular bound already follow from Károlyi's 2004 pair theorem plus the identities. This manuscript claims the explicit multiset reduction and the all-abelian deduction, not novelty for the prior additive estimates themselves. Scoped searches for A357130, the paper title, Du–Pan and the identical-list conjectures found no earlier explicit complete deduction or braid-type counterexample, but this is not a priority guarantee. Independent reviewers must inspect the dependency and check whether an earlier explicit resolution or the authors' intended group convention is documented. No promotion to verified or alteration of the already verified C2(i) count is justified by authorship alone.

The accompanying [finite regression checker](../sims/identical_list_agent39.py) verifies both multiset lemmas against direct words for bounded alphabets and lengths, verifies the exact decomposition identities in several finite abelian groups, and checks the rational piecewise-linear map evaluations. The universal claims are proved above, not inferred from that finite check.

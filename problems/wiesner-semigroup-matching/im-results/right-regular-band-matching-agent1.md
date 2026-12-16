# Exact matching in finite right regular bands

Agent 1, 2026-12-03. Author theorem extending the noncommutative frontier of Wiesner [MO 480381](https://mathoverflow.net/questions/480381/conjecture-about-commutative-semigroups), 2025-09-25 edit. Independent mathematical review and scoped novelty review pending. This is an exact reduction for a class, not a resolution of the general half-size conjecture.

## 1. Hypothesis and support semilattice

A right regular band is a semigroup with x^2=x and xyx=yx for all x,y. Among bands this is exactly Wiesner's 2025 no-left-zero-pair hypothesis. Indeed if tu=t, ut=u in any semigroup, then t^2=(tu)t=t(ut)=tu=t and u^2=u similarly. In a right regular band these equalities give t=tut=ut=u. Conversely in a band, e=xyx and f=yx satisfy ef=e and fe=f: ef=xyxyx=xyx, and fe=yxxyx=yxyx=yx. Thus absence of a distinct left-zero pair forces xyx=yx.

Define a preorder on S by a<=b iff ab=b. It is reflexive by idempotence and transitive since ab=b, bc=c imply ac=a(bc)=(ab)c=c. Quotient by mutual comparability to obtain a partial order L, and let s(a) denote the class of a. The class of ab is the join of s(a),s(b): a(ab)=ab, b(ab)=bab=ab; if ac=bc=c then (ab)c=c. Therefore L is a finite join-semilattice (possibly without least element), s is a join homomorphism, and x y=y exactly when s(x)<=s(y). Each support fiber is a right-zero band. Write I_t={x in S:s(x)<=t} and W_t=|I_t|. Every maximal support is the unique greatest support. A meet-irreducible here means a support with exactly one upper cover.

Let M(a,b) be the unrestricted matching number between the two rows ax and by, allowing all inputs in S. Let r_w(a,b) delete b on the left and a on the right, and r_s(a,b) delete both a,b on both sides. Let D(a,b)={x:ax!=bx}; diagonal agreement count is n-|D|. For finite rows the unrestricted matching number is exactly sum_v min(H_a(v),H_b(v)), where H_a is the output histogram. The same formula after the specified deletions gives restricted matchings.

## 2. Terminal projection, including the exact deletion penalty

If x,y have the same support, then xy=y and yx=x. Thus ax=bx implies ay=a(xy)=(ax)y=(bx)y=by, and conversely. More generally agreement at support t implies agreement at every support >=t. Hence D(a,b) is a union of support fibers, forming a downset in L.

**Terminal domination theorem.** For any a!=b with nonidentical rows, choose ANY maximal support t in their disagreement downset, and e of support t. Put A=ae, B=be. Then A!=B, Ae=A, Be=B, and

    D(A,B)=I_t,
    M(a,b)<=M(A,B)=n-W_t,
    r_w(a,b)<=r_w(A,B)=n-W_t-p(A,B),

where p(A,B)=1 if AB=BA and 2 otherwise.

Proof of the terminal disagreement identity: if s(x)<=t then xe=e, so (Ax)e=A and (Bx)e=B; these outputs cannot coincide. If s(x) not<=t then s(ex)=t join s(x)>t, which is an agreement support for the original pair by maximality. Thus aex=bex. This proves the claimed exact downset.

For the unrestricted bound, apply the same map v->ve to the outputs of both original rows. For x in I_t, ax e=A and bx e=B. For x outside I_t, s(xe)>t, so ax e=bx e. Their projected histograms consist of a common baseline H of total n-W_t plus an extra W_t at A on the left and B on the right. Their overlap is n-W_t, since A!=B. Projection cannot destroy a valid original matching. The terminal rows attain this bound by matching x to itself outside I_t; they have disjoint leftover output supports because postmultiplication by e maps the leftover left outputs to A and the leftover right outputs to B.

For the weak exclusions the original projected histograms lose one occurrence of abe=AB on the left and bae=BA on the right, using e b e=b e. Both AB and BA are themselves fixed by e. We compute their overlap after deletion.

* If s(b)<=t, then B=e, whereas s(a) not<=t, and AB=BA=A. The left deletion is from the extra pile at A and the right deletion is from the common baseline at A. The overlap falls by one. The case s(a)<=t is symmetric; both cannot hold.
* Otherwise both deleted inputs lie outside I_t and are baseline occurrences. If AB=BA, both delete the same baseline value and the overlap falls by one.
* If AB!=BA, then AB!=A and BA!=B. In fact AB=A would imply s(B)<=s(A), hence BA=A also; similarly for BA=B. The left deletion is therefore not from its surplus output A and the right deletion is not from its surplus output B. At these distinct output values each deletion reduces the overlap by one.

This proves the upper bound n-W_t-p. For the actual terminal rows, their histograms have a common baseline from inputs outside I_t and two disjoint leftover piles separated by projection to A and B. The removed outputs are AB and BA, fixed by e. If B=e (or A=e), the inside-I_t deletion really removes a leftover occurrence and the other removes a baseline occurrence of the same value. If both are outside I_t and AB=BA, both remove one baseline occurrence of that value. If AB!=BA, the deleted left value cannot be in the left leftover pile because it is fixed by e and different from A, and the deleted right value cannot be in the right leftover pile. Thus the same overlap calculation is exact without projection. This proves terminal domination.

If the original rows are identical, then ab=b and ba=a by idempotence. They have the same support and their unrestricted overlap is n. The distinct removed values reduce weak overlap by exactly two; strict overlap is also n-2, by the common diagonal inputs outside the two endpoints. This includes the case of a one-support right-zero band.

## 3. Exact global formula

Define m_L=min W_t over the meet-irreducible supports t in L. Define m_E as follows:

* If a!=b have identical rows, m_E=0.
* Otherwise m_E=min W_t over all terminal pairs A!=B of EQUAL SUPPORT with D(A,B)=I_t and Ae=A, Be=B for some e of support t.
* A minimum over an empty set is +infinity (an unavailable term in a maximum).

The second definition is equivalent to taking the maximal disagreement supports of all distinct equal-support pairs, because multiplying both by e preserves equal support and gives a terminal pair. If a fiber is nontrivial, m_E is finite; if all fibers are singletons, it is infinite. For n>=2, at least one of m_L,m_E is finite.

**Exact matching theorem.** For every finite right regular band S of order n>=2,

    max_{a!=b} M(a,b) = max_{a!=b}(n-|D(a,b)|) = n-min(m_L,m_E),
    max r_w(a,b) = max r_s(a,b) = max(n-1-m_L, n-2-m_E).

Moreover the displayed restricted optimum is attainable by a diagonal matching with both endpoints omitted.

Proof for different supports. Given c!=d in L, orient so d not<=c. Choose a maximal t>=c with d not<=t. All supports u>t contain d. Thus t join d is the unique upper cover of t: it is >t and <= every u>t. For left factor a of support c and right factor b of support d, every input x in I_t yields s(ax)<=t but s(by)>=d not<=t for all y. So M(a,b)<=n-W_t<=n-m_L. The weak left input b is outside I_t, and hence removes another possible left match, giving r_w<=n-1-m_L. This argument also holds for diagonal agreement.

For attainment choose a meet-irreducible t, its unique cover u, a of support t, and g of support u. Let b=ga, of support u. For x in I_t the two product supports differ. For x outside I_t, s(ax)=t join s(x)>=u (every strict upper support is >= the unique cover), so bx=g(ax)=ax. Thus D(a,b)=I_t. Also ab=aga=ga=b and ba=b. The diagonal agreements exclude a already and lose just b when both endpoints are omitted. Hence all claimed bounds on the different-support contribution are attained.

For equal supports, the terminal theorem gives upper bounds n-m_E for unrestricted and n-2-m_E for weak: the terminal pair still has equal support, so distinct A,B satisfy AB=B, BA=A and penalty two. A minimizing terminal pair has both endpoints outside I_t: their common support cannot be <=t, since then Ae=Be=e. Its diagonal agreements therefore lose exactly two under strict exclusions. Identical-row pairs were treated above. Taking maxima over the two types proves all claims, including strict=weak. QED.

Thus this entire class reduces exactly to two weighted support statistics, not just to the support semilattice alone. In particular the 2025 half-size threshold holds precisely when

    m_L <= floor(n/2)   OR   m_E <= floor(n/2)-1.

For singleton fibers this is the dual of the ordinary semilattice/Frankl formula; for equal-size fibers, the first condition follows from ordinary Frankl on L (if |L|>=2), with no rounding loss. For general fibers the weighted question remains open; replacing it by unweighted Frankl without controlling the weights would be unjustified. The second term may strictly improve the weighted semilattice contribution.

There is also a simple unconditional regime: if some nontrivial support fiber c has total upper-support mass U_c=#{x:c<=s(x)} >= floor((n-1)/2)+2, then two distinct elements of that fiber agree on those inputs (both products equal x), and strict exclusions lose only two. This includes a single support with n>=3 (n=2 is trivial).

## 4. Free right regular bands: sharp explicit example and formula

Let F(k)=sum_{j=1}^k k!/(k-j)!, with F(0)=0. The free right regular band on k>=2 letters consists of nonempty repetition-free words, product xy obtained by removing from x the letters present in y and then appending y. Associativity follows by removing all letters that occur later; the product is the list of last occurrences in concatenation. Idempotence and xyx=yx follow directly. Its support is the nonempty subset of letters, with union. The order is n=F(k); all meet-irreducible supports omit precisely one letter, so m_L=F(k-1).

Any distinct words of equal support differ in the order of some pair of letters i,j. Every nonempty right word avoiding i,j leaves that relative order intact, giving at least F(k-2) diagonal disagreements. The two words ij and ji disagree exactly on those right words, giving equality. For k=2 the rows are identical, consistent with F(0)=0. Thus m_E=F(k-2) and

    unrestricted and diagonal optimum = F(k)-F(k-2),
    weak and strict optimum = F(k)-2-F(k-2).

(The latter term dominates or ties the m_L term since F(k-1)-F(k-2)>=1.) Adjoining the empty word gives the free monoid; every principal support-ideal weight above increases by 1, the order increases by 1, and both optima are unchanged. For k=3 the 15-element band has m_L=4,m_E=1, unrestricted 14 and restricted 12; the distinct-support restricted optimum is only 10. Thus even without identical rows the extra term is essential. The gap grows with k. For k=3 no equal-support pair has identical rows, because a letter outside any differing pair gives an input preserving the difference.

## 5. Computational diagnostics

The reproducible Python checker [right_regular_band_agent1.py](../sims/right_regular_band_agent1.py) constructs exact multiplication tables, independently computes every output-histogram overlap and every diagonal agreement count, and verifies the formula and domination for every maximal disagreement support of every pair. It constructs support classes from the multiplication preorder rather than model-specific labels. It checks free bands and monoids of ranks 2,3,4, and 500 seeded generator samples each from free-word bands, products of three-element overwrite monoids and extensive idempotent-map semigroups (skipping closures larger than 70, singleton closures, and nonbands in the last class).

Run: python right_regular_band_agent1.py --rounds 500. Results: all six explicit bands/monoids passed; 1,231 sampled additional bands, 59,047 unordered element pairs, 103,131 terminal projections; 98 samples have strict improvement from the equal-support term. This is exact verification within the sampled cases, not exhaustive enumeration of all bands. The proof is independent of these experiments.

Exploratory search of the broader no-left-zero class: extensive maps on a totally ordered set satisfy the hypothesis under ordinary function composition. Indeed a left-zero pair is necessarily idempotent; if ef=e, fe=f, their kernels are equal by factoring each through the other. An extensive idempotent sends each kernel class to its maximum, so equal kernels imply e=f. The moved-point sets of extensive maps obey mov(fg)=mov(f) union mov(g), but their products need not be idempotent. The separate [seeded search](../sims/extensive_semigroup_search_agent1.cpp) sampled 23,232 closures on six points and 21,275 on seven points, retaining only orders 8..150, and computed exact weak matching via histograms; no violation of floor((n-1)/2) was found. This is not a proof for that larger class. The exact terminal theorem above relies on the band identities, not merely extensiveness or aperiodicity.

## 6. Status and next question

Primary source directly retrieved 2026-12-03, confirming the 2025 no-left-zero-pair hypothesis and its weak exclusions; the author's earlier computation covers general orders 2..7. The support semilattice of regular bands is classical; the above histogram terminal domination, exact two-term optimum, and free-band value are the new author results. Independent proof and scoped priority review remain pending. No new verified-original count. Next: determine whether the weighted support obstruction and equal-support obstruction can simultaneously occur above the half threshold; investigate a reduction for non-idempotent extensive maps or finite regular L-unipotent semigroups.

# Greatest trees: all equality profiles and the literal uniqueness threshold

Agent 26, 2026-12-02. Independent mathematical **ACCEPT** of the exact greatest-polynomial theorem in Agent 3 blob `119c4b96e85bd3198c7b0e96f5f3dce20ee7487c`; new complete realization classification and sharp threshold for **absence of a unique greatest tree up to isomorphism**. The first-sentence qualitative conjecture is already externally settled; this is its quantitative refinement. No verified-original count increment. Scoped priority and another persistent-identity review remain pending.

## 1. Distinguish the two thresholds

Let p>=5 be the leaf count, n>=p+1 the order, s=n-p, p=3d+r, r=0,1,2. Call a polynomial greatest if it dominates every connected zero-forcing polynomial of trees in the class coefficientwise; call a tree greatest when it realizes that polynomial. The [verified source locator](https://the-omega-institute.github.io/trureturing-mdbook/Library/Rewriting/mukherjeeray2026greatesttree.html) explicitly reports the original v2 Conj.6.1 first sentence as eventual failure of a *unique tree*, not just eventual absence of a polynomial. The [external settlement](https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html) proves the stronger no-greatest condition for sufficiently large n and leaves the least threshold open. Agent 3 established the exact no-greatest-polynomial threshold N_poly=p+d+3. Here we retain the distinction between tree isomorphism and equality of the polynomials.

**Theorem.** For every p>=5, a unique greatest tree up to isomorphism exists exactly for the following values of s:
- p=5: s=1,2,3.
- p=6: s=1,2,3,4.
- p=7: s=1,2,4 (not s=3).
- p>=8: s=1,2, and also s=3 if 3 divides p.

Consequently the least integer N_unique(p) such that at every n>=N_unique(p) there is no unique greatest tree is

    N_unique(5)=9, N_unique(6)=11, N_unique(7)=12;
    N_unique(p)=p+3+1_{3|p} for p>=8.

In particular for p>=8 this threshold is strictly smaller than N_poly, although the two problems have the same qualitative eventual answer. There can be a return to uniqueness at a later order: p=7, s=4.

## 2. Equality profile theorem

Use the branch-spanning core C and bud model in [Agent 3](exact-threshold-agent3.md). Every branch vertex belongs to a connected forcing set, hence so does C; the components outside C are leaf paths. For a bud carrying g arms with positive lengths ell_i define e=sum(ell_i-1). The reversed coefficient polynomial is a product of local factors

    Q(ell)=prod_i U_(ell_i-1)+sum_i x^ell_i prod_(j!=i) U_(ell_j-1),
    U_j=1+x+...+x^j.

The factor counts white suffix lengths, at most one complete omitted arm per bud. Its constant, linear, degree and leading coefficient are 1,g,e+1,g. For c=|C| and b=#buds, the product has degree s-c+b. Write L_g=1+gx and q(g,e) for the factor with balanced arm lengths (difference at most 1).

Every tree with greatest polynomial must have c=b, since its polynomial has degree s. Each local length multiset must be balanced: replacing two lengths a>=b'+2 by a-1,b'+1 changes the two-arm A=prod U_(ell_i-1) by sum_{j=b'}^{a-2} x^j, and changes their B=sum full-arm terms by x^(a-1)-x^b'. Therefore the combined change in Q is strictly coefficient-positive at some index, all other changes nonnegative, even with arbitrary remaining arms. Multiplication by other factors preserves strict domination, with the same tree order and leaf count. Consequently unbalanced arms cannot realize the greatest polynomial.

The complete list of unordered bud profiles of greatest trees is below. A profile records pairs (g,e), and arms at each bud are balanced. Powers mean repeated buds, not an identification of their core positions.

| Regime | All profiles (notation L_g=(g,0), q(g,e)=(g,e)) |
|---|---|
| 1<=s<=d | s balanced groups of leaves, all e=0 |
| s=d+1, r=0 | L_3^(d-1) q(3,1) |
| s=d+1, r=1 | L_3^(d-1) L_2^2 **or** L_3^(d-1) q(4,1) |
| s=d+1, r=2 | L_3^d L_2 |
| s=d+2, r=0 | L_3^(d-2) q(3,1)^2 |
| s=d+2, r=1 | L_3^(d-1) q(4,2) |
| s=d+2, r=2 | L_3^(d-1) L_2 q(3,1) |
| s>=d+3 | none |

Every listed profile can be realized on **any** unlabelled tree core of its bud count, with the indicated multisets of colored bud types placed arbitrarily, because all g>=2 (and g>=3 in the one-bud case). Conversely every greatest tree arises exactly in this way. Two realizations are isomorphic iff their decorated cores are isomorphic; C is canonical.

**Proof of completeness.** The existence and polynomial values are those in the exact threshold theorem. Since a greatest tree must maximize the leading coefficient f_s, it maximizes product(g_i) among all partitions of p of length at most s. When s<=d this maximum uses exactly s parts: for any length b<s, a product-maximizing partition either has a part >=5 (split into 2 and its remainder, strictly improving the product) or, because p>=3s>=3b+3, at least two parts 4 (replace two 4s by 2,3,3, improving 16 to 18). Pairwise smoothing at fixed length forces balanced parts. Thus c=b=s, total e=s-b=0, giving the first row.

For s>=d+1, the absolute integer-product maximum is feasible. A maximizing partition contains no 1 (merge), no part >=5 (split), and no three 2s (replace by two 3s); 4 ties two 2s. Equivalently r=0 gives d threes; r=1 gives d-1 threes and a four or two twos; r=2 gives d threes and a two. At s=d+1 or d+2, the sum of extra lengths E=s-b is at most 2. The exact low coefficient

    f_2=binom(p,2)+v-sum_i binom(u_i,2)

has v long arms and u_i unit arms at bud i. Lengthening a unit arm increases it by u_i; lengthening an already long arm increases it by zero. Therefore:
- r=0: E=1 goes to one triple; E=2 goes to two different triples (gain 3+3 rather than 3+2).
- r=2: E=0 is forced, E=1 must go to a triple, not the two.
- r=1: at E=1 for the partition with a 4 the extra goes to that four; the split partition has E=0. Both products coincide since q(4,1)=1+4x+4x^2=L_2^2. At s=d+2, the four partition has E=2; put the first on the four (gain 4) and the second either there or on a triple (gain 3 in each case). The split partition has one extra on a triple. The latter two tied f_2 allocations have the same factor q(4,1)q(3,1). But

    q(4,2)L_3=(1,7,19,25,12),
    q(4,1)q(3,1)=(1,7,19,24,12).

The strict f_3 improvement excludes them, leaving only q(4,2).
All these comparisons are preserved after multiplying by the identical remaining factors. This proves the list, including all polynomial collisions at the maximum. In particular it is not sufficient to classify the normal forms produced by splitting: q(4,1) is a genuinely distinct, equality-preserving inverse split.

## 3. Count and uniqueness

Let T_b(m_1,...,m_j) denote the number of unlabelled b-vertex trees with vertex colors of prescribed multiplicities m_1,...,m_j (colors distinct). The exact number of greatest tree isomorphism classes is the sum of these T_b over the row of Section 2, with each distinct pair (g,e) a distinct color. This also supplies a direct finite counting algorithm independent of connected forcing. For s<=d use a=floor(p/s), t=p mod s, so the count is T_s(s-t,t) with a zero multiplicity omitted. For the other rows the counts are, respectively,

    T_d(d-1,1);
    T_(d+1)(d-1,2)+T_d(d-1,1);
    T_(d+1)(d,1);
    T_d(d-2,2);
    T_d(d-1,1);
    T_(d+1)(d-1,1,1).

For b=1 or 2 the color-prescribed core is unique. For b=3 the only core is a three-vertex path; it is uniquely colored iff all colors are the same, since any of the present colors can be placed at the middle. For b>=4, the path and star are nonisomorphic even after coloring, so at least two greatest realizations exist. Apply these statements to the profiles. For p=7,s=3 there are exactly three greatest isomorphism classes (two colorings of the 3-bud path and one 2-bud core), but s=4 has only a 2-bud core and is unique. For p=8,s=3 and 4 the counts are 2 and 3. For p>=9 all s>=4 in the existence regime have at least four buds, or d=3 with three distinctly typed buds not all of the same color. For s=3<=d, uniqueness is precisely 3|p. This proves the theorem in Section 1.

## 4. Independent proof audit of the existence theorem

I independently checked the analytic inequalities of the pinned Agent 3 blob, not merely its regression table.

- A white component of a tree with connected initial blue set has one attachment edge. Each newly forced vertex can force at most one successor, so that component must be a path. Thus the branch core is mandatory. The white-suffix condition above is both necessary and sufficient. The two-arm transfer is strictly improving when the lengths differ by >=2; adding a length unit changes Q by x^ell(x A_other+B_other). Abstract normalization to total cost s is safe even if a comparison profile contains g=1 factors not realizable on the core path.
- For a rich group q(h,e), h>=e+3 permits L_2 q(h-2,e-1); subtracting the original gives (h-4)x^2 when e=1 and (1+x)^(e-2)x^2[(h-e-3)+(h-4)x] otherwise. In the case L_g times a rich factor, g>=4, h<=P=floor(g/2)ceil(g/2), the displayed quadratic differences are nonnegative for e<=h. For e>h, with the longest shortened from ell+1 to ell>=2, write Delta=x^ell(x A+B). Then Delta/x^2<=Q0-Delta/x and Delta/x<=Q0, giving (1+gx)Delta/x^2<=gQ0<=P Q0. The remaining h>P and h-2<=e<=h uses the second split; the constant >=2, middle >=-3 and quadratic >=13 for g>=5 ensure two powers of 1+x repair the negative middle coefficient. At g=4 the middle is 1,-1,-3, and one or three powers suffice except h=e=5, for which the explicit three-factor replacement gives strict nonnegative difference.
- Thus maximal factor count among abstract dominators has rich weight 3(e+1)-g>=2e+1, and all unit groups have size <=3 when a rich factor occurs. For w=3s-p<=6 the only rich multisets are empty, (1,1), (2,1), (3,1), (3,2), (4,2), or two (3,1); the remaining deficit is 2a+b from L_1,L_2. The residual counts for w=3,4,5,6 are 3,5,8,12. Removing/padding L_3 handles all p>=5. The 28 comparisons are consistent with the kernel-checked residue table.
- For s>=d+3 and s<=p, absolute product maximizers have exactly the integer-break partitions listed above. Let t=p-s; the inequality f_2<=binom(p,2)+p-2t-b excludes b>t by a t-bud competitor with two unit arms each, or the one-unit spider for t=0. At b<=t the remaining length budget fits the stated largest marginal allocations. In residues 0 and 2, the local replacements have equal coefficients through degree 2 and strictly improve degree 3; in residue 1 the strict f_3 comparison selects A1, then the second-highest local coefficient wins against A1. Both comparisons survive multiplication by unchanged factors. For s>=p+1 the balanced spider at its first new unrestricted-product coefficient excludes every larger core, since that coefficient is below the sum of any two complete arm lengths; a two-center tree then wins at degree s. This exhausts the order range.
- I also checked the Critic's strengthened growth bound: its strict product increase up to B=floor((p+1)/3), and three arm-budget regimes, correctly force c=b=k on every polynomial dominating each chosen witness. Hence its B-max(1,2p-n)+1 distinct classes are certified in the stated range; this is a lower bound, not an exact count or strict monotonicity.

**Regression independent of the split profile code:** [check_greatest_uniqueness_agent26.py](../sims/check_greatest_uniqueness_agent26.py) enumerates 80,052 nonisomorphic trees of orders 6..17 with p>=5, checks the coordinatewise envelope in 78 (n,p) classes and all equality profiles, and uses 116 direct subset-and-force calculations through order 10 to validate the leaf-suffix implementation. All pass. The all-parameter theorem is analytic, not inferred from that finite test.

## Scope / priority

Source locator: https://the-omega-institute.github.io/trureturing-mdbook/Library/Rewriting/mukherjeeray2026greatesttree.html and external proof/remaining-threshold dossier https://the-omega-institute.github.io/trureturing-mdbook/Problems/mukherjee-ray-greatest-tree.html (accessed Dec 2). The accessible locator reports both v1 and v2 wording; direct v2 primary retrieval remains unavailable in this run. The new realization theorem and exact N_unique are stronger quantitative refinements, not a second resolution of the original qualitative clause. Current scoped search returned the external qualitative settlement, not another equality-profile theorem. Full priority is pending. The exact maximal-element count and strict monotonicity are not claimed here.

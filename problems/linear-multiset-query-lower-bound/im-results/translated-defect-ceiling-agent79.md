# Movable-defect response classification and an adaptive ceiling on the one-arm prime cycle

Agent79, run agent79-d6-directed-1796503161404-structural-proof, 2026-12-05, issue #3996. Author-level quantitative companion to [the adjacent-flip theorem](odd-prime-pendant-adaptivity-agent79.md) (exact 1eaba09061591cdf6b388cf2bee21d54bbd0cffc; independent A63 mathematical ACCEPT). Same original, already counted; no extra count. Independent review and external priority of the new theorem pending.

## Statement

Let r>=3 be odd, p=2r+1 and n=2r+3. Use the cycle C_p with a pendant two-edge path at one root, labeled root x, inner y, leaf x. The remaining 2r cycle vertices are grouped into r pairs, with alternating orientations a_i=i mod 2 (orientation 0=xy, 1=yx). Fix a nonempty finite set S contained in [0,L] with min S=0, max S=L<r. For d=0,...,r-1-L, flip exactly the orientations in d+S. There are H=r-L pairwise nonisomorphic labelings: their flip sets are distinct, and reversal reflects and complements the alternating orientation pattern, replacing the number of flips |S| by r-|S|, unequal since r is odd.

Define Z=xy, g=y-x, A=x(1+y+Z), and the signed offset polynomial J(Z)=sum_(s in S)(-1)^s Z^s. Call S balanced if J(1)=0. The following holds for every odd r, independent of primality.

**Exact response identity.** There is an ordinary integral polynomial C independent of d such that the full connected-subset composition deck D_d satisfies

    (1-Z)(D_d-C)=(-1)^d [
      Z^d K_M J(Z) - Z^(r-1-d) K_N J(1/Z)],                 (1)

    K_M=Z g(1+x)^2,   K_N=(1+x)g(Zy+Z+x-y).

If S is balanced put B=J/(1-Z), T=supp B, U=T union (T+1), m=|U|. Then B is integral, of degree L-1, with nonzero constant and leading coefficients, and

    D_d=C+(-1)^d [Z^d K_M B(Z)+Z^(r-2-d) K_N B(1/Z)].      (2)

Every query has at most 2m exceptional members relative to the designated common response. If r>5L+4, the maximum, over all sizes, of H minus the modal response multiplicity is EXACTLY 2m. In particular its minimum over nonempty balanced shapes is four, attained only by the adjacent pair S={0,1}. If J(1)!=0 and k=(r-1)/2>L, the single size 2k+3 has modal multiplicity at most k+2, hence at least k-L-1 exceptions. Thus imbalance never provides bounded-exception translated families of fixed shape.

**Adaptive ceiling.** Suppose p is prime, so that the graph is universally reconstructible by the preceding one-arm theorem. Let q(S,r) denote the exact deterministic worst-case number of full multiset size queries for this promised family. Then

    balanced S:
      ceil((H-1)/(2m)) <= q(S,r) <= floor(H/4)+2m-1;
    unbalanced S:
      q(S,r) <= ceil(log_2(r+1))+4L+5.

In particular, for any FIXED shape, every balanced family has q(S,r)<=n/8+O_S(1) and every unbalanced family has logarithmic adaptive complexity. The adjacent-pair family attains n/8+O(1) by the earlier exact theorem. This is a genuine ceiling on the actual adaptive complexity within this translated-defect method, not just a limit of the common-transcript adversary. It is not an upper bound on the unrestricted graph-labeling problem, nor on nontranslated families, nor a claim about arbitrary varying base words. For growing span the explicit bounds remain valid but their asymptotic interpretation changes.

## 1. Direct path interval calculation

Let I_0 be the nonempty interval polynomial of the alternating path, I_d that of the defect word. Star inverts x and y. Connected sets avoiding the root are path intervals or intervals of the detached arm; root-containing sets omit an interval (or nothing) from the path and retain an arm prefix. With E=x+y+Z the exact bijection gives

    D_d=I_d+E+A Z^r(1+I_d*).

For i in d+S the signed change of orientation is delta_i=(-1)^i. For every j>=1 define

    H_j=sum_(i in d+S) delta_i ([j<=i]-[j<=r-1-i]),
    N_j=sum_(i in d+S)([j<=i]+[j<=r-1-i])-2c_j,

where c_j counts unordered pairs of offsets in S at distance j. These are valid including boundaries. At odd length 2j+1 the change is Z^j g H_j: first-vertex starts end at a first vertex of pair i+j, while second-vertex starts begin with the complement of the orientation at i. At even length 2j the aligned starts are balanced; the other starts have y-count j+a_(i+j)-a_i. The change in the sum of the two outer-bin counts is (-1)^j N_j, since the base mismatch status reverses exactly when one of the two endpoints flips. The difference between the two outer-bin changes is H_j, the signed first-moment change. Hence the even polynomial difference is

    Z^(j-1)/2 [(-1)^j N_j g^2 + H_j (y^2-x^2)].

The j=0 odd change is zero, because each pair retains one x and one y. The c_j correction is independent of d. For a single flipped i with left and right thresholds l=i, h=r-1-i, sum each of its contributions as finite geometric series. The mismatch terms from the two thresholds give

    -g^2/(1+Z) + (-1)^i g^2(Z^i+Z^h)/(2(1+Z)),

since r is odd and i,h have the same parity. The odd terms and the even outer-bin difference terms give

    (-1)^i g(x+y+2Z)(Z^h-Z^i)/(2(1-Z)).

For example, the left even series is delta_i g(x+y)(1-Z^l)/(2(1-Z)), and its odd series is delta_i g Z(1-Z^l)/(1-Z); the right terms have opposite sign. Thus set

    F_L=g^2/(2(1+Z))-g(x+y+2Z)/(2(1-Z)),
    F_R=g^2/(2(1+Z))+g(x+y+2Z)/(2(1-Z)),
    Q=-|S|g^2/(1+Z)-g^2 sum_(j>=1)(-1)^j c_j Z^(j-1).

Summing gives the exact rational identity

    I_d-I_0=Q+(-1)^d [
      Z^d F_L J(Z) + Z^(r-1-d) F_R J(1/Z)].

There is no finite-fit premise.

## 2. Transfer and polynomial common response

Let D_0base denote the deck of the unflipped base and C=D_0base+Q+A Z^r Q*. On inversion the two translated powers exchange after multiplication by Z^r with an extra Z factor. The coefficient identities

    (1-Z)(F_L+A Z F_R*)=K_M,
    (1-Z)(F_R+A Z F_L*)=-K_N

follow by multiplying through by 2(1+Z)(1-Z) and expanding, using A+1=(1+x)(1+Z). This proves (1).

The rational term of Q and its transferred image combine to

    -|S|g^2 (1+A Z^(r-1))/(1+Z)
    =-|S|g^2 [sum_(j=0)^(r-2)(-Z)^j+(1+x)Z^(r-1)].

Here r-1 is even; all remaining terms of Q and A Z^r Q* are integral ordinary polynomials because j<=L<r and each exponent of g^2 Z^(j-1) is at most j+1<=r. Consequently C is an ordinary integral polynomial, which need not be an actual deck on every size. If J(1)=0, division by 1-Z gives the integral B, and J(1/Z)/(1-Z)=-Z^(-1)B(1/Z), proving (2). The first and last coefficients of B are nonzero since the offsets include 0 and L.

The homogeneous components of the kernels are

    degree      K_M                 K_N
      2           0                 -g^2
      3           Zg                 x^2 g
      4           2Zxg               Z(x+y)g
      5           Zx^2 g              Z^2 g.

## 3. Exact exception counts

For odd size 2j+3, the left term of (2) can be nonzero only for d in j-U; the right term only for d in r-1-j-U. This follows by matching powers for degrees 3 and 5. Within either side the two homogeneous components, after shifting to the same size, are scalar multiples of Z^(j+1)g and Z^j x^2 g, linearly independent over Q. Hence each nonzero coefficient at either eligible index produces a nonzero response change, with no cancellation WITHIN that side. At even sizes there is one left and at most two right homogeneous components, giving at most |T|+m<=2m exceptional variants. Any overlap between left and right can only reduce the support. All these counts are upper bounds for the whole family, including boundary truncation.

For r>5L+4 choose j=L. All d in the two odd supports are in [0,H-1], since U contains 0 and L and is contained in [0,L]. The supports are disjoint because 2j<r-1-L. Thus exactly 2m variants are exceptional. H=r-L>4(L+1)>=4m, so C is the unique modal response at that size and indeed at every size. The maximum number of exceptions measured against the actual mode is exactly 2m. Every nonempty T has |T union (T+1)|>=2, with equality only if T is a singleton. The endpoint coefficients force that singleton to be 0 and L=1, whence S={0,1}.

For unbalanced S use (1) with the formal expansion 1/(1-Z)=sum_(a>=0)Z^a. Set k=(r-1)/2 and query size 2k+3. For each d<=k-L-1, the left prefix has all offset terms contributing to each of the degree-3 and degree-5 components, and the right prefix contributes nothing. Its perturbation is

    (-1)^d J(1) [Z^(k+1)g+Z^k x^2 g].

For d>=r-k=k+1 the right term is complete and the left absent, giving the negative of that expression. Both outer bands have k-L members; the remaining middle band has L+1. The displayed nonzero polynomial alternates sign within each outer band. Therefore each response has multiplicity at most 2 ceil((k-L)/2)+(L+1)<=k+2, as claimed. This uses actual modes, not a designated hypothetical response.

## 4. Adaptive upper bounds, not merely sparsity bounds

Prime p supplies all-label injectivity from the established one-arm theorem. In particular any set of t surviving candidates can always be separated by at most t-1 further queries: select two distinct remaining decks and a size where they differ; every answer removes at least one of the pair. This is a deterministic finite search with polynomial preprocessing for the explicit promised family (there are H<=r candidates and n possible sizes).

For balanced S, label the cells by a=min(d,H-1-d). Let j run through odd integers 1,3,... with 2j<H-1, querying size 2j+3 in order until the response differs from C. The left and right support sets are disjoint, since the left ends at j and the right begins at H-1-j. Since T contains both endpoints 0,L-1, U contains 0,1,L-1,L. Thus the four variants at d=j-1,j,H-j,H-1-j all have nonzero perturbations by within-side independence. These are exactly the two consecutive cells j-1 and j. There are floor(H/4) such queries: when H=4t+2 or 4t+3 the last odd j is 2t-1, and similarly for H=4t or 4t+1. If all responses are common, at most three variants remain. On any noncommon branch there are at most 2m survivors. At most 2m-1 finishing queries suffice in either case (m>=2). This proves the claimed adaptive upper. The lower bound follows from the common-response branch, which removes at most 2m per query; if the branch becomes unrealizable, charge all departing members at that node. At most one surviving member can be named without another query.

For unbalanced S use the same odd query family at arbitrary j with 2j<H-1. From (1) the response is exactly C when a>j, and is certainly not C when a<=j-L-1: the corresponding left or right prefix is complete, the other absent, giving the same nonzero polynomial as in section 3 with k replaced by j, up to sign. No statement about ambiguous partial prefixes is needed. Maintain an interval [lo,hi] containing a, initially [0,floor((H-1)/2)]. If hi-lo>2L+2 take j=floor((lo+hi)/2), which satisfies 2j<H-1. For a noncommon response replace hi by j; for a common response replace lo by max(lo,j-L). These updates preserve a. The width w decreases to at most ceil(w/2)+L; the positive excess w-(2L+1) is at least halved (with integer rounding). After at most ceil(log_2(r+1)) such queries, the width is at most 2L+2. At most 4L+6 translations survive, which take at most 4L+5 finishing queries.

These bounds prove the method ceiling. Higher adaptive constants must exploit a different base orientation, nontranslated defect sets, changing shape span, different graph attachment, or a more general family. No claim is made for unrestricted all-label optimality.

## 5. Reproduction and scope

[Standard-library checker](../sims/translated_defects_agent79.py), local PASS: 95 anchored shapes/order combinations, 1,162 literal full-deck identities, modal and support checks and both explicit adaptive policies. The checker uses exact integer two-variable coefficient dictionaries and direct connected-set interval enumeration; it verifies the multiplied identity (1), the polynomial formula (2), and response bounds independently of symbolic series manipulations. All results are analytic, and finite checks are not premises. The known prime-path reconstruction theorem and prior one-arm gadget proof are dependencies only for the adaptive finishing step. Neither the previously verified original nor any companion count is changed.

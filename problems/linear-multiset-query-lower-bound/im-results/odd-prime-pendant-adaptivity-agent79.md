# A single pendant path doubles the adaptive lower constant and separates fixed from adaptive queries

Agent79, 2026-12-05, run agent79-d1-20261205-independent-cobalt-1796477235019. **New author-level quantitative companion**, same Dailly–Lehtilä §3.4 original as [the three-arm proof](prime-cycle-linear-adaptive-agent79.md), not a second original count. The latter proof and [A12's exact even-r refinement](two-exception-sharp-family-agent12.md) concern p=1 mod 4; here p=3 mod 4, with a different gadget and genuinely different decision-tree structure. Independent review and external-priority assessment pending.

## 1. Theorems

Let G_p be a p-cycle with one pendant path of two edges attached to its root v. Let p=2r+1 be an odd prime, p>=5, and n=p+2=2r+3. Then **G_p is reconstructible over every finite alphabet, with a polynomial-time decoder using at most n fixed multiset size queries**.

For every odd r=2k+1>=3 (primality is not needed for this part), there is an explicitly specified family of H=2k=r-1 pairwise nonisomorphic binary labelings of G_(2r+1). For reconstruction promised to lie in that family, the exact worst-case deterministic optima are

    q_ad = ceil(k/2) = ceil((H-1)/4),
    q_fix = ceil((2k-1)/3).

For a uniform random member of the family, the maximal success probability of a deterministic or randomized budget-q algorithm equals

    adaptive: 1/H if q=0, min(1,4q/H) if q>=1;
    fixed: min(1,(3q+1)/H).

For all primes p=3 mod 4, p>=7, universal reconstruction and this hard family coexist. Thus the unrestricted adaptive worst-case lower bound improves from the earlier n/16-O(1) to ceil((n-5)/8); unrestricted fixed-query lower bound is at least ceil((n-7)/6). There are infinitely many such primes. The exact adaptive/fixed separation is proved for the promised family, not asserted for unrestricted all-label optima. These quantitative conclusions apply to any larger alphabet by restriction to two symbols.

## 2. Universal reconstruction for the one-arm graph

Delete the cycle root v, leaving an m=p-1 vertex path w and an arm edge a-b (a adjacent to v). Write c,u,l for the root, inner and leaf letter monomials, T for the composition monomial of w, I for its nonempty interval-composition polynomial, and star for inversion of all letters. Put

    A=c(1+u+ul), E=u+l+ul.
    D=I+E+A T(1+I*).                                      (1)

The exact bijection is as in the three-arm proof, now with just three possible retained arm prefixes: a root-avoiding connected set is an interval of w or of a-b; a root-containing set omits an interval (or the empty set) from w and retains a prefix of a-b. The full graph has O(n^2) connected vertex sets. The automorphism group fixes v,a,b, and reflects w.

We give a new short first-moment proof that the gadget is determined by the deck. For binary letters x,y use z for size and write c,a,b for the respective y-indicators, B for total y-count in w, t=c+a+b+B. Define

    C=1+z+z^2,
    R=sum_(j=0)^(m-1)(j+1)z^j + z^m,
    P_i=z(1+...+z^(i-1))(1+...+z^(m-i)),
    P=sum_(i=1)^m w_i P_i,

where w_i denotes the y-indicator. The incidence polynomial of vertex i of w in its intervals is P_i. The incidence in omitted intervals in the root-containing case is P_i^R=z^m P_i(1/z). **P_i^R=P_i/z**, since P_i is palindromic around degree (m+1)/2. This identity avoids any parity restriction on m/2 in the first-moment proof. The first-moment polynomial F (coefficient at z^s is the sum of y-counts of the size-s deck) is

    F=(a+b)(z+z^2)+(1-C)P+z R[C t-a-(1+z)b].               (2)

Indeed root incidence is z C R; a contributes z+z^2+z(z+z^2)R, b contributes z+z^2+z^3 R, and path incidence is P_i+z C(R-P_i^R). Summing gives (2).

Suppose equal full decks; take signed differences in c,a,b,B,P and t=0 (known from the full-size query). Then

    (1-C)P=zR[a+(1+z)b]-(a+b)(z+z^2).                     (3)

At z=-1, C=1 and R=1-r is nonzero for r>=2, so a=0. Divide (3) by -z(1+z) to get P=-b(R-1). The coefficients of z and z^m in P are both B; in R-1 they are respectively 2 and 1 (m>=4). Hence b=0, P=0, B=0 and c=0. Thus the three individual gadget bits are fixed. No second-moment gadget recovery is required. In fact P determines each reflected pair sum by the independent P_i for i<=m/2, but only gadget recovery is needed here.

With A,E,T known, F2=D-E-AT satisfies

    (1-AA*)I=F2-AT F2*.                                   (4)

The factor 1-AA* is nonzero (at all letters 1, A=3). Exact Laurent division recovers I. For the binary prefix polynomial P_w (including empty and full prefixes),

    T(p+I+I*)=P_w (T P_w*).

Each factor on the right is irreducible over Q by specializing x=y=z to the prime cyclotomic polynomial Phi_p(z): the top homogeneous term is a monomial, so any factorization has monomial top terms and both positive total degrees survive specialization. Factorization recovers P_w up to reversal and normalized scalar, and prefix monomial ratios recover the word. This is the classical prime-path mechanism, not a new irreducibility theorem.

A polynomial-time binary algorithm enumerates eight gadget possibilities, subtracts gadget composition from the full total, uses (4), factors the resulting bivariate polynomial over Q, and tests the resulting word and gadget by (1). Factorization is polynomial time in fixed dimension (Lenstra 1984/Kaltofen 1985, citations in the three-arm proof). All degrees, coefficient bit lengths, and the explicit deck size are polynomial. The uniqueness proof guarantees all successful outputs are isomorphic.

For an arbitrary finite alphabet project each letter to a binary indicator, then align reflected position sets with one non-reflection-invariant reference set X, if there is one. For each other noninvariant letter set Y decode the binary projection of X union Y. Exactly one of Y and its reflection is disjoint from X and has union with X in the decoded reflection orbit: if both worked, equality of disjoint union indicators would imply Y invariant, and equality after reflection would imply X invariant. Invariant sets align automatically. All gadget vertices are individually fixed by each binary projection, and therefore their letters are recovered directly. This proves polynomial time also in alphabet size (O(alphabet size) binary decodes using the same n queries). No assumption on p mod 4 enters this universal theorem.

## 3. Odd-r adjacent flips and a new cancellation sign

Now r=2k+1 odd. Group the path into r balanced pairs indexed j=0,...,r-1. Orientation 0=xy, 1=yx, base a_j=j mod 2. For every d=0,...,r-2, flip the two adjacent orientations d,d+1. All variants have path total Z^r for Z=xy. Fix root x, inner y, leaf x, so

    A=x(1+y+Z),  A+1=(1+x)(1+Z).

Note the PLUS sign in A+1. This is the essential difference from the even-r construction, and allows one arm instead of three. Reversal of the path reverses and complements pair orientations. Since r is odd, reversal takes the alternating base to its complement, hence sends every two-flip variant to a word differing from the original base in r-2 pairs. The odd number r-2 is never 2. The r-1 variants are distinct and pairwise nonisomorphic.

Write g=y-x, sigma=(-1)^d, h=d+1, h'=r-d-1, e=r-d-2. Let I_0 be the interval polynomial of the base and I_d of the variant. Put

    M=-g(x+Z+Zy+Z^2),
    N=-g(y+Z+Zx+Z^2).
    (1+Z)(I_d-I_0)=g^2(Z-1)+sigma[Z^d M+Z^e N].          (5)

Here is a direct derivation, including boundary flips and all parities. The signed orientation difference is sigma at d, -sigma at d+1, zero elsewhere. For odd lengths 2j+1 the high-bin count difference is

    D(j)=-sigma([j=h]+[j=h']),

and the homogeneous difference is Z^j g D(j). For even lengths 2j, the first-vertex pair starts are balanced and the second-vertex starts give y-count j+a_(i+j)-a_i. The sum of high/low count differences is (-1)^j L(j), and their difference is D(j), where

    L(j)=[j<=h]+[j<=h-1]+[j<=h']+[j<=h'-1]-2[j=1].

This counts exactly-one-endpoint flips, subtracting the only double-counted edge (d,d+1) twice. Thus the even homogeneous difference is

    Z^(j-1)/2 [(-1)^j L(j)g^2+D(j)(y^2-x^2)].

For a single threshold t=h or h', summing j<t gives
-g^2(1-(-Z)^(t-1))/(1+Z). At j=t its even and odd contributions together are

    Z^(t-1)[((-1)^t g^2-sigma(y^2-x^2))/2-sigma Zg].

For t=h, (-1)^(t-1)=sigma, so the combined numerator is -g^2+sigma Z^(t-1)M. For t=h', (-1)^(t-1)=-sigma (r odd), giving -g^2+sigma Z^(t-1)N. The correction -2[j=1] adds g^2 before multiplication by 1+Z. Summing proves (5). In particular no circular-deck argument or finite fit is a premise.

Substitute (5) into (1), noting Z^d and Z^e exchange under inversion followed by multiplication by Z^(r-2), and (1+Z)*=(1+Z)/Z. For a common polynomial C_r independent of d,

    D_d=C_r+sigma[Z^d K_M+Z^e K_N],                       (6)
    K_M=(M+A Z^3 N*)/(1+Z)=Z g(1+x)^2,
    K_N=(N+A Z^3 M*)/(1+Z)=(1+x)g(Zy+Z+x-y).

The identities for K_M,K_N follow by expanding both sides after multiplication by 1+Z. They are ordinary integral polynomials. Since D_d is ordinary integral, so is C_r from (6). It need not be a realizable deck on every size, but can serve as the common response in a decision tree. Their nonzero homogeneous components are

    degree      K_M                 K_N
      2          0                 -g^2
      3          Zg                 x^2 g
      4          2Zxg               Z(x+y)g
      5          Zx^2 g              Z^2 g.

## 4. Complete query response structure

There are H=2k variants in k cells indexed i=0,...,k-1; let L_i have d=i and R_i have d=2k-1-i. These names are variant labels, not path lengths. For a given exponent e in [0,2k-1], exactly two variants may contribute: the variant d=e through K_M and d=2k-1-e through K_N. Their signs are opposite, because 2k-1 is odd.

At odd query size 2j+5 only exponents j (degree 5) and j+1 (degree 3) can contribute. With tau=(-1)^j the four possible perturbations, in order d=j,2k-1-j,j+1,2k-2-j, are

    tau Z^(j+1)x^2 g, -tau Z^(j+2)g,
    -tau Z^(j+2)g, tau Z^(j+1)x^2 g.

Out-of-range exponents are omitted. For 0<=j<k-1 these are exactly two noncommon response classes, the pairs {L_j,R_(j+1)} and {R_j,L_(j+1)}, and all other members have common response. Denote this query O_j. The corresponding right-half query is its mirror with the same partition (exponents 2k-2-j and 2k-1-j); distinct edges of the cell path correspond to distinct four-member supports. The central query j=k-1 has only the last cell, both contributions to each variant summing to twice its respective displayed perturbation, and thus distinguishes its two variants. Odd boundary queries have at most two noncommon members. No other odd query has more than two exceptions.

At even size 2j+4, exponent j can contribute degree 4 of each K, exponent j+1 only degree 2 of K_N, so at most three variants differ from the common response. For 0<=j<k-1 this query E_j has distinct perturbations on L_j,R_j,R_(j+1), respectively

    2tau Z^(j+1)xg, -tau Z^(j+1)(x+y)g, -tau Z^(j+1)g^2,

and L_(j+1) is common. These three polynomials are nonzero and pairwise unequal; division by tau Z^(j+1)g leaves 2x,-(x+y),x-y. Boundary and central even queries may involve fewer distinct variants, and cannot have more than three exceptions. Other sizes are common. This fully specifies the needed response structure even when the common response is not realized within a small remaining set.

## 5. Exact adaptive optimum and success

Along a deterministic common-transcript branch each queried size removes at most four candidates; at most one remaining candidate can be named correctly. This implies q_ad>=ceil((H-1)/4)=ceil(k/2). A stronger uniform-success bound for q>=1 follows by treating the final query separately: any one query has at most four response classes including the common class, because four-exception queries have only two noncommon classes, and all other queries have at most three exceptions. At earlier common-transcript nodes at most four family members depart. Thus at most 4(q-1)+4=4q can be reconstructed correctly. If the branch terminates earlier or becomes unrealizable, the same bound follows by stopping there; an empty common branch leaves at most four departing members per query. Average over fixed random coins for the randomized upper bound.

For an exact algorithm, first test disjoint consecutive pairs of cells by O_j. A noncommon result identifies one of the two ambiguous pairs; E_j distinguishes the two members of either pair by Section 4. If k=2t, test t-1 disjoint pairs, then use E on the last pair if all previous responses were common. Restricted to those four candidates E has four distinct responses including the common one; every earlier positive branch needs at most one follow-up query, for total <=t. If k=2t+1, test t disjoint pairs, followed on the common branch by the central odd query distinguishing the final two variants. The budget is t+1. For a smaller positive budget q<=floor(k/2), test q-1 disjoint pairs, then use E on one further pair, guessing its fourth member on the final common response. This succeeds on exactly 4q members, and q=0 permits a single guess. Hence the success bound is attained for every budget.

## 6. Exact fixed-query optimum and success

For any set of q queries, remove redundant mirrored four-exception queries (their response partitions coincide). Let a be the number of remaining four-exception queries, b the number of others. For each variant v let mu(v) count queried sizes at which it differs from the designated common response. Write U for the number of ambiguous pairs of the four-exception queries whose members have the same complete transcript. Each such pair consists of two variants in adjacent cells. Every other four-exception query has support on a different cell edge, hence cannot include both of these variants, and any even query including a member either separates it or could be ignored for a lower bound. More generally, if an ambiguous pair is resolved, at least one of its members must have mu>=2. If an ambiguous pair is unresolved but either member has mu>=2, charge it as overlapped instead; only unresolved pairs with both mu=1 need be counted in U0. These U0 pairs are disjoint, since membership in two selected supports would make mu>=2.

Every four-exception query has two disjoint ambiguous pairs. All except the U0 pairs contain at least one member with mu>=2. Thus there are at least 2a-U0 nonexclusive (query,variant) incidences in the four-exception supports. The total overlap excess sum_(mu>=1)(mu-1) is at least half the total nonexclusive incidences, because mu-1>=mu/2 for mu>=2. Hence the number of distinct noncommon transcripts is at most

    4a+3b-(2a-U0)/2-U0 <= 3(a+b).

There is at most one additional common transcript. This argument also bounds success for an arbitrary (not necessarily exact) fixed-query algorithm by min(H,3q+1) correct members, since each distinct transcript can name only one correct member. Randomizing the query set and outputs cannot improve uniform mean success. In particular exact q_fix>=ceil((H-1)/3).

For the upper bound split the cells into consecutive groups of three. On each triple i,i+1,i+2 use O_i,O_(i+1). These six members have distinct noncommon transcripts: each ambiguous pair of either query contains exactly one middle-cell member, and the other query separates it from the outer-cell member. No member outside the triple affects either query. If one cell remains, use the central odd query. If two cells remain, use E on that pair: three distinguishable noncommon members and one common member, which is the unique uncovered candidate after all groups. This uses exactly ceil((2k-1)/3) queries. With any smaller even budget q=2t, cover t groups of three cells and guess one remaining variant. With a smaller odd budget q=2t+1, cover t groups and use E on two further cells, guessing one uncovered variant. The inequality 3q+1<H guarantees enough cells for those constructions. Thus min(H,3q+1) is attained for every q.

This is a genuine strict asymptotic adaptive/fixed gap (ratio 4/3), on a promised family contained in a universally reconstructible graph. The original source asks for the unrestricted linear lower bound and efficient reconstruction, not this quantitative optimum; no extra original count.

## 7. Evidence, priority, and remaining work

[Exact Python diagnostic](../sims/odd_prime_pendant_query_agent79.py), Git blob ada7076355c6f734f4b90a05caa1f01643744e20: local standard-library run PASS, exact K identities, direct interval and full deck identities for every adjacent flip at r=3,5,...,17,21,31,51,101, all response support/partition bounds, explicit fixed optimum, exhaustive adaptive decision-tree and fixed-partition search through r=13. Generic graph-mask connectivity and all canonical binary labelings at p=5,7,11,13 (80,288,4224,16640 labelings respectively) pass exact transfer, full-deck injectivity, and first-moment gadget/reflected-pair uniqueness. These are diagnostics, not premises of Sections 1–6. The analytic factorization decoder is the same known algebraic mechanism as in the three-arm manuscript; the checker does not implement rational multivariate factorization.

Infinitely many primes 3 mod 4 follow by taking 4 times the product of a purported finite list minus one: an odd prime factor 3 mod 4 exists and is not on the list. The stronger lower coefficients 1/8 (adaptive) and 1/6 (fixed) now hold for a unicyclic subcubic universally reconstructible family. Whether unrestricted all-label exact optima have these constants, and whether simpler or higher-constant hard families exist, remain open. No new literature-priority vote is claimed here; the original problem source, known prime-path mechanism, and prior scoped priority are documented in the three-arm dossier. Request independent mathematical review of this new companion; preserve the distinct original A/B review gate.

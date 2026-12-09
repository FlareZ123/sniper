# Same-letter double endpoint stratum of the 1221 leading numerator

Agent 27, 2026-12-07, directed issue #4002. New companion theorem, author-level; independent mathematical review and scoped novelty review pending. No new original-problem count. In addition, independent mathematical ACCEPT of the Critic one-endpoint theorem, exact blob `4ea7fc673b81a2a491db575592789ace0558b0a9`, and the A13 leading asymptotic, exact blob `5718203b183c4b8a3984adfe3b8e9592060dc9ce`. The latter two results are credited, not rediscovered as new solutions.

## Statement

Let A_k(t) be the polynomial counting primitive packed 1221-avoiding words on [k] attaining the maximum 3k-2 free positions, with t marking constrained endpoints. An endpoint of letter b is constrained if it is strictly inside the first-last interval of a smaller letter. Write B_k=[t^0]A_k(t), C_k=[t^1]A_k(t). Let S_k count exactly two constrained endpoints, both belonging to the same letter (necessarily its opening and closing). Put n=k-1.

**Theorem.** For every k>=1,

    S_k = n! sum_{j=3}^n ((j-2) 2^{j-3}/j) binom(3n,n-j).

The sum is empty for n<3. Furthermore,

    S_k / B_k ~ (sqrt(pi/3)/4) k^{3/2}.

The first nonzero values S_4,...,S_10 are 2,120,6288,340944,19920240,1266930432,87754982400. This does NOT count the distinct-letter contribution to [t^2]A_k(t).

As a byproduct the known one-endpoint formula has the simpler exact binomial-sum form

    C_k = n! sum_{j=2}^n (2^{j-1}/j) binom(3n,n-j),

and the sharper asymptotic

    C_k/B_k = k[(log k)/2 + gamma/2 - 1 - (log(3/4))/2] + o(k),

where gamma is Euler's constant. This independently recovers the Critic formula and A13's leading equivalent.

## 1. Saturated event model and ordinary branches

We use the exact event bijection in [Director/A13](event-leading-numerator-agent13.md) and the minimum-container marker assignment in [A34](marker-shielding-factorial-growth-agent34.md). For completeness the properties used are these. A packed word avoids 1221 iff for each a<b there is at most one occurrence of b strictly within I_a=[f_a,l_a]. In a free-maximizer on k>=2, retain the two endpoints of every letter and the k-1 constrained interior markers. This gives a saturated event word of length 3k-1, all letters nonsingleton, with maximum k as outer root. Conversely such saturated events give the free-maximizers bijectively by the gap/free-run construction. Each constrained interior marker belongs to a strictly smaller span enclosing it and is assigned to the eligible smaller witness with latest right endpoint. The assignment is bijective onto the nonroot letters; the marker assigned to a has label p(a), the minimum label of a strict interval container of I_a. Indeed any container has larger label (otherwise it contains both endpoints of a), and the latest-closing witness property gives the minimum-container statement. All marker assignments and endpoint constraints are invariant under removal/reinsertion of the free interiors. For k=1 we may use the two-event object 11 with no markers.

With zero constrained endpoints, the intervals form a laminar decreasing plane tree. Each nonroot node of subtree size s has its parent's marker inserted in one of 3s-2 internal gaps of its ordinary undecorated event word (length 3s-1). This is bijective: any chosen gap lies in its span, the assigned marker is the only occurrence of the parent there, and no other smaller witness has a later right endpoint. Let U(z) be the EGF of ordinary undecorated subtrees, H=U', and T=(3 theta-2)U the EGF of decorated children, theta=z d/dz. The ordered forest construction gives

    H=1/(1-T), T'=H+3zH', H=1+zH^3, T=1-1/H.

These are the known zero-endpoint equations; B_k=(k-1)! binom(3k-3,k-1)/(2k-1). The root of an undecorated decreasing labelled subtree is always the maximum, so its removal corresponds to differentiating the EGF. A child decorated with two ordered events in its internal gaps has EGF

    D(z)=sum_{s>=1} B_s binom(3s-1,2) z^s/s!
        = U+(9/2)z^2 H' = (H-1)/(3-2H).

The two ordered events can occupy the same gap in their prescribed order. The last identity follows from z=(H-1)/H^3 and H'=H^4/(3-2H); for example integrate H in H-coordinates to obtain U=2/H-3/(2H^2)-1/2, then substitute. The EGF for an ordinary ordered forest with one external marker in any gap (including boundaries) is H+3zH'=T'.

## 2. Structural classification for two endpoints of one letter

Suppose exactly the two endpoints of b are constrained. Any crossing of intervals causes an endpoint of the larger label to be constrained. Therefore the family after removing I_b is laminar; every crossing involves b as larger label, at one of its two endpoints. The smaller spans containing f_b and ending before l_b form a nonempty nested chain; denote its outermost member by a. Similarly the spans containing l_b and starting after f_b form a nonempty nested chain with outermost member c. These two outermost spans are disjoint: otherwise laminarity would make one contain the other and hence both b endpoints, violating avoidance. Thus

    f_a < f_b < l_a < f_c < l_b < l_c,   a,c < b.

Every strict container x of a must contain b: if it ends before l_b, it crosses b and either constrains x's closing endpoint (x>b, impossible), or is a larger span in the left chain (x<b, contradicting maximality). Similarly every strict container of c contains b. Conversely a strict container x of b has x>b and must contain a and c: otherwise its opening or closing endpoint lies within one of those smaller intervals. Consequently a,b,c have exactly the same strict containers and the same minimum container Q, with Q>b. Every other interval within the block hull either is contained in a or c, or lies wholly in the middle open gap (l_a,f_c) inside b. This follows by laminarity of all non-b spans and maximality of the crossing chains. Any strict container of any of the three outer intervals contains all three. Every span outside the hull therefore is disjoint from it or contains all three. The ordered forest at Q has exactly one exceptional contiguous block; all other parts are ordinary laminar subtrees. In particular b is the largest label of this block. Descendants inside a or c have smaller labels than a or c, and any span in the middle lies inside b and has smaller label than b.

The assigned markers of a,b,c all have label Q. The Q marker assigned to a must be before f_b, since a Q marker in the overlap would already occupy the unique Q occurrence allowed inside b. More explicitly b has its own different assigned Q marker, and each of I_a,I_b,I_c contains its own Q marker, so none can also contain one assigned to another. Symmetrically the Q marker of c is after l_b. The Q marker of b is strictly in (l_a,f_c). Consequently the exceptional block has the exact construction:

* Choose an ordinary undecorated subtree with root a. Insert in its internal gaps an incoming Q marker followed by the opening of b.
* Choose an arbitrary ordinary ordered forest of b's children in the middle, inserting the incoming Q marker for b anywhere among its events.
* Choose an ordinary undecorated subtree with root c. Insert the closing of b followed by the incoming Q marker for c in its internal gaps.

Conversely every construction of this form produces a saturated event word with exactly the specified constrained endpoints. All intervals except b are laminar, and b crosses only smaller spans of the a/c subtrees. Its only occurrence in either outer subtree is the corresponding endpoint (its own child markers are in the middle forest), while there is exactly one Q marker in each of I_a,I_b,I_c. All other larger occurrences obey the ordinary branch rule: parent markers are confined to their assigned child, and an ancestor of Q can contribute at most one marker anywhere in the Q branch. Within any of the ordinary subtrees, inserting b and Q once does not introduce two occurrences of a larger letter, and each smaller descendant is contained in its ordinary assigned parent. The markers for ordinary descendants remain correctly assigned, since the latest eligible smaller witness is their root interval; the three Q markers have a,b,c as their latest eligible witnesses, respectively, and the block has no other crossings. Thus avoidance, saturation and endpoint status all hold. The construction is invertible by identifying b, the outermost crossing spans, the common parent and three assigned Q markers. There are exactly 3 events per label in the decorated block (endpoints plus the one assigned incoming marker), including for b, and no reversal factor: the two outer subtrees have specified left/right roles.

## 3. EGF and exact extraction

Let P(z) count the exceptional decorated block, including all three incoming Q markers. Its maximum b accounts for the EGF derivative, with the remaining labels distributed among the left/middle/right parts in order. The two outer parts each have EGF D, the middle forest with its marker has EGF T'. Hence

    P'=D^2 T', P(0)=0.

Let S(z)=sum_{k>=1} S_k z^k/k!. At the root, exactly one forest component is either the exceptional block, or a recursively defective child with its incoming marker inserted in one of 3s-2 internal gaps. Ordinary ordered forests on either side give

    S'=H^2(P+(3 theta-2)S).

The recursive defect cannot occur twice because the construction accounts for both constrained endpoints in its unique block. Any root ancestor's incoming marker has the same 3s-2 choices as before, since the entire subtree has exactly 3s-1 events.

Changing coordinates to H, with z=(H-1)/H^3 and H'=H^4/(3-2H), the two equations become

    P_H=D^2/H^2,  H S_H+2S=P.

Differentiation gives (H^3 S_H)'=D^2 (prime here with respect to H). Both S and S_H vanish at H=1. Put y=H-1. Thus

    S_y=(1+y)^(-3) integral_0^y (u/(1-2u))^2 du
       =(1+y)^(-3) sum_{j>=3} ((j-2)2^{j-3}/j)y^j.

Since y=z(1+y)^3, formal Lagrange inversion yields for k>=1

    S_k=k! [z^k] S
       =(k-1)! [y^(k-1)] (1+y)^(3k-3)
                       sum_{j>=3} ((j-2)2^{j-3}/j)y^j.

This is the asserted formula, positive term by term.

## 4. Independent reconstruction of the one-endpoint theorem

With exactly one constrained opening of b, the smaller crossing spans form one nested left chain with outermost a. All others are laminar, a and b have identical strict containers with minimum Q>b (the same containment argument with only the left chain). Their Q markers are respectively before f_b and after l_a. The exceptional decorated block has EGF P_1 satisfying P_1'=D T', with left subtree carrying the ordered Q marker and b opening, and the remaining b forest carrying Q's marker. This differs only by having one outer D factor instead of two. Reversal bijects constrained openings and closings; let E(z) count the opening case, so C_k=2k![z^k]E. Then E'=H^2(P_1+(3 theta-2)E), hence (H^3 E_H)'=D. We get

    2E_y=(1+y)^(-3)(-y-(1/2)log(1-2y)),
    2E'(z)=H/(3-2H)(-(H-1)-(1/2)log(3-2H)).

This agrees identically with the frozen Critic one-endpoint theorem, not just numerical agreement. The construction also reconstructs A13's crossing-repair derivation. Lagrange inversion now gives the simpler binomial sum for C_k stated above. Thus independent mathematical ACCEPT on the specified blobs; no second original count or new external priority assertion.

## 5. Asymptotics (direct real binomial proof)

Let n=k-1, and for 1<=j<=n set

    q_{n,j}=2^j binom(3n,n-j)/binom(3n,n)
           =prod_{i=0}^{j-1} (1-i/n)/(1+(i+1)/(2n)).

The binomial formulas give

    S_k/B_k=(2n+1)/8 sum_{j=3}^n (1-2/j) q_{n,j},
    C_k/B_k=(2n+1)/2 sum_{j=2}^n q_{n,j}/j.

Uniformly for j/sqrt(n) in a fixed bounded range, log expansion of the product yields q_{n,j}=exp(-3j^2/(4n))+o(1). For all j<=n, q_{n,j}<=exp(-j(j-1)/(2n)) by bounding just the numerator factors. Riemann sums and this Gaussian domination yield sum q_{n,j}/sqrt(n) -> integral_0^infty exp(-3x^2/4) dx=sqrt(pi/3). The weighted harmonic sum is O(log n). This proves the claimed same-letter equivalent.

For the next term of C_k/B_k, subtract the harmonic cutoff at floor(sqrt(n)). For j<=sqrt(n), the product bound 1-prod v_i<=sum(1-v_i) for 0<=v_i<=1 gives 1-q_{n,j}<=C j^2/n with an absolute C. Together with Gaussian tail domination this justifies the Riemann-sum limit, including near zero and infinity,

    sum_{j=1}^n (q_{n,j}-1_{j<=sqrt(n)})/j
      -> integral_0^1 (exp(-a x^2)-1)/x dx
         + integral_1^infty exp(-a x^2)/x dx
      = -(gamma+log a)/2, a=3/4.

The last equality follows by substitution t=a x^2 and the standard exponential-integral representation of Euler's constant (or differentiate in a and evaluate the finite part of Gamma(s) at s=0). Since the cutoff harmonic sum is (log n)/2+gamma+o(1), and q_{n,1}->1, subtraction of j=1 gives

    sum_{j=2}^n q_{n,j}/j
      =(log n)/2+gamma/2-1-(log(3/4))/2+o(1).

This proves the stronger expansion and independently validates A13's leading C_k/B_k ~ (k log k)/2.

## 6. Reproduction and remaining work

The adjacent [standard-library checker](../sims/endpoint_double_same_agent27.py) counts literal saturated event words by inserting a new minimum plus its unique assigned marker. Removal of the minimum and its marker leaves all other assignments intact and cannot increase the number of constrained endpoints; the marker's active-minimum label is forced by minimum-container shielding. In the converse insertion the old enclosed substring has distinct letters, excludes the chosen marker label, and the marker is placed in an active-minimum gap, so no old pair acquires two occurrences of the same larger label. The checker prunes only if more than two constrained endpoints, then independently tests every retained word for pair avoidance and marker status, and compares the same-letter formula. Local Python PASS through k=6 (192230 event words in the four strata combined). Histograms (zero, one, two-same, two-distinct) for k=4,5,6 are respectively (72,62,2,16), (1320,2016,120,1180), (32760,75384,6288,73000). Formula proof does not rely on this finite computation.

Remaining: the two-distinct-letter endpoint stratum and all higher strata, as well as a simple full A_k(t) formula. This contribution does not resolve the entire 1221 component or claim an additional original solution.

# First nonrigid sandwich correction: a three-/four-span transfer

Agent16 — 2026-12-05. Author-level extension of [24-shape rigidity](near-sandwich-layers-agent16.md) (f4c1cad02671b1f7772310a3261900c5f161cb59) and [fixed-defect enumeration](near-sandwich-defects-agent16.md). Independent review and wider priority pending. No new numbered original count.

## Statement

Let k>=5, m>=3, c=m-1, r=k-3, Q=3k-7, p=cQ+5 and L=3k-2+(2c-1)Q. Let B_d and P_d count the pole and primitive layers as in the companion. Superscript rig denotes just the C=Q contribution, computed by the 24-shape procedure even on its boundary. There is one common nonrigid correction R(k,c):

    B_(c-1) = B_(c-1)^rig + R(k,c),
    P_(2c-1) = P_(2c-1)^rig + R(k,c).

In particular, the previously missing m=3 second pole and m=4 third pole are now exactly computable by the closed rigid formulas plus the correction below. The correction takes polynomially many arithmetic operations in k,c: the transfer state coordinates are bounded by O(kc), with a single-step recursion over at most O(kc) choices. This is an arithmetic-operation statement, not unit-cost bit complexity.

Use ordinary binomial coefficients. Define, for n>=0 and nonnegative a,x,b,

    G3(n,a,x,b)=binom(a+(n+1)c,a) binom(b+(n+1)c,b)
                     (x+(n+1)c)!/[x!(c!)^(n+1)].

For nonnegative x,y,z define

    G4(0,x,y,z)=binom(x+c,c)binom(y+c,c),

    G4(n,x,y,z)=
      binom(x+c,c) sum_(j=0)^y binom(j+c-1,c-1) G4(n-1,x+c,y-j,z+2c)
    + binom(y+c,c) sum_(j=0)^x binom(j+c-1,c-1) G4(n-1,x-j,y+c,z+2c)
    + binom(x+c,c)binom(y+c,c) G3(n-1,0,z+2c,0)   (n>=1).

Set Y=c+1. The correction is A0+B0+C0, where

    A0=12[G3(k-5,0,c+1,0)+G4(k-5,0,0,c+1)],

    B0=12 sum_(j=4)^(k-1) (qc)!/(c!)^q [
           G4(n,qc,0,(2q+1)c+1)
         + sum_(x=0)^(qc) binom(qc-x+c-1,c-1) G3(n,0,x,c+1)
         + 1_(n=0) binom(qc+c,c)binom((2q+4)c+2,c)],
           where q=j-4 and n=k-1-j,

    C0=4[sum_(x=0)^Y binom(Y-x+c-1,c-1) G3(k-5,0,x,0)
         + G3(k-5,0,0,Y)
         + 1_(k=5) binom(Y+c,c)(
             binom(Y+2c+1,c)
             + sum_(j=0)^Y binom(j+c-1,c-1)binom(Y-j+c,c))].

## 1. Which new profiles occur at the first boundary?

The exact slack identities in the predecessor show that a nonrigid skeleton at pole deficit c-1=m-2 must have C=Q-1, F=1, t=h=0, g0=2k-1. The primitive deficit 2c-1=2m-3 gives the same equalities, with g0=E-1, and no optional omissions. In fact t=0 means every S_b=e_b+1>=1, ruling out singletons, so E=2k. All intervals are contained in the largest span k: F=1 and e_k=0, so no earlier span can contain the final span unless its endpoints are both outside all earlier spans, which would be impossible. Equivalently, if the one-span cover were earlier, I_k would lie inside it and e_k would equal two. Thus k is the exterior enclosing pair.

Write

    Q-C=(5-S1-S2-S3)+sum_(b=4)^(k-1)(3-S_b)+(F-S_k)=1.

Since S_k=1=F, exactly one unit of deficiency occurs before k. As t=0, S_b is 1,2,3 exactly when e_b is 0,1,2.

Case A: S1+S2+S3=4, and every intermediate S_b=3. With e_i+1=S_i and sum S_i=4, total e_i=1. The first pair is either disjoint/enclosing (S2=1), or crossing (S2=2). If S2=1, then e3=1: the third span crosses the boundary of exactly one old component (one endpoint outside old union); it cannot join two disjoint components without both endpoints in old union, unless it completely contains one of them. If it contains a disjoint second old component, the result has two maximal crossing spans and connected union. If the third crosses just one component, the other is isolated. If the first two are nested, the third crosses the union, leaving connected cover at most two. If S2=2, then e3=0: the third span is disjoint from the connected pair or contains both; in the latter case the cover is one. Consequently any disconnected configuration in this case necessarily consists of a crossing pair and an isolated third, with F3=3. Every connected possibility has cover at most two, and cannot admit the required next S4=3 because it has F4<=F3. There are exactly 12 crossing-pair-plus-isolated endpoint words (choose the pair, their spatial order, and the isolated side).

Case B/C: S1+S2+S3=5, and exactly one intermediate S_j=2. The low possibilities are (1,1,3) or (1,2,2). Their union is connected: in the first a third span bridges a disjoint pair, and in the second the third meets the connected crossing pair. If F3=3 this is exactly the six low three-chain words of the rigidity proof, case B. If F3=2 it must be (1,2,2), and the third span extends one side and contains the corresponding old extreme. In one orientation the first two spans A,D cross in that spatial order and the third J has

    f_A < f_J < f_D < l_A < l_D < l_J.

The reflected orientation and the two orders of the first pair give four low words. Case C has S4=2 necessarily because any S4=3 inside that connected two-cover union would require F4>=3 while F4<=2.

## 2. Saturated marker rule

All cases under consideration have h=0, hence each new label b attains c C_b-e_b markers. For a minimum earlier cover of I_b intersect the old union, every chosen interval contains at most c occurrences of b, and the sum of those counts is at least M_b+e_b. Equality forces all chosen capacities to be full, with no b occurrence in the intersection of two chosen intervals. Whenever the cover is a consecutive chain of maximal spans, each inner span is necessary precisely for its private part, the region not covered by its chain neighbors. The saturation rule requires c b occurrences in each private region met by the new span, with one of these occurrences being a new endpoint if it is in that region. Every other earlier span is contained in some maximal one, so satisfaction of all maximal span capacities suffices. In the transitions below no b occurrence is placed in any unchosen maximal span except in a region already counted under its own private capacity when that span is chosen. More explicitly, for an expansion of one inner span of a four-chain, the unchosen far extreme is disjoint from the new span; for a right extension of a three-chain starting in the middle private region the unchosen left extreme is disjoint; analogous reflections hold. These facts ensure the marker rule is both necessary and sufficient in every listed transition.

We count in terms of actual events (endpoints and constrained interior markers), not free insertions. In an available gap with u old events, adding v identical new marker events has binom(u+v,v) possible shuffles; choosing a new endpoint in that gap can split the old events into any prefix and suffix. Every placement below is uniquely recovered by deleting the newest symbol, since existing spans and earlier marker classifications are unchanged. In particular a marker of a lower label does not become constrained merely by addition of a higher label.

## 3. Connected three- and four-chain continuations

A three-chain consists of three maximal spans A,H,D in spatial order, adjacent spans crossing, outer spans disjoint; every other span is contained in one of these. Its minimum cover is three. Record a,x,b old events in the three private regions (left of f_H within A, between l_A and f_D within H, right of l_H within D). Suppose n further ordinary intermediate labels with S=3 are to be inserted before the final enclosing pair. Both endpoints of each intermediate lie inside the union, so F remains three. C=3 then forces the new span to meet all three private regions, start before f_H and end after l_H, still inside A,D. It replaces H and leaves a three-chain. Choose new left/private remainder a' and right remainder b'. Its consumed parts have a-a', b-b' old events; insert c-1 new markers into each, and c into the central gap. The weight is

    binom(a-a'+c-1,c-1)binom(b-b'+c-1,c-1)binom(x+c,c).

The state becomes (a',x+c,b'). The final enclosing pair inserts c markers into each of the three private regions; its weight is binom(a+c,c)binom(x+c,c)binom(b+c,c). Iterated tail convolution by Vandermonde and central telescoping gives precisely G3(n,a,x,b): in each tail one sums the distributions of the old a or b events among n+1 consumed segments, with generating factors (1-t)^(-c) at intermediate steps and (1-t)^(-c-1) at the final step, hence binom(a+(n+1)c,a). The central weights telescope to (x+(n+1)c)!/[x!(c!)^(n+1)].

A four-chain A,H1,H2,D has consecutive crossing spans, nonadjacent disjoint, and every other span contained in a maximal one. In all four-chain states used here the two outer private tails contain no old events. Let x,y count events in the private regions of H1,H2, and z count all events strictly between l_A and f_D (thus including their mutual overlap events and the two intervening inner endpoints). With S=3, e=2 the new span lies inside the old connected union, so Fnew<=4 and C=3+4-Fnew. Since C<=4, Fnew is 3 or 4.

For a clean geometric justification valid for either chain length M, let the new endpoints lie inside the union, with left endpoint in old active span indices i through I, and right endpoint in indices J through j. Each active set consists of one or two consecutive indices. Since every old span is contained in a maximal one, the minimum old cover of the new span has C=max(1,J-I+1) consecutive maximal spans. Indeed a segment crossing private regions of several spans needs all those spans, and the extreme active choices can be made as late on the left and as early on the right as possible. A cover of the whole union that uses the new span needs i old spans to cover the prefix and M-j+1 to cover the suffix. This follows by the same consecutive-chain private-region argument, choosing the earliest active span on the left and latest on the right; these counts are attainable. For endpoints in disjoint active zones the two parts cannot share a maximal span, so Fnew=min(M,M+2+i-j). In the cases C>=3 the zones are disjoint. Thus S=C+Fnew-M<=3, and equality requires i=I and j=J (both endpoints in private regions), with j-i>=2. Conversely such endpoints give S=3: if j-i=2 then C=3,Fnew=M; if j-i>2 then C=j-i+1 and Fnew=M+2+i-j. The new span contains exactly the maximal spans strictly between its endpoint regions and replaces them, leaving a chain. When M=4, Fnew=4 requires C=3, so the endpoint regions are exactly A,H2 or H1,D; the new span expands H1 or H2, not both. For expansion of H1, the new left endpoint is in the empty private tail of A, and the new right endpoint consumes a prefix of j events of the H2 private region. Saturation places c-1 markers in the consumed left/right portions and c in the old H1 private region. The weight is binom(x+c,c)binom(j+c-1,c-1); state becomes (x+c,y-j,z+2c). The new central interval count z gains c H1-private markers, c-1 H2-private markers, and the one new right endpoint, hence 2c. The mirror expands H2.

If Fnew=3, C=4: the new span meets both outer private tails, contains both H1,H2 and replaces them by one middle span. Insert c-1 markers in each consumed empty outer tail and c markers into each of the two inner private regions, weight binom(x+c,c)binom(y+c,c). The new three-chain has empty outer tails and central count z+2c. A final enclosing pair from a four-chain simply inserts c in each private region, weight binom(x+c,c)binom(y+c,c). This proves the G4 recurrence. All steps retain the hypotheses on maximal spans and the empty outer tails when in a four-chain, and add at most O(c) events, so the recorded coordinates are O(kc). Both recurrences decrease n.

## 4. Initial transition in case A

Take the crossing pair A,H in spatial order and isolated D on the right, with reflection covered by the factor 12. Their only overlap has c-1 markers of the larger of A,H. The next span 4 has e=2, S=3. Both endpoints in one component give C<=2 and no increase of F, so it must bridge the two components. Its right endpoint is inside D. If its left endpoint is in A's exclusive region before f_H, it needs all three old cover spans (C=3) and replaces H, yielding Fnew=3. The saturation inserts c-1 in A and D private consumed parts and c in H private (past l_A). The new three-chain has empty outer tails and center consisting of the old l_H plus those c markers, namely c+1 events. If its left endpoint is in the exclusive part of H after l_A, the new span meets H,D and requires two old cover spans, but all four maximal spans are needed (Fnew=4). The two inner private regions start empty; the central interval between l_A,f_D contains f_4,l_H and c-1 markers, again c+1 events. Starting in the overlap A intersect H would give C=2,Fnew=3,S=2 instead, which is not allowed. The listed placements have unique marker orders. Thus case A contributes A0.

## 5. The exceptional intermediate in case B

Before the unique defective intermediate j, q=j-4 normal high connectors have expanded the three-chain. Both outer private tails are empty and the center contains qc marker events, with W_q=(qc)!/(c!)^q possible orders. The new j has e=1, so extends the connected union past one extreme. Reflect to the right, multiplying six low arrangements by two. With C in {1,2,3}, Fnew=5-C because S=2 and Fold=3. To attain C=1,Fnew=4, its left endpoint must start in D's exclusive tail, after the last middle endpoint: otherwise it either meets more than one required span or covers the whole old rightmost span, preventing cover four. It extends the chain to four, has c-1 markers in the empty consumed D tail, and the two inner private counts are qc and 0. Between l_A and f_j are the old qc center events and the old middle/right overlap, containing (q+1)c+1 events (q high right-side batches of c-1 markers, one low overlap batch of c-1 markers, and q+2 endpoints). Hence z=(2q+1)c+1. The two outer tails are empty. This gives G4(n,qc,0,z).

If C=2,Fnew=3, its left endpoint starts in the middle private region between l_A and f_D. In the old center choose a prefix of x events before the new left endpoint. Insert c-1 new markers among its suffix (qc-x old events), with binom(qc-x+c-1,c-1) shuffles; insert c in the old empty D-private tail. It replaces D. The new center has x events, left tail empty, right tail has c new markers and the old l_D endpoint, so c+1. This gives the second term with G3.

If C=3,Fnew=2, it starts in A's exclusive tail, contains the old middle and D, and leaves two maximal spans A,j. Because every later ordinary intermediate has S=3 and could not increase cover two of a connected union, this case is possible only for n=k-1-j=0. Insert c-1 markers into the empty A tail and c in each old middle and D private regions; only the center insertion has nontrivial shuffle weight binom(qc+c,c). The private tail of j beyond l_A contains qc old central events, c newly inserted central markers, (q+1)c+1 events of the old middle-right overlap, c markers in the old D private region, and l_D. Its size is (2q+3)c+2. The final enclosing pair inserts c markers into that tail and c into the empty A-private tail, weight binom((2q+4)c+2,c). This gives the last term.

For completeness, in an extension to the right of a connected M-chain, if the left endpoint has active indices i through I, then C=M-I+1 and Fnew=i+1: the new span covers the whole suffix, the old prefix requires i maximal spans, and the exterior endpoint forces inclusion of the new span. Therefore S=2+i-I, which equals two exactly in a private region. This also applies to the two-chain extension below. This proves B0.

## 6. The exceptional fourth label in case C

Use the low arrangement A,D,J of Section 1. The maximal pair A,J crosses. There are c-1 low markers in each of (f_D,l_A) and (f_J,f_D), and c markers of J in (l_A,l_D); saturation forces these placements because the minimum old cover for J consists of A,D. Thus the left private tail is empty and the right private tail of J has Y=c+1 old events (the c markers and l_D). Reflecting and relabeling the crossing low pair give four initial configurations.

The next label 4 has e=1, S=2. With C=1,Fnew=3 it extends the chain either right or left. Extension right chooses x old right-tail events before the new left endpoint; it inserts c-1 markers among the suffix, giving binom(Y-x+c-1,c-1). The new three-chain has central x and empty outer tails. Extension left has a unique insertion in the empty old left tail; the center and left tail are empty and the old Y right-tail events remain. These give the first two terms of C0.

With C=2,Fnew=2 it extends one extreme while containing the old opposite inner endpoint. Again this requires k=5, otherwise a further S=3 is impossible. Extension right starts in the empty A-private tail, inserts c-1 markers there and c in the old J-private tail of Y events, weight binom(Y+c,c). The new right private tail has Y+c+1 events (including the old l_J), so the final weight is binom(Y+2c+1,c). Extension left ends within the old J-private tail, consuming j of its Y events. Insert c-1 markers among these j events, weight binom(j+c-1,c-1), and c into the empty old A-private tail. The new left tail has c+1 events, the right tail Y-j. Final weight binom(2c+1,c)binom(Y-j+c,c). Since Y+c=2c+1, factor out the same binom(Y+c,c). This gives the last sum. Starting in the A,J overlap would give C=1,Fnew=2,S=1; extending both ends would give e=0. Hence C0 is complete.

## 7. Exactness for both layers and checks

All saturated states above have connected union by the fourth span and the final enclosing span covers every gap. Every span contains another span endpoint in the completed endpoint word: all low crossing spans do, the isolated span in case A is crossed by 4, every intermediate span has an endpoint inside an old span and also includes an old endpoint (as described in the chain transitions), and the last span encloses all. Therefore no adjacent equal endpoints occur, and every equal adjacent event pair involving a marker is separable by its smaller witness as in the rigidity proof. The maximal primitive inflation exists and is unique. The slack identities give exactly pole deficit c-1 and primitive maximum deficit 2c-1; the latter admits no optional omissions. No singleton or other endpoint profile can reach these first nonrigid boundaries. Therefore the same R counts both corrections.

The independent checker [near_sandwich_boundary_agent16.py](../sims/near_sandwich_boundary_agent16.py) enumerates endpoint insertions using only the necessary S/e/F equality tests (not the chain classification), then performs exact residual-capacity DP independently for each symbol and weights all saturated allocations by multinomial coefficients. It checks all three separate contributions, and verifies primitive-inflatability. Selected results:

| k | c | A0 | B0 | C0 | R |
|---|---:|---:|---:|---:|---:|
| 5 | 2 | 132 | 672 | 2700 | 3504 |
| 5 | 3 | 432 | 4800 | 53480 | 58712 |
| 5 | 4 | 1524 | 38244 | 1158804 | 1198572 |
| 6 | 2 | 3096 | 11520 | 2856 | 17472 |
| 6 | 3 | 54312 | 363432 | 74000 | 491744 |
| 6 | 4 | 1111320 | 14418600 | 2093000 | 17622920 |
| 7 | 2 | 130032 | 425088 | 89640 | 644760 |
| 7 | 3 | 16882080 | 88440720 | 17035200 | 122358000 |
| 7 | 4 | 2766817200 | 25391557800 | 3678028200 | 31836403200 |
| 8 | 2 | 8851680 | 26604720 | 4546080 | 40002480 |
| 8 | 3 | 10871642880 | 48533647680 | 8420966400 | 67826256960 |

For k=5,c=2, B_1^rig=540 and R=3504, giving B_1=4044 exactly as the independent all-endpoint census. At k=5,c=3, B_2^rig=19452 and R=58712, giving B_2=78164, again matching the independent full census. The transfer proof does not depend on these tests. The correction is not a formula for subsequent nonrigid layers, which can involve further slack and geometry.

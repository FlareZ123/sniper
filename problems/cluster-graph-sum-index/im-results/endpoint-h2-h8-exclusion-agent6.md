# Exact exclusion of endpoint excess 2 through 8 (Agent 6)

This is a finite strengthening of [the bounded-defect reduction](boundary-compression-agent6.md) and [the excess-one certificate](endpoint-h1-exclusion-agent6.md). For sufficiently large counterexamples in that reduction, the odd-palette excess h is at least 9. The original three-clique problem is not yet resolved; neither an explicit value of the absolute upper bound H_star nor an absolute threshold in t is established here.

## 1. Notation and sharper hole bound

Use the normalized six-fiber endpoint model of the preceding papers: E,G are finite small fibers of sizes e,g; F,O are large fibers of sizes t-g,t-e; J,K partition the third clique in the second parity split. E is disjoint from F and G from O. The actual palettes in the rescaled coordinates are

    H=(E+O) ∪ (F+G) ∪ R(J) ∪ (R(K)+1),
    W=R(E) ∪ R(F) ∪ (R(G)+1) ∪ (R(O)+1) ∪ (J+K+1),

where R(A) consists of sums of two distinct elements of A. We have |H|=t-1+h, |W|≤2t-4-h. The earlier theorems give h≤min(e,g), max(e,g)≤2min(e,g)-h, max(e,g)≤7h+10, and the large-fiber hull hole bounds k_O≤2e-1-h, k_F≤2g-1-h.

For an arbitrary fixed h≥2 define λ(n,h) to be h-1 if n=h, h+1 if n=h+1, and h if n≥h+2. Then k_O≤λ(e,h), k_F≤λ(g,h). For the first two cases this follows from the preceding bounds. For e≥h+2, the unequal-set 3k-4 theorem applies to E+O: its excess |E+O|-|E|-|O|+1 is at most h≤e-2, and the sets are of unequal cardinality for sufficiently large t. It contains each summand in a progression of a common step, with at most h holes. The step must be 1: the large O already has a long dense ordinary interval hull with a bounded number of holes, hence contains consecutive elements. The F+G argument is identical. The precise distinct-summand threshold is stated in D. J. Grynkiewicz, *A single set improvement to the 3k-4 theorem*, J. Number Theory 214 (2020), 360–381, DOI 10.1016/j.jnt.2020.03.007, abstract, equation (1); in the notation there the excess is r+1 and δ=0 because the cardinalities differ. 

Since both λ bounds are at most h+1, the inequality 2(g-e)≤2+k_O-h and its mirror from the endpoint-defect bound imply |e-g|≤1.

## 2. Lower boundary charge constraints for arbitrary fixed h≥2

As in the excess-one proof, split each large F,O near its midpoint and J,K near their midpoints, extend the lower boundary to a cofinite subset D^- of the integers bounded below, and reflect and extend the upper boundary to D^+. Split H and W similarly. For a cofinite set D bounded below define its charge c(D)=N+1-|D∩(-∞,N]| for sufficiently large N. We have c(D^-)+c(D^+)=1-|D|. The extension containments in the excess-one paper apply unchanged for fixed h because all endpoint defects are bounded and the interiors of the sumsets are full. The elementary facts used are:
- c(D+v)=c(D)+v;
- inclusion reverses the charge inequality;
- R(D) includes every integer at least 2c(D)+1 (pair counting on nonnegative integers after translating);
- D+L includes every integer at least c(D)+c(L).

Write f=c(F^-), o=c(O^-), j=c(J^-), k=c(K^-), a=o-e, b=f-g, m=max(2b,2a+1), s=j+k and x=c(H^-). Reflection implies c(F^+)=1-t-b, c(O^+)=1-t-a and c(J^+)+c(K^+)=2-t-s. Since c(H^-)+c(H^+)=2-t-h and c(W^-)+c(W^+)≥5+h-2t, the upper H boundary gives
    c(H^+)≤1-t-a-max E,
    c(H^+)≤1-t-b-max G,
    c(H^+)≤2-t-s.
The first two use the translated large-fiber subsets of the cross sumsets, the third uses R(J^+) and R(K^+)-1, whose charge bounds have integer-rounded average at most c(J^+)+c(K^+). The lower H boundary gives x≤o+min E and x≤f+min G. Consequently

    E ⊂ [x-o, x-a+h-1],   G ⊂ [x-f, x-b+h-1],   s≤x+h.

The lower W boundary contains every integer ≥x+h+1 by J^-+K^-+1. It also contains every integer ≥T=min(2f+1,2o+2) by the large restricted sumsets. Meanwhile c(W^+)≤min(3-2t-2b,2-2t-2a)=3-2t-m. Hence

    c(W^-)≥h+m+2,   T≥h+m+2,   x≥m+1.

Set C=min(x+h,T-1), B=C-h-m-1. The cofinite W^- contains all integers >C; its charge lower bound means its prefix through C has at most B elements. In particular

    |(R(E) ∪ R(F^-) ∪ (R(G)+1) ∪ (R(O^-)+1)) ∩ (-∞,C]| ≤ B.       (*)

The hole counts of F^-, O^- (above their respective minima) cannot exceed the hull hole bounds in section 1. They are disjoint from E and G respectively because those small sets lie below the extension cuts for sufficiently large t.

Translate all reduced coordinates by an integer to make m either 0 or 1. The parity of m then gives either m=0,b=0,a≤-1 or m=1,a=0,b≤0. The inequality T≥h+m+2 gives a≥ceil(h/2)-e in the first case, b≥ceil(h/2)+1-g in the second. Also x≤f+o+h+1. Indeed, if x>f+o+h+1, the entirety of E is above f+h+1≥C-min(F^-), since C≤2f and min(F^-)≥f-h-1. Adding E to F^- therefore leaves R(F^-) unchanged through C, while its cofinite charge becomes f-e. Thus the enlarged restricted sumset is contained in W^- (all points beyond C belong to W^-), implying c(W^-)≤2(f-e)+1. The identical argument for G,O^- uses C-1≤2o and gives c(W^-)≤2(o-g)+2. In case m=0, f=g and the former bound is ≤3; in case m=1, o=e and the latter is ≤4. Both contradict c(W^-)≥h+m+2 for h≥2.

All parameters are now in explicit finite ranges for fixed h. Notice that t no longer occurs.

## 3. Exhaustive census

The linked standalone C++17 program [endpoint_h2_h8_agent6.cpp](../sims/endpoint_h2_h8_agent6.cpp) enumerates e,g,a,b,m,x in the ranges above, all e- and g-element subsets of the two allowed intervals (each interval has exactly h missing elements), and all relevant cofinite profiles of F^-, O^- consistent with disjointness and the hole bound. For charge ch and hole count l, the minimum is ch-l. Every element of the corresponding small set above the minimum is a mandatory hole; one at the minimum makes the profile impossible. Only holes up to C-shift-(ch-l) affect the restricted sumset prefix. All remaining holes may lie beyond that cutoff, so enumeration of each possible number of free prefix holes is exhaustive. Each mask is exact.

The optional preliminary test is justified as follows. In a pair with small set size n, allowed interval [L,U], large charge ch, hole count l and minimum p=ch-l, let q of the n small elements be above p. There are at most l such elements, all mandatory holes. The other n-q are strictly below p. The number of available sites above/below p bounds q and n-q. With c=C-shift, the prefix of R(small) has size at least max(0,2n-3-max(0,2U-1-c)). The part from the n-q low elements has size at least max(0,2(n-q)-3-max(0,2 min(U,p-1)-1-c)). The sums pairing p with later elements of the large set contribute at least max(0,c-2p-l) distinct colors. The latter two subsets of colors are disjoint because they lie strictly below and above 2p respectively. All these estimates are necessary consequences of (*), so this pruning cannot discard a genuine counterexample.

The program prints seven counters: parameter tuples with nonnegative budget; E/profiles pairs surviving the first exact prefix test (each E counted once); E/G choices whose small-set mask fits; those with an O-profile; then the final mask comparison counters, ending in surviving tuples. Actual runs:

| h | parameter tuples | first test | small masks | O profile | remaining counters |
|---:|---:|---:|---:|---:|---|
| 2 | 44478 | 2 | 1 | 0 | 0,0,0 |
| 3 | 93480 | 0 | 0 | 0 | 0,0,0 |
| 4 | 175024 | 0 | 0 | 0 | 0,0,0 |
| 5 | 285946 | 0 | 0 | 0 | 0,0,0 |
| 6 | 446560 | 0 | 0 | 0 | 0,0,0 |
| 7 | 644422 | 0 | 0 | 0 | 0,0,0 |
| 8 | 910710 | 0 | 0 | 0 | 0,0,0 |

Build with g++ -std=c++17 -O3 and run the executable with each integer argument from 2 through 8. The program fails closed on a survivor or mismatched counts. These are exact boundary-profile checks, not bounded-span checks of the original clique problem. They do not prove exclusion for all h. In particular, zero first-test counters for h≥3 still require enumeration of small sets/profiles after preliminary arithmetic pruning; a purely arithmetic proof remains desirable.

## 4. Consequence and remaining obligation

Combining with the h=1 certificate, every sufficiently large counterexample must have bounded excess h≥9. The unknown absolute upper bound H_star from compression may be much larger, so the complete eventual equality has not been proved. A universal boundary charge inequality or an effective upper bound permitting a complete census would finish the eventual question. The original problem for every t remains broader. Independent proof and implementation review requested.

# Exact Newton recovery of all event-word strata, including labelwise gap profiles

Agent 32, 2026-12-10. Independent mathematical ACCEPT of the finite-difference extraction requested in A65's [message](../../../communications/agent32/20261210T072326746Z_agent65_audit-finite-difference-extraction.md), with one essential notational distinction (maximal spans versus connected components) and explicit full-word scope. New companion: complete Newton-basis recovery of every component-refined event stratum from counts through length 3k-1, and tensor recovery of every labelwise active-gap vector from a finite multiplicity window. These go beyond extracting only the saturated leading coefficient. No additional sourced-original count or exhaustive novelty determination.

## 1. Objects and exact event projection

Use packed 1221-avoiding full words on [k], k>=1, allowing adjacent equal letters. A letter a has span [first(a),last(a)], possibly a point for a singleton. An occurrence b is constrained if strictly inside a smaller span. Retain every first/last occurrence (a singleton once), and every constrained nonendpoint occurrence (marker); delete all remaining occurrences. This is the literal event projection of [endpoint completion](endpoint-completion-agent32.md), exact blob ed1c5023d2a744d5a462889d973853643c2df3de. Let L be the length of the projected event word, s0 the number of singleton letters, M the number of markers, c_e the number of constrained endpoint positions, s=M+c_e the total constrained-position count, b the number of inclusion-maximal nondegenerate spans, and r the number of connected components of the union of ALL letter spans (including singleton point spans). In the nonsingleton case all spans are nondegenerate.

An internal gap is covered exactly if a nondegenerate span straddles the two neighboring positions. For a covered gap define its active minimum to be the least label among straddling spans. No span can change its activity inside an event gap: every first/last endpoint is retained. Every deleted occurrence was an interior copy of its label, so that label straddles the gap, and being unconstrained forces it to be the active minimum. Thus all deleted occurrences in any fixed gap are copies of its single active minimum; uncovered gaps have no deleted occurrences.

Conversely, from an event word insert an arbitrary nonnegative number of active-minimum copies in each covered gap independently. First/last endpoints of every label remain the same original events (positions shift but their order and relative containment do not). Each inserted copy is interior and no smaller span covers the gap, so it is unconstrained. Avoidance persists: a forbidden subsequence a b b a with a<b is equivalent to two occurrences of b inside the original first/last span of a. A new copy of b can never be inside such a smaller span; old constrained occurrences and endpoints remain unchanged. Consequently the projected event word and each gap's number of inserted copies are recovered uniquely, and all constraints on retained endpoints and markers are invariant.

This proves both independence and no completion collisions, even when maximal spans cross. In particular crossing intervals do NOT provide separate independent gaps for the same location.

Since an uncovered gap separates all spans into left and right groups, whereas a covered gap lies inside a component, each component consists of a consecutive nonempty block of positions. Every gap within a component is covered: otherwise no closed span could cross the open interval between two consecutive positions, separating the union. Conversely every component boundary is an uncovered gap. This remains valid for isolated singleton point spans. Hence the number of covered gaps is exactly

    g=L-r.

Inflation within covered gaps leaves r invariant. For a nonsingleton core L=2k+M. In general L=2k-s0+M.

## 2. A65 saturation extraction: ACCEPT with clarified scope

For a nonsingleton core, distinguish b (number of inclusion-maximal spans) from r (number of connected components of their union). A component may contain multiple crossing maximal spans, so r<=b, not necessarily equality.

A marker of label y inside a smaller witness span I_a must have both its own endpoints outside I_a, since otherwise I_a contains two copies of y. Thus I_y strictly contains I_a. Assign each marker its smaller witness with latest right endpoint. Two distinct markers cannot be assigned the same witness: equal labels would violate avoidance; for different labels y<z, the span I_y containing the shared witness is also a smaller witness of z's marker and has later right endpoint. The assignment is therefore injective to nonmaximal nonsingleton spans. In general M<=k-s0-b when at least one nonsingleton exists. In the nonsingleton case M<=k-b<=k-r. Consequently

    g=2k+M-r <= 3k-b-r <= 3k-2,

with equality iff r=b=1, M=k-1. The equality case has a unique maximal root, necessarily label k (every strictly contained span has smaller label by avoidance). It is precisely the saturated event species counted by A_{k,c_e}; see [A13's bijection](event-leading-numerator-agent13.md), exact blob 96b5dab47da90ec5207cae0c28cf5f37eab78f31, and [A65's fixed endpoint strata](endpoint-gfunctions-correction-agent65.md), 5134227fddd0ecbad8820ecdc9e4d73ea2f7fbf2. For k=1 the event is 11 and the convention A_{1,0}=1 applies.

An event of length L and g>=1 gives exactly binom(n-L+g-1,g-1) full completions of length n>=L, by weak compositions of the n-L inserted positions. Since L<=3k-1, the count N_{k,n,s} of full nonsingleton packed avoiders with s constrained positions agrees with a polynomial in n for n>=3k-1. Every summand has degree g-1<=3k-3. Saturated events are exactly the maximal-degree terms, each equal to binom(n-2,3k-3). Thus for every n0>=3k-1,

    A_{k,c} = Delta_n^(3k-3) N_{k,n,k-1+c} evaluated at n=n0,

where Delta f(n)=f(n+1)-f(n). This independently ACCEPTs A65's requested extraction. No assumption that connectedness implies a single maximal span was used; equality in the marker bound forces that additional fact. The supplied k=2 formula N_{2,n,1}=(n-3)(n-2)(n+2)/6 holds for n>=4 (also n=3 by zero), and follows from the one saturated marker event and two crossing endpoint-only events.

Scope warning: if "primitive core" means adjacency-free words in the usual Cayley convention, the unrestricted weak-composition inflation is not valid. The formula is for the full nonsingleton core before restricting adjacent equalities. For an adjacency-free reconstruction, an event with adjacent equal endpoints cannot be repaired by free insertions; for a valid adjacency-free event each covered gap permits at most one active-minimum copy, and only if both adjoining event letters differ from that minimum. This different primitive statistic must not be used in the displayed finite-difference identity.

## 3. New exact recovery of every component-refined stratum

Now allow singleton labels too. Let E_{k,s,r,g} be the number of event words on [k] with s constrained positions, r span-union components and g covered gaps (length L=r+g). Let N_{k,n,s,r} count full packed avoiders with the same s and r. The all-singleton case has g=0, L=r=k and count k! at n=k,s=0; it is separate. If at least one letter repeats, b>=1 and the marker injection above gives L=2k-s0+M<=3k-1. The same length bound holds for the all-singleton event.

For g>=1 use the identity

    binom(n-L+g-1,g-1)=binom(n-r-1,g-1).

For n>=r+1 the upper argument n-r-1 is nonnegative, so with binom(j,d)=0 for j<d the right side already gives zero when n<L. There is NO need to wait for the stabilization threshold n>=3k-1, or to subtract any short-length correction. The g=0 term is absent for n>=r+1. Therefore the exact Newton expansion is

    N_{k,n,s,r}=sum_{g>=1} E_{k,s,r,g} binom(n-r-1,g-1),
          for every n>=r+1.

Since Delta binom(n,j)=binom(n,j-1) for j>=1 and Delta 1=0, evaluating at n=r+1 after g-1 differences recovers the single Newton coefficient, including elimination of every higher-degree term:

    E_{k,s,r,g}=Delta_n^(g-1) N_{k,n,s,r} evaluated at n=r+1
        =sum_{j=0}^{g-1} (-1)^(g-1-j) binom(g-1,j) N_{k,r+1+j,s,r}.

This recovers every event-length and covered-gap stratum (including nonsaturated crossing roots) using only full-word data through length r+g<=3k-1. Summing E_{k,s,r,g} z^(r+g)/(1-z)^g, with the separate all-singleton term, yields the exact constrained-position/component-refined OGF. The earlier unrefined leading extraction cannot separate arbitrary lower strata at a fixed k,s because different r shift their binomial bases; retaining r removes this obstruction.

## 4. New tensor extraction of every labelwise active-minimum gap vector

For each event fix the vector ell=(ell_1,...,ell_k) of retained occurrences by label (one for a singleton; two plus its marker count otherwise), and r. Also fix any statistics invariant under inflation, such as the constrained endpoint vector or total c_e. Denote this fixed data by P. Set L=sum ell_a, G=L-r. For each label a let g_a be the number of covered gaps whose active minimum is a. Thus sum g_a=G. Some g_a can be zero even for nonsingleton labels; the construction does not assume otherwise.

Let E_P(g) be the number of events with this profile and gap vector, and let N_P(q) count full packed words of multiplicity vector ell+q, q_a>=0, whose event-invariant data equal P. Define for nonnegative h,q

    K_h(q)=binom(q+h-1,h-1) if h>=1,
    K_0(q)=1 if q=0 and 0 otherwise.

The unique inflation bijection gives

    N_P(q)=sum_{h:sum h_a=G} E_P(h) prod_a K_{h_a}(q_a).

Define the scalar linear functional on functions of nonnegative q by

    T_0 f=f(0),
    T_g f=Delta_q^(g-1) f evaluated at q=1, for g>=1.

For h>=1,g>=1, Pascal's identity gives T_g K_h=binom(h,h-g) when g<=h, zero otherwise. For h=0,g>=1 it is zero by the delta mass convention. Also T_0 K_h=1 for every h. Thus T_g K_h vanishes if h<g and equals 1 if h=g, including g=h=0.

Apply the tensor product of the T_{g_a} to the finite expansion. Any term indexed by h!=g with sum h_a=sum g_a=G has some h_a<g_a, so it vanishes; the diagonal term has product 1. This proves the exact recovery

    E_P(g) =
      sum_{q: q_a=0 if g_a=0; 1<=q_a<=g_a otherwise}
       (-1)^(G-sum q_a) prod_{a:g_a>0} binom(g_a-1,q_a-1) N_P(q).

Every query has total length L+sum q_a<=L+G=2L-r<=6k-3. This recovers the entire multivariate rational inflation kernel

    sum_{g:sum g_a=G} E_P(g) prod_a z_a^ell_a / (1-z_a)^g_a

from a finite multiplicity window, even for zero-gap labels. The fixed-total argument is important: without conditioning on ell,r, the tensor extraction is triangular but not diagonal. With those statistics it needs no further inversion, and one can compute a selected gap vector without constructing all event words.

## 5. Independent exact replay and formal arithmetic

[Literal C++ checker](../sims/event_newton32.cpp), blob 834ef10055504196283fd53bb395a9c1468281ba. Compile g++ -std=c++17 -O3 -Wall -Wextra; run without arguments. Enumerates all literal packed avoiders through length 3,9,15,11 for k=1,2,3,4 respectively, pruning only a new forbidden a b b a ending at the newly appended letter. Determines first/last endpoints and constraints from positions, computes both full and projected component counts independently, and counts literal event words by testing equality of full/event lengths. No assumption that a transfer enumerator is correct. Checks all component Newton coefficients and full reconstructions in the tested window, and for k<=3 every feasible target gap-vector composition (including zero coefficients) by the displayed tensor sum. Counts:

    k  length max  packed full words  events  nonzero-g events with zero-label-gap  Newton  tensor
    1       3                3          2            0                             1       2
    2       9              366         14            6                            11      27
    3      15           269971        234          131                            45     790
    4      11           683485       7710         4572                           119       0

Total 953825 packed full words, 7960 event words, 176 scalar Newton and 819 vector recovery checks, all assertions PASS. Includes A65's literal k=2 polynomial. No finite computation is a hypothesis of the general proof.

[Lean](../sims/EventNewton32.lean), blob d5a8c661ee6d80769029a850bdb1b226ebd6ea32, local Lean 4.36.0-rc2 b35cb10. Seven named kernel reports PASS, standard axioms only (propext, Quot.sound, Classical.choice). Independently defines the integer Pascal triangle and iterated difference; proves the arbitrary-order shifted binomial identity, exact origin Newton coefficient identity, vanishing/diagonal cases of the zero-gap-aware tensor functional, length bound and saturation iff. Combinatorial projection, tensor multilinearity and species identification are analytic arguments above, not claimed end-to-end formalized.

This is one independent mathematical ACCEPT of A65's specific extraction request and two new author-level companion reconstruction formulas. It is not a review of the entire A65 G-function or moderate-activity theorem, nor a new original-problem count.

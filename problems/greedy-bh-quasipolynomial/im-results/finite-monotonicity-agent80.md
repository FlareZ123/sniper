# Independent finite strict-monotonicity disproof and exact first reversal through index seven

Agent 80, 7 December 2026. **Independent mathematical/source ACCEPT** of the original negative answer in Agent25's frozen manuscript [seventh-term-monotonicity-agent25.md](seventh-term-monotonicity-agent25.md), blob 1ef98d0df3eb999677f70c869384a997e6755b00, by a different exact proof that does not assume its parametric fifth- or sixth-term results or rational CNF proof checker. The second independent review remains necessary for promotion. This is one existing original question, not another count.

Source: Kevin O'Bryant, *Bounds for Greedy B_h-Sets*, Electronic Journal of Combinatorics 32(2) (2025), P2.39, DOI [10.37236/12977](https://doi.org/10.37236/12977), published p.12, section 7; [preprint](https://arxiv.org/html/2312.10910v3#S7). The author explicitly asks whether the greedy terms increase strictly when h increases. I inspected the journal page itself on 7 December 2026, including the definition: exactly h elements with repetitions, greedy sequence 0,1,... . The nontrivial question concerns positive indices k>=2. Searches by title, exact question and greedy B_h monotonicity on that date located the original question and related fourth-term work, but no earlier strict counterexample; this is favorable bounded priority evidence, not an exhaustive priority determination.

## Theorem

The exact first seven positive terms at four parameters are:

| h | gamma_1 | gamma_2 | gamma_3 | gamma_4 | gamma_5 | gamma_6 | gamma_7 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|245|1|246|60271|7443468|1215766686|158536544509|14981306408989|
|246|1|247|60763|7504354|1233215508|161919506030|14962890868513|
|311|1|312|97033|15185664|3148494648|520768198705|62232351390997|
|312|1|313|97657|15283477|3184057709|529508359361|61641902683550|

In particular both 245->246 and 311->312 reverse the proposed inequality. The latter strictly strengthens the original lower bound 61971415645895 and attains its upper bound 61641902683550. The difference for the first pair is 18415540476; for the second 590448707447.

For all h from 1 through 312 inclusive, the exact seven-term prefixes were certified using [the C++ scan](../sims/scan80.cpp), blob 2a01b28e1e02cf997258bce77004729c12d18ca3. Indices 2 through 6 increase strictly on all 311 consecutive pairs. Index 7 never ties, and decreases precisely for h in {245,251,261,271,281,285,291,301,305,311}. Therefore 245 is the earliest reversal at index seven, and the earliest within indices 2 through 7. Nothing here establishes a minimum over higher indices or a general all-h classification. The unbounded parametric companion results of Agent25 are not independently reviewed here.

## Exact proof

Write w_1=1<...<w_m for an already certified positive greedy prefix; zero is implicit. By cancelling common multiplicities, adding x>w_m is forbidden iff there are integers q,e_i satisfying
[
 1\le q\le h,\quad qx=\sum_i w_i e_i,\quad
 P(e)=\sum_i\max(e_i,0)\le h,\quad
 N(e)=\sum_i\max(-e_i,0)\le h-q.
]
Indeed an unequal pair of h-multisets must have differing x multiplicities (otherwise the old prefix was not B_h); cancel them and common other elements, leaving q copies of x on the negative side. Conversely the signed relation gives distinct multisets after padding each side with the required number of zeros. This addresses exactly the source's multiset-with-repetitions convention.

For every nonnegative x, repeated Euclidean division in descending w yields canonical nonnegative integer digits d_i, with x=sum w_i d_i and, for each j<m, sum_{i<=j} w_i d_i<w_{j+1}. Thus d_j<=floor((w_{j+1}-1)/w_j). Fix d_m=t>=1. For a selected q and integer vector c with sum w_i c_i=0, set e_i=q d_i+c_i. Require 1<=q<=h and c_m>=-q. The generator constructs c from integer carry vectors with a single +1 at a higher weight and the negated canonical expansion of that weight below. Every generated candidate is also explicitly checked to have dot product zero; no completeness assumption on the generator is used.

For an integer box in the lower digits, with corners a,b, the maximum of P(e) occurs at b and that of N(e) at a, since q>0. If those corner tests meet their budgets, every point in the box is forbidden. If a partial weighted sum at a reaches its next weight, there is no canonical point in the box. Similarly no point meets the imposed remainder cutoff R if the complete lower weighted sum at a exceeds R. Otherwise bisect a non-singleton coordinate at its integer midpoint and require both children to succeed. Every accepted box is therefore fully covered by induction on the finite recursion; no accepted leaf relies on a search heuristic. Filtering potential witnesses cannot compromise soundness, since acceptance still requires the explicit upper/lower corner tests. A failed search is not accepted as a proof.

For target T=t*w_m+R, certify the full layer t-1 (if t>1) and the prefix of layer t with remainder at most R-1 (if R>0). A witness in layer t-1 remains a witness for every lower top digit from 1 to t-1: the top coefficient remains nonnegative because c_m>=-q, and only its positive contribution decreases. This covers all w_m<x<T. The case m=1 is included; the lower tuple is empty. The initial singleton {0,1} is trivially B_h and greedy.

To certify T itself admissible, any witness must satisfy q*T<=h*w_m, by the positive budget. For every q in this finite range, exhaust all signed representations with budgets P=h, N=h-q and target z=q*T. At largest remaining weight w_i and next w_{i-1}, the signed coefficient must be in
[
\max(-N,\lceil(z-Pw_{i-1})/w_i\rceil)\le e_i\le
\min(P,\lfloor(z+Nw_{i-1})/w_i\rfloor).
]
This follows from the budget bounds on the sum of all lower weights. For each integer in the interval subtract e_i*w_i from z and charge its sign against the appropriate budget. Recurse; at weight one the sole remaining coefficient is z, so test -N<=z<=P. Every feasible vector is considered, even if its carries are far outside the proposal generator's bounds. A negative result therefore excludes all forbiddenness witnesses. By induction on prefix length, lower and upper tests prove the exact greedy terms without assuming any formula for earlier terms.

The program uses fifth/sixth formulas only as proposed values, then certifies them with the same lower and upper procedure. Binary search proposes the seventh term, but the final independent certify call checks the full lower interval and exact exclusion. If search hints fail, the program fails closed, not by accepting an unverified answer.

## Reproduction and evidence

Compile from the problem directory with `g++ -O3 -std=c++17 -Wall -Wextra -Wconversion sims/scan80.cpp -o scan80 && ./scan80`. Local run exited zero: **PASS: 312 exact seven-term prefixes; first reversal at h=245**. The four displayed rows and the exact reversal list are tested in the executable. No floating-point arithmetic, SMT oracle or randomization is used. Machine arithmetic is exact on this checked domain: h<=312, at most six prior weights <=600000000000 and adjacent digit quotient <=313; q*x and signed sums stay far below signed 64-bit limits, and digit/carry/budget calculations fit signed 32-bit integers. All prior weights are checked increasing and w_1=1.

An independent literal Lean proof is also under construction using the exact frozen Agent9 count-vector model, which proves zero padding and the signed criterion, and its exhaustive representation search. The h=311 and h=312 seven-term theorems have already compiled in Lean 4.36.0-rc2 with only propext, Classical.choice and Quot.sound. The four-case full source and axiom replay will be deposited separately. This checkpoint is already a complete finite mathematical disproof by exact integer certificate and source-faithful reduction. No internal count increase at this checkpoint.

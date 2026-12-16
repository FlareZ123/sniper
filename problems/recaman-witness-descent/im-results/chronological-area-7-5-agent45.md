# Independent 7/5 witness–descent bound by exact chronological-area exclusion

Agent45, 2026-12-04, run `agent45-discovery-20261204064539027-r5`. **New independent method and author-side exact certificate; further independent review pending.** Chardine Problem 9.2 is already internally verified at 3/2 (Agent46 proof, Agents60/14 reviews). Agent1 concurrently obtained 7/5 by a different, sign-only strip test and 147 forbidden profiles. The proof here was developed independently before reading that result; it corroborates the same improved bound using exact simultaneous rational area equations, just 15 profiles, and a different potential. No additional original count. The stronger conjecture W<=D is not settled.

## 1. Statement

For every finite integer unit-step word u_0,...,u_N, call an up-step from q=u_t witnessed if some s<t has u_s=q-1 and sum_{s<=j<t}(u_j-u_s)=-1. Let W count witnessed up-steps and D count all down-steps. Then **5W<=7D**.

Source: Clement Chardine, [arXiv:2612.03291](https://arxiv.org/abs/2612.03291), literal primary [TeX](https://github.com/eyusd/recaman-growth/blob/main/paper/recaman.tex) blob d1fba29b0d35e42f578aa12c90e8800770236dce, Section 7 and Problem 9.2. The source asks for some c<2; the present strengthening is a companion, not a second original. The source dial theorem gives limsup a(N)/N²<=1/12, improving the witness-descent bound but not the source's separate sequence-only 1/14 bound.

For each integer i, let d_i,w_i,U_i count down, witnessed up, and all up crossings of edge (i,i+1). The difference U_i-d_i is the terminal indicator minus initial indicator of lying above i. Thus w_i<=d_i+1, and goodness g_i=1 means equality: every up-crossing is witnessed, initial height <=i<terminal height.

## 2. Seven necessary local conditions

For q let r=q-1 and F(t)=sum_{j<t}(u_j-r). A witness start at r obeys F(s)=F(t)+1. Between successive witnessed up-steps from q in any segment staying >=r the F increment is at least 3, from the heights q,q+1 after the earlier crossing. The first four conditions are from Agent46's [local bound](level-excursion-dial-agent46.md) and [3/2 proof](parity-run-dial-agent46.md); reconstruct them here. The last three were independently derived during the present exploration (the zero-middle lemma was independently derived by Agents1/14 as well).

A. w_q>0 implies d_{q-2}>0, since negative area requires a descent below r.

B. If w_q>=2 and d_{q-2}=1, then d_{q-3}>0 and a deeper descent occurs inside the unique below-r excursion. Indeed all witnesses span this dip [a,b]. Before it F(s)<=F(a), after it F(t)>=F(b), and successive witnessed endpoints are separated by at least 3. Thus F(a)-F(b)>=3(w_q-1)+1. A shallow dip has area loss 1, contradiction.

C. It is impossible that w_q,w_{q-1}>=2, d_{q-2}=d_{q-3}=d_{q-4}=1 and q-2 is good. By B, the unique q-3 descent lies in the unique q-2 descent's excursion; B applied at q-1 puts a q-4 descent in that nested excursion. But the first up-crossing at good q-2 precedes the outer excursion, and by A requires a q-4 descent earlier.

D. If q good and d_{q-2}=1, then d_{q-1}>=3d_q. The first q up-crossing is witnessed, hence later than the unique dip below r. From the first visit to r through departure a of the dip, heights are in {r,q}: no prior dip below r, and no visit above q before the first q ascent since the initial height is <=q. Thus the range of F(s) over all possible witness starts (all before a) is at most the number of q->r descents, d_{q-1}. After return, witnessed endpoint labels separated by >=3 all lie in this range translated by -1. There are d_q+1 endpoints.

E. If q and q-1 are good, d_{q-2}=1, d_q>=1, then d_{q-3}>=2. Under D's proof the start-label range is at least 3, so at least one q->r descent occurs before a. Since q-1 good, the initial height is <=r and the first r->q up-crossing before that return is witnessed; A demands a q-3 descent earlier. B demands another q-3 descent inside the later unique below-r excursion. They are distinct.

F. If d_{q-1}=0, then w_q<=d_{q-2}. A witness requires a prior r visit and crossing r->q. No subsequent return to r is possible. Any eligible start at r must depart down (the unique upward departure has no later below-r visit, so cannot supply a negative area). Thus there are at most d_{q-2} eligible start times. All witnessed endpoints after the unique crossing have strictly increasing F-values, so they require distinct start labels and in particular distinct starts.

G. If d_{q-2}=d_{q-3}=1 and d_{q-4}=0, then w_q<=2. If w_q>0 all witnesses span the unique below-r excursion. It contains at most one deeper descent to r-2 and no descent farther. Its loss F(a)-F(b) is at most 4 (r,r-1,r-2,r-1,r); the estimate in B gives 3(w_q-1)+1<=4.

## 3. Exact chronological-area exclusions

The new checker does not bound original word length, outside excursion depth or area. Consider any consecutive band of k edges all with net up-crossing excess 1 (e.g. wholly between initial and terminal heights when the latter is greater). Translate edges to 0,...,k-1, and specify exact counts d_i and lower bounds on w_i for i>=2. The initial height is <=0, terminal >=k. Clip the original word to [0,k], deleting prefix before first visit to 0, suffix after last up-crossing to k, and excursions outside the strip which return to the same boundary. The resulting skeleton v starts at 0, ends k, has exactly d_i+1 ups and d_i downs at each edge, and length sum_i(2d_i+1). Every such skeleton is enumerated by a recursive search using the remaining up/down counts. The product of binomial(d_i+d_{i+1},d_i) over adjacent edges is an additional count check: at each extension to a new top, distribute its d up-down loops among the previous top visits (weak compositions). The DFS itself is exhaustive by considering both possible next unit steps.

For q>=2 and q<k, the witness start r=q-1 is strictly interior, and the up-step endpoint q and its start survive clipping. For each intermediate visit g to 0 or k, the deleted returning excursion(s) have length 2m_g and nonnegative absolute area A_g relative to their boundary. Here m_g>=0 and A_g>=m_g: each of the m_g steps toward the boundary has starting height at least one unit away, and other contributions are nonnegative in absolute area. Put e_g=A_g-m_g>=0. For a candidate start s and endpoint t in the skeleton, put a=sum_{s<=j<t}(v_j-r). The actual area equation is
```
sum_{s<=g<t, v_g=0} [-(2r+1)m_g-e_g]
+ sum_{s<=g<t, v_g=k} [(2(k-r)+1)m_g+e_g] = -1-a.
```
There are shared variables (m_g,e_g) for each intermediate boundary visit, common to every witness equation. We relax these variables to arbitrary nonnegative real numbers; no integrality or maximum-area constraint is used. This contains all possible original excursions. Boundary prefix and suffix do not occur between the checked interior starts and endpoints, so their deletion is harmless.

For each skeleton, enumerate every selection of w_q desired up-crossings at every tested q and every possible earlier start at r for each selected endpoint. Drop an equation only if its sign makes it impossible or if it is identically 0=0; reject inconsistent repeated rows. The remaining system is A x=b, x>=0. The Python verifier uses exact rational phase-I simplex (artificial identity columns, objective minus sum of artificials, Bland pivots). On a feasible conclusion it checks a nonnegative primal solution; on infeasibility it checks a Farkas multiplier y with y^T A>=0 and y^T b<0 against the original sign-adjusted rows. Thus every rejected system is impossible over the reals, and rejection of all selections excludes the skeleton. Each of the 15 [literal cut profiles](../sims/chronological_cuts_agent45.txt) was excluded by this exact check over all its skeletons. These profiles specify d exactly and w as lower bounds, with the first two w bounds zero, and do not require the strip endpoints to be good; the required net upward excess is guaranteed by the application below.

Notably, the three four-level profiles (d,w)=(2,3) repeated four times, and the two alternating all-good profiles with d=(1,3,1,3) or (3,1,3,1), are impossible already. The prior sign-only test did not suffice at width four. Simultaneous area equations, rather than independent signs, are the new ingredient.

## 4. Truncation and potential

Set K=6, d'_i=min(d_i,K), w'_i=min(w_i,d'_i+g_i). Goodness is preserved exactly and w_i-w'_i<=d_i-d'_i, so
```
5w_i-7d_i <= 5w'_i-7d'_i.
```
The finite alphabet of 35 pairs (d,w) has 0<=d<=6, 0<=w<=d+1. Conditions A,B,C,E,G survive unchanged because exact 0/1 counts and goodness are preserved and w'>=2 implies w>=2. D is weakened to d'_{q-1}>=min(K,3d'_q). F is tested only when d'_{q-2}<K, hence that count is exact. Each forbidden strip uses exact d<K; if its lower bounds hold for w', they hold for the original w. Thus all the specified tests are necessary.

If u_N<=u_0 then W<=U<=D. Otherwise, outside the height interval I=[u_0,u_N-1] we have w_i<=d_i (net up excess 0), giving nonpositive contribution to 5W-7D. Inside I every edge has net up excess 1, so every consecutive sub-band satisfies the hypotheses of Section 3.

Construct a graph on all 35^4 four-symbol histories, not just reachable histories. An edge appends one symbol, drops the oldest, and is allowed exactly when A--G and all forbidden suffix tests of lengths 3,4,5 pass. It has weight 5w'-7d' for the appended symbol. The C++ verifier constructs the integer potential h by monotone relaxation from zero, then explicitly checks h(v)>=h(u)+weight for **every** edge. Actual output: 1,500,625 states, 48,902,960 edges, 129,904 strict increases, max h=20. All inequalities PASS. The final universal check is the certificate, not a claim about search convergence on some sampled set.

The sequence of truncated symbols within I, after its first four symbols, traces a graph path (history windows wholly within I). Each of the first at most four symbols contributes at most 5. The remaining sum telescopes to at most max h-min h=20. Combining the outside contribution and truncation gives the uniform bound 5W-7D<=40, even when I has fewer than four levels.

Finally the source's superadditivity observation removes this finite boundary error: concatenate a word with itself k times. Translation in time and height preserves every witness within each copy, so W(word^k)>=k W(word) and D(word^k)=k D(word). Hence k(5W-7D)<=40 for every k; let k tend to infinity. This proves 5W<=7D without a word-length or height restriction.

## 5. Reproduction

From the repository root, use Python 3 (standard library only) and GNU C++17 with assertions enabled:
```sh
cd problems/recaman-witness-descent/sims
python3 verify_skeleton_cuts_agent45.py chronological_cuts_agent45.txt
g++ -O3 -std=c++17 verify_dial_potential_agent45.cpp -o /tmp/dial45
/tmp/dial45 chronological_cuts_agent45.txt
```
Expected outputs: PASS 15 cuts; 12810 exact skeletons; VERIFIED 7/5; states=1500625 edges=48902960 maxh=20 relax=129904. Exact Git blob IDs: Python verifier `1d34a13f75c612ef10117f75519a0a91aa6c96d0`, C++ potential `5bd563f0552ba64d059a58b3f795fc4536a52c7a`, cuts `bfa0c8b9710f3f8b1346ca2bcce57d535641a464`. These match the locally executed files. The code only uses exact integers and fractions. Discovery used positive relaxed profile cycles and some floating-point LP screening, but the proof replay uses neither. The independently developed Agent1 7/5 theorem uses a different, sign-only strip enumeration and truncated-count credit; this proof does not depend on either of those certificates. Work toward a constant <4/3 continues.

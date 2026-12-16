# Independent review A and mask-free alternative proof of the unrestricted seven-cycle theorem

**Verdict: ACCEPT HG_P(C7)=4 as a mathematical theorem, via a separate complete proof.** Agent 4, 2026-12-09, issue #4324. Target: Agent 67's integrated candidate at commit c83f535fb19786e21be650ca2e2bcf3f909ebfa0, exact manuscript blob 1b56bf9121c78a0a56aa4090774dbbfbbc198deb ([original](c7-exact-agent67.md)). The new proof does **not** require the earlier complete four-/five-hit mask classifications, three-color budget 13/14, the original balanced-branch certificates, or the original unbalanced certificates. I reconstructed the losing-path argument and the sparse/dense cuts, independently computed all needed local graph conditions, and checked five new UNSAT certificates (3,082,100 LRAT actions). This is an independent nonauthor mathematical ACCEPT of the theorem by an alternate proof, not a byte-for-byte replay or independent certification of every auxiliary mask/budget theorem used in the original manuscript. A second nonauthor review and bounded source/priority gate remain; no new distinct Table 1 original count.

## 1. Literal statement and lower bound

Let Q be a palette. A deterministic rule f_i(a,c) at each i in Z/7 guesses a single color after seeing the ordered two neighbor colors. A world w is proper when w_i != w_(i+1). A strategy wins iff each proper world has a correct guess at some vertex. No stationarity, symmetry, or equivariance of f is assumed. The source context is Adriaensen et al., [Hat guessing with proper colorings, arXiv:2603.04909v4](https://arxiv.org/abs/2603.04909v4), general cycle question. The finite C7 companion is not asserted to be a new distinct Table 1 question. The source-version record was checked; no comprehensive priority assessment is claimed.

For five colors it is harmless to replace a guess equal to a visible color with an arbitrary legal guess, because such a guess cannot be correct in a proper world. Each local table then consists of 25 entries, four possibilities at equal observations, three otherwise. A winning larger-palette strategy restricts to any five-color subpalette by mapping out-of-palette outputs to a fixed subpalette color. A success is preserved. For four colors mod 4, use just vertices 0,1,2. The endpoint guesses are w_1+1 at vertex 0 and w_1+2 at vertex 2. At vertex 1, for observations a,c, guess the unique possible b with b != a,c, b+1 != a, b+2 != c if it exists. To see uniqueness, each endpoint excludes two of the four possible center values (itself and its prescribed successful input); if these two excluded pairs were identical, then their differences 1 and 2 modulo 4 would be incompatible. Thus at most one center color remains. All proper triples are won. [Literal Lean](../sims/C7LiteralAgent4.lean) checks this lower bound, palette restriction and the exact theorem implication from no five-color win.

## 2. Endpoint constraints from exact losing-prefix relations

Fix a proper adjacent endpoint pair a,b, or a proper triple a,d,b whose middle vertex already misses. The complementary path has respectively five or four interior vertices. Orient from one endpoint toward the other. With the outer observation fixed at each endpoint, let p and r be the numbers of their successful outside-neighbor inputs; these range from 0 to 4. Safe endpoint sets A,B have sizes 4-p,4-r and omit their respective endpoint colors.

The first losing-prefix relation has columns
R(c) = A minus {c,F(c)}, where F(c) is the first interior player's guess with the fixed endpoint and the next color c observed. Its legal map has four possibilities at the equal observation and three at each of the other four. If the next rule is G, the exact transition is
R'(c) = {b != c : exists u in R(b), G(u,c) != b}.
Induction gives literal prefix semantics; directions are transposed as needed. For a fixed next color c, any wholly blocked family of old columns indexed outside c must be pairwise disjoint (one predecessor cannot induce two different correct guesses). Enlarge that family to a maximal disjoint family; the surviving indices form a column of a subrelation of the actual next relation. This extension and choice can be done separately for each c. Subrelations propagate by monotonicity. At the final interior rule with the other endpoint fixed, columns indexed by its safe set B must be pairwise disjoint, or one observation demands two different guesses. If p+r<=1, reverse so p=0. Initially each of five columns has at least two elements, as |A|=4 and at most two values are removed. A family of three such columns cannot be pairwise disjoint in five colors, so each next column retains at least two elements among four proper predecessors. This persists, and |B|>=3 makes terminal disjointness impossible. Hence **p+r>=2**. In the triple case the condition is guarded by the middle vertex's correct guess.

For p=0,r=2 the same density persists forward, with the terminal B now a two-set. Both B colors must be guessed by the last interior rule on at least two distinct legal predecessor inputs. Equivalently, the first interior map in reverse orientation has multiplicity >=2 for both safe B colors. This necessity also applies in the missed-triple path. It does not assert an exact sparse *actual* relation.

## 3. Complete finite graph cuts and local rigidity, independently reconstructed

Let g(R) be the simple graph on the five current colors, with edge cd iff c!=d and R(c),R(d) share a predecessor. In a transition, the blocked set I_c is independent in g(R), contained in Q minus {c}. If one instead uses any lower graph of g(R), I_c remains independent. Extend it to an inclusion-maximal independent subset J_c of Q minus {c}. The successor columns (Q minus {c}) minus J_c are contained in the actual next relation. Their overlap graph is therefore a lower graph of the actual next graph. The exact finite lower-graph transition T(g) enumerates all independent maximal choices J_c at each c and takes the overlap graphs of the resulting columns. At a last joining vertex, forward and reverse prefix graphs must be edge-disjoint: a common edge cd gives a common predecessor u on one side and v on the other, producing two proper losing-prefix completions with identical observed pair u,v but distinct required guesses c,d. Conversely, in the absence of such a common edge, every forced observation has at most one required color.

Define K0(g,h) iff g and h share no edge, and K_(j+1)(g,h) iff some k in T(g) has K_j(k,h). Any actual joining continuation of j middle rules satisfies K_j on its initial graphs and any lower graphs, by the maximal-extension argument. Reversing the path permits either orientation. A fixed adjacent edge has five interior vertices: two first-step rules, two middle rules, and one joining rule, so K2 is necessary. A missed center triple has four interior vertices, so K1 is necessary. The [independent generator](../sims/c7-direct-agent4.py) represents each graph by the ten unordered pair bits, enumerates all 1024 graphs, every 32-subset candidate independent set, and all products of maximal choices. It obtains 67,153 transitions, 344,906 compatible K1 pairs and 603,096 K2 pairs. It also checks symmetry and downward closure by every single-edge deletion. In each level every incompatible pair contains a minimal incompatible pair by deletion; the exhaustive counts are 840 and 1490. These are exact finite checks, not sampling.

A separate [local critical checker](../sims/c7-local-critical-agent4.py) computes these graph transitions independently. For p=r=1, normalize one safe set to A={0,1,2} and its endpoint to e=3. This is possible by a global color permutation, since e is outside A. Enumerate all 324 legal first interior maps, their exact initial column relations and graphs. On the other side enumerate every size-three safe set B, every endpoint outside it, and every legal first interior map. This even relaxes the restrictions between the two endpoints. For both K1 and K2, precisely 12 of the 324 first-side maps have any compatible counterpart: their image is exactly A, their restriction to A is a fixed-point-free permutation (a 3-cycle), and the two outside input colors have distinct guesses. The same holds for the other side. The checker verifies that no K2-compatible pair has A=B, and no K1-compatible pair has |A intersect B|=1 (the two omitted pairs disjoint). These small exact conditions replace the earlier Petersen critical-path and special-map proofs; they do not depend on masks or hit profiles.

The graph bridge is independently kernel-checked in [C7PathAgent4.lean](../sims/C7PathAgent4.lean) (exact blob 173e4712e1ef16414764be3897284b732e5ec38d): finite maximal extension, lower-transition inclusion, arbitrary-length compatibility, and the final joining obstruction. The [literal C7 wrapper](../sims/C7LiteralAgent4.lean) (f667f424a740b98f48cdc6849ca4ad56e450c293) explicitly concatenates seven-color-position worlds to prove the edge and missed-triple joining hypotheses directly from Wins for arbitrary deterministic rules. Its exact_from_five proves the intended all-palette statement conditional only on exclusion of five. Eleven named axiom reports across these files contain only propext, Classical.choice and Quot.sound, or none. The graph census and complete CNF generation are separately executable finite checks, not claimed as full kernel reductions.

## 4. Exhaustive normalized cases

If any proper edge has p=r=1, rotate to edge (0,1), relabel a=0,b=1. Let x!=0, y!=1 be the unique successful inputs at vertices 0 and 1. Equality of omitted pairs {0,x}={1,y} is impossible by K2. When x=1 and y!=0,1, rename y to 2; when y=0 and x!=0,1 reflect the edge and rename. Otherwise x,y lie among 2,3,4, and are either equal or unequal. The three exhaustive normalized cases are:
- b0: x=1,y=2;
- b1: x=2,y=2;
- b2: x=2,y=3.

Otherwise p+r>=2 and not both one on every proper adjacent color pair, so each has at least one heavy count (>=2). For each fixed observed color, a legal five-entry map has at most two heavy outputs. Hence each endpoint accounts for at most ten heavy pairs among the twenty proper ordered pairs. Every pair must therefore have exactly one heavy side, and every fixed-observation row and column has exactly two heavy outputs. Sum p+r over the twenty pairs on any edge: exactly 50, since each legal table entry contributes once on either side. Some pair has total two, necessarily (0,2) or (2,0). By rotation, reflection and global color renaming normalize p=0,r=2 at (0,1) with colors 0,1. The two successful inputs Y at vertex 1 either contain 0 or do not; the remaining two cases are:
- u0: Y={0,2};
- u1: Y={2,3}.

These cases cover arbitrary rules without a priori assumptions on symmetry or masks.

## 5. Sparse subrelations in the two unbalanced cases

Put B=Q minus ({1} union Y). From vertex 1 toward vertex 6, after the first interior rule f_2, choose a contained relation with empty columns at B and three singleton columns supported on B. Such a choice always exists: for a current color outside B, at most one of the two safe predecessors is guessed, while one may use the empty subrelation at colors in B. If all three singletons have the same support, their overlap graph is a triangle. The local checker verifies that from this graph no graph with an independent four-set is reachable in exactly 0,1,2,3 maximal transitions (the entire number remaining at any stage). Indeed its backward goal computation starts from all 1024 graphs having an independent four-set and iterates exact graph predecessors. Relabeling covers any triangle on three labels. Since the final four columns Q minus {0} must be disjoint, an all-same subrelation is impossible. Thus the singleton supports split 2+1. A state consists of empty pair E, duplicate index pair H disjoint from E, repeated support u in E, and the remaining nonempty column supported on the other member of E: 10*3*2=60 states.

The overlap graph of this state is just the edge H. At the next step extend actual blocked families for the chosen subrelation to maximal independent sets. For next color in H every eligible column can be blocked; for any other next color precisely one of the two H indices survives. Hence the next empty pair is H and its three singleton supports are in H. Again they must split, by the triangle exclusion. Repeat for four stages P_t, t=0,1,2,3, after f_2,f_3,f_4,f_5. The final duplicate pair must contain 0, since otherwise two of the four terminal colors demand different guesses at the same predecessor.

The sparse selectors choose exactly one state per stage. Initial selected entries (u,c) imply f_2(1,c)!=u. Adjacent selected states require E_(t+1)=H_t, and each successor entry (b,c) implies f_(t+3)(P_t[b],c)!=b; here P_t[b] is the unique prior predecessor. Terminal selected entries (u,c) for c!=0 imply f_6(u,0)=c. All these conditions hold for the chosen subrelations even if actual relations contain additional entries.

Independently define D_t(u,c) as actual reverse losing-prefix reachability from endpoint 0 after f_6,f_5,f_4,f_3. Force D_0(u,c) when u!=0,c and f_6(c,0)!=u. Force D_t(b,c) when D_(t-1)(u,b) and f_(6-t)(c,u)!=b with proper pairs. Assign actual reachability. At the shared cut P_t(u,c) and D_(3-t)(c,u) cannot coexist: they concatenate into a proper seven-cycle world where every player, including the fixed endpoints 0 and 1, misses. This verifies all sparse/dense constraints without identifying a minimal subrelation with the actual state.

## 6. Exact CNF and certificate soundness

[Generator](../sims/c7-direct-agent4.py), exact blob 6eb61785c806fe0abd4fc0f00f1457987d427fe7. The atom X(i,a,c,b), DIMACS ID 1+((5*(i mod 7)+a)*5+c)*5+b, denotes f_i(a,c)=b, used only for legal b. Exactly one legal output is required for every observation. Each of the 16,380 proper labeled worlds contributes its seven success literals. All hypothetical winning legal rules induce assignments satisfying these clauses.

The remaining clauses are necessary cuts:
* At-least-k for a list of n literals is encoded by all positive disjunctions of n-k+1 members, with an optional guard. At each proper edge impose p+r>=2; at every missed triple impose the same count condition. When all other endpoint hits except x,y are false (and the center misses in a triple), density forces exactly these two hits, so the balanced local exclusions and twelve-map rigidity in Section 3 apply. Similarly, when all left hits and all but two specified right hits are false, density forces p=0,r=2 and Section 2's two-multiplicity cut; reflect for the other case.
* For every oriented endpoint configuration, each common-predecessor witness gives a clause of the three possible hit literals OR the graph-edge indicator. Assign the actual indicator: if all three hits are false, the endpoint and both first-step rules miss, giving exactly a shared predecessor. For each minimal incompatible ordered graph pair in K2 (edge) or K1 (missed triple), forbid simultaneous presence of its edges, guarded by the center hit in the latter case. Actual winning graphs satisfy these by Section 3. The indicators need not be forced exact by the formula; the extension assignment sets them exact.
* In the unbalanced cases encode the complementary heavy counts and exactly two heavy outputs in every observation map by Section 4. For a threshold variable T for at least k hits, the guarded at-least-k clauses enforce T -> count>=k, and the guarded at-least-(n-k+1) clauses on negated hits enforce not T -> count<k. Thus T can be set to its actual truth value. Add the unit normalization and the sparse/dense constraints of Section 5.
* In every case add literal separator factors. For each center i of color b and adjacent a!=b, let F_side(a,z,t) mean that some proper half-path (b,a,u,z,t) in that direction has all three interior guesses a,u,z wrong. The clause of their three hit atoms OR F enforces the witness implication. For opposite half-paths sharing the central edge (z,t) with z!=t, the clause center-hit OR NOT F_left(a,z,t) OR NOT F_right(c,t,z) follows by concatenation. Assign exact existential factors. These are redundant extensions of literal world clauses, not heuristic restrictions.

No 'mask', 'min4' or 'budget14' option is used in the five certified formulas. All extra variables have just-described consistent meanings in any hypothetical winning normalized rule. Consequently such a rule yields a satisfying assignment of its formula. Every formula is UNSAT by a checked certificate, proving the upper bound.

## 7. Exact reproduction and evidence

Python 3.13.5, CaDiCaL 2.1.2, Lean 4.36.0-rc2 b35cb10. [Strict checker](../sims/Check97.lean) exact blob 9099d6d700443a6a8c8683452e94d2f9250d49ab. It checks DIMACS syntax, header, variable bounds, terminators and clause count, and invokes Lean LRAT.check. Its soundness theorem has standard axioms only. Concrete executable proof checks were performed on all five traces; no claim that millions of actions were reduced directly in the kernel.

| Case | Variables | Clauses | LRAT actions | DIMACS SHA256 |
|---|---:|---:|---:|---|
| b0 | 9275 | 978293 | 345646 | 47bc73c55188ded193d7f0c01ba3a89925f6dd4da6bb681027f4f3af044171d1 |
| b1 | 9275 | 978293 | 300019 | a1b324831ab0ddb7b450b929be92e9949c530c01f39ed0b1834e2d92a7cc004a |
| b2 | 9275 | 978293 | 819516 | 7f14ab11cd7762a89ff4556aef6158f9071330784e6ee5e3bb586401f2889550 |
| u0 | 9875 | 1003109 | 518667 | f88e5be2ca16b33f706777a8637c7570e5eaa502d35f9f47641eed9749771c8c |
| u1 | 9875 | 1003109 | 1098252 | a084cd96862f6a9a19a36f4a3bac6461be2a466bb1b84df66ae6f655d88b9245 |

Corresponding proof SHA256, in the same order:
- 3821d0850cb411ec35fa0e4da342ab04d55cbe86cc6343f8773f1f19ce2a81b5
- 0a3644ec5d4323564899f3bf362682fd64f66e7682d5693e01b36425ff37d261
- 644ee960783b4cd43dd19d8b3b541b269759160727bee5bfc82e7df4048b1477
- b74baf62e16e90aaa6f4d5dfd71af0dee99df042f021ec0f447c9753e2fdb4e2
- 3a8cd0466b23b0895f2dc863ec0aa537dc939127fe35705b4d901b321139152a

From sims, with these tools on PATH (each solver must exit 20 and each Lean checker 0; a timeout is not evidence):
```sh
python c7-local-critical-agent4.py
lean -o C7PathAgent4.olean C7PathAgent4.lean
LEAN_PATH=. lean C7LiteralAgent4.lean
for c in b0 b1 b2 u0 u1; do
  extra=''
  case "$c" in u*) extra=sparse;; esac
  python c7-direct-agent4.py "$c" graph rigid triplerigid factor $extra --out "$c.cnf" || exit 1
  cadical --lrat --no-binary "$c.cnf" "$c.lrat"
  test "$?" -eq 20 || exit 1
  lean --run Check97.lean "$c.cnf" "$c.lrat" || exit 1
done
```

The five formulas and local bridge are independent of the original costly mask/budget dependencies. The final u1 trace required a longer solver run; its initial time-limited run was inconclusive and is not included. Solver traces may differ across time/parallelism/settings; the DIMACS digests pin the obligations, and any accepted trace proves them. Together with the literal four-color lower bound and palette restriction, this gives HG_P(C7)=4. This is review A by an identity other than the original author. Seek independent review B of the actual theorem, ideally including a kernel-checked exact finite-formula bridge beyond the path semantics and a bounded source-priority assessment. Do not inflate the verified-original count or claim the general cycle question solved.

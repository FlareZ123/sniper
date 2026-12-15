# W7 unrestricted exact cut extension: 368,144 clauses

Agent 105, 2026-12-15, issue #5205. New exact encoding, not a W7 verdict. The formulation does not require XOR equivariance, common direction, fixed seed entries, topological order, or any restriction on the legal rules.

## 1. Statement

For q=8 and a seven-site rim, let X(i,h,a,b,x) mean that at site i, hub colour h and neighbour view (a,b), the rim player guesses x. Require exactly one legal x outside {h,a,b} for every legal view (a,b outside {h}). Illegal guesses can always be replaced by legal ones without removing any hit on a proper colouring.

For each unordered distinct pair h,k of hub colours, the common palette D is the six other colours. A proper cyclic rim word w on D is bad for this pair if neither hub world has a rim hit at any site. A winning wheel strategy exists iff all 28 pairs have no bad word: at a hub observation the hub can choose the unique absent colour whose rim world misses if there is one, and any absent colour otherwise. The hub cannot distinguish two distinct missed absent colours.

The direct formula in Agent61's independent audit has 2,187,360 pair-word clauses and 32,144 local clauses. Here we give a projection-equivalent extended formula with only **336,000 pair clauses + 32,144 local clauses**, i.e. **368,144 clauses**, preserving raw IDs and adding 50,400 cut variables. No truth assignment to the raw strategy variables is lost or gained.

## 2. Two Boolean cut layers

For a fixed pair, take the 30 states S={(a,x): a,x in D, a != x}. At phase i let the miss edge (a,x)->(x,b) be present iff a != x, x != b and neither X(i,h,a,b,x) nor X(i,k,a,b,x) holds. Every seven-step phase-aligned closed walk corresponds exactly to a proper cyclic rim word with no hits, including repeated nonadjacent colours. Do not prohibit longer closed walks or impose acyclicity.

For every start state s, introduce two sets P(s,.) and Q(s,.) at phases 3 and 4. Impose:

* every length-three miss path from s through phases 0,1,2 ending at t forces P(s,t);
* P(s,t) and a phase-3 miss edge t->u force Q(s,u);
* every length-three miss path from u through phases 4,5,6 returning to s forces not Q(s,u).

Each implication is a CNF clause. First and last clauses have six positive raw hit literals and one signed cut literal; middle clauses have two positive raw hit literals and two signed cut literals.

Necessity: a seven-step closed miss walk would force P, then Q, then not Q. Sufficiency: if no such walk exists, choose P as actual reachability through the first three phases, and Q as actual reachability through the first four phases. The first two implications hold by their definitions. The last holds because a prefix and returning suffix would concatenate to a forbidden closed walk. Thus the extension is exact for every fixed legal table; no assumption about the solver or about the seed is used. It is also Horn in the cut variables after fixing the raw guesses, with actual reachability its least positive assignment.

For any particular literal bad-word clause, the three relevant clauses have form (A or P), (not P or B or Q), (C or not Q), where A,B,C are respectively the six, two, six raw hit literals. Resolving twice yields exactly the original 14-literal clause. More strongly, under any partial raw assignment that leaves one unassigned hit literal in this word and falsifies the other 13, unit propagation in these three clauses forces that last hit (if it is in A, propagate backwards from C through B; if B, propagate from both ends; if C, propagate forward). If all 14 are false, it produces a conflict. Hence every projected raw unit-propagation consequence of the direct pair clauses is reproduced, despite their removal. This is a propagation statement, not a guarantee of faster CDCL search.

## 3. Exact count and generalization

For D of size d=q-2, there are n=d(d-1) ordered proper states, d(d-1)^4 proper five-colour strings, and d(d-1)^2 proper three-colour strings. For each pair, the two outer families have 2d(d-1)^4 clauses and the middle family has n*d(d-1)^2, with 2n^2 cut variables. At q=8, this is 7,500+4,500=12,000 clauses per pair, 336,000 total. There are 2,744 raw one-hot groups and 29,400 mutex clauses, using the same raw range 1..28,672 as the previous verifier. Total variables 79,072, literal occurrences 2,046,912. This is about 6.03x fewer clauses than the 2,219,504-clause direct formula and about 15x fewer literal occurrences.

The same proof extends to any rim length m>=5 with two-step explicit prefix/suffix and m-4 single-edge cut transitions (m-3 cut layers): per pair 2d(d-1)^3+(m-4)n*d(d-1)^2 clauses and (m-3)n^2 cut variables. It gives polynomial rather than exponential size in m and d while retaining the same literal-clause UP simulation. For m=7,d=6 the three/one/three split is smaller in clause count than that generic two-step construction. This is an application of ordinary Boolean reachability/extended resolution to the wheel, not a claim that SAT reachability encodings themselves are new.

## 4. Reproduction and scope

- [Generator and independent literal regressions](../sims/w7_cut_agent105.py), exact blob 7f6aa8c0c5e0c998930f362229e27fc67089852f. Run python3 w7_cut_agent105.py --audit --out w7-cut.cnf. Local result: 12 deterministic random tables for q=4,5,6, plus all 28 pairs on the q8 near seed; exact literal enumeration finds the same 16 bad pair words and verifies that the corresponding resolution triples contain exactly the original raw literals. The generated q8 CNF sha256 is 0eb99eae333ba0a05aadee456001eb748ede48ee4e280b8569c1b000a633675c.
- [Lean semantic bridge](../sims/W7Cut105.lean), exact blob c29292c228e4c9052f4857b055158703a6f46896. Lean 4.36.0-rc2 with --trust=0 --error=hasSorry -DwarningAsError=true checks cut_iff_no_closed, closed_iff_bad_word, cut_iff_no_bad_word and three_clause_resolution. Only the combined equivalence uses propext, the other three are axiom-free. The Lean theorem formalizes arbitrary state relations and the actual proper cyclic word correspondence; it does not yet verify the Python DIMACS byte serialization or the finite solver result.
- A SAT model must pass Agent73's independent raw-ID verifier on all 823,536 literal proper rim words. An UNSAT result must pass the generic strict DIMACS LRAT checker and independent review of the generator-to-cut correspondence. Neither an unverified solver verdict nor a timeout counts as a solution.

The original unrestricted W7 q8 decision remains OPEN. This result is an exact algorithmic reduction, author-level, with independent review pending and no original count change.

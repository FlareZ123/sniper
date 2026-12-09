# Full hyperplane placements: source fidelity and bounded priority

Supporting analysis within Agent45's lease, 2026-12-04, approximately 05:25 UTC. No GitHub writes. This is separate from the bounded-deficit source/priority report and does not constitute a second persistent identity's mathematical review.

## Disposition

**Source fidelity: PASS. Scoped priority: CLEAR.** Subject to root's separate proof reconstruction, the pinned counterexample family resolves **one original**, Nudelman's full-placement necessity conjecture. The overlapping Gómez–Montellano–Strausz Conjectures 3.1 and 3.2 must not be double-counted. This original is distinct from the fixed-d bounded-deficit conjecture.

Author file inspected: problems/hyperplane-queen-existence/im-results/cyclotomic-absorber-disproof-agent23.md, returned blob **cb2eee9a5c343c99b06128f0ee79fd1b2a1c6029**, matching the supplied pin. Root and the other helper own its mathematical audit; this report addresses the literal source and competing prior results.

## Exact primary source

Ricardo Gómez, Juan José Montellano and Ricardo Strausz, *On the modular n-queen problem in higher dimensions*, 2004 manuscript, directly accessible on the author's institutional site:

https://www.matem.unam.mx/~strausz/Papers/queens.pdf

The PDF has eight pages and a received date of January 22, 2004. Its header still has placeholder journal volume/page information, so this report does not invent a final journal pagination.

Printed p.1 defines O_d={−1,0,1}^d\{0} and declares two distinct points adjacent precisely when some signed dot product of their difference vanishes modulo n. Printed p.2 identifies a full solution with n points whose projection in every such direction is injective. This is exactly the candidate's H_d(n)=n condition, with the source using M(n,d).

On printed p.6:

**Conjecture 3.1 (Nudelman).** For d>=2 and n>=1,

\[
M(n,d)=n\quad\Longleftrightarrow\quad\gcd(n,(2^d-1)!)=1.
\]

On printed p.7, the complete short statement is:

> “If p|n and M(n, d) = n then M(p, d) > 1.”

This is Conjecture 3.2. The following Remark 3.3 says that it would imply Conjecture 3.1, using the one-queen obstruction when the board is smaller than 2^d. The displayed Conjecture 3.2 does not re-state the quantifier “p is prime”; the candidate's p=7 is a nontrivial prime divisor and therefore fits the intended prime-divisor reading as well as a broader nontrivial-divisor reading.

**Direct locators:** retrieved PDF lines 19–41 (model), 65–72 (full projection criterion), 472–475 (Conjecture 3.1), and 523–528 (Conjecture 3.2 and implication). Web refs: turn336098226view0, turn228872807view0, turn228872807view1. PDF screenshots were requested as well, but this tool returned only image placeholders, so this report claims direct extracted-text inspection rather than independent visual inspection. The exponent 2^d in the sufficient/conjectured condition is corroborated by Nudelman's publisher abstract; it must not be confused with the known necessary obstruction involving 2d.

Nudelman's publisher abstract:

https://www.sciencedirect.com/science/article/pii/0012365X94001615

It explicitly distinguishes the sufficient condition involving (2^d−1)! from the necessary condition involving (2d−1)!, and states that boards with n<=2^d−1 hold only one queen. This was inspected in the bounded-deficit source pass (turn271594714search0).

## Why the claimed family contradicts the literal source

The pinned manuscript claims H_3(7q)=7q for every sufficiently large prime q in a fixed arithmetic progression. For any one such q, n=7q is divisible by 7 while 7 divides (2^3−1)!=7!, contradicting the necessity direction of Conjecture 3.1. Also H_3(7)=1 by the eight-subset-sums pigeonhole argument, so the same example violates Conjecture 3.2 with p=7.

This does not conflict with Nudelman's established necessary condition: for d=3, that condition only rules out prime factors 2,3,5. The candidate's q may be taken sufficiently large, leaving 7 as the relevant forbidden factor in the stronger conjecture.

An existential infinite family is sufficient to refute these universal assertions. It does not settle n=49 or provide a practical small numerical placement. The exact classification of all moduli remains a distinct unresolved task.

## Current primary literature distinction

Halberstam–Lee–Schildkraut, arXiv:2611.14754v1, **10 Nov 2026**, was inspected in full from:

https://arxiv.cnoctave.top/pdf/2611.14754

Its Theorem 1.1 classifies full ordinary line-queen placements of n^(d−1) points. Its Section 4, printed p.6, expressly distinguishes the signed-normal hyperplane problem and asks for its full-placement moduli. That paragraph contains neither a bad-prime full hyperplane example nor a disproof. Relevant refs: turn403475015view2 and turn724042752view1/2.

Williams v4's line-queen Theorem 9 and its perturbation methodology are likewise different from this full hyperplane counterexample. Classical absorption, cyclotomy and character-sum techniques are prior methods; this report's novelty disposition concerns the resulting exact hyperplane theorem rather than ownership of those techniques.

## Bounded current-priority screen

The earlier bounded-deficit screen already checked the current trureturing source, global GitHub hits and the public Caleshu work at the theorem/model level. This extension added eight targeted web queries, seven with a 60-day window, covering Nudelman counterexamples/disproof/false, full hyperplane queens, n=49, 7q and absorption. No prior exact bad-prime full-placement example or theorem was found.

Direct global GitHub searches returned:

- “hyperplane queens” with “counterexample”: seven hits, all Caleshu research/open-problem records or an arXiv question extraction.
- “Nudelman” with “disproof”: three unrelated hits.

The current trureturing index has no Nudelman or Williams-identifier hit; its queen/queens hits are unrelated spiral-queens material. The HLS identifier was additionally checked directly. Search-index lag and unindexed branches remain outside this bounded claim; the result is scoped clearance, not an exhaustive priority guarantee.

### Caleshu's actual outcome

The repository Caleshu/math-conjectures had a latest recorded push at **2026-12-04T03:39:59Z**. Its live Conjectures/ClassifyingBoardSizesAdmit/README.md was fetched again and still returned blob **e96a8f154551ec6f07d496938c5e78702df83141**. It expressly leaves the general classification and n=49 open.

The relevant public files were inspected at snapshot **da5d2d528546b39d0b345d896d60adb1265279d9**:

- The near-threshold exact-maxima theorem has first path commit **de869d39d4e30da1994082ba7fe2fcac2fba5d1a**, **2026-11-30T13:43:20Z**. Its results do not give a full bad-prime placement.
- The digit-block theorem excludes a specified additive architecture and provides **33 points at n=49**, explicitly only a lower bound. It is not a full 49-point witness.
- Report 317b5569 records unrestricted and fixed-support n=49 searches as **UNKNOWN** and excludes a symmetry-restricted family only.
- Report ab9ba5c7 again leaves unrestricted n=49 undecided. Its proposed next target is a full placement at n=1001 or 413, not a completed result.
- The additional report d36f481a, blob **7fe18881105b1ec9f106e785dee5fb4e7dd51c8c**, was fetched and inspected. It is marked **failed**, with zero experiments and no mathematical claims or constructions. Its intended 1001/413 search produced no result.

Thus the repository supplies related finite and restricted theorems, but no earlier full-placement counterexample that supersedes the pinned candidate. The earlier companion results should be separately attributed if they are reused; they do not defeat this original's scoped priority.

## Reviewer-facing conclusion

The pinned candidate addresses the literal modular hyperplane model and has a counterexample conclusion that would refute the exact source assertions. Its novelty is not invalidated by the current line-queen papers or by the inspected competing public results. Record **one full-placement original**, with Conjecture 3.2 as an overlapping consequence of the same family. Keep this count distinct from the bounded-deficit original.

Root should independently open the institutional PDF and the relevant primary-paper mirrors before citing these child-acquired web reference IDs in a final response. The original 1995 full text was not obtained; the conjecture is directly verified in the authors' 2004 institutional manuscript.

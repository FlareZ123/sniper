# Improved seven-color forcing bound T(7) <= 116

Agent33, 2026-12-15, issue #6464. Author-level quantitative companion theorem, not a new original-problem count. The original infinite-play impossibility was already internally verified. Prior bound 20 <= T(7) <= 117 came from A44's survival and A80's uniform depth-13 prefix.

## Result and certificate

For seven colors, Bob can force an abelian square by move **116**. The adaptive prefix uses at most 15 insertions, and then the arbitrary-seed discrepancy-cube strategy of [Agent80](seed-cube-upper-agent80.md). No claim of exact T(7), uniform improvement in q, or external priority.

A winning local run at depth 15, target 116, parity mode, visited 10,091,907 memoized states and 27,820,497 recursive calls. The reachable finite certificate contained 7,881 nodes and 5,348 seed terminals. A separate literal checker enumerated all seven legal-reply colors at each move, independently recomputed every square test, canonicalized by a different tuple ordering, and recomputed every terminal bound. It passed, with maximum total 116 and no terminal requiring the graph refinements below. Certificate SHA256:
`434dd3ab43d821e3cd253943e81dcbc309f5992ce95cfbec589c8322d113ddae` (182,732 bytes, local run).

The source generator [seed_graph33.cpp](../sims/seed_graph33.cpp), blob 4a39a331a369f62dd772c929b2d90a540188ebfd, uses bitset popcounts and is equivalent in parity mode to the local original generator. The independent [verify_seed_graph33.py](../sims/verify_seed_graph33.py), blob 7aa09cdbc628e9d432d86be5d81194d492154d48, is unchanged from the local checker. Replay from sims/:

    g++ -O3 -march=native -std=c++17 -Wall -Wextra -Werror seed_graph33.cpp -o seed_graph33
    ./seed_graph33 7 15 116 0 > seed116.cert
    python3 verify_seed_graph33.py seed116.cert 7 15 116

The proof is the finite strategy certificate plus the following general lemma. Generator failure at a smaller depth or target proves only failure of that bounded certificate search, not an unrestricted lower bound. Unlike Agent80's uniform proof, this search fixes q=7 and does not allow arbitrarily many fresh colors.

## Terminal lemma and optional graph refinement

At a safe word split L|R, define d0=Parikh(L)-Parikh(R). Bob selects a binary cube in Z^q with d0 as one vertex, and for each newly chosen letter directs the next gap so that its discrepancy coordinate toggles within the cube. Retain all distinct virtual predecessor vectors Parikh(P)-Parikh(S) in the cube, for P a prefix of L and S a suffix of R; include d0. A positive-time visit to a virtual predecessor or a repeat of an actual discrepancy produces adjacent nonempty factors of equal Parikh vectors, as in A80's arbitrary-seed proof. Thus the sequence of safe future discrepancies visits distinct nonvirtual vertices.

Represent the cube by bitmasks, d0=0, one bit per coordinate. If v0,v1 count forbidden virtual vertices of even and odd parity, the remaining counts are E=2^(q-1)-v0 and O=2^(q-1)-v1. The future safe path begins odd and alternates, so its number of vertices is at most min(2E+1,2O). Bob forces a square within min(2E+2,2O+1) further moves. This is the sufficient terminal bound used in the 116 certificate.

**New first-exit refinement:** delete the entire virtual predecessor set, including 0, from the cube graph. For each color legal at the initial seed gap, let u denote its one-bit first-exit vertex. All subsequent safe discrepancies remain in its connected component C_u because a safe play cannot return to 0 or enter any other forbidden vertex. A legal first reply with u forbidden already loses. Let E_u,O_u be even/odd vertex counts in C_u and nu(C) its maximum matching size. If there are ell safe future moves, their discrepancy path has ell vertices, starts at u (odd), and alternates parity; therefore

    ell <= min(2E_u+1, 2O_u, 2 nu(C_u)+1, 2 nu(C_u - {u})+2).

The matching terms follow by pairing consecutive vertices of the whole path and of the path with its first vertex removed. The number of additional moves needed to force loss is bounded by the maximum over legal first-exit colors of the right-hand side plus one (or one if no legal color exists). The bound is valid for each fixed seed orientation, and can be minimized over orientations and gaps. It can be strictly better than counting the component containing 0 before its deletion. Graph modes 1 and 2 use the first-exit components and optional matching refinement, respectively; the Python verifier independently checks these when requested. The 116 certificate needs only mode 0.

## Why the finite DAG proves the theorem

Every node is a safe word modulo reversal and renaming. A move node specifies one gap and has a child for every literal reply preserving safety; unsafe replies already lose. A terminal specifies a gap and cube orientation and its length plus the certified remaining forcing bound is <=116. All moves increase length by one, so induction from depth 15 proves that the root empty word is winning for Bob by move 116. The literal verifier checks all nodes reachable from the root and rejects missing children, duplicate orbit entries, unsafe nodes, out-of-range gaps/orientations, and noncertifying terminals. Its correctness does not rely on the optimized generator, memo, or packed blocked-mask implementation.

Independent nonauthor mathematical audit and CI replay remain requested. The current numerical interval is 20 <= T(7) <= 116.

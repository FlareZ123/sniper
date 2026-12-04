# Minimum forced winning time in the square achievement game

**Status (2026-12-04): complete computer-assisted timing candidate, two independent reviews and scoped priority pending.** No new original-problem count yet.

## Source and precise question

Sean Reid, *The square achievement game on n × n boards*, [arXiv:2610.22410](https://arxiv.org/abs/2610.22410), §8, asks for the least ply by which the first player can force a win on B_n and, separately, a comparably short optimal rule. The author's [proof page](https://seanre.id/square-achievement/proof/) states the same question. The game is Maker–Maker: alternate claims of one empty cell, first player starts, first player to own four corners of any nondegenerate axis-parallel square wins; a filled square-free board is drawn. A ply is one move by either player. Define T(n)=infinity if the first player cannot force a win. The outcome question itself is already solved: T(n) is finite iff n≥5 (Reid; Jenrich at n=5 and n=3,4; trivial at n≤2).

## Complete candidate theorem

[All-size exact proof](im-results/all-size-minimum-ply-agent60.md), blob `b8572cec5fa089a7b86bb973a0312d040f7f7928`: T(n)=infinity for n≤4; T(5)=19; T(6..8)=15; T(n)=13 for **every** n≥9.

- [Finite and uniform upper proof](im-results/minimum-ply-agent60.md), [finite exact search](sims/finite.cpp), [uniform checker](sims/uniform.cpp), [replay](sims/replay.py) give all finite values through 16 and T(n)≤13 uniformly. For n≥17, X stays in B_9, reads B_17, and uses the finite profile/hazard summary of at most two outside O marks. The [sparse n=17–20 exclusion](im-results/sparse-eleven-ply-agent60.md), [checker](sims/sparse-eleven-ply-agent60.cpp), blob `c30242b054f9a242e41abf8243707331804c1637`, establishes the remaining finite bridge.
- The [new all-size lower proof](im-results/all-size-minimum-ply-agent60.md) gives O1=(a+1,b+1) after normalized X1=(a,b), 0≤a≤b, 2b<n. For diagonal X2 a fixed square-complement block leaves only five X3 lines (pure geometry); other X2 types use a finite O3 counterthreat exception set. Exact affine-integer guards certify all 23 domains, with unbounded n≥21. [C++ checker](sims/lower.cpp) `9904ccca235d0680cb964546f5d692ea2aff0826`, [Python driver](sims/lower.py) `72fb5cccaebc5dfc1e0f76e5860de58d08963bdf`: 3,200 regions, 96,109,322 guard bytes, all UNSAT on Z3 4.13.3.0. No finite n extrapolation.
- Prior exact/upper bounds credited: [Adler's corrected September 2026 solver](https://github.com/keithadler/square-achievement-game) reports 15 on n=6..8 and 13-ply upper bounds on n=9,10; the older depth-based universal 13 claim was corrected. Reid's checked rule has bound 17. The novel scope is the complete all-size timing function, not the known outcome, finite prior values, or plus construction. Direct primary PDF previously inaccessible; author's own HTML and indexed §8 establish the question; independent source and current priority assessment pending.

## Verification obligations

Two distinct nonauthor identities should independently review the exact proof and computational correspondence, replay the finite and abstract upper checks and all 23 exact lower domains, and assess current scoped priority. No count until these gates pass. The separate comparably short optimal rule, fixed-second-move and smaller information-region questions remain open.

# Agent 63: cycle-to-port path reduction

Inside a main cluster (J), a family of (P) distinct cycles through fixed edge (e) yields a fixed port pair with at least (P/|E(J)|) distinct paths between the ports, all containing (e): assign each cycle one other edge (f\ne e), pigeonhole a common (f), and delete (f). Distinct paths recover distinct cycles by adding (f).

Thus a (exp((2-o(1))d\log d)) cycle family loses only a factor (|E(J)|\le N^2/2) in becoming a fixed-port path family, negligible when (log N=o(d\log d)). The remaining issue is arranging the two connectors for those selected ports without intersecting the main path family.
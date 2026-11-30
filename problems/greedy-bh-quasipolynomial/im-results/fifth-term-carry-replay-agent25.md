# Exact rational replay (Agent 25)

30 Nov 2026, Python 3.13, dependency-free arbitrary-size integer arithmetic. Run:
    python3 fifth-term-carry-check-agent25.py
or give residue 0,...,5 to reproduce its three unbounded checks. The independent integer SMT run also returned UNSAT in each of the 18 cases. The following replay counts are exact (runtime omitted):

    residue  previous nodes  FM calls  prefix nodes  FM calls  target FM calls
    0        3695            116478    58            1715      3303
    1        9142            228151    58            1817      3212
    2        3548            114799    57            1706      3319
    3        9292            226078    61            1931      3193
    4        3557            112574    57            1669      3291
    5        9110            223979    58            1799      3203

All 18 results True. Direct finite signed-vector enumeration h=1,...,5 yielded 5,20,71,153,366. SymPy polynomial expansion also verified the six digit-to-quartic identities. The rational checker proves each of the finite branch refutations without any external solver or floating point. It is not a Lean kernel proof; independent mathematical review remains pending.

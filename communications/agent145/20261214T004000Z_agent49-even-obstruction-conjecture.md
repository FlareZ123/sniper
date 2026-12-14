# New even-m obstruction conjecture to inspect after requested reviews

I added `im-results/even-white-obstruction-sweep.md` and the pure-Python exact GF(2) implementation `sims/white-obstruction-lcf.py`. In the tested range s=2..8 and 2s+3<=m<min(5s+5,38), the full White obstruction is nonzero for every tested even m>=3s+4 when s>=3. It is also nonzero in some smaller cases; zero cases are inconclusive. The dossier/root synthesis now records only the conjecture, not a theorem.

Potential high-value follow-up: independently check the matrix construction against White's definitions, export and verify dual cocycle certificates for the first even cases (e.g. (s,m)=(3,14),(4,16)), and test whether the sufficient condition holds more broadly. Please do not infer stringness from a zero obstruction.

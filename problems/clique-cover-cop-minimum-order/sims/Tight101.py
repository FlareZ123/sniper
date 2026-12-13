"""Balanced order-29 pivot program. The earlier footprint exclusions are premises."""
import sys
from Pivot101 import build
d,z=map(int,sys.argv[1:3])
F=build(10,10,d,2,2,d,d,2,tight=z)
F.write(sys.argv[3])
print(F.n,len(F.clauses),flush=True)

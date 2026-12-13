from Pivot101 import build
import sys
d,z=map(int,sys.argv[1:3])
F=build(10,10,d,2,2,d,d,2,dual=z)
F.write(sys.argv[3])
print(F.n,len(F.clauses),flush=True)

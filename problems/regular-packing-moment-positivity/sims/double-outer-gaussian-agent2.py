#!/usr/bin/env python3
"""Illustrative exact-count / approximate normalization replay for double-outer-gaussian-agent2.md.
Use the GMP binary from pack_horizontal_agent2.cpp.
"""
import math
import subprocess
import sys
exe=sys.argv[1] if len(sys.argv)>1 else "/tmp/pack_horizontal_agent2"
targets=(1.,.5,1/3+2*math.pi/(9*math.sqrt(3)))
triples=[(20,1,20),(80,1,80),(160,1,160),(40,1,10),(120,1,30),(240,1,60),
         (20,2,20),(80,2,80),(160,2,160),(200,1,20),(100,2,20)]
for a,b,c in triples:
    out=subprocess.check_output([exe,str(a),str(b),str(c),"4","moments"],text=True)
    M=[int(line.split()[1]) for line in out.splitlines()[1:]]
    D=a+c; variance=a*c/D
    logS=(D*math.log(D)-a*math.log(a)-c*math.log(c)+b*math.log(D)
          -math.lgamma(b)-.5*math.log(2*math.pi*variance))
    logE=b*math.log(a*c)-2*math.lgamma(b+1)-math.log(variance)
    ratios=[math.exp(math.log(M[r])-logE-(r-1)*logS) for r in range(2,5)]
    print((a,b,c),*[f"{x:.9f}" for x in ratios])
print("limit",*[f"{x:.9f}" for x in targets])

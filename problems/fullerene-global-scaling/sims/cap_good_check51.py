"""Independent checks of the good-content formulas.
Compare full cap/orientation census where already available and brute force
antiunitary fixed subspace (including CRT with theta) at good prime levels.
"""
from collections import Counter
from itertools import product
from sympy import Matrix
from roots51 import gram
from cap_anti_good51 import real_matrix
from cap_level_good51 import real_rows
from cusp_widths51 import ROOT_COEFFS
from good_endpoint51 import fixed_cap_hist,cap_q_hist,good_graph,G
import json
from math import gcd

def check_logs():
    from cap_polynomial51 import polynomial,value
    from good_endpoint51 import good_graph
    J=json.load(open('cap_polynomial51.json'));load=lambda k:{tuple(tuple(x) for x in d):c for d,c in J[k]}
    R,B=load('regular'),load('burnside')
    nall=ngood=0
    for f in ['widths51.log','widths51_9_10.log']:
        data=json.loads([line[5:] for line in open(f) if line.startswith('JSON ')][0])
        for row in data:
            be=tuple(row['beta']);N=row['norm'];assert value(polynomial(R,be),N)==row['rootfree'];assert value(polynomial(B,be),N)==G*row['cap_orbits'];nall+=1
            if gcd(row['g'],30)!=1:continue
            for n in range(row['period']):
                O,A,U=good_graph(be,n);assert O==row['oriented'][n] and U==row['unoriented'][n] and (A is None or A==row['achiral'][n]);ngood+=1
    print('full census',nall,'cap classes; good-content',ngood,'level residues',flush=True)

def check_fixed():
    import numpy as np
    from roots51 import roots
    rep=(0,229,129,120);A=real_matrix(rep)-Matrix.eye(8);V=Matrix.hstack(*A.nullspace());assert V.shape==(8,4)
    Q=np.array([gram(tuple(int(i==j) for i in range(8))) for j in range(8)],dtype=np.int64)
    rows=np.array(real_rows(tuple(tuple(t for x in r for t in x) for r in ROOT_COEFFS)),dtype=np.int64).reshape(40,2,8)
    T=np.array([[roots[rep[j]][2*i]-roots[rep[j]][2*i+1]-int(i==j) for j in range(4)] for i in range(4)],dtype=np.int64)
    R=np.array([[a-b for a,b in c] for c in ROOT_COEFFS],dtype=np.int64)
    mod3=[]
    for z in product(range(3),repeat=4):
        z=np.array(z,dtype=np.int64)
        if np.any(T@z%3):continue
        mod3.append(sum(1<<j for j,x in enumerate(R@z%3) if x==0))
    for p in (7,11,13,17):
        W=np.array([[int(v.p)*pow(int(v.q),-1,p)%p for v in row] for row in V.tolist()],dtype=np.int64)
        h=[Counter(),Counter()]
        for x in product(range(p),repeat=4):
            z=W@np.array(x,dtype=np.int64)%p
            q=int(z@Q@z//2)%p;zeros=np.all((rows@z)%p==0,axis=1);mask=sum(1<<j for j in range(40) if zeros[j]);h[0][q]+=int(mask==0);h[1][q]+=sum(mask&m==0 for m in mod3)
        for v in (0,1):
            assert all(3240*h[v][a]==G*fixed_cap_hist(p,v)[a] for a in range(p)),(p,v)
        print('direct antiunitary fixed space p=',p,'both theta factors agree',flush=True)
if __name__=='__main__':check_logs();check_fixed()

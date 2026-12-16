import json,sys
from fractions import Fraction
from pathlib import Path
X,Y,N=128000,7168,100000000
D=2*X*Y
GOAL=Fraction(418,1250)
def expand(s):
    p=[]
    for t in s.split(','):
        if ':' in t:
            a,b=map(int,t.split(':')); step=1 if b>=a else -1
            p.extend(range(a,b+step,step))
        else: p.append(int(t))
    assert len(p)>=3 and len(set(p))==len(p) and all(0<=i<69 for i in p)
    return p
def points(k):
    return [(2000*i,3*i*(64-i),0,0) for i in range(65)]+[(k+32000*j,y,Y,j*Y//4) for j,y in [(0,0),(1,Y//4),(3,-Y//4),(4,0)]]
def edges(poly): return zip(poly,poly[1:]+poly[:1])
def check_chains(p,q,poly):
    signs=[]
    for i,j in edges(poly):
        u=p[j][0]-p[i][0]; v=q[j][0]-q[i][0]
        assert u*v>=0
        if u+v: signs.append(u+v>0)
    assert sum(a!=b for a,b in zip(signs,signs[1:]+signs[:1]))<=2
def coeff(p,poly):
    return [sum(p[i][0]*p[j][l]-p[j][0]*p[i][l] for i,j in edges(poly)) for l in (1,2,3)]
def verify(data):
    end=-135808; best=None; num=0
    for a,b,cert in data:
        assert a==end and a<b; end=b
        cert=[(w,expand(s)) for w,s in cert]
        assert all(type(w) is int and w>=0 for w,_ in cert) and sum(w for w,_ in cert)==N
        p,q=points(a),points(b)
        for w,poly in cert: check_chains(p,q,poly)
        for p0 in (p,q):
            c=[sum(w*coeff(p0,poly)[i] for w,poly in cert) for i in range(3)]
            z=Fraction(c[0]-abs(c[1])-abs(c[2]),D*N)
            assert z>=GOAL
            best=z if best is None else min(best,z)
        num+=len(cert)
    assert end==135808
    print(f'PASS {len(data)} intervals, {num} polygons; minimum {best} = {float(best):.12f}; goal {GOAL}')
if __name__=='__main__': verify(json.loads(Path(sys.argv[1]).read_text()))

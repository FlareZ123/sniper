#!/usr/bin/env python3
"""Exact rational certificate for two reflected-row plateau points. Stdlib only.
Run --dump for the literal vertex table; no optimizer or float is used.
"""
import base64, gzip, json, sys
from fractions import Fraction as Q

PAYLOAD = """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"""

def geometry(i,j,k,n):
    a,b,g=Q(i,n),Q(j,n),Q(1,n)
    if k==0: return ((a,b),(a+g,b),(a,b+g))
    return ((a+g,b+g),(a,b+g),(a+g,b))

def projection(pt,m):
    return pt[0] if m==0 else pt[1] if m==1 else sum(pt)

def slice_mass(verts,values,m,x,probe):
    # Fix the crossing edges at an interior probe, then evaluate their affine
    # intersection coordinates and values at the desired one-sided trace.
    hits=[]
    for i,j in [(0,1),(1,2),(2,0)]:
        a,b=projection(verts[i],m),projection(verts[j],m)
        if min(a,b)<probe<max(a,b):
            v=(x-a)/(b-a)
            coordinate=1 if m==0 else 0
            hits.append(((1-v)*verts[i][coordinate]+v*verts[j][coordinate],
                         (1-v)*values[i]+v*values[j]))
    if not hits: return Q(0)
    assert len(hits)==2
    (p,y),(q,z)=hits
    return abs(p-q)*(y+z)/2

def verify(cert):
    R=Q(cert['R']); n=cert['n']; den=cert['den']; T=R-1
    h=(2*R**3-12*R**2+9*R-1)/(6*R-3)
    W=2*R-1+h; D=R/2+1+(2*h-1)/(4*R)
    assert R>Q(11,2) and h>=1 and R-D>1
    assert 2*R**3-12*R**2+(9-6*h)*R+3*h-1==0
    assert D*R**2/2-R**3/6==R*W/2+(1-3*h)/24
    assert (T*n).denominator==(R*n).denominator==1
    N,M=int(T*n),int(R*n)
    keys={(i,j,k) for i in range(N) for j in range(N) for k in (0,1)
          if i+j+k+1<=M}
    data={}
    for i,j,k,*vs in cert['rows']:
        key=(i,j,k)
        assert key in keys and key not in data and len(vs)==3
        data[key]=tuple(Q(v,den) for v in vs)
    zero=(Q(0),)*3
    checked=0; cells=[]
    for i,j,k in sorted(keys):
        vs=data.get((i,j,k),zero); ws=data.get((j,i,k),zero)
        for v,w in zip(vs,(ws[0],ws[2],ws[1])):
            assert v>=0 and v+w<=1
            checked+=2
        cells.append((geometry(i,j,k,n),vs))
    eq=0
    for l in range(M):
        probe=Q(2*l+1,2*n)
        for s in (Q(0),Q(1,2),Q(1)):
            x=(l+s)/n
            H,K,G=[sum(slice_mass(vs,fs,m,x,probe) for vs,fs in cells)
                   for m in range(3)]
            kh=h+1-2*x if probe<Q(1,2) else 2*(1-x) if probe<1 else Q(0)
            if probe<T:
                assert H==1,(R,l,s,'H',H)
                target=D-x-kh; eq+=1
            else:
                assert H==0
                target=D-T-1+(x-T)/2
            assert H+K-G==target,(R,l,s,'L',H+K-G,target)
            eq+=1
    q,d=1/W,D/W; a=(1+q)/(2-d); ell=(2-d)/4
    print(f'PASS R={R}, h={h}, cells={len(cells)}, {eq} exact marginal equalities, '
          f'{checked} vertex inequalities, q={q}, d={d}, a={a}, ell={ell}')
    return a,ell

if __name__=='__main__':
    certificates=json.loads(gzip.decompress(base64.b64decode(PAYLOAD)))
    if '--dump' in sys.argv:
        print(json.dumps(certificates,indent=2));sys.exit()
    assert [verify(c) for c in certificates]==[(Q(10776,16727),Q(16727,39936)),
                                               (Q(404825,636918),Q(318459,754450))]

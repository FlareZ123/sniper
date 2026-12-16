# Exact rational certificate of strict generic near-equiarea reciprocal diagrams.
# The analytic stability/open-closed lemma upgrades these to exact real equal area.
from fractions import Fraction as F
from itertools import combinations
from math import lcm
H=[(F(1),F(0)),(F(0),F(1)),(F(-1),F(1)),(F(-1),F(0)),(F(0),F(-1)),(F(1),F(-1))]
DIRECTIONS={(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)}
NORMALS={(1,0),(0,1),(1,1),(-1,0),(0,-1),(-1,-1)}
DEN=10**10
# Sites and weights g, cells maximize p dot z - g.
DATA=[
(10,[(0,0),(0,1),(0,2),(0,3),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3)],
 [2699855989,-1380088891,-993546006,3830897224,-2232623626,-4097332203,-372624960,2973189888,-769231253,341503839],4),
(11,[(0,0),(0,1),(0,2),(0,3),(1,0),(1,1),(1,2),(1,3),(2,1),(2,2),(2,3)],
 [1394218898,-1636511436,-657706629,4521406590,2307227307,-3321823397,-4059202399,178607953,1645253637,-1037859856,666389330],3),
(14,[(0,0),(0,1),(0,2),(0,3),(0,4),(1,0),(1,1),(1,2),(1,3),(1,4),(2,1),(2,2),(2,3),(2,4)],
 [2578932557,-1602758685,-2275798470,146326024,6145914897,3773663249,-2621215297,-5064991831,-3794881601,1502507194,2714879639,-1297215078,-1673627712,1468265114],2)]

def dot(s,z):return s[0]*z[0]+s[1]*z[1]
def det(p,q):return p[0]*q[1]-p[1]*q[0]
def sub(p,q):return p[0]-q[0],p[1]-q[1]
def clip(P,a,b,c):
    if not P:return []
    Q=[];p=P[-1];pv=a*p[0]+b*p[1]-c
    for q in P:
        qv=a*q[0]+b*q[1]-c
        if (pv<=0)!=(qv<=0):
            t=pv/(pv-qv);Q.append((p[0]+t*(q[0]-p[0]),p[1]+t*(q[1]-p[1])))
        if qv<=0:Q.append(q)
        p=q;pv=qv
    # Remove repeated points and collinear intermediate vertices.
    U=[]
    for q in Q:
        if not U or q!=U[-1]:U.append(q)
    if len(U)>1 and U[0]==U[-1]:U.pop()
    while len(U)>=3:
        bad=next((i for i in range(len(U)) if det(sub(U[i],U[i-1]),sub(U[(i+1)%len(U)],U[i]))==0),None)
        if bad is None:break
        U.pop(bad)
    return U

def area(P):return sum(det(p,q) for p,q in zip(P,P[1:]+P[:1]))
def cell(S,g,i):
    P=H[:]
    for j in range(len(S)):
        if j==i:continue
        a,b=sub(S[j],S[i]);P=clip(P,a,b,g[j]-g[i])
    return P

def certify(r,S,weights,Qexpected):
    g=[F(x,DEN) for x in weights];P=[cell(S,g,i) for i in range(r)]
    K=[area(p) for p in P];A=min(K);B=max(K);D=B-A
    assert A>0 and sum(K)==6
    signatures=[];all_lengths=[];verts={};low=0
    for i,poly in enumerate(P):
        assert 4<=len(poly)<=6
        low+=len(poly)==4
        lens=[]
        for p,q in zip(poly,poly[1:]+poly[:1]):
            d=sub(q,p);l=max(abs(d[0]),abs(d[1]));assert l>0
            assert (d[0]/l,d[1]/l) in DIRECTIONS
            lens.append(l);all_lengths.append(l)
            # Entire shared edges arise from primitive neighboring sites;
            # all other positive edges are parent boundary sides.
            shared=[j for j in range(r) if j!=i and dot(sub(S[j],S[i]),p)==g[j]-g[i] and dot(sub(S[j],S[i]),q)==g[j]-g[i]]
            if shared:assert len(shared)==1 and sub(S[shared[0]],S[i]) in NORMALS
            else:assert any(dot(v,p)==dot(v,q)==1 for v in NORMALS)
        signatures.append(tuple(sorted(lens)))
        for k,z in enumerate(poly):
            assert all(dot(v,z)<=1 for v in NORMALS)
            vals=[dot(s,z)-h for s,h in zip(S,g)];M=max(vals)
            active=[j for j,v in enumerate(vals) if v==M]
            assert i in active
            boundary=sum(dot(v,z)==1 for v in NORMALS)
            assert len(active)+boundary==3
            # Positive turns in axial coordinates. In addition the active
            # normal differences are primitive, giving 120/60 sectors.
            assert det(sub(z,poly[k-1]),sub(poly[(k+1)%len(poly)],z))>0
            verts[z]=(len(active),boundary)
    assert low==Qexpected
    # Exact common edge check: every internal edge matches a full side.
    E={}
    for i,poly in enumerate(P):
        for p,q in zip(poly,poly[1:]+poly[:1]):E.setdefault(tuple(sorted([p,q])),[]).append(i)
    for (p,q),I in E.items():
        if any(dot(v,p)==dot(v,q)==1 for v in NORMALS):assert len(I)==1
        else:assert len(I)==2
    gap=min(max(abs(a-b) for a,b in zip(u,v)) for u,v in combinations(signatures,2) if len(u)==len(v))
    ell=min(all_lengths)
    # Proven conservative shape stability norm <= L=6*r*D/A for H(1).
    # Any side changes <=2L, any signature-pair difference <=4L.
    L=6*r*D/A
    assert ell>2*L and gap>4*L
    assert D<F(1,10**8)
    # Also exact lower margins for a readable output, not floating evidence.
    assert ell>F(1,1000) and gap>F(1,1000)
    assert 4*L<F(1,10000)
    scale=lcm(*(c.denominator for p in P for z in p for c in z))
    print('CERTIFIED',r,'Q',low,'vertices',len(verts),'edges',len(E),'scale',scale)
    print('A',A,'D',D,'min_side',ell,'signature_gap',gap,'fourL',4*L)
    print('side_counts',[len(p) for p in P])
    print('approx summaries',float(D),float(ell),float(gap),float(4*L))
    return P

if __name__=='__main__':
    for d in DATA:certify(*d)

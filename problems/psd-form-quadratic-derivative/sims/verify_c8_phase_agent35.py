"""Exact rational phase-invariant C8 sextic positive-moment polytope.
No solver, float or external package; weights reconstructed from literal supports.
"""
from verify_nonseparating_regular_agent35 import census, norm
from verify_q8_cube_agent35 import invariants, add, scale, mul, ev, delta
from itertools import combinations
from fractions import Fraction as F

SIG=(-1,1,1,1)
ORDER=(0,2,1,3)
ROWS=[((-1,0,0,0,0),0),((0,-1,0,0,0),0),((0,2,0,0,0),1),
      ((2,-2,0,0,0),1),((0,0,0,-1,0),0),((0,0,-1,1,0),0),
      ((-1,0,1,0,0),0),((-3,0,2,2,0),0),((0,-1,0,0,1),0),
      ((0,-1,0,0,-1),0),((0,0,4,4,-6),3),((0,0,4,-4,6),3)]

# Rows: A B C D E : supports (digit d represents coordinate d-2).
SUPPORTS='''
0 0 0 0 0 : 22232214 22231422 22231022 22302211 22302210 22223003 22232200 22232204 22223400 22223000
1/2 0 0 0 0 : 23100201 23031420 22402121 22401212 22312100 22311204 23001303 23041101 23041314 31000101 24041014 24010001 23000013 23040013 23001104 23041300 23041104
1/2 0 3/8 3/8 0 : 22232214 22342121 22342113 22301121 22301312 22241301 23022003 23140311 22230022 22401221 22401220 22341200 23041412 24101000 22401204 23041304 23000011
1/2 0 1/2 0 0 : 22302111 22301213 22342113 22301121 22401221 22402121 22402112 22312100 22310421 22311200 23001311 23041412 23002101 30031304 24101000 23040411 23040413
1/2 0 1/2 1/4 0 : 22232214 22341211 22241021 22241402 23012002 22401221 22310021 23001012 23030021 22401303 30030013 24041403 24010001 24030403 23000411 23041304 23000011
3/5 1/10 3/5 0 -1/10 : 22302121 22341321 22301312 22231200 22230021 23041113 23110011 22232004 22341200 23030412 23041314 24101000 24141404 24001410 24011004 23041300 23041104
3/5 1/10 3/5 0 1/10 : 22302111 22341211 22240320 22402112 22230421 23001113 23001311 22232000 22341200 23001012 23130100 30031304 24101000 24000310 24030403 23000013 23000011
3/4 1/4 3/4 0 0 : 23010302 22401212 22402112 22312104 23041311 22230410 22230014 22230414 23001110 23041314 30031304 30130414 24041014 24010001 24030403 23041300 23041104
3/4 1/4 3/4 3/8 1/4 : 22341211 22231410 24131410 22232100 22230421 22311204 23002021 23001012 23001110 23041314 24130003 24141404 24010001 24030001 24030414 23000013 23041104
3/4 1/2 3/4 0 0 : 23020210 22312104 22231000 22230014 22230414 22310401 22311004 23041314 31000101 30031304 30110104 24030410 24010001 24031004 24030403 23000013 23041104
3/4 1/2 3/4 3/8 1/4 : 22310421 22312104 22230410 22230100 22231400 22230403 22310401 23001110 23041314 23130100 24110014 30031304 30130001 24100003 24040314 24010001 23001300
1 1/2 0 0 -1/2 : 23020210 23022003 23111014 23142010 23100201 23102014 23041311 22301204 23001303 23041101 23010001 23030010 23030403 24010300 23000411 23000013 23001104
1 1/2 0 0 1/2 : 23022001 23131410 23140203 23142010 23102014 22402121 22312100 23001113 23001110 23041314 23110304 23010414 23010001 24030001 22401204 23000013 23040013
1 1/2 3/4 0 0 : 22242001 23022001 23010302 22230410 22231004 22230010 22310401 23001110 23041314 23030010 30000113 30130014 30110100 30110104 30041114 23040411 23041104
1 1/2 3/4 3/4 1/2 : 22341421 22230314 23020214 23031114 23030214 23020103 24011303 22341200 23010021 23041314 23110304 23131404 23140420 23010414 23030403 24140003 23040304
'''

def solve(A,b):
    n=len(A[0]);M=[[F(x) for x in row]+[F(y)] for row,y in zip(A,b)]
    for i in range(n):
        k=next((k for k in range(i,len(M)) if M[k][i]),None)
        if k is None:return None
        M[i],M[k]=M[k],M[i];q=M[i][i];M[i]=[x/q for x in M[i]]
        for k in range(len(M)):
            if k!=i and M[k][i]:
                q=M[k][i];M[k]=[x-q*y for x,y in zip(M[k],M[i])]
    if any(row[-1] for row in M[n:]):return None
    x=tuple(row[-1] for row in M[:n]);assert all(sum(a*t for a,t in zip(row,x))==y for row,y in zip(A,b));return x

def vertices():
    V=set()
    for inds in combinations(range(len(ROWS)),5):
        A,b=zip(*(ROWS[i] for i in inds));v=solve(A,b)
        if v is not None and all(sum(a*t for a,t in zip(row,v))<=y for row,y in ROWS):V.add(v)
    return V

def profiles():
    r=[{(2*i,2*i):1,(2*i+1,2*i+1):1} for i in ORDER]
    u=[{(2*i,2*i):1,(2*i+1,2*i+1):-1} for i in ORDER]
    v=[{(2*i,2*i+1):2*SIG[i]} for i in ORDER]
    S=add(*(mul(a,a) for a in r));A=add(*(mul(r[i],r[(i+1)%4]) for i in range(4)));B=add(mul(r[0],r[2]),mul(r[1],r[3]))
    edges=[(1,0,1),(2,1,1),(3,2,1),(0,3,-1)]
    C=add(*(scale(add(mul(u[i],u[j]),mul(v[i],v[j])),s) for i,j,s in edges))
    D=add(*(scale(add(mul(u[i],v[j]),scale(mul(v[i],u[j]),-1)),s) for i,j,s in edges))
    E=add(*(scale(mul(u[i],v[j]),s) for i,j,s in [(2,0,1),(3,1,1),(0,2,-1),(1,3,-1)]))
    h0=add(*(mul(a,a) for a in u),*(scale(mul(a,a),-1) for a in v));h1=add(*(scale(mul(a,b),2) for a,b in zip(u,v)))
    h2=add(*(scale(add(mul(u[i],u[j]),scale(mul(v[i],v[j]),-1)),s) for i,j,s in edges))
    h3=add(*(scale(add(mul(u[i],v[j]),mul(v[i],u[j])),s) for i,j,s in edges))
    return S,A,B,C,D,E,h0,h1,h2,h3

def rot(x):return [t for i in range(4) for t in (x[2*i]-SIG[i]*x[2*i+1],x[2*i+1]+SIG[i]*x[2*i])]
def atom(p,x):return 8*ev(p,x)+ev(p,rot(x))

def check():
    cases=census();G,H=cases[30][-2:];G0,H0=cases[29][-2:];assert G==G0 and H0<=H and len(H)==64
    for mask in range(16):assert norm(0,sum(3<<(2*i) for i in range(4) if mask>>i&1)) in H
    p=[0]*8;s=0
    for i,j in enumerate(ORDER):
        k=ORDER[(i+1)%4]
        if i<3:
            p[2*j],p[2*j+1]=2*k,2*k+1
            if SIG[j]*SIG[k]<0:s|=1<<(2*k+1)
        else:
            p[2*j],p[2*j+1]=2*k+1,2*k
            if SIG[k]<0:s|=1<<(2*k+1)
            if SIG[j]>0:s|=1<<(2*k)
    assert norm(G.index(tuple(p)),s) in H
    B4=invariants(G,H,4);B6=invariants(G,H,6);assert len(B4)==10 and len(B6)==37
    S,A,B,C,D,E,h0,h1,h2,h3=profiles()
    expected=[add(scale(S,F(3,4)),scale(h0,F(1,4))),scale(h1,F(-1,4)),scale(add(S,scale(h0,-1)),F(1,8)),B,scale(E,F(-1,2)),add(scale(A,F(1,2)),scale(C,F(1,4)),scale(h2,F(1,4))),add(scale(D,F(-1,4)),scale(h3,F(1,4))),add(scale(A,F(1,2)),scale(C,F(-1,4)),scale(h2,F(-1,4))),add(scale(D,F(-1,4)),scale(h3,F(-1,4))),add(scale(C,F(-1,8)),scale(h2,F(1,8)))];assert B4==expected
    T=[]
    for P in B6:
        Q=delta(P);cs=[Q.get(min(B),0)*B[min(B)] for B in B4]
        assert Q==add(*(scale(B,c) for B,c in zip(B4,cs)));T.append(cs)
    V=vertices();assert len(V)==17
    special={(F(0),F(1,2),F(0),F(0),F(e,2)) for e in (-1,1)}
    seen=set();count=0
    for line in SUPPORTS.strip().splitlines():
        s,x=line.split(':');q=tuple(map(F,s.split()));assert q in V-special and q not in seen;seen.add(q)
        a,b,c,d,e=q;v=[F(3,4),F(0),F(1,8),b,-e/2,a/2+c/4,-d/4,a/2-c/4,-d/4,-c/8]
        seeds=[tuple(int(i)-2 for i in y) for y in x.split()];assert all(len(x)==8 for x in seeds)
        lhs=[sum(u*w for u,w in zip(row,v)) for row in T];rhs=[[atom(P,x) for x in seeds] for P in B6];w=solve(rhs,lhs);assert w is not None and all(t>0 for t in w);count+=len(w)
    assert seen==V-special and count==248
    print('PASS: C8 group normal form, 10 quartic profiles, all 17 exact vertices, 555 exact positive lift identities (248 seeds), 2 analytic pair vertices')
if __name__=='__main__':check()

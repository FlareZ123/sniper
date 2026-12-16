from fractions import Fraction as F
from collections import defaultdict
from itertools import product, combinations


def canon(w):
    return min(v[i:]+v[:i] for v in (w,w[::-1]) for i in range(len(w)))


def multiply(*ps):
    ans={'':1}
    for p in ps:
        out=defaultdict(F)
        for a,b in ans.items():
            for c,d in p.items():
                out[a+c]+=b*d
        ans=out
    return ans


def add(out,p,c=1):
    for w,v in p.items():
        out[canon(w)]+=c*v


S=[{'BB':2,'AB':-1,'BA':-1},
   {'AA':2,'BC':1,'CB':1,'AB':-1,'BA':-1,'AC':-1,'CA':-1},
   {'CC':2,'AC':-1,'CA':-1}]
K=[{'AB':1,'BA':-1},{'AC':1,'CA':-1},{'BC':1,'CB':-1}]
D=[{'B':1,'A':-1},{'C':1,'A':-1}]


def gram(out,V,M,X='',Y=''):
    for i,vi in enumerate(V):
        for j,vj in enumerate(V):
            adj={w[::-1]:c for w,c in vi.items()}
            add(out,multiply({X:1},adj,{Y:1},vj),M[i][j])


def matrices(t,n,m,o):
    p=F(1,2)-o/4; q=n/8-F(1,4); r=-(m+1)/4
    s=F(1,2); u=(n+o)/4+F(1,2); v=(m-n)/4-t+F(1,4)
    w=n/8+F(1,4); z=F(1,2); l=1-n
    return [[p,q,r],[q,s,q],[r,q,p]],[[u,v,w],[v,u,-w],[w,-w,z]],[[l,m],[m,l]]


def check(t,n,m,o):
    t,n,m,o=map(F,(t,n,m,o))
    ms,mk,mw=matrices(t,n,m,o)
    rhs=defaultdict(F)
    gram(rhs,S,ms); gram(rhs,K,mk); gram(rhs,D,mw,'B','C')
    for i,X in enumerate('BC'):
        gram(rhs,[D[i]],[[n]],'A',X)
        gram(rhs,[D[i]],[[o]],X,X)
    lhs=defaultdict(F); L='ABAC'
    for i,a in enumerate(L):
        add(lhs,{a*4:2})
        for j,b in enumerate(L):
            if i!=j: add(lhs,{a*3+b:-1})
    add(lhs,{'ABAC':4*t,'AABC':4*(1-t)})
    classes={canon(''.join(w)) for w in product('ABC',repeat=4)}
    assert len(classes)==21
    assert all(lhs[w]==rhs[w] for w in classes)
    return ms,mk,mw


def det(M):
    if not M: return F(1)
    return sum((-1)**i * v * det([row[:i]+row[i+1:] for row in M[1:]]) for i,v in enumerate(M[0]))


# Affine coefficient identity in four parameters: five points suffice.
for point in [(0,0,0,0)]+[tuple(int(i==j) for i in range(4)) for j in range(4)]:
    check(*point)
ms,mk,mw=check(F(15,16),1,0,F(3,4))
for M in [ms,mk,mw]:
    for k in range(1,len(M)+1):
        for I in combinations(range(len(M)),k):
            assert det([[M[i][j] for j in I] for i in I])>=0
assert ms==[[F(5,16),-F(1,8),-F(1,4)],[-F(1,8),F(1,2),-F(1,8)],[-F(1,4),-F(1,8),F(5,16)]]
assert mk==[[F(15,16),-F(15,16),F(3,8)],[-F(15,16),F(15,16),-F(3,8)],[F(3,8),-F(3,8),F(1,2)]]
assert mw==[[0,0],[0,0]]
print('PASS: 21 trace-word classes, affine identity at five basis points, endpoint certificate and 17 principal minors')

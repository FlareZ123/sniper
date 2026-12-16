from itertools import product
from math import gcd
V=[v for v in product((-1,0,1),repeat=3) if any(v) and next(x for x in v if x)==1]
a=(1,2,4);v0=(1,1,1)
G=[v for v in V if v!=v0]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
B=[(0,30*u,60*w) for u,w in [(0,0),(-1,-1),(1,0),(0,-1),(0,1),(-1,0),(1,1)]]
assert [sum(b)%7 for b in B]==list(range(7))
assert all(dot(v,b)%dot(v,a)==0 for b in B for v in G)
Q=[[dot(v,b)//dot(v,a) for v in G] for b in B]
W=[max(x-y for x,y in zip(Q[k-1],Q[k])) for k in range(7)]
assert W==[30,30,0,30,0,30,0] and sum(W)==120
small={
23:[20,23,24,25,27,29,31,33,37,39,42,44,45,46,47,48,49,51,53,54,55,60,62,64,65,66,68,87,89,91,93,97,99,105,107,109,112,114,116,118,131,133,136,141,153,157,159],
29:[3,13,15,29,34,37,38,39,40,41,42,48,49,51,53,54,55,57,58,59,60,61,62,63,65,67,69,71,73,75,77,94,96,98,100,102,104,106,108,109,110,111,112,113,114,115,116,117,118,119,120,121,122,123,124,125,126,127,128,131,133,135,136,138,159,160,162,164,167,169,170,171,173,174,175,178,179,187,189,190,193,195,199]}
def point(k,t,m):return tuple((a[i]*(k*m+t)+B[k][i])%(7*m) for i in range(3))
def placement(m):
    if m in small:return [point(t//m,t%m,m) for t in small[m]]
    if m<=30:return [tuple(x*t%(7*m) for x in a) for t in range(m)] if m==19 else []
    return [point(k,t,m) for k in range(7) for t in range(m-W[(k+1)%7])]
for i,j in product(range(7),repeat=2):
    z=(i,j,(-i-j)%7)
    assert len({dot(v,z)*pow(dot(v,a),-1,7)%7 for v in [(0,0,1),(1,1,0),(1,1,-1)]})==1
tests=0;total=0
for m in range(1,301):
    if gcd(m,30)!=1:continue
    S=placement(m);n=7*m
    assert len(S)>=n-120 and all(len({dot(v,x)%n for x in S})==len(S) for v in V),(m,len(S))
    tests+=1;total+=len(S)
print('checked',tests,'moduli, total',total,'queens; widths',W)

"""Exact inner interpolation after a failed genuine-leaf test.
The two-dimensional relation is in Z/8 x Z/8. Unbounded bundle words
are closed under Minkowski addition; group counts cap at 3 with offsets
modulo 8. The only failed two-target profile is the three-pin pocket.
"""
from collections import deque

def mask(pts):
    return sum(1 << (8*a+b) for a,b in set((a%8,b%8) for a,b in pts))
def points(m):
    while m:
        x=(m&-m).bit_length()-1
        m &= m-1
        yield divmod(x,8)
def add(m,n):
    return mask((x+u,y+v) for x,y in points(m) for u,v in points(n))
def includes(m,x,y):
    return bool(m>>(8*(x%8)+y%8)&1)
P=mask([(1,1),(-1,-1)])
N=mask([(1,-1),(-1,1)])
D={(1,0)};q=deque(D)
while q:
    st,n=q.popleft()
    for g in (P,N):
        nxt=(add(st,g),min(3,n+1))
        if nxt not in D:
            D.add(nxt);q.append(nxt)
# a incidences at v and b at w, b>=1, a+b odd >=3. Counts >=3
# have full mod-4 support for either parity. Their residue mod 8 and
# capped size have representatives in 3..10; 0..11 suffice.
G=set()
for a in range(12):
    for b in range(1,12):
        if a+b<3 or (a+b)%2==0:
            continue
        for k in range(2):
            g=mask((2*i-a,2*j-b) for i in range(a+1)
                   for j in range(b+1) if (i+j)%2==k)
            G.add((g,min(3,a),min(3,b)))
loops=[mask([(0,0)]),mask([(0,2),(0,6)]),mask([(0,0),(0,4)])]
eligible=0;bad=0
for g,a,b in G:
    for d,k in D:
        if a+k<3 or b+k<2:
            continue
        for l,lp in enumerate(loops):
            R=add(add(g,d),lp)
            x,y=next(points(R))
            if x%2!=1 or y%2!=0 or (x+y)%4!=1:
                continue
            eligible+=1
            for diff in (0,4):
                for w in (1,5):
                    if includes(R,1+diff,w-1) or includes(R,-1+diff,w+1):
                        continue
                    bad+=1
                    assert (a,b,k,d,l,diff,w)==(2,1,1,P,0,4,5)
                    assert g==mask((2*i-2,2*j-1) for i in range(3)
                                   for j in range(2) if (i+j)%2==1)
print('direct closure',len(D),'group profiles',len(G),
      'eligible',eligible,'localized failures',bad)
assert bad==1

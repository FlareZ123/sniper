#!/usr/bin/env python3
"""Exact labelled certificates for small-order skew/PSD propagation discrepancy.
No external dependencies. Graph6 strings specify vertices in their original order.
"""
from itertools import combinations
from math import isqrt

RECORDS = [
(7, 1, 2, 5, 2, 4, 'Fgogg'),
(8, 2, 2, 6, 48, 3, 'G@|Asg'),
(9, 3, 1, 6, 28, 97, 'HaOH`gy'),
(10, 2, 2, 8, 272, 3, 'I@{Ash?@G'),
(11, 1, 3, 9, 32, 64, 'JIEGGA`oc?_'),
(12, 2, 2, 9, 68, 257, 'KQKcPwIc?C?B'),
(13, 3, 2, 10, 4108, 97, 'La?H`gyO??`??B'),
(14, 2, 3, 12, 1040, 513, 'M@{?sh??i??@@??@_'),
(15, 3, 2, 11, 4108, 97, 'N_?H`gyO??`??BO?A?G'),
(16, 2, 3, 13, 1040, 513, 'O@{?sH??i??_?A?@a??A@'),
(17, 3, 3, 14, 32780, 97, 'Pa?H`gyO??_??AA???g?G??c'),
(18, 2, 3, 15, 528, 136, 'Q?G@?G?CUP_PDB@Dh?ALS?C??CG'),
(19, 3, 3, 16, 9280, 20482, 'RKKQKEAAQRAY?c?G`A?????S?O???g'),
(20, 2, 3, 16, 528, 136, 'S?G@?G?CUP_PDB@@h?ALS?C??@G?_??GC'),
(21, 3, 3, 18, 9280, 20482, 'TGKQKEAAQRAY?c?G`A?????S?O???k???O?@'),
(22, 2, 4, 19, 528, 136, 'U?G@?G?CUO_PDB@Dh?ALS????CG@???OC?O???AG'),
(23, 3, 3, 19, 9280, 20482, 'VGKQKEAAQRAI?c?G`AC??C?C?O???G?A???B?_???G?_'),
(24, 2, 4, 21, 528, 136, 'W??@?G?CUP_PDB@Dh??LS?C???I?????c_??A??G?G????`'),
(25, 3, 4, 22, 9280, 20482, 'XGKQKEAAQRAY?c?G`A?????C?@???[???O?????O??@_A????C@'),
(26, 2, 4, 22, 16777728, 136, 'Y??@?G?CUP_@CB@Dh?ALS?C??C?G???CC??G??@GC????_@G???A???_'),
(27, 3, 4, 23, 9280, 20482, 'ZGKQGEAAQRAY?c?G`A?????S?????g?_???D_??????a??????B_????G??G'),
(28, 2, 5, 25, 528, 136, '[?G??G?CUP_@DB@Dg?ALS?C??C???O??KG?????G?@????B?_???@??c????C??@'),
(29, 3, 4, 25, 33562688, 20482, '\\GKQGEAAQQAY?c?G`AC????C?O????_????H??@???C_?G????`?G???@??K?????O??C'),
(30, 2, 5, 27, 528, 136, ']?G??G?CUP_PDB@Dg?ALS?C??C??????KG?????G?@????BG???????_?@????C@?_??????@G'),
(31, 3, 4, 26, 536879168, 268455936, '^GKOGEAAQQAY?c?G`AC????C????AG?_???CC?????O_??G???H_????G??I?????_??C?_????O??G'),
(32, 2, 5, 28, 134218240, 136, '_?G@?G?CUP_@DB@@g?ALS?C??C???O??G??????G?@????B?_???@??`??????@@???_???@?G?_????A??C'),
(33, 3, 4, 27, 33562688, 4294987776, '`GKOKEAAQOAI?c?G`AC????C?O????_????H??@???C_?G????`?G???@??GA????A??CA?????G??I?????A???@'),
(34, 2, 5, 29, 528, 136, 'a?G@?G?CUP_@CB@Dh??LS????CG?????c?O????G??O???BO??????__?????G?@?_???????gG?????C???????A?????W'),
(35, 3, 6, 31, 14, 34944, 'b~~{C@??W?g?G??@_?X??C????W??G??O??@???G???_??@???@????_???G???@????C????G????G????C??A?@?G?????O???_'),
]

def graph(n, edges):
    a = [0]*n
    for i,j in edges:
        a[i] |= 1<<j
        a[j] |= 1<<i
    return a

def decode(g):
    n = ord(g[0])-63
    bits = [(ord(c)-63)>>b&1 for c in g[1:] for b in range(5,-1,-1)]
    pairs = [(i,j) for j in range(1,n) for i in range(j)]
    assert len(bits) >= len(pairs) and not any(bits[len(pairs):])
    return graph(n, [e for b,e in zip(bits,pairs) if b])

def mask(xs):
    return sum(1<<x for x in xs)

def components(a, w):
    while w:
        c = f = w&-w
        while f:
            x=f&-f; f^=x
            z=a[x.bit_length()-1]&w&~c
            c|=z; f|=z
        yield c
        w^=c

def time(a,s,psd=False):
    w=((1<<len(a))-1)^s; t=0
    while w:
        h=0
        if psd:
            for c in components(a,w):
                for i,row in enumerate(a):
                    if w>>i&1: continue
                    x=row&c
                    if x and not x&(x-1): h|=x
        else:
            for row in a:
                x=row&w
                if x and not x&(x-1): h|=x
        if not h: return None
        w^=h; t+=1
    return t

def min_times(a,psd=False):
    for k in range(len(a)+1):
        ts=[t for c in combinations(range(len(a)),k)
            if (t:=time(a,mask(c),psd)) is not None]
        if ts:return k,min(ts),max(ts)
    raise AssertionError('all vertices are a successful seed')

def violates(n,t,L):
    # L-t > floor(n-2 sqrt(n)+1), exactly, without floating point.
    return (n-L+t+1)**2 < 4*n

def starter(rs):
    m=len(rs); q=m+3; e=list(combinations(range(q),2)); e.append((0,q))
    n=q+1; slow=[]
    for i,r in enumerate(rs):
        a,b,c,d=range(n,n+4); p=[b]+list(range(n+4,n+4+2*r))+[d]
        n+=4+2*r; e += [(a,c),(b,c),(c,d),(i,a),(i+1,b)]+list(zip(p,p[1:])); slow.append(a)
    return graph(n,e),mask(slow),mask(range(1,m+1))

def balance(n,m):
    s=(n-5*m-4)//2; assert s>=0 and n==5*m+4+2*s
    t=max(5,3+(s+2+m-1)//m); r=[]
    for i in range(m):
        z=min(s,t-5 if i==0 else t-3);r.append(z);s-=z
    assert s==0
    return r,t

def cycle_path(n):
    # triangle a,b,c; leaf h; path on n-4 vertices from a to b
    a,b,c,h=range(4); p=list(range(4,n)); e=[(a,b),(b,c),(c,a),(a,h),(a,p[0]),(b,p[-1])]+list(zip(p,p[1:]))
    return graph(n,e),mask([a,b]),mask([h,p[0]])

def staircase(n,k):
    # Agent5 construction, use zero-indexed clique vertices.
    lengths=[2]*(k-1); remain=n-(3*k-1)
    for i in range(k-1):
        d=min(i,remain);lengths[i]+=d;remain-=d
    assert remain==0
    e=list(combinations(range(k+1),2)); v=k+1; slow=[0]
    for i,l in enumerate(lengths):
        p=list(range(v,v+l));v+=l;slow.append(p[0]);e+=list(zip(p,p[1:]));e+=list(zip(p,[i]+list(range(l-2))+[i+1]))
    return graph(n,e),mask(range(k)),mask(slow)

def main():
    # Exhaustive labelled lower exclusion; no graph-isomorphism library.
    skew_max=[]; psd_max=[]; total=0
    for n in range(1,7):
        pairs=list(combinations(range(n),2)); mx=[0,0]
        for bits in range(1<<len(pairs)):
            a=graph(n,[e for j,e in enumerate(pairs) if bits>>j&1]);total+=1
            for i,rule in enumerate([False,True]):
                _,t,L=min_times(a,rule);mx[i]=max(mx[i],L-t)
                if not rule or n in (1,2,4): assert not violates(n,t,L)
        skew_max.append(mx[0]);psd_max.append(mx[1])
    print('labelled graphs',total,'skew maxima',skew_max,'PSD maxima',psd_max)
    assert [r[0] for r in RECORDS]==list(range(7,36))
    for n,k,t,L,S,T,g in RECORDS:
        a=decode(g);assert len(a)==n and len(list(components(a,(1<<n)-1)))==1
        assert S.bit_count()==T.bit_count()==k
        assert time(a,S)==t and time(a,T)==L
        assert all(time(a,mask(c)) is None for j in range(k) for c in combinations(range(n),j))
        assert violates(n,t,L)
    print('29 exact connected skew witness certificates (orders 7--35) PASS')
    ms=[4,3,4,3,4,5,4,5,4,5,4,5,4,5]
    for n,m in enumerate(ms,36):
        r,t=balance(n,m);assert (m+t+2)**2<4*n
        a,T,S=starter(r);assert time(a,T)==n-m-1 and time(a,S)<=t
    for n in range(50,201):
        # Near-parity integer to sqrt(n/2); this diagnostic only is finite.
        a=isqrt(n//2);m=min((j for j in range(max(1,a-2),a+3) if j%2==n%2),key=lambda j:abs(j-(n/2)**0.5))
        r,t=balance(n,m);assert (m+t+2)**2<4*n
        a,T,S=starter(r);assert time(a,T)==n-m-1 and time(a,S)<=t
    print('165 starter order checks PASS')
    for n in (3,5,7):
        a=graph(n,[(i,i+1) for i in range(n-1)]);assert violates(n,time(a,1<<(n//2),True),time(a,1,True))
    for n in (6,8,10):
        a,S,T=cycle_path(n);assert min_times(a,True)[0]==2
        assert time(a,T,True)==n-2 and time(a,S,True)==(n-4)//2 and violates(n,time(a,S,True),time(a,T,True))
    for n in [9]+list(range(11,101)):
        k=next(k for k in range(2,n) if n<=k*(k+3)//2)
        a,S,T=staircase(n,k);assert time(a,S,True)==1 and time(a,T,True)==n-k and violates(n,1,n-k)
    print('97 PSD constructive schedules PASS')

if __name__=='__main__':main()

"""Exact order-nine signed-palette transfer; independent subset checker."""
from itertools import product
from functools import reduce
from collections import Counter
H=9; Z=[(1,0),(0,1),(-1,-1)]; ZERO=(0,0); ONE=(1,0)
def add(a,b):return (a[0]+b[0],a[1]+b[1])
def mul(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c-b*d)
def phase(c,w):return Z[((c//3)*w)%3]
def sumz(it):return reduce(add,it,ZERO)
E='E'
def S(*x):return ('S',*x)
def P(*x):return ('P',*x)
def D(n):return P(*(S(E,E) for _ in range(n)))
A=S(D(2),D(2),D(2))
B=S(E,E,P(D(1),S(E,P(E,S(D(3),E)),D(1))))
C=S(E,D(2),D(2),E,E,D(2))
F=S(E,E,P(E,S(E,P(D(1),S(D(2),D(2),E,E)))))
W=P(A,B)
def rev(net):
    if net==E:return E
    return (net[0],*(rev(k) for k in (net[1:][::-1] if net[0]=='S' else net[1:])))
Z29=P(E,rev(C),rev(F),S(E,D(4)))
Z33=P(E,S(A,rev(C)),F)
def graph(net):
    edges=[];sign={0:-1};n=1
    def new(s):
        nonlocal n
        v=n;n+=1;sign[v]=s;return v
    def end(nw,s):
        if nw==E:return -s
        if nw[0]=='P':
            t=end(nw[1],s);assert all(end(k,s)==t for k in nw[1:]);return t
        for k in nw[1:]:s=end(k,s)
        return s
    def run(nw,a,b):
        assert end(nw,sign[a])==sign[b]
        if nw==E:edges.append(tuple(sorted((a,b))));return
        if nw[0]=='P':
            for k in nw[1:]:run(k,a,b)
            return
        for k in nw[1:-1]:
            c=new(end(k,sign[a]));run(k,a,c);a=c
        run(nw[-1],a,b)
    b=new(end(net,-1));run(net,0,b)
    assert len(edges)==len(set(edges)) and all(sign[x]!=sign[y] for x,y in edges)
    return sign,edges
def transfer(net,s=-1):
    if net==E:return -s,0,[[ONE if a!=b else ZERO for b in range(H)] for a in range(H)]
    if net[0]=='P':
        es=None;w=0;M=[[ONE]*H for _ in range(H)]
        for k in net[1:]:
            t,v,N=transfer(k,s);assert es in (None,t);es=t;w+=v
            M=[[mul(M[a][b],N[a][b]) for b in range(H)] for a in range(H)]
        return es,w,M
    es,w,M=transfer(net[1],s)
    for k in net[2:]:
        t,v,N=transfer(k,es)
        M=[[sumz(mul(mul(M[a][c],phase(c,es)),N[c][b]) for c in range(H)) for b in range(H)] for a in range(H)]
        w+=v+es;es=t
    return es,w,M
def subset_row(net):
    sign,edges=graph(net);n=len(sign);out=[ZERO]*H
    for bits in range(1<<len(edges)):
        parent=list(range(n))
        def find(x):
            while parent[x]!=x:x=parent[x]
            return x
        for i,(a,b) in enumerate(edges):
            if bits>>i&1:parent[find(a)]=find(b)
        w={find(i):0 for i in range(n)}
        for v in range(2,n):w[find(v)]+=sign[v]
        a,b=find(0),find(1);m=(-1)**bits.bit_count()
        ok=True
        for r,x in w.items():
            if r==a or r==b:continue
            if x%3:ok=False;break
            m*=9
        if not ok:continue
        for c in range(H):
            if a==b and c!=0:continue
            y=phase(c,w[b]) if a!=b else ONE
            out[c]=add(out[c],(m*y[0],m*y[1]))
    return out
def verify_2conn(net,expected):
    sign,ed=graph(net);d=Counter(v for z in ed for v in z)
    assert (len(sign),len(ed),sum(sign.values()),max(d.values()))==expected
    for u in sign:
        seen={next(v for v in sign if v!=u)}
        while True:
            old=len(seen)
            for a,b in ed:
                if u in (a,b):continue
                if a in seen or b in seen:seen.update((a,b))
            if len(seen)==old:break
        assert len(seen)==len(sign)-1
if __name__=='__main__':
    data=[('A',A,4,[(162,0),(189,0),ZERO,ZERO]),
          ('B',B,0,[(-48,0),ZERO,(-1216,-464),(-752,464)]),
          ('C',C,-3,[(1458,0),(1431,0),ZERO,ZERO]),
          ('F',F,-3,[(108,0),ZERO,(-1536,-876),(-660,876)]),
          ('W',W,4,[(-7776,0),ZERO,ZERO,ZERO]),
          ('W2',S(W,W),7,[(60466176,0),ZERO,ZERO,ZERO])]
    cases=0
    for name,net,w_expected,row in data:
        sign,ed=graph(net);es,w,M=transfer(net)
        assert es==sign[1] and sum(sign.values())-sign[0]-sign[1]==w==w_expected
        assert [M[0][b] for b in (0,1,3,6)]==row
        for a,b in product(range(H),repeat=2):
            r=(b//3-a//3)%3;t=0 if a==b else 1 if r==0 else r+1
            assert M[a][b]==mul(phase(a,w),row[t])
        if name in ('A','B','C','F'):
            assert subset_row(net)==M[0];cases+=1<<len(ed)
        print(name,'PASS',w,row)
    assert cases==135168
    for net,expected in [(Z29,(29,41,3,7)),(Z33,(33,44,3,5))]:
        assert all(x==ZERO for row in transfer(net)[2] for x in row)
        verify_2conn(net,expected)
        print('zero transfer and 2-connectivity PASS',expected)
    print('Independent literal subsets:',cases)

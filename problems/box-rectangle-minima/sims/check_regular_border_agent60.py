# Exact witness and bordering graph replay, Python standard library only.
from math import comb

HEX='35d41194bc2c35630a2f0dd26364b2252b32b8ca17b1804dea217d81d24e0366b3ae822687c1c3a93051f0ee19398711a173174c52b72408ed512be42e18d03997'
CYCLES=((0,4,17,1,5,16),(2,8,14,3,9,15),(6,11,13,7,10,12))

def B(a,b):
    k=(a+1)//2;v=a*(a-1);T=comb(a//2,2)+comb(k,2);q,r=divmod(b*T,v)
    D=(k-1)*(b-1)//2-(2*k-1)*q
    h=max(0,-D,D-k) if b%2 else 0
    return v*comb(q,2)+q*r+(k-1)*h if a%2 else v*comb(q,2)+q*r+k*h+(k*h)%2

def count(cs,a):
    rows=[[c>>i&1 for c in cs] for i in range(a)]
    return sum(comb(sum(x==y==1 for x,y in zip(u,v)),2)+comb(sum(x==y==0 for x,y in zip(u,v)),2) for i,u in enumerate(rows) for v in rows[:i])

def delete(cs,i):
    return [(c&((1<<i)-1))|((c>>(i+1))<<i) for c in cs]

def period():
    Q={i*i%17 for i in range(1,17)}
    return [sum(1<<((x+y)%17) for y in Q)|(1<<z) for x in range(17) for z in (17,x)]

if __name__=='__main__':
    cs=[int(HEX[i:i+5],16) for i in range(0,len(HEX),5)]
    assert len(cs)==26 and all(c.bit_count()==9 for c in cs)
    rows=[[c>>i&1 for c in cs] for i in range(18)]
    assert all(sum(r)==13 for r in rows)
    edges=set()
    for i,u in enumerate(rows):
        for j,v in enumerate(rows[:i]):
            x=sum(a==b==1 for a,b in zip(u,v));y=sum(a==b==0 for a,b in zip(u,v))
            assert x==y and x in (6,7)
            if x==7:edges.add((j,i))
    assert edges=={tuple(sorted((v,L[(i+1)%len(L)]))) for L in CYCLES for i,v in enumerate(L)}
    border=sum(1<<v for L in CYCLES for v in L[::2]);assert border==0x26665 and border.bit_count()==9
    assert all((border>>i&1)!=(border>>j&1) for i,j in edges)
    for X in (cs,cs+[border]):
        b=len(X);assert count(X,18)==B(18,b)
        assert count(X+period(),18)==B(18,b+34)
        for i in range(18):
            Y=delete(X,i);assert count(Y,17)==B(17,b)
            assert count(Y+delete(period(),i),17)==B(17,b+34)
        print(b,B(17,b),B(18,b))

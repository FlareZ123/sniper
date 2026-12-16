"""Exact GF(2) elimination regression for the controlled-bag certificates.
Uses no random graph search; rank/Arf are obtained by symplectic elimination.
"""
from collections import Counter
from itertools import product

def rankform(rows,basis=None,norm=0):
    n=len(rows); vs=list(basis) if basis is not None else [1<<i for i in range(n)]
    def B(x,y):
        return sum((rows[i]&y).bit_count() for i in range(n) if x>>i&1)%2
    def q(x):
        return (norm*x.bit_count()+sum((rows[i]&x&((1<<i)-1)).bit_count() for i in range(n) if x>>i&1))%2
    r=0;arf=0
    while True:
        p=next(((i,j)for i,x in enumerate(vs)for j in range(i)if B(x,vs[j])),None)
        if p is None:break
        i,j=p;x,y=vs[i],vs[j];r+=2;arf^=q(x)*q(y)
        vs=[z^(x if B(z,y) else 0)^(y if B(z,x) else 0) for k,z in enumerate(vs)if k not in p]
    eps=int(any(q(z) for z in vs));return r,eps,arf

def threshold(rows,N,family):
    c=Counter(rows); cap=(max(c.values())+N-1)//N
    if family in ('S','Q0'):cap=max(cap,1+(c.get(0,0)+N-1)//N)
    C=(cap-1).bit_length()
    r,e,a=rankform(rows, [1|1<<i for i in range(1,len(rows))] if family=='A' else None,int(family=='Q1'))
    if family=='S':return r+2*C,None
    return r+2*(C+e),None if e else a

def fits(rows,N,family,d,s):
    D,a=threshold(rows,N,family);return d>D or d==D and (a is None or s==a)

def extend(rows,w):
    rows=rows[:]
    for bit in w:
        n=len(rows)
        if bit=='1':rows=[x|1<<n for x in rows]+[(1<<n)-1]
        else:rows.append(0)
    return rows

def flip(rows,i,j):
    x=rows[:];x[i]^=1<<j;x[j]^=1<<i;return x

def delete(rows,v):
    return [(x&((1<<v)-1))|((x>>(v+1))<<v) for i,x in enumerate(rows) if i!=v]

def certificate(t,b,suffix=''):
    H=extend([14,21,3,1,2],'0'*t+'1'*b+suffix)
    y,u=5,5+t;N=t-1;plus=flip(H,y,0);minus=flip(H,y,u);small=delete(H,u)
    assert minus[y]!=minus[u]
    assert list(small).count(small[u])==1
    if b%2:
        d=rankform(H)[0]+2*int(bool(suffix) and suffix[-1]=='0')
        family='Q1' if d>rankform(H)[0] else 'S';s=0
    else:
        assert not suffix
        family='Q'+str(1^(b//2%2));d=rankform(H)[0]+2;s=rankform(minus,norm=int(family=='Q1'))[2]
    assert not fits(H,N,family,d,s)
    assert all(fits(x,N,family,d,s)for x in (plus,minus,small)),(t,b,suffix,family,d,s,[threshold(x,N,family)for x in(H,plus,minus,small)])

if __name__=='__main__':
    n=0
    for t,b in product(range(3,13),range(2,10)):
        certificate(t,b);n+=1
    for t,b in product((3,4,5),(3,5)):
        for k in range(1,6):
            for w in product('01',repeat=k-1):
                w='0'+''.join(w)
                if '0'*t in w:continue
                certificate(t,b,w);n+=1
    print(n,'controlled-bag threshold checks PASS')

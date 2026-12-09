"""Bottleneck graph coding: exact independent check of data block minors."""
from check_sharp_order_agent52 import calc, contractible

def construct(m, extra=0):
    assert m >= 3 and extra >= 0
    a=[2*i+1 for i in range(1,m+1)]
    B=1 << ((2*m+1)**2).bit_length()
    b=[B+2*i+1 for i in range(1,m+1)]
    A=max(a).bit_length(); C=max(b).bit_length()
    z=m; out=list(range(m+1,m+1+A)); inn=list(range(m+1+A,m+1+A+C))
    n=m+1+A+C+extra
    rows=[1<<i for i in range(n)]
    def edge(i,j): rows[i] |= 1<<j
    for k,i in enumerate(out):
        edge(i,z)
        for j in out[:k]:edge(i,j)
    for k,i in enumerate(inn):
        edge(z,i)
        for j in inn[:k]:edge(j,i)
    for i in range(m):
        for k,j in enumerate(out):
            if a[i]>>k&1:edge(i,j)
        for k,j in enumerate(inn):
            if b[i]>>k&1:edge(j,i)
    for i in range(n-extra,n):edge(i,z);edge(z,i)
    return rows,a,b

def strong(rows):
    n=len(rows)
    def reach(rs):
        vis={0}; todo=[0]
        while todo:
            r=rs[todo.pop()]
            for i in range(n):
                if r>>i&1 and i not in vis:vis.add(i);todo.append(i)
        return len(vis)==n
    return reach(rows) and reach([sum(1<<i for i in range(n) if rows[i]>>j&1) for j in range(n)])

def main():
    for m in range(3,10):
        rows,a,b=construct(m,m%3)
        p,mm=calc(rows)
        P=1+sum(x*y for x,y in zip(a,b))+m%3
        assert p==P
        target=[[P-a[i]*b[i] if i==j else a[j]*b[i] for j in range(m)] for i in range(m)]
        assert [r[:m] for r in mm[:m]]==target
        assert len({v for r in target for v in r})==m*m
        assert min(map(min,mm))>0
        assert not contractible(rows)
        print(m,len(rows),p,len({v for r in mm for v in r}),flush=True)
    for m in range(3,500):
        rows,a,b=construct(m,m%5)
        assert strong(rows) and not contractible(rows)
        assert len(rows)<=m+5+3*(2*m+1).bit_length()+m%5
        assert max(a)*max(b)<1+sum(x*y for x,y in zip(a,b))-max(a)*max(b)
    print('structural checks m=3..499 passed')
if __name__=='__main__':main()

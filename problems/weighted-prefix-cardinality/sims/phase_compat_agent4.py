"""Exact maximal compatible relations on Z_m x Z_m (signed outputs)."""
from collections import Counter
def graphs(m):
    pairs=[{i,(-i)%m} for i in range(1,m//2+1)]
    for mask in range(1<<len(pairs)):
        d=set().union(*(s for i,s in enumerate(pairs) if mask>>i&1))
        adj=[0]*(m*m)
        for v in range(m*m):
            x,y=divmod(v,m)
            for w in range(v):
                xx,yy=divmod(w,m)
                if (xx-x)%m not in d|{0} or (yy-y)%m in d:
                    adj[v]|=1<<w;adj[w]|=1<<v
        yield d,adj
def bits(mask):
    while mask:
        bit=mask&-mask;yield bit.bit_length()-1;mask^=bit
def maximal(adj):
    def walk(r,p,x):
        if not (p|x):
            yield r;return
        u=max(bits(p|x),key=lambda u:(adj[u]&p).bit_count())
        todo=p&~adj[u]
        while todo:
            bit=todo&-todo;v=bit.bit_length()-1
            yield from walk(r|bit,p&adj[v],x&adj[v])
            p^=bit;x|=bit;todo^=bit
    yield from walk(0,(1<<len(adj))-1,0)
if __name__=='__main__':
    import sys
    for m in map(int,sys.argv[1:] or range(2,8)):
        for d,adj in graphs(m):
            h=Counter();witness=None
            for r in maximal(adj):
                n=r.bit_count();h[n]+=1
                if n<m and witness is None:witness=[divmod(i,m) for i in bits(r)]
            assert max(h)==m
            if m<=4:assert min(h)==m
            print(m,sorted(d),dict(sorted(h.items())),witness,flush=True)

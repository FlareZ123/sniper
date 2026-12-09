"""Literal upper schedules and finite lower diagnostics for the degree-four lock."""
import itertools,random

def bits(vs): return sum(1<<v for v in set(vs))
def adj(n,es):
    a=[0]*n
    for u,v in es:
        assert u!=v
        a[u]|=1<<v;a[v]|=1<<u
    return a
def make(t):
    es=[];N=0
    def new():
        nonlocal N
        i=N;N+=1;return i
    def add(a,b):es.append((a,b))
    def lock(j,parent):
        start=N
        if j==1:
            p,a,b,c=[new() for _ in range(4)]
            for u,v in [(p,a),(a,b),(b,c),(c,p),(parent,p)]:add(u,v)
            return dict(j=j,parent=parent,root=p,vertices=list(range(start,N)),
                cycle=(p,a,b,c),seed=[b],children=[])
        p,a,b,u,v,q,i,k,w=[new() for _ in range(9)]
        for x,y in [(parent,p),(p,a),(a,b),(b,u),(p,v)]:add(x,y)
        for x in [i,k,w]:
            for y in [u,v,q]:add(x,y)
        children=[lock(j-1,x) for x in [q,i,k]]
        return dict(j=j,parent=parent,root=p,vertices=list(range(start,N)),
            gate=(p,a,b,u,v,q,i,k,w),seed=[v]+children[0]["seed"],children=children)
    x,y,i,k,w=[new() for _ in range(5)]
    for v in [i,k,w]:
        add(x,v);add(y,v)
    H=[lock(t,v) for v in [x,y,i,k]]
    return adj(N,es),(x,y,i,k,w),H
def down(m):
    if m["j"]==1:
        p,a,b,c=m["cycle"];return [(a,b),(a,a),(c,c)]
    p,a,b,u,v,q,i,k,w=m["gate"]
    out=[(a,b),(a,a),(b,u),(p,v),(w,q),(w,w)]
    for ch in m["children"][1:]:
        out += [(ch["parent"],ch["root"]),(ch["parent"],ch["parent"])]+down(ch)
    ch=m["children"][0]
    out += [(q,ch["root"])]+down(ch)
    return out
def up(m):
    if m["j"]==1:
        p,a,b,c=m["cycle"];return [(a,p),(a,a),(c,c),(p,m["parent"])]
    p,a,b,u,v,q,i,k,w=m["gate"]
    out=up(m["children"][0])
    out += [(w,u),(w,w),(b,a),(b,b),(a,p),(p,m["parent"])]
    for ch in m["children"][1:]:
        out += [(ch["parent"],ch["root"]),(ch["parent"],ch["parent"])]+down(ch)
    return out
def schedules(core,H):
    x,y,i,k,w=core
    X=[(w,y),(w,w)]
    Y=up(H[0])+X
    for ch in H[2:]:
        ext=[(ch["parent"],ch["root"]),(ch["parent"],ch["parent"])]+down(ch)
        X+=ext;Y+=ext
    for ch in H[:2]:
        X += [(ch["parent"],ch["root"])]+down(ch)
    Y += [(y,H[1]["root"])]+down(H[1])
    return X,Y
def allwhite(a):return (1<<len(a))-1
def replay(a,S,moves):
    w=allwhite(a)^S
    for i,j in moves:
        assert w>>j&1
        assert a[i]&w==(0 if i==j else 1<<j)
        w ^= 1<<j
    return w
def conn(a,w):
    if not w:return False
    r=w&-w
    while True:
        t=r
        for i,row in enumerate(a):
            if r>>i&1:t|=row&w
        if t==r:return r==w
        r=t
def bipartite(a):
    colors={0:0};stack=[0]
    while stack:
        i=stack.pop();row=a[i]
        while row:
            bit=row&-row;row^=bit;j=bit.bit_length()-1
            if j in colors:
                if colors[j]==colors[i]:return False
            else:colors[j]=1-colors[i];stack.append(j)
    return len(colors)==len(a)
def closure(a,S):
    w=allwhite(a)^S
    while True:
        d=0
        for i,row in enumerate(a):
            m=row&w
            if m.bit_count()==1:d|=m
            elif not m and w>>i&1:d|=1<<i
        if not d:return w
        w&=~d
def lower(a,k,exhaustive=False,samples=200):
    n=len(a);rng=random.Random(5441+n)
    if exhaustive:
        it=(comb for j in range(k) for comb in itertools.combinations(range(n),j))
    else:
        it=(tuple(rng.sample(range(n),j)) for j in range(k) for _ in range(samples))
    count=connected=0
    for comb in it:
        s=bits(comb);count+=1
        if not conn(a,allwhite(a)^s):continue
        connected+=1
        assert closure(a,s)!=0,comb
    return count,connected
def main():
    for t in range(1,7):
        a,core,H=make(t);n=len(a);x=core[0]
        assert n==34*3**(t-1)-13
        assert min(row.bit_count() for row in a)>=2
        assert max(row.bit_count() for row in a)==4
        assert bipartite(a) and conn(a,allwhite(a))
        s=bits(H[0]["seed"]);assert s.bit_count()==t
        assert conn(a,allwhite(a)^s)
        X,Y=schedules(core,H)
        assert len(X)==n-1 and len(Y)==n-t
        assert replay(a,1<<x,X)==0 and replay(a,s,Y)==0
        print("PASS",t,n,len(X),len(Y))
        if t<=4:print("below optimum",t,lower(a,t,t<=3))
if __name__=="__main__":main()

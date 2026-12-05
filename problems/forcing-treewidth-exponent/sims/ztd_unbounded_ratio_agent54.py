"""Literal schedules and bounded lower-bound checks for A54 recursive ZTD."""
import itertools
import random

EDGES=[(0,5),(0,7),(1,6),(1,7),(1,8),(2,6),(2,8),(2,9),
       (3,5),(3,6),(3,8),(4,7),(4,9)]
DOWN0=[(5,3),(5,5),(0,7),(4,9),(4,4),(7,1),(6,2),(6,6),(1,8)]
UP0=[(6,3),(5,0),(5,5),(6,6),(3,8),(1,7),(0,10),(2,9),(4,4)]
def bits(vs): return sum(1<<v for v in set(vs))
def adj(n,es):
    a=[0]*n
    for u,v in es:
        assert u!=v
        a[u]|=1<<v;a[v]|=1<<u
    return a
def make(h):
    M=h+3;es=[];nxt=0
    def new():
        nonlocal nxt
        i=nxt;nxt+=1;return i
    def add(u,v):es.append((u,v))
    def gadget(d,t):
        start=nxt
        if d==0:
            v=[new() for _ in range(10)]
            for a,b in EDGES:add(v[a],v[b])
            add(t,v[0])
            return dict(d=0,parent=t,root=v[0],verts=v,seed=[v[1],v[2]],children=[])
        p,q,r=[new() for _ in range(3)]
        core=[p,q,r]
        for a,b in [(p,q),(q,r),(r,p)]:
            w=new();core.append(w);add(w,a);add(w,b)
        add(t,p)
        outs=[];children=[]
        for j in range(2):
            a,b=new(),new()
            for x in ([p,q,r] if j==0 else [q,r]):add(x,a)
            ws=[]
            for _ in range(M):
                w=new();ws.append(w);add(w,a);add(w,b)
            outs.append((a,b,ws))
        for a,b,ws in outs:
            children.extend([gadget(d-1,a),gadget(d-1,b)])
        return dict(d=d,parent=t,root=p,verts=list(range(start,nxt)),
            seed=[q]+children[0]["seed"],children=children,core=core,outs=outs)
    x,y=new(),new()
    W=[]
    for _ in range(M):
        w=new();W.append(w);add(w,x);add(w,y)
    H=[gadget(h,x),gadget(h,y)]
    return adj(nxt,es),x,y,W,H

def force_down(m):
    if m["d"]==0:
        v=m["verts"];return [(v[i],v[j]) for i,j in DOWN0]
    p,q,r,wpq,wqr,wrp=m["core"]
    out=[(wpq,q),(wqr,r),(wpq,wpq),(wqr,wqr),(wrp,wrp)]
    a,b,ws=m["outs"][0]
    out.append((p,a));out.append((ws[0],b));out += [(w,w) for w in ws]
    a,b,ws=m["outs"][1]
    out.append((q,a));out.append((ws[0],b));out += [(w,w) for w in ws]
    for ch in m["children"]:
        out.append((ch["parent"],ch["root"]));out+=force_down(ch)
    return out
def force_up(m):
    if m["d"]==0:
        v=m["verts"]+[m["parent"]]
        return [(v[i],v[j]) for i,j in UP0]
    out=force_up(m["children"][0])
    p,q,r,wpq,wqr,wrp=m["core"]
    out += [(wpq,p),(wqr,r),(wpq,wpq),(wqr,wqr),(wrp,wrp),(p,m["parent"])]
    a,b,ws=m["outs"][0]
    out.append((ws[0],b));out += [(w,w) for w in ws]
    a,b,ws=m["outs"][1]
    out.append((q,a));out.append((ws[0],b));out += [(w,w) for w in ws]
    for ch in m["children"][1:]:
        out.append((ch["parent"],ch["root"]));out+=force_down(ch)
    return out
def schedules(x,y,W,H):
    X=[(W[0],y)]+[(w,w) for w in W]
    for m in H:X += [(m["parent"],m["root"])] + force_down(m)
    Y=force_up(H[0])+[(W[0],y)]+[(w,w) for w in W]
    Y += [(y,H[1]["root"])]+force_down(H[1])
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
def lower(a,k,exhaustive=False,samples=500):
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
    for h in range(5):
        a,x,y,W,H=make(h);k=h+2;M=h+3;n=len(a)
        assert n==2+M+2*(10*4**h+(10+2*M)*(4**h-1)//3)
        assert min(row.bit_count() for row in a)>=2
        assert max(row.bit_count() for row in a)<=k+5
        assert bipartite(a) and conn(a,allwhite(a))
        s=bits(H[0]["seed"]);assert s.bit_count()==k
        assert conn(a,allwhite(a)^s)
        X,Y=schedules(x,y,W,H)
        assert len(X)==n-1 and len(Y)==n-k
        assert replay(a,1<<x,X)==0 and replay(a,s,Y)==0
        print("PASS",h,n,len(X),len(Y))
        if h<=2:print("below optimum",h,lower(a,k,h<=1))
if __name__=="__main__":main()

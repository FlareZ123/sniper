"""Independent exact all-size certificates: WOWII 351/354 positive excess.
No external libraries, author tables, maximum degree/order/height assumptions.
The height automaton stops only when its entire state repeats.
"""
from itertools import product
from collections import deque

L=[(t,d,a,h) for t,d,a,h in product((1,2,3),(0,1),(0,1),(0,1)) if t!=1 or a]
S=[(p,q,x) for p,q in product((1,2,3),(0,1)) for x in L if not(p==1 and (x[0]==1 or not x[1]))]

def mask(t,d): return (1 if t==1 else 2 if t==2 else 0)|(4*d)
def req(x):
    t,d,a,h=x
    return int(a and t!=1)|2*h|4

def members(x,g):
    t,d,a,h=x
    return (a,int(t==2 or h)) if g==351 else (h,)
def entry(x,y,g): return sum(b and not a for a,b in zip(members(x,g),members(y,g)))

def certificate(g,W,J,V,B,cap,measure,bicentral=False):
    """Cost = V*n+W*d-J*K, K=c(A)+c(B) or c(H).
    B is the local slack budget. Count = n or d, clipped at cap.
    """
    def vertex(x):return V+W*x[1]
    def count(x):return 1 if measure=='n' else x[1]
    def options(F,x):
        t,d,a,h=x
        return [(y,mask(y[0],y[1]),F[t,d,y]-J*entry(x,y,g)) for y in L
                if (t,d,y) in F and not(mask(y[0],y[1])&~req(x))]
    def best(F,s):
        p,q,x=s;t,d,a,h=x;pm=mask(p,q);want=req(x)
        if pm&~want:return None
        if t==1:return vertex(x) if pm==want else None
        vals={}
        for y,m,v in options(F,x):vals[m]=min(vals.get(m,v),v)
        ans=None
        for k in ((1,) if t==2 else (2,3)):
            for seq in product(vals,repeat=k):
                z=pm;co=vertex(x)
                for m in seq:z|=m;co+=vals[m]
                if z==want:ans=co if ans is None else min(ans,co)
        return ans
    F={}
    for step in range(1000):
        G={s:v for s in S if (v:=best(F,s)) is not None}
        assert all(s in G and G[s]<=v for s,v in F.items())
        if G==F:break
        F=G
    else:raise RuntimeError('potential generation did not stabilize')
    assert len(F)==46
    for s in S:
        v=best(F,s)
        assert (s in F)==(v is not None)
        if s in F:
            assert F[s]<=v
            if s[2][0]==3:assert all(w>=0 for _,_,w in options(F,s[2]))
    roots=[]
    for d in (0,1):
        for y in L:
            if y[0]==1 or not y[1] or (1,d,y) not in F:continue
            x=(1,d,1,int(y[0]==2))
            v=vertex(x)+F[1,d,y]-J*(entry(x,y,g)+sum(members(x,g)))
            roots.append((x,y,v))
    base_min=3 if V else 2
    assert len(roots)==8 and min(v for _,_,v in roots)==base_min
    print('potential',g,(W,J,V),'steps',step,'root minima',[v for _,_,v in roots])
    # exact[s]: (total slack, clipped count) for exact height; cumulative[s]
    # has the same pairs for all previous heights. Nonnegative local slack
    # guarantees children of a budget-feasible state are budget-feasible.
    exact={s:set() for s in F}
    for s in F:
        p,q,x=s
        if x[0]==1 and 0<=vertex(x)-F[s]<=B:
            exact[s].add((vertex(x)-F[s],count(x)))
    cumulative={s:set(v) for s,v in exact.items()}
    seen={};pairs=set()
    for height in range(1000):
        key=tuple((frozenset(cumulative[s]),frozenset(exact[s])) for s in F)
        if key in seen:
            print('repeat',g,bicentral,measure,seen[key],height,'cumulative pairs',sum(map(len,cumulative.values())))
            break
        seen[key]=height
        if bicentral:
            for x,y in product(L,repeat=2):
                if x[0]==y[0]==1:continue
                sx=(y[0],y[1],x);sy=(x[0],x[1],y)
                if sx not in F or sy not in F:continue
                base=F[sx]+F[sy]-J*int(x[3] or y[3]);assert base>=base_min
                for a,c in exact[sx]:
                    for b,d in exact[sy]:
                        co=base+a+b
                        if co<=B+base_min:pairs.add((co,min(cap,c+d)))
        else:
            for x,y,v in roots:
                for sl,c in exact[1,x[1],y]:
                    if v+sl<=B+base_min:pairs.add((v+sl,min(cap,c+count(x))))
        nxt={s:set() for s in F}
        for x in L:
            t,d,a,h=x
            if t==1:continue
            opts=[]
            for y,m,r in options(F,x):
                opts.extend((m,r+sl,ct,0) for sl,ct in cumulative[t,d,y])
                opts.extend((m,r+sl,ct,1) for sl,ct in exact[t,d,y])
            opts=list(set(opts))
            for p,q in product((1,2,3),(0,1)):
                s=(p,q,x)
                if s not in F:continue
                pm=mask(p,q);want=req(x);offset=vertex(x)-F[s]
                if t==2:
                    for m,c,ct,f in opts:
                        if f and pm|m==want and 0<=offset+c<=B:
                            nxt[s].add((offset+c,min(cap,count(x)+ct)))
                else:
                    limit=B-offset;assert all(c>=0 for _,c,_,_ in opts)
                    initial=(pm,0,0,count(x),0);visited={initial};queue=deque([initial])
                    while queue:
                        m,k,c,ct,f=queue.popleft()
                        if f and k==2 and m==want and 0<=offset+c<=B:
                            nxt[s].add((offset+c,ct))
                        for mm,cc,tt,ff in opts:
                            if c+cc<=limit:
                                ns=(m|mm,min(k+1,2),c+cc,min(cap,ct+tt),f|ff)
                                if ns not in visited:visited.add(ns);queue.append(ns)
        exact=nxt
        for s in F:cumulative[s].update(exact[s])
    else:raise RuntimeError('height automaton did not repeat')
    print('root pairs',sorted(pairs))
    return pairs

if __name__=='__main__':
    p=certificate(351,10,9,0,8,20,'d')
    assert all(d<=co for co,d in p if co<10) and (10,19) not in p
    p=certificate(354,5,4,0,7,10,'d',True)
    assert all(d<=co for co,d in p)
    assert all((d,d) not in p for d in range(3,8))
    p=certificate(351,18,18,1,18,40,'n')
    assert all(n<=co for co,n in p if co<19)
    assert all((n-18,n) not in p for n in (37,38,39))
    p=certificate(354,11,11,1,21,36,'n',True)
    assert all(n<=co for co,n in p if co<24) and (24,35) not in p
    p=certificate(354,11,11,1,13,28,'n')
    assert all(n<=co for co,n in p if co<16)
    print('ALL FIVE POSITIVE-EXCESS CERTIFICATES PASS')

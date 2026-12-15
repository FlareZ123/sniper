from itertools import permutations
from collections import defaultdict
from fractions import Fraction as F

def project(q,L,K,O):
    S=sum((x<L)<<i for i,x in enumerate(q))
    vis=[(x,i) for i,x in enumerate(q) if x<L]
    rank={i:j for j,(x,i) in enumerate(vis)}
    vis=sorted(vis)
    ages=[rank[i] for x,i in vis]
    return (S,tuple(x for x,i in vis),tuple(a if j<K or a<O else -1 for j,a in enumerate(ages)))
def make(n,t,L,K,O):
    classes={}; qs=[]; masks=[]
    for q in permutations(range(n),t):
        P=project(q,L,K,O)
        if P not in classes:
            classes[P]=len(qs);qs.append([]);masks.append(P[0])
        used=set(q); row=defaultdict(int)
        for a in range(n):
            x=a
            while x in used: x-=1
            if x<0: continue
            U=project(q[1:]+(x,),L,K,O)
            row[U]+=1
        qs[classes[P]].append(tuple(row.items()))
    rows=[list(set(tuple(sorted((classes[P],m) for P,m in row)) for row in qrows)) for qrows in qs]
    return rows,masks
def hull(points,lower):
    s=1 if lower else -1
    by={}
    for x,y in points:
        x,y=s*x,s*y;by[x]=min(y,by.get(x,y))
    p=[];best=float('inf')
    for x,y in sorted(by.items()):
        if y>=best: continue
        best=y
        while len(p)>1:
            a,b=p[-2];c,d=p[-1]
            if (c-a)*(y-d)-(d-b)*(x-c)>0: break
            p.pop()
        p.append((x,y))
    return [(s*x,s*y) for x,y in p]
def supports(rows,masks,v,t,lower,D=4096):
    s=defaultdict(list)
    for i,rs in enumerate(rows):
        for row in rs:
            A=B=0
            for j,m in row:
                if masks[j]>>(t-1): A+=m*v[j]
                else:B+=m*v[j]
            d=v[i]
            a=(A*D+(0 if lower else d-1))//d
            b=(B*D+(0 if lower else d-1))//d
            s[masks[i]].append((a,b))
    return {m:hull(p,lower) for m,p in s.items()}
def eval_rate(H,u,t,D,lower):
    f=min if lower else max
    return f(F(f(a*u.get(m>>1|1<<(t-1),0)+b*u.get(m>>1,0) for a,b in ps),D*u[m]) for m,ps in H.items())
def optimize(H,t,lower,D=4096,iters=100):
    f=min if lower else max
    W=10**8; u={m:W for m in H};best=(eval_rate(H,u,t,D,lower),dict(u))
    for _ in range(iters):
        v={m:f(a*u.get(m>>1|1<<(t-1),0)+b*u.get(m>>1,0) for a,b in ps) for m,ps in H.items()}
        norm=max(v.values())
        u={m:max(1,(W*x+norm*u[m])//(2*norm)) for m,x in v.items()}
        r=eval_rate(H,u,t,D,lower)
        if (r>best[0])==lower and r!=best[0]: best=(r,dict(u))
    return best
def trial(n,t,L,K,O,seed=12):
    rows,masks=make(n,t,L,K,O)
    for lower in (True,False):
        op=min if lower else max; v=[10**9]*len(rows)
        for _ in range(seed):
            q=[op(sum(m*v[j] for j,m in row) for row in rs) for rs in rows]
            mx=max(q);v=[max(1,(10**9*x)//mx) for x in q]
        raw=op(F(op(sum(m*v[j] for j,m in row) for row in rs),v[i]) for i,rs in enumerate(rows))
        H=supports(rows,masks,v,t,lower);base=eval_rate(H,{m:1 for m in H},t,4096,lower)
        r,u=optimize(H,t,lower)
        print(n,t,L,K,O,seed,'lower' if lower else 'upper',len(rows),sum(map(len,H.values())), 'raw',float(raw),'rounded',float(base),'weighted',float(r),'factor',min(u.values())/max(u.values()),flush=True)
        exact=op(F(sum(m*v[j]*u[masks[j]] for j,m in row),v[i]*u[masks[i]]) for i,rs in enumerate(rows) for row in rs)
        assert r<=exact if lower else r>=exact
        assert r>raw if lower else r<raw
        print('STRICT IMPROVEMENT',r,raw,exact,flush=True)
if __name__=='__main__':
    for args in [(6,3,3,1,1),(7,4,4,1,1),(7,4,4,2,1),(8,5,5,1,1),(8,5,5,2,1),(9,5,6,2,1)]:
        trial(*args)

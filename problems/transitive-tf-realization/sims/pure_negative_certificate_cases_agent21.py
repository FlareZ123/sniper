"""Exhaustive exceptional B representatives and fixed exact witness indices."""
from itertools import product
import sys
TRIALS={3:597,4:2,6:1,10:1227,11:10,12:3,17:1035,18:2,19:1,21:6,24:395,25:2,26:2,28:3,31:139,32:4,38:3,45:1,52:4,76:1,80:3,81:2,96:1,101:6,102:2,103:2,105:1,108:14,122:1,123:1,129:5,130:2,136:6,140:1,142:1,143:9,150:4,151:3,157:2,164:3,166:1,171:1,175:1,176:1,177:1,179:2,180:2,185:1,192:1,199:4,200:1,206:1,213:1,220:3,227:3,234:1,241:3,242:1,244:1,255:1,259:1,260:1,262:2,297:1,305:1,325:1,346:1,347:1,353:6,360:1,390:1,402:1,416:2,452:1,453:1,459:1,472:1,479:2,514:2,515:1,521:1,528:1,542:2,549:1,633:1,647:1,662:1,668:2,669:1,683:1,700:1,725:1,731:3,738:1,766:2,770:1,773:1,780:2,782:1,789:1,871:2}

def pts(ds):return list(product(*(range(m) for m in ds)))
def tables(ds):
    p=pts(ds);idx={x:i for i,x in enumerate(p)}
    add=[[idx[tuple((a+b)%m for a,b,m in zip(x,y,ds))] for y in p]for x in p]
    neg=[idx[tuple(-a%m for a,m in zip(x,ds))]for x in p]
    return p,idx,add,neg

def elemen(k,q):
    ds=(2,)*k;p,idx,add,neg=tables(ds)
    reps=[]
    for r in range(k//2+1):
        def beta(x):
            y=list(x)
            for i in range(r):y[2*i]^=x[2*i+1]
            return idx[tuple(y)]
        b=tuple(map(beta,p))
        I=(1<<(k-1)) if r else None
        X=(1<<(k-1-2*r)) if k>2*r else None
        Y=(1<<(k-2-2*r)) if k>2*r+1 else None
        for c in [0]+([I] if I is not None else [])+([X] if X is not None else []):
            vv=[0]
            if c==X and X is not None:
                vv.append(X)
                if Y is not None:vv.append(Y)
            elif X is not None:vv.append(X)
            for v in vv:
                if q==1 and r==0 and v!=c:continue
                reps.append((b,c,v))
    return reps

def small_aut(ds):
    p,idx,add,neg=tables(ds);n=len(p)
    poss=[]
    for m in ds:
        poss.append([x for x in range(n)if all((m*a)%d==0 for a,d in zip(p[x],ds))])
    autos=[]
    for im in product(*poss):
        a=tuple(idx[tuple(sum(x[i]*p[im[i]][j] for i in range(len(ds)))%d for j,d in enumerate(ds))] for x in p)
        if len(set(a))==n:autos.append(a)
    return autos

def nonel(ds):
    p,idx,add,neg=tables(ds);n=len(p);autos=small_aut(ds)
    ident=tuple(range(n));unseen=set();normal={}
    for b in autos:
        if tuple(b[b[x]]for x in range(n))!=ident:continue
        D={add[b[x]][neg[x]]for x in range(n)}
        norm=tuple(min(add[x][d]for d in D)for x in range(n));normal[b]=norm
        for c in range(n):
            if add[c][c]!=0 or b[c]!=c:continue
            for v in range(n):
                if add[v][b[v]]!=0 or norm[v]!=v:continue
                unseen.add((b,c,v))
    reps=[]
    while unseen:
        b,c,v=min(unseen);reps.append((b,c,v))
        for a in autos:
            ai=[0]*n
            for x,y in enumerate(a):ai[y]=x
            bb=tuple(a[b[ai[x]]]for x in range(n));cc=a[c];vv=normal[bb][a[v]]
            unseen.discard((bb,cc,vv))
    return reps

def allowed(ds,b,v):
    p,idx,add,neg=tables(ds);n=len(p)
    K={x for x in range(n)if add[x][b[x]]==0}
    D={add[b[x]][neg[x]] for x in range(n)}
    L=D|{add[v][x]for x in D}
    assert L<=K
    return L!=K or n>=4*len(K)

if __name__=='__main__':
    cases=[]
    Btypes=[(2,2),(2,2,2),(4,2),(2,2,2,2),(4,2,2),(2,2,2,2,2)]
    counts=[]
    for B in Btypes:
        reps=elemen(len(B),3) if B[0]==2 else nonel(B)
        pos=[(b,c,v)for b,c,v in reps if allowed(B,b,v)]
        counts.append((len(reps),len(pos)))
        print('B',B,'reps',len(reps),'allowed',len(pos),file=sys.stderr)
        for b,c,v in pos:
            for Q in [(9,),(11,),(13,),(3,),(5,),(7,),(3,3)]:
                cases.append([list(B),[],list(Q),list(b),v,c])
    assert counts==[(7,5),(11,8),(31,25),(14,14),(65,61),(18,18)]
    print('total',len(cases),file=sys.stderr)
    assert len(cases)==917
    for i,(B,P,Q,b,v,c)in enumerate(cases):
        print(i,len(B),*B,len(P),*P,len(Q),*Q,len(b),*b,v,c,TRIALS.get(i,0))

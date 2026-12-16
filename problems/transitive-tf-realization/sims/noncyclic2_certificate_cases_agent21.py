"""Exhaustive exceptional representative generator; fixed certificate trial indices."""
from itertools import product
import sys
TRIALS={0:1,2:1,3:2,4:2,6:327,7:1,9:327,10:2,12:3,20:2,24:5,26:1,28:1,32:2,33:2,36:5,37:1,38:1,40:2,42:1,43:1,50:1,53:3,54:1,56:12,57:4,58:1,59:2,60:2,61:1,62:5,66:2,68:1,71:16,74:2,76:1,77:5,80:16,84:1,85:1,86:3,89:4,90:1,95:5,96:3,98:11,101:5,102:1,104:7,106:1,107:1,111:1,122:1,142:1,146:2,151:1,166:3,175:1,176:1,179:1,187:1,192:1,199:1,205:2,212:1,223:1,227:2,259:1,267:1,272:1,283:2,293:1,295:2,297:1,299:3,302:1,303:2,319:1,323:3,335:1,343:2,347:1,355:1,359:1,371:1,372:1,383:1,391:1,447:2,453:2,459:1,471:1,492:3,493:1,495:3}

def pts(ds):return list(product(*(range(m) for m in ds)))
def tables(ds):
    p=pts(ds);idx={x:i for i,x in enumerate(p)}
    add=[[idx[tuple((a+b)%m for a,b,m in zip(x,y,ds))] for y in p]for x in p]
    neg=[idx[tuple(-a%m for a,m in zip(x,ds))]for x in p]
    return p,idx,add,neg

def elemen(k,q):
    """Representatives (beta,c,v) on C2^k, q=odd negative size."""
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
                if b==ident and v!=c:continue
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

if __name__=='__main__':
    cases=[]
    Btypes=[(2,2),(2,2,2),(4,2),(2,2,2,2),(4,2,2),(2,2,2,2,2)]
    counts=[]
    for B in Btypes:
        reps=elemen(len(B),1) if B[0]==2 else nonel(B)
        counts.append(len(reps))
        print('B',B,'reps',len(reps),file=sys.stderr)
        Ps=[(p,)for p in range(3,2*len(B)+3,2)]+[(3,3)]
        for b,c,v in reps:
            for P in Ps:
                cases.append([list(B),list(P),[],list(b),v,c])
    assert counts==[4,8,24,11,57,15]
    for b,c,v in elemen(2,3):cases.append([[2,2],[3],[3],list(b),v,c])
    print('total',len(cases),file=sys.stderr)
    assert len(cases)==496
    for i,(B,P,Q,b,v,c)in enumerate(cases):
        print(i,len(B),*B,len(P),*P,len(Q),*Q,len(b),*b,v,c,TRIALS.get(i,0))

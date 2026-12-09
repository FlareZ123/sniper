from itertools import product
from functools import lru_cache

def rank(xs):
    p={}
    for x in xs:
        while x:
            i=x.bit_length()-1
            if i in p:x^=p[i]
            else:p[i]=x;break
    return len(p)

def apply(A,x):
    out=0
    for a in A:
        if x&1:out^=a
        x>>=1
    return out

def compose(A,B):return tuple(apply(A,b) for b in B)
def eye(t):return tuple(1<<j for j in range(t))
@lru_cache(None)
def frames(r,t):return tuple(v for v in product(range(1<<r),repeat=t) if rank(v)==t)
@lru_cache(None)
def exact_transitions(r,t):
    vs=frames(r,t); C=min(t,r-t)
    adj=[[0]*len(vs) for _ in range(C+1)]
    for i,v in enumerate(vs):
        for j in range(i,len(vs)):
            w=vs[j];d=tuple(x^y for x,y in zip(v,w));b=rank(d)
            if b<=C and rank(v+d)==t+b:
                adj[b][i]|=1<<j;adj[b][j]|=1<<i
    return adj

def step(mask,adj):
    dest=0
    while mask:
        low=mask&-mask;dest|=adj[low.bit_length()-1];mask^=low
    return dest

def test(r,t,K):
    vs=frames(r,t);idx={v:i for i,v in enumerate(vs)}; I=eye(t);N=frames(t,t);qs=[rank(tuple(x^y for x,y in zip(I,n))) for n in N];target=[1<<idx[n] for n in N]
    C=min(t,r-t);adj=exact_transitions(r,t);start=1<<idx[I]
    errors=[];tot=0
    # Retain ordered histories; the comparison does not assume order-independence.
    paths=[((),start)]
    for k in range(1,K+1):
        nex=[]
        for bs,mask in paths:
            for b in range(C+1):
                bss=bs+(b,);z=step(mask,adj[b]);nex.append((bss,z))
                if k<2:continue
                S=sum(bss);B=max(bss)
                for n,q,tar in zip(N,qs,target):
                    pred=S>=B+max(B,q)
                    got=bool(z&tar);tot+=1
                    if pred!=got:
                        if len(errors)<50:errors.append((k,bss,n,q,pred,got))
        paths=nex
        print('r,t,k',r,t,k,'paths',len(paths),'errs',len(errors),'checks',tot,flush=True)
    return errors

if __name__=='__main__':
    for r,t,K in [(2,1,7),(3,1,7),(3,2,7),(4,2,6),(4,3,7)]:
        assert not test(r,t,K)

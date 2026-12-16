"""Exact closed digit certificate for E=16 normalized beta functional."""
from collections import defaultdict, Counter
from functools import lru_cache

O=(1,1,1,3,3,7,7,1)
TERMS=((0,18,-1),(1,16,1),(2,14,2),(16,-14,1),(19,-20,1))

def init():
    D=defaultdict(int)
    for s,c,w in TERMS:
        D[(s-2,c-1,c-1,0,0,0,0)] += w
    return tuple(sorted((k,v%8) for k,v in D.items() if v%8))

@lru_cache(maxsize=None)
def oddwin(u,v,w):
    p=1
    for i in range(4):
        p=p*O[((u>>i)&1)+2*((v>>i)&1)+4*((w>>i)&1)]%8
    return p

@lru_cache(maxsize=None)
def one(state,j,pbit,stage,e,top=False):
    ck,ca,cb,h,z,older,last=state
    out=[]
    for m in ((0,) if top else (0,1)):
        K=ck+j+m+pbit; A=ca-m+pbit; B=cb-((last>>3)&1)+pbit
        k=K%2; a=A%2; b=B%2
        t=m+b+h
        if t%2!=a:
            raise AssertionError((state,j,pbit,stage,m,k,a,b,t))
        hh=t//2
        zz=z+(1-k)+hh
        if zz>3: continue
        bits=k+2*a+4*b+8*m
        w=1
        if stage==0: w=-1 if m else 1
        elif stage==1:
            kmod=(last&1)+2*k
            for i in range(kmod+1): w=w*(e+2+2*i)%8
        else: w=oddwin(older,last,bits)
        st=(K//2,A//2,B//2,hh,zz,last,bits)
        out.append((st,w))
    return tuple(out)

def step(vec,j,pbit,stage,e,top=False):
    D=defaultdict(int)
    for st,v in vec:
        for ns,w in one(st,j,pbit,stage,e,top):
            D[ns]+=v*w
    res=[]
    for st,v in D.items():
        z=st[4]
        v%=min(8,1<<(4-z))
        if v:res.append((st,v))
    return tuple(sorted(res))

def finish(vec,e):
    vec=step(vec,0,0,2,e)
    vec=step(vec,0,1,2,e,True)
    ans=0
    for (ck,ca,cb,h,z,older,last),v in vec:
        if (ck,ca,cb,h)!=(0,0,0,0): continue
        if z==0: raise AssertionError('all ones in valid range')
        u=oddwin(older,last,0)*oddwin(last,0,0)%8
        ans+=v*u*(1<<(z-1))
    return ans%8

def calc(a,e,j):
    v=init()
    for i in range(a-1):v=step(v,(j>>i)&1,0,min(i,2),e)
    return finish(v,e)

def expect(a,e,j):
    if j==0:return 4
    if j==1:return (2*(4-e))%8
    if j==2:return 1
    P=1<<a
    for i in range(4,a-1):
        if j-P//2+(1<<i) in (-6,-2,0,1) or i>=5 and j-P//2+(1<<i)==2:return 4
    return 0

OFFSETS=(-6,-2,0,1,2)

def target_init():
    return (9,False,0,tuple((c,0) for c in OFFSETS))

def target_step(t,b,pos):
    dc,nz,small,tr=t
    d=dc+b
    dc,nz=d//2,nz or bool(d%2)
    if b:small=min(3,small+(1<<min(pos,2)))
    out=[]
    for (c,n),off in zip(tr,OFFSETS):
        x=c-b
        if x%2:
            if n==0 and pos>=(5 if off==2 else 4):n=1
            else:n=2
        out.append((x//2,n))
    return dc,nz,small,tuple(out)

def target_finish(t,e):
    dc,nz,small,tr=t
    if dc!=0 and (dc!=1 or nz): return None
    if small==0:return 4
    if small==1:return (2*(4-e))%8
    if small==2:return 1
    if any(c==-1 and n==1 for c,n in tr):return 4
    return 0

def bfs(e):
    root=(init(),target_init(),0)
    states=[root]; ids={root:0};edges=[]
    i=0
    maxsize=0; check_count=0; c=Counter()
    while i<len(states):
        v,t,pos=states[i]
        maxsize=max(maxsize,len(v));c[pos]+=1
        if pos==6:
            ex=target_finish(t,e)
            if ex is not None:
                val=finish(v,e)
                if val!=ex: raise AssertionError((e,i,val,ex,t,v))
                check_count+=1
        ns=[]
        for b in (0,1):
            s=(step(v,b,0,min(pos,2),e),target_step(t,b,pos),min(pos+1,6))
            if s not in ids:
                ids[s]=len(states); states.append(s)
            ns.append(ids[s])
        edges.append(ns)
        i+=1
    print('closed',e,len(states),check_count,maxsize,c,flush=True)
    return states,edges

def direct(a,e,j,exact=False):
    """Independent binomial sum, no digit-state enumeration."""
    from math import comb
    from fractions import Fraction
    P=1<<a
    if exact:
        B=[Fraction(1,e+2)]
        for k in range(1,2*P-1): B.append(B[-1]*k/(2*(e+2+2*k)))
        ans=sum(t*(-1)**m*comb(P+c-1-m,m)*B[P-2+j+s+m]
                for s,c,t in TERMS for m in range((P+c-1)//2+1))*P
        assert ans.denominator%2
        return ans.numerator*pow(ans.denominator,-1,8)%8
    unit=[pow(e+2,-1,8)]
    for k in range(1,2*P-1):
        odd=k//(k&-k)
        unit.append(unit[-1]*odd*pow(e+2+2*k,-1,8)%8)
    ans=0
    for s,c,t in TERMS:
        for m in range((P+c-1)//2+1):
            k=P-2+j+s+m
            z=a-k.bit_count()
            if z>=3:continue
            assert z>=0
            ans+=t*(-1)**m*comb(P+c-1-m,m)*(1<<z)*unit[k]
    return ans%8

def diagnostics():
    n=0
    for a in range(5,9):
        for e in range(1,8,2):
            for j in range((1<<a)//2-8):
                x=calc(a,e,j)
                assert x==direct(a,e,j,exact=a<=7),(a,e,j)
                if a>=6:assert x==expect(a,e,j)
                n+=1
    print('independent exact/modular coefficient comparisons:',n)

if __name__=='__main__':
    for e in (1,3,5,7):bfs(e)
    diagnostics()
    for a in range(7,12):
        for e in range(1,8,2):
            for j in range((1<<a)//2-8):
                assert calc(a,e,j)==expect(a,e,j),(a,e,j)
        print('pass',a,flush=True)

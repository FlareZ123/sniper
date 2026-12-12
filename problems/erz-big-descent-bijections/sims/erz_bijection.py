"""Bidirectional ERZ Problem 4.1 bijection; exhaustive round-trip tests."""
from collections import Counter
from functools import lru_cache
from math import comb

def chain(l,t):
    for _ in range(l): t=(t,None)
    return t

def B(p,t):
    assert p>=1
    return (None,chain(p-1,t))

def unchain(t):
    l=0
    while t is not None and t[1] is None: l+=1; t=t[0]
    return l,t

def core(mu):
    nu=[]; gaps=[0]; i=0
    while i<len(mu):
        if mu[i:i+2]=='UD': gaps[-1]+=1; i+=2
        else: nu.append(mu[i]); gaps.append(0); i+=1
    return ''.join(nu),gaps

def encode(nu,gaps):
    up=[i for i,c in enumerate(nu) if c=='U']
    dn=[i for i,c in enumerate(nu) if c=='D']
    m=len(up)
    assert m>0 and gaps[dn[0]]>0
    steps=[]
    for i in range(m-1):
        a=(nu[up[i]+1]=='D')
        b=(nu[dn[i+1]-1]=='U')
        typ={(0,0):'0',(1,1):'1',(0,1):'u',(1,0):'d'}[a,b]
        steps.append((typ,gaps[up[i+1]],gaps[dn[i+1]]))
    return steps,(gaps[dn[0]],gaps[-1])

def decode(steps,boundary):
    m=len(steps)+1
    redU=[];redD=[1]
    for i,(typ,u,d) in enumerate(steps,1):
        if typ in ('1','d'): redU.append(i)
        if typ in ('1','u'): redD.append(i+1)
    redU.append(m)
    assert len(redU)==len(redD)
    nu='';prev=0
    for j,(q,p) in enumerate(zip(redU,redD)):
        nxt=redD[j+1] if j+1<len(redD) else m+1
        nu+='U'*(q-prev)+'D'*(nxt-p);prev=q
    up=[i for i,c in enumerate(nu) if c=='U'];dn=[i for i,c in enumerate(nu) if c=='D']
    gaps=[0]*(2*m+1);gaps[dn[0]],gaps[-1]=boundary
    for i,(_,u,d) in enumerate(steps): gaps[up[i+1]]=u;gaps[dn[i+1]]=d
    return nu,gaps

def path_to_compressed(steps,boundary):
    if not steps: return ('L',*boundary)
    typ,u,d=steps[0]
    if typ=='0':
        child=path_to_compressed(steps[1:],boundary)
        return ('A',d,child) if not u else ('BB',d+1,u,child)
    if typ=='1': return ('C',d,u,path_to_compressed(steps[1:],boundary))
    assert typ=='u'
    h=1;j=1
    while h:
        h+= {'u':1,'d':-1,'0':0,'1':0}[steps[j][0]];j+=1
    _,v,e=steps[j-1]
    return ('D',e+1,v,path_to_compressed(steps[1:j-1],boundary),path_to_compressed(steps[j:],(d,u)))

def compressed_to_path(c):
    tag=c[0]
    if tag=='L':return [],(c[1],c[2])
    if tag=='D':
        _,e,v,l,r=c; a,b=compressed_to_path(l);z,y=compressed_to_path(r)
        d,u=y
        return [('u',u,d)]+a+[('d',v,e-1)]+z,b
    if tag=='A':
        _,d,ch=c;a,b=compressed_to_path(ch);return [('0',0,d)]+a,b
    if tag=='BB':
        _,p,u,ch=c;a,b=compressed_to_path(ch);return [('0',u,p-1)]+a,b
    assert tag=='C'
    _,d,u,ch=c;a,b=compressed_to_path(ch);return [('1',u,d)]+a,b

def expand(c):
    tag=c[0]
    if tag=='L': _,p,o=c; t=(None,chain(p,None))
    elif tag=='A':
        _,o,ch=c;l,r=expand(ch);t=((l,None),r)
    elif tag=='BB':
        _,p,q,ch=c;return B(p,B(q,expand(ch)))
    elif tag=='C':
        _,p,o,ch=c;t=(expand(ch),chain(p,None))
    else:
        assert tag=='D';_,p,o,l,r=c;t=(expand(l),chain(p-1,expand(r)))
    return B(o,t) if o else t

def compress(t):
    ps=[]
    while True:
        l,r=t;assert r is not None
        h,z=unchain(r)
        if l is None and z is not None:
            ps.append(h+1);t=z
        else:break
    o=ps.pop() if len(ps)%2 else 0
    if l is not None and l[1] is None: c=('A',o,compress((l[0],r)))
    elif z is None:
        c=('L',h,o) if l is None else ('C',h,o,compress(l))
    else:
        assert l is not None;c=('D',h+1,o,compress(l),compress(z))
    for j in range(len(ps)-2,-1,-2):c=('BB',ps[j],ps[j+1],c)
    return c

def forward(mu):
    nu,gaps=core(mu)
    if not nu:return chain(gaps[0],None)
    steps,boundary=encode(nu,gaps)
    return chain(gaps[0],expand(path_to_compressed(steps,boundary)))

def inverse(t):
    l,z=unchain(t)
    if z is None:return 'UD'*l
    steps,boundary=compressed_to_path(compress(z))
    nu,gaps=decode(steps,boundary);gaps[0]=l
    return ''.join('UD'*gaps[i]+c for i,c in enumerate(nu))+'UD'*gaps[-1]

def permutation(mu):
    n=len(mu)//2; up=dn=0; peaks=[]
    for i,c in enumerate(mu):
        if c=='U':
            up+=1
            if mu[i+1:i+2]=='D':peaks.append((dn+1,up))
        else: dn+=1
    a=[0]*n
    for p,q in peaks:a[p-1]=q
    avail=iter(sorted(set(range(1,n+1))-{q for _,q in peaks}))
    return [v or next(avail) for v in a]

def stats(t):
    if t is None:return 0,0
    l,r=t;a,b=stats(l);c,d=stats(r)
    return a+c+1,b+d+(r is not None)

@lru_cache(None)
def paths(n):
    if not n:return ('',)
    return tuple('U'+x+'D'+y for i in range(n) for x in paths(i) for y in paths(n-1-i))

def choose(n,k):return comb(n,k) if 0<=k<=n else 0

def test(max_n=9):
    for n in range(max_n+1):
        seen=set();right=Counter();ordinary=Counter()
        for mu in paths(n):
            t=forward(mu);assert inverse(t)==mu,(mu,t,inverse(t))
            assert t not in seen;seen.add(t)
            s=permutation(mu)
            b=sum(y-x>=2 for x,y in zip(s,s[1:]))
            rb=b+(bool(s) and s[0]>1)
            size,k=stats(t);assert (size,k)==(n,rb),(mu,s,t,rb,k)
            assert b==k-(t is not None and t[1] is not None),(mu,s,b,k,t)
            right[k]+=1;ordinary[b]+=1
        for k in range(n+1):
            if n:assert n*right[k]==choose(n,k)*choose(n,k+1)
            if n>=2:assert (n-1)*ordinary[k]==2*choose(n-1,k)*choose(n,k+2)
        print(n,len(seen),dict(sorted(ordinary.items())))
if __name__=='__main__':test()

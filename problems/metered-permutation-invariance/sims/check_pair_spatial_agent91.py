#!/usr/bin/env python3
"""Literal independent projected backward test, including both count/hazard modes."""
import collections,itertools,os,re,subprocess,sys
WIDTH=int(sys.argv[2]) if len(sys.argv)>2 else 65520

def step(q,p,n,t):
    z=next((x for x in range(p,-1,-1) if x not in q),None)
    if z is None:return None
    return (q+(z,))[-t:]

def check(n,t,L,A,D,sgn,H,count=False):
    states=list(itertools.permutations(range(n),t))
    def proj(q):
        return tuple(q[i:i+2] if min(q[i:i+2])<L else tuple(sorted(q[i:i+2])) for i in range(0,t,2))
    ps={q:proj(q) for q in states};P=set(ps.values())
    out={q:collections.Counter(z for p in range(n) if (z:=step(q,p,n,t)) is not None) for q in states}
    out2={}
    for q in states:
        u=collections.Counter()
        for z,c in out[q].items():
            for v,d in out[z].items():u[ps[v]]+=c*d
        out2[q]=u
    w={():1}
    for _ in range(t+1):
        u=collections.Counter()
        for q,x in w.items():
            for p in range(n):
                z=step(q,p,n,t)
                if z is not None:u[z]+=x
        w=u
        if _==t-1:w0=w
    w1=w
    assert sum(w0.values())==(n+1-t)*(n+1)**(t-1)
    assert sum(w1.values())==(n-t)*(n+1)**t
    lo=min(-sgn*A,sgn*(D*t-A));hi=max(-sgn*A,sgn*(D*t-A))
    scale=WIDTH//2 if count else WIDTH//(hi-lo)
    f={p:-scale if count else sgn*(D*next(i for i in range(n) if i not in sum(p,()))-A)*scale for p in P}
    expected=[];prod=1
    for h in range(H+1):
        mn=min(f.values());mx=max(f.values());low=n*n*min(mn,0);high=n*n*max(mx,0);d=max(1,(high-low+WIDTH-2)//(WIDTH-1))
        certified=count and h>0 and -mn*prod*D**(2*h)<=scale*(D*n-A)**(2*h)
        z0=sum(x*f[ps[q]] for q,x in w0.items()) if not count else 'NA';z1=sum(x*f[ps[q]] for q,x in w1.items()) if not count else 'NA'
        expected.append((h,t+2*h,mn,mx,z0,z1,d,int(certified)))
        if h==H or (not count and (mn>0 or mx<0)) or certified:break
        raw={p:10**30 for p in P}
        for q in states:raw[ps[q]]=min(raw[ps[q]],sum(x*f[z] for z,x in out2[q].items()))
        f={p:x//d for p,x in raw.items()};prod*=d
    cmd=[sys.argv[1],str(n),str(t),str(A),str(D),str(sgn),str(H),str(L),'0','check']+(['count'] if count else [])
    res=subprocess.run(cmd,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'2'})
    actual=[tuple(int(x) if x!='NA' else x for x in re.findall(r'=(-?\d+|NA)',line)) for line in res.stdout.splitlines()]
    assert actual==expected,(cmd,actual,expected)
    assert f'states={len(P)} storage=' in res.stderr
    return len(P)*len(actual),len(states)*len(actual),len(actual)

cases=rows=literal=iters=0
for n in range(3,8):
    for t in range(2,n,2):
        for L in sorted({0,1,n//2,n}):
            for A,D,sgn,count in [(1,2,-1,False),(11,10,1,False),(2,3,1,True)]:
                r,l,h=check(n,t,L,A,D,sgn,8,count);rows+=r;literal+=l;iters+=h;cases+=1
print(f'PASS: {cases} cases, {iters} iterations, {rows} projected and {literal} literal state-iterations')

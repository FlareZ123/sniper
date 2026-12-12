#!/usr/bin/env python3
"""Independent literal full-queue oracle, including signed cyclic ratios."""
import collections,itertools,os,re,subprocess,sys,fractions
WIDTH=int(sys.argv[2]) if len(sys.argv)>2 else 65520

def step(q,p,n,t):
    z=next((x for x in range(p,-1,-1) if x not in q),None)
    if z is None:return None
    return (q+(z,))[-t:]

def check(n,sizes,A,D,sgn,H,count=0,cycle=0):
    t=sum(sizes);states=list(itertools.permutations(range(n),t));B=len(sizes)
    def proj(q,oldest):
        ret=[];pos=0
        for i in range(B):
            b=sizes[(oldest+i)%B];x=q[pos:pos+b];pos+=b
            ret.append(tuple(sorted(x)))
        return tuple(ret)
    ps=[{q:proj(q,oldest) for q in states} for oldest in range(B)];P=[set(p.values()) for p in ps]
    out={q:collections.Counter(z for p in range(n) if (z:=step(q,p,n,t)) is not None) for q in states}
    trans={1:out}
    for b in range(2,max(sizes)+1):
        trans[b]={}
        for q in states:
            u=collections.Counter()
            for z,c in trans[b-1][q].items():
                for v,d in out[z].items():u[v]+=c*d
            trans[b][q]=u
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
    f={p:count*scale if count else sgn*(D*next(i for i in range(n) if i not in sum(p,()))-A)*scale for p in P[0]}
    expected=[];prod=1;cycprod=1;h=0;slot=B-1;prev=f.copy()
    while h<=H:
        old=(slot+1)%B;b=sizes[slot];mn=min(f.values());mx=max(f.values());rate=n**b;low=rate*min(mn,0);high=rate*max(mx,0);d=max(1,(high-low+WIDTH-2)//(WIDTH-1))
        certified=not cycle and count and h>0 and (-mn*prod*D**h<=scale*(D*n-A)**h if count<0 else mn*prod*D**h>=scale*(D*n-A)**h)
        cyc_cert=False;rat=fractions.Fraction(0,1)
        if cycle and h and h%t==0:
            rat=(min if count>0 else max)(fractions.Fraction(f[p],prev[p]) for p in f)
            cyc_cert=cycprod*rat*D**t>=(D*n-A)**t if count>0 else cycprod*rat*D**t<=(D*n-A)**t
            prev=f.copy();cycprod=1
        z0=sum(x*f[ps[old][q]] for q,x in w0.items());z1=sum(x*f[ps[old][q]] for q,x in w1.items())
        expected.append((h,t+h,mn,mx,z0,z1,d,int(bool(certified)),rat,int(cyc_cert)))
        if h+b>H or (not count and (mn>0 or mx<0)) or certified or cyc_cert:break
        raw={p:10**30 for p in P[slot]}
        for q in states:raw[ps[slot][q]]=min(raw[ps[slot][q]],sum(x*f[ps[old][z]] for z,x in trans[b][q].items()))
        f={p:x//d for p,x in raw.items()};prod*=d;cycprod*=d;h+=b;slot=(slot-1)%B
    cmd=[sys.argv[1],str(n),str(A),str(D),str(sgn),str(H),'0',str(count),str(cycle),*map(str,sizes)]
    res=subprocess.run(cmd,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'2','MASS':'1','DOT1':'1','CHECK':'1'})
    actual=[]
    for line in res.stdout.splitlines():
        # Parse named fields rather than their position, also permits intermediate dots.
        fields=dict(re.findall(r'(\w+)=(-?\d+|NA)',line))
        nums=[int(fields[k]) for k in ('h','m','min','max','dot0','dot1','divisor','block_cert','ratio_num','ratio_den','cyc_cert')]
        actual.append((*nums[:8],fractions.Fraction(*nums[8:10]),nums[10]))
    assert actual==expected,(cmd,actual,expected)
    assert f'states={len(P[0])}' in res.stderr
    return len(P[0])*len(actual),len(states)*len(actual),len(actual)

cases=rows=literal=iters=0
for n in range(3,8):
    for sizes in [(1,),(2,),(3,),(4,),(1,2),(2,1),(3,1),(1,3),(2,2),(2,3),(3,2),(4,1),(1,4),(3,3),(2,2,1),(4,2)]:
        if sum(sizes)>=n:continue
        for A,D,sgn,count,cycle in [(1,2,-1,0,0),(11,10,1,0,0),(2,3,1,-1,1),(2,3,1,1,1)]:
            x,y,h=check(n,sizes,A,D,sgn,12,count,cycle);rows+=x;literal+=y;iters+=h;cases+=1
print(f'PASS: {cases} cases, {iters} iterations, {rows} projected and {literal} literal state-iterations')

#!/usr/bin/env python3
"""Independent literal full-queue forward recurrence; check every output summary.
No pair ranks, deletion correction, or cyclic physical slots used here.
"""
import collections, itertools, math, os, re, subprocess, sys
CAP=(1<<30)-1
BITS=int(sys.argv[2]) if len(sys.argv)>2 else 6
CODEMAX=(1<<BITS)-1

def step(q,p,n,t):
    z=next((x for x in range(p,-1,-1) if x not in q),None)
    if z is None: return None
    return (q+(z,))[-t:]

def check(n,t,A,D,sgn,H):
    states=list(itertools.permutations(range(n),t))
    out={q:collections.Counter(z for p in range(n) if (z:=step(q,p,n,t)) is not None) for q in states}
    def apply(v):
        u=dict.fromkeys(states,0)
        for q,x in v.items():
            for z,c in out[q].items():u[z]+=x*c
        return u
    w={():1}
    for _ in range(t):
        u=collections.Counter()
        for q,x in w.items():
            for p in range(n):
                z=step(q,p,n,t)
                if z is not None:u[z]+=x
        w=u
    w1=apply(w)
    assert sum(w.values())==(n+1-t)*(n+1)**(t-1)
    assert sum(w1.values())==(n-t)*(n+1)**t
    groups=collections.defaultdict(list)
    for q in states:groups[tuple(tuple(sorted(q[i:i+2])) for i in range(0,t,2))].append(q)
    assert all(len(qs)==2**(t//2) for qs in groups.values())
    def quant(v):
        for qs in groups.values():
            lo=min(v[q] for q in qs);hi=max(v[q] for q in qs)
            d=max(1,(hi-lo+CODEMAX-1)//CODEMAX)
            for q in qs:v[q]=lo+d*((v[q]-lo)//d)
        return v
    J=max(apply(apply(dict.fromkeys(states,1))).values())
    bound=(D*n-A)*math.factorial(t)+D*(n-t)*math.factorial(t+1)
    d=max(1,(bound+CAP-1)//CAP)
    v=quant({q:sgn*((D*n-A)*w[q]-D*w1[q])//d for q in states})
    expected=[]
    for h in range(H+1):
        lo=min(v.values());hi=max(v.values());s0=sum(v.values());s1=sum(v[q]*sum(out[q].values()) for q in states)
        expected.append((h,t+2*h,lo,hi,s0,s1))
        if h==H or (lo>=0 and s0>0) or hi<0:break
        E=max(abs(lo),abs(hi));scale=1
        if E==0:break
        while 2*E*scale<=CAP:scale*=2
        v=quant({q:scale*x//J for q,x in apply(apply(v)).items()})
    cmd=[sys.argv[1],str(n),str(t),str(A),str(D),str(sgn),str(H),'check']
    res=subprocess.run(cmd,check=True,capture_output=True,text=True,env={**os.environ,'OMP_NUM_THREADS':'2'})
    actual=[tuple(int(x) for x in re.findall(r'=(-?\d+)',line)) for line in res.stdout.replace('\\n','\n').splitlines()]
    assert actual==expected,(cmd,actual,expected)
    assert f'column sum {J}; literal PASS' in res.stderr
    return len(states)*len(actual),len(actual)

cases=0;rows=0;iters=0
for n in range(3,8):
    for t in range(2,n,2):
        for A,D in [(1,2),(11,10),(2*t+1,3)]:
            for sgn in [-1,1]:
                r,h=check(n,t,A,D,sgn,12);rows+=r;iters+=h;cases+=1
print(f'PASS: {cases} cases, {iters} iterations, {rows} literal state-iterations')

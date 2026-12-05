"""Exact rank-five deep-hole orbit census; no third-party dependencies.

Run python rank5_deep_holes_agent47.py p e s for q=p**e and generator step s=1,2.
Finite arithmetic uses the first monic polynomial for which X has order p**(5e)-1.
"""
from collections import Counter
import sys

def field(p,n):
    N=p**n; order=N-1
    if p==2:
        add=lambda a,b:a^b
        neg=lambda a:a
    else:
        digs=[tuple((x//p**i)%p for i in range(n)) for x in range(N)]
        def add(a,b): return sum(((x+y)%p)*p**i for i,(x,y) in enumerate(zip(digs[a],digs[b])))
        def neg(a): return sum((-x%p)*p**i for i,x in enumerate(digs[a]))
    for f in range(1,N):
        if f%p==0: continue
        exp=[]; log=[-1]*N; x=1
        for i in range(order):
            if not x or log[x]>=0: break
            log[x]=i; exp.append(x)
            top=x//(N//p); x=x*p%N
            if top:
                red=f if p==2 else sum((-top*(f//p**i)%p)*p**i for i in range(n))
                x=add(x,red)
        if len(exp)==order and x==1: break
    else: raise ValueError('primitive polynomial')
    def mul(a,b): return exp[(log[a]+log[b])%order] if a and b else 0
    def power(a,b): return exp[log[a]*b%order] if a else int(b==0)
    return N,add,neg,mul,power,exp,log,f

def run(p,e,s):
    q=p**e;Q,add,neg,mul,pow,exp,log,f=field(p,e*5);h=(Q-1)//(q-1);sig=q**s
    norm=lambda a:pow(a,h)
    H=[exp[(q-1)*i] for i in range(h)]
    D=set()
    for a in exp[:h]:
        tr=0
        for i in range(5):tr=add(tr,pow(a,q**i))
        if tr==0:D.add(pow(a,sig-1))
    Dn=(q**4-1)//(q-1); assert len(D)==Dn
    reps=exp[:q-1]
    hist=[[0]*Q for _ in range(q-1)]
    Vcnt=[0]*Q;Ucnt=[0]*Q
    C=set()
    for a in H:
        aS=pow(a,sig); aaS=mul(a,aS)
        for w in D:
            U=mul(aS,add(1,w)); V=neg(mul(aaS,w))
            C.add((U,V))
    assert len(C)*(q+1)==len(H)*len(D)
    for U,V in C:
        Ucnt[U]+=q+1;Vcnt[V]+=q+1
        for i,t in enumerate(reps):hist[i][add(mul(U,t),V)]+=q+1
    assert all(x%(q+1)==0 for row in [Ucnt,Vcnt,*hist] for x in row)
    expected={(0,0)}
    for z in range(1,Q):
        if norm(z)!=norm(neg(1)):expected.add((0,z))
    expected_h={}
    for t in reps:
        z=mul(t,pow(t,sig))
        if norm(t)!=1:expected_h.setdefault(norm(t),set()).add(z)
    Ns=[]
    for k in reps:
        N=norm(k); c=add(1,N)
        if not c or not add(mul(N,N),add(N,1)):continue
        t=mul(neg(c),pow(k,-1)); z=mul(N,pow(k,-sig-1))
        u=next(x for x in reps if norm(x)==norm(t))
        z=mul(z,pow(mul(u,pow(t,-1)),sig+1))
        expected_h.setdefault(norm(t),set()).add(z)
        Ns.append(N)
    assert sum(map(len,expected_h.values()))==q-2+len(Ns)
    for t in reps:
        for z in expected_h.get(norm(t),set()):expected.add((t,z))
    actual={(0,z) for z,v in enumerate(Vcnt) if v==0}
    actual.update((t,z) for t,row in zip(reps,hist) for z,v in enumerate(row) if v==0)
    assert {z for z,v in enumerate(Ucnt) if v==0}=={0},'unexpected c2=0 holes'
    assert actual==expected,('missing',expected-actual,'unexpected',actual-expected)
    rank1=(q**4-1)//(q-1)
    for t,row in zip(reps,hist):
        z=mul(t,pow(t,sig))
        if norm(t)==1: assert row[z]==(q+1)*rank1
    spectrum=Counter(x//(q+1) for x in Vcnt+Ucnt)
    spectrum[0]+=1
    for row in hist:
        for m,num in Counter(row).items():spectrum[m//(q+1)]+=h*num
    assert sum(spectrum.values())==Q*Q+Q+1
    print('q,s,modulus,projective tags,holes,extra LP2 orbits:',q,s,f,Q*Q+Q+1,spectrum[0],len(Ns),flush=True)
    assert spectrum[0]==3+(2*(q-2)+len(Ns))*h
    print('exact incidence histogram:',dict(sorted(spectrum.items())),flush=True)
    return spectrum

if __name__=='__main__': run(*map(int,sys.argv[1:]))

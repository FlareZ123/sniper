"""Independent literal queue enumeration, exact signed one-step oracle."""
import itertools, subprocess, random, os, sys
exe=sys.argv[1] if len(sys.argv)>1 else './runs38'
def project(q,L,K,A,kt,ky,q0,Q):
    vis=sorted((x,a) for a,x in enumerate(q) if x<L)
    ages=sorted(a for x,a in vis);m=sum(1<<x for x,a in vis);s=sum(1<<a for a in ages);b=len(vis)
    actual=[ages.index(a) for x,a in vis];remain=set(range(b));perm=0
    for j,a in enumerate(actual):
        x=a if j<K or a<A else max(remain)
        remain.remove(x);perm|=x<<(4*j)
    tail=[x for x in q if x>=L];h=len(tail);qt=max(q0,Q-(L-b))
    runs=[min(qt,sum(z not in tail for z in range(L,x))) for x in tail]
    l=min(kt,h);r=max(l,h-ky);runs[l:r]=sorted(runs[l:r]);code=sum(x<<(4*j) for j,x in enumerate(runs))
    return (len(q),m,s,perm,code)
def case(n,t,L,K,A,kt,ky,q0,Q):
    args=[exe,*map(str,(n,t,L,K,A,kt,ky,q0,Q,1,1,2,-1))]
    text=subprocess.check_output(args,stderr=subprocess.DEVNULL,text=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
    d=[{},{}]
    for line in text.splitlines():
        st,p,m,s,v,r,z=map(int,line.split());key=(p,m,s,v,r);assert key not in d[st];d[st][key]=z
    expected={};nc=0
    for p in range(t+1):
        for q in itertools.permutations(range(n),p):
            key=project(q,L,K,A,kt,ky,q0,Q);vac=set(range(n))-set(q);row=0
            for x in range(n):
                available=[y for y in vac if y<=x]
                if available:
                    nxt=q+(max(available),)
                    if len(nxt)>t:nxt=nxt[1:]
                    row+=d[0][project(nxt,L,K,A,kt,ky,q0,Q)]
            expected[key]=min(expected.get(key,10**9),row);nc+=1
    assert set(d[0])==set(d[1])==set(expected),(args,len(d[0]),len(expected))
    for k,v in expected.items():
        assert d[1][k]==v,(args,k,d[1][k],v)
    return len(expected),nc
rng=random.Random(384208);cases=[]
for n in range(2,7):
  for t in range(1,n):
    for L in range(n+1):
      for _ in range(4):
        K=rng.randrange(0,4);A=rng.randrange(0,3);kt=rng.randrange(0,3);ky=rng.randrange(0,3);q0=rng.randrange(0,3);Q=rng.randrange(0,5)
        cases.append((n,t,L,K,A,kt,ky,q0,Q))
S=C=0
for i,args in enumerate(cases):
    s,c=case(*args);S+=s;C+=c
print('PASS',len(cases),'cases',S,'projected rows',C,'literal queues')

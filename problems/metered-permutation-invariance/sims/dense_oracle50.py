#!/usr/bin/env python3
import itertools as it, math, os, random, subprocess, sys

def detail(m,k0,B,k1):
    b=m.bit_count()
    return max(min(k0,b),min(b,(m&((1<<B)-1)).bit_count()+k1))
def state(q,L,k0,B,k1):
    vis=sorted((x,i) for i,x in enumerate(q) if x<L)
    m=sum(1<<x for x,i in vis); s=sum(1<<i for x,i in vis)
    return len(q),m.bit_count(),s,m,tuple(i for x,i in vis[:detail(m,k0,B,k1)])
def states(n,t,L,k0,B,k1):
    for p in range(t+1):
        for b in range(max(0,p-(n-L)),min(p,L)+1):
            for s in range(1<<p):
                if s.bit_count()!=b:continue
                ages=[i for i in range(p) if s>>i&1]
                for m in range(1<<L):
                    if m.bit_count()!=b:continue
                    for pref in it.permutations(ages,detail(m,k0,B,k1)):
                        yield p,b,s,m,pref

def check(n,t,L,k0,B,k1,sign,A,D):
    params=(n,t,L,k0,B,k1,sign,A,D,1)
    out=subprocess.check_output([os.path.join(os.path.dirname(__file__),'dense50_oracle'),*map(str,params)],env={**os.environ,'OMP_NUM_THREADS':'1'},text=True).splitlines()
    init,rnd,got=[list(map(int,l.split())) for l in out[1:]]
    ss=list(states(n,t,L,k0,B,k1)); idx={q:i for i,q in enumerate(ss)}
    assert len(ss)==len(idx)==len(init)==len(rnd)==len(got),params
    scale=10**9//max(1,A,abs(A-D*t))
    init2=[10**20]*len(ss); got2=[10**20]*len(ss)
    literal=0
    for p in range(t+1):
        for q in it.permutations(range(n),p):
            k=idx[state(q,L,k0,B,k1)]; vacant=sorted(set(range(n))-set(q)); literal+=1
            R=vacant[0]; init2[k]=min(init2[k],scale*sign*(A-D*R))
            val=0
            for j,y in enumerate(vacant):
                w=(vacant[j+1] if j+1<len(vacant) else n)-y
                target=q[1:]+(y,) if p==t else q+(y,)
                val+=w*rnd[idx[state(target,L,k0,B,k1)]]
            got2[k]=min(got2[k],val//n)
    if init!=init2 or got!=got2:
        print(params); print('init',[(ss[i],a,b) for i,(a,b) in enumerate(zip(init,init2)) if a!=b][:10]); print('step',[(ss[i],a,b) for i,(a,b) in enumerate(zip(got,got2)) if a!=b][:10]);raise AssertionError
    return len(ss),literal

if __name__=='__main__':
    rng=random.Random(5004208); tot=lit=0; cases=[]
    for n in range(3,10):
      for t in range(1,min(4,n-2)+1):
        for L in range(1,min(n-1,5)+1):
          for _ in range(4):
            k0=rng.randrange(t+1);B=rng.randrange(L+1);k1=rng.randrange(t+1);sign=rng.choice([-1,1]);A=rng.randrange(1,99);D=rng.randrange(1,99)
            cases.append((n,t,L,k0,B,k1,sign,A,D))
    for i,params in enumerate(cases):
      a,b=check(*params);tot+=a;lit+=b
      if i%50==49: print(f'{i+1}/{len(cases)} states {tot}, literal {lit}',flush=True)
    print(f'PASS {len(cases)} cases, {tot} projected states, {lit} literal queues')

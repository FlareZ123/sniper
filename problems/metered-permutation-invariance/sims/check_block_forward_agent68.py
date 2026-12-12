#!/usr/bin/env python3
"""Independent literal forward signed-ratio transfer and local encoding checks."""
import itertools as it
import math,os,subprocess,sys
from collections import defaultdict
BOUND=2**30-1

def check(n,t,r,sign,a,b,H,cap,exe):
    queues=list(it.permutations(range(n),t));N=len(queues);full=set(range(n))
    def pref(q):
        occ=set();w=1
        for y in q:
            w*=sum(1 for x in range(n) if max((z for z in full-occ if z<=x),default=-1)==y);occ.add(y)
        return w
    w={q:pref(q) for q in queues};mass=sum(w.values());assert mass==(n+1-t)*(n+1)**(t-1)
    links={q:[q[1:]+(y,) for x in range(n) for y in [max((z for z in full-set(q) if z<=x),default=-1)] if y>=0] for q in queues}
    def forward(f):
        g=dict.fromkeys(queues,0)
        for q,v in f.items():
            for z in links[q]:g[z]+=v
        return g
    v=forward(w);f={q:sign*(b*v[q]-(b*n-a)*w[q]) for q in queues};initialSum=sum(f.values());assert initialSum==sign*(b*(n-t)*(n+1)**t-(b*n-a)*mass)
    D=n*(n-t+1);bound0=(b*D+abs(b*n-a))*math.factorial(t);D0=max(1,(bound0+BOUND-1)//BOUND)
    env=dict(os.environ,OMP_NUM_THREADS='1');env.pop('MAPFILE',None)
    lines=subprocess.check_output([exe,*map(str,(n,t,r,sign,a,b,H,0))],env=env,text=True,stderr=subprocess.DEVNULL).splitlines()
    count=0
    for h in range(H+1):
        s=1
        if h==0:
            div=D0
            while s<=BOUND*D0//(2*max(1,bound0)):s*=2
        else:
            div=D
            A=max(1,max(map(abs,f.values())))
            while s<=BOUND//(2*A):s*=2
            f=forward(f)
        z={q:s*f[q]//div for q in queues}
        p=defaultdict(list);key=lambda q:tuple(q[(j-h-1)%t] for j in range(r))
        for q in queues:p[key(q)].append(z[q])
        mins={q:min(v) for q,v in p.items()};step={q:max(1,(max(v)-min(v)+cap-1)//cap) for q,v in p.items()}
        f={q:mins[key(q)]+step[key(q)]*((z[q]-mins[key(q)])//step[key(q)]) for q in queues}
        mn=min(z.values());mx=max(z.values());qmn=min(f.values());qmx=max(f.values());dot=sum(z.values());M=mass if h==0 else 0;IS=initialSum if h==0 else 0
        expected=f'h={h} p={h%t} min={mn} max={mx} qmin={qmn} qmax={qmx} scale={s} divisor={div} maxstep={max(step.values())} dot={dot} mass={M} massNew={M} initialSum={IS} states={N} blocks={len(p)}'
        assert lines[count].startswith(expected+' seconds='),(lines[count],expected,n,t,r,sign,a,b,h)
        count+=1
        if mn>0:break
    assert lines[count]==f'{"POSITIVE" if mn>0 else "NO_CERTIFICATE"} H={count-1}'
    return N*count,count

def main():
    exe=sys.argv[1];cap=int(sys.argv[2]);rows=steps=cases=0
    for n in range(4,8):
        for t in range(3,min(5,n-1)+1):
            for r in range(2,t):
                for sign,a,b in [(-1,2,3),(1,3,2)]:
                    R,S=check(n,t,r,sign,a,b,7,cap,exe);rows+=R;steps+=S;cases+=1
    print('ALL PASS',cases,'cases',steps,'steps',rows,'forward-state steps')
if __name__=='__main__':main()

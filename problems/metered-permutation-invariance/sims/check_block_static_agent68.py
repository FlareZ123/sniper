#!/usr/bin/env python3
"""Independent literal preference enumeration, local block encoding, prefix mass."""
import itertools as it
import os,subprocess,sys
from collections import defaultdict
BOUND=2**30-1

def run(n,t,r,sign,a,c,H,cap,exe):
    queues=list(it.permutations(range(n),t));N=len(queues)
    Qset=set(queues);full=set(range(n));
    f={q:sign*(a-c*min(full-set(q))) for q in queues}
    # Independent chronology: rotate actual queue, not physical slot ranks.
    links={q:[q[1:]+(max((y for y in full-set(q) if y<=x),default=-1),) for x in range(n)] for q in queues}
    def prefix(q):
        w=1;occ=set()
        for y in q:
            w*=sum(1 for x in range(n) if max((z for z in full-occ if z<=x),default=-1)==y)
            occ.add(y)
        return w
    weights={q:prefix(q) for q in queues};mass=sum(weights.values());assert mass==(n+1-t)*(n+1)**(t-1)
    env=dict(os.environ,OMP_NUM_THREADS='2');env.pop('MAPFILE',None)
    lines=subprocess.check_output([exe,*map(str,(n,t,r,sign,a,c,H,1))],env=env,text=True,stderr=subprocess.DEVNULL).splitlines()
    count=0
    for h in range(1,H+1):
        A=max(1,max(map(abs,f.values())));s=1
        while 2*s*A<=BOUND:s*=2
        z={q:s*sum(f[v] for v in links[q] if v[-1]>=0)//n for q in queues}
        p=defaultdict(list)
        key=lambda q:tuple(q[(j+h)%t] for j in range(r))
        for q in queues:p[key(q)].append(z[q])
        mins={q:min(v) for q,v in p.items()};step={q:max(1,(max(v)-min(v)+cap-1)//cap) for q,v in p.items()}
        f={q:mins[key(q)]+step[key(q)]*((z[q]-mins[key(q)])//step[key(q)]) for q in queues}
        mn=min(z.values());mx=max(z.values());qmn=min(f.values());qmx=max(f.values());dot=sum(weights[q]*z[q] for q in queues)
        expected=f'h={h} p={(-h)%t} min={mn} max={mx} qmin={qmn} qmax={qmx} scale={s} maxstep={max(step.values())} dot={dot} mass={mass} states={N} blocks={len(p)}'
        assert lines[count].startswith(expected+' seconds='),(lines[count],expected,n,t,r,sign,a,c,H)
        count+=1
        if mn>0:break
    assert lines[count]==f'{"POSITIVE" if mn>0 else "NO_CERTIFICATE"} H={count}'
    return N*count,count

def main():
    exe=sys.argv[1];cap=int(sys.argv[2]);rows=steps=cases=0
    for n in range(4,8):
        for t in range(3,min(5,n-1)+1):
            for r in range(2,t):
                for sign,a,c in [(-1,2,3),(1,3,2)]:
                    R,S=run(n,t,r,sign,a,c,7,cap,exe);rows+=R;steps+=S;cases+=1
    print('ALL PASS',cases,'cases',steps,'steps',rows,'full-state steps')
if __name__=='__main__':main()

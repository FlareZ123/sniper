#!/usr/bin/env python3
"""Literal preference enumeration, exact common-completion minima, every row."""
import itertools as it
import os,subprocess,sys
from collections import defaultdict

def abstract(caps,p):
    if not p:yield ();return
    for x,c in enumerate(caps):
        if c:
            for q in abstract(caps[:x]+(c-1,)+caps[x+1:],p-1):yield (x,)+q
    for q in abstract(caps,p-1):yield (len(caps),)+q

def run(n,t,caps,sign,a,b,H,cap,exe):
    L=sum(caps);groups=tuple(g for g,k in enumerate(caps) for _ in range(k))+(len(caps),)*(n-L)
    queues=[list(it.permutations(range(n),p)) for p in range(t+1)]
    absq=[list(abstract(caps,p)) for p in range(t+1)]
    proj={q:tuple(groups[x] for x in q) for layer in queues for q in layer}
    valid=[set(proj[q] for q in layer) for layer in queues]
    full=set(range(n));edges={}
    for layer in queues:
        for q in layer:
            vacant=full-set(q);edges[q]=[]
            for x in range(n):
                y=max((z for z in vacant if z<=x),default=-1)
                if y>=0:edges[q].append((q[1:] if len(q)==t else q)+(y,))
    scale=cap//max(1,a,abs(a-b*t));f={}
    for layer in queues:
        for q in layer:
            P=proj[q];z=scale*sign*(a-b*min(full-set(q)));f[P]=min(f.get(P,z),z)
    env=dict(os.environ,OMP_NUM_THREADS='2')
    lines=subprocess.check_output([exe,*map(str,(n,t,sign,a,b,H,*caps))],env=env,text=True,stderr=subprocess.DEVNULL).splitlines()
    count=rows=0
    for h in range(0,H,2):
        odd=sum(f[proj[q]] for q in edges[()]);D=max(1,(n*n*max(map(abs,f.values()))+cap-1)//cap)
        nxt={}
        # Compute T(f o pi) literally, then T again before minimizing.
        one={q:sum(f[proj[z]] for z in edges[q]) for layer in queues for q in layer}
        for layer in queues:
            for q in layer:
                P=proj[q];z=sum(one[v] for v in edges[q])//D;nxt[P]=min(nxt.get(P,z),z)
        mn=min(nxt.values());fm=min(nxt[q] for q in valid[t]);mx=max(map(abs,nxt.values()))
        assert lines[count]==f'h={h+1} emptyRaw={odd}',(lines[count],n,t,L,sign,a,b,H)
        count+=1
        expect=f'h={h+2} min={mn} fullmin={fm} empty={nxt[()]} div={D} absmax={mx} visited={sum(map(len,absq))} valid={sum(map(len,valid))}'
        assert lines[count].startswith(expect+' seconds='),(lines[count],expect,n,t,L,sign,a,b,H)
        count+=1
        for k,states in enumerate(absq):
            expect='rows '+str(k)+' '+' '.join(str(nxt.get(q,0)) for q in states)
            assert lines[count]==expect,(n,t,L,k,h,lines[count][:200],expect[:200])
            count+=1;rows+=len(states)
        f=nxt
        if mn>0:break
    assert lines[count]==f'{"POSITIVE" if mn>0 else "NO_CERTIFICATE"} H={h+2}'
    return rows,(h+2)//2

def main():
    exe=sys.argv[1];cap=int(sys.argv[2]);rows=steps=cases=0
    for n in range(3,8):
        for t in range(2,min(5,n-1)+1):
            choices=[]
            for L in range(1,n+1):
                choices.append((1,)*L)
                if L>=2:choices.extend(((2,)+(1,)*(L-2),(1,)*(L-2)+(2,)))
                if L>=3:choices.extend(((3,)+(1,)*(L-3),(1,)*(L-3)+(3,)))
                if L>=4:choices.append((2,2)+(1,)*(L-4))
            for caps in sorted(set(choices)):
                for sign,a,b in [(1,3,2),(-1,2,3)]:
                    R,S=run(n,t,caps,sign,a,b,8,cap,exe);rows+=R;steps+=S;cases+=1
    print('ALL PASS',cases,'cases',steps,'two-step iterations',rows,'exact projected row checks')
if __name__=='__main__':main()

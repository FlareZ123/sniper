#!/usr/bin/env python3
"""Independent literal-queue oracle, including dense/saturated tails."""
import itertools as it
import subprocess, sys, os, random
from functools import lru_cache
CAP=32760
EXE=sys.argv[1] if len(sys.argv)>1 else '/tmp/a60/dense_tail60oracle'

def check(n,t,L,K0,B,K1,board,KT,sign,A,D):
    G=n-L
    @lru_cache(None)
    def type_order(h):
        k=min(KT,h); low=(1<<k)-1
        keys={}
        for m in range(1<<h):
            if h==G and m!=(1<<h)-1: continue
            key=(m&low,(m&~low).bit_count())
            if key not in keys:keys[key]=len(keys)
        return keys
    @lru_cache(None)
    def project(q):
        p=len(q)
        vis=[(i,x) for i,x in enumerate(q) if x<L]
        tail=[x for x in q if x>=L]
        S=sum(1<<i for i,x in vis); M=sum(1<<x for i,x in vis)
        b=len(vis); k=max(min(K0,b),min(b,(M&((1<<B)-1)).bit_count()+K1))
        rank={i:j for j,(i,x) in enumerate(vis)}
        avail=set(range(b)); code=0
        for j,(i,x) in enumerate(sorted(vis,key=lambda v:v[1])):
            a=rank[i]; threshold=b if j<k else min(b,board[min(j,len(board)-1)])
            if a>=threshold:a=max(avail)
            assert a in avail
            avail.remove(a);code|=a<<(4*j)
        r=0; occupied=set(tail)
        while L+r in occupied:r+=1
        lead=sum(1<<i for i,x in enumerate(tail) if x<L+r)
        h=len(tail); low=(1<<min(KT,h))-1
        typeid=type_order(h)[lead&low,(lead&~low).bit_count()]
        return p,S,M,code,typeid
    queues=[q for p in range(t+1) for q in it.permutations(range(n),p)]
    groups={}
    for q in queues:groups.setdefault(project(q),[]).append(q)
    keys=sorted(groups); ids={key:i for i,key in enumerate(keys)}
    out=subprocess.check_output([EXE,*map(str,[n,t,L,K0,B,K1,','.join(map(str,board)),KT,sign,A,D,1])],text=True,env={**os.environ,'OMP_NUM_THREADS':'1'})
    header,ini,rnd,got=out.splitlines(); ini=list(map(int,ini.split()));rnd=list(map(int,rnd.split()));got=list(map(int,got.split()))
    assert len(ini)==len(keys)==len(rnd)==len(got),(n,t,L,KT,len(keys),header)
    scale=max(1,A,abs(A-D*t))
    want_init=[];want=[]
    for key in keys:
        opts=[];zs=[]
        for q in groups[key]:
            occupied=set(q);vac=[x for x in range(n) if x not in occupied]
            zs.append(CAP*sign*(A-D*vac[0])//scale)
            z=0
            # Literal predecessor rule: choose largest vacant <= preference.
            for preference in range(n):
                allowed=[x for x in vac if x<=preference]
                if not allowed:continue
                x=max(allowed);nextq=(q[1:] if len(q)==t else q)+(x,)
                z+=rnd[ids[project(nextq)]]
            opts.append(z//n)
        want_init.append(min(zs));want.append(min(opts))
    assert ini==want_init,('init',n,t,L,K0,B,K1,board,KT,sign,next((i,x,y,keys[i]) for i,(x,y) in enumerate(zip(ini,want_init)) if x!=y))
    assert got==want,('step',n,t,L,K0,B,K1,board,KT,sign,next((i,x,y,keys[i],groups[keys[i]][:5]) for i,(x,y) in enumerate(zip(got,want)) if x!=y))
    return len(keys),len(queues)

if __name__=='__main__':
    cases=states=literal=0
    for n in range(2,8):
        for t in range(1,min(n,5)):
            for L in range(1,n+1):
                configs=[(t,0,0,[0],0),(min(2,t),0,0,[1],1),(0,min(2,L),1,[min(2,t),1,0],min(2,t)),(0,0,0,[0],t)]
                for i,(K0,B,K1,board,KT) in enumerate(configs):
                    # Thresholds must not exceed t.
                    board=[min(t,x) for x in board]
                    sign=1 if (n+t+L+i)%2 else -1
                    s,l=check(n,t,L,K0,B,K1,board,KT,sign,3,2)
                    cases+=1;states+=s;literal+=l
    print(f'PASS cases={cases} projected_rows={states} literal_queues={literal}')

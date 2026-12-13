#!/usr/bin/env python3
"""Independent literal queue oracle for the mixed spatial/age projection.
No grouped transfer formula, rank recurrence, or tail polynomial is used.
"""
from itertools import permutations
from functools import lru_cache
from collections import defaultdict
from random import Random
import os, subprocess, sys
CAP=10**9
@lru_cache(None)
def physical(n,t):
    queues=[tuple(q) for p in range(t+1) for q in permutations(range(n),p)]
    succ={}
    for q in queues:
        holes=[x for x in range(n) if x not in q]
        # Enumerate preferences literally, retaining repetitions.
        ss=[]
        for a in range(n):
            eligible=[x for x in holes if x<=a]
            if eligible:
                x=max(eligible)
                ss.append(q[1:]+(x,) if len(q)==t else q+(x,))
        succ[q]=(holes[0],ss)
    return queues,succ

def cases(rng):
    for n in range(2,7):
        for t in range(1,n):
            for k in range(5):
                b=[];left=t
                while left:
                    j=rng.randint(1,min(2,left));b.append(j);left-=j
                c=[];left=rng.randrange(1,n+1)
                while left:
                    j=rng.randint(1,min(3,left));c.append(j);left-=j
                for cut in {0,len(c),rng.randrange(len(c)+1)}:
                    yield n,t,b,c,cut,rng.choice((-1,1)),rng.randrange(0,8),rng.randrange(0,8),rng.choice((None,rng.randrange(10**9)))
    for i in range(70):
        n=7;t=rng.randrange(1,n);b=[];left=t
        while left:
            j=rng.randint(1,min(2,left));b.append(j);left-=j
        c=[];left=rng.randrange(1,n+1)
        while left:
            j=rng.randint(1,min(3,left));c.append(j);left-=j
        yield n,t,b,c,rng.randrange(len(c)+1),rng.choice((-1,1)),rng.randrange(0,8),rng.randrange(0,8),rng.choice((None,rng.randrange(10**9)))

def check(exe,case):
    n,t,b,c,cut,s,A,D,seed=case; B=len(b);J=len(c);K=J+1
    cat=tuple(x for j,w in enumerate(c+[n-sum(c)]) for x in [j]*w)
    def proj(q,phase):
        slots=[(phase+k)%B for k in range(B) for _ in range(b[(phase+k)%B])]
        vals=[[] for _ in b]
        for i,x in zip(slots[t-len(q):],q):vals[i].append(cat[x])
        keys=[]
        for xs in vals:
            if not xs:keys.append(0)
            elif len(xs)==1:keys.append(xs[0])
            else:
                x,y=xs
                if x>y and y>=cut:x,y=y,x
                keys.append(x*K+y)
        return len(q),tuple(keys)
    queues,succ=physical(n,t)
    projections=[{q:proj(q,phase) for q in queues} for phase in range(B)]
    env=dict(os.environ,OMP_NUM_THREADS='1');env.pop('STOP',None);env.pop('CYCLE',None)
    if seed is not None:env['MIXED_TEST_SEED']=str(seed)
    else:env.pop('MIXED_TEST_SEED',None)
    args=[exe,str(n),str(s),str(A),str(D),'8','1','1',str(cut),','.join(map(str,c)),','.join(map(str,b))]
    result=subprocess.run(args,env=env,text=True,capture_output=True,check=True)
    blocks=[]
    for line in result.stdout.splitlines():
        if line.startswith('h='):
            stats={k:int(v) for k,v in (x.split('=') for x in line.split())};blocks.append((stats,{}))
        else:
            p,*row=line.split()[1:];p=int(p.split('=')[1]);table=blocks[-1][1]
            for x in row:
                k,z=x.split(':');key=(p,tuple(int(a) for a in k.split(',') if a));assert key not in table;table[key]=int(z)
    assert blocks
    num_rows=0;num_trans=0
    for k,(stats,table) in enumerate(blocks):
        phase=stats['phase'];mapping=projections[phase];keys=set(mapping.values());assert keys==set(table),(case,k,'keys',len(keys),len(table))
        if k==0:
            assert stats['h']==phase==0
            if seed is None:
                expected={};scale=CAP//max(1,A,abs(A-D*t))
                for q in queues:
                    z=scale*s*(A-D*succ[q][0]);key=mapping[q];expected[key]=min(expected.get(key,z),z)
                assert table==expected,(case,'init')
        else:
            prev,old=blocks[k-1];assert phase==(prev['phase']-1)%B;steps=b[phase];assert stats['h']==prev['h']+steps;assert stats['scale']==prev['scale']*prev['div']
            oldmap=projections[prev['phase']];f={q:old[oldmap[q]] for q in queues}
            for _ in range(steps):f={q:sum(f[u] for u in succ[q][1]) for q in queues}
            expected={}
            for q in queues:
                z=f[q]//prev['div'];key=mapping[q];expected[key]=min(expected.get(key,z),z)
            if expected!=table:
                key=next(x for x in keys if expected[x]!=table[x]);raise AssertionError((case,k,key,expected[key],table[key]))
            num_trans+=len(queues)*steps
        assert stats['min']==min(table.values()) and stats['max']==max(table.values());assert stats['empty']==table[mapping[()]];assert stats['one']==sum(table[mapping[q]] for q in succ[()][1]);num_rows+=len(table)
    return len(blocks),num_rows,num_trans

if __name__=='__main__':
    rng=Random(43122026);exe=sys.argv[1] if len(sys.argv)>1 else './mixed43dump';tot=[0]*3
    for i,case in enumerate(cases(rng),1):
        z=check(exe,case);tot=[a+b for a,b in zip(tot,z)]
    print(f'PASS cases={i} boundaries={tot[0]} projected_rows={tot[1]} literal_queue_steps={tot[2]}')

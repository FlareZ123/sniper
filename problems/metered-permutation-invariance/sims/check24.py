import itertools as it, subprocess, os, re, random, sys
from collections import defaultdict

def project(Q,n,t,L,o):
    p=len(Q); ages=[(o-p+j)%t for j in range(p)]
    a={x:y for x,y in zip(Q,ages)}; low=tuple(a.get(x,-1) for x in range(L)); R=0
    for x in range(L,n):
        if x not in a: break
        R |= 1<<a[x]
    return low,R

def step(Q,n,t):
    a=set(Q); holes=[x for x in range(n) if x not in a]
    for i,x in enumerate(holes):
        w=(holes[i+1] if i+1<len(holes) else n)-x
        yield w, (Q+(x,))[-t:]

def check(n,t,L,sgn,A,D,seed,H=5):
    env=os.environ.copy();env['OMP_NUM_THREADS']='1'
    if seed is not None: env['RUN24_TEST_SEED']=str(seed)
    out=subprocess.check_output([sys.argv[1] if len(sys.argv)>1 else './run24dump',str(n),str(t),str(L),str(sgn),str(A),str(D),str(H)],env=env,stderr=subprocess.DEVNULL,text=True).splitlines()
    Qs=[list(it.permutations(range(n),p)) for p in range(t+1)]
    projs=[[{Q:project(Q,n,t,L,o) for Q in q} for q in Qs] for o in range(t)]
    transitions=[[{Q:list(step(Q,n,t)) for Q in q} for q in Qs]][0]
    prev=None; count=0
    for h in range(H+1):
        fields=dict(re.findall(r'(\w+)=(-?\d+)',out[h*(t+2)])); phase=int(fields['phase']); div=int(fields['div']);
        assert phase==(-h)%t
        cur=[]
        for p in range(t+1):
            row={}; lines=out[h*(t+2)+p+1].split();assert lines[0]==f'p={p}'
            for x in lines[1:]:
                k,z=x.split(':');ls=list(map(int,k.split(',')));key=tuple(ls[:-1]),ls[-1];assert key not in row;row[key]=int(z)
            assert set(row)==set(projs[phase][p].values()),(n,t,L,p,len(row),len(set(projs[phase][p].values())))
            if prev is None:
                if seed is None:
                    S=int(fields['init']);
                    for Q,k in projs[phase][p].items():
                        R=next(x for x in range(n) if x not in Q);assert row[k]==S*sgn*(A-D*R)
            else:
                expected={}; op=(phase+1)%t; pp=min(t,p+1)
                for Q,k in projs[phase][p].items():
                    a=sum(w*prev[pp][projs[op][pp][X]] for w,X in transitions[p][Q])//olddiv
                    expected[k]=min(expected.get(k,a),a)
                assert row==expected,(n,t,L,p,h,next((k,row[k],expected[k]) for k in row if row[k]!=expected[k]))
                count+=len(row)
            cur.append(row)
        prev=cur;olddiv=div
    return count, sum(map(len,Qs))*H

if __name__=='__main__':
    rng=random.Random(241213); nc=nr=nq=0
    for n in range(3,9):
        for t in range(1,min(4,n-2)+1):
            for L in range(n-t-1):
                for s in [1,-1]:
                    for seed in [None,rng.randrange(1<<32)]:
                        r,q=check(n,t,L,s,3,2,seed);nc+=1;nr+=r;nq+=q
    print('PASS',nc,'cases,',nr,'signed projected rows,',nq,'literal queue steps')

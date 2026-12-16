#!/usr/bin/env python3
"""Independent exact one-step test of first-K-vacancy abstraction and C++ iteration."""
from collections import defaultdict
from itertools import permutations
from random import Random
import subprocess,sys

def project(q,n,k):
    ages={x:i for i,x in enumerate(q)}
    out=[]; vacancies=0
    for x in range(n):
        u=ages.get(x,-1);out.append(u);vacancies+=u<0
        if vacancies==k:return tuple(out)
    raise AssertionError('not enough vacancies')

def concrete(q,n,t,k,f):
    free=[x for x in range(n) if x not in q]
    result=0
    for i,y in enumerate(free):
        nxt=(q[1:] if len(q)==t else q)+(y,)
        d=(free[i+1] if i+1<len(free) else n)-y
        result+=d*f[project(nxt,n,k)]
    return result

def quotient(s,n,p,t,k,f):
    h=len(s)-1; holes=[i for i,x in enumerate(s) if x<0]; used=set(s)-{-1}
    hidden=set(range(p))-used; full=p==t; new=p-int(full)
    # new age is p-1 for full queue, p otherwise
    z=tuple(-1 if x<0 or (full and x==0) else x-int(full) for x in s)
    def trunc(x):
        return x[:[i for i,u in enumerate(x) if u<0][k-1]+1]
    high=f[trunc(z)]
    def row(extra,d):
        ss=z+extra
        scores=[]
        for y in holes:
            nxt=list(ss);nxt[y]=new
            scores.append(f[trunc(tuple(nxt))])
        return sum((holes[i+1]-holes[i])*scores[i] for i in range(k-1))+d*scores[-1]+(n-h-d)*high
    if full and 0 in used:
        return min(row((),d) for d in (1,len(hidden)+1))
    available=hidden-{0} if full else hidden
    return min(row(tuple(x-int(full) for x in ext)+(-1,),d)
               for r in range(len(available)+1) for ext in permutations(available,r)
               for d in ((r+1,len(hidden)+1) if full else (r+1,)))

def cases():
    rng=Random(620091); ct=rows=0
    for n in range(3,8):
        for t in range(1,n-1):
            for k in range(1,n-t):
                qs=[defaultdict(list) for _ in range(t+1)]
                for p in range(t+1):
                    for q in permutations(range(n),p):qs[p][project(q,n,k)].append(q)
                for p in range(t+1):
                    dst=min(p+1,t)
                    for repeat in range(4):
                        f={s:rng.randrange(-100,101) for s in qs[dst]}
                        for s,src in qs[p].items():
                            want=min(concrete(q,n,t,k,f) for q in src)
                            got=quotient(s,n,p,t,k,f)
                            assert want==got,(n,t,k,p,s,want,got)
                            rows+=1;ct+=len(src)
                if len(sys.argv)>1:
                    for sign in (-1,1):
                        a,b=3,4;cap=32763;sc=cap//max(a,abs(a-b*t));mx=0
                        f=[{s:sc*sign*(a-b*s.index(-1)) for s in q} for q in qs]
                        mx=max(abs(v) for ff in f for v in ff.values())
                        out=subprocess.run([sys.argv[1],str(n),str(t),str(k),'7',str(sign),str(a),str(b)],capture_output=True,check=True,text=True,env={'OMP_NUM_THREADS':'1'})
                        got=[tuple(map(int,l.split())) for l in out.stdout.splitlines()]
                        expected=[]
                        for step in range(1,8):
                            div=max(1,(n*mx+cap-1)//cap)
                            f=[{s:quotient(s,n,p,t,k,f[min(p+1,t)])//div for s in qs[p]} for p in range(t+1)]
                            mn=min(v for ff in f for v in ff.values());mx=max(abs(v) for ff in f for v in ff.values())
                            expected.append((step,mn,f[0][(-1,)*k],div,mx,min(f[t].values()),max(f[t].values())))
                            if mn>0 and step>=t:break
                        assert got==expected,(n,t,k,sign,got,expected)
    print('PASS',rows,'abstract signed rows,',ct,'concrete rows; C++' if len(sys.argv)>1 else 'no C++','iteration checks')
if __name__=='__main__':cases()

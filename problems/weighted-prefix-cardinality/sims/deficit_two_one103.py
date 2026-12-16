"""Exact rank-three singleton-a first-deficit-two multiplicity-one checker.
Run: python deficit_two_one103.py [c L [S [m [j [offset limit]]]]] [--summary]
No arguments runs all 212 cases. SciPy only proposes integer certificates.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, product
from math import comb, ceil
import subprocess, sys, tempfile
from pathlib import Path
from scipy.optimize import linprog
P=[(7,20),(2,5),(1,3),(3,8),(1,2),(3,10),(4,9),(5,12),(5,13),(4,11),(3,7),(2,7),(5,14),(7,18),(6,17)]
P=sorted(set(P+[(a,b) for b in (10,16,24,32) for a in range(1,b) if 0.2<=a/b<=0.8]))
R=9
@lru_cache(None)
def g(r,k):
    if k<0:return 0
    if r==0:return 3**k
    return sum(comb(v+r-1,r-1)*3**(k-v) for v in range(k+1))
def coeff(i,j,k):return g(j-i,k) if i<j else 2**(i-j)*g(0,k-(i-j))
def choose(k,r):return comb(k+r,k) if r>=0 else 0
def marker_cap(c,s,r):return choose(s-1,r)-choose(s-1,r-c*(s-1))
def occ(c,L,k,i,r):
    if k<0:return 0
    if k==0:return int(i<=r)
    t=r-i-(k-1)*c
    return choose(k,t-L)+choose(k,t-(c-L))+(k-1)*choose(k,t)
def kraft_rows(I,S,low):
    for a,b in P:
        K=b**(S+3)-(b-a)*b**(S+2)-sum(a**t*(b-a)**i*b**(S+3-t-i) for t,i,L,R in low)
        yield [a**t*(b-a)**i*b**(S+3-t-i) for t,i in I],K
STATS=Counter()
def dual(A,B,obj,base):
    if any(v<0 for v in B):STATS['impossible']+=1;return True
    if base<0:return False
    if not obj:return True
    scale=[max(max(row),abs(rhs),1) for row,rhs in zip(A,B)]
    result=linprog([-v for v in obj],A_ub=[[x/s for x in row] for row,s in zip(A,scale)],b_ub=[v/s for v,s in zip(B,scale)],bounds=(0,None),method='highs')
    if not result.success:return False
    vals=[max(0,-v/s) for v,s in zip(result.ineqlin.marginals,scale)]
    for d in (10**12,10**18,10**24,10**36):
        u=[ceil(v*d) for v in vals]
        if all(v>=0 for v in u) and all(sum(v*row[i] for v,row in zip(u,A))>=d*o for i,o in enumerate(obj)) and sum(v*b for v,b in zip(u,B))<d*(base+1):
            STATS['integer dual']+=1;return True
    return False
@lru_cache(None)
def coarse(c,L,h,S,j,m,p):
    I=list(product(range(2,S+1),range(1,4)));A=[];B=[]
    for s in range(2,S+1):
        for r in range(R+1):
            A.append([occ(c,L,s-t,i,r) for t,i in I]);B.append(marker_cap(c,s,r)-occ(c,L,s-m,0,r))
    A.append([int(t==2) for t,i in I]);B.append(c-h-(m==2))
    for k,u in enumerate(p):
        if k>=len(I):break
        A.append([int(i==k) for i in range(len(I))]);B.append(u)
    low=((1,c,L,c-L),)+(((m,0,0,0),) if m<=S else ())
    for row,rhs in kraft_rows(I,S,low):A.append(row);B.append(rhs)
    base=g(j,S)-g(j-1,S)-sum(coeff(i,j,S-t) for t,i,L,R in low)
    return dual(A,B,[coeff(i,j,S-t) for t,i in I],base)
@lru_cache(None)
def capacities(low,S):
    q=[[0]*(R+1) for _ in range(S+1)];q[0][0]=1
    for s in range(S+1):
        for i in range(R+1):
            if i:q[s][i]+=q[s][i-1]
            for t,a,L,R0 in low:
                if s>=t and i>=a:q[s][i]+=q[s-t][i-a]
    o=[[0]*(R+1) for _ in range(S+1)]
    for t,a,L,R0 in low:
        if t<=S:o[t][a-L-R0]+=1
    for t,a,L,R0 in low:
        for v,b,U,V in low:
            s=t+v;i=a-L+b-V
            for s0 in range(s,S+1):
                for i0 in range(i,R+1):o[s0][i0]+=q[s0-s][i0-i]
    return tuple(tuple(choose(s-1,r)-sum(o[s][:r+1]) for r in range(R+1)) for s in range(1,S+1))
@lru_cache(None)
def fixed_low(low,S,j):
    I=list(product(range(4,S+1),range(1,4)));A=[];B=[]
    caps=capacities(low,S)
    if any(v<0 for row in caps for v in row):STATS['impossible low']+=1;return True
    effects=[capacities(tuple(sorted(low+((t,i,0,0),))),S) for t,i in I]
    for s in range(4,S+1):
        for r in range(R+1):
            row=[caps[s-1][r]-v[s-1][r] for v in effects];assert all(x>=0 for x in row)
            A.append(row);B.append(caps[s-1][r])
    for row,rhs in kraft_rows(I,S,low):A.append(row);B.append(rhs)
    base=g(j,S)-g(j-1,S)-sum(coeff(i,j,S-t) for t,i,L,R in low)
    return dual(A,B,[coeff(i,j,S-t) for t,i in I],base)
@lru_cache(None)
def ud(code):
    def suffix(u,v):
        if u.startswith(v):return u[len(v):]
        if v.startswith(u):return v[len(u):]
        return None
    seen=set();todo=[]
    for u,v in combinations(code,2):
        s=suffix(u,v)
        if s is not None and s not in seen:seen.add(s);todo.append(s)
    while todo:
        u=todo.pop()
        if not u:return False
        for v in code:
            s=suffix(u,v)
            if s is not None and s not in seen:seen.add(s);todo.append(s)
    return True
def summary(code):
    return tuple(sorted((w.count('b'),w.count('a'),len(w)-len(w.lstrip('a')),len(w)-len(w.rstrip('a'))) for w in code if 'b' in w))
@lru_cache(None)
def profiles(c,L,h,m):
    out=subprocess.check_output([PROFILE_EXE,str(c),str(L),str(m if m<=3 else 0),str(h)],text=True)
    return tuple(tuple(map(int,line.split())) for line in out.splitlines())

import time

def target(low,S,j):
    return g(j,S)-g(j-1,S)-sum(coeff(i,j,S-t) for t,i,L,R in low)+1

def prepare(c,L,S,m,j):
    pp=profiles(c,L,1,m if m<=3 else 4);possible=set()
    for p in pp:
        STATS['outer']+=1
        if coarse(c,L,1,S,j,m,p):continue
        for v in product(*(range(u+1) for u in p)):
            if sum(v[:3])==c-1-(m==2):possible.add(v)
    selected=[]
    for v in sorted(possible):
        STATS['fixed profile']+=1
        low=((1,c,L,c-L),)+(((m,0,0,0),) if m<=S else ())
        low=tuple(sorted(low+tuple((t,i,0,0) for t,i in product((2,3),range(1,4)) for _ in range(v[(t-2)*3+i-1]))))
        if not fixed_low(low,S,j):selected.append(v)
    return selected

def batch(c,L,S,m,j,vs):
    if not vs:return 0,0,'none'
    inp=''.join(' '.join(map(str,(c,L,m if m<=S else 0,*v)))+'\n' for v in vs)
    out=subprocess.check_output([LITERAL_EXE,'low'],input=inp,text=True)
    cases=[];nlow=0;count=0;nprofiles=0
    for line in out.splitlines():
        fields=line.split()
        if fields[0]=='END':
            nprofiles+=1;assert int(fields[1])==nprofiles and int(fields[2])==count;count=0;continue
        assert fields[0]=='LOW';C=tuple(fields[1:]);count+=1;nlow+=1
        low=summary(C)
        # Optional exact summary certificates.  Direct literal proof instead is
        # often faster, and needs fewer LP calls.
        if '--summary' in sys.argv and fixed_low(low,S,j):continue
        cases.append((S,j,target(low,S,j),len(C),*C))
    assert nprofiles==len(vs) and count==0
    if not cases:return nlow,0,'none'
    inp=''.join(' '.join(map(str,x))+'\n' for x in cases)
    out=subprocess.check_output([LITERAL_EXE],input=inp,text=True)
    lines=out.splitlines();assert len(lines)==len(cases)
    for k,line in enumerate(lines,1):
        assert line.split()[1]==str(k)
        if line.startswith('WIT '):
            words=tuple(line.split()[2:]);assert ud(words)
            t=target(summary(words),S,j);assert t<=0
            print('WITNESS',c,L,S,m,j,words,'negative',t-1,flush=True);raise SystemExit(2)
        assert line.startswith('PASS '),line
    return nlow,len(cases),lines[-1]

def solve(c,L,S,m,j,offset=0,limit=1000000):
    start=time.monotonic();STATS.clear();vs=prepare(c,L,S,m,j)
    print('PREP',c,L,S,m,j,len(vs),dict(STATS),flush=True)
    nlow=nhigh=0
    for k in range(offset,min(len(vs),offset+limit)):
        a,b,info=batch(c,L,S,m,j,[vs[k]]);nlow+=a;nhigh+=b
        print('BATCH',c,L,S,m,j,k,len(vs),vs[k],a,b,info,'seconds',round(time.monotonic()-start,3),flush=True)
    print('PASS' if offset==0 and limit>=len(vs) else 'PART',c,L,S,m,j,offset,min(len(vs),offset+limit),'of',len(vs),dict(STATS),'low',nlow,'high',nhigh,'seconds',round(time.monotonic()-start,3),flush=True)

if __name__=='__main__':
    args=[int(x) for x in sys.argv[1:] if not x.startswith('--')]
    assert len(args) in (0,2,3,4,5,7)
    here=Path(__file__).resolve().parent
    with tempfile.TemporaryDirectory() as tmp:
        PROFILE_EXE=str(Path(tmp)/'profiles')
        LITERAL_EXE=str(Path(tmp)/'literal')
        subprocess.run(['g++','-O3','-std=c++17',str(here/'deficit_two_profiles103.cpp'),'-o',PROFILE_EXE],check=True)
        subprocess.run(['g++','-O3','-std=c++17',str(here/'deficit_two_one_literal103.cpp'),'-o',LITERAL_EXE],check=True)
        orientations=[tuple(args[:2])] if args else [(c,L) for c in range(1,4) for L in range(c//2+1)]
        for c,L in orientations:
            assert 1<=c<=3 and 0<=L<=c//2
            for S in (args[2:3] or range(4,8)):
                for m in (args[3:4] or range(2,S+2)):
                    if m==2 and c==1:continue
                    for j in (args[4:5] or (2,3)):
                        solve(c,L,S,m,j,*(args[5:] or (0,1000000)))

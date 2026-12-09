#!/usr/bin/env python3
"""Exact rank-swapped signed block census and disjoint balanced-diagonal repair.
Usage: python rank-swapped-balanced-agent2.py [E] [path-to-compiled-integer-checker]
E=7 is the certified default. Without a checker, all arithmetic is Python int.
The companion proof supplies the degree bound, block/prefix reduction and absorption.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations
from math import comb, factorial, prod
import importlib.util, pathlib, sys, json, subprocess

_base=pathlib.Path(__file__).with_name('rank-swapped-excess-agent2.py')
_spec=importlib.util.spec_from_file_location('rank_base',_base)
_base_module=importlib.util.module_from_spec(_spec);_spec.loader.exec_module(_base_module)
blocks,newton,entry,weight=(_base_module.blocks,_base_module.newton,_base_module.entry,_base_module.weight)

@lru_cache(maxsize=100000)
def assignments(U,V,K,h):
    groups=tuple(sorted(Counter(K).items()));out=[];common=set(U)&set(V)
    opts={k:[l for l in range(h+1) if (l!=0 or k in common) and any(k<=u<=k+l for u in U) and any(k<=v<=k+l for v in V)] for k,m in groups}
    def rec(i,left,cols,weight):
        if i==len(groups):
            if left==0:out.append((cols,weight))
            return
        k,m=groups[i]
        for L in combinations([l for l in opts[k] if l<=left],m):
            s=sum(L)
            if s<=left:rec(i+1,left-s,cols+tuple((k,l) for l in L),weight*prod(factorial(l) for l in L))
    rec(0,h,(),1);ret=[]
    for cols,w in out:
        u=list(U);v=list(V);active=[];sgn=1
        for k,l in cols:
            if l==0:
                i=u.index(k);j=v.index(k);sgn*=(-1 if (i+j)%2 else 1);u.pop(i);v.pop(j)
            else:active.append((k,l))
        ret.append((tuple(u),tuple(v),tuple(active),w*sgn))
    return tuple(ret)

@lru_cache(maxsize=500000)
def mul(a,b):
    n=len(a)
    if n==1:return (a[0]*b[0],)
    return tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(n))

@lru_cache(maxsize=500000)
def det(U,cols,n,R):
    if not U:return (1,)+(0,)*R
    best=None
    for i,u in enumerate(U):
        vals=[(j,entry(u+n,k+n,l,R)) for j,(k,l) in enumerate(cols)]
        vals=[(j,v) for j,v in vals if any(v)]
        if not vals:return (0,)*(R+1)
        if best is None or len(vals)<len(best[1]):best=(i,vals)
        if len(vals)==1:break
    i,vals=best;ans=[0]*(R+1)
    for j,v in vals:
        t=mul(v,det(U[:i]+U[i+1:],cols[:j]+cols[j+1:],n,R));sgn=(-1 if (i+j)%2 else 1)
        for k,x in enumerate(t):ans[k]+=sgn*x
    return tuple(ans)

@lru_cache(maxsize=100000)
def ww(cols,R):
    w=(1,)+(0,)*R
    for k,l in cols:w=mul(w,weight(l,R))
    return w

def coeff(U,V,K,h,R,n=0):
    ans=[0]*(R+1)
    for u,v,c,ws in assignments(U,V,K,h):
        sign=1 if ws>0 else -1
        a=det(u,c,n,R)
        if not any(a):continue
        b=det(v,c,n,R)
        if not any(b):continue
        t=mul(mul(a,b),ww(c,R))
        for j,x in enumerate(t):ans[j]+=sign*x
    return tuple(ans)

def shifted(d,n):
    return [sum(comb(n,k-i)*d[k] for k in range(i,min(len(d),i+n+1))) for i in range(len(d))]

def census(E,cpp=None):
    bad=[];total=0
    for h in range(1,E+1):
        R=E-h;cnt=0;tests=0;nonzero=0;nb=0
        if h==E and cpp:
            p=subprocess.run([cpp,str(E)],check=True,text=True,capture_output=True)
            print(p.stderr.strip(),flush=True)
            for line in p.stdout.splitlines():
                U,V,K,d=json.loads(line);assert len(d)==2*h+1 and min(d)<0
                bad.append((h,tuple(U),tuple(V),tuple(K),0,d));nb+=1
            continue
        for U,V,K in blocks(h):
            cnt+=1;vals=[coeff(U,V,K,h,R,n) for n in range(2*h+R+1)]
            for j in range(R+1):
                D=2*h+j;d=newton([v[j] for v in vals]);assert not any(d[D+1:]);d=d[:D+1]
                tests+=len(d);nonzero+=sum(x!=0 for x in d)
                if min(d)<0:bad.append((h,U,V,K,j,d));nb+=1
        total+=tests
        print('h',h,'R',R,'patterns',cnt,'signs',tests,'nonzero',nonzero,'negative Newton vectors',nb,flush=True)
    print('Python exact signs:',total,'negative vectors incl C++:',len(bad),flush=True)
    return bad

def exceptions(data):
    bad={};tail=0;neg=0
    for h,U,V,K,j,d in data:
        n=0
        while not all(x>=0 for x in shifted(d,n)):
            assert n<10,'No small positive-Newton tail; theorem not certified'
            val=shifted(d,n)[0]
            if val<0:
                P=tuple(tuple(x+n for x in X) for X in (U,V,K));neg+=1
                if n==0:bad.setdefault(P,[]).append((h,j,val))
                elif n==1:
                    # at cut 0 all prefix ranks/rows/columns agree and can only be empty or {0}
                    for lead in ((),(0,)):
                        Q=tuple(lead+X for X in P);bad.setdefault(Q,[]).append((h,j,val))
                else:raise AssertionError(('new positive translation',P,n))
            n+=1
        tail=max(tail,n)
    print('negative translated coefficients:',neg,'max positive-tail start:',tail,flush=True)
    return bad

def replace(K,a,z):
    k=list(K);k.remove(a);k.remove(z);k.extend([a+1,z-1]);return tuple(sorted(k))
def cut(P):return max(max(x) for x in P)
def prefix(P,c):return tuple(tuple(x for x in X if x<=c) for X in P)
def compatible(P,Q):
    c=min(cut(P),cut(Q));return prefix(P,c)==prefix(Q,c)
def qint(k,R,shift=0):
    return tuple(sum(comb(shift+i,j) for i in range(k) if shift+i>=j) for j in range(R+1))
def add(a,b):return tuple(x+y for x,y in zip(a,b))
def balanced(P,Q,a,z,E):
    U,V,K=P;J=Q[2]
    M=tuple(max(x,y) for x,y in zip(K,J))
    if any(x>min(u,v) for x,u,v in zip(M,U,V)):return False
    for h in range(E+1):
        R=E-h;c=coeff(U,V,K,h,R);d=coeff(U,V,J,h,R)
        if min(d)<0:return False
        x=mul(c,qint(z,R,2*(z-a-1)));y=mul(d,qint(a+1,R))
        v=add(x,y);w=add(mul(x,qint(a,R)),mul(y,qint(z-1,R)))
        if min(v+w)<0:return False
    return True

def repair(bad,E):
    assert not any(compatible(P,Q) for P,Q in combinations(bad,2))
    choices={}
    for P in sorted(bad):
        U,V,K=P;opts=[]
        for a,z in combinations(sorted(set(K)),2):
            if z-a<2:continue
            Q=(U,V,replace(K,a,z))
            if balanced(P,Q,a,z,E) and not any(compatible(Q,B) for B in bad):opts.append((a,z,Q))
        assert opts,('no compensation',P,bad[P]);choices[P]=opts
    target={}
    def rec(todo):
        if not todo:return True
        P=min(sorted(todo),key=lambda P:sum(not any(compatible(Q,V[2]) for V in target.values()) for a,z,Q in choices[P]))
        for a,z,Q in choices[P]:
            if any(compatible(Q,V[2]) for V in target.values()):continue
            target[P]=(a,z,Q)
            if rec(todo-{P}):return True
            del target[P]
        return False
    assert rec(set(bad)),'no disjoint matching'
    assert len(target)==len(bad)
    assert not any(compatible(T[2],P) for T in target.values() for P in bad)
    assert not any(compatible(T[2],S[2]) for T,S in combinations(target.values(),2))
    print('disjoint balanced prefix pairs:',len(target),'types:',dict(Counter((a,z) for a,z,Q in target.values())),flush=True)
    return target

if __name__=='__main__':
    E=int(sys.argv[1]) if len(sys.argv)>1 else 7
    cpp=sys.argv[2] if len(sys.argv)>2 else None
    data=census(E,cpp);bad=exceptions(data);target=repair(bad,E)
    if E==7:assert len(bad)==116
    print('CERTIFIED through total excess',E,flush=True)

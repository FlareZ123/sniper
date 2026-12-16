"""Independent exact verifier: recomputes chain polynomial, performs divisions in
rational affine exponent ring modulo region equations, checks all gap/sign
inequalities and domain coverage with ISL's exact integer sets."""
from collections import defaultdict, Counter
from fractions import Fraction as F
from itertools import combinations
from math import comb,lcm
from pathlib import Path
import sys,json,time
from isl52 import alloc,free,read,empty,setfree,sub,domain,region,expr
N=7; Z=(F(0),)*N; E=Z[:-1]+(F(1),)
V='[m1,m2,m3,m4,m5,m6]'
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def scale(a,k):return tuple(x*k for x in a)
def minus(a,b):return plus(a,scale(b,-1))
def decode(a):return tuple(F(*x) if isinstance(x,list) else F(x) for x in a)
def calc(a,mu):return sum(x*y for x,y in zip(a,(*mu,1)))
def trim(P):return {k:c for k,c in P.items() if c}

def symbolic():
    # Independently enumerate the chain AND each chosen complement subset.
    P=defaultdict(int); L={s:tuple(F(bool(i&s)) for i in range(1,7))+(F(-s.bit_count()),) for s in range(1,8)}
    for mask in range(128):
        C=[s for s in range(1,8) if mask>>(s-1)&1]
        if any(a&b!=a and a&b!=b for a,b in combinations(C,2)):continue
        n=max((s.bit_count() for s in C),default=0)
        rest=[s for s in range(1,8) if s not in C]
        for k in range(len(rest)+1):
            for J in combinations(rest,k):
                e=Z
                for s in [*C,*J]:e=plus(e,L[s])
                for i in range(n+1):P[len(C)+k,plus(e,scale(E,i))]+=(-1)**(i+k)*comb(n,i)
    return trim(P)
P0=symbolic()

def reduction(row,case):
    equations=[list(decode(a)) for op,a in row['constraints'] if op=='=']
    for i in ([0] if case==1 else [1,3]):equations.append([F(j==i) for j in range(N)])
    r=0;piv=[]
    for i in range(N-1):
        q=next((k for k in range(r,len(equations)) if equations[k][i]),None)
        if q is None:continue
        equations[q],equations[r]=equations[r],equations[q]
        equations[r]=[x/equations[r][i] for x in equations[r]]
        for k in range(len(equations)):
            if k!=r and equations[k][i]:equations[k]=list(minus(equations[k],scale(equations[r],equations[k][i])))
        piv.append(i);r+=1
    assert all(not any(a) for a in equations[r:])
    def reduce(a):
        for i,b in zip(piv,equations):a=minus(a,scale(b,a[i]))
        return a
    return reduce

def polynomial_divide(P,a,red):
    D=defaultdict(int,P);Q=defaultdict(int)
    for j in range(max(j for j,a in P)):
        for (k,b),c in list(D.items()):
            if j==k and c:
                Q[j,b]+=c;D[j,b]-=c;D[j+1,red(plus(b,a))]+=c
    assert not trim(D),('nonexact division',trim(D))
    return trim(Q)

def poly_divisible(P,H):
    R=[P.get(j,0) for j in range(1+max(P,default=0))]
    for j in range(len(R)-len(H)+1):
        c=R[j]
        for k,a in enumerate(H):R[j+k]-=c*a
    return not any(R)

def face_noncyclotomic(H):
    # Exact complete cyclotomic list with phi(m)<=7. Independent SymPy check
    # below; cache values since only a few faces occur.
    import sympy as sp
    z=sp.Symbol('z');p=sp.Poly.from_list(list(reversed(H)),z)
    return not all(q.is_cyclotomic for q,m in p.factor_list()[1])

from functools import lru_cache
face_noncyclotomic=lru_cache(None)(face_noncyclotomic)

def verify(row,case,ctx):
    mu=row['sample'];red=reduction(row,case)
    P=defaultdict(int)
    for (j,a),c in P0.items():P[j,red(a)]+=c
    P=trim(P)
    for step in row['steps'][:-1]:
        kind,a,H=step;assert kind=='divide'
        P=polynomial_divide(P,red(decode(a)),red)
    kind,B,H,*extra=row['steps'][-1];B=red(decode(B));H=tuple(H)
    G=defaultdict(lambda:defaultdict(int))
    for (j,a),c in P.items():G[red(plus(a,scale(B,j)))][j]+=c
    G={g:trim(p) for g,p in G.items() if trim(p)}
    assert G.pop(Z)=={j:c for j,c in enumerate(H) if c},(mu,H,G.get(Z))
    bad=[]
    def require(a,op):
        # op >0 or >=0; multiply by positive common denominator.
        a=red(a); d=lcm(*(x.denominator for x in a));v=tuple(int(x*d) for x in a)
        assert (calc(v,mu)>0 if op=='>' else calc(v,mu)>=0),(mu,kind,op,v)
        if any(v[:-1]):bad.append('('+expr(v)+(' <= 0)' if op=='>' else ' < 0)'))
    for g,p in G.items():require(g,'>')
    if kind=='noncyclotomic':assert face_noncyclotomic(H),H
    else:
        xi,d,c=extra;d=red(decode(d));require(d,'>')
        if kind in ('simple_ghost','root_one'):
            assert H in ((1,1),(1,-1),(1,0,-1)) if kind=='simple_ghost' else H==(1,-2,1)
            for g,p in G.items():
                if not poly_divisible(p,H):require(minus(g,E),'>=')
        if kind=='complex_inward':
            assert H==(1,0,0,1) and xi=='phi6'
            powers=[(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1)]
            evaluations={g:tuple(sum(v*powers[j%6][k] for j,v in p.items()) for k in range(2)) for g,p in G.items()}
            assert evaluations[d]==tuple(c) and 2*c[0]+c[1]<0
            require(minus(E,d),'>')
            for g,v in evaluations.items():
                if g!=d and any(v):require(minus(g,d),'>')
        else:
            assert sum(v*xi**j for j,v in enumerate(H))==0
            evaluations={g:sum(v*xi**j for j,v in p.items()) for g,p in G.items()}
            assert evaluations[d]==c and c
            for g,v in evaluations.items():
                if g!=d and v:require(minus(g,d),'>')
            if kind=='inward':
                derivative=sum(j*v*xi**(j-1) for j,v in enumerate(H) if j)
                assert xi*c*derivative>0
                require(minus(E,d),'>')
    A=domain(case)+' and '+region(row)
    D=read(ctx,('{ '+V+': '+A+' }').encode());assert D and empty(D)==0;setfree(D)
    if bad:
        U=read(ctx,('{ '+V+': '+A+' and ('+' or '.join(set(bad))+') }').encode());assert U
        assert empty(U)==1,('region implication fails',case,mu,kind);setfree(U)
    return kind,len(bad)

def check(case,path):
    rows=[json.loads(l) for l in open(path)];ctx=alloc();stats=Counter();count=0;start=time.time()
    for i,row in enumerate(rows):
        kind,n=verify(row,case,ctx);stats[kind]+=1;count+=n
        if (i+1)%100==0:print('verified',case,i+1,flush=True)
    D=read(ctx,('{ '+V+': '+domain(case)+' }').encode());assert D
    U=read(ctx,('{ '+'; '.join(V+': '+region(row) for row in rows)+' }').encode());assert U
    R=sub(D,U);assert R and empty(R)==1;setfree(R);free(ctx)
    print('EXACT PASS',case,len(rows),'implications',count,dict(stats),'seconds',round(time.time()-start,2),flush=True)
if __name__=='__main__':
    for case in (1,2):check(case,Path(__file__).parent/f'regions52-{case}.jsonl')

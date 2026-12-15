#!/usr/bin/env python3
"""Exact universal bayonet cap-three certificate, Agent 52.
literal START STOP: fixed-m exact cuts and all unbounded-m tilings UNSAT.
stock R: exhaustive scalar stock tree with the certified exclusions.
"""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
import ctypes as C
import ctypes.util
import sys
import time

PROFILES=[
[0,2,1,2],[0,2,1,1,2],[0,2,1,1,1,2],[0,2,1,0,3],
[0,1,3],[0,0,4],[0,2,2],[0,2,0,3],[0,1,2,2],[0,1,1,4],
[0,2,1,1,0,3],[0,2,1,1,0,0,5],[0,2,1,0,1,4],[0,2,0,1,4],[0,0,2,4],
[0,2,1,1,1,1,2],[0,2,1,0,2,2],[0,2,1,0,2,1,3],[0,2,1,0,2,0,3],
[0,2,1,0,1,2,5],[0,2,1,0,0,4],[0,2,1,0,0,3,3],[0,2,1,0,0,1,4],
[0,2,1,0,0,0,5],[0,2,0,2,2],[0,2,0,2,1,2],[0,2,0,2,1,1,5],
[0,2,0,2,0,3],[0,2,0,1,3],[0,2,0,0,4],[0,2,0,0,3,2],[0,2,0,0,1,4],
[0,2,0,0,0,5],[0,1,2,1,2],[0,1,2,1,1,2],[0,1,2,0,3],[0,1,1,3],
[0,1,1,2,2],[0,1,1,2,1,2],[0,1,1,1,3],[0,1,1,0,4],[0,1,0,4],
[0,1,0,2,3],[0,0,3,2],
[0,3],[0,1,2,1,0,3],[0,1,2,0,2,2],[0,1,0,0,5],[0,0,3,1,2],
[0,0,3,0,3],[0,0,2,3],[0,0,2,2,2],[0,0,2,0,4],[0,0,1,4],
[0,0,1,2,3],[0,0,0,5]]
assert len(PROFILES)==56 and len({tuple(p) for p in PROFILES})==56

def tilings(L):
    def walk(s,A,B):
        if s>L:
            da={abs(a-b) for a,b in combinations(A,2)}
            db={abs(a-b) for a,b in combinations(B,2)}
            if not da&db:yield A,B
            return
        n=sum(a+b==s for a in A for b in B)
        if n>1:return
        if n==1:yield from walk(s+1,A,B)
        else:
            yield from walk(s+1,A+[s],B)
            if s!=1:yield from walk(s+1,A,B+[s])
    yield from walk(1,[0],[0])

def fixed_witness(m,prof):
    L=len(prof)-1;K=m+L
    V=[(i,m+s-i) for s,n in enumerate(prof) if n for i in range(m+s+1)]
    layers=[sum(1<<l for l,(i,j) in enumerate(V) if i+j==m+s) for s in range(L+1)]
    def compat(i,j,a,b,S):
        return (i!=a and not (S>>abs(i-a)&1)) or (j!=b and (S>>abs(j-b)&1))
    for A,B in (tilings(m-1) if m else [([],[])]):
        low=[(a,b) for a in A for b in B if a+b<m]
        forbidden={1}|{abs(a-b) for a,b in combinations(A,2)}
        mandatory={abs(a-b) for a,b in combinations(B,2)}
        if forbidden&mandatory:continue
        S0=sum(1<<d for d in mandatory)
        free=[d for d in range(1,K+1) if d not in mandatory|forbidden]
        for mask in range(1<<len(free)):
            S=S0|sum(1<<d for l,d in enumerate(free) if mask>>l&1)
            vv=[l for l,(i,j) in enumerate(V) if all(compat(i,j,a,b,S) for a,b in low)]
            avail=sum(1<<l for l in vv)
            if any((avail&layers[s]).bit_count()<n for s,n in enumerate(prof)):continue
            adj=[0]*len(V)
            for l in vv:
                i,j=V[l];adj[l]=sum(1<<t for t in vv if t!=l and compat(i,j,*V[t],S))
            def dfs(X,need,chosen):
                if not any(need):return chosen
                opts=[((X&layers[s]).bit_count(),s) for s,x in enumerate(need) if x]
                if any(n<need[s] for n,s in opts):return None
                _,s=min(opts,key=lambda ns:comb(ns[0],need[ns[1]]))
                def take(X,Y,t,chosen):
                    if t==0:
                        old=need[s];need[s]=0
                        out=dfs(X,need,chosen);need[s]=old;return out
                    while Y.bit_count()>=t:
                        v=Y&-Y;Y-=v;l=v.bit_length()-1
                        out=take(X&adj[l],Y&adj[l],t-1,chosen+[V[l]])
                        if out is not None:return out
                    return None
                return take(X,X&layers[s],need[s],chosen)
            w=dfs(avail,list(prof),[])
            if w is not None:return low+w,S
    return None

def AND(*v):return '(and '+' '.join(v)+')' if v else 'true'
def OR(*v):return '(or '+' '.join(v)+')' if v else 'false'
def eq(a,b):return f'(= {a} {b})'
def add(a,b):return f'(+ {a} {b})'
def sub(a,b):return f'(- {a} {b})'
def lt(a,b):return f'(< {a} {b})'
def le(a,b):return f'(<= {a} {b})'
def NOT(a):return f'(not {a})'
def neq(a,b):return NOT(eq(a,b))
def imp(a,b):return f'(=> {a} {b})'
def cp(i,j,k,l):return f'(compat {i} {j} {k} {l})'
def count(b):return '(+ 0 '+' '.join(f'(ite {x} 1 0)' for x in b)+')'
def atmost1(v):return AND(*[NOT(AND(x,y)) for x,y in combinations(v,2)])

class Model:
    def __init__(self,timeout):
        self.txt=[f'(set-option :timeout {timeout})',
          '(declare-fun S (Int) Bool)','(assert (not (S 0)))',
          '(define-fun ad ((x Int)(y Int)) Int (ite (>= x y) (- x y) (- y x)))',
          '(define-fun compat ((i Int)(j Int)(k Int)(l Int)) Bool (or (and (not (= i k)) (not (S (ad i k)))) (and (not (= j l)) (S (ad j l)))))']
    def dec(self,name,kind='Int'):
        self.txt.append(f'(declare-const {name} {kind})');return name
    def ass(self,*forms):
        for f in forms:self.txt.append(f'(assert {f})')
    def solve(self):
        z=C.CDLL(ctypes.util.find_library('z3') or 'libz3.so.4')
        z.Z3_mk_config.restype=C.c_void_p
        z.Z3_mk_context.argtypes=[C.c_void_p];z.Z3_mk_context.restype=C.c_void_p
        z.Z3_del_context.argtypes=[C.c_void_p];z.Z3_del_config.argtypes=[C.c_void_p]
        z.Z3_eval_smtlib2_string.argtypes=[C.c_void_p,C.c_char_p]
        z.Z3_eval_smtlib2_string.restype=C.c_char_p
        cfg=z.Z3_mk_config();ctx=z.Z3_mk_context(cfg);z.Z3_del_config(cfg)
        out=z.Z3_eval_smtlib2_string(ctx,('\n'.join(self.txt)+'\n(check-sat)').encode()).decode().strip()
        z.Z3_del_context(ctx);return out

def symbolic(prof,A0,B0,timeout):
    L=len(prof)-1;M=Model(timeout);m=M.dec('m')
    M.ass(lt(L,m),NOT('(S 1)'))
    A=[(str(a),'true') for a in A0];B=[(str(b),'true') for b in B0]
    rows={s:[] for s in range(L+1)};allrows=[]
    def put(s,i,j,key):
        u=M.dec(key,'Bool');row=(i,j,u);rows[s].append(row);allrows.append(row);return u
    for s,n in enumerate(prof):
        if n==0:continue
        for x in range(s+1):
            y=s-x
            u=put(s,add(m,x),str(y),f'x{s}_{x}')
            v=put(s,str(y),add(m,x),f'y{s}_{x}')
            if y==0:A.append((add(m,x),u));B.append((add(m,x),v))
    for d in range(L+1):
        possible=[]
        for s in range(d,L+1):
            if not prof[s]:continue
            shifts=[(u,v) for u in B0 for v in A0 if u+v==s-d]
            assert len(shifts)==1
            possible.append((s,*shifts[0]))
        if not possible:continue
        a=M.dec(f'a{d}');b=sub(add(m,d),a);cs=[]
        for s,u,v in possible:
            i=add(a,u);j=add(b,v);z=put(s,i,j,f'z{d}_{s}');cs.append(z)
            M.ass(imp(z,AND(lt(0,a),lt(0,b),lt(i,m),lt(j,m))))
        M.ass(atmost1(cs));active=OR(*cs);A.append((a,active));B.append((b,active))
    for s,n in enumerate(prof):M.ass(eq(count([u for i,j,u in rows[s]]),n))
    for T,small,inside in [(A,A0,False),(B,B0,True)]:
        for x,c in T:
            M.ass(imp(c,le(0,x)))
            M.ass(imp(AND(c,le(x,L)),OR(*[eq(x,y) for y in small])))
        for (x,c),(y,d) in combinations(T,2):
            val=f'(S (ad {x} {y}))'
            M.ass(imp(AND(c,d,neq(x,y)),val if inside else NOT(val)))
    for a,c in A:
        for b,d in B:
            cond=AND(c,d,lt(add(a,b),m))
            for i,j,u in allrows:M.ass(imp(AND(cond,u),cp(i,j,a,b)))
    for (i,j,u),(k,l,v) in combinations(allrows,2):
        M.ass(imp(AND(u,v),AND(OR(neq(i,k),neq(j,l)),cp(i,j,k,l))))
    return M.solve()

def literal(start,stop,timeout=60000):
    assert 0<=start<stop<=len(PROFILES)
    fixed=symbolic_count=0
    for ix in range(start,stop):
        prof=PROFILES[ix];L=len(prof)-1;t=time.time()
        for m in range(L+1):
            w=fixed_witness(m,prof)
            assert w is None,(ix,prof,m,w)
            fixed+=1
        n=0
        for A,B in tilings(L):
            status=symbolic(prof,A,B,timeout)
            assert status=='unsat',(ix,prof,A,B,status)
            n+=1;symbolic_count+=1
        print('EXCLUDED',ix,prof,'fixed',L+1,'symbolic',n,'sec',round(time.time()-t,2),flush=True)
    print('LITERAL_CERTIFICATE',start,stop,'fixed',fixed,'symbolic',symbolic_count,flush=True)

BIAS=tuple(map(Q,('1/2','3/5','2/3','7/10','5/7','8/11','3/4','4/5','5/6',
                  '6/7','7/8','8/9','9/10','11/12','15/16','19/20','29/30','39/40')))
GRID=[(p.numerator,p.denominator) for p in BIAS]
def pressure(p):
    q=1-p
    return min(q*q/(1+q),q**3/(1+q*q*p),q**3*(1-p*p)/(1+q**3*p**3),
               q*q*(1-p*p)*(1-p**3)/(1+q*q*p**5))
def stock(R):
    LIMIT=30;gap=[pressure(p) for p in BIAS]
    PA=[[a**k for k in range(LIMIT+160)] for a,b in GRID]
    PB=[[b**k for k in range(LIMIT+160)] for a,b in GRID]
    nodes=[0]*(LIMIT+1);safe_counts=[0]*(R+1);excluded=[0]*len(PROFILES)
    failures=[];frontiers=[]
    def upper(k,total,M,t):
        n=k+t;cap=11*n//4-total
        for j,(a,b) in enumerate(GRID):
            w=(b-a)*PA[j][n-1];free=PB[j][n]-M[j]*PB[j][t];g=gap[j]
            cap=min(cap,(free*g.denominator-g.numerator*PB[j][n])//(w*g.denominator))
        return cap
    def greedy(H,c):
        s=[0]*(R+1)
        for j in range(R-1,-1,-1):s[j]=s[j+1]+H[j+1]*2**(R-j-1)
        d=c*2**(R-1)
        if s[0]<d:return None
        h=H.copy()
        for j in range(1,R+1):
            w=2**(R-j);assert d%w==0
            x=max(0,d//w-s[j]//w);h[j]-=x;d-=x*w
        assert d==0 and min(h)>=0
        return h
    def safe(k,total,H,M):
        for b in range(2,R+1):
            need=2**(b-1);t=1
            while 4*comb(t,b)<11*(k+t)*need:
                stock=sum(H[j]*comb(t,b-j) for j in range(b+1))
                if stock*4<need*(11*(k+t)-4*total) and stock<need*upper(k,total,M,t):break
                t+=1
            else:
                safe_counts[b]+=1;return True
        return False
    def dfs(k,total,H,M,p):
        nodes[k]+=1
        if safe(k,total,H,M):return
        if k==LIMIT:frontiers.append((p,H));return
        i=k+1;pre=[1]+[H[j]+H[j-1] for j in range(1,R+1)]
        cap=upper(k,total,M,1)
        if i==1:cap=min(cap,0)
        for c in range(cap,-1,-1):
            pp=p+[c]
            hit=next((z for z,f in enumerate(PROFILES)
                      if len(pp)>=len(f) and all(x>=y for x,y in zip(pp,f))),None)
            if hit is not None:excluded[hit]+=1;continue
            h=greedy(pre,c)
            if h is None:failures.append(pp);continue
            M1=[b*M[j]+c*(b-a)*PA[j][i-1] for j,(a,b) in enumerate(GRID)]
            dfs(i,total+c,h,M1,pp)
    dfs(0,0,[1]+[0]*R,[0]*len(GRID),[])
    print('STOCK',R,'nodes',nodes,'safe',safe_counts,'excluded',excluded,
          'failures',len(failures),'frontiers',len(frontiers),flush=True)
    if failures:print('UNRESOLVED_SCALAR',failures,flush=True)
    if frontiers:print('UNRESOLVED_FRONTIER',frontiers[:5],flush=True)
    assert not failures and not frontiers
    if R==3:
        assert nodes[:13]==[1,1,3,9,28,137,970,5182,10670,12918,9769,4689,902]
        assert not any(nodes[13:]) and safe_counts[2:4]==[40558,259]
    print('STOCK_CERTIFICATE',R,flush=True)
if __name__=='__main__':
    mode=sys.argv[1]
    if mode=='literal':literal(int(sys.argv[2]),int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 60000)
    elif mode=='stock':stock(int(sys.argv[2]))
    else:raise ValueError(mode)

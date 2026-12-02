"""Exact replay of Coxeter boundary laws and annular synthesis, h=2.
Run next to nearhalf-noncommutative-agent22.py and nearhalf-cube-closure.cpp.
Requires C++17 compiler; optional --sat requires Z3 shared library.
"""
from itertools import product, permutations, combinations
from collections import defaultdict, Counter
from pathlib import Path
import runpy, subprocess, tempfile, ctypes as C, ctypes.util, re, sys
base=Path(__file__).resolve().parent
prior=base/'nearhalf-noncommutative-agent22.py'
globals().update({k:v for k,v in runpy.run_path(str(prior)).items() if not k.startswith('__')})

CPP=r'''
#include <iostream>
#include <array>
#include <vector>
#include <cstdint>
using namespace std; using U=uint32_t;
int main(){int d,n;cin>>d>>n;vector<U> v(n);for(U& x:v)cin>>x;
 if(d>24) return 1;
 for(U f=1;f<(U(1)<<d);f++){
  array<U,32> B{};int rank=0;
  for(U x:v){if(!__builtin_parity(f&x))continue;
   while(x){int j=31-__builtin_clz(x);if(B[j])x^=B[j];else{B[j]=x;rank++;break;}}
   if(rank==d)break;
  }
  if(rank==d)continue;
  vector<U> K;
  for(int j=0;j<d;j++)if(!B[j]){U w=U(1)<<j;for(int a=0;a<d;a++)if(B[a]&&__builtin_parity(B[a]&w))w^=U(1)<<a;K.push_back(w);}
  vector<U> W{0};for(U z:K){int sz=W.size();for(int j=0;j<sz;j++)W.push_back(W[j]^z);}
  cout<<f;for(U w:W)if(w)cout<<' '<<w;cout<<'\n';
 }
}'''

def graph_product(h,k):
    L,I,terms,V=basis_values(h,k); d=len(terms)
    with tempfile.TemporaryDirectory() as t:
        src=Path(t)/'g.cpp';exe=Path(t)/'g';src.write_text(CPP)
        subprocess.run(['c++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        out=subprocess.check_output([str(exe)],input=f'{d} {len(V)}\n'+ ' '.join(map(str,V)),text=True)
    D={a[0]:a[1:] for a in map(lambda s:list(map(int,s.split())),out.splitlines())}
    keys=sorted(D);idx={x:i for i,x in enumerate(keys)}
    B=[sum(1<<idx[y] for y in D[x]) for x in keys]
    ports=[sum(1<<j for j,f in enumerate(keys) if (f&v).bit_count()%2) for v in V]
    memo={0:0}
    def blockers(b):
        if b not in memo:
            u=0
            for i in bits(b):u|=B[i]
            memo[b]=u
        return memo[b]
    assert all(not blockers(p)&p for p in ports)
    def reduce(seq):
        blocks=[]
        for g in seq:
            active=keep=g
            for i in range(len(blocks)-1,-1,-1):
                b=blocks[i];cancel=active&b
                if cancel:b^=cancel;blocks[i]=b;active^=cancel;keep^=cancel
                active&=~blockers(b)
                if not active:break
            if keep:blocks.append(keep)
            blocks=[b for b in blocks if b]
        return blocks
    def boundary(colors,rows):
        inds=[I[tuple(mate(x,h) for x in p) if c else p] for c,p in zip(colors,zip(*rows))]
        parity=0
        for i in inds:parity^=V[i]
        if parity:return ['nonzero additive binary law']
        return reduce([ports[i] for i in inds])
    return len(keys),sum(map(len,D.values())),boundary

E0=((0,-2,1,-2),(-2,0,-2,1))
ONE=[w for w in product(range(2),repeat=3) if sum(w)==1]
ALL=list(product(range(2),repeat=3))

def graph_product_replay():
    n,p,g2=graph_product(2,2);assert n==148
    n,p,g3=graph_product(2,3);assert (n,p)==(7976,26184)
    for colors,before,after in [((0,1,0,1),180,164),((0,0,1,1),150,122)]:
        C=prior_candidates(2,colors);assert len(C)==before
        R=[e for e in C if all(not g2(colors*3,r) for r in product(full_rows(e),repeat=2))];assert len(R)==after
        assert all(not g3(colors*3,r) for e in R for r in combinations(full_rows(e),3))
        print('Coxeter',colors,before,after,'triple adds zero',flush=True)
    assert not g3((0,1,0,1)*3,full_rows(E0,ONE))

def library():
    src=base/'nearhalf-cube-closure.cpp'
    with tempfile.TemporaryDirectory() as t:
        exe=Path(t)/'cube';subprocess.run(['c++','-O3','-std=c++17',str(src),'-o',str(exe)],check=True)
        out=subprocess.check_output([str(exe)],text=True)
    D=set()
    for line in out.splitlines():
        if line.startswith('new ') or re.match(r'^\d+ \(',line):
            a=[tuple(map(int,t)) for t in re.findall(r'\((-?\d+),(-?\d+),(-?\d+)\)',line)]
            D.update(frozenset(tuple(x[i] for i in p) for x in a) for p in permutations(range(3)))
    assert len(D)==62
    return sorted(D,key=lambda r:(len(r),sorted(r)))

def columns(pattern):
    assert 12%pattern.count(0)==0
    return pattern*(12//pattern.count(0))

def actual_trans(a,b=None,x=None):
    for l,r,s in a:
        if b is None:
            if s==x:
                for y in range(-2,3):yield (mate(l,2)+2)*5+y+2,(r+2)*5+y+2
        else:
            for L,R,S in b:
                if mate(s,2)==S:yield (mate(l,2)+2)*5+mate(L,2)+2,(r+2)*5+R+2

def physical_support(pattern,rels,words):
    p=columns(pattern);n=len(p);j=n;k=0;T=[1<<i for i in range(25)]
    for i,c in enumerate(p):
        if c:tr=actual_trans(rels[i],rels[j]);j+=1
        else:tr=actual_trans(rels[i],x=words[k]);k+=1
        U=[0]*25
        for a,b in tr:U[b]|=T[a]
        T=U
    return any(T[i]>>i&1 for i in range(25))

def positive(D):
    ids=[61,61,61,61,42,36,61,61]*3+[61,61,33,53]*3
    R=[D[i] for i in ids];p=(0,0,0,0,1,1,1,1)
    assert all(physical_support(p,R,w) for w in full_rows(E0,ALL))
    print('36-vertex explicit positive witness supports all eight coherent words',flush=True)

def OR(l):
    l=list(l);return 'false' if not l else l[0] if len(l)==1 else '(or '+' '.join(l)+')'
def AND(l):
    l=list(l);return 'true' if not l else l[0] if len(l)==1 else '(and '+' '.join(l)+')'
def EQ(a,b):return '(= '+a+' '+b+')'
def bv(n,bits):return '#b'+format(n,f'0{bits}b')
def imp(a,b):return '(=> '+a+' '+b+')'
def instance(D,pattern,desired,unwanted,E=E0):
    p=columns(pattern);n=len(p);N=n+p.count(1);rows=sorted(set().union(*D));ix={r:i for i,r in enumerate(rows)};d=len(rows)
    masks=[sum(1<<ix[r] for r in R) for R in D];st=[];tr={}
    def dec(n,t):st.append(f'(declare-const {n} {t})')
    def ass(x):st.append('(assert '+x+')')
    def has(u,r):return EQ(f'((_ extract {ix[r]} {ix[r]}) r{u})','#b1')
    def define(i,x,table):
        key='s' if x is None else str(x+2);tr[i,x]=[]
        for (t,u),terms in table.items():
            name=f't{i}_{key}_{t}_{u}';st.append(f'(define-fun {name} () Bool {OR(terms)})');tr[i,x].append((t,u,name))
    for i in range(N):dec(f'r{i}',f'(_ BitVec {d})');ass(OR(EQ(f'r{i}',bv(m,d)) for m in masks))
    j=n;k=0
    for i,c in enumerate(p):
        if c:
            T=defaultdict(list)
            for a,b in product(rows,repeat=2):
                for t,u in actual_trans([a],[b]):T[t,u].append(AND([has(i,a),has(j,b)]))
            define(i,None,T);j+=1
        else:
            for x in {e[k%4] for e in E}:
                T=defaultdict(list)
                for a in rows:
                    for t,u in actual_trans([a],x=x):T[t,u].append(has(i,a))
                define(i,x,T)
            k+=1
    def seq(w):
        vals=iter(full_rows(E,[w])[0]);return [tr[i,None if c else next(vals)] for i,c in enumerate(p)]
    for w in desired:
        a='d'+''.join(map(str,w))
        for i in range(n):dec(f'{a}_{i}','(_ BitVec 5)')
        for i,col in enumerate(seq(w)):
            ass(OR(AND([EQ(f'{a}_{i}',bv(t,5)),EQ(f'{a}_{(i+1)%n}',bv(u,5)),c]) for t,u,c in col))
    for w in unwanted:
        a='u'+''.join(map(str,w))
        for i in range(1,n):
            for t in range(25):dec(f'{a}_{i}_{t}','(_ BitVec 25)')
        for i,col in enumerate(seq(w)):
            for t,u,c in col:
                if i==0:rhs=EQ(f'((_ extract {t} {t}) {a}_1_{u})','#b1')
                elif i==n-1:rhs=EQ(f'((_ extract {u} {u}) {a}_{i}_{t})','#b0')
                else:rhs=EQ(f'(bvand {a}_{i}_{t} {a}_{i+1}_{u})',f'{a}_{i}_{t}')
                ass(imp(c,rhs))
    return '\n'.join(st)

def z3check(s,timeout=60000):
    Z=C.CDLL(ctypes.util.find_library('z3'));p=C.c_void_p;b=C.c_char_p;i=C.c_int
    def bind(n,t,a):f=getattr(Z,n);f.restype=t;f.argtypes=a;return f
    cfg=bind('Z3_mk_config',p,[])();bind('Z3_set_param_value',None,[p,b,b])(cfg,b'timeout',str(timeout).encode())
    c=bind('Z3_mk_context',p,[p])(cfg);bind('Z3_del_config',None,[p])(cfg)
    sol=bind('Z3_mk_solver',p,[p])(c);bind('Z3_solver_inc_ref',None,[p,p])(c,sol)
    bind('Z3_solver_from_string',None,[p,p,b])(c,sol,s.encode());r=bind('Z3_solver_check',i,[p,p])(c,sol)
    bind('Z3_solver_dec_ref',None,[p,p])(c,sol);bind('Z3_del_context',None,[p])(c);return r

if __name__=='__main__':
    graph_product_replay();D=library();positive(D)
    if '--sat' in sys.argv:
        for pattern in [(0,0,0,0,1,1,1,1),(0,0,0,0,1,1,1,1,1,1),(0,0,1,1,1,1)]:
            r=z3check(instance(D,pattern,ONE,[(1,1,1)]));print('annulus',len(columns(pattern))+columns(pattern).count(1),r,flush=True);assert r==-1
    print('PASS')

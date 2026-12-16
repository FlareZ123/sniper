#!/usr/bin/env python3
import argparse,itertools,sys,time,json
from math import comb
from collections import defaultdict

def make(n,a,b,path,lex=True,small=False):
    E={ (i,j):k+1 for k,(i,j) in enumerate(itertools.combinations(range(n),2))}; cnt=len(E); clauses=[]
    def edge(i,j):return E[min(i,j),max(i,j)]
    def new():
        nonlocal cnt
        cnt+=1;return cnt
    def add(*xs):clauses.append(xs)
    W={}
    def miss(v,S,h):
        k=(v,S,h)
        if k not in W:
            x=new();W[k]=x
            es=[edge(v,i)*(1 if h else -1) for i in range(n) if S>>i&1]
            # x is true exactly when all edges have the required polarity
            for e in es:add(-x,e)
            add(x,*[-e for e in es])
        return W[k]
    full=(1<<n)-1
    # Local lex leader: every globally lex-smallest upper-triangle matrix satisfies it.
    if lex:
        for i,j in itertools.combinations(range(n),2):
            prev=None
            for k in range(n):
                if k in (i,j):continue
                x,y=edge(i,k),edge(j,k)
                if prev is None:add(-x,y)
                else:add(-prev,-x,y)
                z=new()
                if prev is not None:add(-z,prev)
                # z = prev AND x=y; omit final equality propagation only if last k? no.
                add(-z,-x,y);add(-z,x,-y)
                if prev is None:add(-x,-y,z);add(x,y,z)
                else:add(-prev,-x,-y,z);add(-prev,x,y,z)
                prev=z
    # Every coloring using exactly a-1 or b-1 selected vertices must fail.
    for lim,h in [(a-1,0),(b-1,1)]:
        before=len(clauses)
        for selected in itertools.combinations(range(n),lim):
            S=sum(1<<i for i in selected); whites=[v for v in range(n) if not S>>v&1]
            anchor=1<<selected[0]
            R=S
            while R:
                R=(R-1)&S
                if not R or not R&anchor:continue
                B=S^R
                if small and min(R.bit_count(),B.bit_count())>2:continue
                add(*(miss(v,C,h) for v in whites for C in (R,B)))
        print('side',h,'threshold',lim+1,'clauses added',len(clauses)-before,'variables',cnt,flush=True)
    with open(path,'w') as f:
        f.write(f'p cnf {cnt} {len(clauses)}\n')
        for c in clauses:f.write(' '.join(map(str,c))+' 0\n')
    print('total',cnt,len(clauses),path,flush=True)
    return E

def evalgraph(n,edges):
    adj=[0]*n
    for i,j in edges:adj[i]|=1<<j;adj[j]|=1<<i
    def val(adj):
        full=(1<<n)-1;un=[0]*(1<<n)
        for s in range(1,1<<n):
            z=s&-s;un[s]=un[s^z]|adj[z.bit_length()-1]
        for k in range(2,n+1):
            for T in itertools.combinations(range(n),k):
                S=sum(1<<i for i in T);W=full^S;A=1<<T[0];R=S
                while R:
                    R=(R-1)&S
                    if R&A and (un[R]&W)==W and (un[S^R]&W)==W:return k,(R,S^R)
        raise AssertionError
    return val(adj),val([((1<<n)-1)^(1<<i)^x for i,x in enumerate(adj)])

def read_model(n,path):
    vals=set()
    for l in open(path):
        if l.startswith('v '):vals.update(int(v) for v in l.split()[1:] if int(v)>0)
    return [p for k,p in enumerate(itertools.combinations(range(n),2),1) if k in vals]

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('n',type=int);p.add_argument('a',type=int);p.add_argument('b',type=int);p.add_argument('path');p.add_argument('--no-lex',action='store_true');p.add_argument('--small',action='store_true');p.add_argument('--model');q=p.parse_args()
    if q.model:
        E=read_model(q.n,q.model);print(E);print(evalgraph(q.n,E))
    else:make(q.n,q.a,q.b,q.path,not q.no_lex,q.small)

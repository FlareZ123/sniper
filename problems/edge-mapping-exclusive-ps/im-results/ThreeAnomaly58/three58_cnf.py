#!/usr/bin/env python3
"""Exact propositional Tseitin translation of three58.py's restricted SMT DSL."""
import argparse, re
from three58 import build
class CNF:
    def __init__(self):
        self.names={}; self.n=1; self.cl=[(1,)]; self.cache={}
    def fresh(self):self.n+=1;return self.n
    def atom(self,k):
        if k=='true':return 1
        if k=='false':return -1
        if k not in self.names:self.names[k]=self.fresh()
        return self.names[k]
    def clause(self,*xs):
        s=set(xs)
        if 1 in s or any(-x in s for x in s):return
        s.discard(-1);self.cl.append(tuple(sorted(s,key=lambda x:(abs(x),x))))
    def land(self,xs):
        s=set(xs)
        if -1 in s or any(-x in s for x in s):return -1
        s.discard(1)
        if len(s)==0:return 1
        if len(s)==1:return next(iter(s))
        xs=tuple(sorted(s));key=('and',xs)
        if key in self.cache:return self.cache[key]
        v=self.fresh();self.cache[key]=v
        for x in xs:self.clause(-v,x)
        self.clause(v,*[-x for x in xs]);return v
    def lor(self,xs):return -self.land(-x for x in xs)
    def xor(self,a,b):
        if a==b:return -1
        if a==-b:return 1
        if a==1:return -b
        if a==-1:return b
        if b==1:return -a
        if b==-1:return a
        a,b=sorted((a,b));key=('xor',a,b)
        if key in self.cache:return self.cache[key]
        v=self.fresh();self.cache[key]=v
        self.clause(-v,a,b);self.clause(-v,-a,-b);self.clause(v,-a,b);self.clause(v,a,-b)
        return v
    def at_least(self,k,xs):
        # Threshold DP: d[j] iff at least j inputs in the prefix are true.
        # Repeated occurrences are counted, so do not deduplicate xs.
        k-=xs.count(1);xs=[x for x in xs if abs(x)!=1]
        if k<=0:return 1
        if k>len(xs):return -1
        if k==1:return self.lor(xs)
        if k==len(xs):return self.land(xs)
        if k>len(xs)//2+1:return -self.at_least(len(xs)-k+1,[-x for x in xs])
        d=[1]+[-1]*k
        for x in xs:d=[1]+[self.lor([d[j],self.land([x,d[j-1]])]) for j in range(1,k+1)]
        return d[k]
    def compile(self,expr):
        if isinstance(expr,str):return self.atom(expr)
        op,*args=expr;xs=[self.compile(x) for x in args]
        if isinstance(op,list):
            tag,kind,k=op;assert tag=='_';k=int(k)
            if kind=='at-least':return self.at_least(k,xs)
            assert kind=='at-most';return -self.at_least(k+1,xs)
        if op=='and':return self.land(xs)
        if op=='or':return self.lor(xs)
        if op=='not':assert len(xs)==1;return -xs[0]
        if op=='=':assert len(xs)==2;return -self.xor(*xs)
        if op=='xor':
            v=-1
            for x in xs:v=self.xor(v,x)
            return v
        raise ValueError(op)
    def assert_expr(self,expr):
        if isinstance(expr,list) and expr[0]=='and':
            for x in expr[1:]:self.assert_expr(x)
        elif isinstance(expr,list) and expr[0]=='or':self.clause(*(self.compile(x) for x in expr[1:]))
        else:self.clause(self.compile(expr))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.cl)}\n')
            for c in self.cl:f.write(' '.join(map(str,c))+' 0\n')

def parse(s):
    tokens=iter(re.findall(r'[^\s()]+|[()]',s))
    def go(t):
        if t!='(':return t
        a=[]
        for u in tokens:
            if u==')':return a
            a.append(go(u))
        raise ValueError('unbalanced')
    out=go(next(tokens));assert next(tokens,None) is None;return out

def main():
    p=argparse.ArgumentParser();p.add_argument('pattern',type=int);p.add_argument('output');p.add_argument('--paired',action='store_true');a=p.parse_args()
    s,_=build(18-a.pattern.bit_count(),1000,a.pattern,a.paired)
    cnf=CNF()
    for line in s.splitlines():
        if line.startswith('(declare-const '):cnf.atom(line.split()[1])
        elif line.startswith('(assert '):cnf.assert_expr(parse(line)[1])
    cnf.write(a.output);print(a.pattern,cnf.n,len(cnf.cl),a.output)
if __name__=='__main__':main()

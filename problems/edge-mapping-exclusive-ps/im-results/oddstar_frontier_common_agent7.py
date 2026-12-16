"""Deterministic necessary-condition CNF primitives, Python 3."""
from itertools import combinations
class CNF:
    def __init__(self):self.names={};self.cl=[]
    def v(self,*k):
        if k not in self.names:self.names[k]=len(self.names)+1
        return self.names[k]
    def add(self,*l):self.cl.append(tuple(l))
    def amo(self,x):
        for a,b in combinations(x,2):self.add(-a,-b)
    def atmost(self,x,k,key):
        if k<0:self.add();return
        if len(x)<=k:return
        if k==0:
            for z in x:self.add(-z)
            return
        prev=[]
        for i,z in enumerate(x):
            cur=[self.v('cnt',*key,i,j) for j in range(1,min(k,i+1)+1)]
            self.add(-z,cur[0])
            for j,p in enumerate(prev):
                self.add(-p,cur[j]);
                if j+1<len(cur):self.add(-z,-p,cur[j+1])
                else:self.add(-z,-p)
            prev=cur
    def exact(self,x,k,key):
        self.atmost(x,k,(*key,'ub'));self.atmost([-z for z in x],len(x)-k,(*key,'lb'))
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {len(self.names)} {len(self.cl)}\n');f.writelines(' '.join(map(str,c))+' 0\n' for c in self.cl)
def iffand(C,v,l):
    for x in l:C.add(-v,x)
    C.add(v,*[-x for x in l])
def guarded_atmost(C,x,k,key,guard):
    start=len(C.cl);C.atmost(x,k,key)
    for i in range(start,len(C.cl)):C.cl[i]+=tuple(-z for z in guard)

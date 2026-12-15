#!/usr/bin/env python3
"""Necessary pure-six q8 projection; all row images represented, no host size bound."""
from itertools import combinations, permutations
from pathlib import Path
import argparse, subprocess, hashlib, json

class CNF:
    def __init__(self):
        self.ids={}; self.cs=[]; self.T=self.var(('true',)); self.cs.append((self.T,))
    def var(self,k):
        if k not in self.ids:self.ids[k]=len(self.ids)+1
        return self.ids[k]
    def add(self,*a):
        if self.T in a:return
        a=tuple(dict.fromkeys(x for x in a if x!=-self.T))
        if any(-x in a for x in a):return
        self.cs.append(a)
    def eq(self,a,b):self.add(-a,b);self.add(a,-b)
    def max(self,xs,k):
        for a in combinations(xs,k+1):self.add(*(-x for x in a))
    def dimacs(self):
        return ('p cnf %d %d\n'%(len(self.ids),len(self.cs))+''.join(' '.join(map(str,c))+' 0\n' for c in self.cs)).encode()

def representatives():
    V=[i for i in range(13) if i!=8]
    ps=[]
    for r in range(6):
        for sw in (False,True):
            for ext in permutations(range(9,13)):
                ps.append(tuple((i+r)%6 if i<6 else 13-i if i in (6,7) and sw else i if i<=8 else ext[i-9] for i in range(13)))
    return [d for d in combinations(V,2) if d==min(tuple(sorted(p[i] for i in d)) for p in ps)]

def build(d,closed=False):
    c=CNF(); T=c.T; Z=-T; R=range(8); V=range(13); y=8
    def E(i,j):return Z if i==j else T if (i==y and j<8) or (j==y and i<8) else c.var(('E',*sorted((i,j))))
    def F(i,j,k):return Z if len({i,j,k})<3 else c.var(('F',*sorted((i,j)),k))
    def Q(i,j):
        if i==j or i==y and j<8:return Z
        if j==y and i<6:return T
        if i not in d:return E(i,j)
        return c.var(('Q',i,j))
    def G(i,j,k):return Z if len({i,j,k})<3 else c.var(('G',i,*sorted((j,k))))
    def And(a,b):
        z=c.var(('and',*sorted((a,b))));c.add(-z,a);c.add(-z,b);c.add(z,-a,-b);return z
    def Res(i,j):return And(E(i,j),-Q(i,j))
    def cardmax(xs,k):
        prev=[T]+[Z]*(k+1)
        for x in xs:
            new=[T]
            for j in range(1,k+2):
                b=And(x,prev[j-1]);z=-And(-prev[j],-b);new.append(z)
            prev=new
        c.add(-prev[-1])
    for i,j in combinations(V,2):
        e=E(i,j); c.add(-Q(i,j),e); c.add(-Q(j,i),e)
        fs=[F(i,j,k) for k in V if k not in (i,j)];c.max(fs,2)
        for f in fs:c.add(-f,e)
    for i in V:
        vs=[j for j in V if j!=i]
        for j,k in combinations(vs,2):
            g=G(i,j,k);f=F(i,j,k);h=F(i,k,j)
            c.add(-g,Q(i,j));c.add(-g,Q(i,k));c.add(-g,f,h);c.add(-g,-f,-h)
            c.add(-Q(i,j),-f,g);c.add(-Q(i,k),-h,g)
        for j,k,a in combinations(vs,3):
            x,z,w=G(i,j,k),G(i,j,a),G(i,k,a)
            c.add(-x,-z,w);c.add(-x,-w,z);c.add(-z,-w,x)
        for j in vs:
            ks=[k for k in vs if k!=j]
            c.max([G(i,j,k) for k in ks],4)
            for a in combinations(ks,3):c.add(*[-G(i,j,k) for k in a],*[-F(i,k,j) for k in a])
    for i in R:
        fs=[F(y,i,j) for j in V if j not in (i,y)]
        for j in range(len(fs)):c.add(*[f for k,f in enumerate(fs) if k!=j])
    ext=[F(y,i,j) for i in R for j in range(9,13)]
    if closed:
        for f in ext:c.add(-f)
    else:cardmax(ext,4)
    for i in [y,*d]:
        vs=[j for j in V if j!=i];rr={j:Res(i,j) for j in vs}
        C={}
        for j,k in combinations(vs,2):
            z=C[j,k]=c.var(('conflict',i,j,k));a=F(i,j,k);b=F(i,k,j);c.add(-a,z);c.add(-b,z);c.add(-z,a,b)
        for a in combinations(vs,3):c.add(*[-rr[j] for j in a],*[C[j,k] for j,k in combinations(a,2)])
        for a in combinations(vs,5):c.add(*[-rr[j] for j in a],*[-C[j,k] for j,k in combinations(a,2)])
        cardmax(list(rr.values()),8)
    for i in range(6):
        s=(i+1)%6; p=(i-1)%6; r=(i+2)%6; back=(i-2)%6
        c.add(F(y,i,r));c.add(-F(y,i,p));c.add(-F(y,i,s));c.add(-F(y,i,back))
        for a,b in [(i,p),(i,s),(i,r)]:c.add(Q(a,b));c.add(Q(b,a)) if b in (p,s) else None
        c.add(F(i,p,y));c.add(F(i,p,s));c.add(F(i,s,y));c.add(F(i,s,r));c.add(F(i,r,p))
        for j in V:
            if i==j or j==y:continue
            if j in (p,s,r):c.add(G(i,y,j))
            else:c.eq(G(i,y,j),F(y,i,j))
            if j in (i,p,s,r,back):continue
            c.eq(F(i,r,j),F(y,i,j))
            c.add(-F(y,i,j),F(i,j,p));c.add(-F(y,i,j),F(i,j,s))
        if r not in d:
            for j in range(6):
                if j!=r:c.add(-F(y,i,j))
        for j in V:
            if j in (i,y):continue
            c.add(-F(i,j,y),-Q(i,j),Q(j,i))
    return c

def f(c,i,j):return c.ids[('F',min(8,i),max(8,i),j)]
def mutual(c):c.add(c.ids[('Q',6,8)],c.ids[('Q',7,8)])
def sat_opp(c):c.add(f(c,0,9));c.add(-f(c,3,9))
def def_adj(c):c.add(f(c,0,6));c.add(-f(c,1,6));c.add(-f(c,5,6))
def ext3(c):c.max([f(c,i,j) for i in range(8) for j in range(9,13)],3)
def sat_ext(c):c.add(*[f(c,i,j) for i in range(8) for j in (11,12)])

def main():
    p=argparse.ArgumentParser()
    p.add_argument('--cadical',default='cadical');p.add_argument('--checker',required=True)
    p.add_argument('--root',default='cycle6-144-out');p.add_argument('--limit',type=int,default=120)
    a=p.parse_args();root=Path(a.root);root.mkdir(exist_ok=True,parents=True)
    def run(name,d,extra=lambda c:None,expected=20):
        c=build(d);extra(c);cnf=root/(name+'.cnf');lrat=root/(name+'.lrat');cnf.write_bytes(c.dimacs())
        q=subprocess.run([a.cadical,'--quiet','--lrat','--no-binary','-t',str(a.limit),str(cnf),str(lrat)],capture_output=True,text=True)
        assert q.returncode==expected,(name,q.returncode,q.stdout,q.stderr)
        x={'name':name,'marks':d,'cnf_sha256':hashlib.sha256(cnf.read_bytes()).hexdigest(),'variables':len(c.ids),'clauses':len(c.cs),'status':'UNSAT' if expected==20 else 'SAT'}
        if expected==20:
            q=subprocess.run([a.checker,str(cnf),str(lrat)],capture_output=True,text=True)
            assert q.returncode==0,(name,q.stdout,q.stderr)
            x.update(lrat_sha256=hashlib.sha256(lrat.read_bytes()).hexdigest(),checker=q.stdout.strip());print(name,q.stdout.strip(),flush=True)
        else:
            (root/(name+'.model')).write_text(q.stdout)
            print(name,'SAT projection only',flush=True)
        return x
    rows=[]
    for d in [(),(0,),(6,),(9,),*representatives()]:
        rows.append(run('d'+('_'.join(map(str,d)) or 'empty'),d,expected=10 if d in ((6,7),(9,10)) else 20))
    for name,d,gate in [('A-nonmutual',(6,7),mutual),('A-external-not-opposite',(6,7),sat_opp),('A-internal-not-adjacent',(6,7),def_adj),('B-at-most-three-external',(9,10),ext3),('B-saturated-external',(9,10),sat_ext)]:
        rows.append(run(name,d,gate))
    assert sum(x['status']=='UNSAT' for x in rows)==15
    (root/'manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
if __name__=='__main__':main()

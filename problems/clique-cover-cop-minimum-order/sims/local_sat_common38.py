#!/usr/bin/env python3
"""Projected aligned losing-core CNF, with shared rotation guards.

All rows/columns are actual vertices. Use --min-row --target-min and test
both source orientations for unequal source sizes; or --min-row with
balanced sizes and a global minimum degree. No full-game sufficiency claim.
"""
import argparse
import itertools as I

class CNF:
    def __init__(self): self.n=0; self.clauses=[]; self.gates=[]
    def var(self): self.n+=1; return self.n
    def cl(self,*ls): self.clauses.append(tuple(ls))
    def OR(self,ls):
        ls=list(ls); v=self.var(); self.cl(-v,*ls)
        for x in ls: self.cl(v,-x)
        self.gates.append((v,False,ls)); return v
    def AND(self,ls):
        ls=list(ls); v=self.var(); self.cl(v,*(-x for x in ls))
        for x in ls: self.cl(-v,x)
        self.gates.append((v,True,ls)); return v
    def atleast(self,ls,k):
        ls=list(ls)
        if k<=0: return
        if k>len(ls): self.cl(); return
        for s in I.combinations(ls,len(ls)-k+1): self.cl(*s)
    def atleast2v(self,ls):
        # True iff two distinct input indices have true literals. Prefix OR
        # replaces the quadratic pair-gate construction.
        ls=list(ls)
        if len(ls)<2: return self.OR([])
        seen=ls[0]; pairs=[]
        for i,x in enumerate(ls[1:],1):
            pairs.append(self.AND([seen,x]))
            if i+1<len(ls): seen=self.OR([seen,x])
        return self.OR(pairs)
    def lex(self,a,b):
        eq=None
        for x,y in zip(a,b):
            if eq is None: self.cl(-x,y)
            else: self.cl(-eq,-x,y)
            t=self.OR([self.AND([x,y]),self.AND([-x,-y])])
            eq=t if eq is None else self.AND([eq,t])
    def write(self,path):
        with open(path,'w') as f:
            f.write(f'p cnf {self.n} {len(self.clauses)}\n')
            for cl in self.clauses: f.write(' '.join(map(str,cl))+' 0\n')
    def evaluate(self,primary):
        val=dict(primary)
        def lit(x): return val[abs(x)] == (x>0)
        for v,isand,ls in self.gates: val[v]=(all if isand else any)(lit(x) for x in ls)
        if len(val)!=self.n: raise ValueError('incomplete assignment')
        for i,cl in enumerate(self.clauses,1):
            if not any(lit(x) for x in cl): raise ValueError(f'positive control fails clause {i}: {cl}')
        print('positive control: all',len(self.clauses),'clauses satisfied',flush=True)

def generate(na,nb,nc,d,minrow=False,targetmin=False,common=True):
    F=CNF(); A=range(na); B=range(nb); C=range(nc)
    U=[[F.var() for a in A] for i in B]; V=[[F.var() for a in A] for j in C]
    X=[[[F.var() for a in A] for j in C] for i in B]
    Y=[[F.var() for i in B] for a in A]; Z=[[F.var() for j in C] for a in A]
    q=2 if targetmin else d
    for M in [U,V]:
        for row in M:
            F.atleast(row,d); F.atleast([-x for x in row],2)
        for col in zip(*M):
            F.atleast(col,q); F.atleast([-x for x in col],2)
    if minrow:
        if not 0<d<na: raise ValueError('bad min row')
        for a in A: F.cl(U[0][a] if a<d else -U[0][a])
        F.cl(Y[d][0])
    for M,lo in [(U,int(minrow)),(V,0)]:
        for i in range(lo,len(M)-1): F.lex(M[i],M[i+1])
    groups=[list(range(d)),list(range(d+1,na))] if minrow else [list(A)]
    for grp in groups:
        for a,b in zip(grp,grp[1:]): F.lex([row[a] for row in U+V],[row[b] for row in U+V])
    for i,j in I.product(B,C):
        F.cl(*X[i][j]); F.cl(*(F.AND([U[i][a],-V[j][a]]) for a in A)); F.cl(*(F.AND([V[j][a],-U[i][a]]) for a in A))
        for a in A: F.cl(-X[i][j][a],-U[i][a]); F.cl(-X[i][j][a],-V[j][a])
    for a in A:
        F.cl(*(X[i][j][a] for i,j in I.product(B,C)))
        F.atleast(Y[a],2); F.atleast(Z[a],2)
        for i in B: F.cl(-Y[a][i],-U[i][a])
        for j in C: F.cl(-Z[a][j],-V[j][a])
    for i in B: F.cl(*(Y[a][i] for a in A))
    for j in C: F.cl(*(Z[a][j] for a in A))
    RY={}; RZ={}
    for r,w,j in I.product(B,B,C): RY[r,w,j]=F.OR(F.AND([U[r][a],X[w][j][a]]) for a in A)
    for r,w,i in I.product(C,C,B): RZ[r,w,i]=F.OR(F.AND([V[r][a],X[i][w][a]]) for a in A)
    for x,r,w,j in I.product(A,B,B,C): F.cl(-Y[x][r],-U[w][x],RY[r,w,j])
    for x,r,w,i in I.product(A,C,C,B): F.cl(-Z[x][r],-V[w][x],RZ[r,w,i])
    # New: a single witness C_c0 for Y[x,r] supplies its entire B
    # neighborhood, simultaneously for EVERY j with V[j,x]. Likewise Z.
    if common:
        for x,r in I.product(A,B):
            g=[F.AND(F.OR([-V[j][x],RY[r,w,j]]) for j in C) for w in B]
            for sub in I.combinations(g,nb-q+1): F.cl(-Y[x][r],*sub)
        for x,r in I.product(A,C):
            g=[F.AND(F.OR([-U[i][x],RZ[r,w,i]]) for i in B) for w in C]
            for sub in I.combinations(g,nc-q+1): F.cl(-Z[x][r],*sub)
    else:
        for x,r,j in I.product(A,B,C):
            for sub in I.combinations(B,nb-q+1): F.cl(-Y[x][r],-V[j][x],*(RY[r,w,j] for w in sub))
        for x,r,i in I.product(A,C,B):
            for sub in I.combinations(C,nc-q+1): F.cl(-Z[x][r],-U[i][x],*(RZ[r,w,i] for w in sub))
    QB={}; QC={}; QB2={}; QC2={}
    for x,a in I.product(A,repeat=2):
        ls=[F.AND([Y[x][r],U[r][a]]) for r in B]; QB[x,a]=F.OR(ls); QB2[x,a]=F.atleast2v(ls)
        ls=[F.AND([Z[x][r],V[r][a]]) for r in C]; QC[x,a]=F.OR(ls); QC2[x,a]=F.atleast2v(ls)
    for i,j,a,x in I.product(B,C,A,A):
        F.cl(-X[i][j][a],-U[i][x],QB2[x,a]); F.cl(-X[i][j][a],-U[i][x],QC[x,a]); F.cl(-X[i][j][a],-V[j][x],QC2[x,a]); F.cl(-X[i][j][a],-V[j][x],QB[x,a])
    for M,P,R in [(U,Y,B),(V,Z,C)]:
        diff={(r,w):F.atleast2v([F.AND([M[r][a],-M[w][a]]) for a in A]) for r,w in I.product(R,repeat=2) if r!=w}
        for x,r,w in I.product(A,R,R):
            if r!=w: F.cl(-P[x][r],-M[w][x],diff[r,w])
    return F,(U,V,X,Y,Z)

def control(F,ids,minrow):
    n=13; D={0,1,4,6}; R=range(n)
    def edge(c,a,d,b):
        if c==d: return True
        if (d-c)%3==1: return (b-a)%n in D
        return (a-b)%n in D
    def safe(c,r,i,j): return not edge(c,r,(c+1)%3,i) and not edge(c,r,(c+2)%3,j)
    for c,i,j in I.product(range(3),R,R):
        if not any(safe(c,r,i,j) for r in R): raise ValueError('no initial start')
        for r in R:
            if not safe(c,r,i,j): continue
            for vac in [(c+1)%3,(c+2)%3]:
                p,q=(vac+1)%3,(vac+2)%3
                for x,y in I.product(R,repeat=2):
                    if (edge((c+1)%3,i,p,x) and edge((c+2)%3,j,q,y)) or (edge((c+1)%3,i,q,y) and edge((c+2)%3,j,p,x)):
                        if not any(edge(c,r,vac,t) and safe(vac,t,x,y) for t in R): raise ValueError('control not a safe invariant')
    pa=list(R); pb=list(R); pc=list(R)
    if minrow:
        row=[a for a in R if edge(1,0,0,a)]
        x=next(a for a in R if a not in row and any(safe(1,0,j,a) for j in R))
        pa=row+[x]+[a for a in R if a not in row and a!=x]
    def mat(): return [[int(edge(1,i,0,a)) for a in pa] for i in pb]+[[int(edge(2,j,0,a)) for a in pa] for j in pc]
    while True:
        old=mat(); lo=int(minrow)
        pb[lo:]=sorted(pb[lo:],key=lambda i:[edge(1,i,0,a) for a in pa]); pc[:]=sorted(pc,key=lambda j:[edge(2,j,0,a) for a in pa])
        groups=[(0,4),(5,n)] if minrow else [(0,n)]
        for l,h in groups: pa[l:h]=sorted(pa[l:h],key=lambda a:[edge(1,i,0,a) for i in pb]+[edge(2,j,0,a) for j in pc])
        new=mat()
        if new==old: break
        if new>old: raise ValueError('nondecreasing symmetry sort')
    U,V,X,Y,Z=ids; val={}
    for i,a in I.product(R,repeat=2): val[U[i][a]]=edge(1,pb[i],0,pa[a]); val[V[i][a]]=edge(2,pc[i],0,pa[a])
    for i,j,a in I.product(R,repeat=3): val[X[i][j][a]]=safe(0,pa[a],pb[i],pc[j])
    for a,i in I.product(R,repeat=2): val[Y[a][i]]=any(safe(1,pb[i],j,pa[a]) for j in R); val[Z[a][i]]=any(safe(2,pc[i],pa[a],j) for j in R)
    F.evaluate(val)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('A',type=int); p.add_argument('B',type=int); p.add_argument('C',type=int); p.add_argument('D',type=int); p.add_argument('out'); p.add_argument('--min-row',action='store_true'); p.add_argument('--target-min',action='store_true'); p.add_argument('--control',action='store_true'); p.add_argument('--no-common',action='store_true'); a=p.parse_args()
    F,ids=generate(a.A,a.B,a.C,a.D,a.min_row,a.target_min,not a.no_common); F.write(a.out); print('CNF',F.n,len(F.clauses),a.out,flush=True)
    if a.control:
        if (a.A,a.B,a.C,a.D)!=(13,13,13,4): raise ValueError('control is 13,13,13,4')
        control(F,ids,a.min_row)

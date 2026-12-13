"""First-pass layout-count test for e=4, B=3, K=4, t>=15 (E=3,L=7)."""
from itertools import product
from functools import lru_cache
import sys
from fzero import shapes
from z3s import run, version
from chain_smt import sm, add, sub, And, Or, eq, le, lt, ge, ite, distinct

@lru_cache(None)
def surjections(U,N):
    return tuple(f for f in product(range(U),repeat=N) if len(set(f))==U)

class CountE4K4:
    def __init__(self,shape):
        self.shape=shape; self.U=len(shape)//2; self.E=3; self.N=7
        self.lines=[]; self.par=[1]; self.weights=[]
        self.out('(set-logic QF_LIA)'); self.out('(set-option :timeout 60000)')
        self.const('a0',1)
        for i,(a,b) in enumerate(zip(shape,shape[1:]),1):
            self.par.append(self.par[-1]^(a==b)); m=1 if a==b else 2
            if i>=2*self.U-self.E+1: self.const('a'+str(i),add('a'+str(i-1),m))
            else:
                self.decl('g'+str(i)); self.ass(ge('g'+str(i),0))
                self.const('a'+str(i),add('a'+str(i-1),m,sm('*',2,'g'+str(i))))
        self.A=['a'+str(i) for i in range(2*self.U)]
        self.S=[a for a,x in zip(self.A,shape) if x==1]
        self.T=[a for a,x in zip(self.A,shape) if x==-1]
        self.tp=[p for p,x in zip(self.par,shape) if x==-1]
        self.sp=[p for p,x in zip(self.par,shape) if x==1]
        self.const('n',sub(self.T[-self.E],1))
        self.ass(ge('n',26)); self.ass(eq(sm('mod','n',2),0))
        self.D=[]
        for i in range(self.N):
            self.decl('d'+str(i)); self.ass(ge('d'+str(i),1))
            self.D.append(self.const('D'+str(i),sm('*',2,'d'+str(i))))
        self.ass(eq(add(*self.D),sub(add(*self.T),add(*self.S))))
    def out(self,s): self.lines.append(s)
    def ass(self,s): self.out(sm('assert',s))
    def const(self,n,v): self.out('(define-fun '+n+' () Int '+str(v)+')'); return n
    def decl(self,n): self.out('(declare-const '+n+' Int)'); return n
    def paths(self):
        z=[]; h=0; down=-1
        for x in self.shape:
            h+=x
            if x==-1:
                down+=1
                if h==0: z.append(down)
        for f in surjections(self.U,self.N):
            pos=[f.index(x) for x in range(self.U)]
            if any(not pos[self.U-1-i]<pos[self.U-2-i] for i in range(self.E-1)): continue
            if f[0] not in z: continue
            yield f
    def newpath(self,k,f):
        p='p'+str(k)+'_'; inds=[[i for i in range(self.N) if f[i]==g] for g in range(self.U)]
        L=[self.const(p+'l'+str(g),sub(self.T[g],add(*(self.D[i] for i in ii)))) for g,ii in enumerate(inds)]
        ok=[Or(*(eq(L[g],s) for s,sp in zip(self.S,self.sp) if sp==self.tp[g])) for g in range(self.U)]
        ok.append(distinct(*L)); cur=self.T.copy()
        for i,g in enumerate(f):
            b=cur[g]; s=self.const(p+'s'+str(i),sub(b,self.D[i])); ok.append(le(s,'n'))
            for h in range(self.U):
                if h==g or i>inds[h][-1]: continue
                ok.append(Or(lt(b,L[h]),gt(b,cur[h]))); ok.append(distinct(s,L[h],cur[h]))
            cur[g]=s
        self.weights.append(self.const(p+'w',ite(And(*ok),1,0)))
    def build(self,threshold=156):
        fs=list(self.paths())
        for k,f in enumerate(fs): self.newpath(k,f)
        self.const('W',add(*self.weights)); self.ass(gt('W',threshold)); self.out('(check-sat)')
        return '\\n'.join(self.lines)+'\\n',len(fs)

def run_case(U,k):
    shape=list(shapes(U,3))[k]
    g=CountE4K4(shape); txt,paths=g.build()
    return ''.join('+' if x==1 else '-' for x in shape),paths,run(txt).strip()

if __name__=='__main__':
    U=int(sys.argv[1]) if len(sys.argv)>1 else 7
    if len(sys.argv)>2 and sys.argv[2]=='all':
        for k in range(len(list(shapes(U,3)))):
            print(U,k,*run_case(U,k),flush=True)
    else:
        k=int(sys.argv[2]) if len(sys.argv)>2 else 0
        print('Z3',version().decode(),run_case(U,k),flush=True)

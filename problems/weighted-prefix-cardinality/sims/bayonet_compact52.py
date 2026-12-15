#!/usr/bin/env python3
"""Compact exact shifted-tail bayonet exclusions (A52).

The fixed-m queries are exact, the unbounded-m queries are relaxations
containing every actual UD code. Only UNSAT of every case is a certificate.
One selected endpoint pair per required word avoids a quadratic blowup
in inactive candidate vertices. All integer variables are unbounded.
"""
import itertools as it
import sys
from bayonet_shifted_ud78 import init, run, AND, OR, eq, add, lt, NOT, imp, cp

def sub(a,b):return f"(- {a} {b})"
def le(a,b):return f"(<= {a} {b})"
def neq(a,b):return NOT(eq(a,b))

class Model:
    def __init__(self,timeout):
        self.txt=init(timeout);self.vars=[]
    def dec(self,name,kind="Int"):
        self.txt.append(f"(declare-const {name} {kind})")
        self.vars.append(name)
        return name
    def ass(self,*forms):
        for f in forms:self.txt.append(f"(assert {f})")
    def pair(self,name,total):
        i=self.dec(name+"i");j=self.dec(name+"j")
        self.ass(le(0,i),le(0,j),eq(add(i,j),total))
        return i,j
    def pairwise(self,rows):
        for i,j in rows:
            pass
        for (i,j),(u,v) in it.combinations(rows,2):
            self.ass(OR(neq(i,u),neq(j,v)),cp(i,j,u,v))
    def solve(self,name):
        return run(self.txt,name,self.vars)

def fixed(m,prof,timeout):
    M=Model(timeout);rows=[]
    M.ass(NOT("(S 1)"))
    for s in range(m+len(prof)):
        count=1 if s<m else prof[s-m]
        block=[M.pair(f"p{s}_{i}_",s) for i in range(count)]
        for (i,j),(u,v) in zip(block,block[1:]):M.ass(lt(i,u))
        rows+=block
    M.pairwise(rows)
    return M.solve(f"fixed m={m} {prof}")

def tilings(L):
    """All pairs of small axes with unique coverage 0..L, 1 in A."""
    def walk(s,A,B):
        if s>L:
            da={abs(a-b) for a,b in it.combinations(A,2)}
            db={abs(a-b) for a,b in it.combinations(B,2)}
            if not da&db:yield A,B
            return
        n=sum(a+b==s for a in A for b in B)
        if n>1:return
        if n==1:yield from walk(s+1,A,B)
        else:
            yield from walk(s+1,A+[s],B)
            if s!=1:yield from walk(s+1,A,B+[s])
    yield from walk(1,[0],[0])

def symbolic(prof,A0,B0,timeout):
    L=len(prof)-1
    M=Model(timeout)
    m=M.dec("m");M.ass(lt(L,m),NOT("(S 1)"))
    A=[(str(a),"true") for a in A0]
    B=[(str(b),"true") for b in B0]
    # Every actual low pair m-d has its unique axis representation.
    for d in range(1,L+2):
        a,b=M.pair(f"prev{d}_",sub(m,d))
        A.append((a,"true"));B.append((b,"true"))
    tails=[];charges=[]
    for s,n in enumerate(prof):
        block=[]
        for t in range(n):
            key=f"t{s}_{t}_"
            i,j=M.pair(key,add(m,s));block.append((i,j))
            interior=AND(lt(i,m),lt(j,m))
            aa=M.dec(key+"a");bb=M.dec(key+"b")
            u=M.dec(key+"u");v=M.dec(key+"v")
            # In actual interior words, decompose both endpoints via
            # the saturated low axes: i=aa+u, j=bb+v.
            M.ass(imp(interior,AND(lt(0,aa),lt(aa,m),
                  lt(0,bb),lt(bb,m),OR(*[eq(u,x) for x in B0]),
                  OR(*[eq(v,x) for x in A0]),eq(i,add(aa,u)),
                  eq(j,add(bb,v)),le(m,add(aa,bb)))))
            A.append((aa,interior));B.append((bb,interior))
            # Selected axis words are additional actual axis elements.
            A.append((i,eq(j,0)));B.append((j,eq(i,0)))
            charges.append((interior,add(aa,bb)))
        for (i,j),(u,v) in zip(block,block[1:]):M.ass(lt(i,u))
        tails+=block
    # At most one selected interior pair per charge sum: uniqueness
    # of A+B forces the same aa,bb; distinct shifts are incompatible.
    for (c,x),(d,y) in it.combinations(charges,2):
        M.ass(imp(AND(c,d),neq(x,y)))
    for T,small,inside in [(A,A0,False),(B,B0,True)]:
        for x,c in T:
            M.ass(imp(c,le(0,x)))
            M.ass(imp(AND(c,le(x,L)),OR(*[eq(x,y) for y in small])))
        for (x,c),(y,d) in it.combinations(T,2):
            val=f"(S (ad {x} {y}))"
            M.ass(imp(AND(c,d,neq(x,y)),val if inside else NOT(val)))
    # Every active low product must be an actual codeword.
    for a,c in A:
        for b,d in B:
            cond=AND(c,d,lt(add(a,b),m))
            for i,j in tails:M.ass(imp(cond,cp(i,j,a,b)))
    M.pairwise(tails)
    return M.solve(f"symbolic m>{L} A={A0} B={B0} {prof}")

if __name__=="__main__":
    prof=list(map(int,sys.argv[1].split(",")))
    timeout=int(sys.argv[2]) if len(sys.argv)>2 else 60000
    assert prof[0]==0 and all(x>=0 for x in prof)
    results=[fixed(m,prof,timeout) for m in range(len(prof))]
    for A,B in tilings(len(prof)-1):results.append(symbolic(prof,A,B,timeout))
    print("PROFILE",prof,"statuses",results,flush=True)
    if any(x!="unsat" for x in results):sys.exit(1)
    print("CERTIFIED_LITERAL_EXCLUSION",prof,len(results),"UNSAT cases",flush=True)

#!/usr/bin/env python3
"""Polynomial topology compiler and exact Artin--Schreier tower witnesses.
Requires spectrum_agent6.py, standard library only.
"""
from collections import defaultdict, deque
from itertools import combinations, product
import hashlib
import random
from spectrum_agent6 import Field, Diagram

class FastField(Field):
    def inv(self,x):
        assert x
        a,b=x,self.p; u,v=1,0
        while a!=1:
            j=a.bit_length()-b.bit_length()
            if j<0:a,b=b,a;u,v=v,u;j=-j
            a^=b<<j;u^=v<<j
        while u>=self.q:u^=self.p<<(u.bit_length()-self.p.bit_length())
        return u
    def pow(self,a,n):
        if n==self.q-2 and a:return self.inv(a)
        return super().pow(a,n)

class Topology:
    """The same labelled gadget graph as Diagram, without any field or solution."""
    def __init__(self):
        self.points={'I'};self.lines={'J'};self.edges={('I','J')};self.serial=0
    def prefix(self):
        self.serial+=1;return str(self.serial)+':'
    def patch(self,t,pts,groups):
        assert not self.points.intersection(pts)
        self.points.update(pts)
        for i,g in enumerate(groups):
            l=t+'l'+str(i);assert l not in self.lines
            self.lines.add(l);self.edges.update((p,l) for p in g)
        assert all(p in self.points for g in groups for p in g)
    def carrier(self,x=None):
        t=self.prefix();a=tuple(t+k for k in '01v')
        self.patch(t,a,[('I',)+a]);return a
    def equal(self,a,b):
        t=self.prefix();m=tuple(t+k for k in '01v');ca,cb=t+'a',t+'b'
        self.patch(t,m+(ca,cb),[('I',)+m]+[(g[i],m[i],c) for g,c in ((a,ca),(b,cb)) for i in range(3)])
    def add(self,A,B,C):
        t=self.prefix();a,b,c=[tuple(t+j+k for k in '01v') for j in 'abc']
        self.patch(t,a+b+c,[('I',)+g for g in (a,b,c)]+[(a[0],b[0],c[0]),(a[1],b[0],c[1]),(a[0],b[1],c[1]),(a[2],b[2],c[2])])
        for g,G in zip((a,b,c),(A,B,C)):self.equal(g,G)
    def mul(self,A,B,C):
        t=self.prefix();a=tuple(t+'a'+k for k in '01v');c=tuple(t+'c'+k for k in '01yz');X=t+'X'
        self.patch(t,a+c+(X,),[('I',)+a,('I',)+c,(a[0],c[0],X),(a[1],c[2],X),(a[2],c[3],X)])
        for g,G in ((a,A),(c[:3],B),((c[0],c[1],c[3]),C)):self.equal(g,G)
    def zero_sum(self,terms):
        a=self.carrier();old=a
        for t in terms:
            new=self.carrier();self.add(old,t,new);old=new
        self.equal(a,old)
    def validate(self):
        # Structural girth >=6: no two lines share two points.
        adj=defaultdict(set)
        for p,l in self.edges:adj[l].add(p);adj[p].add(l)
        seen=set()
        for l in self.lines:
            for i,j in combinations(sorted(adj[l]),2):
                assert (i,j) not in seen;seen.add((i,j))
        allv=self.points|self.lines;done={'I'};todo=deque(done)
        while todo:
            for v in adj[todo.popleft()]:
                if v not in done:done.add(v);todo.append(v)
        assert done==allv
        return hashlib.sha256('\n'.join(p+' '+l for p,l in sorted(self.edges)).encode()).hexdigest()


def compile_graph(w,ops,constants,zeros,values=None,F=None,rng=None):
    if values is None:
        G=Topology();pairs=[(G.carrier(),G.carrier()) for _ in range(w)]
    else:
        assert F and rng and len(values)==w
        assert all(values[i]==v for i,v in constants) and all(values[i]==0 for i in zeros)
        assert all((values[i]^values[j] if op=='+' else F.mul(values[i],values[j]))==values[k] for op,i,j,k in ops)
        for _ in range(1000):
            a=[rng.randrange(F.q) for _ in values];b=[v^s for v,s in zip(values,a)]
            if any(s in (0,1) for s in a+b):continue
            if any(F.mul(s,t) in (0,1) for op,i,j,k in ops if op=='*' for s in (a[i],b[i]) for t in (a[j],b[j])):continue
            break
        else:raise AssertionError('mask search')
        G=Diagram(F,rng);pairs=[(G.carrier(s),G.carrier(t)) for s,t in zip(a,b)]
    for i,v in constants:
        A,B=pairs[i];G.equal(A,B if not v else (B[1],B[0],B[2]))
    for op,i,j,k in ops:
        if op=='+':terms=list(pairs[i]+pairs[j]+pairs[k])
        else:
            terms=[]
            for A in pairs[i]:
                for B in pairs[j]:
                    C=G.carrier(None if values is None else F.mul(G.val(A),G.val(B)))
                    G.mul(A,B,C);terms.append(C)
            terms+=list(pairs[k])
        G.zero_sum(terms)
    for i in zeros:G.equal(*pairs[i])
    return G


def counts(w,ops,constants,zeros):
    a=sum(op=='+' for op,*_ in ops);b=len(ops)-a;c=len(constants)+len(zeros)
    n=2+8*w+352*a+564*b+12*c
    e=1+8*w+590*a+942*b+22*c
    return n,e


def build_sat(nvars,clauses):
    # Wires 0..nvars-1 hold Boolean variables. Wire nvars is one.
    w=nvars+1;one=nvars;ops=[];zeros=[]
    def gate(op,i,j):
        nonlocal w
        k=w;w+=1;ops.append((op,i,j,k));return k
    for i in range(nvars):zeros.append(gate('+',gate('*',i,i),i))
    for clause in clauses:
        # literal falsity: 1+x for positive, x for negative.
        falsity=[gate('+',one,abs(t)-1) if t>0 else abs(t)-1 for t in clause]
        v=falsity[0]
        for u in falsity[1:]:v=gate('*',v,u)
        zeros.append(v)
    return w,ops,[(one,1)],zeros


def eval_sat(nvars,circ,assignment):
    w,ops,consts,zeros=circ;V=list(assignment)+[1]+[None]*(w-nvars-1)
    for op,i,j,k in ops:V[k]=V[i]^V[j] if op=='+' else V[i]*V[j]
    return V if all(V[i]==0 for i in zeros) else None


def solve_as(F,a):
    """Solve x^2+x=a by exact F2-linear elimination in the field basis."""
    basis={}
    for j in range(F.m):
        x=1<<j;y=F.mul(x,x)^x
        while y:
            i=y.bit_length()-1
            if i not in basis:basis[i]=(y,x);break
            u,v=basis[i];y^=u;x^=v
    x=0;y=a
    while y:
        i=y.bit_length()-1
        if i not in basis:return None
        u,v=basis[i];y^=u;x^=v
    assert F.mul(x,x)^x==a
    return x


def trace(F,a,d):
    x=a;t=0
    for _ in range(d):t^=x;x=F.mul(x,x)
    assert x==a and t in (0,1)
    return t


def tower(k,F=None):
    w=1;ops=[];zeros=[];constants=[(0,1)];a=0;vals=[1] if F else None
    def wire(value=None):
        nonlocal w
        i=w;w+=1
        if F:vals.append(value)
        return i
    def gate(op,i,j):
        p=wire((vals[i]^vals[j] if op=='+' else F.mul(vals[i],vals[j])) if F else None)
        ops.append((op,i,j,p));return p
    for i in range(1,k+1):
        if F:
            assert F.m%(1<<i)==0
            assert trace(F,vals[a],1<<(i-1))==1
            x=solve_as(F,vals[a]);assert x is not None
            assert F.pow(x,1<<(1<<(i-1)))!=x
            assert F.pow(x,1<<(1<<i))==x
        else:x=None
        u=wire(x);zeros.append(gate('+',gate('+',gate('*',u,u),u),a))
        if i<k:a=gate('*',a,u)
    return (w,ops,constants,zeros),vals


def check_topology(circ):
    G=compile_graph(*circ);d=G.validate();n=len(G.points)+len(G.lines);e=len(G.edges)
    assert (n,e)==counts(*circ)
    return G,d,n,e


def witness(circ,values,F,rng):
    T,d,n,e=check_topology(circ)
    G=compile_graph(*circ,values=values,F=F,rng=rng)
    assert G.validate()==d and set(G.points)==T.points and set(G.lines)==T.lines and G.edges==T.edges
    h=G.lift(G.determinant_vectors());assert h==(1+2*n+2*e,2*n+5*e)
    print(f'witness m={F.m} modulus={F.p:#x} L={n}v/{e}e H={h[0]}v/{h[1]}e digest={d}',flush=True)
    return h


def test_topologies():
    sat=build_sat(3,[(1,-2,3),(-1,2,-3)])
    unsat=build_sat(1,[(1,),(-1,)])
    for label,circ,n in [('SAT',sat,3),('UNSAT',unsat,1)]:
        G,d,nv,ne=check_topology(circ)
        sols=[a for a in product((0,1),repeat=n) if eval_sat(n,circ,a) is not None]
        print(label,'solutions',sols,'L',nv,ne,'digest',d,flush=True)
        assert bool(sols)==(label=='SAT')
    for k in range(1,9):
        circ,_=tower(k);G,d,n,e=check_topology(circ)
        assert (n,e)==(1884*k-550,3126*k-919)
        print(f'tower k={k} required divisor={1<<k} L={n}v/{e}e H={1+2*n+2*e}v/{2*n+5*e}e',flush=True)

if __name__=='__main__':
    import sys
    if len(sys.argv)==1:test_topologies()
    elif sys.argv[1]=='sat':
        circ=build_sat(3,[(1,-2,3),(-1,2,-3)]);a=tuple(map(int,sys.argv[2]))
        rng=random.Random(6320+int(sys.argv[2]));F=FastField(31,rng)
        witness(circ,eval_sat(3,circ,a),F,rng)
    elif sys.argv[1]=='tower':
        k,m=map(int,sys.argv[2:]);rng=random.Random(9000+k);F=FastField(m,rng)
        circ,vals=tower(k,F);witness(circ,vals,F,rng)

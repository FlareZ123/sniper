#!/usr/bin/env python3
"""Exact classification for noncyclic non-elementary abelian B of order <=32.
The C4 x C4 case is in the separate check-c4square-classification-agent21.py.
No random search or external automorphism solver is used here.
"""
from itertools import product
from pathlib import Path
import sys

# moduli: (|Aut B|, number of involutions incl. id, triples, classes, positives,
#          negative classes beyond P1/P2/A, natural shifts checked)
EXPECTED={
 (4,2):(8,6,96,31,8,8,12),
 (8,2):(16,12,272,55,34,5,18),
 (4,2,2):(192,44,1440,65,38,10,16),
 (16,2):(32,16,512,59,43,0,26),
 (8,4):(128,48,1664,117,100,0,26),
 (4,4,2):(1536,160,9088,160,152,0,2),
 (4,2,2,2):(21504,576,41088,105,88,4,8),
}
MASKS={}
for line in Path(__file__).with_name('pure2-small-masks-agent21.txt').read_text().splitlines():
    m,body=line.split();mod=tuple(map(int,m.split('.')));rows=[p.split(':') for p in body.split(',')]
    assert mod not in MASKS
    MASKS[mod]={int(i):(int(r,16),int(w,16)) for i,r,w in rows}
    assert len(MASKS[mod])==len(rows)
assert set(MASKS)==set(EXPECTED)

class Case:
    def __init__(self,mod):
        self.mod=mod; self.P=P=list(product(*(range(m) for m in mod)))
        self.n=n=len(P); self.I=I=tuple(range(n));self.E=set(I);idx={x:i for i,x in enumerate(P)}
        self.add=A=[[idx[tuple((a+b)%m for a,b,m in zip(x,y,mod))] for y in P] for x in P]
        self.neg=neg=tuple(idx[tuple(-a%m for a,m in zip(x,mod))] for x in P)
        self.gens=tuple(idx[tuple(int(j==i) for j in range(len(mod)))] for i in range(len(mod)))
        times=[[0]*n for _ in range(max(mod)+1)]
        for k in range(1,len(times)):
            for x in I:times[k][x]=A[times[k-1][x]][x]
        self.GL=GL=[]
        # Every homomorphism is determined by the images of the cyclic generators,
        # satisfying exactly the order-divisibility constraints.
        for G in product(*(tuple(x for x in I if times[m][x]==0) for m in mod)):
            image=[]
            for p in P:
                x=0
                for k,g in zip(p,G):x=A[x][times[k][g]]
                image.append(x)
            if len(set(image))==n:GL.append(tuple(image))
        GL.sort();assert len(GL)==len(set(GL))==EXPECTED[mod][0]
        inv={g:tuple(g.index(i) for i in I) for g in GL}
        invols=[g for g in GL if all(g[g[i]]==i for i in I)]
        assert len(invols)==EXPECTED[mod][1]
        # Derive a generating set and explicitly check its closure is all Aut B.
        generating=[];generated={I}
        for h in GL:
            if h in generated:continue
            generating.append(h);front=list(generated)
            while front:
                x=front.pop()
                for y in generating:
                    xy=tuple(y[x[i]] for i in I)
                    if xy not in generated:generated.add(xy);front.append(xy)
        assert generated==set(GL)
        # Changing the outside generator adds an element of D=(beta-id)B to v.
        Ds=[{A[g[x]][neg[x]] for x in I} for g in invols]
        reps=[tuple(min(A[v][d] for d in D) for v in I) for D in Ds]
        gi={g:i for i,g in enumerate(invols)}
        conj=[[gi[tuple(h[g[inv[h][i]]] for i in I)] for h in generating] for g in invols]
        raw={(i,c,v) for i,g in enumerate(invols) for c in I if A[c][c]==0 and g[c]==c
             for v in I if A[g[v]][v]==0}
        remaining={(i,c,reps[i][v]) for i,c,v in raw}
        assert len(raw)==sum(len(Ds[i]) for i,c,v in remaining)==EXPECTED[mod][2]
        self.classes=classes=[]
        while remaining:
            x=min(remaining);orb={x};front=[x]
            while front:
                i,c,v=front.pop()
                for j,h in enumerate(generating):
                    k=conj[i][j];z=(k,h[c],reps[k][h[v]])
                    if z not in orb:orb.add(z);front.append(z)
            assert orb<=remaining;remaining-=orb;i,c,v=x
            classes.append((invols[i],c,v,sum(len(Ds[k]) for k,_,_ in orb)))
        assert len(classes)==EXPECTED[mod][3] and sum(s for _,_,_,s in classes)==len(raw)

    def params(self,g,c,v):
        A,neg,I=self.add,self.neg,self.I
        D={A[g[x]][neg[x]] for x in I};L=D|{A[v][d] for d in D}
        K={x for x in I if A[g[x]][x]==0};p=tuple(neg[g[x]] for x in I)
        t=tuple(A[g[x]][A[v][c]] for x in I)
        return D,L,K,p,t

    def known_obstruction(self,g,c,v):
        A,neg,I=self.add,self.neg,self.I;D,L,K,p,t=self.params(g,c,v)
        double={A[x][x] for x in I};Z={x for x in I if A[x][x]==0}
        if g==I and v!=c:return True
        if K==L and self.n//len(K)<=2:return True
        if len(double)==2 and K==Z and g!=I:
            delta={A[p[x]][neg[x]] for x in I};assert len(delta)==2
            if A[v][c] in (double|delta)-{0}:return True
        return False

    def orbits(self,S,*fs):
        S=set(S);out=[]
        while S:
            x=min(S);o={x};todo=[x]
            while todo:
                y=todo.pop()
                for f in fs:
                    z=f[y]
                    if z not in o:o.add(z);todo.append(z)
            assert o<=S;S-=o;out.append(o)
        return out

    def group(self,c):
        n,A,neg=self.n,self.add,self.neg;H=2*n
        def mul(x,y):
            e,p=divmod(x,n);f,q=divmod(y,n)
            return (e^f)*n+A[A[p][q if not e else neg[q]]][c if e and f else 0]
        M=[[mul(x,y) for y in range(H)] for x in range(H)]
        inv=[row.index(0) for row in M]
        return M,inv

    def positive(self,g,c,v,rm,wm):
        n,A,I=self.n,self.add,self.I;H=2*n;D,L,K,p,t=self.params(g,c,v)
        assert 0<=rm<1<<n and 0<=wm<1<<n
        R={x for x in I if rm>>x&1};W={x for x in I if wm>>x&1};F=self.E-W
        assert not R&L and {p[x] for x in R}==R and {t[x] for x in W}==W
        G,inv=self.group(c);sig=list(g)+[n+A[g[x]][v] for x in I]
        assert all(sig[sig[x]]==x for x in range(H))
        assert all(sig[G[x][y]]==G[sig[x]][sig[y]] for x in range(H) for y in range(H))
        T=R|{n+x for x in F};M=[[G[y][inv[x]] in T for y in range(H)] for x in range(H)]
        X=[[M[x][sig[y]] for y in range(H)] for x in range(H)]
        assert all(not X[x][x] for x in range(H))
        assert all(X[x][y]==X[y][x] and M[x][y]==M[sig[y]][sig[x]] for x in range(H) for y in range(H))
        assert len({tuple(row) for row in X})==H
        assert len({tuple(X[x][y] or x==y for y in range(H)) for x in range(H)})==H
        adj=[[] for _ in range(2*H)]
        for x in range(H):
            for y in range(H):
                if M[x][y]:adj[x].append(H+y);adj[H+y].append(x)
        seen={0};todo=[0]
        while todo:
            for y in adj[todo.pop()]:
                if y not in seen:seen.add(y);todo.append(y)
        assert len(seen)==2*H
        colors=[2]+[0]*(H-1)+[1]*H;prev=0
        while len(set(colors))!=2*H:
            k=len(set(colors));assert k>prev;prev=k
            d={};keys=[(colors[i],tuple(sorted(colors[j] for j in adj[i]))) for i in range(2*H)]
            colors=[d.setdefault(s,len(d)) for s in keys]
        return sum(X[0])

    def fixes_orbits(self,h,a,O):
        return all(all(self.add[h[x]][a] in o for x in o) for o in O)

    def union_bits(self,O):
        m=1<<len(O);full=(1<<m)-1;bits=[0]*self.n
        for i,o in enumerate(O):
            k=1<<i;b=full//((1<<k)+1)*(1<<k)
            for x in o:bits[x]=b
        return m,full,bits

    def fixed(self,h,q,U):
        _,full,bits=U;ok=full
        for x in self.I:ok&=full^(bits[x]^bits[self.add[h[x]][q]])
        return ok

    def negative(self,g,c,v):
        I=self.I;D,L,K,p,t=self.params(g,c,v);RO=self.orbits(self.E-L,p);WO=self.orbits(self.E,t)
        # Coarse affine map h with shifts a and q, preserving every allowed orbit.
        for h in self.GL:
            if h[c]!=c:continue
            aa=[a for a in I if self.fixes_orbits(h,a,WO)]
            if not aa:continue
            qq=[q for q in I if self.fixes_orbits(h,q,RO)]
            if any(h!=I or q or a for a in aa for q in qq):return 'universal',0,0
        # All residual cases in this data set have small orbit counts.
        assert len(RO)+len(WO)<=20
        U=self.union_bits(RO);V=self.union_bits(WO);cover=[0]*U[0]
        for h in self.GL:
            if h[c]!=c:continue
            rr=[self.fixed(h,q,U) for q in I];ww=[self.fixed(h,a,V) for a in I]
            for q in I:
                w=0
                for a in I:
                    if h!=I or q or a:w|=ww[a]
                r=rr[q]
                while r:
                    b=r&-r;r-=b;cover[b.bit_length()-1]|=w
        missing=[]
        for r,x in enumerate(cover):
            w=V[1]^x
            while w:
                b=w&-w;w-=b;missing.append((r,b.bit_length()-1))
        if not missing:return 'binary',U[0]*V[0],0
        self.full_quaternion(c,RO,WO,missing)
        return 'quaternion',U[0]*V[0],len(missing)

    def full_quaternion(self,c,RO,WO,missing):
        # Two residual classes on Q8 x C2^2. Allow affine automorphisms of the
        # full H, not just those respecting the chosen rotation subgroup.
        assert self.mod==(4,2,2) and c==8
        n=self.n;H=2*n;G,_=self.group(c);Z={x for x in self.I if self.add[x][x]==0}
        nonZ=sorted(set(range(H))-Z);Z=sorted(Z);identity=tuple(range(H))
        full=(1<<len(missing))-1;bits=[0]*H
        for i,(r,w) in enumerate(missing):
            for k,O in enumerate(RO):
                if r>>k&1:
                    for x in O:bits[x]|=1<<i
            for k,O in enumerate(WO):
                if not w>>k&1:
                    for x in O:bits[n+x]|=1<<i
        left=full
        for a,b in product(nonZ,repeat=2):
            if G[a][b]==G[b][a]:continue
            for e in Z:
                if e in (0,c):continue
                for f in Z:
                    if f in (0,c,e,G[c][e]):continue
                    h=[];ap=(0,a,c,G[a][c]);bp=(0,b)
                    for x in range(H):
                        k,z=divmod(x,n);r,s,t=self.P[z]
                        h.append(G[G[G[ap[r]][e if s else 0]][f if t else 0]][bp[k]])
                    h=tuple(h);assert len(set(h))==H
                    checked=False
                    for t in range(H):
                        if h==identity and t==0:continue
                        ok=left
                        for x in range(H):
                            ok&=full^(bits[x]^bits[G[t][h[x]]])
                            if not ok:break
                        if ok:
                            if not checked:
                                assert all(h[G[x][y]]==G[h[x]][h[y]] for x in range(H) for y in range(H))
                                checked=True
                            left^=ok
                            if not left:return
        assert not left

    def natural(self,g,c,v):
        assert c==0;A,I,neg=self.add,self.I,self.neg;D,L,K,p,t=self.params(g,c,v)
        shifts={A[v][d] for d in D}
        for vp in shifts:
            f=tuple(A[g[vp]][neg[x]] for x in I);O=self.orbits(self.E-L,p,f)
            # Exact enumeration of a witness preserving every allowed joint orbit.
            assert any((h,a) not in ((I,0),(neg,g[vp])) and self.fixes_orbits(h,a,O)
                       for h in self.GL for a in I)
        return len(shifts)


def run(mod):
    B=Case(mod);pos=MASKS[mod];expect=EXPECTED[mod];extra=natural=0;counts={};binary=full=0
    assert len(pos)==expect[4] and set(pos)<=set(range(len(B.classes)))
    for j,(g,c,v,size) in enumerate(B.classes):
        obs=B.known_obstruction(g,c,v)
        if j in pos:
            assert not obs
            result='yes degree '+str(B.positive(g,c,v,*pos[j]))
        else:
            how,count,rem=B.negative(g,c,v);binary+=count;full+=rem
            counts[how]=counts.get(how,0)+1
            extra+=not obs
            if c==0:natural+=B.natural(g,c,v)
            result='no '+how
        print(j,tuple(g[x] for x in B.gens),c,v,size,result)
    assert extra==expect[5] and natural==expect[6]
    print('PASS',mod,'classes',len(B.classes),'positive',len(pos),'negative',len(B.classes)-len(pos),
          'extra',extra,'natural shifts',natural,'negative methods',counts,
          'binary pairs',binary,'full-group residual pairs',full,flush=True)

if __name__=='__main__':
    selected=[tuple(map(int,x.split('.'))) for x in sys.argv[1:]] or list(EXPECTED)
    for mod in selected:run(mod)

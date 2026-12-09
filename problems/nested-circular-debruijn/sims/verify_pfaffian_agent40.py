"""Exact replay of the unrestricted one-step de Bruijn Pfaffian test.

Requires NumPy. All arithmetic is exact in GF(2^16), polynomial x^16+x^12+x^3+x+1.
No external solver. Exhaustive coefficient check n<=5; randomized field evaluation
with deterministic replay and direct witness checks n<=10.
"""
import argparse
import random
import numpy as np


def reference(n):
    """Euler trail of remaining (nonmonotone) n-bit arcs, followed by wrap."""
    N = 1 << (n - 1)
    U = {N - (1 << i) for i in range(n)}
    wrap = [(1 << n) - (1 << i) for i in range(n, -1, -1)][::-1]
    # wrap: 11...1, 11...10, ..., 00...0
    assert wrap[0] == 2*N-1 and wrap[-1] == 0
    banned = set(wrap)
    out = [[(v << 1) | b for b in range(2) if ((v << 1) | b) not in banned] for v in range(N)]
    vs, arcs, trail = [0], [], []
    while vs:
        v = vs[-1]
        if out[v]:
            a = out[v].pop()
            arcs.append(a)
            vs.append(a & (N-1))
        else:
            vs.pop()
            if arcs:
                trail.append(arcs.pop())
    circ = trail[::-1] + wrap
    assert len(circ) == 2*N and len(set(circ)) == 2*N
    assert all((a & (N-1)) == b >> 1 for a,b in zip(circ,circ[1:]+circ[:1]))
    H = [0]*(2*N)
    pos = [[] for _ in range(N)]
    for i,a in enumerate(circ):
        H[a] = circ[(i+1) % (2*N)]
        pos[a & (N-1)].append(i)
    M = np.zeros((N,N), dtype=np.uint32)
    for i,(a,b) in enumerate(pos):
        for j,(c,d) in enumerate(pos):
            M[i,j] = (a<c<b) != (a<d<b)
    return H,U,wrap,M


def cycles(p):
    seen = set(); ans = []
    for i in range(len(p)):
        if i in seen: continue
        c=[]; j=i
        while j not in seen:
            seen.add(j); c.append(j); j=p[j]
        assert j == i
        ans.append(c)
    return ans


def switched(H, S):
    p=H[:]; N=len(p)//2
    for s in S: p[s],p[s+N]=p[s+N],p[s]
    return p


def validate(H,U,wrap,S,T):
    N=len(H)//2; W=set(range(N))-U
    assert S <= W and T & W == W-S
    p=switched(H,S); k=switched(H,T)
    assert len(cycles(p)) == len(cycles(k)) == 1
    assert all(p[a]==b for a,b in zip(wrap,wrap[1:]))
    g=[x^1 for x in p]
    assert all(set(c)&set(wrap) for c in cycles(g))
    # Independently build a cyclic (n+1)-word and check literal prefix.
    n=N.bit_length(); m=2*N; v=0; order=[]
    for _ in range(m): order.append(v); v=p[v]
    assert v==0 and order[-n:]==wrap[:-1]
    w=[x>>(n-1) for x in order]
    assert w[:n]==[0]*n and w[-n:]==[1]*n
    # Remove the prescribed first m-n arcs of the n-state graph.
    out=[[((v<<1)&(m-1))|b for b in (0,1)] for v in range(m)]
    for i in range(m-n): out[order[i]].remove(order[i+1])
    stack=[order[m-n]]; edges=[]; trail=[]
    while stack:
        v=stack[-1]
        if out[v]:
            u=out[v].pop(); edges.append(u); stack.append(u)
        else:
            stack.pop()
            if edges: trail.append(edges.pop())
    trail.reverse()
    assert len(trail)==m+n and trail[-1]==0
    bits=w+[x&1 for x in trail]
    ext=bits[:2*m]
    assert ext[:m]==w and bits[2*m:]==ext[:n]
    val=0; q=ext+ext[:n+1]
    for b in q[:n+1]: val=(val<<1)|b
    mask=(1<<(n+1))-1; seen=set()
    for i in range(2*m):
        seen.add(val);val=((val<<1)&mask)|q[i+n+1]
    assert len(seen)==2*m
    return len(cycles(g))


def rank2(rows):
    rows=rows[:]; r=0
    while r<len(rows):
        q=next((i for i in range(r,len(rows)) if rows[i]),None)
        if q is None: break
        rows[r],rows[q]=rows[q],rows[r]
        b=rows[r]&-rows[r]
        for i in range(r+1,len(rows)):
            if rows[i]&b: rows[i]^=rows[r]
        r+=1
    return r


def exhaustive(n,H,U,wrap,M):
    N=len(M); W=set(range(N))-U
    um=sum(1<<i for i in U); wm=((1<<N)-1)^um
    rows=[sum(int(x)<<i for i,x in enumerate(row)) for row in M]
    good=[]
    for mask in range(1<<N):
        S={i for i in range(N) if mask>>i&1}
        r=rank2([rows[i]&mask for i in S]); c=len(cycles(switched(H,S)))
        assert c==1+len(S)-r
        good.append(c==1)
    witnesses=0; prefixes=set()
    for mask in range(1<<N):
        s=mask&wm; z=mask&um; t=((1<<N)-1)^mask
        coeff=good[s] and good[t] and z.bit_count()%2==0
        if coeff:
            S={i for i in W if s>>i&1}; T={i for i in range(N) if t>>i&1}
            assert len(cycles(switched(H,T)))==1
            witnesses+=1;prefixes.add(s)
    direct=set()
    for s in range(1<<N):
        if s&um or not good[s]: continue
        p=switched(H,{i for i in W if s>>i&1})
        if all(set(c)&set(wrap) for c in cycles([x^1 for x in p])): direct.add(s)
    assert prefixes==direct
    print(f'n={n}: exhaustive {1<<N} switches, {witnesses} nonzero monomials, {len(prefixes)} extendible zero-rooted words',flush=True)


class Field:
    def __init__(self):
        self.q=1<<16; self.order=self.q-1
        self.log=np.zeros(self.q,dtype=np.int32)
        self.exp=np.zeros(2*self.order,dtype=np.uint32)
        a=1; seen=set()
        for i in range(self.order):
            assert a not in seen
            seen.add(a);self.exp[i]=a;self.log[a]=i
            a<<=1
            if a&self.q: a^=0x1100B
        assert a==1 and len(seen)==self.order
        self.exp[self.order:]=self.exp[:self.order]
    def mul(self,a,b):
        a=np.asarray(a,dtype=np.uint32);b=np.asarray(b,dtype=np.uint32)
        return np.where((a!=0)&(b!=0),self.exp[self.log[a]+self.log[b]],0).astype(np.uint32)
    def inv(self,a):
        assert a
        return self.exp[self.order-self.log[a]]
    def inverse(self,A):
        N=len(A); a=np.concatenate((A.copy(),np.eye(N,dtype=np.uint32)),axis=1)
        for i in range(N):
            p=np.flatnonzero(a[i:,i])
            if not len(p):return None
            j=i+int(p[0]);a[[i,j]]=a[[j,i]]
            a[i]=self.mul(a[i],self.inv(a[i,i]))
            fac=a[:,i].copy();fac[i]=0
            a^=self.mul(fac[:,None],a[i,None,:])
        assert np.array_equal(a[:,:N],np.eye(N,dtype=np.uint32))
        return a[:,N:].copy()
    def dot(self,a,b):return np.bitwise_xor.reduce(self.mul(a,b),axis=-1)


def extract(n,H,U,wrap,M,F,rng):
    N=len(M); W=set(range(N))-U
    B=M.copy(); u=np.array([i in U for i in range(N)])
    B[u[:,None]!=u[None,:]]=0
    B[np.ix_(u,u)]=1;np.fill_diagonal(B,0)
    # -1 = unprocessed, 0 = excluded, 1 = included by coefficient extraction.
    for trial in range(1,17):
        values=np.array([rng.randrange(F.q) for _ in range(N)],dtype=np.uint32)
        A=M^F.mul(B,F.mul(values[:,None],values[None,:]))
        inv=F.inverse(A)
        if inv is not None:break
    else: raise RuntimeError('No successful evaluation (not a nonexistence proof)')
    state=np.full(N,-1,dtype=np.int8)
    for i in range(N):
        # Evaluation of the row after t_i=0; earlier derivatives force their B edges.
        z=np.where(state==1,0,M[i]).astype(np.uint32)
        z[i]=0; v=A[i]^z; ucol=inv[:,i].copy()
        d=1^int(F.dot(v,ucol))
        if d:state[i]=0;values[i]=0
        else:
            z=F.mul(B[i],values);z[i]=0
            v=A[i]^z;d=1^int(F.dot(v,ucol));assert d
            state[i]=1;values[i]=1
        # Characteristic-two rank-two inverse update.
        w=F.dot(inv,v[None,:])
        inv^=F.mul(F.mul(ucol[:,None],w[None,:])^F.mul(w[:,None],ucol[None,:]),F.inv(d))
        A[i,:]=z;A[:,i]=z
        if N<=64:assert np.array_equal(inv,F.inverse(A))
    R={i for i in range(N) if state[i]==1};S=R&W;T=set(range(N))-R
    cg=validate(H,U,wrap,S,T)
    assert (len(R&U)%2)==0
    print(f'n={n}: GF(2^16) trial {trial}, |S|={len(S)}, |T|={len(T)}, g cycles={cg}, literal extension verified',flush=True)


def main():
    p=argparse.ArgumentParser();p.add_argument('--max-n',type=int,default=10);a=p.parse_args()
    F=Field();rng=random.Random(4020261202)
    for n in range(2,a.max_n+1):
        H,U,wrap,M=reference(n)
        if n<=5:exhaustive(n,H,U,wrap,M)
        extract(n,H,U,wrap,M,F,rng)
if __name__=='__main__':main()

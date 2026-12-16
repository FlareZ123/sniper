"""Deterministic exact exceptional witnesses for the full cubic length."""
class Field:
    def __init__(self,p,coeffs):
        self.p=p; self.c=coeffs; self.m=len(coeffs); self.Q=p**self.m
        self.pows=[p**i for i in range(self.m)]
        self.digits=[tuple(x//d%p for d in self.pows) for x in range(self.Q)]
        self.ex=[]; self.lg=[-1]*self.Q; x=1
        for k in range(self.Q-1):
            assert x and self.lg[x]==-1
            self.lg[x]=k; self.ex.append(x)
            top=self.digits[x][-1]
            x=sum((((self.digits[x][i-1] if i else 0)-top*coeffs[i])%p)*d for i,d in enumerate(self.pows))
        assert x==1
    def add(self,x,y): return sum(((a+b)%self.p)*d for a,b,d in zip(self.digits[x],self.digits[y],self.pows))
    def neg(self,x): return sum((-a%self.p)*d for a,d in zip(self.digits[x],self.pows))
    def mul(self,x,y): return self.ex[(self.lg[x]+self.lg[y])%(self.Q-1)] if x and y else 0
    def power(self,x,e): return self.ex[self.lg[x]*e%(self.Q-1)] if x else 0
    def trace(self,x):
        s=0
        for _ in range(self.m):
            s=self.add(s,x); x=self.power(x,self.p)
        return s

def ternary():
    F=Field(3,[2,1,1,1,0,1]); S=(F.Q-1)//2; n=14; D=S//n
    z=[F.trace(F.ex[j])==0 for j in range(S)]
    assert all(any(z[j] for j in range(d,S,D)) for d in range(D))
    assert [j for j in range(n) if z[D*j]]==[0,7]
    best=D
    for a in range(3,F.Q):
        hits={j%D for j in range(S) if z[j] and z[(j+F.lg[a])%S]}
        best=min(best,D-len(hits))
    assert best>0
    print('q=3, pure rank two min missing',best,'rank-one zero pattern [0,7]')

def witness(q,coeffs,u,v):
    K=Field(q,coeffs); Q=K.Q; S=(Q-1)//(q-1); D=K.neg(1)
    assert K.lg[D]%2==1
    tr=[K.trace(x) for x in range(Q)]; sq=[K.mul(x,x) for x in range(Q)]
    zeros=[x for x in range(Q) if tr[x]==0]; hits=set()
    if v:
        dv=K.mul(D,v); inv=K.power(dv,Q-2); one=tr.index(1)
        for x in zeros:
            rhs=K.neg(tr[K.mul(u,x)])
            for z in zeros:
                y=K.mul(inv,K.add(z,K.mul(one,rhs)))
                c=K.add(sq[x],K.neg(K.mul(D,sq[y])))
                if c: hits.add(K.lg[c]%(2*S))
    else:
        for x in zeros:
            if tr[K.mul(u,x)]: continue
            for y in range(Q):
                c=K.add(sq[x],K.neg(K.mul(D,sq[y])))
                if c: hits.add(K.lg[c]%(2*S))
    assert len(hits)==2*S
    print(f'q={q}, rank-two witness ({u},{v}), all {2*S} norm classes')

if __name__=='__main__':
    ternary()
    witness(7,[2,5,3],77,1)
    witness(11,[4,8,7],11,0)
    witness(19,[9,17,4],19,0)

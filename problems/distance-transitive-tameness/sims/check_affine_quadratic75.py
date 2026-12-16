"""Literal tests of the finite-field full matchings; standard library only."""
from itertools import product
from random import Random

class Field:
    def __init__(self,q):
        self.q=q
        assert q in (2,3,4,5,7)
        self.add=lambda a,b:a^b if q==4 else (a+b)%q
        self.neg=lambda a:a if q==4 else -a%q
        def mul(a,b):
            if q!=4:return a*b%q
            c=(a if b&1 else 0)^((a<<1) if b&2 else 0)
            return c^7 if c&4 else c # X^2+X+1
        self.mul=mul
        self.inv=lambda a:next(b for b in range(1,q) if mul(a,b)==1)
    def sub(self,a,b):return self.add(a,self.neg(b))
    def div(self,a,b):return self.mul(a,self.inv(b))
    def sum(self,vs):
        r=0
        for a in vs:r=self.add(r,a)
        return r

def check(q,n,kind,seed=75):
    f=Field(q); z=(0,)*n; V=list(product(range(q),repeat=n));rng=Random(seed)
    add=lambda u,v:tuple(f.add(a,b) for a,b in zip(u,v))
    neg=lambda u:tuple(f.neg(a) for a in u)
    sub=lambda u,v:add(u,neg(v))
    mul=lambda c,u:tuple(f.mul(c,a) for a in u)
    def Q(v):
        r=n if kind=='plus' else n-1 if kind=='parabolic' else n-2
        a=f.sum(f.mul(v[i],v[i+1]) for i in range(0,r,2))
        if kind=='parabolic': return f.add(a,f.mul(v[-1],v[-1]))
        if kind=='minus':
            x,y=v[-2:]; xx,yy=f.mul(x,x),f.mul(y,y)
            if q in (2,4):
                d=next(c for c in range(1,q) if all(f.add(f.add(f.mul(a,a),a),c)!=0 for a in range(q)))
                return f.sum((a,xx,f.mul(x,y),f.mul(d,yy)))
            d=next(c for c in range(1,q) if all(f.mul(b,b)!=c for b in range(q)))
            return f.sum((a,xx,f.neg(f.mul(d,yy))))
        return a
    vals={u:Q(u) for u in V}; B=lambda u,v:f.sub(vals[add(u,v)],f.add(vals[u],vals[v]))
    S={u for u in V if u!=z and vals[u]==0}; A=set(V)-S-{z}
    reps=V[1:] if len(V)<=150 else rng.sample(V[1:],min(32,len(V)-1))
    edges=blocks=regular_edges=0
    for t in reps:
        h=vals[t]
        if S:
            L={u for u in S if u!=t and sub(u,t) not in S}; R={v for v in V if v!=z and v not in S and sub(v,t) in S}
            assert len(L)==len(R)
            if h!=0: assert any(sub(t,u) in S for u in S)
            M={}; U=set(); W=set()
            if h==0:
                M={u:add(t,u) for u in L}
            else:
                for u in L:
                    b=B(t,u)
                    if b:
                        c=f.sub(1,f.div(h,b)); assert c!=0
                        M[u]=add(t,mul(c,u))
                    else: U.add(u)
                W={sub(v,t) for v in R if B(t,sub(v,t))==0}
                assert U==W
                if U:
                    rows={u:[w for w in W if B(u,w)==h] for u in U}
                    assert set(map(len,rows.values()))=={q**(n-3)}
                    assert all(sum(w in row for row in rows.values())==q**(n-3) for w in W)
                    regular_edges+=sum(map(len,rows.values()));blocks+=1
                    M.update({u:add(t,w) for u,w in match(rows).items()})
            assert set(M)==L and set(M.values())==R and len(M)==len(set(M.values()))
            assert all(sub(v,u) in S for u,v in M.items());edges+=len(M)
        # Complement, excluding its sole disconnected nontrivial case.
        if q==2 and n==2 and kind=='plus':continue
        L={u for u in A if u!=t and sub(u,t) not in A}; R={v for v in S if sub(v,t) in A}
        assert len(L)==len(R)
        if h==0: assert any(sub(t,u) in A for u in A)
        M={}
        if h==0:
            if q>=3:
                c=next(i for i in range(1,q) if i!=1)
                M={u:mul(c,sub(u,t)) for u in L}
            else:
                U={sub(u,t) for u in L};assert U==R
                rows={a:[v for v in U if B(a,v)==1] for a in U}
                degrees=set(map(len,rows.values()))
                assert len(degrees)==1 and min(degrees)>0
                regular_edges+=sum(map(len,rows.values()));blocks+=1
                M={add(t,a):v for a,v in match(rows).items()}
        else:
            H=[b for b in range(1,q) if b!=f.neg(h)]
            T=[f.add(b,h) for b in H]
            rotate=dict(zip(H,T[1:]+T[:1]))
            for u in L:
                a=sub(u,t);b=B(t,a)
                if b==0: v=a
                elif q==3: v=sub(a,t)
                else:
                    b2=rotate[b];assert b2!=f.add(b,h)
                    v=mul(f.div(b2,b),a)
                M[u]=v
        assert set(M)==L and set(M.values())==R and len(M)==len(set(M.values()))
        assert all(sub(v,u) in A for u,v in M.items());edges+=len(M)
    print(q,n,kind,'pair representatives',len(reps),'matching edges',edges,'regular blocks',blocks,'regular edges',regular_edges,flush=True)
    return len(reps),edges,blocks,regular_edges

def match(rows):
    # Iterative augmenting paths, robust even for larger blocks.
    mate={}; rev={}
    for u in rows:
        seen={u:None}; queue=[u]; endpoint=None
        for a in queue:
            for b in rows[a]:
                if b not in rev: endpoint=(a,b);break
                a2=rev[b]
                if a2 not in seen:seen[a2]=(a,b);queue.append(a2)
            if endpoint:break
        assert endpoint is not None
        a,b=endpoint
        while True:
            mate[a]=b;rev[b]=a
            if seen[a] is None:break
            a,b=seen[a]
    return mate

if __name__=='__main__':
    cases=[(q,n,k) for q in (2,3,4,5,7) for n in (2,4) for k in ('plus','minus') if q**n<=1000]
    cases +=[(q,n,'parabolic') for q in (3,5,7) for n in (3,5) if q**n<=1000]
    cases +=[(2,6,k) for k in ('plus','minus')]+[(3,6,k) for k in ('plus','minus')]
    counts=[check(*case) for case in cases]
    print('PASS',len(cases),'configurations','totals',tuple(map(sum,zip(*counts))))

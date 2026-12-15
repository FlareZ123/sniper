#!/usr/bin/env python3
"""Finite certificates for optimal binary geometries of rank 2^k-1.
Rank-one repairs preserve every current column rank and increase a chosen rank.
Not asserted to terminate in every rank; only explicit verified outputs count.
"""
import argparse,json,random,time

def poly_mod(a,b):
    n=b.bit_length()
    while a.bit_length()>=n:
        a ^= b << (a.bit_length()-n)
    return a

def poly_gcd(a,b):
    while b:a,b=b,poly_mod(a,b)
    return a

SQUARE=tuple(sum(((x>>i)&1)<<(2*i) for i in range(8)) for x in range(256))
def square(a,f):
    z=0;i=0
    while a:
        z|=SQUARE[a&255]<<i
        a>>=8;i+=16
    return poly_mod(z,f)

def prime_factors(n):
    out=[];p=2
    while p*p<=n:
        if n%p==0:
            out.append(p)
            while n%p==0:n//=p
        p+=1
    if n>1:out.append(n)
    return out

def irreducible(f):
    h=f.bit_length()-1
    if h==1:return f==3
    checkpoints={h//p for p in prime_factors(h)}
    y=2
    for i in range(1,h+1):
        y=square(y,f)
        if i in checkpoints and poly_gcd(y^2,f)!=1:return False
    return y==2

def field_poly(h):
    for low in range(3,1<<min(16,h),2):
        f=(1<<h)|low
        if irreducible(f):return f
    raise RuntimeError('No irreducible polynomial in search range')

class Field:
    def __init__(self,f):
        self.f=f;self.h=f.bit_length()-1;self.mask=(1<<self.h)-1;self.red=f^1<<self.h
    def mul(self,a,b):
        z=0
        while b:
            if b&1:z^=a
            b>>=1;a<<=1
            if a>>self.h:a^=self.f
        return z
    def adjoint(self,c,y):
        """Bit functional y, adjoint of multiplication by c."""
        z=0
        while c:
            if c&1:z^=y
            c>>=1
            y=(y>>1)|(((y&self.red).bit_count()&1)<<(self.h-1))
        return z

def transpose(a):
    d=len(a);a=list(a);s=d//2;mask=(1<<s)-1
    while s:
        for start in range(0,d,2*s):
            for i in range(start,start+s):
                j=i+s
                z=((a[i]>>s)^a[j])&mask
                a[i]^=z<<s;a[j]^=z
        s//=2
        if s:mask^=mask<<s
    return a

class RowSpace:
    def __init__(self,cols,r):
        self.piv={};self.null=[]
        for i,row in enumerate(transpose(cols)[:r]):
            c=1<<i
            while row:
                p=row.bit_length()-1
                if p not in self.piv:
                    self.piv[p]=(row,c);break
                a,b=self.piv[p];row^=a;c^=b
            if not row:self.null.append(c)
        self.rank=len(self.piv)
    def solve(self,p):
        c=0
        while p:
            i=p.bit_length()-1
            if i not in self.piv:return None
            a,b=self.piv[i];p^=a;c^=b
        return c

def lin_solve(normals,target,h,forbid):
    """Solve all normal dot products 0 and target dot product 1."""
    piv={}
    for a,v in [(z,0) for z in normals]+[(target,1)]:
        while a:
            j=a.bit_length()-1
            if j not in piv:piv[j]=(a,v);break
            b,w=piv[j];a^=b;v^=w
        if not a and v:return None
    free=[i for i in range(h) if i not in piv]
    for seed in [0]+[1<<i for i in free[:len(forbid)+1]]:
        x=seed
        for i,(a,v) in sorted(piv.items()):
            if (a&x).bit_count()%2!=v:x^=1<<i
        if x not in forbid:return x
    return None

def get_groups(k,m):
    d=1<<k;s=d//m;F=Field(field_poly(k))
    for g in range(2,d):
        powers=[];x=1
        while x not in powers:
            powers.append(x);x=F.mul(x,g)
        if len(powers)==d-1:break
    else:raise RuntimeError('No primitive element')
    groups=[[0]+powers[:s-1]]+[powers[j*s-1:(j+1)*s-1] for j in range(1,m)]
    assert sum(map(len,groups))==d and sorted(sum(groups,[]))==list(range(d))
    b=[0]*d
    for u,ts in enumerate(groups):
        for t in ts:b[t]=u
    return groups,b

def xsum(xs):
    z=0
    for x in xs:z^=x
    return z

def repair(k,m,seed,max_restarts=10):
    d=1<<k;r=d-1;h=r-k;F=Field(field_poly(h));groups,b=get_groups(k,m)
    rng=random.Random(seed)
    # Test only the exceptional finite block and the ordinary column u=1.
    # The latter is denoted by m (its label does not affect its values).
    colors=range(m+1)
    target_rank=lambda u:r-(u==0)
    factor=lambda u,c:1 if u==m else u^c
    for restart in range(max_restarts):
        a=[rng.getrandbits(h) for _ in range(d)]
        j=groups[1][0]
        a[0]=a[j]=0
        a[j]=xsum(F.mul(x,c) for x,c in zip(a,b))
        a[0]=xsum(a)
        if not all(a):continue
        def columns(u):return [t|(F.mul(a[t],factor(u,b[t]))<<k) for t in range(d)]
        spaces=[RowSpace(columns(u),r) for u in colors]
        total=sum(target_rank(u)-spaces[u].rank for u in colors)
        print(f'k={k} m={m} restart={restart} initial deficit={total}',flush=True)
        while total:
            target=next(u for u in colors if spaces[u].rank<target_rank(u))
            found=False
            for c,ts in enumerate(groups):
                ct=factor(target,c)
                if not ct:continue
                for ii,i in enumerate(ts):
                    for j in ts[ii+1:]:
                        p=(1<<i)|(1<<j)
                        if spaces[target].solve(p) is not None:continue
                        normals=[]
                        for u in colors:
                            if u==target:continue
                            cu=factor(u,c)
                            if not cu:continue
                            ell=spaces[u].solve(p)
                            if ell is not None:normals.append(F.adjoint(cu,ell>>k))
                        for ell in spaces[target].null:
                            normal=F.adjoint(ct,ell>>k)
                            delta=lin_solve(normals,normal,h,{a[i],a[j]})
                            if delta is None:continue
                            oldr=[s.rank for s in spaces]
                            a[i]^=delta;a[j]^=delta
                            spaces=[RowSpace(columns(u),r) for u in colors]
                            assert all(s.rank>=oldr[u] for u,s in enumerate(spaces))
                            assert spaces[target].rank>oldr[target]
                            total=sum(target_rank(u)-spaces[u].rank for u in colors)
                            print(f'  repaired {target}: deficit={total}',flush=True)
                            found=True;break
                        if found:break
                    if found:break
                if found:break
            if not found:break
        if not total:
            return dict(k=k,m=m,field_poly=hex(F.f),a=[hex(x) for x in a],b=b,seed=seed,restart=restart)
        print('stalled; trying fresh initial point',flush=True)
    raise RuntimeError('Repair search stalled in all restarts')

def main():
    p=argparse.ArgumentParser();p.add_argument('k',type=int);p.add_argument('--m',type=int);p.add_argument('--seed',type=int,default=7520261215);p.add_argument('--out',required=True);args=p.parse_args()
    d=1<<args.k;m=args.m or 1<<((d+args.k-1)//args.k-1).bit_length()
    start=time.monotonic();z=repair(args.k,m,args.seed)
    with open(args.out,'w') as f:json.dump(z,f,indent=2);f.write('\n')
    print(f'PASS: certificate {args.out}, elapsed={time.monotonic()-start:.3f}s')
if __name__=='__main__':main()

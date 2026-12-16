from itertools import permutations, product
from forest_multi57 import first_gap, partitions, prod_ratio
from fractions import Fraction

def profiles():
    p=set(permutations(((0,1,2),(0,1,2),(0,))))
    for u,v in ((1,1),(1,2),(2,1),(2,2)):
        p.update(permutations(((0,u,u+v),(0,1),(0,1))))
    for w in (2,3):p.update(permutations(((0,1,2),(0,1),(0,w))))
    return sorted(p)

def low_moments(O,L,n):
    # O normalized integer shifts; return h_0,...,h_n as bit masks
    p=[0]*(n+1);p[0]=1;mask=(1<<(L+1))-1
    for s in O:
        for k in range(1,n+1):p[k]^=(p[k-1]<<s)&mask
    return p

def mul(f,g,mask):
    r=0
    while g:
        bit=g&-g;g^=bit;r^=f<<(bit.bit_length()-1)
    return r&mask

def low_pair(O,P,step,L,shift):
    N=(L+shift)//step
    mask=(1<<(L+1))-1
    h=low_moments(O,L,N);k=low_moments(P,L,N)
    out=0
    for j in range((1 if shift else 0),N+1):out^=mul(h[j],k[j],mask)<<(j*step-shift)
    return out&mask

def low_gap(a,b,d,OA,OB,OC,A,L):
    D=a+b;h=b+d;mask=(1<<(L+1))-1
    p=low_pair(OA,OB,D,L,D);q=low_pair(OB,OC,h,L,0)
    for s in A:p^=p<<s;p&=mask
    z=p^q
    return (z&-z).bit_length()-1 if z else None

def inspect(scale=2):
    cases={};nb=0;surv=0
    for pp in profiles():
        theta=scale;S=3*sum(O[-1] for O in pp)*theta//2;M=5*S
        O=[tuple(i*theta for i in o) for o in pp]
        for a in range(1,S-1):
         for b in range(1,S-a):
          d=S-a-b;D=a+b
          for A in partitions(D,a+O[0][-1]+1):
           g=low_gap(a,b,d,*O,A,S);nb+=1
           if g is not None:continue
           surv+=1
           K=(pp,len(A));cases.setdefault(K,[]).append((Fraction(a,theta),Fraction(b,theta),Fraction(d,theta),tuple(Fraction(v,theta) for v in A),low_gap(a,b,d,*O,A,3*S)))
    print('profiles',len(profiles()),'tested',nb,'g>S',surv,'families',len(cases))
    for k,v in cases.items():
        print(k,'count',len(v),'examples',v[:15])


# Symbolic exact rational-cell certificate. Every monomial exponent is
# c+i*D+j*h, in units of theta; S is a rational constant.
from collections import Counter
from functools import lru_cache

def xor_add(a,b):return a^b

def pmul(p,q):
    z=set()
    for i,j in p:
        for k,l in q:
            v=(i+k,j+l)
            if v in z:z.remove(v)
            else:z.add(v)
    return z

@lru_cache(None)
def pair_rat(O,P):
    nodes=sorted(set(a+b for a in O for b in P));N=len(nodes)
    den={(0,0)}
    for s in nodes:den=pmul(den,{(0,0),(1,s)})
    # Finite initial moments; exact degree <N in z follows from partial fractions.
    a=low_moments(O,max(O)*N,N);b=low_moments(P,max(P)*N,N)
    mom=set()
    for i in range(N):
        c=mul(a[i],b[i],(1<<((max(O)+max(P))*N+1))-1)
        while c:
            v=c&-c;c^=v;mom.add((i,v.bit_length()-1))
    num={v for v in pmul(den,mom) if v[0]<N}
    return frozenset(num),frozenset(den)

def amul(p,q):
    z=set()
    for a in p:
        for b in q:
            v=tuple(i+j for i,j in zip(a,b))
            if v in z:z.remove(v)
            else:z.add(v)
    return z

@lru_cache(None)
def symbolic_numerator(OA,OB,OC,prefix):
    na,da=pair_rat(OA,OB);nb,db=pair_rat(OB,OC)
    n1={(j,i,0) for i,j in da};n2={(j,0,i) for i,j in nb}
    left=amul(n1,n2)
    p={(0,0,0)}
    for v in prefix:p=amul(p,{(0,0,0),(v,0,0)})
    p=amul(p,{(0,0,0),(-sum(prefix),1,0)})
    assert all(i>0 for i,j in na^da)
    right=amul({(j,i-1,0) for i,j in na^da},{(j,0,i) for i,j in db})
    return left^amul(p,right)

def val(f,p):return f[0]+f[1]*p[0]+f[2]*p[1]
def sub(f,g):return tuple(a-b for a,b in zip(f,g))
def neg(f):return tuple(-a for a in f)

def clip(v,f):
    if not v:return ()
    w=[]
    for a,b in zip(v,v[1:]+v[:1]):
        fa,fb=val(f,a),val(f,b)
        if fa>=0:w.append(a)
        if fa*fb<0:
            t=fa/(fa-fb);w.append(tuple(x+t*(y-x) for x,y in zip(a,b)))
    return tuple(dict.fromkeys(w))

def viable(v,strict):return v and all(any(val(f,p)>0 for p in v) for f in strict)

def prefixes(S):
    # Every normalized earlier cut is a positive integer; last affine D-C.
    def go(t,n):
        yield t
        for i in range(n,int(S)+1):
            if sum(t)+2*i>=S:break
            yield from go(t+(i,),i+1)
    yield from go((),1)


def domain(S,OA,prefix):
    # strict constraints D,h<S, D+h>S, positive a,b,d, and cut inequalities
    f=[(S,-1,0),(S,0,-1),(-S,1,1)]
    if prefix:
        f.append((prefix[0]-S-OA[-1],0,1))
        f.append((-sum(prefix)-prefix[-1],1,0))
    else:f.append((-S-OA[-1],1,1))
    v=((Fraction(0),Fraction(0)),(S,Fraction(0)),(S,S),(Fraction(0),S))
    for t in f:v=clip(v,t)
    return v,tuple(f)

def exact_cells(pp,prefix,stats):
    S=Fraction(3,2)*sum(O[-1] for O in pp)
    v,f=domain(S,pp[0],prefix)
    if not viable(v,f):return []
    p=symbolic_numerator(*pp,prefix)
    stats['domains']+=1
    solutions=[]
    def rec(v,strict,forms):
        stats['cells']+=1
        # Group terms equal throughout the closed cell, reduce mod 2.
        groups={}
        for e in forms:
            vv=tuple(val(e,z) for z in v)
            if min(vv)>S:continue
            if vv in groups:del groups[vv]
            else:groups[vv]=e
        if not groups:
            solutions.append((v,strict));return
        data=list(groups.items());vv,e=min(data,key=lambda q:(max(q[0]),min(q[0]),q[1]));forms=tuple(groups.values())
        # If e<=S, it must cancel with at least one other term; otherwise
        # the distinct monomial has odd coefficient. Clip exactly to both branches.
        g=(S-e[0],-e[1],-e[2]);vlow=clip(v,g)
        if viable(vlow,strict):
            for vv2,e2 in data:
                if e2==e:continue
                h=sub(e,e2);w=clip(clip(vlow,h),neg(h))
                if viable(w,strict):rec(w,strict,tuple(t for t in forms if t not in (e,e2)))
        w=clip(v,neg(g));ss=strict+(neg(g),)
        if viable(w,ss):rec(w,ss,tuple(t for t in forms if t!=e))
    rec(v,f,tuple(p))
    return solutions

def symbolic():
    stats=Counter();out=[]
    for pp in profiles():
        S=Fraction(3,2)*sum(O[-1] for O in pp)
        for prefix in prefixes(S):
            v=exact_cells(pp,prefix,stats)
            for vs,f in v:out.append((pp,prefix,vs))
    assert len(out)==1
    pp,prefix,v=out[0]
    assert pp==((0,1),(0,1,2),(0,1)) and prefix==()
    assert set(v)=={(Fraction(4),Fraction(3)),(Fraction(6),Fraction(3))}
    print('symbolic stats',stats,'survivors',len(out))
    for t in out:print(t)

def diagnostic():
    n=0;large=0
    from random import Random
    rng=Random(571215)
    for pp in profiles():
      for theta in (2,4):
        S=3*sum(O[-1] for O in pp)*theta//2;M=5*S
        O=[tuple(i*theta for i in o) for o in pp]
        for a in range(1,S-1):
         for b in range(1,S-a):
          d=S-a-b;D=a+b;h=b+d
          for A in partitions(D,a+O[0][-1]+1):
           g=low_gap(a,b,d,*O,A,S)
           if theta==4 and g is not None and rng.randrange(12):continue
           p=symbolic_numerator(*pp,tuple(Fraction(v,theta) for v in A[:-1]))
           z=0
           for v in p:
               e=theta*val(v,(Fraction(D,theta),Fraction(h,theta)))
               assert e.denominator==1 and e>=0
               if e<=S:z^=1<<int(e)
           assert (z&-z).bit_length()-1==g if z else g is None
           OA,OB,OC=[tuple(v+t for v in o) for t,o in zip((a,b,d),O)]
           lim=M-A[-1]-OC[-1]-1;assert lim>OB[-1]
           if g is None:
               assert pp==((0,1),(0,1,2),(0,1)) and A==(D,) and h==3*theta and 4*theta<D<6*theta
               g=D+3*theta;assert low_gap(a,b,d,*O,A,g)==g
               assert 3*D-b+5*theta<2*M//3
               large+=1
           assert first_gap(M,OA,OB,OC,A,(lim,),g)==g
           n+=1
    print('PASS diagnostic',n,'symbolic/low/exact transfer comparisons; exceptional',large)

if __name__=='__main__':symbolic();diagnostic()

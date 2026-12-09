#!/usr/bin/env python3
"""Exact supplementary checks for shared-difference pair splitting (Issue #1385).
No global n=16 census; only constructed pair families and coefficient identities.
"""
from fractions import Fraction
from itertools import combinations
from math import comb
from random import Random
import json


def kraw(t, s, d):
    return sum((-1)**j * comb(d,j)*comb(t-d,s-j)
               for j in range(max(0,s-(t-d)),min(d,s)+1))


def kraw_all(t,s):
    out=[comb(t,s)]
    if t:
        out.append((t-2*s)*out[0]//t)
    for d in range(1,t):
        x=(t-2*s)*out[d]-d*out[d-1]
        assert x%(t-d)==0
        out.append(x//(t-d))
    return out


def ceilq(x):
    return -(-x.numerator//x.denominator)


def dot(n,a,b):
    return n-2*(a^b).bit_count()


def gf2rank(xs):
    basis={}
    for x in xs:
        while x:
            p=x.bit_length()-1
            if p in basis: x^=basis[p]
            else:
                basis[p]=x
                break
    return len(basis)


def fwht(v):
    v=v[:]
    h=1
    while h<len(v):
        for i in range(0,len(v),2*h):
            for j in range(i,i+h):
                x,y=v[j],v[j+h]
                v[j],v[j+h]=x+y,x-y
        h*=2
    return v


def row_from(rep, ratio, tail, t):
    row=tail<<(2*t)
    for j in range(t):
        x=(rep>>j)&1
        row|=x<<(2*j)
        row|=(x^ratio)<<(2*j+1)
    return row


def group_data(n, rows, t, u):
    groups=[[],[]]
    for b in rows:
        assert b.bit_count()%2==0
        ratio=(b^(b>>1))&1
        rep=sum(((b>>(2*j))&1)<<j for j in range(t))
        assert all(((b>>(2*j))^(b>>(2*j+1)))&1==ratio for j in range(t))
        groups[ratio].append((b,rep))
    a_ratio=0 if len(groups[0])%2==0 else 1
    A,O=groups[a_ratio],groups[a_ratio^1]
    a,o=len(A),len(O)
    s=a-u//2
    assert 1<=s<t and s-s%2>=2 and t-s==o+1
    opposite=s if a_ratio else t-s
    z=opposite%2
    assert u>0 or z==0
    na,no=s-s%2,o+1
    T=a-na+2
    assert T==u//2+(u//2)%2+2
    def offset(b): return dot(u,b>>(2*t),z)//2
    w=[]
    for b,rep in A:
        assert (offset(b)+s)%2==0
        w.append((-1)**((offset(b)+s)//2))
    return A,O,a_ratio,s,na,no,T,z,w


def group_count(group, active, fixed, offset):
    # Active pair variables not fixed to +1.
    free=[j for j in active if j!=fixed]
    N=len(free)
    base=[]
    for b,rep in group:
        val=offset(b)+sum(1-2*((rep>>j)&1) for j in active)
        assert val%2==0
        base.append(val//2%2)
    # Choose parity of active negative signs, minimizing bad entries.
    target=0 if base.count(0)<=base.count(1) else 1
    k=base.count(target)
    assert 2*k+2<=N
    count=0
    witness=None
    for mask in range(1<<N):
        if mask.bit_count()%2!=target: continue
        neg=sum(((mask>>i)&1)<<j for i,j in enumerate(free))
        vals=[offset(b)+sum(1-2*(((rep^neg)>>j)&1) for j in active)
              for b,rep in group]
        assert all(v%2==0 for v in vals)
        if all(vals):
            count+=1
            if witness is None: witness=neg
    assert count>=1<<(N-2*k-1)
    return count,witness,k


def small_tests(rng):
    tests=orientations=good=pair_vectors=0
    for n,u in [(8,0),(12,0),(12,2),(20,0),(20,2),(20,4),(24,0),(24,2),(24,4)]:
        t=(n-u)//2; m=n//2-1
        for a in range(2,m,2):
            s=a-u//2
            if s-s%2<2 or s>=t: continue
            for _ in range(5):
                a_ratio=rng.randrange(2)
                rows=[]; seen=set()
                for ratio,size in [(a_ratio,a),(a_ratio^1,m-a)]:
                    for j in range(size):
                        while True:
                            rep=rng.randrange(1<<t)
                            tail=rng.randrange(1<<u)
                            if (tail.bit_count()+ratio*t)%2: continue
                            b=row_from(rep,ratio,tail,t)
                            key=min(b,b^((1<<n)-1))
                            if key not in seen:
                                seen.add(key); rows.append(b);break
                A,O,ar,s,na,no,T,z,w=group_data(n,rows,t,u)
                assert ar==a_ratio
                total=comb(t,s); moment=0; countgood=0
                def offset(b): return dot(u,b>>(2*t),z)//2
                for J0 in combinations(range(t),s):
                    J=list(J0); Jmask=sum(1<<j for j in J)
                    K=[j for j in range(t) if not (Jmask>>j&1)]
                    S=sum(wb*(-1)**((rep&Jmask).bit_count()) for (b,rep),wb in zip(A,w))
                    moment+=S*S;orientations+=1
                    # Check direct base parity formula on the actual sign vector.
                    y0=row_from(0,0,z,t)
                    for j in range(t):
                        sig=ar if j in J0 else ar^1
                        y0|=sig<<(2*j+1)
                    assert y0.bit_count()%2==0
                    assert S==sum((-1)**(dot(n,b,y0)//4) for b,rep in A)
                    if abs(S)<T: continue
                    countgood+=1;good+=1
                    ca,xa,ka=group_count(A,J,J[0] if s%2 else None,offset)
                    co,xo,ko=group_count(O,K,None,offset)
                    assert ka==(a-abs(S))//2
                    assert ca*co>=4
                    pair_vectors+=ca*co
                    y=y0
                    for j in range(t):
                        if (xa|xo)>>j&1: y^=3<<(2*j)
                    assert y.bit_count()%2==0 and all(dot(n,b,y) for b in rows)
                kval=kraw_all(t,s)
                formula=a*total
                D=t
                for i,(b,rep) in enumerate(A):
                    for j,(c,rep2) in enumerate(A[:i]):
                        d=(rep^rep2).bit_count();D=min(D,d,t-d)
                        formula+=2*w[i]*w[j]*kval[d]
                assert formula==moment
                E=Fraction(t+1)*Fraction(t*t-2*s*(t-s),t*t)**D
                V=Fraction(a)-a*(a-1)*E
                assert Fraction(moment,total)>=V
                f=max(Fraction(0),(V-(T-2)**2)/a**2)
                f2=max(Fraction(0),(Fraction(moment,total)-(T-2)**2)/a**2)
                assert countgood>=ceilq(f2*total)>=ceilq(f*total)
                tests+=1
    return dict(families=tests,orientations=orientations,good=good,successful_vectors=pair_vectors)


def large_example(rng):
    # A finite analogue of the asymptotic construction; d is smaller here.
    n,d=2048,8; r=2*d+1; fbit=1<<(r-1)
    core=[]
    for j in range(d):
        a,b=1<<(2*j),1<<(2*j+1)
        core.extend((a,b,a^b))
    u=len(core);t=(n-u)//2;m=n//2-1
    available=[i for i in range(fbit) if i not in set(core)]
    h=[x^(fbit*rng.randrange(2)) for x in rng.sample(available,t)]
    cols=[x for a in h for x in (a,a^fbit)]+core
    assert len(set(cols))==n
    sx=0
    for x in cols:sx^=x
    assert sx==0
    ids=rng.sample(range(1<<r),m)
    assert gf2rank([x^ids[0] for x in ids])==r
    basis=[sum(((col>>j)&1)<<i for i,col in enumerate(cols)) for j in range(r)]
    assert gf2rank([x^(((x>>(n-1))&1)*((1<<n)-1)) for x in basis])==r
    def row(x):
        y=0
        while x:
            j=(x&-x).bit_length()-1
            y^=basis[j];x^=1<<j
        return y
    rows=[row(x) for x in ids]
    assert all(b.bit_count()%2==0 for b in rows)
    assert len({min(b,b^((1<<n)-1)) for b in rows})==m
    A,O,ar,s,na,no,T,z,w=group_data(n,rows,t,u)
    a=len(A);o=len(O)
    D=t;total=comb(t,s);kval=kraw_all(t,s);moment=a*total
    for i,(b,rep) in enumerate(A):
        for j,(c,rep2) in enumerate(A[:i]):
            dist=(rep^rep2).bit_count();D=min(D,dist,t-dist)
            moment+=2*w[i]*w[j]*kval[dist]
    E=Fraction(t+1)*Fraction(t*t-2*s*(t-s),t*t)**D
    V=Fraction(a)-a*(a-1)*E
    assert Fraction(moment,total)>=V
    f=max(Fraction(0),(V-(T-2)**2)/a**2)
    f2=max(Fraction(0),(Fraction(moment,total)-(T-2)**2)/a**2)
    assert f>0 and f2>=f
    low=2*ceilq(f2*total)-m
    assert low>0
    polar=[sum(((x&y).bit_count()%2)<<j for j,y in enumerate(basis)) for x in basis]
    rank=gf2rank(polar);assert rank==2*d
    qvals=[0]*(1<<r);iv=[0]*(1<<r)
    for x,b in zip(ids,rows):
        qvals[x]=(-1)**(b.bit_count()//2);iv[x]=1
    maxq=max(map(abs,fwht(qvals)))
    mismatch=(m-maxq)//2
    bias=max(map(abs,fwht(iv)[1:]))
    null_free=1+(m-1)//bias
    # E_B g^2 >= ell - ell(ell-1)*bias/m > 0 for ell<=null_free.
    assert (null_free-1)*bias<m
    mindist=min(min((b^c).bit_count(),n-(b^c).bit_count())
                for i,b in enumerate(rows) for c in rows[:i])
    return dict(n=n,rank=r,polar_rank=rank,unpaired=u,a=a,o=o,D=D,
                min_center_folded_distance=mindist,min_affine_bad=mismatch,
                max_walsh_bias_numerator=bias,no_null_through=null_free,
                T=T,second_moment_floor=moment//total,
                finite_lower_log2_floor=low.bit_length()-1)


def main():
    coeff=0
    for t in range(2,41):
        for s in range(1,t):
            arr=kraw_all(t,s)
            for d in range(t+1):
                x=kraw(t,s,d);assert arr[d]==x
                delta=min(d,t-d)
                assert abs(x)*t**(2*delta)<=comb(t,s)*(t+1)*(t*t-2*s*(t-s))**delta
                coeff+=1
    rng=Random(1385)
    print(json.dumps(dict(krawtchouk=coeff,small=small_tests(rng),large=large_example(rng)),sort_keys=True))


if __name__=='__main__':main()

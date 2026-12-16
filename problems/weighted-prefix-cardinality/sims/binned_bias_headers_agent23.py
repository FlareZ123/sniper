"""Exact rational diagnostics for near-pure bias-scaled group packing.

Tests finite type profiles, not the uniform asymptotic cutoff. The baseline
split and pressure exponent below are finite-instance diagnostic choices.
"""
from fractions import Fraction as F
from math import comb
from random import Random

LAM = F(9,8)
G = F(5,4)
ALPHA_DEN = 4


def le(t,u):
    return t[0]<=u[0] and t[1]<=u[1]


def prec(t,u):
    return le(t,u) and (sum(t[:2])<sum(u[:2]) or
                        (t[:2]==u[:2] and t[2]<u[2]))


def floor_log2(x):
    assert x>=1
    j=x.numerator.bit_length()-x.denominator.bit_length()
    return j if F(1<<j)<=x else j-1


def rounded_width(x,j):
    # largest dyadic w with (w*(j+1))**(ALPHA_DEN*j)<=x
    n=ALPHA_DEN*j
    target=x/F((j+1)**n)
    r=max(0,(target.denominator.bit_length()-target.numerator.bit_length())//n)
    while (target.numerator<<(r*n))<target.denominator:
        r+=1
    while r and (target.numerator<<((r-1)*n))>=target.denominator:
        r-=1
    return F(1,1<<r)


def biased_cell(start,w,L):
    # Arithmetic interval subdivision, exact integers at denominator L**depth.
    mid=start+w/2
    mn,md=mid.numerator,mid.denominator
    wn,wd=w.numerator,w.denominator
    lo,mass,den=0,1,1
    word=[]
    while 2*mass*wd>wn*den:
        lo*=L
        den*=L
        left=mass*(L-1)
        if mn*den < (lo+left)*md:
            word.append('a')
            mass=left
        else:
            word.append('b')
            lo+=left
    assert F(lo,den)>=start and F(lo+mass,den)<=start+w
    assert F(mass,den)>w/(2*L)
    return ''.join(word)


def prepare(L,profiles):
    groups={}
    for (a,b),m in profiles.items():
        n=a+b
        assert F(1,2*L)<F(b,n)<=F(1,L) and b*b>n
        assert 1<=m<=comb(n,b)
        groups.setdefault((a//L,b),[]).append((a,m))
    counts={t:sum(m for a,m in rows) for t,rows in groups.items()}
    vol={t:L*comb((t[0]+1)*L-1+t[1],t[1]) for t in groups}
    assert all(counts[t]<=vol[t] for t in groups)
    for t in groups:
        for u in groups:
            if le(t,u):
                assert F(vol[u],vol[t])>=G**(sum(u)-sum(t))
    budgets={t:max(F(counts[u])/LAM**(sum(u)-sum(t))
                   for u in groups if le(t,u)) for t in groups}
    assert sum(budgets.values())<=81*sum(counts.values())
    splits={t:min(floor_log2(budgets[t]/counts[t]),sum(t)//16) for t in groups}
    return groups,counts,vol,budgets,splits


def attempt(L,prepared,e0,h):
    j=L.bit_length()-1
    groups,counts,vol,budgets,splits=prepared
    widths,keys,mults={}, {}, {}
    for serial,t in enumerate(sorted(groups)):
        i,b=t
        e=e0+splits[t]
        if 2*e>b:
            return False
        a0=i*L
        newa=a0-e
        k=(newa//L,b+e,serial)
        m=counts[t]<<e
        x=8*L*F(counts[t],vol[t])*F(8,L)**e
        assert F(m,comb(a0+b,b+e))<=x
        assert m<=(1<<e0)*budgets[t]
        for a,c in groups[t]:
            assert k[0]*L<=a-e<(k[0]+2)*L
            assert (c<<e)<<(a-e)==c<<a
        if x>1:
            return False
        widths[k]=rounded_width(x,j)
        keys[k]=t
        mults[k]=m
    tags={}
    for parity in (0,1):
        starts={}
        for k in sorted((k for k in keys if k[0]%2==parity),key=lambda k:(sum(k[:2]),k[2])):
            w=widths[k]
            s=max((starts[u]+widths[u] for u in starts if prec(u,k)),default=F(0))
            if s+w>1:
                return False
            starts[k]=s
            v=biased_cell(s,w,L)
            tag=h+'a'*j+'b'+('a' if parity==0 else 'b')+v
            for u,other in tags.items():
                if u[0]%2!=parity or prec(u,k) or prec(k,u):
                    assert not tag.startswith(other) and not other.startswith(tag)
            tags[k]=tag
            i,b=keys[k]
            e=e0+splits[i,b]
            aleft=i*L-e-tag.count('a')
            bleft=b+e-tag.count('b')
            if aleft<0 or bleft<0 or comb(aleft+bleft,bleft)<mults[k]:
                return False
    assert sum(mults.values())<=81*(1<<e0)*sum(counts.values())
    return True


def main():
    rng=Random(2312092)
    checks=0
    for L in (64,128,256):
        for trial in range(8):
            # Include multiple lengths per coarse group and dense comparable groups.
            b0=8*L+rng.randrange(32)
            i0=(3*b0)//2
            data={}
            for k in range(10):
                b=b0+k//2
                i=i0+k+rng.randrange(3)
                for a in (i*L,i*L+rng.randrange(1,L)):
                    cap=comb(a+b,b)
                    data[a,b]=max(1,cap>>(rng.randrange(3 if trial%3==0 else 96)))
            prep=prepare(L,data)
            for e in (8,16,32,64,128,256):
                if attempt(L,prep,e,'aba'):
                    checks+=1
                    break
            else:
                raise AssertionError((L,trial))
    # Arbitrary unequal splits: coarse order may reverse only across parity lanes.
    rng=Random(2312093)
    parity_checks=0
    for _ in range(10000):
        L=rng.randrange(1,128)
        i,j=rng.randrange(100),rng.randrange(100)
        a=i*L+rng.randrange(2*L)
        c=j*L+rng.randrange(2*L)
        if i%2==j%2 and a<=c:
            assert i<=j
            parity_checks+=1
    print(f'{checks} exact near-pure grouped profile constructions, {parity_checks} parity cases PASS')


if __name__=='__main__':
    main()

"""Exact assembly diagnostics for A24's logarithmic-length theorem.

The sparse-b constructor is literal (A23's tags and deadline skeletons).
The low-lane stock checks are exact histogram tests, not floating Kraft tests.
Near-pure A23 analytic packing is a dependency; test its promised rank guard,
not its own header construction or cutoff. All sample profiles are literal-capped.
"""
from collections import Counter, defaultdict
from itertools import product, combinations
from fractions import Fraction
from math import comb
from random import Random
from polylog_tail24 import stock, weighted, choose, count, add_prefix


def h_for(n):
    return max(1, (n-1).bit_length())


def histogram(words):
    return Counter((w.count('a'), w.count('b')) for w in words)


def prefix_free(words):
    s=sorted(words)
    return all(not y.startswith(x) for x,y in zip(s,s[1:]))


def digits(profile, offset=0):
    out=Counter()
    for k,W in weighted(profile).items():
        j=0
        while W:
            if W&1:
                assert j<=k-offset
                out[j,k-offset-j]+=1
            j+=1;W>>=1
    assert count(out)<=count(profile)
    return out


def tag(B):
    # Enumerate two-b words ending in b by length, then first b position.
    k=2
    while B>=k-1:
        B-=k-1;k+=1
    return 'a'*B+'b'+'a'*(k-B-2)+'b'


def unrank_subset(N,r,index):
    """Lexicographic combination unranking with exact integer capacities."""
    assert 0<=index<choose(N,r)
    out=[];lo=0
    for rem in range(r,0,-1):
        while True:
            z=choose(N-lo-1,rem-1)
            if index<z:break
            index-=z;lo+=1
        out.append(lo);lo+=1
    return out


def sparse_literal(profile,prefix):
    """Deadline stock construction, with each subset of b positions ending
    at its largest position. Use increasing max position, lex within length.
    Actual capacity is checked; the analytic sparse cutoff is not inferred
    from the deliberately smaller test lengths.
    """
    E=prefix.count('b')+4
    by=defaultdict(list)
    for (a,b),m in profile.items():
        k=a+b
        assert m<=choose(k,b) and b*b<=k
        by[b].append((k,m))
    out=[]
    for b,rows in by.items():
        head=prefix+tag(b);r=b+2;used=0
        # All r-subsets of positions <k-|head|, sorted by maximum position.
        for k,m in sorted(rows):
            end=used+(m<<E)
            assert end<=choose(k-len(head),r)
            for i in range(used,end):
                lo=r-1;hi=k-len(head)-1
                while lo<hi:
                    mid=(lo+hi)//2
                    if choose(mid+1,r)>i:hi=mid
                    else:lo=mid+1
                mx=lo
                positions=unrank_subset(mx,r-1,i-choose(mx,r)) + [mx]
                word=['a']*(k-len(head))
                for j in positions:word[j]='b'
                out.append(head+''.join(word))
            used=end
    assert prefix_free(out)
    assert weighted(histogram(out))==weighted(profile)
    assert len(out)==count(profile)<<E
    return out


def middle_literal(profile,prefix,pairs,copies=1,remove_H=0):
    out=[];idx=0
    for (a,b),m in sorted(profile.items()):
        for _ in range(m*copies):
            assert idx<1<<pairs
            header=prefix+''.join('ab' if idx>>i&1 else 'ba' for i in range(pairs))
            idx+=1
            aa=a-remove_H-header.count('a');bb=b-header.count('b')
            assert aa>=0 and bb>=0
            out.append(header+'a'*aa+'b'*bb)
    assert prefix_free(out)
    return out


def global_pack_sparse(profile,N):
    """Construct global low, middle, and sparse-rare portions exactly.
    N is a later literal a-marker. No near-pure nonsparse solver here.
    """
    n=count(profile);h=h_for(n);c=h+2;R=c+h-1;H0=4*h+10
    low=Counter();middle=Counter();rare=Counter()
    for (a,b),m in profile.items():
        k=a+b
        assert k>=16*(h+2) and m<=choose(k,b)
        (low if a<c else middle if b>=c else rare)[a,b]+=m
    dl=digits(low)
    assert all(a<=R for a,b in dl)
    def outside(k,a):
        assert k>=H0
        return sum(choose(H0,j)*choose(k-H0,a-j) for j in range(c))
    assert stock(dl,outside)
    M=middle_literal(middle,'ab',h+1)
    S=sparse_literal(rare,'aab')
    assert prefix_free(M+S)
    assert all(len(w)>=H0 and w[:H0].count('a')>=c for w in M+S)
    out=dl+histogram(M+S+["a"*N])
    want=weighted(profile);want[N]+=1<<N
    assert weighted(out)==want and stock(out)
    assert count(out)<=32*n+1
    assert out[N,0]==1 and all(b or a==N for a,b in out)
    return count(out)


def split_caps(profile,H,d):
    J=1<<(d+1);out=[Counter() for _ in range(J)]
    for (a,b),m in profile.items():
        k=a+b;l=k-H;v=choose(l,b)
        assert l>=2*H*b and choose(k,b)<=2*v
        left=m<<d
        for q in out:
            x=min(v,left)
            if x:q[a-H,b]=x
            left-=x
        assert left==0
    assert sum(map(count,out))==count(profile)<<d
    return out


def relative_sparse(profile,z,head,N):
    H=len(z);d=z.count('b');n=count(profile);h=h_for(n);u=h+d;c=u+1;r=u+2
    assert prefix_free(head) and all(len(w)<=H for w in head)
    assert all(not z.startswith(w) and not ('b'*H).startswith(w) for w in head)
    low=Counter();mid=Counter();rare=Counter()
    for (a,b),m in profile.items():
        l=a+b-H
        assert a>=1 and m<=choose(a+b,b)
        assert l>=max(H+c+h+1,2*H*(r-1),6*(r-1),c+r)
        (low if a<H+c else mid if b>=r else rare)[a,b]+=m
    lp='b'*(H+(z=='b'*H));L=digits(low,len(lp))
    assert stock(L) and all(a>=1 for a,b in L)
    M=[z+w for w in middle_literal(mid,'abb',u,1<<d,H)]
    S=[]
    for q,tagbits in zip(split_caps(rare,H,d),product('ab',repeat=d+1)):
        prefix='abab'+''.join(tagbits)
        S.extend(z+w for w in sparse_literal(q,prefix))
    l=N-H;m=2*((1<<d)-1)
    assert l>=max(2,1+m)
    marker=[z+'a'*l]+[z+'a'*i+'b'+'a'*(l-i-1) for i in range(1,m+1)]
    assert prefix_free(head+M+S+marker)
    assert all(not w.startswith(lp) for w in M+S+marker)
    out=add_prefix(L,lp)+histogram(head+M+S+marker)
    want=weighted(profile)+weighted(histogram(head));want[N]+=1<<N
    assert weighted(out)==want and stock(out)
    assert len(marker)==(1<<(d+1))-1
    if d==0:assert marker==['a'*N]
    return count(out)


def main():
    rng=Random(241203);global_cases=relative_cases=guards=caps=0;total=0
    # Direct exact rank guard and abundance at all logarithmic dimensions.
    for h in range(1,301):
        c=h+2;R=2*h+1;H0=4*h+10;k=16*(h+2)
        for j in range(c,R+1):
            assert choose(k-H0,j)>=1<<(h+1)
            guards+=1
        for b in range(c):
            assert H0-(b+5)>=c and H0-b-b//2>=c
            guards+=1
    # Random sparse profiles, pure-b included. If pure-b is present, all
    # other words have a first a before the pure-b depth, giving a concrete
    # prefix-free scalar-feasible source when their lengths coincide. The
    # variable-length examples also get an independent exact stock check.
    for i in range(260):
        n=rng.randrange(2,32);h=h_for(n);c=h+2
        k0=max(220,16*(h+2));profile=Counter()
        for j in range(n):
            k=k0+rng.randrange(0,40);lane=rng.randrange(3)
            if lane==0:
                a=rng.randrange(1,c);b=k-a
            elif lane==1:
                b=rng.randrange(c,k-c+1);a=k-b
            else:
                b=rng.randrange(0,c);a=k-b
            if profile[a,b]<choose(k,b):profile[a,b]+=1
        if i%3==0:profile[0,k0]+=1
        # The sampled low-rank demand is far from saturation except in the
        # dedicated pure-b cases below. Verify actual output stock exactly.
        total+=global_pack_sparse(profile,k0+60);global_cases+=1
    # Pure-b saturation: b^k plus one rank-1 bit at k,k+1,...,k+k-1.
    # Source b^i a b^(k-1) is prefix-free, and consumes every rank-1 slot
    # eventually. Add rare/middle only if the resulting low stock permits
    # it; the construction automatically keeps its high reserve.
    for k in range(240,260):
        profile=Counter({(0,k):1})
        for i in range(k):profile[1,k-1+i]+=1
        assert stock(profile)
        profile[k-3,3]+=1;profile[k//2,k-k//2]+=1
        # The combined source profile also has an exact rank-prefix witness.
        assert stock(profile)
        total+=global_pack_sparse(profile,2*k+20);global_cases+=1
    for _ in range(600):
        H=rng.randrange(0,30);B=rng.randrange(0,12)
        l=max(1,B,2*H*B)+rng.randrange(10)
        assert choose(l+H,B)<=2*choose(l,B);caps+=1
    # Relative profiles with small reserve b-count and several head choices.
    # Each head has only even leaves and both free z,b^H. Sparse A23 stock is
    # checked literally, even if k is below the asymptotic cutoff.
    for i in range(180):
        H=rng.randrange(0,9);d=rng.randrange(0,min(H,3)+1)
        z='a'*(H-d)+'b'*d
        head=[] if H<2 else [w for w in ('ab','ba','aa') if not z.startswith(w)]
        assert all(w.count('a') for w in head)
        n=rng.randrange(2,10);h=h_for(n);u=h+d;c=u+1;r=u+2
        # Need room for up to 2^(prefix-b+4) sparse copies per term.
        l=max(480,H+c+h+1,2*H*(r-1),6*(r-1))
        profile=Counter()
        for _ in range(n):
            k=H+l+rng.randrange(0,20);lane=rng.randrange(3)
            if lane==0:a=rng.randrange(1,H+c);b=k-a
            elif lane==1:b=rng.randrange(r,k-H-c+1);a=k-b
            else:b=rng.randrange(0,r);a=k-b
            if profile[a,b]<choose(k,b):profile[a,b]+=1
        total+=relative_sparse(profile,z,head,H+l+40+(1<<(d+1)));relative_cases+=1
    print('PASS',global_cases,'global,',relative_cases,'relative,',guards,'guard/abundance,',caps,'cap-ratio checks;',total,'output words (including symbolic low digits)')

if __name__=='__main__':main()

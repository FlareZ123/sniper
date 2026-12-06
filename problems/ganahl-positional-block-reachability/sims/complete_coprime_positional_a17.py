from math import gcd,lcm
from functools import reduce
from collections import deque
from random import Random

def bpart(n,b):
    a=n
    while (d:=gcd(a,b))>1:a//=d
    return n//a

def orbit(m,b,a=1):
    x=a; out=[]
    while True:
        out.append(x);x=m*x%b
        if x==a:return out

def exact_coprime(B,M):
    assert gcd(B,M)==1
    H=orbit(M,B);D=(M-1)*sum(H);P=bpart(D,B);C=P//B
    fs=[];f=0
    for x in H:
        fs.append(f%C);f+=M*x//B
    assert f%C==0
    d=reduce(gcd,((M-1)*f for f in fs),C)
    L=B; rounds=[]
    while d%L==0:
        d0=d
        d=reduce(gcd,((M-1)*(f%L) for f in fs),d)
        rounds.append((L,d0,d))
        L*=B
    h=gcd(d,L)
    d0=d
    d=gcd(d,(M-1)*h)
    rounds.append((L,d0,d))
    return d,C,H,fs,rounds

def brute_coprime(B,M,C,fs):
    states=[];L=B
    while True:
        h=gcd(C,L)
        states.append((h,min(L//h,C//h)))
        if h==C:break
        L*=B
    seen={0};todo=deque([0])
    while todo:
        a=todo.popleft()
        for f in fs:
            for h,num in states:
                for W in range((a+f)%h, (a+f)%h+num*h,h):
                    y=(a+(M-1)*W)%C
                    if y not in seen:seen.add(y);todo.append(y)
    return seen,states

def exact_mixed(B,M):
    Bs=bpart(B,M);B0=B//Bs
    assert Bs>1 and B0>1
    H=orbit(M,B0)
    D=(M-1)*sum(H);L=gcd(D,(M-1)*B0)
    a=1;R=[]
    for x in H:
        R.append(a%L);a+=(M-1)*x
    assert a%L==1%L
    return L,set(R),B0,H

def brute_mixed(B,M,B0,H):
    Bs=B//B0
    O=[Bs*((pow(Bs,-1,B0)*x)%B0) for x in H]
    D=(M-1)*sum(O);P=bpart(D,B0);E=(M-1)//bpart(M-1,B)
    # Exact projected digit t: for a given r, digit d is possible iff
    # some c in [0,B^t) satisfies c+d*B^t=r mod gcd(B^(t+1),P).
    states=[];u=1
    while u%P:
        h=gcd(B*u,P)
        states.append((u,h))
        u*=B
    seen={1%P};todo=deque(seen)
    while todo:
        r=todo.popleft()
        for u,h in states:
            for d in range(B):
                if (r-d*u)%h>=u:continue
                s=(r+(M-1)*u*d)%P
                if s not in seen:seen.add(s);todo.append(s)
    return P,E,seen,states

if __name__=='__main__':
    stats={'coprime':0,'mixed':0,'coprime_states':0,'mixed_states':0,'multiple_rounds':0,'strict_after_carry':0,'coprime_skipped':0,'mixed_skipped':0}
    rng=Random(170415)
    pairs=[(B,M) for B in range(2,91) for M in range(2,101)]
    pairs += [(rng.randrange(2,300),rng.randrange(2,10000)) for _ in range(3000)]
    pairs += [(60,6751),(60,31),(66,23),(75,26),(78,53)]
    for B,M in pairs:
        if gcd(B,M)==1:
            d,C,H,fs,rounds=exact_coprime(B,M)
            if C>20000 or C*len(H)>30000:stats['coprime_skipped']+=1;continue
            L=B;cost=0
            while True:
                h=gcd(C,L);cost+=min(L//h,C//h)
                if h==C:break
                L*=B
            if C//d*len(H)*cost>200000:stats['coprime_skipped']+=1;continue
            seen,states=brute_coprime(B,M,C,fs)
            assert seen==set(range(0,C,d)),(B,M,C,d,H,fs,rounds,len(seen),seen)
            stats['coprime']+=1;stats['coprime_states']+=len(seen)
            stats['multiple_rounds']+=len(rounds)>1
            stats['strict_after_carry']+=rounds[0][1]!=d
        else:
            B0=B//bpart(B,M)
            if B0==1:continue
            L,R,B0,H=exact_mixed(B,M)
            Bs=B//B0;D=(M-1)*sum(Bs*((pow(Bs,-1,B0)*x)%B0) for x in H)
            P=bpart(D,B0)
            if P*B>200000:stats['mixed_skipped']+=1;continue
            P,E,seen,_=brute_mixed(B,M,B0,H)
            predicted=set()
            for r in range(P):
                n=r+P*((1-r)*pow(P,-1,E)%E) if E>1 else r
                if n%L in R:predicted.add(r)
            assert predicted==seen,(B,M,B0,L,P,E,H,R,seen,predicted)
            stats['mixed']+=1;stats['mixed_states']+=len(seen)
    print(stats,'PASS')

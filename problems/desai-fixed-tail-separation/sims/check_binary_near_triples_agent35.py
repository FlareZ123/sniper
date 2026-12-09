#!/usr/bin/env python3
"""Check the P-2 leading layer and arbitrary common-tail gate."""
from random import Random
from check_binary_valuation_agent35 import profile, initial, moment, ratv, powers_mask


def modcoef(l,k):
    n=l-1-2*k
    return int(k>=0 and n>=0 and k&n==0)


def top_masks(a,E):
    P=1<<a
    shifts=[u for i in range(1,a) for u in (2**i-2,2**(i+1)-3)]
    return {2*P-1-(1<<j) for j in range(a+1)
            if sum(modcoef(P+E+1,2*P-1-(1<<j)-v) for v in shifts)%2}


def predicted(a,E):
    P=1<<a
    out={P-1}
    if E%4==0:
        j=(P+3-E).bit_length()-1
        out.add(2*P-1-(1<<j))
    return out


def tailbit(rho):
    o=sum(l%2 for l in rho)
    t=sum(l>2 and l%4 in (2,3) for l in rho)
    return (o+o*(o-1)//2+t)%2


def check_masks():
    n=0
    for a in range(4,16):
        P=1<<a
        for E in range(2,P-6,2):
            assert top_masks(a,E)==predicted(a,E)
            n+=1
    rng=Random(35)
    for _ in range(3000):
        a=rng.randrange(16,60); P=1<<a
        E=2*rng.randrange(1,(P-6)//2)
        assert top_masks(a,E)==predicted(a,E)
        n+=1
    return n


def check_tails():
    rng=Random(4107)
    n=0; separated=0
    for _ in range(900):
        a=rng.randrange(4,8); P=1<<a; L=P-2
        E=2*rng.randrange(1,(P-6)//2)
        rho=[]; budget=P-3-E
        for _ in range(rng.randrange(7)):
            if budget<2: break
            l=rng.randrange(2,min(budget,16)+1);rho.append(l);budget-=l
        if sum(l%2==0 for l in rho)%2: rho.append(2)
        if sum(rho)+E>P-3: continue
        al=[L,L+1,L+E+3];be=[L+2,L+2,L+E]
        pa=profile(al+rho)[0];pb=profile(be+rho)[0]
        bit=(int(E%4==2)+tailbit(rho))%2
        assert (len(initial(pa,-a))^len(initial(pb,-a)))%2==bit
        d=moment(al+rho)-moment(be+rho)
        assert ratv(d)>=-a and (ratv(d)==-a)==bool(bit)
        n+=1; separated+=bit
    return n,separated


def main():
    n=check_masks()
    t,b=check_tails()
    print(f'PASS: {n} P-2 initial-mask cases, {t} exact arbitrary-tail cases ({b} leading separations)')

if __name__=='__main__':main()

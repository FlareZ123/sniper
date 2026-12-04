#!/usr/bin/env python3
"""T10: closed form for odd n with unique maximizing even h.

Uses T4, T8, and T9's individual MacMahon term valuation. The
independent checker below evaluates term valuations by digit counts;
no assumption about the T10 carry-equivalence theorem is used in it.
"""
from rank2_exact_bit_algorithm import D,Q,envelope,exact_min,permanent,v2,s
import random

def boundaries(h,eps):
    return [(t,u) for t in range(h.bit_length()) if (h>>t)&1
            for u in [1+h%(1<<t)] if 2<=2*u+eps<1<<t]

def term_val(h,eps,u,a,b,c):
    x=h-u; d=2*u+eps
    if max(a,b,c)>x or min(a,b,c)<0 or a+b+c!=2*h+eps: return None
    return (2*h+eps+d+s(d)-s(x)+sum(s(x-z)-s(z) for z in (a,b,c)))

def layer_equal(h,eps,u,p):
    return term_val(h,eps,u,*p)==2*h+eps-D(h-u)+Q(u)

def formula(h):
    """Return exact g(2h+1) if h is positive even and uniquely optimal."""
    M,X=envelope(h)
    if h%2 or X!=[h]: raise ValueError('requires unique even h')
    J=h.bit_length()-1
    if s(h)==J: return 2*h+1-M+1
    assert h%4==2 and s(h)<J
    count=sum(t==2*u-1 and u>=3 for t,u in boundaries(h,1))
    return 2*h+1-M+(1 if count%2 else 2)

def run():
    # Check every possible tripartite for moderate orders. The test compares
    # actual individual term valuations, not a reconstruction of carries.
    checked=eqchecks=0
    for h in range(1,151):
        for eps in (0,1):
            bs=boundaries(h,eps)
            if not bs:continue
            for a in range(h+1):
                for b in range(a,h+1):
                    c=2*h+eps-a-b
                    if not b<=c<=h:continue
                    bits=[layer_equal(h,eps,u,(a,b,c)) for _,u in bs]
                    assert all(v==bits[0] for v in bits),(h,eps,a,b,c,bs,bits)
                    eqchecks+=len(bits)
            # balanced witness is simultaneously an equality case.
            m=(1<<(h.bit_length()-1))-1
            assert all(layer_equal(h,eps,u,(m,m,2*(h-m)+eps)) for _,u in bs)
            checked+=1
    # Full exact T9 comparison, including the s(h)=J endpoint.
    ncases=0
    for h in range(2,1024,2):
        M,X=envelope(h)
        if X!=[h]:continue
        actual,_=exact_min(2*h+1)
        assert formula(h)==actual,(h,formula(h),actual)
        ncases+=1
    # Independently exhaust all triples in smaller unique-even orders and
    # inspect individual u=0,1 terms and direct full graph permanents.
    direct=0
    for h in range(2,130,2):
        M,X=envelope(h)
        if X!=[h]:continue
        best=2*h+100
        for a in range(h+1):
            for b in range(a,h+1):
                c=2*h+1-a-b
                if not b<=c<=h:continue
                if s(h)<h.bit_length()-1:
                    assert term_val(h,1,0,a,b,c)>=2*h+1-M+2
                    v=term_val(h,1,1,a,b,c)
                    assert v is None or v>=2*h+1-M+2
                best=min(best,v2(permanent(a,b,c)))
                direct+=1
        assert best==formula(h),(h,best,formula(h))
    # Construct two near-optimal boundaries, at t=5 and t=69, then add
    # another higher bit. No factorials or graph enumeration at these sizes.
    rng=random.Random(231210)
    huge=0; positives=0
    for h in [(1<<69)+(1<<5)+2,(1<<75)+(1<<69)+(1<<5)+2,
              (1<<90)+(1<<20)+(1<<7)+4,(1<<120)+(1<<60)+(1<<4)+4]:
        for eps in (0,1):
            bs=boundaries(h,eps)
            if len(bs)<2:continue
            m=(1<<(h.bit_length()-1))-1
            p=(m,m,2*(h-m)+eps)
            assert all(layer_equal(h,eps,u,p) for _,u in bs)
            positives+=1
            for j in range(2000):
                if j%2:
                    a=rng.randrange(h+1);b=rng.randrange(h+1)
                else:
                    a=m-rng.randrange(1<<min(20,h.bit_length()-1))
                    b=m-rng.randrange(1<<min(20,h.bit_length()-1))
                c=2*h+eps-a-b
                if not 0<=c<=h:continue
                bits=[layer_equal(h,eps,u,(a,b,c)) for _,u in bs]
                assert all(v==bits[0] for v in bits),(h,eps,bs,a,b,c,bits)
                positives+=bool(bits[0]);huge+=1
    h=(1<<69)+(1<<5)+2
    assert envelope(h)[1]==[h]
    assert formula(h)==2*h+1-D(h)+2
    print(f'PASS {checked} moderate boundary families; {eqchecks} layer comparisons; {ncases} T9 exact orders; {direct} direct graph profiles; {huge} huge triples ({positives} positive witnesses)')

if __name__=='__main__':run()

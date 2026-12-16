"""Exact diagnostics for the one-exterior-transit merge-Y theorem.
No dependencies. Run python3 forest_one_transit57.py.
The proof does not depend on sampling. A32 trilinear recurrence is an
independent check of the four-term normalization at rational field points.
"""
from itertools import product
from random import Random
from functools import lru_cache

PRIME=1000000007
RNG=Random(571211)

def check_field(M,a,b,d,delta,A,B,pos,x):
    p=PRIME
    xp=lambda e:pow(x,e,p)
    z=lambda e:(1-xp(e))%p
    inv=lambda y:pow(y,-1,p)
    def mul(xs):
        r=1
        for y in xs:r=r*y%p
        return r
    def arm(O,J):
        c={0:1}; k=1
        for w in O:
            for s in list(c):
                if s:c[s]=c[s]*z(M+w)*inv(z(w-s))%p
            c[w]=-sum(c.values())%p;k=k*inv(z(M+w))%p
        for w in J:
            for s in list(c):
                if s:c[s]=c[s]*z(-w)*inv(z(M+s-w))%p
            k=k*inv(z(-w))%p
        return c,k
    Oa=[a,a+delta] if pos=='A' else [a]
    Ob=[b,b+delta] if pos=='B' else [b]
    Oc=[d,d+delta] if pos=='C' else [d]
    ca,ka=arm(Oa,A);cb,kb=arm(Ob,B);cc,kc=arm(Oc,[])
    tr=sum(ca[s]*cb[t]*cc[u]*inv(z(2*M-M*sum(v>0 for v in (s,t,u))-s-t-u))
           for s,t,u in product(ca,cb,cc))%p
    P,Q=sum(A),sum(B);D=a+b;S=D+d
    ea,eb=(-1)**(len(A)+1),(-1)**(len(B)+1)
    va=lambda s:mul(z(M+s-v)*inv(z(v)) for v in A)
    vb=lambda s:mul(z(M+s-v)*inv(z(v)) for v in B)
    VA,VB=va(a),vb(b)
    aa=lambda s:inv(z(M-s)*z(s+d)%p)
    ad=lambda s,t:inv(z(s+t)*z(M+s+t+d)%p)
    common=-ea*eb*xp(M-d+P+Q)*VA*VB*inv(z(2*M)*z(M-d)%p)
    Ta=aa(a);Tb=aa(b);Td=ad(a,b)
    if pos=='A':
        U=z(M+a+delta)*inv(z(delta))%p
        W=z(M+a)*inv(z(delta))*VA*inv(va(a+delta))%p
        Ta=U*Ta-xp(delta)*W*aa(a+delta)
        Td=U*Td-xp(2*delta)*W*ad(a+delta,b)
    elif pos=='B':
        U=z(M+b+delta)*inv(z(delta))%p
        W=z(M+b)*inv(z(delta))*VB*inv(vb(b+delta))%p
        Tb=U*Tb-xp(delta)*W*aa(b+delta)
        Td=U*Td-xp(2*delta)*W*ad(a,b+delta)
    else:
        common=ea*eb*xp(2*(M-d)-delta+P+Q)*VA*VB*inv(z(2*M)*z(M-d)*z(M-d-delta)%p)
        Ta=Ta*inv(z(a+d+delta))
        Tb=Tb*inv(z(b+d+delta))
        Td=Td*inv(z(M+S+delta))
    F=(common+eb*xp(Q)*VB*Ta+ea*xp(P)*VA*Tb-xp(D)*Td)%p
    norm=z(M+d)*ea*eb*xp(-P-Q)*inv(VA*VB%p)%p
    if pos=='C':norm=norm*z(M+d+delta)%p
    assert tr==norm*F%p,(M,a,b,d,delta,A,B,pos)

# Characteristic-two formal units truncated at degree bound, as bitsets.
def mult(p,q,mask):
    z=0
    while q:
        v=q&-q;z^=p<<(v.bit_length()-1);q^=v
    return z&mask

def prod_ratio(num,den,L):
    mask=(1<<(L+1))-1;r=1
    for e in num:
        if e<=L:r=(r^(r<<e))&mask
    for e in den:
        while e<=L:r=(r^(r<<e))&mask;e*=2
    return r

def first_gap(M,a,b,d,delta,A,B,pos):
    """Direct formal expansion of exactly the tied positive-minus-negative terms.
    P=D, Q>D, not the competing positive term. Returns first odd degree.
    """
    D=a+b;S=D+d;h=b+d;L=min(M-1,D+2*delta)
    A_num=[M+a-v for v in A];A_den=list(A)
    B_num=[M+b-v for v in B];B_den=[M+b+delta-v for v in B]
    f=lambda num,den:prod_ratio(num,den,L)
    if pos=='C':
        r=f(A_num,A_den+[M-b,h,h+delta])^f([],[D,M+S,M+S+delta])
    elif pos=='A':
        ratio_num=[M+a-v for v in A];ratio_den=[M+a+delta-v for v in A]
        r=f(A_num,A_den+[M-b,h])^f([M+a+delta],[delta,D,M+S])
        r^=f([M+a]+ratio_num,[delta,D+delta,M+S+delta]+ratio_den)<<(2*delta)
    else:
        r=f(A_num+[M+b+delta],A_den+[delta,M-b,h])
        r^=f(A_num+[M+b]+B_num,A_den+[delta,M-b-delta,h+delta]+B_den)<<delta
        r^=f([M+b+delta],[delta,D,M+S])
        r^=f([M+b]+B_num,[delta,D+delta,M+S+delta]+B_den)<<(2*delta)
    r&=(1<<(L+1))-1
    return (r&-r).bit_length()-1 if r else None

@lru_cache(None)
def partitions(n,lo):
    if n==0:return ((),)
    if n<lo:return ()
    return tuple((v,)+r for v in range(lo,n+1) for r in partitions(n-v,v+1))

def diagnostic():
    field=0;gaps=0;special=0;bypos={p:0 for p in 'ABC'}
    for _ in range(2000):
        S=3*RNG.randint(1,40);M=5*S;delta=2*S//3
        a=RNG.randrange(1,S-1);b=RNG.randrange(1,S-a);d=S-a-b
        pos=RNG.choice('ABC');wa=a+(delta if pos=='A' else 0);wb=b+(delta if pos=='B' else 0);wc=d+(delta if pos=='C' else 0)
        if wa+wb+wc+2>=M:continue
        A=tuple(sorted(RNG.sample(range(wa+1,wa+1+(M-wa-wb-wc-1)//2),RNG.randint(1,min(6,(M-wa-wb-wc-1)//2)))))
        B=tuple(sorted(RNG.sample(range(wb+1,M-max(A)-wc),RNG.randint(1,min(6,M-max(A)-wc-wb-1)))))
        check_field(M,a,b,d,delta,A,B,pos,RNG.randrange(2,PRIME-1));field+=1
    for S in (3,6,9,12,15,18,21,24,27,30,33):
      M=5*S;delta=2*S//3
      for a in range(1,S-1):
       for b in range(1,S-a):
        d=S-a-b;D=a+b;h=b+d
        for pos in 'ABC':
         wa=a+(delta if pos=='A' else 0);wb=b+(delta if pos=='B' else 0);wc=d+(delta if pos=='C' else 0)
         for A in partitions(D,wa+1):
          expected=(delta if pos=='A' else A[0] if len(A)>1 else h if pos=='C' else min(h,delta) if h!=delta else D+2*delta)
          if pos=='B' and len(A)==1 and h==delta:special+=1
          # Test competitors before, exactly at and after expected gap,
          # plus a maximal-tail competitor that challenges high corrections.
          candidates=set((D+1,D+expected-1,D+expected,D+expected+1,M-max(A)-wc-1))
          for Q in sorted(candidates):
           if Q<=D:continue
           if Q==M-max(A)-wc-1:
            Bs=[(Q,)] if Q>wb else []
           else:
            Bs=[B for B in partitions(Q,wb+1) if max(A)+max(B)+wc<M]
            if len(Bs)>4:Bs=[Bs[0],Bs[-1]]+RNG.sample(Bs[1:-1],2)
           for B in Bs:
            got=first_gap(M,a,b,d,delta,A,B,pos)
            assert got==expected,(S,a,b,d,A,B,pos,expected,got)
            gaps+=1;bypos[pos]+=1
            if Q==D+expected:
             budget=D-len(A)*a+Q-len(B)*b+delta
             if expected<=S or len(B)>=2:assert 3*budget<2*M
             else:assert pos=='B' and len(A)==len(B)==1 and h==delta and 3*a==S
    print('PASS exact field transfers',field,'first-gap profiles',gaps,'positions',bypos,'special tied A cases',special)
if __name__=='__main__':diagnostic()

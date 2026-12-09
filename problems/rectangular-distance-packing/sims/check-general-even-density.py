from fractions import Fraction

def solution(K,w):
    q,r=divmod(w-1,K); a=q+1
    if r==0:
        P=2*K; pos=[(K*j,K*(j%2)) for j in range(a)]
        t={K*j:Fraction(1,2*K) for j in range(a)}
    else:
        P=2*(K*(a+1)-r)
        pos=[(K*j,(K*j+2*K*s)%P) for j in range(a) for s in range(a-j)]
        pos +=[(K*j+r,(2*K*a-K*j-r+2*K*s)%P) for j in range(a) for s in range(j+1)]
        t={K*j:Fraction(a-j,P) for j in range(a)}
        t.update({K*j+r:Fraction(j+1,P) for j in range(a)})
    return P,pos,t

if __name__=='__main__':
    for K in range(1,21):
      for w in range(1,101):
        P,pos,t=solution(K,w)
        assert len(set(pos))==len(pos)
        assert sum(t.values())==Fraction(len(pos),P)
        assert P>=2*K
        for i in range(w):
            assert sum(2*max(K-abs(i-j),0)*x for j,x in t.items())==1
        for i,(r,c) in enumerate(pos):
            for s,d in pos[i+1:]:
                v=abs(c-d); assert abs(r-s)+min(v,P-v)>=2*K
    print('2000 exact density certificates passed')

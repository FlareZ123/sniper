from math import comb
from functools import lru_cache

def C(n,k):return comb(n,k) if 0<=k<=n else 0
@lru_cache(None)
def P(p,J,U,T):
    if J<=0:return 0
    return sum((J-h-((T-h*U)%p))//p+1 for h in range(1,J+1))
@lru_cache(None)
def Hraw(p,J,U,T):
    # signed sum at order 2p, normalized by p: h odd, i arbitrary.
    if J<=0:return 0
    s=0
    for h in range(1,J+1,2):
        i=(T-h*U)%p
        n=(J-h-i)//p+1
        if n>0 and n%2:s+=(-1)**i
    return s
@lru_cache(None)
def Eraw(p,J,U,T):
    if J<=0:return 0
    s=0
    for h in range(2,J+1,2):
        i=(T-h*U)%p
        n=(J-h-i)//p+1
        if n>0 and n%2:s+=(-1)**i
    return s

def odd_diff(p,g,k,U,V,T):
    return sum((-1)**i*C(2*g,i)*(P(p,k-p*i,U,T)-P(p,k-p*i,V,T)) for i in range((k-1)//p+1))
def even(p,g,k,U,T,func):
    return sum((-1)**i*C(g,i)*func(p,k-2*p*i,U,T) for i in range((k-1)//(2*p)+1))

def check():
    checks=0
    for p in (3,5,7,11,13,17,19,23):
        v=(p+1)//2; h0=(p-1)//2
        for g in (5,7,9,13,25,27,51):
            for k in range(2,min(p*g-1,12*p)+1,2):
                S=(k-1)//p;r=k-p*S;t0=S//2
                cp=C(2*g-2,S);cm=C(2*g-2,S-1)
                for T in range(p):
                    # exact order-p endpoint and half contrast
                    e01=odd_diff(p,g,k,0,1,T)
                    pred=(-1)**S*cp*(r-2*T) if T<=r else (-1)**(S-1)*cm*(p+r-2*T)
                    if r==p and T==0:pred=0
                    assert e01==pred,("endpoint",p,g,k,T,e01,pred)
                    D=max(0,r-T)-P(p,r,v,T)
                    e0v=odd_diff(p,g,k,0,v,T)
                    pred=(-1)**S*((cp+cm)*D-cm*(h0-T))
                    assert e0v==pred,("half",p,g,k,T,e0v,pred)
                    E0,E1,Ev=[even(p,g,k,U,T,Eraw) for U in (0,1,v)]
                    H0,H1,Hv=[even(p,g,k,U,T,Hraw) for U in (0,1,v)]
                    assert E0-Ev==H0,("E0",p,g,k,T,E0,Ev,H0)
                    assert E1-Ev==-H1,("E1",p,g,k,T,E1,Ev,H1)
                    assert abs(Hv)<=2*C(g-1,t0),("H bound",p,g,k,T,Hv)
                    if 2*T%p==r%p:
                        if not (r==p-1 and T==h0):
                            assert max(abs(e0v),abs(e0v-e01))*2>=cm,("weak",p,g,k,T,e0v,e01,cm)
                    if r==p-1 and T==h0 and S%2==0:
                        j=S//2;z=(p-1)//4 if p%4==1 else -(p+1)//4
                        Aj=C(g-2,j)-C(g-2,j-1)
                        assert H0==z*(-1)**j*Aj and Hv==0,("signed",p,g,k,T,H0,Hv,z,Aj)
                        assert Hraw(p,k,0,T)==z*(2*j+1) and Hraw(p,k,v,T)==0,("raw signed",p,g,k,T)
                    checks+=1
    print('Independent quotient identities:',checks,'profiles PASS')
if __name__=='__main__':check()

"""General merge-Y exact transfer and characteristic-two tied series."""
from itertools import product
from functools import lru_cache
from random import Random
from fractions import Fraction

def prod_ratio(num,den,L):
    mask=(1<<(L+1))-1;r=1
    for e in num:
        assert e>0,e
        if e<=L:r=(r^(r<<e))&mask
    for e in den:
        assert e>0,e
        while e<=L:r=(r^(r<<e))&mask;e*=2
    return r

def lam(M,O,I,i):
    """lambda_s = sign*x^shift*prod(1-x^num)/prod(1-x^den)."""
    s=O[i];a=O[0]
    shift=sum(s-t for t in O[:i]);sign=(-1)**i
    num=[M+t for j,t in enumerate(O) if i!=j]
    den=[abs(t-s) for j,t in enumerate(O) if i!=j]
    if i:
        num += [M+a-v for v in I];den += [M+s-v for v in I]
    return shift,sign,num,den

def tied_terms(M,OA,OB,OC,A,B,L):
    """Return parity series of V_A*T_b and T_D, where P=D."""
    a,b,d=OA[0],OB[0],OC[0];D=a+b
    mask=(1<<(L+1))-1;F=0;G=0
    for j,t in enumerate(OB):
        e,sg,n,m=lam(M,OB,B,j)
        F^=prod_ratio(n+[M+a-v for v in A],m+list(A)+[M-t]+[t+u for u in OC],L)<<e
    for i,s in enumerate(OA):
        ea,sa,na,ma=lam(M,OA,A,i)
        for j,t in enumerate(OB):
            eb,sb,nb,mb=lam(M,OB,B,j)
            G^=prod_ratio(na+nb,ma+mb+[s+t]+[M+s+t+u for u in OC],L)<<(ea+eb+s+t-D)
    return F&mask,G&mask

def first_gap(M,OA,OB,OC,A,B,L):
    f,g=tied_terms(M,OA,OB,OC,A,B,L);v=f^g
    return (v&-v).bit_length()-1 if v else None

def exact_field(M,OA,OB,OC,A,B,x,p):
    z=lambda e:(1-pow(x,e,p))%p
    inv=lambda x:pow(x,-1,p)
    def mul(xs):
        r=1
        for y in xs:r=r*y%p
        return r
    def arm(O,J):
        c={0:1};k=1
        for w in O:
            for s in list(c):
                if s:c[s]=c[s]*z(M+w)*inv(z(w-s))%p
            c[w]=-sum(c.values())%p;k=k*inv(z(M+w))%p
        for w in J:
            for s in list(c):
                if s:c[s]=c[s]*z(-w)*inv(z(M+s-w))%p
            k=k*inv(z(-w))%p
        return c,k
    ca,ka=arm(OA,A);cb,kb=arm(OB,B);cc,kc=arm(OC,[])
    tr=sum(ca[s]*cb[t]*cc[u]*inv(z(2*M-M*sum(v>0 for v in (s,t,u))-s-t-u))
           for s,t,u in product(ca,cb,cc))%p
    a,b,d=OA[0],OB[0],OC[0];D=a+b;P,Q=sum(A),sum(B)
    va=lambda s:mul(z(M+s-v)*inv(z(v)) for v in A)
    vb=lambda s:mul(z(M+s-v)*inv(z(v)) for v in B)
    VA,VB=va(a),vb(b);ea,eb=(-1)**(len(A)+1),(-1)**(len(B)+1)
    c=lambda s:inv(z(M-s)*mul(z(s+u) for u in OC)%p)
    k=lambda s,t:inv(z(s+t)*mul(z(M+s+t+u) for u in OC)%p)
    def lv(O,I,i):
        e,sg,n,m=lam(M,O,I,i)
        return sg*pow(x,e,p)*mul(z(v) for v in n)*inv(mul(z(v) for v in m))%p
    aa=[lv(OA,A,i) for i in range(len(OA))];bb=[lv(OB,B,j) for j in range(len(OB))]
    Ta=sum(v*c(s) for s,v in zip(OA,aa))%p;Tb=sum(v*c(t) for t,v in zip(OB,bb))%p
    Td=sum(v*w*pow(x,s+t-D,p)*k(s,t) for (s,v),(t,w) in product(zip(OA,aa),zip(OB,bb)))%p
    m=len(OC);F0=(-1)**m*ea*eb*pow(x,m*M-sum(OC)+P+Q,p)*VA*VB*inv(z(2*M)*mul(z(M-u) for u in OC)%p)%p
    F=(F0+eb*pow(x,Q,p)*VB*Ta+ea*pow(x,P,p)*VA*Tb-pow(x,D,p)*Td)%p
    norm=mul(z(M+u) for u in OC)*ea*eb*pow(x,-P-Q,p)*inv(VA*VB%p)%p
    assert tr==norm*F%p,(M,OA,OB,OC,A,B)
    return tr, F, norm

def solve_special():
    # t=1, M=45, a=5,b=3,d=1, theta=2, all three arms subdivided once.
    # Tied difference linear in R_B. Compute its coefficient exactly by
    # replacing the ratio of shifted B's two VA-type products by 0 or 1.
    M=45;OA=(5,7);OB=(3,5);OC=(1,3);A=(8,);a,b,d=5,3,1;D=8;L=M-1
    def contributions():
        mask=(1<<(L+1))-1;U=[0,0]
        for j,t in enumerate(OB):
            e,sg,n,m=lam(M,OB,(),j)
            U[j]^=prod_ratio(n+[M+a-v for v in A],m+list(A)+[M-t]+[t+u for u in OC],L)<<e
        for i,s in enumerate(OA):
            ea,sa,na,ma=lam(M,OA,A,i)
            for j,t in enumerate(OB):
                eb,sb,nb,mb=lam(M,OB,(),j)
                U[j]^=prod_ratio(na+nb,ma+mb+[s+t]+[M+s+t+u for u in OC],L)<<(ea+eb+s+t-D)
        return [v&mask for v in U]
    U0,U1=contributions();assert U1&3==0 and U1&4 and U0&3==0
    # R* = U0 / U1 mod X^(M-theta), by formal long division.
    T=U0>>2;C=U1>>2;N=M-2;mask=(1<<N)-1
    target=0
    for j in range(N):
        if T>>j&1:target|=1<<j;T^=C<<j
    assert target&1
    # Peel all distinct m_i < M-theta. Each contributes leading exponent m_i.
    R=target;masses=[];min_m=M+b-(M-max(A)-max(OC)-1)
    for m in range(1,N):
        if R>>m&1:
            assert m>=min_m,(m,min_m)
            masses.append(M+b-m)
            R^=R<<(m+2);R&=mask
            v=m
            while v<N:R^=R<<v;R&=mask;v*=2
    assert R==1
    B=tuple(sorted(masses));print('special target bits', [j for j in range(N) if target>>j&1]);print('unique inward B',B,'Q',sum(B),'gap',sum(B)-D)
    print('tied difference first gap <M',first_gap(M,OA,OB,OC,A,B,L))
    # Test the candidate at a finite field point of x^45=2.
    for p in (1000000007,1000000009,100003,100019,101):
        import math
        if math.gcd(M,p-1)!=1:continue
        x=pow(2,pow(M,-1,p-1),p);assert pow(x,M,p)==2
        try:r=exact_field(M,OA,OB,OC,A,B,x,p)
        except ValueError:continue
        print('finite field certificate',p,x,r)
        assert r[0]!=0
        break
    else:raise AssertionError('no certificate')

if __name__=='__main__':solve_special()

@lru_cache(None)
def partitions(n,lo):
    if n==0:return ((),)
    if n<lo:return ()
    return tuple((v,)+r for v in range(lo,n+1) for r in partitions(n-v,v+1))

def coarse_cap(u,k,c1,c2):
    if u==1:return Fraction(c1,2)
    if u==2:return Fraction(c1,3)+Fraction(c2,6)
    return Fraction(c1,3)+Fraction(c2,9)+Fraction(k+4,18)

def predicted_gap(S,a,b,d,mask,A,B):
    M=5*S;D=a+b;h=b+d;count=sum(mask);theta=2*S//(3*count)
    v=(mask[0]+mask[1])*theta;w=(mask[1]+mask[2])*theta
    if len(A)>1:
        s=A[0]
        if s!=v:return min(s,v)
        assert len(A)==2 and A[1]<h and A[1]<2*v
        return A[1]
    if h!=v:return min(h,v)
    if w!=v:return v+min(v,w)
    assert count==3
    if D<2*v:return D+2*v
    if D>2*v:return 4*v
    # The unique higher-degree collision requires special separate handling.
    e=M+b+theta-max(B);r=5*v
    if e==r:return None
    return min(e,r)

def diagnostic(seed=571212):
    R=Random(seed);nf=0;ng=0;special=0;tie=0
    for _ in range(2500):
        # Random arbitrary outward lists (not just one transit per arm).
        M=R.randint(25,160)
        cuts=sorted(R.sample(range(1,M-2),2));ends=[cuts[0],cuts[1]-cuts[0],M-1-cuts[1]]
        if min(ends)<2:continue
        ca=sorted(R.sample(range(1,ends[0]+1),R.randint(2,min(6,ends[0]))))
        cb=sorted(R.sample(range(1,ends[1]+1),R.randint(2,min(6,ends[1]))))
        cc=sorted(R.sample(range(1,ends[2]+1),R.randint(1,min(4,ends[2]))))
        j=R.randint(1,len(ca)-1);k=R.randint(1,len(cb)-1)
        exact_field(M,ca[:j],cb[:k],cc,ca[j:],cb[k:],R.randrange(2,1000000006),1000000007);nf+=1
    for mask in [(1,1,0),(1,0,1),(0,1,1),(1,1,1)]:
        c=sum(mask)
        for S in range(3*c,3*c*9+1,3*c):
            M=5*S;theta=2*S//(3*c)
            for a in range(1,S-1):
                for b in range(1,S-a):
                    d=S-a-b;D=a+b
                    O=[(z,z+theta) if e else (z,) for z,e in zip((a,b,d),mask)]
                    for A in partitions(D,O[0][-1]+1):
                        assert len(A)>0
                        # First-gap prediction only depends on Bmax for the special profile.
                        # Sample all possible maxima at small S; others focus on forced Q and boundary.
                        lim=M-max(A)-max(O[2])-1;lo=max(O[1])+1
                        bs={lo,lim,(lo+lim)//2}
                        if S<=18:bs.update(range(lo,lim+1))
                        r=predicted_gap(S,a,b,d,mask,A,(lim,))
                        if r is not None:bs.update([D+r,D+r-1,D+r+1])
                        if c==3 and 9*a==5*S and 3*b==S:bs.update([30*S//9,30*S//9-1,30*S//9+1])
                        for Bmax in bs:
                            if Bmax<lo or Bmax>lim:continue
                            B=(Bmax,)
                            r=predicted_gap(S,a,b,d,mask,A,B)
                            got=first_gap(M,*O,A,B,M-1)
                            if r is None:
                                special+=1;assert got is None or got>20*S//9
                            else:assert got==r,(S,a,b,d,mask,A,B,r,got)
                            ng+=1
                        if r is not None:
                            Q=D+r
                            if Q<=D:continue
                            # test up to three partitions of forced Q
                            Bs=[B for B in partitions(Q,lo) if max(B)<=lim]
                            if len(Bs)>3:Bs=[Bs[0],Bs[-1],R.choice(Bs[1:-1])]
                            for B in Bs:
                                rr=predicted_gap(S,a,b,d,mask,A,B)
                                got=first_gap(M,*O,A,B,M-1)
                                assert rr is None or got==rr,(S,a,b,d,mask,A,B,rr,got)
                                ng+=1
                                if rr!=r:continue
                                tie+=1
                                E=D-len(A)*a+Q-len(B)*b+2*S//3
                                if 3*E>=2*M:
                                    assert c==3 and len(A)==1 and b+d==4*S//9
                                    assert len(B)<=2
                                    k=len(B)
                                    assert max(B)-b<2*M//3 or k==1
                                    for u in range(1,6):assert coarse_cap(u,k,1,k)<1
    print('PASS arbitrary exact transfers',nf,'equal-transit first-gap tests',ng,'special high collisions',special,'forced ties',tie)

if __name__=='__main__':diagnostic()

#!/usr/bin/env python3
"""Independent exact shuffle moments and complete one-bridge parameter scan."""
from math import comb
from fractions import Fraction
from itertools import combinations

def moments(a,b,k):
    M=a+b
    C=A=W1=J1=R1=RJ1=W2=J2=JJ2=0
    for l in range(1,b+1):
        j=l-1; r=k+j; q=M-r; L=b-j
        p=comb(r-1,k-1)
        w=p*comb(q,L)
        c1=p*comb(q+1,L+1)
        c2=p*comb(q+2,L+2)
        C+=w; A+=r*w
        W1+=c1; J1+=j*c1; R1+=r*c1; RJ1+=r*j*c1
        W2+=c2; J2+=j*c2; JJ2+=j*j*c2
        G=l*W1-J1
        RG=l*R1-RJ1
        G2=l*(l+1)*W2-(2*l+1)*J2+JJ2
        yield l,C,A,G,RG,G2

def posnum(a,k,d,D):
    # Positive raw sum over this chain = result/(2*(a+1-k)*D).
    L=a+1-k
    if d>=0:
        return L*((a+1)*d+(a-k)*D)
    t=(-L*d)//(D-d)+1
    if t>=L: return 0
    cnt=L-t
    return cnt*(2*L*d+(t+L-1)*(D-d))

def check(a,b,k,l,C,A,G,RG,G2):
    n=a+b+1; D=C*G; rB=A+G
    u=RG*C-A*G; v=(RG+G2)*C-rB*G
    U=n*RG*C-(n+1)*A*G; V=n*(RG+G2)*C-(n+1)*rB*G
    H=(a+1)*abs(U)+(b+1)*abs(V)
    L=a+1-k; R=b+1-l
    P=R*posnum(a,k,u,D)+L*posnum(b,l,v,D)
    return P,2*L*R*D,H,2*n*(n+1)*D

def brute_small():
    cases=0
    for a in range(1,6):
        for b in range(1,6):
            M=a+b;n=M+1
            for k in range(1,a+1):
                for row in moments(a,b,k):
                    l,C,A,G,RG,G2=row
                    Q=[];P=[]
                    for pos in combinations(range(M),a):
                        S=set(pos);aa=[f'a{i+1}' for i in range(a)]
                        bb=[f'b{i+1}' for i in range(b)]
                        W=[aa.pop(0) if i in S else bb.pop(0) for i in range(M)]
                        r=W.index(f'a{k}');s=W.index(f'b{l}')
                        if r>=s:continue
                        Q.append(W)
                        for t in range(r+1,s+1):P.append(W[:t]+['x']+W[t:])
                    assert (C,G)==(len(Q),len(P))
                    def raw(W,el):
                        return Fraction(sum(w.index(el)+1 for w in W),len(W))
                    d=[(raw(P,y)-raw(Q,y),raw(P,y)/(n+1)-raw(Q,y)/n) for y in Q[0]]
                    p=sum(max(0,x[0]) for x in d);h=sum(abs(x[1]) for x in d)
                    pn,pd,hn,hd=check(a,b,k,*row)
                    assert (Fraction(pn,pd),Fraction(hn,hd))==(p,h)
                    cases+=1
    assert cases==225
    print('brute all valid shuffles and insertion slots:',cases,'PASS')

def scan(limit=93):
    first=[None,None]
    seen=0
    for n in range(3,limit+1):
        for a in range(1,n-1):
            b=n-1-a
            for k in range(1,a+1):
                for l,C,A,G,RG,G2 in moments(a,b,k):
                    seen+=1
                    P,Pd,H,Hd=check(a,b,k,l,C,A,G,RG,G2)
                    if P>(n-1)*Pd and first[0] is None:
                        first[0]=(n,a,b,k,l,Fraction(P,Pd))
                        print('first raw',first[0],flush=True)
                    if H*(n+1)>(n-1)*Hd and first[1] is None:
                        first[1]=(n,a,b,k,l,Fraction(H,Hd))
                        print('first normalized',first[1],flush=True)
        if n%10==0: print('through',n,'cases',seen,flush=True)
    assert seen==comb(94,4)==3049501
    assert first[0]==(93,29,63,6,17,Fraction(408848972356129777198123995507904822,4443512792751476846675748213611145))
    assert first[1]==(68,31,36,14,20,Fraction(15432329762272494159821372243835401,15892371367543609735248214034116163))
    print('exhaustive through',limit,'cases',seen,'PASS')

if __name__=='__main__':
    brute_small()
    a=b=101; k=l=51; n=a+b+1
    row=next(row for row in moments(a,b,k) if row[0]==l)
    _,C,A,G,RG,G2=row
    T=(b+1)*(RG+G2)+(n+1)*(b-l)*G
    U=(b+1)*(A+G)+n*(b-l)*C
    assert C==180200509365116430834121184084894227116588341829287927773320
    assert G==2036012270320863096856230694053445047184283586119307368799936
    assert T==43797499915677656855969631347663131394908085692885500555454779984
    assert U==3798487669299346199331654402689312035977809235417975058945176696
    P,Pd,H,Hd=check(a,b,k,*row)
    assert P>202*Pd and H*204>202*Hd
    print('all four pinned aggregates PASS; exact raw and normalized:',Fraction(P,Pd),Fraction(H,Hd))
    scan()

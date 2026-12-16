"""Exact rational certificates for the six-label and restored-anchor frontier.
Run in the dual-server domination sims directory. Local isolated replay can
supply the unchanged inherited routines from base.py (transcribed from the
named repository files); no scipy or numerical optimizer is used here.
"""
from fractions import Fraction as Q
try:
    from b5_mixture_certificate import H, dense, star, joint
    from b5_matching_frontier_agent55 import white_bound
except ImportError:
    from base import H, dense, star, joint, white_bound

# Integer weights, common denominator; final weight is the exact remainder.
D=10**8
DATA={
  16:(2762175, [((0,0,2,4,1),23612866),((0,1,2,3,1),30244436),((1,1,2,2,0),27089899),((2,2,1,1,0),10560532),((3,2,1,1,0),7836967),((3,3,0,1,0),655302)]),
  17:(1969546, [((0,0,2,4,1),19695455),((0,1,2,3,1),26676453),((1,1,2,3,0),13981919),((2,2,2,2,0),24015669),((3,2,1,2,0),10408981),((3,3,1,1,0),5221523)]),
  19:(2022795, [((0,0,3,4,1),24273535),((0,1,3,3,1),10763446),((1,1,3,3,0),6628640),((2,1,2,3,0),42818348),((5,1,0,3,0),15516032)])}

def check_mix(M,A):
    d=6; p=M-d-1
    theta,raw=DATA[M]; raw=list(raw)
    raw[-1]=(raw[-1][0],D-sum(w for _,w in raw[:-1]))
    assert all(w>0 for _,w in raw) and sum(w for _,w in raw)==D
    for (r,s,x,y,k),_ in raw:
        assert min(r,s,x,y)>=0 and r+s<=d and x+y<=p and k in (0,1,2)
        assert r+x+(k==1)>0 and s+y+(k==2)>0
    def cost(g,h,j,al):
        r,s,x,y,k=al; m,z=(d,r+s) if g==0 else (p,x+y)
        if z==m: return Q(1)
        T=d-(g==0); W=p-(g==1)
        R=H(T,r,h)*H(W,x,j); B=H(T,s,h)*H(W,y,j)
        Z=H(T,r+s,h)*H(W,x+y,j)
        if g==0 and k==1:R=Z=0
        if g==0 and k==2:B=Z=0
        return Q(z,m)+Q(m-z,m)*(R+B-Z)
    maxima=[]
    for g in range(2):
        maxima.append(max(sum(Q(w,D)*cost(g,h,j,al) for al,w in raw)+Q(theta,D)*(j if g==0 else -h)
            for h in range(1,d-(g==0)+1)
            for j in range(max(0,d-h-(g==0)),p-(g==1)+1)))
    u=sum(Q(w,D)*int(k!=0 or not(r and s)) for (r,s,x,y,k),w in raw)
    bound=u+d*maxima[0]+p*maxima[1]
    assert bound<A+1,(M,A,bound)
    print('mix M=',M,'target=',A,'bound=',bound,'approx=',float(bound))
    return bound

def easy(M,e,w,d,A):
    return dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A) or M+e-white_bound(M,d)<=A

def almost_total(n,A):
    # Any pair of three anchor-group sizes k has cost min(k+3,n-k).
    # If all three pair sums miss A, the only potentially hard sizes
    # in the orders used below are (4,4,4) at n=19 and (3,3,3) at n=15.
    hard=[]
    for s in range(2,n-2):
      for t in range(s,n-2):
       for u in range(t,n-2):
        c=n-3-s-t-u
        if c<0:continue
        if all(min(k+3,n-k)>A for k in (s+t,s+u,t+u)):
            hard.append((s,t,u,c))
    if n in (15,19):
        a=(n-3)//4
        assert hard==[(a,a,a,a)],(n,A,hard)
        # Symmetric singleton-trace saving lemma applies with c=a.
        assert 2*a+2<=A
    else:assert not hard,(n,A,hard)
    print('almost-total',n,'target',A,'symmetric cases',hard)

def main():
    for M,A in [(16,8),(17,9),(19,10)]:check_mix(M,A)
    for n in (16,18,20,22,24):
        A=3*(n-1)//5;M=n-1
        assert all(easy(n,0,0,d,A) for d in range(2,n))
        almost_total(n,A)
        bad=[d for d in range(2,M) if not easy(M,1,0,d,A)]
        assert bad==([] if n==16 else [6]),(n,bad)
        if n==18:check_mix(M,A-1)
        if n>=20:
            x=M-6
            assert x>=13 and x%2==1 and M+1-(x+5)//2<=A
        print('FULL b=5',n,'target',A,'restored exceptional degrees',bad)
    for n in (15,17,19):
        A=3*(n-1)//5
        almost_total(n,A)
        bad=[d for d in range(2,n) if not easy(n,0,0,d,A)]
        assert bad==([] if n==15 else [6])
        if bad:check_mix(n,A)
        M=n-1
        bad=[d for d in range(2,M) if not easy(M,1,0,d,A)]
        if n==17:
            assert 6 in bad
            check_mix(M,A-1);bad.remove(6)
        print('PARTIAL b=5',n,'unanchored and almost-total closed; restored degrees',bad)
    print('PASS: new complete b=5 orders 16,18,20,22,24, conditional inherited estimates')

if __name__=='__main__':main()

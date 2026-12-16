#!/usr/bin/env python3
"""Exact anchored odd-order b=5 closure, with one-anchor restoration."""
from fractions import Fraction as Q
from b5_mixture_certificate import H, dense, star, joint
from b5_matching_frontier_agent55 import white_bound
D=10**8
WIT={
 (25,2):(0,0,(((1,1,3,5,0),D),)),
 (25,3):(0,0,(((1,1,3,5,0),D),)),
 (25,4):(0,0,(((1,1,3,5,0),D),)),
 (25,5):(0,0,(((1,1,3,4,0),D),)),
 (25,6):(0,0,(((1,2,3,4,0),D),)),
 (27,2):(0,0,(((1,1,4,5,0),D),)),
 (27,3):(0,0,(((1,1,4,5,0),D),)),
 (27,4):(0,0,(((1,1,4,5,0),D),)),
 (27,5):(-2272364,182377,(((1,1,4,5,0),4254221),((1,2,4,4,0),82724551),((2,1,3,5,0),13021228))),
 (27,6):(-327515,0,(((1,2,4,4,0),66053145),((1,1,2,5,1),15050583),((2,1,3,5,0),18896272))),
 (27,7):(896583,819125,(((1,2,4,4,0),25179544),((1,1,2,5,1),62557873),((2,2,3,4,0),12262583))),
 (29,2):(-4146810,0,(((1,1,4,5,0),D),)),
 (29,3):(-4061359,0,(((1,1,4,5,0),65630348),((1,2,4,5,0),34369652))),
 (29,4):(-2524097,0,(((1,1,4,5,0),11764706),((1,2,4,5,0),88235294))),
 (29,5):(-1910427,0,(((1,1,4,5,0),6457832),((1,2,4,5,0),89283744),((0,5,5,1,1),2028073),((4,1,0,6,0),2230351))),
 (29,6):(617104,0,(((1,1,3,6,1),3342602),((1,1,4,5,0),7008226),((5,1,0,5,0),356301),((0,0,3,7,1),21290497),((2,4,3,3,0),2033075),((0,1,4,6,1),31032405),((3,2,2,4,0),10808780),((4,2,1,4,0),37672),((2,1,3,5,0),6688386),((2,2,3,4,0),17402056))),
 (29,7):(388592,0,(((2,2,4,4,0),28732629),((2,1,3,5,0),3581286),((5,2,0,5,0),264506),((0,0,3,7,1),12257487),((4,1,1,5,0),3538065),((0,1,4,6,1),29488769),((1,1,3,6,1),11277421),((3,3,2,3,0),10859837))),
 (29,8):(0,0,(((1,2,2,5,1),D),)),
 (29,9):(0,0,(((1,2,2,5,1),D),)),
}
def restored29():
    n=29;M=28;d=7;p=M-d-1
    wt=[(Q(83,100),(6,1,0,5)),(Q(17,100),(7,0,0,5))]
    def cost(g,h,j,al):
        r,s,x,y=al;k,m=(r+s,d) if g==0 else (x+y,p)
        if k==m:return Q(1)
        T=d-(g==0);W=p-(g==1)
        R=H(T,r,h)*H(W,x,j);B=H(T,s,h)*H(W,y,j)
        Z=H(T,r+s,h)*H(W,x+y,j)
        return Q(k,m)+Q(m-k,m)*(R+B-Z)
    maxima=[max(sum(w*cost(g,h,j,al) for w,al in wt)
                 for h in range(1,d-(g==0)+1)
                 for j in range(max(0,d-h-(g==0)),p-(g==1)+1)) for g in range(2)]
    val=1+d*maxima[0]+p*maxima[1]+Q(17,100)
    assert val==Q(821,50)<17
    return val

def almost(M,d,s,t,theta,lam,wt):
    L=M-s
    assert lam>=0 and sum(w for _,w in wt)==D and all(w>0 for _,w in wt)
    def cost(g,h,j,al):
        r,v,x,y,a=al
        assert min(r,v,x,y)>=0 and r+v<=s and x+y<=L and a in (0,1,2)
        assert v+y+int(a==2)>0
        k,m=(r+v,s) if g==0 else (x+y,L)
        if k==m:return Q(1)
        S=s-(g==0);W=L-(g!=0)
        R=H(S,r,h)*H(W,x,j);B=H(S,v,h)*H(W,y,j)
        Z=H(S,r+v,h)*H(W,x+y,j)
        if (g==0 and a==1) or g==1:R=Z=0
        if g==0 and a==2:B=Z=0
        return Q(k,m)+Q(m-k,m)*(R+B-Z)
    mx=[]
    for g in range(3):
        mx.append(max(sum(Q(w,D)*cost(g,h,j,al) for al,w in wt)
            +Q(theta,D)*(j if g==0 else -h)+Q(lam,D)*int(h==0)
            for h in range(s-(g==0)+1)
            for j in range(max(0,d-h),L-(g!=0)+1)))
    base=sum(Q(w,D)*(1+int(a!=0 or not(r and v))) for (r,v,x,y,a),w in wt)
    assert mx[1]<=mx[2]
    return base+s*mx[0]+t*mx[1]+(L-t)*mx[2]-Q(lam,D)

def easy(M,e,w,d,A):
    return dense(M,e,w,d,A) or star(M,e,d,A) or joint(M,e,w,d,A) or M+e-white_bound(M,d)<=A

def verify(n):
    A=3*(n-1)//5;M=n-2
    for d in range(2,n):assert easy(n,0,0,d,A),(n,'unanchored',d)
    use=set();best=Q(0)
    for d in range(2,M):
        if easy(M,2,3,d,A):continue
        for s in range(2,M+1):
            for deg in range(min(s,d),min(s,d+1)+1):
                assert easy(n-1,1,0,deg,A) or (n,deg)==(29,7) and restored29()<A+1,(n,d,s,deg)
        for s in range(2,M//2+1):
            t=max(s,A-s-2)
            if s+t>M:continue
            if dense(M,2,s+t,d,A) or joint(M,2,s+t,d,A):continue
            assert d==6,(n,d,s,t)
            theta,lam,wt=WIT[n,s];val=almost(M,d,s,t,theta,lam,wt)
            assert val<A+1,(n,s,t,val,A)
            best=max(best,val);use.add((n,s))
    assert use=={key for key in WIT if key[0]==n}
    print('PASS b=5 n',n,'almost-total witnesses',len(use),'max bound',best)

if __name__=='__main__':
    for n in (21,23,25,26,27,28,29,30):verify(n)

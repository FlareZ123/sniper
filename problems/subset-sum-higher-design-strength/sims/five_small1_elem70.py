"""Symbolic all-rank/all-power interior digit certificate for elementary foreign primary."""
from functools import lru_cache
from math import isqrt
from five_lift_exact70 import powers,isp5

@lru_cache(None)
def raw(d,s,c,ell,h,ce,eps):
    arr=[0]*d;T=2*ell+1;B=5*s+c;LB=max(0,B-5*d)
    for u0 in (1,2,3,4,6,7,8,9):
        for A in range((T-d*ce*u0)%10,2*B+1,10):
            if eps:
                UB=min(5*d,B,A,2*B-A)
                if UB<=LB:continue
                count=(UB*h-1-d*u0)//(10*d)-(LB*h-1-d*u0)//(10*d)
            else:
                if A<=0:continue
                UB=min(10*d,2*B,2*B-A)
                if UB<=2*LB:continue
                count=(UB*h-1-2*d*u0)//(20*d)-(2*LB*h-1-2*d*u0)//(20*d)
            if count:arr[((A*h-1)*pow(2,-1,d) if d>1 else 0)%d]+=count
    return tuple(arr)

def coeffs(p,c,ell,h,pat):
    e0=raw(1,0,c,ell,h,5,1)[0];n0=raw(p,1,c,ell,h,5,1);N0=sum(n0);a0=N0 if pat==-2 else 0 if pat==-1 else n0[pat]
    out=[]
    for ce in (1,3,7,9):
        dp=raw(1,0,c,ell,h,ce,1)[0]-e0;n=raw(p,1,c,ell,h,ce,1);N=sum(n);a=N if pat==-2 else 0 if pat==-1 else n[pat]
        out.append((a-a0-dp,dp-(N-N0)))
    return out

def polyroots(C,B,A):
    if A==0:
        if B==0:return [] if C else None
        return [-C//B] if C%B==0 else []
    D=B*B-4*A*C
    if D<0:return []
    z=isqrt(D)
    if z*z!=D:return []
    return [(v-B)//(2*A) for v in (z,-z) if (v-B)%(2*A)==0]

def ispow(m,p):
    if m<p:return False
    while m%p==0:m//=p
    return m==1

def solve(p,r,M,a,b):
    # a_i=(A0,A1), b_i=(B0,B1), m*A_i(z)+B_i(z)=0.
    zs=None
    for i in range(len(a)):
        for j in range(i):
            ai,aj,bi,bj=a[i],a[j],b[i],b[j]
            C=ai[0]*bj[0]-aj[0]*bi[0];B=ai[0]*bj[1]+ai[1]*bj[0]-aj[0]*bi[1]-aj[1]*bi[0];A=ai[1]*bj[1]-aj[1]*bi[1]
            rr=polyroots(C,B,A)
            if rr is not None:zs=rr;break
        if zs is not None:break
    if zs is not None:
        for z in zs:
            h=r+M*z
            if not isp5(h):continue
            av=[x+y*z for x,y in a];bv=[x+y*z for x,y in b]
            i=next((i for i,x in enumerate(av) if x),None)
            if i is None:
                if not any(bv):return ('all-m',h)
                continue
            if bv[i]%av[i]:continue
            m=-bv[i]//av[i]
            if ispow(m,p) and all(m*x+y==0 for x,y in zip(av,bv)):return ('root',h,m)
        return None
    i=next((i for i,x in enumerate(a) if x[1]),None)
    if i is not None:
        A0,A1=a[i];B0,B1=b[i]
        if A0%A1==0:
            z=-A0//A1;h=r+M*z
            if isp5(h):
                av=[x+y*z for x,y in a];bv=[x+y*z for x,y in b]
                j=next((j for j,x in enumerate(av) if x),None)
                if j is None:
                    if not any(bv):return ('all-m',h)
                elif bv[j]%av[j]==0:
                    m=-bv[j]//av[j]
                    if ispow(m,p) and all(m*x+y==0 for x,y in zip(av,bv)):return ('root',h,m)
        bound=(abs(B1)+abs(B0*A1-B1*A0))//abs(A1)
    else:
        i=next((i for i,x in enumerate(a) if x[0]),None)
        if i is None:
            j=next((i for i,x in enumerate(b) if x[1]),None)
            if j is None:return ('ident',) if all(x[0]==0 for x in b) else None
            B0,B1=b[j]
            if B0%B1:return None
            z=-B0//B1;h=r+M*z
            return ('all-m',h) if isp5(h) and all(x+y*z==0 for x,y in b) else None
        A0,A1=a[i];B0,B1=b[i]
        if B1:return ('linear-powers',A0,B0,B1)
        bound=abs(B0)//abs(A0)
    m=p
    while m<=bound:
        eq=[(m*x+u,m*y+v) for (x,y),(u,v) in zip(a,b)]
        j=next((j for j,x in enumerate(eq) if x[1]),None)
        if j is None:
            if all(x[0]==0 for x in eq):return ('all-h',m)
        else:
            x,y=eq[j]
            if x%y==0:
                z=-x//y;h=r+M*z
                if isp5(h) and all(u+v*z==0 for u,v in eq):return ('root',h,m)
        m*=p
    return None

def main():
    bad=[];checks=0
    for p in (7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101):
        cnt=0;bb=[];M=10*p
        for c in range(1,5):
            for ell in range(5):
                for r in powers(p):
                    for pat in range(-2,p):
                        v0=coeffs(p,c,ell,r,pat);v1=coeffs(p,c,ell,r+M,pat)
                        a=[(x,u-x) for (x,y),(u,v) in zip(v0,v1)];b=[(y,v-y) for (x,y),(u,v) in zip(v0,v1)]
                        rr=solve(p,r,M,a,b);cnt+=1
                        if rr:bb.append((p,c,ell,r,pat,rr))
        print(p,cnt,'bad',len(bb),bb[:5],flush=True);checks+=cnt;bad+=bb
    print('FINAL',checks,len(bad),bad[:100],flush=True)
    expected=[(13,3,3,5,-2,('all-m',5)),(13,3,4,5,-2,('all-m',5)),(19,4,4,5,-2,('all-m',5))]
    assert bad==expected,bad
    for p,c,ell,r,pat,res in expected:
        M=10*p;v0=coeffs(p,c,ell,r,pat);v1=coeffs(p,c,ell,r+M,pat)
        assert all(x==y==0 and u==-v and u!=0 for (x,y),(u,v) in zip(v0,v1))
        q=25;k=(5+c)*5-1;t=((2*ell+1)*5-1)//2;rr=k%25
        def coeff(e):
            P=sum((t-i*e)%q<=rr-i for i in range(1,rr+1) if i%5)
            W=sum((t-i*e)%q<=q+rr-i for i in range(rr+1,q) if i%5)
            N=sum(len(range((t-p*u*e)%q,k-p*u+1,q)) for u in range(1,q) if u%5 and p*u<=k)
            return N-P,2*P+W-N
        vs=[coeff(e) for e in range(2,25,5)]
        assert any(a!=vs[0][0] and b-vs[0][1]==-(a-vs[0][0]) for a,b in vs[1:])
    outer()

def outer():
    from five_lift_exact70 import differences
    ct=0
    for p in (7,11,13,17,19):
        M=10*p
        for ell in (0,1,3,4):
            for r in powers(p):
                for pat in range(-2,p):
                    vs=[]
                    for h in (r,r+M):
                        n0=raw(p,1,5,ell,h,5,1);N0=sum(n0);a0=N0 if pat==-2 else 0 if pat==-1 else n0[pat]
                        v=[]
                        for ce in (1,3,7,9):
                            n=raw(p,1,5,ell,h,ce,1);N=sum(n);a=N if pat==-2 else 0 if pat==-1 else n[pat];v.append((a-a0,-N+N0))
                        vs.append(v)
                    a=[(x,u-x) for (x,y),(u,v) in zip(*vs)];b=[(y,v-y) for (x,y),(u,v) in zip(*vs)]
                    assert solve(p,r,M,a,b) is None,(p,ell,r,pat)
                    ct+=1
    print('small-prime outer all-rank systems',ct,flush=True)
    ct=0
    for p in (23,29,31,37,41,43,47,53,59,61,67,71):
        for ell in (0,1,3,4):
            for b in (0,1):
                for t in range(p):
                    for r in powers(p):
                        a=differences(p,1,5,ell,r,b,t)[0];v=differences(p,1,5,ell,r+10*p,b,t)[0]-a;ct+=1
                        assert (v!=0 or a!=0) and (v==0 or a%v!=0 or not isp5(r-10*p*(a//v))),(p,ell,b,t,r)
    print('rank-one outer endpoint systems',ct,flush=True)
if __name__=='__main__':main()

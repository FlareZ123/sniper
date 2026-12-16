"""Exact scalar cut diagnostics; no graph-realizability claim."""
from math import comb

def hinge(g,D,C,t):
    if not g:
        assert C==0
        return 0
    a,b=divmod(t,D)
    return max(0,(D-b)*(C-g*a),D*C-g*t)

def pairs_in_groups(g,C):
    if not g:
        assert C==0
        return 0
    a,b=divmod(C,g)
    return g*comb(a,2)+b*a

def feasible(s,R,f,transitive=False,d2=False):
    m=s*(R+f)-R
    D=R*(s-1);sf=s*f
    if f<=0 or sf<R:return None
    for h in range(1,s):
        X0=sf-(R-1)*h
        if X0<0:continue
        for u in range(h+R-1,(m+h)//2+1):
            t=m+h-u
            bL=min(s-1,(u-h)//(R-1));bR=min(s-1,(t-h)//(R-1))
            fL=min(s,(u-h)//R);fR=min(s,(t-h)//R)
            alo=max(0,u-R*bL);ahi=min(u,f*fL,X0)
            blo=max(0,t-R*bR);bhi=min(t,f*fR,X0)
            if alo>ahi or blo>bhi or alo+blo>X0:continue
            for FL in range(alo,min(ahi,X0-blo)+1):
                AL=u-FL
                if transitive and AL%R:continue
                L=hinge(R,R-1,D-AL,t)+hinge(f,R,sf-FL,t)
                for FR in range(blo,min(bhi,X0-FL-L)+1):
                    AR=t-FR;X=X0-FL-FR
                    if transitive and AR%R:continue
                    if X<hinge(R,R-1,D-AR,u)+hinge(f,R,sf-FR,u):continue
                    if d2:
                        # Pair counts within S's neighborhoods in V and vice versa.
                        # Adjacent same-line vertices share no E neighbors; all
                        # others have <=R-1 shared E neighbors (center excluded).
                        if AL*comb(R-1,2)+FL*comb(R,2)>(R-1)*(comb(u-h,2)-pairs_in_groups(R,D-AR)-pairs_in_groups(f,sf-FR)):continue
                        if AR*comb(R-1,2)+FR*comb(R,2)>(R-1)*(comb(t-h,2)-pairs_in_groups(R,D-AL)-pairs_in_groups(f,sf-FL)):continue
                    return h,u,t,FL,FR,X
    return None

if __name__=="__main__":
    n=0
    for R in range(2,61):
        for f in range(1,R-1):
            if 3*f>=R:
                assert feasible(3,R,f) is None,(R,f)
                n+=1
    print("unconditional s=3 parameter cases:",n)
    for R in range(3,61):
        assert feasible(3,R,R-1,transitive=True)==(1,R,4*R-2,0,2*R-2,0)
        assert feasible(3,R,R-1,transitive=True,d2=True) is None
    print("transitive s=3 boundary cases:",58)

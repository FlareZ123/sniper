"""All-order quintic obstruction at b=1, with exact five-neighbor moment transfer."""
from cone_small_complement73 import *
from cone_bitdiv73 import candidates_fast
from cone_primecert73 import factorcert
import sys

def Bcap(vals,ell):
    x,x1,xp,x2,xg=vals;d2=int(ell==2);d3=int(ell==3)
    return max(d2+d3+x,d2+d3+x1,d2+x+x1,x1+xp,d3+xg,x+x2)

@lru_cache(None)
def qsetup(X):
    f=5;b=1;u=X-6;vv=scalars(X,f,b);pairs=[numden(g) for g in vv];(gn,J),(cn,cd),(on,od),(cin,cid),(gin,gid),(un,ud),(dn,dd),(qn,qd),(wn,wd),_=pairs
    Lr=S.cancel((vv[4]+(u+1)*vv[3]+(p-1)*vv[1])/vv[3]);gs=[Lr,Lr-1,Lr+1,Lr-2,Lr**2-Lr-1];pairs.extend(numden(g) for g in gs)
    fs=[gn,cd,od,cin,cid,ud,dd,qd,wn]+[pairs[i][0] for i in range(10,15)]
    cs=[bezout_const(J,k) for k in fs];fac=[factorcert(C) for C in cs];primes=set().union(*(set(fa) for fa in fac),{2,3});powers={}
    for ell in sorted(primes):
        g,c,o,ci,cd,ud,dd,qd,w,*v=[fa.get(ell,0) for fa in fac];B=Bcap(v,ell);K=max(ud,dd,qd);R=max(c,o);CC=ci+B
        cap=max(g,c,o,ci,cd,ud,dd,qd,w,*v,g+R,g+2*c+CC,g+(w+max(R,2*c+K+B))//2)
        if cap:powers[ell]=cap
    return pairs,J,fs,fac,powers

def qprune(X):
    pairs,J,fs,fac,powers=qsetup(X);u=X-6;M=u//gcd(u,2);r0=0;allowed={}
    for l,cap in powers.items():
        vconst={f:fa.get(l,0) for f,fa in zip(fs,fac)};content=min(val(int(co),l) for co in J.all_coeffs());J0=J.exquo_ground(l**content);me=val(M,l)
        if me:
            jv=val(polyval(J0,r0),l)
            if jv<me:
                if jv+content>cap:return J,{},r0,M,False
                allowed[l]=[jv+content];continue
        exps=set()
        if content<=cap and (not me or polyval(J0,r0,l)!=0):exps.add(content)
        if cap<content:return J,{},r0,M,False
        if cap==content:
            if not exps:return J,{},r0,M,False
            allowed[l]=sorted(exps);continue
        roots=polyroots_mod_prime(J0,l)
        def plimits(poly,r,E,e):
            v=polyval(poly,r,l**E)
            if v:z=val(v,l);return z,z
            hi=vconst.get(poly,INF)
            if e<=hi:hi=INF
            return E,hi
        def exclude(r,E,e):
            def lim(idx):
                A,B=pairs[idx];al,ah=plimits(A,r,E,e);bl,bh=plimits(B,r,E,e)
                return al-bh,ah-bl
            (_,z)=lim(0);z=min(z,plimits(pairs[0][0],r,E,e)[1]-e)
            gam,_=lim(1);co,_=lim(2);ci,chi=lim(3);B=Bcap([max(0,lim(i)[1]) for i in range(10,15)],l);C=chi+B
            if not (z<min(gam,co) and 2*gam-z>C):return False
            m0=min(lim(j)[0] for j in (5,6,7));w=lim(8)[1];j=m0-B
            return -2*z+min(min(gam,co),2*gam+j)>w
        mod=l
        for E in range(1,cap-content+1):
            e=content+E;roots=[r for r in roots if (r-r0)%(l**min(me,E))==0 and not exclude(r,E,e)]
            if not roots:break
            if E>=me:exps.add(e)
            if E==cap-content:break
            out=[];der=J0.diff();too_many=False
            for r in roots:
                v=polyval(J0,r,mod*l)//mod;d=polyval(der,r,l)
                if d:out.append(r+mod*((-v*pow(d,-1,l))%l))
                elif v%l==0:
                    if E<me:out.append(r+mod*((r0-r)//mod%l))
                    elif l*len(roots)>50000:too_many=True;break
                    else:out.extend(r+mod*k for k in range(l))
            if too_many:exps.update(range(e+1,cap+1));break
            roots=out;mod*=l
        if not exps:return J,{},r0,M,False
        allowed[l]=sorted(exps)
    return J,allowed,r0,M,True

def qgate(X,k,V,primes,shift=False,far=False):
    Go,c,co,ci,G,U,D,Q,W,Uio=V;a=k-1;u=X-6;v0=2*k//u;Lam=G+(u+1)*ci+a*c-(a*c*c/Go if shift else 0);R=Lam/ci
    for ell in primes:
        z=val(Go,ell);r=min(val(c+v0*co,ell),val(co,ell));gam=val(c,ell);al=val(ci,ell);la=val(Lam,ell);m0=min(val(U,ell),val(D,ell),val(Q,ell))
        if la<al:B=0;C=la
        else:B=Bcap([val(x,ell) for x in (R,R-1,R+1,R-2,R*R-R-1)],ell);C=al+B
        e=2*gam-z+(r-z if shift else 0)
        if not (z<r and e>C):continue
        if not far and -2*z+min(r,2*gam+m0-B)>val(W,ell):return ell
        if far and X>26 and val((R+5)*U-Q,ell)<e+m0-B-al:return ell
    return None

def run(lo=10,hi=80):
    total=[0]*8;rem=[]
    for X in range(lo,hi+1):
        u=X-6
        if X%2 or u<1 or u==2:continue
        total[0]+=1
        J,allowed,r0,M,ok=qprune(X)
        raw=prod(v+1 for v in qsetup(X)[4].values());new=prod(len(es) for es in allowed.values()) if ok else 0;total[1]+=raw;total[2]+=new
        np,pp=candidates_fast(X,5,1,J,allowed,r0,M,feasible,polyval) if ok else (0,[]);total[3]+=np;total[4]+=len(pp);left=[]
        for k in pp:
            V=evals(X,5,1,k);den=V[0].denominator;primes=[ell for ell in allowed if den%ell==0]
            for ell in primes:
                while den%ell==0:den//=ell
            assert den==1
            if qgate(X,k,V,primes) or qgate(X,k,V,primes,True):total[5]+=1;continue
            if crossstar(X,5,1,k,V,primes):total[6]+=1;continue
            if qgate(X,k,V,primes,False,True) or qgate(X,k,V,primes,True,True):total[7]+=1;continue
            rem.append((X,5,1,k));left.append(k)
        print(X,'raw',raw,'pruned',new,'candidates',np,len(pp),'left',left,flush=True)
    print('TOTAL',total,'remaining',rem,flush=True)
    return total,rem
if __name__=='__main__':run(*map(int,sys.argv[1:]))

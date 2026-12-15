#!/usr/bin/env python3
"""All-order quartic-core certificates for the eight b>=3 geometry representatives
not already covered by A3. Exact rational arithmetic, positive-coefficient orthants,
and exact original-normalization integer word verification.
"""
from fractions import Fraction as F
from math import comb,prod,lcm
from collections import Counter
from itertools import product
from pathlib import Path
import runpy,argparse,time

laur=runpy.run_path(str(Path(__file__).with_name("core-laurent34.py")))
geometries,polynomial_part,Rat,Poly=[laur[k] for k in ("geometries","polynomial_part","Rat","Poly")]
fork=laur["fork"];old=fork["old"]
conv,word,synthetic,radix,complete,quotient,carry,verify_full,endpoint=[old[k] for k in ("conv","word","synthetic","radix","complete","quotient","carry","verify_full","endpoint")]
IDS=[2,4,8,9,10,13,15,16]
GS=geometries(4)

def bounds(G,R,S,orient,small):
    a,b,e,u=G;l=len(a);bb=u+e
    r,s=(R,S) if orient==0 else (S,R);n=r+s;p=r*s
    P=polynomial_part(G,r,s,s_fixed=small if orient==0 and small<8 else None)
    ga=Rat(1)
    for i in range(1,u):ga*=r+i
    for i in range(1,e+1):ga*=s+i
    for i in range(1,bb+1):ga/=n+i
    ci=6*(1/R)**7 if small>=3 else (2*(1/R)**6 if small==2 else (1/R)**5)
    if small<=2:
        g=ga*4*R*(R-1)/(R+1)/(R+2) if bb==4 and small==2 else Rat(0)
        D=P[0]+g;z=5*ga*p/n if small==1 else 10*ga*p/n/(n-1)
        Dlo=D-z
        lo=[None]+[P[j]+[-g,g,-g,-g][j-1]-5*comb(5,j+1)*R**(4-j)*ci for j in range(1,5)]
        hi=[None]+[P[j]+[-g,g,-g,-g][j-1] for j in range(1,5)]
    else:
        if bb==3:
            D=P[0]-ga*p*p/n/(n-1)+ga*(p/n+3)+2*(1/R)**2
            loss=[0,F(21,4)*R**4,10*R**3,10*R**2,5*R]
            gain=[0,F(5,4)*R**4,0,F(5,2)*R**2,0]
            lead=[0,0,4*ga/3,0,ga/3];lgain=[0,ga*p/n,0,4*ga,0]
        else:
            D=P[0]+ga*(p/n+2)+6*(1/R)**3
            loss=[0,4*R**4+4*R**3,8*R**3+6*R**2,8*R**2+4*R,4*R]
            gain=[0,0,2*R**2,0,0]
            lead=[0,4*ga,0,4*ga,4*ga];lgain=[0,0,4*ga,0,0]
        Dlo=None
        lo=[None]+[P[j]-lead[j]-(loss[j]+7*comb(5,j+1)*R**(4-j))*ci for j in range(1,5)]
        hi=[None]+[P[j]+lgain[j]+gain[j]*ci for j in range(1,5)]
        if bb==3:lo[1]+=ga*(p/n-2)
    K=R-1
    E=[lo[1]-4*D/K-16*R**3*ci,
       lo[2]-6*D*(1/K)**2-33*R**2*ci-3*hi[1]/K,
       lo[3]-4*D*(1/K)**3-29*R*ci-3*hi[1]*(1/K)**2-2*hi[2]/K,
       lo[4]-D*(1/K)**4-hi[1]*(1/K)**3-hi[2]*(1/K)**2-hi[3]/K-10*ci]
    if Dlo is not None:E.insert(0,Dlo)
    return E

def symbolic(i,R0):
    G=GS[i];a,b,e,u=G;l=len(a);checks=terms=0
    for orient in range(1 if i==8 else 2):
        vmin=l-e if orient==0 else max(1,a[0]+1-u)
        for small in range(vmin,9):
            R=Rat(Poly({(1,0):1,(0,0):R0}))
            S=Rat(Poly({(0,1):1,(0,0):8})) if small==8 else Rat(small)
            E=bounds(G,R,S,orient,small)
            for j,q in enumerate(E):
                q=Rat.of(q)
                assert q.p.c and min(q.p.c.values())>=0,(i,orient,small,j,q.p.c)
                assert q.p.c.get((0,0),0)>0,(i,orient,small,j,"zero at corner")
                checks+=1;terms+=len(q.p.c)
    print("SYMBOLIC",i,G,"checks",checks,"positive terms",terms,flush=True)

def setup(G):
    a,b,e,u=G;r0=max(1,a[0]+1-u);s0=len(a)-e
    r=Rat(Poly({(1,0):1,(0,0):r0}))
    out={}
    for sfix in range(s0,9):
        s=Rat(Poly({(0,1):1,(0,0):8})) if sfix==8 else Rat(sfix)
        pp=polynomial_part(G,r,s,s_fixed=sfix if sfix<8 else None)
        out[sfix]=[]
        for q in pp:
            q=Rat.of(q);mult=lcm(*(F(v).denominator for v in q.p.c.values()))
            terms=[(i,j,int(F(v)*mult)) for (i,j),v in q.p.c.items()]
            factors=[(int(i),int(j),int(k),e) for (i,j,k),e in q.d.items()]
            assert all(i==int(i) and j==int(j) and k==int(k) for i,j,k in q.d)
            out[sfix].append((mult,terms,factors))
    return r0,s0,out

def row_evaluator(table,s):
    y=max(s-8,0);rows=[]
    for mult,terms,factors in table[min(s,8)]:
        poly=[0]*(max(i for i,j,v in terms)+1) if terms else [0]
        for i,j,v in terms:poly[i]+=v*y**j
        rows.append((mult,poly,[(i,j*y+k,e) for i,j,k,e in factors]))
    def evalrow(x,C):
        out=[]
        for mult,poly,factors in rows:
            v=0
            for z in reversed(poly):v=v*x+z
            den=mult*prod((i*x+k)**e for i,k,e in factors)
            q,rem=divmod(C*v,den);assert rem==0,(x,s,C,v,den)
            out.append(q)
        return out
    return evalrow

def parts(G,r,s,evalrow,r0):
    a,b,e,u=G;n=r+s;bb=u+e;B=comb(n,s)
    C=prod(n+j for j in range(1,5))*B
    P=evalrow(r-r0,C);H=[]
    D=prod(r+i for i in range(1,u))*prod(s+i for i in range(1,e+1))
    D*=prod(n+j for j in range(bb+1,5))*r*s
    ar=as_=1
    for k in range(min(r,s)):
        H.append(D*ar*as_*((1-k) if bb==3 else 1))
        if k+1<min(r,s):
            ar=ar*(r-1-k)//(k+1);as_=as_*(s-1-k)//(k+1)
    return C,P,H

def core_cells(G):
    a,b,e,u=G
    return [(i+2,j) for i,ai in enumerate(a)
            for j in range(max(2,(b[i]+1 if i<e else 0)+1),ai+2)]

def height(G,r,s):
    a,b,e,u=G;dp={}
    for i,j in core_cells(G):
        dp[i,j]=1+max([max(0,min(r,j-u)),max(0,min(s,i-e-1))]+
                      [v for (x,y),v in dp.items() if x<=i and y<=j])
    return max(r,s,*dp.values())

def transport(P,H,K,bb):
    f=list(P);cert=[]
    for k,h in enumerate(H):
        if not h:continue
        if k==0:ws=list(radix(h,K,5))
        elif bb==3:
            assert h<0;ws=[(q,tuple(k-x for x in xs)) for q,xs in radix(-h,k,5)]
        else:
            assert h>0 and k+1<=K
            ws=[(q,tuple(k-x for x in xs)+(k+1,)) for q,xs in radix(h,k,4)]
        check=0
        for q,xs in ws:
            assert q>0 and len(xs)==5 and min(xs)>=0 and max(xs)<=K
            b,a=synthetic(word(xs),k);check+=q*a
            for j,x in enumerate(b):f[j]-=q*x
            cert.append((k,q,xs))
        assert check==h
    return f,cert

def verify(P,H,K,cert,rem):
    q=[0]*5;h=[0]*len(H)
    for k,w,xs in cert:
        assert w>0 and len(xs)==5 and min(xs)>=0 and max(xs)<=K
        b,a=synthetic(word(xs),k);h[k]+=w*a
        for j,c in enumerate(b):q[j]+=w*c
    for w,xs in rem:
        assert w>0 and len(xs)==4 and min(xs)>=0 and max(xs)<=K
        for j,c in enumerate(word(xs)):q[j]+=w*c
    assert q==P and h==H

def attempt(P,H,K,bb):
    f,c=transport(P,H,K,bb);a=complete(f,K)
    if a is not None:verify(P,H,K,c,a);return "radix"
    for A in range(K,1,-1):
        a=carry(f,A)
        if a is not None:verify(P,H,K,c,a);return "residual carry"
    q=quotient(P,H)
    for A in range(K,1,-1):
        a=carry(q,A)
        if a is not None:verify_full(q,K,a);return "full carry"
    return None

def obstruction(r,s,P,H,K):
    f=conv(word(range(max(r,s))),quotient(P,H))
    return next(((j,x) for j,x in enumerate(endpoint(f,K)) if x<0),None)

def literal(G,r,s,t):
    a,b,e,u=G;cells=core_cells(G);m=len(cells)
    def arm(length,bs):
        v=[1]*t
        for z in range(1,length+1):
            bound=min([x for k,x in bs if z<=k],default=t)
            q=0
            for j in range(t):
                q+=v[j];v[j]=q if j<bound else 0
            if z==1:v=[int(j<bound) for j in range(t)]
        return sum(v)
    total=0
    for vals in product(range(1,t+1),repeat=m):
        if any(vals[i]>vals[j] for i,(x,y) in enumerate(cells)
               for j,(xx,yy) in enumerate(cells) if x<=xx and y<=yy):continue
        top=[(min(r,max(0,y-u)),v) for (x,y),v in zip(cells,vals)]
        left=[(min(s,max(0,x-e-1)),v) for (x,y),v in zip(cells,vals)]
        total+=arm(r,top)*arm(s,left)
    return total

def run(i,R0,strict):
    G=GS[i];a,b,e,u=G;bb=e+u;start=time.time()
    symbolic(i,R0)
    r0,s0,table=setup(G);counts=Counter();fail=[];exc=[];literal_n=0
    for s in range(s0,s0+4):
        evalrow=row_evaluator(table,s)
        for r in range(r0,r0+4):
            C,P,H=parts(G,r,s,evalrow,r0)
            for t in range(1,6):
                Gval=(sum(c*t**j for j,c in enumerate(P))+sum(F(h,t+k) for k,h in enumerate(H)))/C
                assert Gval*comb(t+r-1,r)*comb(t+s-1,s)==literal(G,r,s,t),(i,r,s,t)
                literal_n+=1
    for s in range(s0,R0):
        evalrow=row_evaluator(table,s)
        for r in range(max(r0,s) if i==8 else r0,R0):
            C,P,H=parts(G,r,s,evalrow,r0);h=height(G,r,s)
            K=h-1+int(bb==4 and r==s==h)
            how=attempt(P,H,K,bb)
            if how:counts[how]+=1;continue
            ob=obstruction(r,s,P,H,K)
            if ob:
                how=attempt(P,H,K+1,bb)
                if how:
                    exc.append((r,s,h,K+1,ob[0],str(ob[1]),how))
                    counts["extra exact exception"]+=1;continue
            fail.append((r,s,h,K,ob and ob[0]))
            print("UNRESOLVED",i,fail[-1],flush=True)
        if s%32==0:print("PROGRESS",i,s,dict(counts),flush=True)
    print("SUMMARY",i,G,dict(counts),"literal",literal_n,"exceptions",exc,"unresolved",len(fail),"seconds",round(time.time()-start,1),flush=True)
    if strict:assert not fail,fail[:20]
    return len(fail)

def main():
    p=argparse.ArgumentParser();p.add_argument("--ids",nargs="+",type=int,default=IDS)
    p.add_argument("--threshold",type=int,default=128);p.add_argument("--strict",action="store_true")
    a=p.parse_args();n=0
    for i in a.ids:n+=run(i,a.threshold,False)
    if a.strict:assert n==0,n
if __name__=="__main__":main()

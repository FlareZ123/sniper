#!/usr/bin/env python3
"""The remaining four-cell NW hook core (3,1), and transpose.
No reruns of A3's square or A77's single-row core theorem."""
from pathlib import Path
import runpy,argparse,time
from collections import Counter
from fractions import Fraction as F
from math import comb,prod
base=runpy.run_path(str(Path(__file__).with_name("four-cell34.py")))
GS,polynomial_part,Rat,Poly,setup,row_evaluator,height,attempt,obstruction,literal=[
    base[k] for k in ("GS","polynomial_part","Rat","Poly","setup","row_evaluator","height","attempt","obstruction","literal")]
G=GS[11]

def bounds(R,S,orient,small):
    r,s=(R,S) if orient==0 else (S,R);n=r+s;p=r*s
    P=polynomial_part(G,r,s,s_fixed=small if orient==0 and small<8 else None)
    ga=1/(n+1)
    ci=6*(1/R)**7 if small>=3 else (2*(1/R)**6 if small==2 else (1/R)**5)
    if small<=2:
        D=P[0];z=5*ga*p/n if small==1 else 10*ga*p/n/(n-1)
        Dlo=D-z
        lo=[None]+[P[j]-5*comb(5,j+1)*R**(4-j)*ci for j in range(1,5)]
        hi=[None]+P[1:]
    else:
        a,b,c,d=F(1,2),F(-2),F(5,2),F(-1)
        E=p/n;E2=p*p/n/(n-1)
        F2=r*(r-1)*s*(s-1)/n/(n-1);F3=F2*(r-2)*(s-2)/(n-2);F4=F3*(r-3)*(s-3)/(n-3)
        E3m=F3+2*F2;E4m=F4+4*F3+2*F2
        D=P[0]-ga*(a*E4m+b*E3m+c*(E2-1)+d*(E+2))+2*(1/R)**2
        loss=[0,F(21,4)*R**4,10*R**3,F(21,2)*R**2,5*R]
        gain=[0,F(5,4)*R**4,R**3/3,F(5,2)*R**2,0]
        lead=[0,-ga*(a*E3m+b*E2+c*(E-1)+4*d),ga*(a*E2+b*(E-1)+4*c),-ga*(a*(E-1)+4*b+4*d),a*ga]
        lgain=[0,ga*(a*E3m+b*(E2-1)+c*(E+2)),-ga*(a*(E2-1)+b*(E+2)+4*d),ga*(a*(E+2)+4*c),0]
        Dlo=None
        lo=[None]+[P[j]-lead[j]-(loss[j]+13*comb(5,j+1)*R**(4-j))*ci for j in range(1,5)]
        hi=[None]+[P[j]+lgain[j]+gain[j]*ci for j in range(1,5)]
    K=R-1
    E=[lo[1]-4*D/K-16*R**3*ci,
       lo[2]-6*D*(1/K)**2-33*R**2*ci-3*hi[1]/K,
       lo[3]-4*D*(1/K)**3-29*R*ci-3*hi[1]*(1/K)**2-2*hi[2]/K,
       lo[4]-D*(1/K)**4-hi[1]*(1/K)**3-hi[2]*(1/K)**2-hi[3]/K-10*ci]
    if Dlo is not None:E.insert(0,Dlo)
    return E

def symbolic(R0):
    a,b,e,u=G;l=len(a);checks=terms=0
    for orient in range(2):
        vmin=l-e if orient==0 else max(1,a[0]+1-u)
        for small in range(vmin,9):
            R=Rat(Poly({(1,0):1,(0,0):R0}))
            S=Rat(Poly({(0,1):1,(0,0):8})) if small==8 else Rat(small)
            for j,q in enumerate(bounds(R,S,orient,small)):
                q=Rat.of(q)
                assert q.p.c and min(q.p.c.values())>=0,(orient,small,j,q.p.c)
                assert q.p.c.get((0,0),0)>0,(orient,small,j,"zero at corner")
                checks+=1;terms+=len(q.p.c)
    print("SYMBOLIC",11,G,"checks",checks,"positive terms",terms,flush=True)

def parts(r,s,evalrow,r0):
    n=r+s;B=comb(n,s)
    C=prod(n+j for j in range(1,5))*B;P=evalrow(r-r0,C);H=[]
    D=(n+2)*(n+3)*(n+4)*r*s
    ar=as_=1
    for k in range(min(r,s)):
        f=(1-k)**2*(2-k)//2
        H.append(D*ar*as_*f)
        if k+1<min(r,s):
            ar=ar*(r-1-k)//(k+1);as_=as_*(s-1-k)//(k+1)
    return C,P,H

def run(R0):
    start=time.time();symbolic(R0)
    r0,s0,table=setup(G);counts=Counter();fail=[];exc=[];literal_n=0
    for s in range(s0,s0+4):
        evalrow=row_evaluator(table,s)
        for r in range(r0,r0+4):
            C,P,H=parts(r,s,evalrow,r0)
            for t in range(1,6):
                Gval=(sum(c*t**j for j,c in enumerate(P))+sum(F(h,t+k) for k,h in enumerate(H)))/C
                assert Gval*comb(t+r-1,r)*comb(t+s-1,s)==literal(G,r,s,t),(r,s,t)
                literal_n+=1
    for s in range(s0,R0):
        evalrow=row_evaluator(table,s)
        for r in range(r0,R0):
            C,P,H=parts(r,s,evalrow,r0);h=height(G,r,s);K=h-1
            how=attempt(P,H,K,3)
            if how:counts[how]+=1;continue
            ob=obstruction(r,s,P,H,K)
            if ob:
                how=attempt(P,H,K+1,3)
                if how:
                    exc.append((r,s,h,K+1,ob[0],str(ob[1]),how))
                    counts["extra exact exception"]+=1;continue
            fail.append((r,s,h,K,ob and ob[0]))
            print("UNRESOLVED",11,fail[-1],flush=True)
        if s%32==0:print("PROGRESS",11,s,dict(counts),flush=True)
    print("SUMMARY",11,G,dict(counts),"literal",literal_n,"exceptions",exc,"unresolved",len(fail),"seconds",round(time.time()-start,1),flush=True)
    return len(fail)
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--threshold",type=int,default=128);p.add_argument("--strict",action="store_true")
    a=p.parse_args();n=run(a.threshold)
    if a.strict:assert n==0,n

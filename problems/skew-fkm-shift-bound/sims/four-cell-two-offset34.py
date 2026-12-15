#!/usr/bin/env python3
"""Offset-two, four-cell disjoint cores. All-order compensated moment bounds plus
exact finite integer constructions. No overlap with the separate NW b=1 lane."""
from pathlib import Path
import runpy,argparse,time
from collections import Counter
from fractions import Fraction as F
from math import comb,prod
base=runpy.run_path(str(Path(__file__).with_name("four-cell34.py")))
GS,polynomial_part,Rat,Poly,setup,row_evaluator,height,attempt,obstruction,literal=[
    base[k] for k in ("GS","polynomial_part","Rat","Poly","setup","row_evaluator","height","attempt","obstruction","literal")]
IDS=[1,6,12,14]

def bounds(G,R,S,orient,small,anti):
    a,b,e,u=G;l=len(a);bb=u+e;assert bb==2
    r,s=(R,S) if orient==0 else (S,R);n=r+s;p=r*s
    P=polynomial_part(G,r,s,s_fixed=small if orient==0 and small<8 else None)
    ga=Rat(1)
    for i in range(1,u):ga*=r+i
    for i in range(1,e+1):ga*=s+i
    for i in range(1,bb+1):ga/=n+i
    ci=6*(1/R)**7 if small>=3 else (2*(1/R)**6 if small==2 else (1/R)**5)
    if small<=2:
        D=P[0];z=5*ga*p/n if small==1 else 10*ga*p/n/(n-1)
        Dlo=D-z
        lo=[None]+[P[j]-5*comb(5,j+1)*R**(4-j)*ci for j in range(1,5)]
        hi=[None]+P[1:]
    else:
        a,b,c=(F(1),F(-2),F(1)) if anti else (F(1,2),F(-3,2),F(1))
        E=p/n;E2=p*p/n/(n-1)
        E3m=r*(r-1)*(r-2)*s*(s-1)*(s-2)/n/(n-1)/(n-2)+2*r*(r-1)*s*(s-1)/n/(n-1)
        D=P[0]+ga*(a*E3m+b*(E2-1)+c*(E+2))+6*(1/R)**3
        loss=[0,4*R**4+4*R**3,8*R**3+6*R**2+R**2/2,8*R**2+4*R,4*R]
        gain=[0,R**3/3,2*R**2,0,0]
        lead=[0,ga*(a*E2+b*(E-1)+4*c),-ga*(a*(E-1)+4*b),a*ga,a*ga]
        lgain=[0,-ga*(a*(E2-1)+b*(E+2)),ga*(a*(E+2)+4*c),0,0]
        Dlo=None
        lo=[None]+[P[j]-lead[j]-(loss[j]+9*comb(5,j+1)*R**(4-j))*ci for j in range(1,5)]
        hi=[None]+[P[j]+lgain[j]+gain[j]*ci for j in range(1,5)]
    K=R-1
    E=[lo[1]-4*D/K-16*R**3*ci,
       lo[2]-6*D*(1/K)**2-33*R**2*ci-3*hi[1]/K,
       lo[3]-4*D*(1/K)**3-29*R*ci-3*hi[1]*(1/K)**2-2*hi[2]/K,
       lo[4]-D*(1/K)**4-hi[1]*(1/K)**3-hi[2]*(1/K)**2-hi[3]/K-10*ci]
    if Dlo is not None:E.insert(0,Dlo)
    return E

def symbolic(i,R0):
    G=GS[i];a,b,e,u=G;l=len(a);checks=terms=0
    for orient in range(2):
        vmin=l-e if orient==0 else max(1,a[0]+1-u)
        for small in range(vmin,9):
            R=Rat(Poly({(1,0):1,(0,0):R0}))
            S=Rat(Poly({(0,1):1,(0,0):8})) if small==8 else Rat(small)
            E=bounds(G,R,S,orient,small,i==12)
            for j,q in enumerate(E):
                q=Rat.of(q)
                assert q.p.c and min(q.p.c.values())>=0,(i,orient,small,j,q.p.c)
                assert q.p.c.get((0,0),0)>0,(i,orient,small,j,"zero at corner")
                checks+=1;terms+=len(q.p.c)
    print("SYMBOLIC",i,G,"checks",checks,"positive terms",terms,flush=True)

def parts(i,r,s,evalrow,r0):
    G=GS[i];a,b,e,u=G;n=r+s;B=comb(n,s)
    C=prod(n+j for j in range(1,5))*B;P=evalrow(r-r0,C);H=[]
    D=prod(r+j for j in range(1,u))*prod(s+j for j in range(1,e+1))
    D*=(n+3)*(n+4)*r*s
    ar=as_=1
    for k in range(min(r,s)):
        f=(k-1)**2 if i==12 else (k-1)*(k-2)//2
        H.append(D*ar*as_*f)
        if k+1<min(r,s):
            ar=ar*(r-1-k)//(k+1);as_=as_*(s-1-k)//(k+1)
    return C,P,H

def run(i,R0):
    G=GS[i];start=time.time();symbolic(i,R0)
    r0,s0,table=setup(G);counts=Counter();fail=[];exc=[];literal_n=0
    for s in range(s0,s0+4):
        evalrow=row_evaluator(table,s)
        for r in range(r0,r0+4):
            C,P,H=parts(i,r,s,evalrow,r0)
            for t in range(1,6):
                Gval=(sum(c*t**j for j,c in enumerate(P))+sum(F(h,t+k) for k,h in enumerate(H)))/C
                assert Gval*comb(t+r-1,r)*comb(t+s-1,s)==literal(G,r,s,t),(i,r,s,t)
                literal_n+=1
    for s in range(s0,R0):
        evalrow=row_evaluator(table,s)
        for r in range(r0,R0):
            C,P,H=parts(i,r,s,evalrow,r0);h=height(G,r,s)
            K=h-1+int(r==s==h and H[-1]>0)
            how=attempt(P,H,K,2)
            if how:counts[how]+=1;continue
            ob=obstruction(r,s,P,H,K)
            if ob:
                how=attempt(P,H,K+1,2)
                if how:
                    exc.append((r,s,h,K+1,ob[0],str(ob[1]),how))
                    counts["extra exact exception"]+=1;continue
            fail.append((r,s,h,K,ob and ob[0]))
            print("UNRESOLVED",i,fail[-1],flush=True)
        if s%32==0:print("PROGRESS",i,s,dict(counts),flush=True)
    print("SUMMARY",i,G,dict(counts),"literal",literal_n,"exceptions",exc,"unresolved",len(fail),"seconds",round(time.time()-start,1),flush=True)
    return len(fail)
def main():
    p=argparse.ArgumentParser();p.add_argument("--ids",nargs="+",type=int,default=IDS)
    p.add_argument("--threshold",type=int,default=128);p.add_argument("--strict",action="store_true")
    a=p.parse_args();n=0
    for i in a.ids:n+=run(i,a.threshold)
    if a.strict:assert n==0,n
if __name__=="__main__":main()

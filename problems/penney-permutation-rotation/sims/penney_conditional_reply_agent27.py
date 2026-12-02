#!/usr/bin/env python3
"""All-length conditional optimal replies: exact all-horizon certificate."""
from fractions import Fraction as F
from math import factorial as fac
from itertools import permutations
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
from penney_complete_best_response_agent27 import (
    L,f,H,S3,generic,mono_generic,mono_exception,alt_exception,E,
    predecessor,alt,mono,complement,formula,short_counts,overlap)
from conditional_rotation_agent27 import maps,advance,elevate,integrated

GRID=10**14
def lam(k):return F(8,7) if k==4 else 1/(1-F(4,fac(k)))
def Hw(k):
    l=lam(k);p=F(2,fac(k));q=(k-1)*p;B=2*k-2
    return fac(k)*p*p*l**k*sum(l**i for i in range(B))/(1-q*l**B)
def W(k):
    l=lam(k)
    return 3*sum(f(k,d)*(l**d-1) for d in range(1,k))+2*(Hw(k)-H(k))
def coarseW(k):return F(45*(k-1),fac(k))+F(1,50)*(k+1)*H(k)
def check_scalars():
    k=8;l=lam(k)
    assert l**(k+1)<F(1001,1000) and l**(3*k-3)<F(1003,1000)
    assert Hw(k)<F(101,100)*H(k)
    assert 2+F(6,k+2)/(1-F(4,k+3))<3
    assert coarseW(8)<F(9,1000) and 10*coarseW(8)<F(81,1000)
    assert 9*(3*L(8,2)+S3(8))+coarseW(8)<1
    assert generic(9)+coarseW(9)<1
    assert mono_generic(8)+coarseW(8)<1
    assert mono_exception(8)+coarseW(8)<1
    assert alt_exception(9)+coarseW(9)<1
    assert 9*(3*f(8,7)+2*H(8))+coarseW(8)<1
    assert F(2,3)+F(81,1000)<1
    assert 8*(9*L(7,2)+S3(7)+W(7))<2
    assert F(3,8)*lam(7)+F(3,2)*lam(7)**6*f(7,2)/(1-F(4,10))+Hw(7)<1
    a=L(8,1);b=L(8,2)
    assert 8-2*a*a/b-8*a-4*F(101,100)/3-3*(lam(8)-1)*10>0
    k=31;a=L(k,1);b=L(k,2);l=lam(k)
    assert (k+2)*(k+3)*coarseW(k)<F(1,1000)
    assert 2*F(101,100)*F(49,100)+F(1,1000)<1
    assert 4-2*a*a/b-4*a-4*F(101,100)*F(37,100)-3*(l-1)*(k+2)>0
    assert 2-2*a-4*b-4*F(101,100)*F(37,100)-2*(l-1)*(k+2)-3*(l*l-1)>0
    print("weighted analytic scalar inequalities PASS",flush=True)

def floor_grid(x):
    return F(x.numerator*GRID//x.denominator,GRID)

def ceil_grid(x):
    return F(-((-x.numerator*GRID)//x.denominator),GRID)

def interval_ratio(P,Q,E,loH,hiH,n=None):
    R=len(P)+1
    n=min(n if n is not None else R,R)
    pl=pu=ql=qu=F(0)
    for d in range(1,min(n,R-1)+1):
        p,q=P[d-1],Q[d-1];l,u=loH[d],hiH[d]
        pl+=min(p*l,p*u);pu+=max(p*l,p*u)
        ql+=min(q*l,q*u);qu+=max(q*l,q*u)
    if n>=R:pl-=E;pu+=E;ql-=E;qu+=E
    if max(pu,qu)>=1:return F(-1),F(1)
    return max(F(-1),(pl-qu)/(2-pl-qu)),min(F(1),(pu-ql)/(2-pu-ql))

def scalar_box(k,profile,jmax):
    P,Q,E=profile; R=len(P)+1
    gam=[-F(2,fac(k))]+[(p+q)/fac(k) for p,q in zip(P,Q)]
    l0=1/lam(k);ll=l0;uu=F(1)
    err=E*lam(k)**(k-1)/fac(k)
    for j in range(jmax):
        lo=hi=F(1)
        for d,c in enumerate(gam):
            l,u=uu**(-(k+d-1)),ll**(-(k+d-1))
            lo+=min(c*l,c*u);hi+=max(c*l,c*u)
        ll=max(ll,floor_grid(lo-err));uu=min(uu,ceil_grid(hi+err))
        assert ll<=uu
    M=1+jmax*(k+R-2)
    loH=[uu**(-d) for d in range(R)];hiH=[ll**(-d) for d in range(R)]
    return (ll,uu),M+R-2,interval_ratio(P,Q,E,loH,hiH)

def ratio_sequence(k,profile,Nmax):
    P,Q,E=profile;R=len(P)+1
    gamma=[-F(2,fac(k))]+[(p+q)/fac(k) for p,q in zip(P,Q)]
    l0=1/lam(k); err=E*lam(k)**(k-1)/fac(k)
    lo=[F(1)]*(Nmax+1);hi=lo.copy()
    for m in range(k,Nmax+1):
        a=b=F(1)
        l=u=F(1)
        for j in range(1,min(m-1,k+R-2)+1):
            l/=hi[m-j];u/=lo[m-j]
            d=j-k+1
            if d>=0:
                c=gamma[d];a+=min(c*l,c*u);b+=max(c*l,c*u)
        if m>=k+R:a-=err;b+=err
        lo[m]=max(l0,floor_grid(a));hi[m]=min(F(1),ceil_grid(b))
        assert lo[m]<=hi[m]
    return lo,hi

def condition_at(k,profile,N,sequence):
    P,Q,E=profile; R=len(P)+1;lo,hi=sequence
    l=[F(1)];u=[F(1)]
    for d in range(1,min(N,R-1)+1):
        l.append(l[-1]/hi[N-d+1]);u.append(u[-1]/lo[N-d+1])
    return interval_ratio(P,Q,E,l,u,N)

def box_winners(k,ps,j):
    bs={}
    for ab,p in ps.items():
        r,M,v=scalar_box(k,p,j)
        bs[ab]=(r,M,v)
    res={}
    for a in sorted(set(a for a,b in ps)):
        lows={b:v[2][0] for (x,b),v in bs.items() if x==a}
        lb=max(lows.values())
        surv=[b for (x,b),v in bs.items() if x==a and v[2][1]>=lb]
        res[a]=surv
    return res,bs

def finite_group(k,ps,start,Nmax):
    seq={ab:ratio_sequence(k,p,Nmax) for ab,p in ps.items()}
    survivors={};minmargin=None
    for a in sorted(set(a for a,b in ps)):
        pairs=[ab for ab in ps if ab[0]==a]
        for n in range(start,Nmax+1):
            boxes={ab[1]:condition_at(k,ps[ab],n,seq[ab]) for ab in pairs}
            lower=max(v[0] for v in boxes.values())
            surv=tuple(b for b,v in boxes.items() if v[1]>=lower)
            survivors[a,n]=surv
            if len(surv)==1 and len(pairs)>1:
                margin=lower-max(v[1] for b,v in boxes.items() if b!=surv[0])
                minmargin=margin if minmargin is None else min(minmargin,margin)
    return survivors,minmargin

def cond_bounds(a,b,J=6):
    k=len(a);J=min(k-1,J);loP=loQ=hiP=hiQ=F(0);l=lam(k)
    for d in range(1,J+1):
        p,q=short_counts(a,b,d)
        loP+=p*L(k,d);loQ+=q*L(k,d)
        hiP+=p*L(k,d)*l**d;hiQ+=q*L(k,d)*l**d
    for d in range(J+1,k):
        hiP+=(overlap(a,a,d)+overlap(b,a,d))*L(k,d)*l**d
        hiQ+=(overlap(a,b,d)+overlap(b,b,d))*L(k,d)*l**d
    h=Hw(k)
    loP-=h;loQ-=h;hiP+=h;hiQ+=h
    assert max(hiP,hiQ)<1
    return (loP-hiQ)/(2-loP-hiQ),(hiP-loQ)/(2-hiP-loQ)

def cond_exact(a,b,N):
    k=len(a);P=Q=F(0)
    for d in range(1,N+1):
        p,q=short_counts(a,b,d)
        P+=p*L(k,d);Q+=q*L(k,d)
    return (P-Q)/(2-P-Q)

def initial_poly(a,b,wa,wb):
    P=[{},{}]
    for out,tag,inp,forms,s in maps:
        if tag in (a,b):P[out][tuple(int(i==s) for i in range(3))]=F(wa if tag==a else wb)
    return P

def check_odd():
    for k in range(9,31,2):
        a=alt(k);h=k//2;bs=[predecessor(a,r) for r in range(k)]
        for N in (3,4,5):
            best=cond_exact(a,bs[h+1],N)
            assert all(best>cond_exact(a,b,N) for r,b in enumerate(bs) if r!=h+1)
        rr=[cond_bounds(a,b,6) for b in bs]
        margin=min(rr[h+1][0]-rr[r][1] for r in range(k) if r!=h+1)
        assert margin>0
        print("odd weighted conditional",k,"margin approx",float(margin),flush=True)

def check_k3():
    cases=[
        ((0,1,2),(2,0,1),-17,8,2,7,0,(35,35)),
        ((0,1,2),(1,0,2),17,-8,2,8,0,(17,17)),
        ((0,1,2),(1,2,0),1,-1,2,6,4,(55,66)),
        ((0,2,1),(1,0,2),7,-5,3,6,0,(27,26)),
        ((0,1,2),(1,0,2),-1,1,2,3,0,(0,4)),
        ((0,2,1),(1,0,2),-1,1,2,8,0,(44,43))]
    for a,b,wa,wb,start,d,e,counts in cases:
        P=initial_poly(a,b,wa,wb)
        for j in range(1,d+1):
            if j>=start:assert integrated(P)>0
            if j<d:P=advance(P,a,b)
        for _ in range(e):P=elevate(P)
        assert tuple(map(len,P))==counts and all(c>0 for p in P for c in p.values())
    a=(0,2,1);b=(1,0,2)
    assert (1+cond_exact(a,b,1))/2==F(3,5)
    assert (1+cond_exact(a,b,2))/2==F(5,9)
    peak=lambda n:1-F(2,n-2)+F(n,(n-2)*2**(n-2))
    assert peak(4)==F(1,2) and peak(5)==F(13,24) and peak(6)==F(19,32)
    assert F(19,32)>F(7,12) and F(3,5)>F(7,12)
    print("k=3 all-horizon polynomial inequalities PASS",flush=True)

def digits(a):return ''.join(str(x+1) for x in a)
def corrected_formula(a):
    fixes={'132':'213','213':'321','2341':'2134','14253':'12435','23451':'21345'}
    for x,flip in [(a,False),(complement(a),True)]:
        s=digits(x)
        if s in fixes:
            b=tuple(int(c)-1 for c in fixes[s])
            return complement(b) if flip else b
    return formula(a)
def expected(a,N):
    k=len(a)
    if N==1:return (a[-1:]+a[:-1],)
    for x,flip in [(a,False),(complement(a),True)]:
        bs=None
        if k>=5 and k%2 and x==alt(k):
            h=k//2
            if N==2:bs=tuple(predecessor(x,r) for r in range(k) if r not in (h-1,h))
            elif k==5 and N==3:bs=(predecessor(x,h+1),)
        elif k==5 and x==mono(k) and N==2:bs=(predecessor(x,k-1),)
        if bs is not None:return tuple(sorted(complement(b) if flip else b for b in bs))
    return (corrected_formula(a),)

def run(exe,args,data=None):
    p=subprocess.run([str(exe),*map(str,args)],input=data,text=True,capture_output=True,check=True)
    if p.stderr:print(p.stderr.strip(),flush=True)
    return p.stdout.splitlines()
def profile_dump(exe,k,h,mode,lines):
    rows=run(exe,[k,h,mode],'\n'.join(lines)+'\n');ps={}
    for l in rows:
        t=l.split();a,b=map(int,t[:2]);e=F(t[2]);xs=list(map(F,t[3:]))
        ps[a,b]=(xs[::2],xs[1::2],e)
    assert len(ps)==sum(len(l.split())-2 for l in lines)
    return ps
def finite():
    home=Path(__file__).resolve().parent
    with TemporaryDirectory() as tmp:
        tmp=Path(tmp);exes={}
        for name in ['short','profiles']:
            exe=tmp/name
            subprocess.run(['g++','-O3','-std=c++17','-Wno-return-type',
                str(home/('penney_conditional_reply_'+name+'_agent27.cpp')),'-o',str(exe)],check=True)
            exes[name]=exe
        stages={4:10,5:14,6:2,7:2}
        expected_short={4:0,5:0,6:0,7:2518}
        expected_unresolved={4:12,5:1,6:0,7:0}
        for k in range(4,8):
            pats=list(permutations(range(k)));n=len(pats)//2;solved={};seen=set()
            def collect(rows,start,threshold,active):
                pending=[];received=set()
                for l in rows:
                    s=l.split();a=int(s[1]);assert a in active
                    if s[0]=='E':
                        N=int(s[2]);bs=tuple(map(int,s[3:]))
                        assert start<=N<threshold+1 and (a,N) not in seen
                        seen.add((a,N))
                        assert tuple(pats[b] for b in sorted(bs))==expected(pats[a],N),(k,a,N,bs)
                    else:
                        assert a not in received and a not in solved
                        received.add(a)
                        if s[0]=='S':
                            assert len(s)==3;b=int(s[2])
                            assert (pats[b],)==expected(pats[a],threshold)
                            solved[a]=b
                        else:
                            assert s[0]=='U' and len(s)>3
                            pending.append(l)
                assert received==active
                for a in active:
                    for N in range(start,threshold):
                        assert (a,N) in seen,(a,N)
                return pending
            rows=collect(run(exes['short'],[k]),1,k-1,set(range(n)))
            assert len(solved)==expected_short[k]
            threshold=k-1
            for h in range(1,stages[k]+1):
                if not rows:break
                active={int(l.split()[1]) for l in rows}
                newthreshold=h+2*k-3
                start=threshold+1 if h==1 else threshold
                rows=collect(run(exes['profiles'],[k,h,start],'\n'.join(rows)+'\n'),
                    start,newthreshold,active)
                threshold=newthreshold
            assert len(rows)==expected_unresolved[k]
            if rows:
                h,mode,j=(20,-2,6) if k==4 else (14,-1,2)
                ps=profile_dump(exes['profiles'],k,h,mode,rows)
                wins,boxes=box_winners(k,ps,j)
                for a,bs in wins.items():
                    assert len(bs)==1 and (pats[bs[0]],)==expected(pats[a],1000)
                final_threshold=next(iter(boxes.values()))[1]
                for a in wins:
                    group={ab:p for ab,p in ps.items() if ab[0]==a}
                    ff,margin=finite_group(k,group,threshold,final_threshold-1)
                    assert all(tuple(pats[b] for b in bs)==expected(pats[a],N)
                               for (aa,N),bs in ff.items())
                    assert len(ff)==final_threshold-threshold and margin>0
                    solved[a]=wins[a][0]
                    print("finite interval k",k,"A",a,"N",threshold,"..",final_threshold-1,
                          "positive margin",float(margin),flush=True)
                print("eventual invariant boxes threshold",final_threshold,flush=True)
            assert len(solved)==n
            print("all conditional replies certified k",k,"representatives",n,flush=True)

if __name__=='__main__':
    check_scalars()
    check_k3()
    check_odd()
    finite()

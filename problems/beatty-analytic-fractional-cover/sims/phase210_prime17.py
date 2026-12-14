#!/usr/bin/env python3
"""Exact small-new-prime phase bounds for N=210 (A17).
Run with assertions enabled: python phase210_prime17.py
The four-branch census and p=23 construction use only the standard library.
For residual lift exclusions, SciPy proposes integer separating functionals;
all final inequalities are checked exactly in Python integers. No numerical
infeasibility status is accepted. A failed proposal aborts the replay.
"""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import math, struct, lzma
import phase210_exact118 as A
N,M=A.N,A.M; J=range(M); E=[j+M*(j%2) for j in J]
PS=(3,5,7); L=[list(range(i,M,M//p)) for p,i in A.ROWS]
MAIN=A.CERTS[2][0]; ALT=A.CERTS[1][0]


def census(cut):
    """A118 necessary local enumeration, with rational cutoff C=2c."""
    K=[[k for k in (-1,0,1) if cut<=s+1+N*k and s+N*k<=2*N-cut] for s in A.S0]
    local=[]
    for a in range(7):
        I=list(range(a,M,7));rs=sorted({j%35 for j in I});cs=sorted({j%21 for j in I});cuts=[]
        for rb in range(1<<len(rs)):
            R=[i for t,i in enumerate(rs) if rb>>t&1]
            for cb in range(1<<len(cs)):
                C=[i for t,i in enumerate(cs) if cb>>t&1]
                P=[j for j in I if j%35 in R and j%21 not in C]
                Q=[j for j in I if j%35 not in R and j%21 in C];cuts.append((R,C,P,Q))
        out=[]
        for vals in product(*(K[j] for j in I)):
            ks=dict(zip(I,vals));cap={j:max(min(A.S0[j]+u+N*ks[j]-cut,2*N-cut-A.S0[j]-u-N*ks[j]) for u in (0,1)) for j in I}
            assert min(cap.values())>=0
            for rv in product(*(A.choices(i,35,ks,cap) for i in rs)):
                R=dict(zip(rs,(M*v for v in rv)))
                for cv in product(*(A.choices(i,21,ks,cap) for i in cs)):
                    C=dict(zip(cs,(M*v for v in cv)))
                    if sum(rv)!=sum(cv):continue
                    if any(abs(sum(R[i] for i in r)-sum(C[i] for i in c))>sum(cap[j] for j in P+Q) for r,c,P,Q in cuts):continue
                    lo={j:-cap[j] for j in I};hi=cap.copy()
                    for r,c,P,Q in cuts:
                        D=sum(R[i] for i in r)-sum(C[i] for i in c);B=sum(cap[j] for j in P+Q)
                        for j in P:lo[j]=max(lo[j],D-B+cap[j]);hi[j]=min(hi[j],D+B-cap[j])
                        for j in Q:lo[j]=max(lo[j],-D-B+cap[j]);hi[j]=min(hi[j],-D+B-cap[j])
                    out.append((ks,R,C,cap,lo,hi))
        local.append(out)
    counts=[len(x) for x in local];assert counts==[4,1,1,1,1,1,1]
    result={}
    for g in product(*(range(len(x)) for x in local)):
        ks,R,C,cap,lo,hi=({} for _ in range(6))
        for a,b in enumerate(g):
            for dst,src in zip((ks,R,C,cap,lo,hi),local[a][b]):dst.update(src)
        opts=[]
        for i in range(15):
            I=range(i,M,15);l,h=sum(lo[j] for j in I),sum(hi[j] for j in I)
            opts.append([t for t in A.choices(i,15,ks,cap) if l<=M*t<=h])
        for t in product(*opts):
            if any(sum(v for j,v in R.items() if j%5==i)!=M*sum(t[i::5]) for i in range(5)):continue
            if any(sum(v for j,v in C.items() if j%3==i)!=M*sum(t[i::3]) for i in range(3)):continue
            key=(g[0],t);assert key not in result
            result[key]=(ks,[R[i] for i in range(35)]+[C[i] for i in range(21)]+[M*v for v in t])
    assert result==A.global_configs();print('census at',cut,counts,len(result),'branches',flush=True)
    return result


def propagate(rhs,lo,hi):
    """Exact interval constraint propagation, valid even for real variables."""
    while True:
        changed=False
        for r,I in zip(rhs,L):
            a=sum(lo[j] for j in I);b=sum(hi[j] for j in I)
            if a>r or b<r:return False
            for j in I:
                x=max(lo[j],r-b+hi[j]);y=min(hi[j],r-a+lo[j])
                if x>y:return False
                if (x,y)!=(lo[j],hi[j]):changed=True;lo[j]=x;hi[j]=y
        if not changed:return True


def slice_box(p,i,C,S,key,al,ah,B):
    """Outer intervals for Y=2S(w_even-a); exact old odd-line targets."""
    u=F(N*i,p);t=math.floor(u+F(1,2));r=u-t
    assert abs(r)+ah<=F(1,2) and (r>=0 or r+ah<0)
    ul,uh=sorted((2*abs(r+al)*S,2*abs(r+ah)*S));c=C*S
    assert ul.denominator==uh.denominator==c.denominator==1
    ul,uh,c=map(int,(ul,uh,c));k,rr=B[key];ss=[(M+2*j+N*k[j])*S for j in J]
    cap=[]
    for s in ss:
        v=max(ul,min(uh,N*S-s));cap.append(min(s+v-c,2*N*S-s-v-c))
    if min(cap)<0:return None
    lo=[-x for x in cap];hi=cap.copy();rhs=[S*x for x in rr]
    if not propagate(rhs,lo,hi):return None
    sign=-1 if r<0 else 1;ix=[sign*(j+t)%N for j in E];sg=[(-1)**j*sign for j in ix]
    assert len(set(sg))==1;sg=sg[0];perm=[j%M for j in ix]
    U0=2*abs(r)*S;assert U0.denominator==1;U0=int(U0)
    aa=[(ss[j]+U0 if sign==1 else 2*N*S-ss[j]-U0) for j in perm]
    fr=[];start=0
    for q in PS:
        d=M//q
        for j in range(d):fr.append(rhs[start+perm[j]%d])
        start+=d
    target=[sum(aa[j] for j in I)+sg*z for I,z in zip(L,fr)]
    return ([aa[k]+(lo[j] if sg==1 else -hi[j]) for k,j in enumerate(perm)],
            [aa[k]+(hi[j] if sg==1 else -lo[j]) for k,j in enumerate(perm)],target)


def integer_solutions(rhs,lo,hi):
    """Exhaustive branch-and-propagate enumeration, no heuristic pruning."""
    if not propagate(rhs,lo,hi):return
    active=[j for j in J if lo[j]<hi[j]]
    if not active:yield lo.copy();return
    I=min((I for I in L if any(lo[j]<hi[j] for j in I)),key=lambda I:sum(hi[j]-lo[j] for j in I))
    j=min((j for j in I if lo[j]<hi[j]),key=lambda j:hi[j]-lo[j])
    for x in range(lo[j],hi[j]+1):
        l=lo.copy();h=hi.copy();l[j]=h[j]=x
        yield from integer_solutions(rhs,l,h)


def separate(p,S,T,rho,qs):
    """Find proposals, then check exact separating support inequalities."""
    import numpy as np
    from scipy.sparse import coo_matrix,hstack,eye
    from scipy.optimize import linprog
    n=p*M;D=2*N*S;r=[];c=[];v=[];b=[]
    for i in range(p):
        for z,I in zip(T[i][2],L):
            t=len(b);b.append(z)
            for j in I:r.append(t);c.append(i*M+j);v.append(1)
    for j in J:
        t=len(b)+j
        for i in range(p):r.append(t);c.append(i*M+j);v.append(1)
    R=len(b)+M;A=coo_matrix((v,(r,c)),shape=(R,n)).tocsc();P=hstack((A,eye(R),-eye(R)),format='csc')
    lo=np.array([v for t in T for v in t[0]],dtype=np.int64);hi=np.array([v for t in T for v in t[1]],dtype=np.int64)
    bounds=list(zip(lo/S,hi/S))+[(0,None)]*(2*R);count=0
    for q in qs:
        bb=b+[r+D*z for r,z in zip(rho,q)]
        sol=linprog(np.r_[np.zeros(n),np.ones(2*R)],A_eq=P,b_eq=np.array(bb)/S,bounds=bounds,method='highs-ds')
        assert sol.success,'no separator proposal (not a proof of infeasibility)'
        for den in (1,10,100,1000,10000,1000000,100000000):
            yy=[round(float(y)*den) for y in sol.eqlin.marginals]
            # Compute A^T y by incidence using unbounded Python integers.
            z=[yy[-M+j] for i in range(p) for j in J]
            for i in range(p):
                for k,I in enumerate(L):
                    for j in I:z[i*M+j]+=yy[i*len(L)+k]
            lhs=sum(a*b for a,b in zip(yy,bb));rhs=sum(a*int(h if a>=0 else l) for a,l,h in zip(z,lo,hi))
            if lhs>rhs:break
        else:raise AssertionError('no exact separating functional')
        count+=1
    return count


def exclude(p,C,B):
    assert 21*C>1870 and 42*C>3742 and C<=91
    limit=91-C;S=math.lcm(2*p,2*C.denominator);D=2*N*S;T=[]
    for i in range(p):
        u=F(N*i,p);r=u-math.floor(u+F(1,2));opts=[]
        for b,key in enumerate((MAIN,ALT)):
            low=F(0);high=F(1,2*p)
            if b==1:low=max(low,-limit/2-r);high=min(high,limit/2-r)
            if low>high:continue
            o=slice_box(p,i,C,S,key,low,high,B)
            if o is not None:opts.append((b,o,low,high))
        assert opts;T.append(opts)
    rho=[2*S*p*j%D for j in E];fr=[sum(rho[j] for j in I) for I in L]
    counts=dict(interval=0,coordinate=0,aggregate=0,surviving=0,separated=0)
    for a in product(*(range(len(t)) for t in T)):
        chosen=[T[i][j] for i,j in enumerate(a)]
        if max(x[2] for x in chosen)>min(x[3] for x in chosen):counts['interval']+=1;continue
        t=[x[1] for x in chosen]
        l=[sum(x[0][j] for x in t) for j in J];h=[sum(x[1][j] for x in t) for j in J]
        r=[sum(x[2][k] for x in t)-fr[k] for k in range(len(L))];assert all(x%D==0 for x in r)
        lo=[-((rho[j]-l[j])//D) for j in J];hi=[(h[j]-rho[j])//D for j in J]
        if any(x>y for x,y in zip(lo,hi)):counts['coordinate']+=1;continue
        rhs=[x//D for x in r]
        if not propagate(rhs,lo,hi):counts['aggregate']+=1;continue
        counts['surviving']+=1
        counts['separated']+=separate(p,S,t,rho,integer_solutions(rhs,lo,hi))
    assert sum(counts[k] for k in ('interval','coordinate','aggregate','surviving'))==math.prod(map(len,T))
    print('EXACT EXCLUDED',p,C,math.prod(map(len,T)),counts,flush=True)
    return counts


def verify23(B):
    p=23;S=2*p;D=2*N*S;rho=[2*S*p*j%D for j in E]
    raw=lzma.decompress(Path(__file__).with_name('phase4830-core17.xz').read_bytes())
    assert raw[:8]==b'B210P17\x01';den=struct.unpack_from('<I',raw,8)[0];assert den==3821910
    q=list(raw[12:12+M]);pos=12+M;core=[j for j in J if j%3<2 and j%5<4 and j%7<6];assert len(core)==48
    lines=[[i*M+j for j in I] for i in range(p) for I in L]+[[i*M+j for i in range(p)] for j in J]
    by={l:{} for l in (*PS,p)}
    for t,I in enumerate(lines):
        for j in I:by[len(I)][j]=(t,I)
    lifts=None
    for e,a in enumerate((F(0),F(1,2*p))):
        C=91+2*a;T=[slice_box(p,i,C,S,MAIN,a,a,B) for i in range(p)];assert all(T)
        rhs=[F(r*den,S) for t in T for r in t[2]]+[F((r+D*z)*den,S) for r,z in zip(rho,q)]
        assert all(r.denominator==1 for r in rhs);rhs=list(map(int,rhs))
        X={}
        for i in range(p-1):
            for j in core:X[i*M+j]=struct.unpack_from('<I',raw,pos)[0];pos+=4
        def value(j):
            if j in X:return X[j]
            i,k=divmod(j,M);axis=next((l for l in PS if k%l==l-1),p if i==p-1 else None);assert axis
            t,I=by[axis][j];X[j]=rhs[t]-sum(value(v) for v in I if v!=j);return X[j]
        x=[value(j) for j in range(p*M)];assert all(sum(x[j] for j in I)==r for I,r in zip(lines,rhs))
        W=[];ks,rr=B[MAIN]
        for i in range(p):
            u=F(N*i,p);t=math.floor(u+F(1,2));r=u-t;sg=-1 if r<0 else 1;w=[None]*N
            for j,e0 in enumerate(E):
                k=(sg*(e0+t))%N%M;s=M+2*k+N*ks[k];T0=(s if sg==1 else 2*N-s)+2*r
                w[e0]=F(x[i*M+j],2*den)+a;w[(e0+M)%N]=T0+2*a-w[e0]
            assert all(C/2<=v<=N-C/2 for v in w);W.append(w)
        lift=[]
        for i,w in enumerate(W):
            u=F(N*i,p)+a
            for l in (2,*PS):
                for k in range(N//l):
                    z=(sum(w[k::N//l])-l*(k+u)-F(N*(l-1),2))/N
                    assert z.denominator==1;lift.append(z)
        for k in range(N):
            z=(sum(w[k] for w in W)-p*k-F(N*(p-1),2)-p*a)/N
            assert z.denominator==1;lift.append(z)
        if lifts is None:lifts=lift
        assert lifts==lift
        print('EXACT p=23 endpoint',a,'cutoff',C/2,'all',len(lift),'cycle lifts',flush=True)
    assert pos==len(raw)

if __name__=='__main__':
    A.verify_upper();B=census(F(9001,100));verify23(B)
    assert exclude(13,F(9001,100),B)==dict(interval=0,coordinate=0,aggregate=7956,surviving=236,separated=287)
    assert exclude(17,F(909,10),B)==dict(interval=0,coordinate=0,aggregate=0,surviving=4,separated=166)
    assert exclude(19,F(909,10),B)==dict(interval=0,coordinate=0,aggregate=1,surviving=3,separated=54)
    print('PASS all exact small-new-prime certificates')

"""Direct quotient census with scalar upstream lemmas only; no allocation LP assumptions."""
from quotient_sat141 import CNF
from math import comb,isqrt
import itertools,sys,argparse

def cases(w):
    M=62
    m1=w if w%2 else 9-w;m2=comb(w,2)+comb(9-w,2);F1=4*m1
    for n4 in range(6):
        for n3 in range((23-4*n4)//3+1):
            for n2 in range((23-4*n4-3*n3)//2+1):
                n1=23-4*n4-3*n3-2*n2;n=(n1,n2,n3,n4);Q=2*sum((i+1)**2*x for i,x in enumerate(n));s=2*(n1+n3);T=2*(3*n1+5*n3)
                if n1+n2+n4<10 or T<M or Q<98 or s<12:continue
                for o1 in range(n1+1):
                    for o2 in range(n2+1):
                        for o3 in range(n3+1):
                            o=(o1,o2,o3,0);tau=2*(o1+2*o2+3*o3);E=8*Q-3*M*M+440*M-16384-16*tau;F2=E-F1
                            if F2<4*m2 or (F2-4*m2)%32:continue
                            q2=3*M*M-176*M-1024+6*Q-26*tau-3*F1
                            if q2%8!=(4 if w==1 else 0):continue
                            q=q2//2
                            lb=92-s+T-M-2*tau-6*(o1+o3)-4*(o1+3*o3)
                            if q<lb:continue
                            yield n,o,(F2//4-m2)//8

def encode(w,hist,out,energy,mod3=False):
    t=(1<<w)-1;mask=511
    def fold(x):return min(x,x^t,x^mask,x^t^mask)
    V=sorted(set(fold(x) for x in range(512)));ix={v:i for i,v in enumerate(V)}
    assert len(V)==128
    N=tuple(tuple(ix[fold(v^(1<<j))] for j in range(9)) for v in V)
    F=list(range(1,129));c=CNF(128);c.bounds(F,31,31);Z=[];O=[];H=[]
    for i,nei in enumerate(N):
        s=c.total([F[y] for y in nei],7);c.add(s[1]);c.add(-s[6]);z=s[2:6];Z.append(z);c.add(F[i],-z[-1]);o=[c.and2(-F[i],a) for a in z];O.append(o);H.append(c.xor(z))
    for j in range(4):
        num=sum(hist[j:]);c.bounds([z[j] for z in Z],num,num)
        num=sum(out[j:]);c.bounds([o[j] for o in O],num,num)
    c.add(F[0]);rootmax=max((j+1 for j in range(4) if hist[j]>out[j]),default=0)
    if rootmax:c.add(Z[0][rootmax-1])
    # Fix canonical root by sorting neighbor selection and then coverage in each t-block.
    for group in (range(w),range(w,9)):
        group=list(group)
        for u,v in zip(group,group[1:]):
            i,j=ix[fold(1<<u)],ix[fold(1<<v)];c.add(F[i],-F[j]);eq=-c.xor2(F[i],F[j])
            for a,b in zip(Z[i],Z[j]):c.add(-eq,a,-b)
    for i,nei in enumerate(N):c.eq(F[i],c.xor([H[j] for j in nei]))
    c.bounds(H,hist[0]+hist[2],hist[0]+hist[2]);surplus=(3*hist[0]+5*hist[2]-31)//2
    charges=[]
    for i,nei in enumerate(N):
        b=c.total([H[j] for j in nei],9)
        for k in (3,5,7,9):charges.append(c.and2(F[i],b[k-1]))
    c.bounds(charges,surplus,surplus)
    # Exact active F2 Walsh energy; each |31-2*s|=2d+1 contributes d(d+1)/2.
    dmax=(isqrt(8*energy+1)-1)//2;ec=[]
    for q in range(1,512):
        if q.bit_count()%2 or (q&t).bit_count()%2:continue
        weight=q.bit_count();ls=[F[i] for i,v in enumerate(V) if (v&q).bit_count()%2]
        if weight==8:c.bounds(ls,15,16)
        if weight==2:
            r=c.bounds(ls,15-dmax,16+dmax)
            for j in range(1,dmax+1):
                a=-r[15-j];b=r[15+j];e=-c.and2(-a,-b);ec.extend([e]*j)
    c.bounds(ec,energy,energy)
    if mod3:
        # B^2=9I+2 sum over unordered pairs; mod3, (I+pair-sum)h=1 for covers.
        rr=[]
        for z in Z:
            one=c.and2(z[0],-z[1]);four=z[3];r1=-c.and2(-one,-four);r2=c.and2(z[1],-z[2]);r0=c.and2(-r1,-r2);rr.append((r0,r1,r2))
        from collections import Counter
        counts=Counter([0]+[fold((1<<a)^(1<<b)) for a,b in itertools.combinations(range(9),2)])
        for i,v in enumerate(V):
            st=(c.T,-c.T,-c.T)
            for q,m in counts.items():
                m%=3
                if not m:continue
                j=ix[fold(v^q)];nex=tuple(c.new() for _ in range(3));c.add(*nex)
                for a,b in itertools.combinations(nex,2):c.add(-a,-b)
                for a in range(3):
                    for b in range(3):c.add(-st[a],-rr[j][b],nex[(a+m*b)%3])
                st=nex
            c.add(st[1])
    return c
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('w',type=int);p.add_argument('idx',type=int);p.add_argument('path');p.add_argument('--mod3',action='store_true');a=p.parse_args();h,o,e=list(cases(a.w))[a.idx];c=encode(a.w,h,o,e,a.mod3);c.output(a.path);print(a.w,a.idx,h,o,e,c.n,len(c.cl))

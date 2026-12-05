#!/usr/bin/env python3
"""Exact coefficientwise certificate for the natural affine F_0 corner."""
from fractions import Fraction as F
from math import lcm, comb
from itertools import combinations
import argparse, time

ZERO=(0,)*9
ONE=(1,)+(0,)*8

def poly(*terms):
    p=[0]*9
    for i,j,c in terms:p[3*i+j]=c
    return tuple(p)

def add(a,b):return tuple(x+y for x,y in zip(a,b))
def sub(a,b):return tuple(x-y for x,y in zip(a,b))
def sc(a,c):return tuple(x*c for x in a)
def mul(a,b):
    # fixed truncated 3x3 convolution; order x then z
    out=[0]*9
    for i in range(3):
        for j in range(3):
            c=a[3*i+j]
            if c:
                for k in range(3-i):
                    for l in range(3-j):
                        d=b[3*k+l]
                        if d:out[3*(i+k)+j+l]+=c*d
    return tuple(out)

def prod(*args):
    ans=ONE
    for p in args:ans=mul(ans,p)
    return ans

def inv(a):
    assert a[0]==1
    p=sub(ONE,a); ans=ONE; t=ONE
    for _ in range(4):t=mul(t,p);ans=add(ans,t)
    assert mul(a,ans)==ONE
    return ans

def shiftx(a,k):return (0,)*(3*k)+a[:9-3*k]

def precompute(B):
    # leading determinant of J_j-yI through degree two, and base omega_j
    det=[(1,0,0),(2,-1,0)]
    om=[F(1)]
    for j in range(1,B+1):
        om.append(om[-1]*F(2*j,2*j+1))
        if j==B:break
        a,b,c=det[-1];d,e,f=det[-2]
        beta=4*j+3;lam=2*j*(2*j+1)
        det.append((beta*a-lam*d,beta*b-a-lam*e,beta*c-b-lam*f))
    X=poly((1,0,1)); X2=poly((2,0,1))
    a=poly((0,0,1),(0,1,-F(1,3)),(0,2,F(1,12))) # 1/s
    b1=poly((0,1,F(1,2)),(0,2,F(1,12)))
    y2=poly((0,0,F(1,3)),(0,1,F(5,36)),(0,2,F(5,72)))
    y=add(shiftx(b1,1),shiftx(y2,2))
    e1=poly((0,2,F(1,4)))
    d2=poly((0,0,F(1,6)),(0,1,-F(11,36)),(0,2,-F(1,36)))
    e2w=poly((0,1,F(1,3)),(0,2,F(1,72)))
    c2=poly((0,2,F(2,3)))
    Pi=[]; sv=[];sw=[]; V=[ZERO];W=[ZERO]
    vprev=ZERO;wprev=ZERO
    for j in range(B+1):
        pj,pj1,pj2=det[j];t=1/om[j]-1;d=-F(pj1,pj);e=F(pj2,pj);c=d*d-2*e
        assert d==j-t
        b=(1+t)*(F(2*j,3)-t)
        dt=d-b/t if j else 0
        assert 0<=b<=t*d and 0<=dt<=d and 0<=c<=d*d
        Rj=poly((0,0,1),(0,1,t/3),(0,2,-F(j,12)))
        Dj=poly((0,0,d),(0,1,-b/3),(0,2,b/12+c/12+t*b/9))
        pi=mul(Rj,add(sub(ONE,mul(y,Dj)),sc(mul(y,y),e)))
        Pi.append(pi)
        Q=poly((0,0,-t),(0,2,t*dt/12))
        Pp=sc(mul(Rj,Dj),-1)
        Q2=poly((0,0,t*dt))
        P2=poly((0,0,e))
        vn=add(add(Rj,shiftx(mul(a,Q),1)),shiftx(add(sub(sc(mul(a,sub(Q,Pp)),F(1,2)),prod(a,b1,Q2)),prod(a,e1,P2)),2))
        wn=add(ONE if j==0 else ZERO,add(shiftx(add(sc(mul(b1,Q),-1),mul(e1,Pp)),1),shiftx(add(add(mul(d2,Q),mul(e2w,Pp)),mul(c2,Q2)),2)))
        vprev=add(vprev,sc(mul(pi,vn),om[j])); wprev=add(wprev,sc(mul(pi,wn),om[j]))
        sv.append(vprev);sw.append(wprev)
    for k in range(B):
        d=1/om[k]/(2*k+2)
        iv=inv(mul(Pi[k],Pi[k+1]))
        V.append(add(V[-1],sc(mul(iv,sv[k]),d)))
        W.append(add(W[-1],sc(mul(iv,sw[k]),d)))
    # use one common denominator for all three arrays, eliminating fractions
    den=lcm(*(F(c).denominator for arr in (Pi,V,W) for p in arr for c in p))
    arrs=[tuple(tuple(int(c*den) for c in p) for p in arr) for arr in (Pi,V,W)]
    assert all(F(c*den).denominator==1 for arr in (Pi,V,W) for p in arr for c in p)
    return arrs,den

def pattern(Pi,V,W,inds):
    h,l=inds[:2]
    if len(inds)==2:return prod(Pi[h],Pi[l],sub(V[l],V[h]))
    m=inds[2]
    return prod(Pi[h],Pi[l],Pi[m],sub(mul(sub(V[m],V[l]),sub(W[l],W[h])),mul(sub(V[l],V[h]),sub(W[m],W[l]))))

# Use integer-polynomial arithmetic in the rank R (ascending coefficients).
def pa(a,b):
    c=[0]*max(len(a),len(b))
    for i,t in enumerate(a):c[i]+=t
    for i,t in enumerate(b):c[i]+=t
    return c

def ps(a,c):return [x*c for x in a]
def pm(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,t in enumerate(a):
        for j,u in enumerate(b):c[i+j]+=t*u
    return c

def pv(a,t):
    c=0
    for x in reversed(a):c=c*t+x
    return c

def pshift(a,t):
    # coefficients of a(R+t)
    c=[0]*len(a)
    for i,x in enumerate(a):
        for j in range(i+1):c[j]+=x*comb(i,j)*t**(i-j)
    return c

def check_majorant():
    # Denominator-cleared differences 3R G1-B11, R² G1-B12,
    # 3R G2-B21, R² G2-B22. Ascending rank coefficients.
    ds=[[-960,-970,209],[-960,-4434,-3485,465],
        [-3680,-18504,-15153,290],[-434880,-883052,-548508,-78534,1495]]
    assert all(min(pshift(d,128))>0 for d in ds)
    print('four analytic majorant margins PASS')

def local_bands(L):
    """24 times each local coefficient a_i(z), polynomial in R; includes C charge."""
    # [x] A^R L = L1+R/2 L0, [x²] = L2+R/2 L1+(3R²+R)/24 L0
    p1=[[24*L[3+j],12*L[j]] for j in range(3)]
    p2=[[24*L[6+j],12*L[3+j]+L[j],3*L[j]] for j in range(3)]
    # -(2/3) binom(R,2) L0, at z²; factor 24 => -8 R(R-1)
    p2[2][1]+=8*L[0];p2[2][2]-=8*L[0]
    return p1,p2

def constraints(p,kind):
    # Mmin=R²+R (one special) or R² (two special); q=R or R-1
    a0,a1,a2=p
    M=[0,1,1] if kind==1 else [0,0,1]
    q=[0,1] if kind==1 else [-1,1]
    t=pa(q,[-1])
    # all constraints integer scaled; also derivative wrt M of final inequality
    return [a0,
            pa(pm(M,a0),ps(a1,3)),
            pa(pm(pa(ps(M,4),[-3]),a0),ps(a1,12)),
            pa(pa(pm(pa(pm(M,pa(ps(M,2),[-1])),ps(pm(q,t),-3)),a0),ps(pm(M,a1),12)),ps(a2,36)),
            pa(pm(pa(pa(ps(M,4),[-1]),ps(q,-3)),a0),ps(a1,12))]

def test_at(p,kind,R,M):
    a0,a1,a2=(pv(v,R) for v in p)
    m0=R*R+(R if kind==1 else 0);q=R if kind==1 else R-1
    t=M-m0+q-1
    return (a0>=0 and M*a0+3*a1>=0 and (4*M-3)*a0+12*a1>=0 and
            (M*(2*M-1)-3*q*t)*a0+12*M*a1+36*a2>=0 and
            (4*M-1-3*q)*a0+12*a1>=0)

def certify(B,verbose=False,start=0,stop=None):
    if stop is None:stop=B
    assert 0<=start<=stop<=B
    (Pi,V,W),den=precompute(B)
    print('precompute',B,'den bits',den.bit_length(),flush=True)
    failures={}; counts={}; shift_fails=[]; t0=time.time()
    for kind in (1,2):
        n=0
        for inds in combinations(range(stop+1),kind+1):
            if inds[-1]<start:continue
            R0=max(2,inds[-1]-1)
            L=pattern(Pi,V,W,inds)
            assert L[0]>0,(kind,inds,L[0])
            for i,p in enumerate(local_bands(L),1):
                cs=constraints(p,kind)
                # Shift all rank polynomials to R0; if all nonnegative, covers whole half-line.
                Rc=R0
                while Rc<B and any(min(pshift(c,Rc))<0 for c in cs):Rc+=1
                if Rc==B:
                    assert all(min(pshift(c,Rc))>=0 for c in cs),(kind,inds,i,'no rank cutoff')
                if Rc>R0:
                    shift_fails.append((kind,inds,i,R0,Rc))
                    for R in range(R0,Rc):
                        M0=R*R+(R if kind==1 else 0);M=M0
                        while M<M0+10000 and not test_at(p,kind,R,M):M+=1
                        if M==M0+10000:
                            print('UNCOVERED base',kind,inds,i,R, 'a0 sign',pv(p[0],R)>0,flush=True)
                            failures[(kind,R)]=None
                        elif M>M0:
                            old=failures.get((kind,R),0)
                            if old is not None:failures[(kind,R)]=max(old,M)
                n+=1
            if verbose and n and n%10000==0:print('kind',kind,'patterns',n,'time',round(time.time()-t0,1),flush=True)
        counts[kind]=n
        print('kind',kind,'done',n,'rank exceptions',len(shift_fails),'M cutoffs',failures,'secs',round(time.time()-t0,2),flush=True)
    print('patterns',counts,'shift exceptions',len(shift_fails),'cutoffs',failures,flush=True)
    if verbose:print('examples',shift_fails[:100])
    return failures

# Literal recurrence and subset-DP determinant used by the finite residual check.
def literal_moments(nmax):
    p={(0,0):1}; seq=[ONE]
    from math import factorial
    fac=[factorial(i) for i in range(nmax+3)]
    for n in range(1,nmax+1):
        q={}
        for (i,j),c in p.items():
            for k in range(min(2-j,i+1)+1):
                d=i+1-k;w=c*comb(i+1,k)
                for l in range(d+1):q[(l,j+k)]=q.get((l,j+k),0)+w*(fac[d+1]//fac[l+1])
        p=q
        seq.append(tuple(p.get((i,j),0) for i in range(3) for j in range(3)))
    return seq

def detpoly(A):
    r=len(A); dp={0:ONE}
    for i in range(r):
        nxt={}
        for mask,p in dp.items():
            for j in range(r):
                if mask>>j&1:continue
                sign=(-1)**((mask>>(j+1)).bit_count())
                m=mask|(1<<j);nxt[m]=add(nxt.get(m,ZERO),sc(mul(p,A[i][j]),sign))
        dp=nxt
    return dp[(1<<r)-1]

def literal_corner(seq,js):
    R=len(js)-1
    return detpoly([[ONE if i==0 else shiftx(seq[i-1],1)]+[seq[i+j-1] for j in js[1:]] for i in range(R+1)])

def check_residual(cutoffs):
    count=0; mins={}
    for (kind,R),cut in sorted(cutoffs.items()):
        assert cut is not None
        max_sum=cut-1-R*(R+1)//2+R
        # All increasing lists with 0 and positive times as specified.
        seq=literal_moments(max_sum+R)
        n=0;least=None
        for tail in combinations(range(1,max_sum+1),R):
            if (tail[0]>=2)!=(kind==1) or sum(tail)>max_sum:continue
            M=R*(R+1)//2+sum(tail)-R
            assert M<cut
            p=literal_corner(seq,(0,)+tail)
            assert min(p)>=0,(R,tail,p)
            n+=1;least=p[8] if least is None else min(least,p[8])
        mins[(kind,R)]=(n,least);count+=n
    print('literal residual',count,mins,flush=True)
    return count,mins

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--bound',type=int,default=128);ap.add_argument('--start',type=int,default=0);ap.add_argument('--stop',type=int,default=None);ap.add_argument('--verbose',action='store_true');args=ap.parse_args()
    check_majorant()
    c=certify(args.bound,args.verbose,args.start,args.stop);check_residual(c)

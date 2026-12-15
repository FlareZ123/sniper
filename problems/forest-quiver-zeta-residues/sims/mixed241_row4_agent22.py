#!/usr/bin/env python3
"""Row 4 conditional closure, using stronger mass and support obstructions."""
import mixed241_row_closure22 as b
from mixed241_row_closure22 import *
from functools import lru_cache

XMIN=1571
b.XMIN=XMIN
X,rx=FACT[121]
for s in [s for s in range(1,A) if s%11][-9:]:X=mul(X,rx[s])
TX=X[1];b.TX=TX

def value_unit(vs,y,z,S,T,i,N=848):
    Ly=sum(y+s for s in S);Lz=sum(z+t for t in T);H=1^(1<<A)
    Py=fprod([y+s for s in S],N);Pz=fprod([z+t for t in T],N);arr=[]
    for j,k in product((0,1),repeat=2):
        c=vs[4*i+2*j+k];v=c[0]-j*Ly-k*Lz
        q=fmul(fmul(c[1],Py if j else H,N),Pz if k else H,N)
        arr.append((v,q,c[2]))
    v=min(a[0] for a in arr);n=min([N]+[a[2]+a[0]-v for a in arr]);q=0
    for u,r,m in arr:
        if u-v<n:q^=r<<(u-v)
    q&=(1<<n)-1
    if not q:return None,v+n
    d=(q&-q).bit_length()-1
    return (v+d,q>>d,n-d),None

def decode_max(vs,y,z,S,T,cs):
    f0,b0=value_unit(vs,y,z,S,T,0);f1,b1=value_unit(vs,y,z,S,T,1)
    if f1 is None or f0 is None:return 'pair',(f0,b0,f1,b1,tuple(S),tuple(T))
    X=f1[0]-f0[0]
    if X<XMIN:return 'Xsmall',X
    n=min(121+A,f0[2],f1[2]);H=1^(1<<A)
    es=decode(fdiv(fmul(H,f0[1],n),f1[1],n),n)
    if any(e<=121 or e>=121+A for e in es):return 'max_low',None
    if sum(es)>X:return 'max_overmass',None
    if n<121+A:return 'pair',('max_partial',X,n,es,S,T)
    if sum(es)!=X:return 'max_mass',None
    if sum((e-121)%11!=0 for e in es)<9:return 'max_upper_count',None
    R=tuple(e-121 for e in es)
    aa,bb,cc=armval(121,R),armval(y,S),armval(z,T)
    z0=add(add(cs[0],mul(cs[1],cc)),mul(bb,add(cs[2],mul(cs[3],cc))))
    z1=add(add(cs[4],mul(cs[5],cc)),mul(bb,add(cs[6],mul(cs[7],cc))))
    if not contains0(add(z0,mul(aa,z1))):return 'max_real',None
    return 'pair',('all_decoded',X,R,S,T)

def check_pair(row,y,z,side,S,T,vs,cs):
    if side:S,T=T,S
    if not contains0(corners(cs,armval(y,S),armval(z,T))):return 'decoded_real',None
    f0,b0=value(vs,y,z,S,T,0);f1,b1=value(vs,y,z,S,T,1)
    if f1 is not None:
        if f0 is not None and f1-f0<XMIN:return 'Xsmall',f1-f0
        if f0 is None and f1-b0<XMIN:return 'Xsmall_bound',f1-b0
    return decode_max(vs,y,z,S,T,cs)
b.check_pair=check_pair

def sets_sum(avail,k,total):
    if k==0:
        if total==0:yield ()
        return
    if len(avail)<k or sum(avail[:k])>total or sum(avail[-k:])<total:return
    if k==1:
        if total in avail:yield (total,)
        return
    for i,s in enumerate(avail):
        if len(avail)-i<k or sum(avail[i:i+k])>total:break
        if s+sum(avail[-k+1:])<total:continue
        for tail in sets_sum(avail[i+1:],k-1,total-s):yield (s,)+tail

@lru_cache(None)
def certify_concavity(w):
    rs=FACT[w][1]
    assert all(mul(rs[s],rs[s])[0]>mul(rs[s-1],rs[s+1])[1] for s in range(2,240)),w
    return True

@lru_cache(None)
def upper_mass(w,k,p):
    certify_concavity(w)
    if k==1:return absmax(CR[w,k][0]) if p>=121 else -1
    a,rs=FACT[w];r=(p-121+(k-2))//(k-1)-w
    if r<1:return -1
    a=mul(a,rs[121]);r=min(r,240)
    for _ in range(k-1):a=mul(a,rs[r])
    return min(a[1],absmax(CR[w,k][0]))

def mass_iv(w,k,p0,p1):
    assert p0<=p1
    a,c=CR[w,k][0];hi=upper_mass(w,k,p1)
    if hi<0:return None
    if k%2:return max(a,-hi),c
    return a,min(c,hi)

def capped_cases(row,y,z,pr,qr):
    h=363+y if row in (2,3,6) else 0
    a,c=pr;d,e=qr
    l=max(a,d-h);r=min(c,e-h,1088-h)
    if l<=r:yield 'BC',l,r,l+h,r+h
    l=max(a,1090-h);r=min(c,1089-h+z+A-1)
    if d<=1089<=e and l<=r:yield 'BD',l,r,1089,1089
    l=max(d,1090);r=min(e,1089+y+A-1)
    if a<=1089-h<=c and l<=r:yield 'CD',1089-h,1089-h,l,r

def certify_caps(row,y,z,vs):
    h=363+y if row in (2,3,6) else 0
    H=1^(1<<A)
    for w,mass,j in [(z,1089+z,6),(y,1089-h+y,5)]:
        n=w+A
        assert min(vs[j][2],vs[7][2])>=n
        es=decode(fdiv(fmul(H,vs[j][1],n),vs[7][1],n),n)
        assert any(e<=w or e>=w+A for e in es) or w+121 not in es or sum(es)!=mass,(row,y,z,w,es,mass)

def tight_classes(row,y,z,cs,vs,step=32):
    certify_caps(row,y,z,vs)
    for k,l in product(range(1,10),repeat=2):
        for case,p0,p1,q0,q1 in capped_cases(row,y,z,CR[y,k][1],CR[z,l][1]):
            yi,zi=mass_iv(y,k,p0,p1),mass_iv(z,l,q0,q1)
            if yi is None or zi is None or yi[0]>yi[1] or zi[0]>zi[1] or not contains0(corners(cs,yi,zi)):continue
            if case=='CD':
                for a in range(q0,q1+1,step):
                    d=min(q1,a+step-1);zz=mass_iv(z,l,a,d)
                    if zz is not None and zz[0]<=zz[1] and contains0(corners(cs,yi,zz)):yield k,l,case,p0,p1,a,d
            else:
                for a in range(p0,p1+1,step):
                    d=min(p1,a+step-1);yy=mass_iv(y,k,a,d)
                    if case=='BC':c=q0+(a-p0);e=q0+(d-p0)
                    else:c,e=q0,q1
                    zz=mass_iv(z,l,c,e)
                    if yy is not None and zz is not None and yy[0]<=yy[1] and zz[0]<=zz[1] and contains0(corners(cs,yy,zz)):yield k,l,case,a,d,c,e

@lru_cache(None)
def exps(w):return tuple(w+s for s in OTH)

def exp_range(w,k,p):
    E=exps(w);r=k-1
    if r==0:return 1,0
    low=w+1 if k>=8 else max(w+1,p-121-sum(E[-(r-1):]) if r>1 else p-121)
    high=min(w+240,p-121-sum(E[:r-1]))
    return low,high

def reciprocal_cert(y,z,vs,n):
    Ay=1^(1<<(y+121));Az=1^(1<<(z+121));H=1^(1<<A)
    assert min(vs[j][2] for j in (5,6,7))>=n
    assert fmul(vs[6][1],Ay,n)==fmul(vs[5][1],Az,n),(y,z,'B/C')
    assert (vs[7][1]&((1<<n)-1))==fmul(fmul(vs[5][1],H,n),Az,n),(y,z,'D/C')

def inv_factor(q,e,n):
    mask=(1<<n)-1
    while e<n:q=(q^(q<<e))&mask;e*=2
    return q

def possible_tail(w,k,p,n,count,total):
    lim=p-121-total
    if lim<0:return 0
    lo,hi=exp_range(w,k,p);E=[e for e in exps(w) if max(n,lo)<=e<=hi and e<=lim]
    r=k-1-count if k<8 else lim//max(1,n)
    if r<0:return 0
    if r==0 or not E:return 1
    mask=(1<<(lim+1))-1;dp=[1]+[0]*min(r,len(E))
    for e in E:
        for j in range(len(dp)-1,0,-1):dp[j]|=(dp[j-1]<<e)&mask
    ans=0
    for a in dp:ans|=a
    return ans

def tail_balance(y,z,k,l,p,q,n,cy,cz,sy,sz):
    dy=possible_tail(y,k,p,n,cy,sy);dz=possible_tail(z,l,q,n,cz,sz)
    diff=q-p-sz+sy
    return bool((dy<<diff)&dz) if diff>=0 else bool(dy&(dz<<(-diff)))

def gap_bc(row,y,z,k,l,p,q,vs):
    assert q==p+(363+y if row in (2,3,6) else 0) and q<1089
    N=max(y,z)+A;reciprocal_cert(y,z,vs,N)
    vv=get_terms(vs,p+y,q+z);m=min(vv[4:]);ga=vv[4]-m;d=1089-q
    assert min(vv[:4])+XMIN-m>=N
    ly,hy=exp_range(y,k,p);lz,hz=exp_range(z,l,q)
    n=min(N,ga,d+max(ly,lz))
    if n<=d:return False,'insufficient'
    Ay=1^(1<<(y+121));Az=1^(1<<(z+121));rhs=fmul(Ay,Az,n)<<d;rhs&=(1<<n)-1
    ct=0
    def rec(iy,iz,cy,cz,sy,sz):
        nonlocal ct;ct+=1
        diff=iy^iz^rhs
        if not diff:return tail_balance(y,z,k,l,p,q,n,cy,cz,sy,sz)
        e=(diff&-diff).bit_length()-1
        if ly<=e<=hy and e!=y+121 and sy+e<=p-121 and (k>=8 or cy<k-1):
            if rec(inv_factor(iy,e,n),iz,cy+1,cz,sy+e,sz):return True
        if lz<=e<=hz and e!=z+121 and sz+e<=q-121 and (l>=8 or cz<l-1):
            if rec(iy,inv_factor(iz,e,n),cy,cz+1,sy,sz+e):return True
        return False
    return not rec(1,1,0,0,0,0),ct

def check_short_bc(row,y,z,k,l,p,q,vs,cs,ct):
    side=int(k>l);w,u,kk,ll=(y,z,k,l) if not side else (z,y,l,k);mass=p if not side else q
    assert kk<=3
    for e in sets_sum(exps(w),kk-1,mass-121):
        ct['short_shapes']+=1;S=(121,)+tuple(x-w for x in e)
        av=armval(w,S);bv=mass_iv(u,ll,q if not side else p,q if not side else p)
        if bv is None or bv[0]>bv[1] or not contains0(corners(cs,av,bv) if not side else corners(cs,bv,av)):ct['short_real']+=1;continue
        why,T=decode_other(row,y,z,side,S,p,q,vs);ct[why]+=1
        if why!='decoded':
            assert why not in ('gap','partial'),(y,z,k,l,p,q,S,T)
            continue
        if len(T)!=ll and (ll<8 or len(T)<ll or len(T)%2!=ll%2):ct['count']+=1;continue
        why,x=check_pair(row,y,z,side,S,T,vs,cs);ct[why]+=1
        assert why!='pair',(y,z,k,l,p,q,S,T,x)

def finish_long(y,z,k,l,p,q,vs,cs,ct):
    closed,why=gap_bc(4,y,z,k,l,p,q,vs)
    if closed:ct['gap_closed']+=1;return
    assert why=='insufficient' and p==q,(y,z,k,l,p,q,why)
    N=max(y,z)+A;vv=get_terms(vs,p+y,q+z);m=min(vv[4:]);ga=vv[4]-m;d=1089-q
    assert min(ga,d)>=N
    if k!=l:ct['common_count']+=1;return
    assert k==4
    ct['common_bins']+=1
    E=sorted(set(exps(y))&set(exps(z)))
    for e in sets_sum(E,k-1,p-121):
        ct['common_shapes']+=1;S=(121,)+tuple(x-y for x in e);T=(121,)+tuple(x-z for x in e)
        if not contains0(corners(cs,armval(y,S),armval(z,T))):ct['common_real']+=1;continue
        why,x=check_pair(4,y,z,0,S,T,vs,cs);ct[why]+=1
        assert why!='pair',(y,z,p,S,T,x)

def finish(lo,hi,short):
    ct=Counter()
    for y in range(lo,hi+1):
        for z in range(1,121-y):
            ts=[terms(4,y,z,bits) for bits in BITS];cs=[coeff(t) for t in ts];vs=[val_unit(t) for t in ts]
            assert [v[0] for v in vs]==expected(4,y,z)
            for k,l,c,p0,p1,q0,q1 in tight_classes(4,y,z,cs,vs):
                if min(k,l)<4 and not short:continue
                assert c=='BC',(y,z,k,l,c,p0,p1,q0,q1)
                for p in range(p0,p1+1):
                    q=q0+(p-p0);ct['mass_cases']+=1
                    yi,zi=mass_iv(y,k,p,p),mass_iv(z,l,q,q)
                    if yi is None or zi is None or yi[0]>yi[1] or zi[0]>zi[1] or not contains0(corners(cs,yi,zi)):ct['mass_real']+=1;continue
                    if min(k,l)<4:check_short_bc(4,y,z,k,l,p,q,vs,cs,ct)
                    else:finish_long(y,z,k,l,p,q,vs,cs,ct)
    print('ROW4 FINISH',lo,hi,dict(ct),flush=True)

if __name__=='__main__':
    lo,hi=map(int,sys.argv[1:3])
    assert 1<=lo<=hi<=119 and (hi<=110 or lo>=111)
    if hi<=110:
        out,ct,classes=b.solve(4,lo,hi)
        assert all(x[0]=='long' for x in out),out[:3]
        if out:
            assert all((x[1],x[2]) in [(1,118),(1,119),(2,118)] for x in out),out
            finish(lo,hi,False)
    else:finish(lo,hi,True)
    print('ROW4 CERTIFIED',lo,hi,flush=True)

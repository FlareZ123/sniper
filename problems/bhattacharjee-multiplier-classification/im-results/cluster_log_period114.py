"""Exact all-p-power extension of cluster_log114.py for h=2.
The eventual periodicity proof is in gap-log-agent114.md, section 7.
All arithmetic exact; a tuple is certified only if every required residue
and every finite early power is certified. No numerical heuristics.
"""
from cluster_log114 import vp, units_interval, ap_vunit, sqrt2_signed, primes_upto, log_residues, vbin, min_data
from math import gcd,isqrt
from collections import Counter
from functools import lru_cache

D=4

def shift(c,p):
    return (c+D*((-c*pow(D,-1,p))%p))//p


def shift_power(c,L,p):
    while L and c>D:
        c=shift(c,p);L-=1
    # On 1..4, T is multiplication by p^{-1} mod 4, period 2.
    if L%2:c=shift(c,p)
    return c


def hv(N,c,p):
    """v_p(H(N,c)), H=c*prod_(r=1)^(N-1)(4r+c)/(4r)."""
    M=N-1;w=p;v=vp(c,p)
    while w<=D*M+c:
        t=(-c*pow(D,-1,w))%w
        if t and M%w>=t:v+=1
        w*=p
    return v


def hnorm_val(r,j,L,p):
    return hv(r*j,shift_power(j,L,p),p)


def hnorm_unit(r,j,L,p,M):
    """Valuation and stripped unit of H(p^L*r*j,j)/p^L mod p^M."""
    mod=p**M
    skip=max(0,L-(M-1)+vp(j,p))
    skip=min(skip,L)
    c=shift_power(j,skip,p);left=L-skip;N=p**left*r*j;u=1
    invD=pow(D,-1,mod)
    # All omitted U factors are 1 mod p^M (their N is divisible by p^M).
    for _ in range(left):
        u=u*units_interval(c*invD,N,p,M)*pow(units_interval(0,N,p,M),-1,mod)%mod
        c=shift(c,p);N//=p
    assert N==r*j
    vn,un=ap_vunit(c,D,N,p,M)
    vd,ud=ap_vunit(D,D,N-1,p,M)
    v=vn-vd
    assert v==hv(N,c,p)==hnorm_val(r,j,L,p)
    return v,u*un*pow(ud,-1,mod)%mod


def residues(r,b,p,q,L,M):
    """Normalized orbit logs at A=p^L*r, mod p^M."""
    mod=p**M;W=b*q;eps,w=sqrt2_signed(p,M);U=V=0
    for j in range(1,2*M+1):
        k=j%8
        if k in (2,6):continue
        t=vp(j,p);s=W*(j-1)-2*t+hnorm_val(r,j,L,p)
        assert s>=0
        if s>=M:continue
        prec=M-s;mm=p**prec
        v,unit=hnorm_unit(r,j,L,p,prec)
        den=D*(j//p**t)**2
        c=unit*pow(den,-1,mm)*p**s
        if j%2==0:c=-c
        if k==0:U+=2*c
        elif k==4:U-=2*c
        elif eps==-1:V+=c if k in (1,3) else -c
        else:V+=c if k in (1,7) else -c
    return (U+V*w)%mod,(U-V*w)%mod


def minnorm(r,b,p,q,parity):
    """Minimum normalized valuation, and whether unique, for every L of given parity."""
    W=b*q
    vals=[W*(j-1)+hv(r*j,shift_power(j,parity,p),p) for j in (1,3,4) if j%p]
    m=min(vals)
    return vals.count(m)==1,m


def cutoff(p,M):
    ell=0
    while p**ell<=max(0,2*M-D):ell+=1
    return M-1+ell


def certify_parity(r,b,p,q,parity,max_extra=20):
    """Return (certified, max precision, number early tests, L cutoff).
    Assumes p does not divide b, so every L>=vp(q,p) is admissible.
    """
    unique,m=minnorm(r,b,p,q,parity)
    if unique:return True,0,0,0
    vq=vp(q,p);base=vq+(parity-vq)%2
    for M in range(m+1,m+max_extra+1):
        K=cutoff(p,M);L=max(K,base);L+=(parity-L)%2
        if all(residues(r,b,p,q,L,M)):
            break
    else:return False,M,0,L
    precmax=M;n=0
    for e in range(base,L,2):
        n+=1
        # First use the same precision as the eventual proof, then extend only if needed.
        for P in range(M,max(M,m+max_extra)+1):
            if all(residues(r,b,p,q,e,P)):
                precmax=max(precmax,P);break
        else:return False,max(precmax,P),n,L
    return True,precmax,n,L


def selftest():
    # Independent old exact log formula at every sampled L, including p|j.
    for p in (3,7,11,19):
        for r in range(1,30):
            if r%p==0:continue
            for b in (1,2):
                if gcd(r,b)!=1 or p%b==0 and b!=1:continue
                for q in (1,p):
                    for L in range(vp(q,p),vp(q,p)+4):
                        a=r*p**(L-vp(q,p))
                        if gcd(a,b)!=1:continue
                        assert residues(r,b,p,q,L,4)==log_residues(a,b,p,q,4)
                        assert minnorm(r,b,p,q,L%2)==min_data(a,b,p,q)
            for M in (1,2,3,4,5):
                K=cutoff(p,M)
                for L in (K,K+1):
                    assert residues(r,1,p,1,L,M)==residues(r,1,p,1,L+2,M)


def sweep_all(Rmax,minp=3,maxp=None):
    total=0;bad=[];summaries=[]
    # s=0 cases, including p|b, already covered by original a<=Rmax sweep.
    # Here certify all L>=vp(q,p) for p-free b; this includes s=0 too.
    for p in primes_upto(isqrt(4*Rmax-1)):
        if p<minp or maxp is not None and p>maxp:continue
        delta=3 if p==3 else 2;q=1;rows=[]
        while p**(delta*q)<4*Rmax:
            b=1
            while p**(delta*b*q)<4*Rmax:
                if b%p==0:b+=1;continue
                th=p**(delta*b*q);count=0;ties=0;hist=Counter();early=0;maxL=0;unresolved=[]
                for r in range(th//4+1,Rmax+1):
                    if r%p==0 or gcd(r,b)!=1 or p%8==3 and r%2:continue
                    count+=1
                    for parity in (0,1):
                        ok,M,n,L=certify_parity(r,b,p,q,parity)
                        if M:ties+=1;hist[M]+=1
                        early+=n;maxL=max(maxL,L)
                        if not ok:unresolved.append((r,parity));bad.append((p,r,b,q,parity))
                rows.append(dict(q=q,b=b,tested=count,tied_parities=ties,precision_histogram=dict(hist),early_tests=early,maxL=maxL,unresolved=unresolved))
                total+=count;b+=1
            q*=p
        if rows:
            rec=dict(p=p,rows=rows);summaries.append(rec);print(rec,flush=True)
    print(dict(Rmax=Rmax,total=total,unresolved=bad),flush=True)
    return dict(Rmax=Rmax,total=total,unresolved=bad,rows=summaries)

if __name__=='__main__':
    import argparse,json,time
    ap=argparse.ArgumentParser();ap.add_argument('--max-r',type=int,default=100000);ap.add_argument('--minp',type=int,default=3);ap.add_argument('--maxp',type=int);ap.add_argument('--output');ap.add_argument('--skip-selftest',action='store_true');args=ap.parse_args()
    if not args.skip_selftest:selftest()
    t=time.time();result=sweep_all(args.max_r,args.minp,args.maxp)
    if args.output:
        with open(args.output,'w') as f:json.dump(result,f,indent=2)
    print('seconds',round(time.time()-t,3))

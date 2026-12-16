"""h=2^t, p=3 mod 8, prime-to-p part of a <= Rmax, all a,b,q.
The two orbit log sums reduce, up to 1/d and sign swap, to the h=2
formula with r_eff=d*r and b_eff=d*b, d=h/2 (see manuscript).
"""
from cluster_log114 import vp,primes_upto
from cluster_log_period114 import certify_parity
from math import gcd,isqrt
from collections import Counter


def sweep(Rmax):
    out=[];bad=[];d=2
    # For p>=3, p^(delta*d)/d increases with doubled d; p=3,delta=3
    # vs next p>=11,delta=2. 11^(2*d)>3^(3*d) because 121>27.
    while 3**(3*d)<4*Rmax*d:
        for p in primes_upto(isqrt(4*Rmax*d-1)):
            if p%8!=3:continue
            delta=3 if p==3 else 2;q=1
            while p**(delta*d*q)<4*Rmax*d:
                b=1
                while p**(delta*d*b*q)<4*Rmax*d:
                    th=p**(delta*d*b*q);n=ties=early=maxL=0;hist=Counter();unresolved=[]
                    for r in range(th//(4*d)+1,Rmax+1):
                        if r%p==0 or r%2 or gcd(r,b)!=1:continue
                        n+=1
                        # Certify all L, even when p|b (a fortiori valid for s=0).
                        for parity in (0,1):
                            ok,M,num,L=certify_parity(d*r,d*b,p,q,parity)
                            if M:ties+=1;hist[M]+=1
                            early+=num;maxL=max(maxL,L)
                            if not ok:bad.append((p,d,r,b,q,parity));unresolved.append((r,parity))
                    rec=dict(p=p,d=d,b=b,q=q,tested=n,tied_parities=ties,precision_histogram=dict(hist),early_tests=early,maxL=maxL,unresolved=unresolved)
                    print(rec,flush=True);out.append(rec);b+=1
                q*=p
        d*=2
    result=dict(Rmax=Rmax,total=sum(x['tested'] for x in out),tied_parities=sum(x['tied_parities'] for x in out),early_tests=sum(x['early_tests'] for x in out),unresolved=bad,rows=out)
    print({k:v for k,v in result.items() if k!='rows'},flush=True)
    return result

if __name__=='__main__':
    import argparse,json,time
    ap=argparse.ArgumentParser();ap.add_argument('--max-r',type=int,default=100000);ap.add_argument('--output');args=ap.parse_args();t=time.time();res=sweep(args.max_r)
    if args.output:
        with open(args.output,'w') as f:json.dump(res,f,indent=2)
    print('seconds',round(time.time()-t,3))

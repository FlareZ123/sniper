"""Prime-power label ramification sieve, exact arithmetic. Python 3.9+.
Run next to zero_slack_fourier_agent17.py, optionally give a horizontal cutoff.
"""
from zero_slack_fourier_agent17 import census, factors, order, multiplicity_bound, index_projections
from math import gcd,lcm
from collections import Counter

def cases(P):
    rows,stats=census(P);print('census',stats,len(rows),flush=True)
    survivors=[];excluded=Counter()
    for p,q,Q,L,l,g in rows:
        # For this census every candidate has Qmax=q and no proper divisor >=k.
        assert Q==q and q//3<(p-3)//2
        choices={1};details=[];possible=True
        for ell in factors(q):
            power=ell
            while q%(power*ell)==0:power*=ell
            a=(-(p-1)//2)%power;b=2*a%power
            ll=order(a,power);mm=order(b,power)
            maxidx=(p-1)*ll//L
            upper=min(maxidx,2**mm)
            # Truncation is only an exclusion if a nonzero coefficient is found.
            cap=min(upper,max(64,3*ell))
            mult=multiplicity_bound(b%ell,ell,mm,cap)
            if mult<=cap:upper=min(upper,mult)
            ns=[i for i in range(ll,upper+1,ll) if maxidx%i==0 and i//gcd(i,g)==ll]
            if not ns:possible=False;excluded['local']+=1;break
            choices={lcm(x,y) for x in choices for y in ns}
            details.append((ell,power,ll,mm,mult,ns))
        if not possible:continue
        # Full label stabilizer is the intersection of the prime-power stabilizers.
        # Its order is 1 or 3 (even functions impossible). Use exact lcm choices.
        choices=sorted(x for x in choices if (p-1)%x==0 and (p-1)//x in (1,3))
        if not choices:excluded['lcm']+=1;continue
        survivors.append((p,q,details,choices))
    print('excluded',excluded,'survivors',len(survivors),flush=True)
    print(*survivors,sep='\n')
    return survivors

if __name__=='__main__':
    import sys
    P=int(sys.argv[1]) if len(sys.argv)>1 else 10000
    rows=cases(P)
    if P==10000:
        assert [(p,q) for p,q,_,_ in rows]==[(6553,8927)]
        result=index_projections(6553,8927,79,39)
        print('last projection',result)
        assert result[:2]==(1,0)
        print('PASS: no improving zero-slack prime horizontal case through 10000')

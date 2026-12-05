"""Compressed record/arc subset recurrences for Class 69 on involutions."""
from functools import cache
from distribution_agent18 import bits,add,trim,p_distribution,q_distribution,brute
import sys

def p_distribution_fast(n):
    allmask=(1<<(n+1))-2
    @cache
    def dp(F,U,s):
        if not F:return (1,)
        u=(F&-F).bit_length()-1
        H=(allmask^F)&~((1<<u)-1)
        record_possible=(H.bit_count()==u-1)
        low=(H&-H).bit_length()-1 if H else n+1
        ans=[0]*(n+1)
        for v in bits(F):
            # Resolve all old representative thresholds below the new upper endpoint.
            J=U&((1<<v)-1)
            L=(F&((1<<v)-1)).bit_length()-1
            # No free point between threshold a and v iff a>=L.
            good=J&~((1<<max(0,L))-1)
            d=2*good.bit_count()-(1 if s and good>>s&1 else 0)
            U2=U^J
            s2=s if s and U2>>s&1 else 0
            # At the smallest free endpoint, a new record can only be
            # the earlier endpoint of a transposition or a fixed point.
            if record_possible and v<low:
                U2|=1<<v
                if u==v:s2=v
            add(ans,dp(F&~((1<<u)|(1<<v)),U2,s2),d)
        return trim(ans)
    result=dp(allmask,0,0)
    dp.cache_clear()
    return result

def q_distribution_fast(n):
    allmask=(1<<(n+1))-2
    @cache
    def dp(t,F,U,prev):
        if t>n:return (1,)
        # The previous prefix's images outside the prefix are exactly
        # the future vertices that have already been assigned.
        H=(allmask^F)&~((1<<t)-1)
        m=max(t-1,H.bit_length()-1)
        b=m+1
        ans=[0]*(n+1)
        choices=bits(F) if F>>t&1 else (0,)
        for v in choices:
            # A zero sentinel means a previously assigned partner < t.
            # Any successful active target is > t, so sentinel fails.
            U2=U&((1<<v)-1)&~((1<<(t+1))-1)
            d=int(bool(U>>v&1) and t<v)
            if t>1 and v>m:
                i=t-1
                if b==t:
                    d+=1 # closed prefix
                elif i<prev<b and not F&(((1<<b)-1)^((1<<(prev+1))-1)):
                    if v==b:d+=1
                    elif v>b:U2|=1<<b
            F2=F&~((1<<t)|(1<<v)) if v else F
            # Only a future partner could be used for a nontrivial transition.
            add(ans,dp(t+1,F2,U2,v if v>t else 0),d)
        return trim(ans)
    result=dp(1,allmask,0,0)
    dp.cache_clear()
    return result

if __name__=='__main__':
    import time
    lim=int(sys.argv[1]) if len(sys.argv)>1 else 14
    old=int(sys.argv[2]) if len(sys.argv)>2 else 12
    brute_lim=int(sys.argv[3]) if len(sys.argv)>3 else 10
    T=[1,1]
    for n in range(2,lim+1):T.append(T[-1]+(n-1)*T[-2])
    for n in range(lim+1):
        t=time.monotonic();P=p_distribution_fast(n);Q=q_distribution_fast(n)
        assert sum(P)==sum(Q)==T[n],(n,P,Q,T[n])
        if n<=old:assert (P,Q)==(p_distribution(n),q_distribution(n)),(n,P,Q,p_distribution(n),q_distribution(n))
        if n<=brute_lim:assert (P,Q)==brute(n),(n,P,Q,brute(n))
        print(n,P,Q,'seconds',round(time.monotonic()-t,3),flush=True)

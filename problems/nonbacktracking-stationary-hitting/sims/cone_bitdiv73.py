"""Exact bitset meet-in-middle divisor screening."""
from math import gcd,isqrt

def candidates_fast(X,f,b,J,allowed,r0,M,feasible,polyval):
    cs=J.all_coeffs();assert 2<=len(cs)<=3
    A,B,C=map(int,([0]+cs) if len(cs)==2 else cs);assert A>=0 and B>0
    groups=[[],[]];sizes=[1,1]
    for l,es in sorted(allowed.items(),key=lambda t:-len(t[1])):
        k=int(sizes[1]<sizes[0]);groups[k].append((l,es));sizes[k]*=len(es)
    def vals(g):
        out=[1]
        for l,es in g:out=[v*l**i for v in out for i in es]
        return out
    left,right=map(vals,groups);n=len(right);nb=(n+7)//8;allmask=(1<<n)-1
    j0=polyval(J,r0,M) if M>1 else 0;delta0=B*B-4*A*C
    filters=[]
    if A:
        for mod in (64,9,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
            if 4*A%mod==0:continue
            sq={v*v%mod for v in range(mod)}
            ba=[bytearray(nb) for _ in range(mod)]
            for i,y in enumerate(right):ba[y%mod][i>>3]|=1<<(i&7)
            masks=[int.from_bytes(v,'little') for v in ba]
            table=[]
            for x in range(mod):
                mask=0
                for y,my in enumerate(masks):
                    if (4*A*x*y+delta0)%mod in sq:mask|=my
                table.append(mask)
            if any(v!=allmask for v in table):filters.append((mod,table))
    # Exact congruence J(p)=J(r0) modulo M. Build masks only for moduli arising here.
    cmasks={};out=[];np=0;dmin=4*A+2*B+C
    for x in left:
        g=gcd(x,M)
        if j0%g:continue
        mm=M//g;rr=(j0//g*pow(x//g,-1,mm))%mm if mm>1 else 0
        if mm==1:mask=allmask
        else:
            if mm not in cmasks:
                ba={}
                for i,y in enumerate(right):
                    r=y%mm
                    if r not in ba:ba[r]=bytearray(nb)
                    ba[r][i>>3]|=1<<(i&7)
                cmasks[mm]={r:int.from_bytes(v,'little') for r,v in ba.items()}
            mask=cmasks[mm].get(rr,0)
        for mod,table in filters:
            mask &= table[x%mod]
            if not mask:break
        while mask:
            low=mask&-mask;i=low.bit_length()-1;mask^=low
            d=x*right[i]
            if d<dmin:continue
            if A:
                dis=B*B+4*A*(d-C)
                if dis<0:continue
                rt=isqrt(dis)
                if rt*rt!=dis or (rt-B)%(2*A):continue
                k=(rt-B)//(2*A)
            else:
                if (d-C)%B:continue
                k=(d-C)//B
            if k<2 or k%M!=r0:continue
            assert polyval(J,k)==d
            np+=1
            if feasible(X,f,b,k):out.append(k)
    return np,sorted(out)

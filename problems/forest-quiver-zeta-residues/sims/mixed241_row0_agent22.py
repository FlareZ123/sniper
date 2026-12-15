#!/usr/bin/env python3
"""Row 0 conditional closure: ordinary short decoding plus five long cases."""
from mixed241_row_closure22 import *

def mag_interval(w,k,cs,u,l):
    a=list(map(absmax,cs));bo=absmax(CR[u,l][0]);bw=absmax(CR[w,k][0])
    E=up(bo,a[1])+up(bo,a[3],bw)+up(TX,a[4])+up(TX,a[6],bw)+up(TX,bo,a[5])+up(TX,bo,a[7],bw)
    b=scale(cs[2],(-1)**k);c=cs[0]
    if contains0(b):return 0,bw
    lo,hi=div((-E-c[1],E-c[0]),b)
    return max(0,lo),min(bw,hi)

def mag_upper(w,S,rem,remaining_sum,avail):
    if rem==0:return absmax(armval(w,S)) if remaining_sum==0 else -1
    if len(avail)<rem or sum(avail[:rem])>remaining_sum or sum(avail[-rem:])<remaining_sum:return -1
    rmax=min(avail[-1],(remaining_sum+rem-1)//rem)
    if rmax<1:return -1
    a,rs=FACT[w]
    for s in S:a=mul(a,rs[s])
    for _ in range(rem):a=mul(a,rs[rmax])
    return a[1]

def force_light_prefixes(y,z,p,vs):
    # The known heavy arm z has no product factor below z+1.
    w,u=z,y;known,unknown=p+z,p+y
    vv=get_terms(vs,p+y,p+z);m=min(vv[4:]);gap=min(vv[:4])+XMIN-m
    n=min(u+A,w+1,gap,848)
    assert n>0
    H=1^(1<<A)
    v0,u0,n0=align([(vs[4][0],fmul(vs[4][1],H,848),vs[4][2]),(vs[5][0]-known,vs[5][1],vs[5][2])],848)
    v1,u1,n1=align([(vs[6][0],fmul(vs[6][1],H,848),vs[6][2]),(vs[7][0]-known,vs[7][1],vs[7][2])],848)
    assert v0==v1-unknown==m
    n=min(n,n0,n1)
    es=decode(fdiv(fmul(H,u0,n),u1,n),n)
    if any(e<=u or e>=u+A for e in es):return None,None
    if u+121<n and u+121 not in es:return None,None
    return n,tuple(e-u for e in es)

def extreme(y,z,k,l):
    assert (y,z,k)==(1,119,5) and 4<=l<=8
    w,u=y,z
    rs=FACT[w][1]
    assert all(mul(rs[s],rs[s])[0]>mul(rs[s-1],rs[s+1])[1] for s in range(2,240))
    ts=[terms(0,y,z,b) for b in BITS];cs=[coeff(t) for t in ts];vs=[val_unit(t) for t in ts]
    assert [v[0] for v in vs]==expected(0,y,z)
    lo,hi=mag_interval(w,k,cs,u,l);pr,qr=CR[y,k][1],CR[z,l][1]
    assert cases(0,y,pr,qr)==['BC']
    stat=Counter()
    for p in range(max(pr[0],qr[0]),min(pr[1],qr[1],1088)+1):
        stat['p']+=1
        mass=p-(k-1)*w-121
        if mag_upper(w,[121],k-1,mass,OTH)<lo:stat['smooth']+=1;continue
        n,forced=force_light_prefixes(y,z,p,vs)
        if n is None:stat['low']+=1;continue
        S=sorted(set(forced)|{121});rem=k-len(S)
        if rem<0:stat['too_many']+=1;continue
        avail=[s for s in OTH if s not in S and w+s>=n]
        total=p-(k-1)*w-sum(S)
        assert mag_upper(w,S,rem,total,avail)<lo,(p,S,l)
        stat['forced_smooth']+=1
    print('EXTREME',y,z,k,l,dict(stat),flush=True)

if __name__=='__main__':
    lo=int(sys.argv[1]) if len(sys.argv)>1 else 1
    hi=int(sys.argv[2]) if len(sys.argv)>2 else 60
    assert 1<=lo<=hi<=60
    out,stat,classes=solve(0,lo,hi)
    for entry in out:
        assert entry[0]=='long' and entry[5]==['BC'],entry
        _,y,z,k,l,_=entry
        extreme(y,z,k,l)
    print('ROW0 CERTIFIED',lo,hi,'long classes',len(out),flush=True)

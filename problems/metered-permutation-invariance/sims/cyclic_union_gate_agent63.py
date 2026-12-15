#!/usr/bin/env python3
"""Exact scalar gate for A63 cyclic grouped and run/tag traces.

This validates census, divisor and sign semantics, and all rational comparisons.
The logged extrema/prefix values themselves require the native enumeration proof.
"""
import argparse
import math
import re
from collections import defaultdict
from fractions import Fraction as F
from pathlib import Path

START=24

def row(line):
    return {k:int(v) for k,v in re.findall(r'(\w+)=(-?\d+)',line)}

def group_census(caps,t):
    v=[1]+[0]*t
    for c in caps:v=[sum(math.comb(i,j)*v[i-j] for j in range(min(i,c)+1)) for i in range(t+1)]
    return v

def run_census(n,t,L,K):
    G=n-L
    def width(u):
        if u==G:return 1
        k=min(K,u)
        return (u-k+1)*2**k
    return sum(math.comb(t,u)*math.perm(L,t-u)*width(u) for u in range(max(0,t-L),min(t,G)+1))

def read_cyclic(path,caps=None,parents=()):
    lines=Path(path).read_text().splitlines();hdr=next(row(l) for l in lines if l.startswith('n='))
    n,t,sign,cap=map(hdr.__getitem__,('n','t','sign','cap'))
    assert n==18 and (t,sign) in ((10,1),(11,-1))
    tagged='L' in hdr
    if tagged:
        assert cap==32760 and hdr['state']==run_census(n,t,hdr['L'],hdr['K'])
        if hdr['b']:return read_hazard(lines,hdr)
    else:
        assert cap==65520 and caps and sum(caps)==n and len(caps)==hdr['groups']
        v=group_census(caps,t);assert hdr['state']==v[t] and hdr['tails']==v[t-1]
    hrows=[];cycles=[];scans=[];prefix={};scales={};P=1;D=1;base_h=0;parent=None
    if 'warm_seed' in hdr:
        assert tagged and hdr['warm_L']<=hdr['L'] and hdr['warm_K']<=hdr['K']
        base_h=hdr['warm_seed'];assert base_h>0 and base_h%t==0
        ps=[x for x in parents if x.get('board')==(n,t,sign,hdr['warm_L'],hdr['warm_K']) and base_h in x['scales']]
        assert len(ps)==1,(path,'missing or ambiguous parent',len(ps))
        parent=ps[0];P,parentlo,parenthi=parent['scales'][base_h];print('calibrated lift',path,'from',parent['source'],'at',base_h)

    for l in lines:
        if l.startswith('h='):
            x=row(l);h=x['h'];d=x['divisor'];lo,hi=x['min'],x['max'];p=x['prefix']
            assert h==len(hrows) and x['orientation']==(-h)%t
            if tagged:
                assert -cap<=lo<=hi<=cap and x['absmax']==max(abs(lo),abs(hi)) and sign*lo>0 and sign*hi>0
                ab=x['absmax'];mag=sign*p
            else:
                assert 0<lo<=hi<=cap;ab=hi;mag=p
            if not h:
                assert d==1
                if parent is not None:assert lo==parentlo and hi==parenthi
                else:assert ab==cap and (lo==hi==sign*cap if tagged else lo==hi==cap)
            else:assert d==max(1,(n*hrows[-1][1]+cap-1)//cap)
            assert 0<=mag<=cap*n**t
            P*=d;D*=d;hrows.append((h,ab,lo,hi))
            scales[base_h+h]=(P,lo,hi)
            if mag:prefix[base_h+h+t]=F(P*mag,cap)
        elif l.startswith('cycle='):
            x=row(l);h=x['cycle'];assert h>0 and h%t==0 and h==hrows[-1][0] and h==(len(cycles)+1)*t
            assert x['scale']==D and 0<x['ratio_num']<=cap and 0<x['ratio_den']<=cap
            R=F(D*x['ratio_num'],x['ratio_den']);cycles.append((h-t,R));D=1
        elif l.startswith('rate_seed='):
            x=row(l);h=x['rate_seed'];assert tagged and h==hrows[-1][0] and h%t==0
            low,high=F(x['rate_min_num'],x['rate_min_den']),F(x['rate_max_num'],x['rate_max_den'])
            assert 0<low<=high and all(0<x[k]<=cap for k in ('rate_min_den','rate_max_den'))
            assert all(0<x[k]<=n*cap for k in ('rate_min_num','rate_max_num'))
            scans.append((h,low,high))
    assert hrows
    anchors=[]
    for seed,R in cycles:
        for i in range(t):
            m=t+base_h+seed+i
            if m in prefix:anchors.append((m,prefix[m],R,t,str(path)))
    for h,low,high in scans:
        m=h+t+base_h
        if m in prefix:anchors.append((m,prefix[m],low if sign==1 else high,1,str(path)))
    return {'sign':sign,'t':t,'finite':prefix,'anchors':anchors,'cycles':cycles,'scans':scans,'source':str(path),'board':(n,t,sign,hdr.get('L'),hdr.get('K')),'scales':scales}

def read_hazard(lines,hdr):
    n,t,sgn,cap=map(hdr.__getitem__,('n','t','sign','cap'))
    a,b=hdr['a'],hdr['b'];assert b>0 and hdr['init_scale']==cap//max(1,a,abs(a-b*t))>0
    rows=[];prefix={};H=None
    for l in lines:
        if l.startswith('h='):
            x=row(l);h=x['h'];lo,hi=x['min'],x['max'];ab=x['absmax'];d=x['divisor'];p=x['prefix']
            assert h==len(rows) and x['orientation']==(-h)%t and -cap<=lo<=hi<=cap and ab==max(abs(lo),abs(hi))
            assert d==(1 if not h else max(1,(n*rows[-1][1]+cap-1)//cap)) and abs(p)<=cap*n**t
            rows.append((h,ab,lo));prefix[h+t]=p
        elif l.startswith('ALL_STATE_POSITIVE'):
            H=row(l)['h'];assert H==rows[-1][0] and rows[-1][2]>0
    certified=H is not None and all(prefix.get(m,0)>0 for m in range(23,t+H))
    return {'sign':sgn,'t':t,'hazard':F(a,b),'all_state':H,'certified':certified,'source':hdr}

def read_onestep(path,caps,sign):
    lines=Path(path).read_text().splitlines();hdr=next(row(l) for l in lines if l.startswith('n='));t=hdr['t'];n=hdr['n'];cap=hdr['cap']
    assert n==18 and cap==65520 and (t,sign) in ((10,1),(11,-1)) and sum(caps)==n and len(caps)==hdr['groups']
    v=group_census(caps,t);assert v[t]==hdr['state'] and v[t-1]==hdr['tails']
    P=1;old=None;finite={};anchors=[]
    for l in lines:
        if not l.startswith('h='):continue
        x=row(l);h=x['h'];d=x['divisor'];assert h==len(finite) and 0<x['min']<=x['empty']<=x['max']<=cap
        if old is None:assert h==0 and d==1 and x['min']==x['max']==x['empty']==cap
        else:
            assert d==max(1,(n*old['max']+cap-1)//cap)
            assert 0<x['ratio_num']<=cap and 0<x['ratio_den']<=cap
            anchors.append((h-1,finite[h-1],F(d*x['ratio_num'],x['ratio_den']),1,str(path)))
        P*=d;finite[h]=F(P*x['empty'],cap);old=x
    return {'sign':sign,'t':t,'finite':finite,'anchors':anchors,'cycles':[(a[0],a[2]) for a in anchors],'source':str(path)}

def read_product(path,t,sign):
    cap=1<<24;out=[];P=F(1);finite={};anchors=[]
    for line in Path(path).read_text().splitlines():
        if not re.search(r'\biter=\d+ ',line):continue
        d=dict(re.findall(r'(\w+)=([0-9]+(?:/[0-9]+)?)',line));i=int(d['iter'])
        assert i==len(out)
        lo,hi=int(d['prefix_lo']),int(d['prefix_hi']);mn,mx=int(d['min']),int(d['max'])
        assert 0<lo<=hi and 0<mn<=mx<=cap*cap
        if not i:
            assert mn==mx==cap*cap and lo==hi==(19**(t-1)*(19-t))*cap*cap
        R=F(d['rate']);assert R>0
        m=t+i;finite[m]=P*F(lo if sign>0 else hi,cap*cap);anchors.append((m,finite[m],R,1,str(path)));out.append(i)
        P*=F(d['scale'])
    assert out and (t,sign) in ((10,1),(11,-1))
    return {'sign':sign,'t':t,'finite':finite,'anchors':anchors,'source':str(path)}

def value(anchor,m):
    k=(m-anchor[0])//anchor[3];assert k>=0 and m==anchor[0]+k*anchor[3]
    return anchor[1]*anchor[2]**k

def permanent_pair(a,b,cap=4096):
    p,q=a[3],b[3];period=math.lcm(p,q)
    step=a[2]**(period//p)/b[2]**(period//q)
    if step<1:return None
    low=max(START,a[0],b[0]);m=next((x for x in range(low,low+period) if (x-a[0])%p==0 and (x-b[0])%q==0),None)
    if m is None:return None
    ratio=value(a,m)/value(b,m)
    if ratio>1:return m,period
    if step==1:return None
    hi=1
    while hi<cap and ratio*step**hi<=1:hi*=2
    if hi>cap:hi=cap
    if ratio*step**hi<=1:return None
    lo=0
    while lo+1<hi:
        j=(lo+hi)//2
        if ratio*step**j>1:hi=j
        else:lo=j
    return m+hi*period,period

def gate(traces,limit=500):
    lower=[x for x in traces if x['sign']==1];upper=[x for x in traces if x['sign']==-1];assert lower and upper
    LA=[a for x in lower for a in x['anchors']];UA=[a for x in upper for a in x['anchors']]
    # Compare exact rates using a common exponent, never floating roots.
    rates=[]
    for sign,xx in ((1,lower),(-1,upper)):
        choices=[(a[2]**(110//a[3]),a[2],a[3],a[0],a[4]) for x in xx for a in x['anchors']]
        if choices:
            z=(max if sign==1 else min)(choices,key=lambda y:y[0]);rates.append(z)
            print('best rate',sign,'power',z[1],'period',z[2],'anchor',z[3],'root approx',float(z[1])**(1/z[2]),'source',z[4])
        for x in xx:
            if x.get('scans'):
                lo=max(z[1] for z in x['scans']);hi=min(z[2] for z in x['scans'])
                assert lo<=hi
                print('robust projection optimal rate bracket',x['source'],lo,hi,float(lo),float(hi))
    if len(rates)==2:print('rate separated:',rates[0][0]>=rates[1][0])
    if LA and UA:
        period=math.lcm(*(a[3] for a in LA+UA));assert period<=110
        cover={}
        for a in LA:
            for b in UA:
                z=permanent_pair(a,b)
                if z:
                    m,p=z
                    for residue in range(m%p,period,p):
                        M=m+(residue-m)%period
                        if residue not in cover or M<cover[residue][0]:cover[residue]=(M,a,b)
        if len(cover)==period:
            # The last uncovered length is max(first certified - period).
            M=max(z[0]-period for z in cover.values())+1
            print('PERMANENT STRICT from',M,'with',period,'residue witnesses')
            limit=min(limit,M-1)
        else:
            M=None;print('No complete permanent residue cover:',len(cover),'/',period)
    else:M=None;print('No paired anchors')
    def envelope(m,side,aa,sgn):
        vals=[x['finite'][m] for x in side if m in x['finite']]
        vals += [value(a,m) for a in aa if m>=a[0] and (m-a[0])%a[3]==0]
        return (max if sgn==1 else min)(vals) if vals else None
    first_gap=None;strict=0;worst=None
    for m in range(START,limit+1):
        l,u=envelope(m,lower,LA,1),envelope(m,upper,UA,-1)
        if l is None or u is None or l<=u:
            if first_gap is None:first_gap=m;print('first unseparated finite length',m,'ratio',None if l is None or u is None else float(l/u))
        else:
            strict+=1;rr=l/u
            if worst is None or rr<worst[0]:worst=rr,m
    print('finite strict',strict,'of',max(0,limit-START+1),'through',limit,'worst strict ratio',None if worst is None else (float(worst[0]),worst[1]))
    if M is not None and first_gap is None and limit>=M-1:print('ALL_LENGTH: equality 0..11; strict >=12 by short containment and gate');return True
    if M is not None:print('EVENTUAL_ONLY: finite gap remains or finite scan incomplete')
    else:print('INCONCLUSIVE: no all-length claim')
    return False

def selftest():
    assert group_census([1,2],3)==[1,2,3,3]
    assert run_census(6,3,3,2)==79
    a=(25,F(1),F(4),2,'a');b=(24,F(10),F(7),3,'b')
    z=permanent_pair(a,b);assert z is not None
    m,p=z;assert p==6 and value(a,m)>value(b,m) and (m-p<25 or (m-p<24) or value(a,m-p)<=value(b,m-p))
    assert permanent_pair((24,F(1),F(2),2,'a'),(24,F(1),F(8),3,'b')) is None
    print('cyclic scalar gate selftest PASS')

if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--grouped',action='append',default=[],help='path:cap,cap,...');p.add_argument('--tail',action='append',default=[]);p.add_argument('--onestep',action='append',default=[],help='path:sign:cap,cap,...');p.add_argument('--product',action='append',default=[],help='path:meter:sign');p.add_argument('--limit',type=int,default=300);a=p.parse_args();selftest()
    tr=[]
    for z in a.grouped:
        path,caps=z.rsplit(':',1);tr.append(read_cyclic(path,[int(c) for c in caps.split(',')]))
    for z in a.tail:tr.append(read_cyclic(z,parents=tr))
    for z in a.onestep:
        path,sign,caps=z.rsplit(':',2);tr.append(read_onestep(path,[int(c) for c in caps.split(',')],int(sign)))
    for z in a.product:
        path,t,sign=z.rsplit(':',2);tr.append(read_product(path,int(t),int(sign)))
    if tr and all('hazard' in x for x in tr):
        print(tr);assert len({x['hazard'] for x in tr})==1
        if all(any(x['sign']==s and x['certified'] for x in tr) for s in (-1,1)):print('ALL_LENGTH via exact common hazard separator')
        else:print('INCONCLUSIVE hazard gate')
    elif tr:gate(tr,a.limit)

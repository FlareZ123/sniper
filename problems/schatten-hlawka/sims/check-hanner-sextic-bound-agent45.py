#!/usr/bin/env python3
"""Standalone exact replay: C6 <= 5/2, using Fraction, no solver."""
from fractions import Fraction as Q
from itertools import permutations
from functools import lru_cache
from pathlib import Path
import json
K=Q(5,2); SCALE=10**7
PART=(((0,1),(2,3)),((0,2),(1,3)),((0,3),(1,2)))
WHICH={edge:j for j,part in enumerate(PART) for edge in part}
ANISO=(
(('8.494295171','35.3864428032','35.3864428032','4.1931319783'),('0.85499144265','0.85499144265','1.2900171147')),
(('12.697352024','15.8939485905','65.9228401019','3.1207582978'),('0.7998024852','1.0511093488','1.1490881659')),
(('15.902900195','28.9603374594','41.9732066705','1.3748663629'),('0.8428119136','0.9454395581','1.2117485283')))

def norm_rows():
    rows=[]
    for t in (Q(4,5),Q(21,20),Q(1,2),Q(23,20)):
        a=(32-(1-t)**5)/(1+t**5);v=(a*t**5+2*(1-t)**5)/(2-t)**5
        rows.append(((a,a,v,a) if v>a else (a,a,a,v),(Q(1),)*3))
    for A,B in ANISO:
        a,b=tuple(map(Q,A)),tuple(map(Q,B))
        for p in permutations(range(4)):
            aa=[Q(0)]*4;bb=[Q(0)]*3
            for i in range(4):aa[p[i]]=a[i]
            for j,(i,k) in enumerate(((0,1),(0,2),(1,2))):
                bb[WHICH[tuple(sorted((p[i],p[k])))]]=b[j]
            row=tuple(aa),tuple(bb)
            if row not in rows:rows.append(row)
    assert len(rows)==64 and all(t>0 for row in rows for v in row for t in v)
    return tuple(rows)
ROWS=norm_rows()
# Explicit partition and ratio for each new row; no implicit relabeling or deduplication.
HANNER=[]
for n in range(1,8):
    r=Q(n,8);L=1+10*r*r+5*r**4;R=1+10/r**2+5/r**4
    for j in range(3):
        beta=[Q(1)]*3;beta[j]=(L+R)/32
        HANNER.append((j,L,R,tuple(beta)))
BETA=tuple(bb for _,bb in ROWS)+tuple(bb for _,_,_,bb in HANNER)
assert len(BETA)==85

def target(s):return 2-(1-s)/K
@lru_cache(None)
def profile(pt):
    s,a,b=pt;c=1-a-b;l=(a,b,c,s);T=1+s
    assert Q(1,3)<=s<=Q(1,2) and s>=a>=b>=c>=0
    d=((s+c,s+b,b+c),(s+c,a+c,a+s),(a+b,s+b,a+s),(a+b,a+c,b+c))
    assert all(t>0 for row in d for t in row)
    wr=tuple(Q(51,50)*(T-t)+Q(49,50)*t**6/(T-t)**5 for t in l)
    h=lambda i,j:((l[i]+l[j])**6+(l[i]-l[j])**6)/32
    ur=tuple(sum(a*t**6 for a,t in zip(aa,l)) for aa,bb in ROWS)+tuple(L*h(*PART[j][0])+R*h(*PART[j][1]) for j,L,R,_ in HANNER)
    caps=((a+b,s+c),(a+c,s+b),(b+c,s+a))
    return d,wr,ur,caps

def decode(sup):
    out=[];coef=[Q(0)]*3;const=Q(0)
    for row in sup:
        assert all(type(x) is int and x>=0 for x in row)
        k,i,*a,w=row;w=Q(w,SCALE);assert w>0
        if k==0:
            assert len(a)==1 and i<3 and a[0]<2;coef[i]+=w;out.append((k,i,a[0],w))
        else:
            assert k in (1,2) and len(a)==3 and i<(len(BETA) if k==1 else 4)
            t=tuple(Q(x,SCALE) for x in a);beta=BETA[i] if k==1 else (Q(1),)*3
            for j in range(3):coef[j]+=6*w*beta[j]*t[j]**5
            if k==1:const+=5*w*sum(beta[j]*t[j]**6 for j in range(3))
            out.append((k,i,t,w))
    q=min(coef);assert q>0
    return tuple(out),q,const

@lru_cache(None)
def margin(sup,pt):
    terms,q,const=sup;d,wr,ur,caps=profile(pt);v=q*target(pt[0])-const
    for k,i,t,w in terms:
        if k==0:v-=w*caps[i][t]
        elif k==1:v-=w*ur[i]
        else:v-=w*(wr[i]+5*sum(t[j]**6*d[i][j] for j in range(3)))
    return v

def main():
    data=json.loads(Path(__file__).with_name('hanner-sextic-bound-supports-agent45.json').read_text())
    supports=tuple(map(decode,data));assert len(supports)==44
    initial=((Q(1,3),Q(1,3),Q(1,3)),(Q(1,2),Q(1,3),Q(1,3)),(Q(1,2),Q(1,2),Q(1,4)),(Q(1,2),Q(1,2),Q(1,2)))
    stack=[(initial,0)];nodes=leaves=maxdepth=0
    while stack:
        v,dep=stack.pop();nodes+=1;maxdepth=max(maxdepth,dep)
        if any(all(margin(s,x)>=0 for x in v) for s in supports):leaves+=1;continue
        assert dep<32,'Uncertified cell'
        i,j=max(((i,j) for i in range(4) for j in range(i+1,4)),key=lambda ij:sum((v[ij[0]][d]-v[ij[1]][d])**2 for d in range(3)))
        m=tuple((a+b)/2 for a,b in zip(v[i],v[j]));a,b=list(v),list(v);a[i]=m;b[j]=m
        stack.extend(((tuple(a),dep+1),(tuple(b),dep+1)))
    assert nodes==2*leaves-1
    assert Q(816,25)+Q(784,25)*Q(1,2)**6<=target(Q(1,2))**6
    assert Q(816,25)+Q(784,25)==target(Q(1))**6
    # The previously strict abstract profile violates the n=4, partition AS|BC Hanner row.
    a=s=Q(45676,100000);b=c=Q(27162,100000);x=y=Q(64577,100000);z=Q(49773,100000)
    r=Q(1,2);L=1+10*r*r+5*r**4;R=1+10/r**2+5/r**4
    gap=x**6+y**6+(L+R)*z**6/32-L*(a**6+s**6)-R*(b**6+c**6)
    assert gap==Q(19415851302140292082708009270629,512000000000000000000000000000000)>0
    print('PASS: C6 <=',K,';',len(supports),'rational supports;',nodes,'nodes;',leaves,'tetrahedra; maximum depth',maxdepth)
    print('Exact exclusion gap for the old witness:',gap)
if __name__=='__main__':main()

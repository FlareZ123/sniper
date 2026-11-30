#!/usr/bin/env python3
"""Independent port-skeleton certificate for MOP and chordal omega<=3."""
from itertools import product
from collections import Counter

MOP='''
0 .00.00.00.0..0.. .0..0..........0
1 .0.100.0..0.10.1 .1..10.........1
1 .11110.01..11011 .1..100..0.....1
1 .11110.0....1011 ....100..0.1....
1 .1.110.01..110.1 .1...00..0....1.
1 .1.110.0....10.1 .....00..01.....
2 .....0.......... .2..201..1.....2
2 .....0.......... .....01..12.....
1 .01100.0....1001 ....10.....1....
0 .0.000.0....00.0 ..........0.....
2 .....0.......... ....201..1.2....
1 ....00.0........ ......0...1.....
1 .0...0.......0.. .........01.....
1 ....00.0........ .1..1.0........1
1 ....00.0........ .1....0.......1.
1 .11110.01.011011 .1..1.0..0.....1
1 .11110.0....1001 ....1.0..0.1....
0 .00100.0....0001 ....0......0....
0 .0.000.00..010.1 .0............0.
1 .0...0.......0.. ....1....0.1....
1 ....00.0........ ....1.0....1....
1 .0...0.......0.. .1.......0....1.
2 .....0.......... .2...01..1....2.
1 .0.100.01..010.1 .1...0........1.
1 .0...0.......0.. .1..1....0.....1
1 .0.100.0....10.0 .....0....1.....
1 .1.110.01..010.1 .1....0..0....1.
1 .1.110.0....10.0 ......0..01.....
'''
CHORDAL='''
.dd.ddddddd..d.. .b..bbb..bbb..bb
.....e.......... .....cb..ba.....
.ccccccccccccccc .....cc..cc.....
....dddd........ .....cc..bb.....
.d...d...d...d.. .....cb..cb.....
.d..dddd.ddc.dcc .b..bcb..bbb..bb
.c..cddd.dcc.dcc .....cc..cb.....
.d..dddd.ddc.ddc ....bcb..bbb....
.c..cccc.ccc.ccc .....dc..cc.....
.d..dddd.ddd.dcc .b...cb..bb...b.
.cc.ccccccc.ccc. ....ccc..ccc....
.ccccccccccc.c.. .c...cc..cc...c.
'''
S=list(product(range(4),repeat=2))

def decode(data,relax):
    profiles=[]
    for row in data.strip().splitlines():
        if relax:
            i,p=row.split();fi=fp=lambda c:ord(c)-ord('c')
        else:
            d,i,p=row.split();fi=lambda c:-int(c);fp=lambda c:int(d)-int(c)
        assert len(i)==len(p)==16
        profiles.append(({st:fi(c)for st,c in zip(S,i)if c!='.'}, {st:fp(c)for st,c in zip(S,p)if c!='.'}))
    return profiles

# Boundaries and genuinely new edges. No operation-specific transition formula.
OPS={
 'T':((0,1),(1,2),(0,2),[(0,2)]),
 'P':((0,1),(0,1),(0,1),[]),
 'L':((0,1),(0,2),(0,1),[]),
 'R':((0,1),(1,2),(0,1),[]),
}

def weaken(st,pack,relax):
    if not relax:return [st]
    if not pack:return list(product(*[(2,3)if x==3 else (x,)for x in st]))
    return [s for s in S if abs(s[0]-s[1])<=1 and all((a==0)==(b==0) and b<=a for a,b in zip(st,s)) and all(a!=0 or s[1-i]==1 for i,a in enumerate(s))]

def add(B,k,v): B[k]=max(v,B.get(k,v))

def labels(st):
    return [{0:(False,False,False),1:(True,True,True),2:(False,True,False),3:(False,True,True)}[a]for a in st]

def label(s,p,o):return 1 if s else (0 if not p else (3 if o else 2))

def base(relax):
    I={};P={}
    for st in product(range(3),repeat=2):
        if st==(0,0):continue
        val=tuple(3 if a==2 and st[1-i]==1 else a for i,a in enumerate(st))
        for w in weaken(val,False,relax):I[w]=0
    for st in [(0,1),(1,0),(3,3)]:
        for w in weaken(st,True,relax):P[w]=0
    return I,P

def transitions(op,relax):
    L,R,O,E=OPS[op];V=set(L+R);F=V-set(O);J=set(L)&set(R)
    d={(a,b):0 if a==b else 100 for a,b in product(V,repeat=2)}
    for a,b in [L,R]+E:d[a,b]=d[b,a]=1
    for k in V:
        for a,b in product(V,repeat=2):d[a,b]=min(d[a,b],d[a,k]+d[k,b])
    out=[[],[]]
    for l,r in product(S,repeat=2):
        # Isolation: glue labelled vertices, then observe only genuinely new edges.
        lab={};ok=True
        for v,(s,p,o)in list(zip(L,labels(l)))+list(zip(R,labels(r))):
            if v in lab:
                x,y,z=lab[v]
                if (s,p)!=(x,y):ok=False;break
                o=o or z
            lab[v]=(s,p,o)
        if ok:
            for a,b in E:
                s,p,o=lab[a];t,q,z=lab[b]
                if not (p or q):ok=False;break
                lab[a]=(s,p,o or t);lab[b]=(t,q,z or s)
            if ok and all(not lab[v][1]or lab[v][2]for v in F):
                st=tuple(label(*lab[v])for v in O);delta=-sum(lab[v][0]for v in F)
                out[0].extend((l,r,k,delta)for k in weaken(st,False,relax))
        # Packing: compute cross distances from all pairs of skeleton ports.
        a=dict(zip(L,l));b=dict(zip(R,r))
        def valid(st):return abs(st[0]-st[1])<=1 and all(x!=0 or st[1-i]==1 for i,x in enumerate(st))
        if not valid(l)or not valid(r):continue
        if any((a[v]==0)!=(b[v]==0)for v in J):continue
        shared=any(a[v]==0 for v in J)
        if not shared and any(x+d[i,j]+y<3 for i,x in a.items()for j,y in b.items()):continue
        st=tuple(min([3]+[x+d[v,i]for i,x in list(a.items())+list(b.items())])for v in O)
        delta=sum(any(q==v and x==0 for q,x in list(a.items())+list(b.items()))for v in F)
        out[1].extend((l,r,k,delta)for k in weaken(st,True,relax))
    return out

def merge(L,R,T):
    B=[{},{}]
    for i in range(2):
        for l,r,k,c in T[i]:
            if l in L[i] and r in R[i]:add(B[i],k,L[i][l]+R[i][r]+c)
    return B

def shift(A,B):
    if any(not a.keys()<=b.keys()for a,b in zip(A,B)):return None
    lo=max(A[0][k]-B[0][k]for k in A[0]);hi=min(B[1][k]-A[1][k]for k in A[1]);return lo if lo<=hi else None

def margin(A):
    return max(x-st.count(1)for st,x in A[0].items()if 2 not in st)+max(x+st.count(0)for st,x in A[1].items())

def check(data,relax,ops):
    A=decode(data,relax);assert any(shift(a,base(relax))is not None for a in A)
    M=[margin(a)for a in A];assert min(M)>=0
    print('profiles',len(A),'root margins',M)
    for op in ops:
        T=transitions(op,relax);H=Counter()
        for i,j in product(range(len(A)),repeat=2):
            B=merge(A[i],A[j],T);ans=[(h,s)for h,a in enumerate(A)if (s:=shift(a,B))is not None]
            assert ans,(op,i,j);H[ans[0][1]]+=1
        print(op,len(A)**2,'merges PASS',sorted(H.items()))

if __name__=='__main__':
    check(MOP,False,['T']);check(CHORDAL,True,['T','P','L','R'])

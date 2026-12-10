#!/usr/bin/env python3
"""Complete m=63 gate, using exact integer label equations and compression."""
from Qfull108 import *
import sympy as sp

def equalities(lp,nx):
    n=lp.n;rows=[];i=0
    while i+1<len(lp.A):
        if lp.b[i]==-lp.b[i+1] and lp.A[i]==[-v for v in lp.A[i+1]]:
            rows.append(lp.A[i]+[lp.b[i]]);i+=2
        else:i+=1
    A,piv=sp.Matrix(rows).rref();eq=[]
    for i in range(A.rows):
        if any(A[i,j] for j in range(nx)):continue
        rr=[A[i,j] for j in range(nx,n+1)]
        if not any(rr):continue
        den=lcm(*(int(x.q) for x in rr));rr=[int(x*den) for x in rr];d=gcd(*rr) or 1
        eq.append([x//d for x in rr])
    return eq

def integer_gate(eq):
    if not eq:return False,'no equations'
    n=len(eq[0])-1;bounds=[(1,2)]*n
    while True:
        changed=False
        for row in eq:
            a=row[:-1];b=row[-1]-sum(x*lo for x,(lo,hi) in zip(a,bounds));cs=[x for x,(lo,hi) in zip(a,bounds) if lo<hi and x];d=gcd(*cs) if cs else 0
            if (not d and b) or (d and b%d):return True,'gcd'
            low=sum(min(0,x) for x in cs);high=sum(max(0,x) for x in cs)
            if not low<=b<=high:return True,'range'
            for i,(x,(lo,hi)) in enumerate(zip(a,bounds)):
                if lo==hi or not x:continue
                otherlow=low-min(0,x);otherhigh=high-max(0,x)
                ok0=otherlow<=b<=otherhigh;ok1=otherlow<=b-x<=otherhigh
                if not ok0 and not ok1:return True,'unit-range'
                if not ok0:bounds[i]=(2,2);changed=True;break
                if not ok1:bounds[i]=(1,1);changed=True;break
            if changed:break
        if not changed:break
    for p in (2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97):
        A=[]
        for row in eq:
            r=[x%p for x,(lo,hi) in zip(row[:-1],bounds) if lo<hi]
            b=(row[-1]-sum(x*lo for x,(lo,hi) in zip(row[:-1],bounds)))%p;A.append(r+[b])
        nc=len(A[0])-1;row=0
        for col in range(nc):
            k=next((k for k in range(row,len(A)) if A[k][col]),None)
            if k is None:continue
            A[row],A[k]=A[k],A[row];inv=pow(A[row][col],-1,p);A[row]=[x*inv%p for x in A[row]]
            for i in range(row+1,len(A)):
                x=A[i][col]
                if x:A[i]=[(a-x*b)%p for a,b in zip(A[i],A[row])]
            row+=1
            if row==len(A):break
        if any(not any(r[:-1]) and r[-1] for r in A):return True,'mod '+str(p)
    for row in eq:
        target=row[-1]-sum(x*lo for x,(lo,hi) in zip(row[:-1],bounds))
        cs=[x for x,(lo,hi) in zip(row[:-1],bounds) if lo<hi and x]
        if len(cs)>24:continue
        sums={0}
        for x in cs:
            sums|={v+x for v in sums}
            if len(sums)>200000:break
        else:
            if target not in sums:return True,'subset sum'
    return False,'retained'

def trans(A):return [list(c) for c in zip(*A)]

def double_mask_gate(g,ms,S):
    if any(g) or len(ms)!=10 or any(len(ns)!=2 for ns in ms):return None
    C=[[int(x in ns) for ns in ms] for x in range(10)]
    B=[[int(x//2==i) for x in range(10)] for i in range(5)]
    R=add(S,sm(-1,mm(B,sm(F(1,3),trans(B)))))
    groups=[tuple(sorted({x//2 for x in ns})) for ns in ms];gs=sorted(set(groups))
    if len(gs)!=5 or any(len(a)!=2 for a in gs):return None
    B2=[[int(a==b) for b in groups] for a in gs]
    M=[[int(i in a) for a in gs] for i in range(5)]
    Mi=invert(M)
    if Mi is None:return None
    T=sm(9,mm(mm(Mi,R),trans(Mi)))
    if not positive_definite(T):return ['T not SPD']
    D0=add([[F(3)*int(x==y) for y in range(10)] for x in range(10)],sm(F(-1,3),mm(trans(C),C)))
    H=add(D0,sm(-1,mm(mm(trans(B2),invert(T)),B2)))
    # Any actual unknown adjacency and Schur correction are entrywise nonnegative.
    # Therefore H must be nonnegative on every nonnegative vector.
    for x in range(10):
        if H[x][x]<0:return [x,str(H[x][x])]
    for x,y in combinations(range(10),2):
        v=H[x][x]+2*H[x][y]+H[y][y]
        if v<0:return [x,y,str(H[x][x]),str(H[x][y]),str(H[y][y]),str(v)]
    return None

def main(rows=None,cert_output=None):
    if rows is None:
        from Wlp108 import main as generate
        rows=generate()
    m=63;S,PP,VP=data((1,)*5,m);st=Counter();log=[];unresolved=[]
    for k,(mm0,g,c,reason) in enumerate(rows):
        if mm0!=m:continue
        st['W']+=1
        tag,cert,cuts=find_mask_relax(m,g,S)
        if tag in ('cert','entrywise'):
            st['mask_'+tag]+=1;log.append([k,'mask_'+tag,cuts,cert]);continue
        ms,stat=discrete(m,g,S,cuts,limit=500000)
        if ms is None:unresolved.append([k,None]);continue
        if not ms:st['discrete_empty']+=1;continue
        st['W_nonempty']+=1;st['raw_masks']+=len(ms)
        autos=list(automorphisms(g));ms=sorted({canonical(a,autos) for a in ms})
        st['orbits']+=len(ms)
        for ns in ms:
            lp=make_full(m,g,ns,S,PP,VP)
            if lp is None:st['local']+=1;continue
            r=lp.solve()
            if r.status==2:
                cert=lp.farkas()
                if cert:
                    st['harmonic_cert']+=1;log.append([k,'harmonic_cert',ns,cert]);continue
            lp,xp,ei=gram_system(m,g,ns,S,PP,VP)
            if lp is None:st['gram_local']+=1;continue
            r=lp.solve()
            if r.status==2:
                cert=lp.farkas()
                if cert:
                    st['gram_cert']+=1;log.append([k,'gram_cert',ns,cert]);continue
            ok,why=integer_gate(equalities(lp,len(xp)))
            if ok:st['integer_'+why]+=1;log.append([k,'integer_'+why,ns]);continue
            witness=double_mask_gate(g,ns,S)
            if witness is not None:
                st['double_compression']+=1;log.append([k,'double_compression',ns,witness]);continue
            unresolved.append([k,ns])
        print(k,dict(st),flush=True)
    print('m=63 final',dict(st),'unresolved',unresolved)
    if cert_output:
        with open(cert_output,'w') as f:json.dump(log,f,separators=(',',':'))
    assert st['W']==22 and not unresolved, 'incomplete replay; do not claim exclusion'
    return st

if __name__=='__main__':
    import sys
    main(rows=json.load(open(sys.argv[1])) if len(sys.argv)>1 else None,
         cert_output=sys.argv[2] if len(sys.argv)>2 else None)

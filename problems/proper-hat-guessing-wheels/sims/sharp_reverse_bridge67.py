#!/usr/bin/env python3
"""Reverse consecutive-factor tight bridge, odd a=b+1 >=7."""
from twice_prime67 import templates
from sharp_multitrack67 import widths,get_perm
from sharp_prime67 import inverse,conjugate
from sharp_tight_bridge67 import cols,complement,cap

def reverse_bridge(a,F,O):
    assert a>=7 and a%2==1
    b=a-1;s=a*b//2;m=2*s;q=4*s;w=a*a;d=b*b;e=d-2;rp=w+2
    H=(a+1)//2;R=b//2
    rounds=list(range(b-1))+[0,0];assert len(rounds)==a
    edges=[];inc=[[] for _ in range(b)]
    actual=[];source_pairs=[O[d][2*j:2*j+2] for j in range(m)]
    own={}
    for r,z in enumerate(rounds):
        match=[(b-1,z)]+[((z+j)%(b-1),(z-j)%(b-1)) for j in range(1,R)]
        assert sorted(c for x in match for c in x)==list(range(b))
        edges.extend(match)
        for i,E in enumerate(match):
            prev=match[(i-1)%R];actual.append([source_pairs[c+b*r] for c in prev])
            for c in E:inc[c].append(r*R+i)
            for c in prev:own[c,r]=r*R+i
    assert len(edges)==s
    order=[]
    for bit in (0,1):order.extend([[p[bit] for p in pair] for pair in actual])
    assert sorted(x for p in order for x in p)==list(range(q))
    Ap=[0]*q
    def sides(E,j):
        j%=s
        return any((j+k)%s in E for k in range(1,H+1)),any((j-k)%s in E for k in range(1,H+1))
    def allowed(E,j,bit):
        f,back=sides(E,j)
        return (bit==0 or f) and (bit==1 or back)
    for c in range(b):
        IC=set(inc[c])
        for r in range(a):
            j0=own[c,r];x0,x1=source_pairs[c+b*r]
            assert j0 not in IC
            if j0%R>=inc[c][r]%R: offsets=range(2,a,2)
            else: offsets=range(1,a-1,2)
            I0={inc[c][(r+k)%a] for k in offsets};E0={j0}|I0;E1=IC-I0
            assert len(E0)==len(E1)==H and not E0&E1
            for E in (E0,E1):
                Es=sorted(E);assert max((Es[(i+1)%H]-Es[i])%s for i in range(H))<=2*H
            for j,(z0,z1) in enumerate(order):
                t=j%s
                if t in IC:
                    assert (t in E0)!=(t in E1)
                    bit=1 if edges[t][0]==c else 0
                    E=E1 if t in E0 else E0;x=x1 if t in E0 else x0
                    assert all(sides(E,j)),(a,c,r,t,E)
                    Ap[x]|=1<<(z0,z1)[bit]
                elif t==j0:
                    assert all(sides(E1,j))
                    own_label=x0 if j<s else x1
                    z=z1 if z0==own_label else z0
                    Ap[x1]|=1<<z
                else:
                    assert t not in E0 and t not in E1
                    bits=[bit for bit in (0,1) if allowed(E0,j,bit) and allowed(E1,j,1-bit)]
                    assert bits,(a,c,r,t,E0,E1)
                    bit=bits[0];Ap[x0]|=1<<(z0,z1)[bit];Ap[x1]|=1<<(z0,z1)[1-bit]
    B=complement(Ap)
    assert all(x.bit_count()==e and not x>>i&1 for i,x in enumerate(Ap))
    assert all(x.bit_count()==w for x in B) and all(x.bit_count()==w for x in cols(B))
    assert all((x&y).bit_count()==s for x in F[d] for y in cols(B))
    p=[0]*q
    for x,y in zip(O[rp],[z for pair in order for z in pair]):p[x]=y
    assert max((x&y).bit_count() for x in Ap for y in conjugate(F[rp],p))<=s
    ip=inverse(p);return conjugate(cols(B),ip),ip

def chain(a):
    assert a>=7 and a%2==1
    s=a*(a-1)//2;q=4*s;F,O=templates(2*s);W=widths(s);L=[F[W[0]]];perm=list(range(q));i=0
    while i<len(W)-1:
        r,t=W[i:i+2]
        if r==a*a+2 and t==a*a and i+2<len(W) and q-1-W[i+2]==(a-1)**2:
            A,p=reverse_bridge(a,F,O);L.append(conjugate(A,perm));perm=[perm[x] for x in p]
            L.append(conjugate(F[W[i+2]],perm));i+=2;continue
        p=get_perm(s,r,q-1-t,O);perm=[perm[x] for x in p];L.append(conjugate(F[t],perm));i+=1
    pi=[0]*q;r=2*s
    for j in range(2*s):
        for b in (0,1):pi[O[r][2*j+b]]=O[r][2*((j+b*s)%(2*s))+b]
    ip=inverse(perm);pi_actual=[perm[pi[ip[x]]] for x in range(q)]
    R=[conjugate(A,pi_actual) for A in L]
    for C in (L,R):
        for w,A in zip(W,C):
            assert all(m.bit_count()==w and not m>>i&1 for i,m in enumerate(A))
            assert all(m.bit_count()==w for m in cols(A))
        for A,B in zip(C,C[1:]):assert cap(A,complement(B))<=s
    assert all((x&y).bit_count()==s for x in L[-1] for y in R[-1])
    print('PASS reverse a=',a,'s=',s,'p_s=',2*len(W)+1,'widths',W,flush=True)
    return L,R
if __name__=='__main__':
    import sys
    for a in (list(map(int,sys.argv[1:])) or [7,9]):chain(a)

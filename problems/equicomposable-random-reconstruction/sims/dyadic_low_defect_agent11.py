#!/usr/bin/env python3
"""Diagnostic for unrestricted generic low-defect rigidity. Requires numpy.
Exact modular lower ranks; analytic proof supplies equality for witnesses.
"""
import itertools, random
import numpy as np
P=1009
def rank(A):
    A=np.array(A,dtype=np.int64)%P
    k=0
    for j in range(A.shape[1]):
        nz=np.flatnonzero(A[k:,j])
        if not len(nz): continue
        i=int(nz[0])+k
        A[[k,i]]=A[[i,k]]
        A[k]=A[k]*pow(int(A[k,j]),-1,P)%P
        A[k+1:]=(A[k+1:]-A[k+1:,j,None]*A[k])%P
        k+=1
        if k==len(A): break
    return k
def folded(k,q=1): return tuple([0,1]*k+[1,0]*k)*q
def dilate(F,a): return tuple(v for v in F for _ in range(a))
def pencil(F,y=2):
    m=len(F); c=np.array(F)-np.roll(F,1)
    i,j=np.indices((m,m))
    return (1-y)*np.diag(F)-c[(i-j)%m]*np.where(i>=j,1,y)
def full(F):
    n=len(F); d=n//2-1; f=np.array(F,dtype=np.int64)
    B=np.zeros((2*n-1,d),dtype=np.int64)
    for j in range(1,d+1):
        H=np.zeros(n,dtype=np.int64); H[j]=H[n-1-j]=1
        B[:,j-1]=np.convolve(np.ones(n,dtype=np.int64),f*H)-np.convolve(f,H)
    return B
def profiles(m):
    for half in itertools.product((0,1,-1),repeat=m//2-1):
        if not any(half) or next(v for v in half if v)!=1: continue
        F=(0,)+half+half[::-1]+(0,)
        if F[:m//2]!=F[m//2:]: yield F
def folded_dilation(F):
    m=len(F)
    a=next((i for i,v in enumerate(F) if v),0)
    if not a or a&(a-1) or m%(4*a): return None
    B=dilate(folded(m//(4*a)),a)
    return a if all(F[i]==F[a]*B[i] for i in range(m)) else None
def main():
    rng=random.Random(20261205); count=0
    for m in (8,16,32,64,128):
        Fs=list(profiles(m)) if m<=16 else []
        if m>=32:
            for _ in range(120):
                alph=rng.choice([(0,1),(0,1,-1),(0,1,2,-2)])
                half=tuple(rng.choice(alph) for _ in range(m//2-1))
                F=(0,)+half+half[::-1]+(0,)
                if any(F) and F[:m//2]!=F[m//2:]: Fs.append(F)
        for j in range(m.bit_length()-2):
            a=2**j
            if m%(4*a)==0: Fs.append(dilate(folded(m//(4*a)),a))
        for F in Fs:
            g=rank(pencil(F,2))-m//2
            a=folded_dilation(F)
            if g*g<m//2 and a!=g:
                g=max(g,rank(pencil(F,3))-m//2,rank(pencil(F,7))-m//2)
                assert g*g>=m//2 or a==g
            if a is not None: assert g==a
            count+=1
    assert count==1472
    for a,k,q in [(1,4,8),(2,2,4),(2,4,4),(4,2,2),(4,4,2),(8,1,2),(8,2,1),(16,1,1)]:
        F=dilate(folded(k,q),a); n=len(F)
        E=(k+q+1)//2-1 if a==1 else (a//2)*(k+q-1)
        assert rank(full(F))==n//4+E
    for h in range(10,33):
        n=2**h; vals={}
        for j in range(h-1):
            a=2**j
            for i in range(h-j-1):
                k=2**i; q=n//(4*a*k)
                E=(k+q+1)//2-1 if a==1 else (a//2)*(k+q-1)
                vals.setdefault(E,set()).add((a,k,q))
        x=2**((h-2)//2 if h%2==0 else (h-3)//2)
        if h%2==0:
            expected=[(x-1,{(1,x,x)}),(5*x//4-1,{(1,x//2,2*x),(1,2*x,x//2)}),(3*x//2-1,{(2,x//2,x),(2,x,x//2)}),(2*x-2,{(4,x//2,x//2)})]
        else:
            expected=[(3*x//2-1,{(1,x,2*x),(1,2*x,x)}),(2*x-1,{(2,x,x)}),(9*x//4-1,{(1,x//2,4*x),(1,4*x,x//2)}),(5*x//2-1,{(2,x//2,2*x),(2,2*x,x//2)})]
        assert [(E,vals[E]) for E in sorted(vals)[:4]]==expected
        assert (expected[-1][0]**3)*(2**10)<27*n*n
    print("PASS 1472 generic profiles, eight full collision witness ranks, 23 exact low-rank spectrum tables")
if __name__=="__main__": main()

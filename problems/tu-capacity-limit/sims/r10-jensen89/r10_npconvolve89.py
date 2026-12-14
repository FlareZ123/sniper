"""Exact int64 polynomial convolution with reusable exponent plans.

This changes only aggregation of equal monomials in r10_npcheck89.
Products and sums stay in int64 under the same 45*||P||_1^2 bound.
Larger inputs use the original arbitrary-precision Python checker.
No floating-point arithmetic is used.
"""
import itertools as I
from functools import lru_cache
import numpy as np
from r10_poly89 import SCALE, check, der
from r10_npcheck89 import codes, packed, check_batch_psd

@lru_cache(maxsize=32)
def product_plan(n, left_bytes, right_bytes):
    left=np.frombuffer(left_bytes,dtype=np.int64)
    right=np.frombuffer(right_bytes,dtype=np.int64)
    co,lookup=codes(n)
    exponents=(left[:,None]+right[None,:]).ravel()
    indices=lookup[exponents] if lookup is not None else np.searchsorted(co,exponents)
    assert np.all(indices>=0) and np.all(co[indices]==exponents)
    order=np.argsort(indices,kind='stable')
    grouped=indices[order]
    starts=np.r_[0,np.flatnonzero(grouped[1:]!=grouped[:-1])+1]
    destinations=grouped[starts]
    assert len(exponents)<2**31 and len(co)<2**31
    return order.astype(np.int32),starts.astype(np.int32),destinations.astype(np.int32)

def addproduct(out,a,b,sign,n):
    if not len(a[0]) or not len(b[0]):return
    order,starts,destinations=product_plan(n,a[0].tobytes(),b[0].tobytes())
    values=(a[1][:,None]*b[1][None,:]).ravel()
    totals=np.add.reduceat(values[order],starts)
    # Each destination occurs once, so ordinary indexed addition suffices.
    assert len(destinations)==len(totals)
    out[destinations]+=sign*totals

def checknp_convolve(P,n):
    if any(c<0 for c in P.values()):return False,'negative coefficient'
    if P[0]!=SCALE:return False,'constant'
    if 45*sum(P.values())**2>=2**62:return check(P,n)
    co,_=codes(n);p=packed(P)
    g0=[der(P,i) for i in range(n)];g=[packed(q) for q in g0]
    M=np.zeros((len(co),n,n),dtype=np.int64)
    for i,j in I.combinations_with_replacement(range(n),2):
        out=np.zeros(len(co),dtype=np.int64)
        addproduct(out,g[i],g[j],1,n)
        addproduct(out,p,packed(der(g0[i],j)),-1,n)
        M[:,i,j]=M[:,j,i]=out
    M=M[np.any(M!=0,axis=(1,2))]
    if not check_batch_psd(M):return False,'matrix not PSD'
    return True,len(M)

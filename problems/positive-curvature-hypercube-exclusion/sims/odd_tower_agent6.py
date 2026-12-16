#!/usr/bin/env python3
"""Odd-degree Dickson tower: exact certificates without any enormous host enumeration."""
from complexity_agent6 import FastField, check_topology, witness
from spectrum_agent6 import poly_mul, poly_gcd
import random,sys


def compose(f,g):
    p=0
    for bit in bin(f)[2:]:p=poly_mul(p,g)^int(bit)
    return p


def field_for_tower(k):
    p=0b11
    for _ in range(k):p=compose(p,0b1010) # D3(T,1) = T^3+T
    m=3**k;assert p.bit_length()==m+1
    F=FastField.__new__(FastField);F.m=m;F.q=1<<m;F.p=p
    # Exact irreducibility check via Frobenius and gcd for all i <= m/2.
    a=2
    for i in range(1,m+1):
        a=F.mul(a,a)
        if i<=m//2:assert poly_gcd(a^2,p)==1
    assert a==2
    return F


def odd_tower(k,F=None):
    w=1;ops=[];zeros=[];consts=[(0,1)];prev=0;vals=[1] if F else None
    if F:
        t=[0]*(k+1);t[k]=2
        for i in range(k,0,-1):t[i-1]=F.mul(F.mul(t[i],t[i]),t[i])^t[i]
        assert t[0]==1
        for i in range(1,k+1):
            assert F.pow(t[i],1<<(3**i))==t[i]
            assert F.pow(t[i],1<<(3**(i-1)))!=t[i]
    def wire(value=None):
        nonlocal w
        i=w;w+=1
        if F:vals.append(value)
        return i
    def gate(op,i,j):
        z=wire((vals[i]^vals[j] if op=='+' else F.mul(vals[i],vals[j])) if F else None)
        ops.append((op,i,j,z));return z
    for i in range(1,k+1):
        x=wire(t[i] if F else None)
        u=gate('*',gate('*',x,x),x)
        zeros.append(gate('+',gate('+',u,x),prev));prev=x
    return (w,ops,consts,zeros),vals

if __name__=='__main__':
    if len(sys.argv)==1:
        for k in range(1,9):
            circ,_=odd_tower(k);G,d,n,e=check_topology(circ)
            assert (n,e)==(1884*k+22,3126*k+31)
            print(f'odd tower k={k} divisor={3**k} L={n}v/{e}e H={1+2*n+2*e}v/{2*n+5*e}e digest={d}',flush=True)
    else:
        k=int(sys.argv[1]);F=field_for_tower(k);circ,vals=odd_tower(k,F)
        witness(circ,vals,F,random.Random(12000+k))

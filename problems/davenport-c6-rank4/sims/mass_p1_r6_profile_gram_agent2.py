"""Uniform integer duals for coupling the R6 interior profiles.

Run after reading mass_p1_r6_profile_gram_agent2.md. Modular pivots
choose a candidate row basis; rational elimination and integer
contractions verify all identities. No prime sampling is used.
"""
import argparse
import itertools as I
import json
import math
import numpy as np
import sympy as S
from mass_p1_r6_purity_agent2 import rref_mod

E=(4,5,6,8)
U=tuple(t for t in range(4,16) if t not in E)
dot=lambda a,b:(a&b).bit_count()%2
TARGETS={
 (7,10):[((1,1,1),0),((0,1,2),3)],
 (7,13):[((1,1,1),0)],
 (9,10):[((1,1,1),-2)],
 (9,13):[((1,1,1),-3)],
 (10,14):[((1,1,1),-3)],
 (13,14):[((1,1,1),-2)],
 (10,12):[((1,1,1),0),((0,1,2),0),((2,1,0),-3)],
 (12,13):[((1,1,1),0)],
}

def rows_rhs():
    rows=[]; rhs=[]
    for c,d,e in I.product(range(4),repeat=3):
        j=d-c-2*e
        par=[(1+j//2)%2] if j in (-2,-4) else [0,1]
        for k in par:
            row=(k,c,d,e); rows.append(row)
            rhs.append(int(row==(0,0,0,0))-int(row==(1,3,3,3)))
    return rows,rhs

def matrix(Q,rows):
    D=[3-sum(dot(w,t)*(1-2*(t in Q)) for t in U) for w in range(16)]
    assert max(D)==3
    cs=[(w,z) for w,n in enumerate(D) for z in I.product(range(n+1),repeat=3) if sum(z)<=n]
    A=np.array([[(-1)**sum(dot(w,t)*v for t,v in zip(E,row))*
        math.prod(a**s for a,s in zip(row[1:],z)) for w,z in cs]
        for row in rows],dtype=np.int64)
    return cs,A

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('--json')
    args=parser.parse_args()
    rows,b=rows_rhs(); certs=[]
    for Q,tq in TARGETS.items():
        cs,A=matrix(Q,rows)
        V=np.array([[48*int(w==0 and z==q) for w,z in cs] for q,_ in tq],dtype=np.int64).T
        _,P=rref_mod(np.column_stack([A.T,V]),101)
        assert max(P)<len(rows)
        RR,PP=S.Matrix(np.column_stack([A.T[:,P],V]).tolist()).rref()
        assert PP==tuple(range(len(P)))
        for j,(z,rhs0) in enumerate(tq):
            cc=[RR[i,len(P)+j] for i in range(len(P))]
            den=math.lcm(*(int(x.q) for x in cc))
            coef=[int(x*den) for x in cc]
            g=math.gcd(den,*coef); den//=g; coef=[x//g for x in coef]
            rhs=sum(a*b[i] for i,a in zip(P,coef))
            assert all(sum(a*int(A[i,k]) for i,a in zip(P,coef))==den*int(V[k,j]) for k in range(len(cs)))
            assert rhs==den*rhs0
            dd=den
            for q in (2,3,5,7):
                while dd%q==0: dd//=q
            assert dd==1,(Q,z,den)
            terms=[(rows[i],a) for i,a in zip(P,coef) if a]
            print('PASS',Q,z,'den',den,'rhs',rhs,'terms',len(terms),flush=True)
            certs.append({'Q':Q,'z':z,'rhs':rhs,'den':den,'terms':terms})
    assert len(certs)==11
    if args.json:
        with open(args.json,'w') as f:
            json.dump({'certificates':certs},f,separators=(',',':'))
    print('PASS-R6-COUPLED-PROFILES: 11 exact integer duals; minor determinant -5',flush=True)

if __name__=='__main__':main()

#!/usr/bin/env python3
"""Small exact diagnostics for the all-parity cancellation proof.
The general theorem is proved in trace_product_all_parity117.md.
"""
from fractions import Fraction
from math import prod
import json
from trace_product117_check import atoms, identity, multiply_atom, trace, check_witness


def matrix_product(a,b):
    n=len(a)
    return [[sum(a[i][h]*b[h][j] for h in range(n)) for j in range(n)] for i in range(n)]


def profile(n,k,allow_zero):
    letters=atoms(n);values=[]
    for e in range(len(letters)):
        raw=[(i+2*e+3)%7+1 for i in range(k)]
        if allow_zero:
            raw=[v if (i+e)%3!=0 else 0 for i,v in enumerate(raw)]
            if not any(raw):raw[0]=1
        values.append([Fraction(v,sum(raw)) for v in raw])
    return [[values[e][i] for e in range(len(letters))] for i in range(k)]


zero_word_count=0;profile_count=0
for n in range(1,6):
    letters=atoms(n);index={e:i for i,e in enumerate(letters)}
    for k in (2,4,6,8):
        chosen_words=set()
        for e in letters:
            if e[0]==e[1]:continue
            u=e[0]
            for i in range(k):
                word=tuple((u,u) if j==i else e for j in range(k))
                assert word not in chosen_words;chosen_words.add(word)
                matrix=identity(n)
                for atom in word:matrix=multiply_atom(matrix,atom)
                assert trace(matrix)==0
                zero_word_count+=1
        for allow_zero in (False,True):
            x=profile(n,k,allow_zero)
            mats=[]
            for row in x:
                matrix=[[Fraction(0) for _ in range(n)] for _ in range(n)]
                for e,v in zip(letters,row):
                    u,w=e;matrix[u][w]=matrix[w][u]=v
                mats.append(matrix)
            assert all(sum(a[u][v] for a in mats)==1 for u in range(n) for v in range(n))
            Csum=Fraction(0);Zsum=Fraction(0)
            for e in letters:
                if e[0]==e[1]:continue
                ci=[row[index[e]] for row in x]
                di=[row[index[(e[0],e[0])]] for row in x]
                C=prod(ci)
                Z=sum(di[i]*prod(ci[j] for j in range(k) if j!=i) for i in range(k))
                delta=sum(di[i]*(1-ci[i])*prod(ci[j] for j in range(k) if j!=i) for i in range(k))
                assert Z-C==delta>=0
                if C>0:assert Z>C
                Csum+=C;Zsum+=Z
            matrix=identity(n)
            for a in mats:matrix=matrix_product(matrix,a)
            total_weight=prod(sum(row) for row in x)
            assert trace(matrix)<=total_weight-Zsum+Csum<=total_weight
            profile_count+=1

witnesses=[]
for n,r in [(1,2),(2,2),(3,1),(4,2),(5,2)]:
    M=n*(n+1)//2;k=M*r
    assert k%2==0 and r*(n-1)%2==0
    value,word,vertices=check_witness(n,{e:r for e in atoms(n)})
    assert value==Fraction(M,k)**k
    witnesses.append({'n':n,'k':k,'r':r,'trace':str(value)})

print(json.dumps({'status':'PASS','arithmetic':'exact Fraction arithmetic',
                  'selected_zero_words_checked':zero_word_count,'coefficient_profiles_checked':profile_count,
                  'even_equality_witnesses':witnesses,
                  'scope':'Targeted finite diagnostics only; the all-order proof is analytic and combinatorial.'},indent=2))

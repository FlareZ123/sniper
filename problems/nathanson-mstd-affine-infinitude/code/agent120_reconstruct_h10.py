"""Recover all primitive integer classes from exact rank-one field outputs."""
import collections, itertools, math, sys
from functools import reduce
from fractions import Fraction
import sympy as sp
P=65521
n=10
pairs=list(itertools.combinations_with_replacement(range(n),2))
base=[[0]*7 for _ in range(10)]
for i in range(3):base[2*i][i]=1;base[2*i+1][i]=-1
for i in range(6,10):base[i][i-3]=1
sets={}
for path in sys.argv[1:]:
    for line in open(path):
        if not line.startswith('CLASS '):continue
        left,raw=line.split(' residues ')
        mod=list(map(int,raw.split()));assert len(mod)==10 and len(set(mod))==10
        m={};rows=[]
        for i,j in pairs:
            x=(mod[i]+mod[j])%P
            v=[a+b for a,b in zip(base[i],base[j])]
            if x in m: rows.append([a-b for a,b in zip(v,m[x])])
            else: m[x]=v
        ns=sp.Matrix(rows).nullspace();assert len(ns)==1,(mod,len(ns))
        q=ns[0];den=math.lcm(*(int(v.q) for v in q));v=[int(x*den) for x in q]
        a=[sum(x*y for x,y in zip(row,v)) for row in base];a=sorted(x-min(a) for x in a);g=reduce(math.gcd,a);a=[x//g for x in a]
        a=min(tuple(a),tuple(a[-1]-x for x in reversed(a)))
        s=len({x+y for x in a for y in a});d=len({x-y for x in a for y in a});assert len(a)==len(set(a))==10 and s>d
        words=left.split();assert (s,d)==(int(words[3]),int(words[5])),(a,left,s,d)
        sets[a]=(s,d)
for a,(s,d) in sorted(sets.items(),key=lambda z:(z[0][-1],z[0])):print(','.join(map(str,a)),s,d)
print('TOTAL',len(sets),'SPANS',dict(sorted(collections.Counter(a[-1] for a in sets).items())),file=sys.stderr)

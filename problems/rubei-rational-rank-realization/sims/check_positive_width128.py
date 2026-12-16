#!/usr/bin/env python3
"""Independent exact check of the displayed 6x6 positive-width witness.

Agent128. This checker transcribes the literal box and radical display rather
than importing the author's checker. It is finite supporting evidence, not a
formal proof of rational nonexistence or the analytic density companion.
"""
from fractions import Fraction as F
from collections import Counter
import json

class K:
    # Exact Q[sqrt(10)] represented as a+b*sqrt(10).
    def __init__(self,a=0,b=0): self.a,self.b=F(a),F(b)
    @staticmethod
    def co(x): return x if isinstance(x,K) else K(x)
    def __add__(self,x):
        x=K.co(x); return K(self.a+x.a,self.b+x.b)
    __radd__=__add__
    def __neg__(self): return K(-self.a,-self.b)
    def __sub__(self,x): return self+-K.co(x)
    def __rsub__(self,x): return K.co(x)+-self
    def __mul__(self,x):
        x=K.co(x); return K(self.a*x.a+10*self.b*x.b,self.a*x.b+self.b*x.a)
    __rmul__=__mul__
    def inv(self):
        d=self.a*self.a-10*self.b*self.b
        assert d != 0
        return K(self.a/d,-self.b/d)
    def __truediv__(self,x): return self*K.co(x).inv()
    def __rtruediv__(self,x): return K.co(x)*self.inv()
    def __eq__(self,x):
        x=K.co(x); return self.a==x.a and self.b==x.b
    def __bool__(self): return bool(self.a or self.b)
    def interval(self):
        lo,hi=F(79,25),F(317,100)
        z=[self.a+self.b*lo,self.a+self.b*hi]
        return min(z),max(z)

def rank(mat):
    a=[[K.co(x) for x in row] for row in mat]
    k=0
    for j in range(len(a[0])):
        p=next((i for i in range(k,len(a)) if a[i][j]),None)
        if p is None: continue
        a[k],a[p]=a[p],a[k]
        d=a[k][j]
        a[k]=[x/d for x in a[k]]
        for i in range(k+1,len(a)):
            d=a[i][j]
            a[i]=[x-d*y for x,y in zip(a[i],a[k])]
        k+=1
    return k

eps=F(1,1000)
def plus(a): a=F(a); return (a,a+eps)
def minus(a): a=F(a); return (a-eps,a)
wide=(-100,100)
box=[
 [(F(79,100),F(4,5)),minus(1),plus(1),minus(1),plus(1),plus(1)],
 [plus(1),minus(1),plus(-1),wide,wide,wide],
 [plus(1),wide,minus(1),plus(-1),wide,wide],
 [plus(1),wide,wide,minus(-4),minus(4),wide],
 [plus(1),wide,wide,wide,minus(-4),minus(4)],
 [minus(1),plus(F(8,7)),wide,wide,wide,minus(F(-8,7))],
]
widths=Counter(str(F(hi)-F(lo)) for row in box for lo,hi in row)
assert widths=={'1/1000':20,'1/100':1,'200':15}
s=K(0,1)
display=[
 [s/4,1,1,1,1,1],
 [1,1,-1,(-29-8*s)/3,5+2*s,(-23-4*s)/9],
 [1,(29-8*s)/3,1,-1,(1+2*s)/3,(5+4*s)/27],
 [1,-100+32*s,-12+4*s,-4,4,(-52+16*s)/9],
 [1,52-16*s,(20-4*s)/3,(52+16*s)/9,-4,4],
 [1,F(8,7),(-8+4*s)/21,F(-40,9)-F(64,63)*s,(16+8*s)/7,F(-8,7)],
]
display=[[K.co(x) for x in row] for row in display]
assert F(79,25)**2<10<F(317,100)**2

def path_completion(t):
    A=[F(1),F(1),F(-4),F(-4),F(-8,7)]
    d=[K(a)-1/t for a in A]
    c=[K(-a)-1/t for a in A]
    beta=[K(1)]
    for i in range(4): beta.append(beta[-1]*c[i]/d[i])
    alpha=[d[i]/beta[i] for i in range(5)]
    m=[[t]+[K(1)]*5]
    m += [[K(1)]+[1/t+alpha[i]*beta[j] for j in range(5)] for i in range(5)]
    return m,alpha,beta,c

real,alpha,beta,c=path_completion(s/4)
assert real==display
assert alpha[4]*beta[0]==c[4]
assert rank(display)==2
for i in range(6):
    for j in range(6):
        lo,hi=display[i][j].interval()
        assert box[i][j][0]<=lo<=hi<=box[i][j][1],(i,j,lo,hi)

rational,_,_,_=path_completion(K(F(79,100)))
rational[5][1]=K(F(8,7))
assert all(x.b==0 for row in rational for x in row)
assert rank(rational)==3
assert all(box[i][j][0]<=rational[i][j].a<=box[i][j][1] for i in range(6) for j in range(6))

# The four exact subtraction bounds printed in equation (6).
z=lambda s:F(s)
bounds=[
 z('.99')*z('.19')*z('4.1')**2*z('1.9')-z('1.01')*z('1.9')*z('2.3')**2*z('.11'),
 z('.99')*z('1.7')**2*z('2.1')**2-z('1.01')*z('.22')**2*z('4.3')**2,
 z('.99')*z('1.7')**2*z('2.1')**2-z('1.01')*z('.22')*z('4.3')**2*2,
 z('.99')*z('1.7')*z('2.1')**2*z('.07')-z('1.01')*z('.22')**2*z('4.3')*2,
]
assert bounds==[F(24455299,5000000),F(146419823,12500000),F(880099,200000),F(991397,10000000)]
assert min(bounds)>F(1,20)
assert min(z('.79')*z('.19')**2*z('4.1')*z('1.9'),
 z('.79')*z('1.7')**2*z('2.1')*z('.07'),
 z('.99')*z('.19')**2*z('4.1')*z('1.9'),
 z('.99')*z('.19')**2*z('4.1')**2)>F(1,20)

print(json.dumps({'literal_box_widths':dict(widths),
 'radical_display_equals_path_completion':True,'real_witness_exact_rank':rank(display),
 'real_witness_literal_membership':True,'rational_witness_exact_rank':rank(rational),
 'rational_witness_literal_membership':True,
 'four_printed_coefficient_lower_bounds':[str(x) for x in bounds],
 'all_four_above_one_twentieth':True},indent=2))

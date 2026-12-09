"""Independent exact arithmetic for Agent25's finite analytic inequalities.

This verifies 23 scalar cases and derives the ten high-leaf prefix values.
It is not a census of universal words and is not needed for the n>=10000
Director theorem.  Analytical helper work under Agent6, 2026-12-04.
"""
from fractions import Fraction as F
from itertools import combinations

N=495
rows=[]
for b in range(5,28):
    r=b-2
    db=F((b-1)**2-b+4,2)
    ub=F((b-1)**2+2*b)+F(b+1,2)
    small_margin=F((b+1)*(3*b-13),8)-F((b+1),2*N)*db-db*db/F(2*N*N)-ub/N
    high_margin=F((b-1)*N,2)-(b*b-b+2)
    den=F(N*(4*b-14),8)-b-F(1,2)
    eb=F((b-1)*(2*b-1),2)/den
    low_margin=r*(1-eb)*N-((b-1)**2+1)
    final_margin=F(b-4,3)-(r+F(2,3))*eb-F(2*b+r*r,3*N)
    assert small_margin>0 and high_margin>0 and 0<eb<1 and low_margin>0 and final_margin>0
    rows.append((b,small_margin,final_margin))
print('PASS: all 23 b=5,...,27 rational cases at N=495')
print('minimum small-x margin:',min(rows,key=lambda x:x[1])[:2])
print('minimum final-contradiction margin:',[(b,str(z)) for b,_,z in rows if z==min(row[2] for row in rows)])

expected={'CCC':(-4,0),'LCCC':(2,1),'CLCC':(0,0),'CCLC':(-2,0),
          'LLCCC':(7,2),'LCLCC':(5,2),'LCCLC':(3,1),
          'CLLCC':(3,1),'CLCLC':(1,0),'CCLLC':(-1,0)}
actual={}
for k in range(3):
    for positions in combinations(range(k+2),k):
        prefix=''.join('L' if p in positions else 'C' for p in range(k+2))+'C'
        word=prefix+'L'*(5-k)+'C'
        c=l=0
        hs=[]
        v=0
        for at,ch in enumerate(word):
            if ch=='C': c+=1
            else:
                l+=1
                if at<len(prefix) and l>c: v+=1
            hs.append(min(c,3)-l)
        js=[max(hs[p:]) for p in range(len(hs))]
        correction=sum(j-h for ch,h,j in zip(word,hs,js) if ch=='L')
        bi=correction-sum(h for ch,h in zip(word,hs) if ch=='C')
        assert bi<=1+3*v
        actual[prefix]=(bi,v)
assert actual==expected
print('PASS: all ten prefix values independently derived')
for prefix in sorted(actual,key=lambda p:(len(p),p)):
    print(prefix,*actual[prefix])

mu=F(24,5)-F(9,5*N)
x=F(12,5)+F(18,5*N)
w=max(F(0),mu+x-7)
fl=3*mu-(mu*mu+x*x)/2+w*w/2+(x-mu-w)/(2*N)
up=(61-12*mu)/N+F(48,N*N)
gap=fl-up
assert gap==F(1,50)-F(487,50*N)-F(3714,50*N*N)>0
print('PASS: exact envelope gap at N=495:',gap)

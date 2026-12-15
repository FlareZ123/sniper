"""Exact low-coefficient certificate for central-zero five-spine reconstruction."""
import sympy as s
from itertools import product,combinations
from functools import lru_cache
A,B,D,E=s.symbols('a b d e', nonnegative=True, integer=True)
V=(A,B,0,D,E);pos=(0,1,3,4);M=9
X=A+E;Y=B+D;S=X+Y;P=A*E;Q=B*D;T=A*D+B*E

def mul(P,Q,m):return [s.expand(sum(P[i]*Q[k-i] for i in range(k+1))) for k in range(m+1)]
@lru_cache(None)
def power(v,base,m):
 p=[s.Integer(0)]*(m+1);p[0]=s.Integer(1)
 for k in range(1,m+1):
  p[k]=s.expand(sum(((v+1)*j-k)*base[j]*p[k-j] for j in range(1,k+1) if j<len(base))/k)
 return tuple(p)

def cases():
 ret={}
 for k in (2,3,4):
  for palette in combinations(range(4),k):
   if 0 not in palette:continue
   for C in product(palette,repeat=5):
    if any(C[i]==C[i+1] for i in range(4)):continue
    Z=tuple(i for i in pos if C[i]==0)
    sp=sum(C);mins=[min(x for x in palette if x!=C[i]) for i in Z]
    for vs in product(*(range(1,(M-sp)//m+1) for m in mins)):
     d=sp+sum(m*v for m,v in zip(mins,vs))
     if d>M:continue
     z=dict(zip(Z,vs));p=[s.Integer(1)]+[s.Integer(0)]*(M-d)
     for i in pos:
      t=min(x for x in palette if x!=C[i]);base=tuple(int(j+t in palette and j+t!=C[i]) for j in range(4-t));p=mul(p,power(z.get(i,V[i]),base,M-d),M-d)
     key=(Z,vs);r=ret.setdefault(key,{j:[s.Integer(0)]*(M+1) for j in (2,3,4)})
     for j,x in enumerate(p):r[k][d+j]+=x
 return ret

def expected(Z,vs):
    f7=f8=r7=f9=0
    if not Z:return 8,4*S+10,2*S+1,2*(X*X+Y*Y-P-Q+T+7*X+8*Y+10)
    if len(Z)==1:
        i=Z[0];v=vs[0]
        if i in (0,4):
            same,other1,other2=(B,D,E) if i==0 else (D,A,B)
            if v==1:f7=10;f8=8*same+10*(other1+other2)+16
            if v==2:f8=14;r7=other1+other2+8
            if v==3:r7=2;f9=18
        else:
            if v==1:f8=10;r7=(D if i==1 else B)+4
            if v==2:r7=1;f9=12
    elif Z==(0,4):
        if sum(vs)==2:f7=12;f8=14*Y+22
        if sum(vs)==3:f8=20
        if sum(vs)==4:r7=6
        if sum(vs)==5:r7=2
    elif Z==(1,3):
        if sum(vs)==2:f8=20;r7=2*X+15
        if sum(vs)==3:r7=6
        if sum(vs)==4:r7=2
    elif Z in ((0,3),(1,4)):
        if sum(vs)==2:f8=14
        if sum(vs)==3:r7=2
    else:raise AssertionError(Z)
    return f7,f8,r7,f9

def main():
    ret=cases();checked=[0,0,0,0]
    for (Z,vs),r in ret.items():
        want=expected(Z,vs)
        got=[r[4][7]-r[3][7]+r[2][7],r[4][8]-r[3][8]+r[2][8],r[3][7],r[4][9]-r[3][9]+r[2][9]]
        cond=[True,True,all(i not in (0,4) or v>=2 for i,v in zip(Z,vs)),all(v>=(3 if i in (0,4) else 2) for i,v in zip(Z,vs))]
        for j,c in enumerate(cond):
            if c:
                assert s.expand(got[j]-want[j])==0,(Z,vs,j,got[j],want[j]);checked[j]+=1
    assert len(ret)==75
    print('PASS',len(ret),'zero-set/count cases;',checked,'coefficient identities',flush=True)
    x,y,p,q,r=s.symbols('x y p q r')
    SS=x+y;cc5=x+x*y-r
    def F(x,y):return s.expand((r-cc5+x)**2-(x*x-4*p)*(y*y-4*q))
    assert s.expand(F(y+1,x-1)-F(x,y)-4*(2*x-SS-1)*(p*(SS-1)-q*(SS+1)-r))==0
    print('PASS distance-root identity')
if __name__=='__main__':main()

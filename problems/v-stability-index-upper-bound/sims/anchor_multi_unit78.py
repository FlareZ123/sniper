from math import gcd
from random import Random

def star(m,c,delta,s):return (m+c*(s+1)+delta)//(2*m)+(s>=m-2)
def cap(m,w,z,s):return (w*s-z)//m+1

def anchor(m,c,delta,weights):
    n=len(weights);W=sum(weights);e=W-n
    assert W==m-(c+1)//2 and m>3*(e+1)**2
    carries=[i for i,w in enumerate(weights) if w==1][:2]
    assert len(carries)==2
    phase=[gcd(m,w) for w in weights]
    for i in carries:phase[i]=m
    target=[s-star(m,c,delta,s) for s in range(m)]
    C=[sum(cap(m,w,z,s) for w,z in zip(weights,phase)) for s in range(m)]
    assert all(x>=y for x,y in zip(C,target)) and C[-1]==target[-1]
    for i,w in enumerate(weights):
      g=gcd(m,w)
      while phase[i]<m:
        p=m//g
        h=(pow(w//g,-1,p)*(phase[i]//g))%p
        hit=list(range(h,m,p))
        if any(C[s]==target[s] for s in hit):break
        for s in hit:C[s]-=1
        phase[i]+=g
    assert C==[sum(cap(m,w,z,s) for w,z in zip(weights,phase)) for s in range(m)]
    assert C[-2:]==target[-2:] and all(x>=y for x,y in zip(C,target))
    assert all(any(C[s]==target[s] and (w*s-z)%m==0 for s in range(m)) for w,z in zip(weights,phase))
    assert sum(z+w>m for w,z in zip(weights,phase))==2
    for w,z in zip(weights,phase):
      ts=[(z+i*m+w-1)//w for i in range(w)]
      assert 2*sum(ts)==2*z+(w-1)*m+w-gcd(m,w)
    return sum(x-y for x,y in zip(C,target))

def check_prefix(m,c,l):
    n=(c-1)//2
    residues=[c*j%(2*m) for j in range(1,m+1)]
    w=c+1
    vertical=[c+l<=r<c+w for r in residues]
    v=sum(vertical);h=0
    for x,r in enumerate(residues,1):
      v-=vertical[x-1];h+=c+l<=r<=m+2*c
      if x>=2:assert 2*(h+v)-x>=(n if l==1 else max(0,n-2))
    for k in range(n):
      L=(2*m*k+l-1)//c;M=((2*k+1)*m)//c;Lp=(2*m*(k+1)+l-1)//c
      assert 2*M-L-Lp+2>=1

def random_target(m,c,rng):
    H1=rng.randrange(m);H2=rng.randrange(m-2*c)
    L=[(c*s-H2+2*m-1)//(2*m) if s<=H1 else c*(s+2)//(2*m)+1 for s in range(m)]
    assert L[0]==0
    assert all(0<=L[s+1]-L[s]<=1 for s in range(m-1))
    assert all(L[s+2]-L[s]<=1 for s in range(m-2))

if __name__=='__main__':
  rng=Random(78);N=0
  for m in range(7,220):
    for c in range(3,(m+1)//2,2):
      if 2*c>=m:continue
      for l in [1,2]:check_prefix(m,c,l);N+=1
      random_target(m,c,rng)
  print('strict gaps and uniform margins:',N,'period/arm/cutoff triples')
  M=0;S=0;mx=0
  for _ in range(1200):
    e=rng.randrange(0,8);m=rng.randrange(max(7,3*(e+1)**2+1),max(7,3*(e+1)**2+1)+70)
    c=rng.choice(list(range(3,(m+1)//2,2)));delta=rng.randrange(2)
    W=m-(c+1)//2
    excess=[];left=e
    while left:
      x=rng.randint(1,left);excess.append(x);left-=x
    weights=[x+1 for x in excess]+[1]*(W-e-len(excess))
    rng.shuffle(weights)
    s=anchor(m,c,delta,weights);S+=s;mx=max(mx,s);M+=1
  print('actual maximal-phase anchors:',M,'total additional potential surplus',S,'max',mx)

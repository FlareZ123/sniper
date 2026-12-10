from fractions import Fraction as Q
from math import comb

# Ordinal sums of antichains; histogram by largest label.
def extend(v,k):
 return [0]+[sum(v[j]*((i-j+1)**k-(i-j)**k) for j in range(1,i+1)) for i in range(1,len(v))]
def first(k,N):return [0]+[i**k-(i-1)**k for i in range(1,N+2)]
def cumul(v):
 s=0;out=[]
 for x in v:s+=x;out.append(s)
 return out

def poly_newton(vals):
 n=len(vals)-1;p=[Q(0)]*(n+1);base=[Q(1)];f=1
 for j in range(n+1):
  for i,x in enumerate(base):p[i]+=x*vals[0]/f
  vals=[b-a for a,b in zip(vals,vals[1:])]
  out=[Q(0)]*(len(base)+1)
  for i,x in enumerate(base):out[i]-=j*x;out[i+1]+=x
  base=out;f*=j+1
 return p

def dcoeff(v,n):
 p=poly_newton(cumul(v)[1:n+2]);return [(i-n)*p[i]+(i+1)*p[i+1] if i<n else 0 for i in range(n+1)]

def main(N=14):
 cur=[[] for _ in range(N+1)]
 for n in range(1,N+1):
  cur[n].append(((n,),first(n,N)))
  for k in range(1,n):
   for comp,v in cur[n-k]:cur[n].append((comp+(k,),extend(v,k)))
  assert len(cur[n])==2**(n-1)
  pos=[]
  for comp,v in cur[n]:
   d=dcoeff(v,n)
   assert d[0]<=0
   if max(d)>0:pos.append((comp,d))
  print('n',n,'count',len(cur[n]),'positive-coeff cases',len(pos),flush=True)
  for comp,d in pos:
   assert n==14 and comp==(7,7), (n,comp)
   assert all(x<=0 for x in d[5:])
   p=d[:5]
   assert p[0]<0 and p[1]>0 and p[2]>0 and p[1]+p[2]+p[3]<0 and p[4]<0
   for a,b in [(Q(0),Q(1,2)),(Q(1,2),Q(1))]:
    z=[sum(p[i]*comb(i,j)*a**(i-j)*(b-a)**j for i in range(j,5)) for j in range(5)]
    bern=[sum(z[j]*Q(comb(k,j),comb(4,j)) for j in range(k+1)) for k in range(5)]
    assert max(bern)<0
    print('Bernstein',a,b,bern,flush=True)
 print('PASS',sum(map(len,cur)),'compositions')
if __name__=='__main__':main()

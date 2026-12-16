import sys,math

def prime(n):
 return n>=2 and all(n%d for d in range(2,math.isqrt(n)+1))
def critical_excluded(q,b,c,s,t):
 if s!=2*b+c-1 or 2*s<=q or s>=q-1 or b<2 or t<=1:return False
 if prime(q):return True
 for j in range(2,q):
  if q%j:continue
  if b%j==0 or (b+c<j and s>j) or (t>j-1 and c%j):continue
  m=q//j;z=(b+j-1)//j;a=(b+c+j-1)//j;S=a+z-1
  if t>2*j and min(a,z)>=2 and 2*S>m and S<=m-2:continue
  return False
 return True
raw=potential=0;remain=[]
for line in sys.stdin:
 if not line.strip():continue
 q,b,c,s,t,T=map(int,line.split()[:6]);raw+=1
 T=min(T,(6*q*s-1)//(91*b)); gap=6*q*s-91*b*T
 h=26*s//gap; hmin=13 if q%13 else (2 if q==13 else 1); H=h//(13 if q%13 else 1)*(13 if q%13 else 1)
 if H>=hmin and T>=t:
  potential+=1
  if not critical_excluded(q,b,c,s,t):remain.append((q*H,q,b,c,s,t,T,gap,H))
print('raw',raw,'potential',potential,'remaining',len(remain),'max_N',max(r[0] for r in remain))
print('max_row',max(remain))
assert (raw,potential,len(remain),max(r[0] for r in remain))==(312,283,59,754)

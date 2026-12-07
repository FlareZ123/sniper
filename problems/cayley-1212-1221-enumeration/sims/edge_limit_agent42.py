from math import comb
import sys

def scan(T):
 c=[0]+[comb(2*t,t) for t in range(1,T+1)]
 n=[0]+[1<<(2*t+1) for t in range(1,T+1)]
 f=[0]+[comb(2*t-2,t-1) for t in range(1,T+1)]
 g=[0]+[comb(2*t+1,t) for t in range(1,T+1)]
 prior=[0]*(T+1); mask=(1<<(T+1))-2
 zero=[]; reversals=[]; positive_at_two=[]; h=1
 while True:
  # n[t] / 2**(2*t+h) is exact limit coefficient
  vals=[0]+[n[t]<<(2*(T-t)) for t in range(1,T+1)]
  if h>=2:
   order=sorted(range(1,T+1),key=vals.__getitem__)
   zero.extend((h,x,y) for x,y in zip(order,order[1:]) if vals[x]==vals[y])
   # Strict sign tracking treats ties separately.
   seen=0; j=0
   while j<T:
    k=j+1
    while k<T and vals[order[k]]==vals[order[j]]:k+=1
    for t in order[j:k]:
     larger=mask^((1<<(t+1))-2)
     now=seen&larger
     if h==2 and now:positive_at_two.append((t,now))
     # A prior positive may become zero or negative: record.
     if prior[t]&~now:reversals.append((h,t,prior[t]&~now))
     prior[t]|=now
    for t in order[j:k]:seen|=1<<t
    j=k
   if all(vals[t+1] < c[t] << (2*(T-t)+h) for t in range(1,T)):
    break
  for t in range(1,T+1):
   n[t]=2*n[t]-(1<<(h+1))*f[t]*((1<<h)-1)-(g[t]-c[t])
   f[t]=f[t]*(t-h)//(2*t-h-1) if h<t else 0
   g[t]=g[t]*(2*t+h+1)//(t+h+1)
  h+=1
  assert h<10*T+100
 print('T',T,'height cutoff',h,'pairs',T*(T-1)//2,'zero',len(zero),zero[:30],'reversals',len(reversals),reversals[:10],'positive at 2',len(positive_at_two))
 assert not zero and not reversals and not positive_at_two

if __name__=='__main__':scan(int(sys.argv[1]) if len(sys.argv)>1 else 1000)

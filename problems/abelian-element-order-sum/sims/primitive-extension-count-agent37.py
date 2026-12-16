from math import gcd
B=10**16; N=21069103104; K=B//N
P=[1]+[0]*64
for j in range(1,len(P)):
    for i in range(j,len(P)): P[i]+=P[i-j]
spf=[0]*(K+1); primes=[]
for i in range(2,K+1):
    if not spf[i]: spf[i]=i; primes.append(i)
    for p in primes:
        if p>spf[i] or i*p>K: break
        spf[i*p]=p
weights=[0]*(K+1); weights[1]=1; power=[False]*(K+1); power[1]=True
for k in range(2,K+1):
    p=spf[k]; x=k; e=0
    while x%p==0: x//=p; e+=1
    weights[k]=weights[x]*P[e]; power[k]=power[x] and e>=2
arr=[k for k in range(1,K+1) if gcd(k,42)==1]
print(K,len(arr),sum(weights[k] for k in arr),sum(power[k] for k in arr),sum(weights[k] for k in arr if power[k]))
def partitions(n,c=None):
    if n==0: yield (); return
    for j in range(min(n,c or n),0,-1):
        for a in partitions(n-j,j): yield (j,)+a
def psi(p,a):
    return 1+sum(p**j*(p**sum(min(j,x) for x in a)-p**sum(min(j-1,x) for x in a)) for j in range(1,a[0]+1))
A=[sorted((psi(p,a),a) for a in partitions(e)) for p,e in [(2,16),(3,8),(7,2)]]
for code,last in [(395,0),(990,1)]:
    val=1; parts=[]
    for arr in A[:2]:
        v,a=arr[code%len(arr)];code//=len(arr);val*=v;parts.append(a)
    v,a=A[2][last];parts.append(a);print(parts,val*v)

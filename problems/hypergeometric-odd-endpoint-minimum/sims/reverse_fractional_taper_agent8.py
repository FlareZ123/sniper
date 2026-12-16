from fractions import Fraction as F
def U(x,n):
    out=[F(1),2*x]
    while len(out)<n: out.append(2*x*out[-1]-out[-2])
    return out[:n]
def gap(f,r,x):
    N=len(f); us=U(x,N)
    return sum(f[N-k]*r**(k-1)*(us[k-1]-(-1)**(k-1)*k) for k in range(1,N+1))
def taper(n,a,t,M):
    B=[F(1)];c=[F(1)]
    for j in range(1,max(M,n)+1):
        B.append(B[-1]*(a+j-1)/j)
        if j<=n: c.append(c[-1]*(j-1-a)/j*(n-j+1)/(n-j+a))
    lam=(1-t)/(a-1+t)
    v=[-c[j+1]/abs(c[1])*t**j*(1-lam*j) for j in range(n)]
    return [sum(v[j]*B[m-j] for j in range(min(m,n-1)+1)) for m in range(M+1)]
assert gap([F(min(j+1,2)) for j in range(6)],F(3,4),F(-3,5))==F(-57207,800000)
f=taper(21,F(11,10),F(99,100),19)
d=[f[0]]+[f[i]-f[i-1] for i in range(1,len(f))]
for _ in range(7): d=[x-y for x,y in zip(d,d[1:])]
assert d[12]<0
print("exact cap and seventh-difference obstructions PASS", float(d[12]))
cnt=0
for N in range(2,32,2):
    for r in [F(1,10),F(1,2),F(3,4),F(99,100),F(1)]:
        for s in [F(0),F(1,10),F(1,2),F(3,4),F(99,100)]:
            f=[1-s**(j+1) for j in range(N)]
            for x in [F(-1),F(-99,100),F(-3,5),F(0),F(3,5),F(1)]:
                assert gap(f,r,x)>=0
                cnt+=1
for n in [3,5,11,21,41]:
    for a in [F(11,10),F(3,2),F(19,10)]:
        for t in [F(1,100),F(1,2),F(9,10),F(99,100)]:
            f=taper(n,a,t,n+10)
            d=[f[0]]+[f[i]-f[i-1] for i in range(1,len(f))]
            assert all(x>=0 for x in d) and all(x>=y for x,y in zip(d,d[1:]))
print("reverse taper exact cases",cnt,"and 60 combined concavity cases PASS")

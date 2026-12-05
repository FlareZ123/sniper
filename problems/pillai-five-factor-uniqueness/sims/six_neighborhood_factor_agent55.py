"""Integer-only complete divisor-pair exclusion of the scaled two-replacement branch."""
from math import prod,isqrt,gcd
from itertools import product

def prime_trial(n):
 return n>=2 and all(n%d for d in range(2,isqrt(n)+1))
P=[2,13,151,34649,64783,929765438293]
assert all(prime_trial(p) for p in P)
N=prod(P);PN=prod(2*p-1 for p in P);assert PN+1==46*N
A=prod(P[:-1]);B=prod(2*p-1 for p in P[:-1]);C=92;d=2*B-C*A//2;H=(B+1)//2;K=B*B-d*H
assert d==218 and K==41082776217062456037572297141
f=[131,13590233,23076056073225672767]
assert prod(f)==K and len(set(f))==3
assert all(prime_trial(p) for p in f[:2])
p=f[-1];pf=[2,19,79,15271,503365470173]
assert prod(pf)==p-1 and all(prime_trial(q) for q in pf)
a=next(a for a in range(2,1000) if pow(a,p-1,p)==1 and all(gcd(pow(a,(p-1)//q,p)-1,p)==1 for q in pf))
# Lucas: the order of a modulo every prime divisor of p is p-1, so p is prime.
print('K',K,'factors',f,'Lucas witness',a,'p-1 factors',pf)
rows=[]
for z in sorted(prod(q for q,e in zip(f,es) if e) for es in product((0,1),repeat=3)):
 if z*z>=K:break
 zz=K//z;assert z*zz==K
 row=(z,(z+B)%d,(zz+B)%d);rows.append(row);assert row[1] or row[2]
print('All smaller divisor rows',rows)
print('PASS: no integral ordered terminal pair at C=92, without a prime or n cutoff.')

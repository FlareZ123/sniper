from math import comb
import sys
N=int(sys.argv[1]) if len(sys.argv)>1 else 160
p=[1];prev=[1];hits=[]
for n in range(1,N+1):
    pn=-sum(comb(n,j)*(-2)**(n-j)*p[j] for j in range(n))//2
    p.append(pn);row=[pn]
    for b in range(1,n+1):row.append(row[-1]-2*prev[b-1])
    d=1<<(n-(n+1).bit_length()+1)
    assert all(v%d==0 for v in row)
    assert row[::-1]==[(-1)**n*v for v in row]
    hits.extend((n,b) for b,v in enumerate(row) if abs(v)==d)
    if n>=6:assert all(v==0 or abs(v)>d for v in row)
    prev=row
print("through",N,"attainment pairs:",hits)

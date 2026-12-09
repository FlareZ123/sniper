"""Exact regular-action C4, q=8, two-guess CNF; see accompanying proof.
Usage: python3 c4_regular_agent11.py MODE OUTPUT.cnf
MODE: c8, xor, c4c2, d8, q8; or 0 for unrestricted (no UNSAT claim).
"""
import itertools as it
import sys
import hashlib

mode, output = sys.argv[1:3]
q = 8
assert mode in ("c8", "xor", "c4c2", "d8", "q8", "0")

def mul(a,b):
    if mode == "c8": return (a+b)%8
    if mode == "xor": return a^b
    x,j=a%4,a//4
    y,k=b%4,b//4
    if mode == "c4c2": return (x+y)%4+4*(j^k)
    if mode == "d8": return (x+(-1 if j else 1)*y)%4+4*(j^k)
    if mode == "q8": return (x+(-1 if j else 1)*y+2*j*k)%4+4*(j^k)
    raise ValueError(mode)

regular = mode != "0"
if regular:
    assert all(mul(0,a)==a==mul(a,0) for a in range(q))
    assert all(mul(mul(a,b),c)==mul(a,mul(b,c))
               for a,b,c in it.product(range(q),repeat=3))
    inv=[next(b for b in range(q) if mul(a,b)==0==mul(b,a))
         for a in range(q)]
views=[(i,a,b) for i in range(4) for a in range(q)
       if not regular or a==0 for b in range(q)]
variables={}
clauses=[]
for i,a,b in views:
    leg=[c for c in range(q) if c not in (a,b)]
    for c in leg: variables[i,a,b,c]=len(variables)+1
    ids=[variables[i,a,b,c] for c in leg]
    for tri in it.combinations(ids,3): clauses.append([-v for v in tri])
    for sub in it.combinations(ids,len(ids)-1): clauses.append(list(sub))
ncolor=0
for x in it.product(range(q),repeat=4):
    if (regular and x[0]!=0) or any(x[i]==x[(i+1)%4] for i in range(4)):
        continue
    vs=[]
    for i in range(4):
        a,b,c=x[(i-1)%4],x[(i+1)%4],x[i]
        if regular:
            z=inv[a]
            a,b,c=0,mul(z,b),mul(z,c)
        vs.append(variables[i,a,b,c])
    clauses.append(vs)
    ncolor+=1
# WLOG in the unrestricted case, by the diagonal-coloring argument.
if mode=="0":
    for i,c in [(0,1),(0,2),(2,3),(2,4)]:
        clauses.append([variables[i,0,0,c]])
# WLOG in F_2^3, since GL(3,2) is transitive on distinct nonzero pairs.
if mode=="xor":
    clauses += [[variables[0,0,0,c]] for c in (1,2)]
assert ncolor == (301 if regular else 2408)
assert len(variables) == (196 if regular else 1568)
data="p cnf %d %d\n"%(len(variables),len(clauses))
data+="".join(" ".join(map(str,c))+" 0\n" for c in clauses)
with open(output,"wb") as f: f.write(data.encode("ascii"))
print(mode, len(variables), len(clauses), ncolor,
      hashlib.sha256(data.encode("ascii")).hexdigest())

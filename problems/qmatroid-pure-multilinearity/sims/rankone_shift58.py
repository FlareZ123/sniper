from collections import Counter
I=33825
TYPES=[(4698,9135),(4698,9149),(4698,9644),(4698,10141),(4698,10158),(4699,9189),(4699,9686)]
def act(m,x):
 return ((m&15 if x&1 else 0)^((m>>4)&15 if x&2 else 0)^((m>>8)&15 if x&4 else 0)^((m>>12)&15 if x&8 else 0))
def dot(a,b):return (a&b).bit_count()%2
def plane(a,b):return frozenset([a,b,a^b])
PLANES=sorted({tuple(sorted(plane(a,b))) for a in range(1,16) for b in range(a+1,16)})
def annih(E):return frozenset(a for a in range(1,16) if all(not dot(a,x) for x in E))
def span(S):
 V={0}
 for x in S:V|={y^x for y in V}
 return V
def graph(K):
 p={l:next(p for p in range(1,16) if all(not dot(l,act(k,p)) for k in K)) for l in range(1,16)}
 assert len(set(p.values()))==15
 return p
def extensions(K,U):
 a,b=U[:2]; W={act(k,a):act(k,b) for k in K}; W[0]=0; assert len(W)==8
 e=next(x for x in range(1,16) if x not in W)
 for y in range(16):
  D={**W,**{x^e:z^y for x,z in W.items()}}
  if len(set(D.values()))==16 and len({x^z for x,z in D.items()})==16:yield D
def choices(K,U,p):
 U=set(U); out={}
 for a in annih(U):
  L=[l for l in range(1,16) if p[l] not in U and not dot(a,p[l])];assert len(L)==4
  lines=[E for E in PLANES if set(E)<=set(L)]
  assert len(lines)<=1
  if lines:
   E=annih(lines[0]);assert not any({act(k,u) for u in U}==E for k in K)
   out[a]=E
 return out
def dcode(D):return sum(D[1<<i]<<(4*i) for i in range(4))
def main():
 print('type  U counts (0/1/2/3 eligible)  extensions counts (0/1/2/3 eligible)')
 allrows=[]
 for j,(A,C) in enumerate(TYPES):
  K=[(I if t&1 else 0)^(A if t&2 else 0)^(C if t&4 else 0) for t in range(1,8)];p=graph(K)
  ucount=Counter();ecount=Counter()
  for U in PLANES:
   E=choices(K,U,p);ucount[len(E)]+=1
   for D in extensions(K,U):
    Es={a:F for a,F in E.items() if len(span(set(F)|{D[x] for x in F}))<16}
    ecount[len(Es)]+=1
    if len(Es)==3:
     assert all(not F&F2 for a,F in Es.items() for b,F2 in Es.items() if a!=b)
     print('three',j,U,dcode(D),sorted((a,sorted(F)) for a,F in Es.items()))
    allrows.append((j,U,dcode(D),Es))
  print(j,*(ucount[k] for k in range(4)),*(ecount[k] for k in range(4)))
  assert sum(ucount.values())==35 and sum(ecount.values())==140
 print('complementary pairs with at least two opportunities per plane')
 for j in range(7):
  rs=[(U,D,Es) for i,U,D,Es in allrows if i==j and len(Es)>=2]
  print(j,len(rs),sum(1 for n,(U,D,Es) in enumerate(rs) for V,D2,Fs in rs[n+1:] if not set(U)&set(V)))
if __name__=='__main__':main()

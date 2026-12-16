from equiv_fixed import *
from random import Random
from itertools import combinations

def main():
 rng=Random(7812);cnt=0
 for F,glist in [
     (uniform_flats(n,n),[tuple((i+1)%a if i<a else i for i in range(n)) for a in range(1,n+1)]) for n in range(5,9)
 ]+[(binary_flats(list(range(1,1<<d))),[
     tuple((v^(((v&1)<<1)|((v&2)>>1))^(v&3))-1 for v in range(1,1<<d)),
     tuple(v-1 for v in range(1,1<<d))]) for d in (4,5)]:
  E,R=max(F,key=lambda x:x[1]);rk=dict(F)
  for r in range(3,R):
   candidates=[a for a,s in F if r<=s<R]
   for g in glist:
    G=powers(g);unused=set(candidates);O=[]
    while unused:
     x=next(iter(unused));orb={permute_mask(x,h) for h in G};unused-=orb
     if all(rk[A&B]<=r-2 for A,B in combinations(orb,2)):O.append(orb)
    for trial in range(4):
     rng.shuffle(O);blocks=[]
     for orb in O:
      if rng.random()<.5 and all(rk[A&B]<=r-2 for A in blocks for B in orb):blocks.extend(orb)
     check_coalescence(F,r,blocks,g);cnt+=1
 print('PASS',cnt,'equivariant truncation/coalescence profiles')
if __name__=='__main__':main()

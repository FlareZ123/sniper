"""Literal seed-25 and all-residue padding checks. Standard Python only."""
from six_bowtie90 import BOWTIE, BASE, union, check
from six_residue_director import S

SEED25 = (25,34,[(0,3),(0,6),(0,13),(0,14),(1,9),(1,10),(1,11),(1,12),
 (2,4),(2,5),(2,7),(2,8),(3,4),(3,15),(4,5),(5,16),(6,15),(6,16),
 (7,8),(7,17),(8,18),(9,10),(9,19),(10,20),(11,12),(11,21),(12,22),
 (13,14),(13,23),(14,24),(17,24),(18,22),(19,21),(20,23)])

V = (0,11,10,9,4,11,6,13,8,3,10,9)
SEEDS = (BASE, SEED25, S[2], union(union(BOWTIE,BOWTIE),BOWTIE), S[4],
         union(BOWTIE,S[8]), union(BOWTIE,BOWTIE), union(BOWTIE,S[10]),
         S[8], BOWTIE, S[10], S[11])

if __name__ == '__main__':
 total=0
 for r,g in enumerate(SEEDS):
  n,e,_=g
  assert n%12==r and 4*e-5*n==V[r]
  c=check(g);d=check(union(g,BASE));total+=c+d
  print(r,n,e,V[r],c,d,'PASS',flush=True)
 print('total actual insertions',total)

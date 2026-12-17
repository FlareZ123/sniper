"""Additional necessary clauses from the hidden regular partners of mixed cycles.
For each full mixed residual orbit (i_0,...,i_4), its regular partners
are distinct a_0,...,a_4 with the full cycle i_t,a_t,i_(t+1).
A blue (secondary) hit i_t -> j at y forces f(i_t,j)={a_(t-1),a_t};
the red edge i_t i_(t+1) has images {a_(t-1),z_t}.
"""
from itertools import combinations

def strengthen(q,y,R,mixedsets):
 def F(i,j,k):return -q.T if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
 def Q(i,j):return -q.T if i==j else q.v(('Q',i,j))
 red={i:U[(t+1)%5] for U in mixedsets for t,i in enumerate(U)}
 for U in mixedsets:
  for t,i in enumerate(U):
   r=U[(t+1)%5];p=U[(t-1)%5]
   # p's secondary hit at r shares a_(t-1) with the red edge i-r.
   # If both sources are regular at r, the regular-group conflict would
   # force z_i=p, which is forbidden as the reverse step-two vertex.
   q.add(-F(y,p,r),-Q(r,i),-Q(r,p))
   # Two adjacent blue sources share a hidden regular partner; if both
   # regular at their common target, they are in the same five-group,
   # but both image sets consist entirely of hidden regular partners.
   for j in R:
    if j in (i,r,red[r]):continue
    q.add(-F(y,i,j),-F(y,r,j),-Q(j,i),-Q(j,r))
 # Reciprocal blue hits would give the same physical edge two different
 # unordered pairs of hidden regular partners, impossible even if one
 # endpoint is deficient. Red reverse hits are already excluded.
 for i,j in combinations(tuple(red),2):
  if j==red[i] or i==red[j]:continue
  q.add(-F(y,i,j),-F(y,j,i))
 return q

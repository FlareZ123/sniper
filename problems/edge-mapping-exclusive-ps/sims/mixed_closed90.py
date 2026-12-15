"""For a closed active support, red and blue mixed-cycle conflict edges
have a hidden regular image, hence are never asymmetric residual edges.
The source's incidence is regular by the five-group normal form, so both
incidences must be regular. No assumption on hidden vertex identities.
"""
def strengthen(q,y,R,mixedsets):
 def F(i,j,k):return -q.T if len({i,j,k})<3 else q.v(('F',*sorted((i,j)),k))
 def Q(i,j):return -q.T if i==j else q.v(('Q',i,j))
 for U in mixedsets:
  for i in U:
   for j in R:
    if i!=j:q.add(-F(y,i,j),Q(j,i))
 return q

"""Independent exact base-3 Cayley BFS, order four, requires NumPy."""
import itertools
import numpy as np
n=4
d=(n-1)**2+1
size=3**d
weights=3**np.arange(d,dtype=np.int64)
digits=((np.arange(size)[:,None]//weights)%3).astype(np.int8)
gens=[np.array([s*int(p[i]==j) for i in range(n-1)
                for j in range(n-1)]+[s],dtype=np.int8)
      for p in itertools.permutations(range(n)) for s in (1,2)]
assert len({tuple(g) for g in gens})==48
dist=np.full(size,-1,dtype=np.int8)
dist[0]=0
front=np.array([0])
layers=[[1,0,0]]
while len(front):
    candidates=np.unique(np.concatenate([
        ((digits[front]+g)%3)@weights for g in gens]))
    front=candidates[dist[candidates]<0]
    if not len(front):
        break
    dist[front]=len(layers)
    layers.append(np.bincount(digits[front,-1],minlength=3).tolist())
assert np.all(dist>=0)
assert layers==[[1,0,0],[0,24,24],[480,258,258],[2864,3768,3768],
                [13506,12017,12017],[2784,3616,3616],[48,0,0]]
for i,layer in enumerate(layers):
    print(i,*layer,sum(layer))
print("PASS",size)

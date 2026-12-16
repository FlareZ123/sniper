from fractions import Fraction as F
import json,sys
D=10**8
def floor(x):return x.numerator//x.denominator
def ceil(x):return -floor(-x)
rows=[json.loads(line) for line in open(sys.argv[1])];grid={}
for i,row in enumerate(rows):
 box=[tuple(map(F,a)) for a in row['box']]
 lo=[floor(a*D) for a,b in box];hi=[ceil(b*D) for a,b in box]
 cl=floor((3+sum(1/b for a,b in box))*D);cu=ceil((3+sum(1/a for a,b in box))*D)
 key=(cl,cu,*[x for a,b in zip(lo,hi) for x in (a,b)])
 grid.setdefault(key,[]).append(i)
with open(sys.argv[2],'w') as f:
 for i,key in enumerate(grid):f.write(' '.join(map(str,(i,*key)))+'\n')
with open(sys.argv[3],'w') as f:json.dump(list(grid.values()),f)
print('grid',len(grid),'raw',len(rows))

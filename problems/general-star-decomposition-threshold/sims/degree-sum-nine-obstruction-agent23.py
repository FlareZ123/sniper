from itertools import product
S=lambda x:x==0 or x in (3,4) or x>=6
# two 8-vertex units and two common degree-two sink vertices
E=[]
for s in (0,8):
    a,b,w=s,s+1,s+2
    E.append((a,b))
    for x in range(s+3,s+8):
        E.extend(((x,a),(x,b),(x,w)))
    for t in (16,17): E.append((w,t))
n=18
D=[0]*n
for u,v in E: D[u]+=1;D[v]+=1
assert len(set(tuple(sorted(e)) for e in E))==len(E)==36
assert min(D[u]+D[v] for u,v in E)==9
assert D==[6,6,7]+[3]*5+[6,6,7]+[3]*5+[2]*2
# Degrees 2 always sink; degrees 3 either all out or all in.
# Remaining freedom is the ten low-vertex states and two twin-pair edge directions.
count=0
pair_ok=0
for state in product((0,1), repeat=12):
    d=[0]*n
    for j,s in enumerate((0,8)):
        d[s+state[10+j]]+=1
        for k in range(5):
            x=s+3+k
            if state[5*j+k]:d[x]+=3
            else:
                for y in range(s,s+3):d[y]+=1
        d[s+2]+=2
    count+=1
    if all(S(d[i]) for i in [0,1,8,9]):
        pair_ok+=1
        assert d[2]==d[10]==5
    assert not all(map(S,d))
assert count==4096 and pair_ok==400
print('vertices',n,'edges',len(E),'sigma',min(D[u]+D[v] for u,v in E),'states',count,'twin-valid',pair_ok)

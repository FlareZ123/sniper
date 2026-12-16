#!/usr/bin/env python3
"""Independent exact checker for the rank-two unit-frame covering tree.
No solver, float arithmetic, NumPy, or reliance on generator heuristics.
The header must be the full normalized chart, not a smaller box.
"""
from itertools import product, combinations
from collections import Counter
import sys

def require(p, msg):
    if not p:
        raise ValueError(msg)

def det(x, y):
    return x[0]*y[1]-x[1]*y[0]

def corners(box):
    return tuple(product(box[0], box[1]))

def minabs(a,b):
    return 0 if a<=0<=b else min(abs(a),abs(b))

def trim(box,D):
    # Each coordinate interval has integer endpoints. Sorted first coordinates.
    box=[[list(x),list(y)] for x,y in box]
    for i in range(len(box)-2,1,-1):
        box[i][0][0]=max(box[i][0][0],box[i+1][0][0])
    for i in range(3,len(box)):
        box[i][0][1]=min(box[i][0][1],box[i-1][0][1])
    if any(l>h for row in box for l,h in row):
        return None
    if sum(row[0][1] for row in box[2:]) < sum(minabs(*row[1]) for row in box[2:]):
        return None
    for a,b in combinations(box,2):
        vals=[det(u,v) for u in corners(a) for v in corners(b)]
        if minabs(min(vals),max(vals))>D*D:
            return None
    return box

def directional_data(box):
    vs=[corners(b) for b in box]
    directions={(1,0),(0,1)}
    for b,v in zip(box,vs):
        directions.update(v)
        directions.add(tuple(sum(c) for c in b))
    directions.discard((0,0))
    for y in directions:
        lower=[];upper=[]
        for v in vs:
            vals=[det(a,y) for a in v]
            lower.append(minabs(min(vals),max(vals)))
            upper.append(max(abs(z) for z in vals))
        yield lower,upper

def verify(path):
    with open(path) as f:
        m,D,H,C=map(int,f.readline().split())
        require(m in (5,6) and (D,H,C)==(4096,1000,1414),'unexpected parameters')
        require(C*C<2*H*H,'threshold not below sqrt(2)')
        q=C-H;r=C//2
        header=[list(map(int,f.readline().split())) for _ in range(m)]
        expected=[[D,0,D,0],[0,D,0,D]]+[[0,-D,D,D] for _ in range(m-2)]
        expected[2][1]=0
        require(header==expected,'header is not full normalized chart')
        root=[[[l,u],[v,w]] for l,v,u,w in header]
        stack=[(root,0)];counts=Counter();depthmax=0
        for num,line in enumerate(f,1):
            require(bool(stack),f'trailing record {num}')
            box,depth=stack.pop();depthmax=max(depthmax,depth)
            row=line.split();require(bool(row),f'blank record {num}')
            tag=row[0];arg=list(map(int,row[1:]));counts[tag]+=1
            box=trim(box,D)
            if tag=='P':
                require(not arg and box is None,f'unjustified pruning {num}')
                continue
            require(box is not None,f'non-prune empty box {num}')
            if tag=='S':
                require(len(arg)==3,f'bad split {num}')
                i,j,t=arg
                require(2<=i<m and 0<=j<2 and box[i][j][0]<t<box[i][j][1],f'bad split interval {num}')
                other=[[x[:],y[:]] for x,y in box]
                box[i][j][1]=t;other[i][j][0]=t
                stack.extend([(other,depth+1),(box,depth+1)])
                continue
            if tag=='G':
                require(len(arg)==1 and 0<=arg[0]<m,f'bad good index {num}')
                i=arg[0]
                for a,b in directional_data(box):
                    require(H*b[i]<=q*sum(a[j] for j in range(m) if j!=i),f'good inequality {num}')
            elif tag=='F':
                require(len(arg)==6,f'bad frame record {num}')
                a,b,ia,ib,da,db=arg
                require(0<=a<b<m and 0<=da<=H-r and 0<=db<=H-r,f'bad frame parameters {num}')
                pivots=[i for i in range(m) if i not in (a,b)]
                require((da==0 or ia in pivots) and (db==0 or ib in pivots),f'bad large slot {num}')
                for mn,mx in directional_data(box):
                    for i in pivots:
                        weight=[q]*m
                        weight[i]=0
                        weight[a]=r+(da if ia==i else -da)
                        weight[b]=r+(db if ib==i else -db)
                        require(all(0<=x<=H for x in weight),f'bad budgets {num}')
                        require(H*mx[i]<=sum(x*y for x,y in zip(weight,mn)),f'frame inequality {num}')
            else:
                raise ValueError(f'unknown tag {tag} at {num}')
        require(not stack,'incomplete subdivision tree')
        require(counts['S']+1==counts['P']+counts['G']+counts['F'],'tree count mismatch')
        print(f'PASS m={m} nodes={sum(counts.values())} counts={dict(sorted(counts.items()))} depth={depthmax}')

if __name__=='__main__':
    require(len(sys.argv)>=2,'usage: verify_rank2_boxes_agent25.py <tree5.txt> <tree6.txt>')
    for p in sys.argv[1:]:verify(p)

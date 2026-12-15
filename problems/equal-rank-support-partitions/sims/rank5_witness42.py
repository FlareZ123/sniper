from itertools import product
P=101

def rank(rows):
    B={}
    for row in rows:
        v=list(row)
        for i in range(len(v)):
            if not v[i]: continue
            if i in B:
                c=v[i]
                v=[(a-c*b)%P for a,b in zip(v,B[i])]
            else:
                c=pow(v[i],-1,P)
                B[i]=[a*c%P for a in v]
                break
    return len(B)

M=[tuple(map(int,s)) for s in ('00001111','00110011','10010101','00101010','01001100','10001100','01110000','10110000')]
assert rank(M)==5
for side,rows in [('rows',M),('columns',list(zip(*M)))]:
    valid={x for x in product((0,1),repeat=8) if rank(rows+[x])==5}
    indecomp=0
    for row in rows:
        splits=[]
        for v in valid:
            if all(a<=b for a,b in zip(v,row)) and tuple(b-a for a,b in zip(v,row)) in valid:
                splits.append(v)
        assert len(splits)==2
        indecomp+=1
    ranks=[rank([row for i,row in enumerate(rows) if mask>>i&1]) for mask in range(256)]
    pairs={tuple(sorted((ranks[i],ranks[255^i]))) for i in range(256)}
    assert all(max(pair)>=4 for pair in pairs)
    print(side,len(valid),indecomp,'rank pairs',sorted(pairs))
    print('3,4 mask witnesses', [i for i in range(256) if ranks[i]==3 and ranks[255^i]==4][:10])

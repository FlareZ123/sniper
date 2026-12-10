from itertools import combinations

def graphs(n):
    if n == 1:
        yield (0,)
        return
    for g in graphs(n-1):
        for k in range(1, min(3,n-1)+1):
            for S in combinations(range(n-1),k):
                if all(g[b] >> a & 1 for a,b in combinations(S,2)):
                    yield g+(sum(1<<a for a in S),)

def spectrum(g,m):
    n=len(g)
    v=[]
    for mask in range(1<<n):
        w=1
        for i,E in enumerate(g):
            s=mask if mask>>i&1 else ~mask
            w*=m-(E&s).bit_count()
        v.append(w)
    for i in range(n):
        b=1<<i
        for j in range(0,1<<n,2*b):
            for k in range(j,j+b):
                x,y=v[k],v[k+b]
                v[k],v[k+b]=x+y,x-y
    return v

def witness(n,edges,marks,m):
    g=[0]*n
    for a,b in edges:
        a,b=sorted((a,b))
        g[b]|=1<<a
    assert all(all(g[b]>>a&1 for a,b in combinations([a for a in range(i) if E>>a&1],2)) for i,E in enumerate(g))
    return spectrum(g,m)[sum(1<<a for a in marks)]

def main():
    e8=[(0,1),(0,2),(1,2),(2,3),(2,4),(1,3),(1,4),(3,4),(2,5),(3,5),(0,6),(1,6)]
    assert witness(7,e8,[2,4,5,6],4)==0
    assert witness(8,e8+[(3,7)],range(8),4)==0
    e6=list(combinations(range(4),2))+[(0,4),(1,4)]
    assert witness(5,e6,[0,2,3,4],3)==0
    assert witness(6,e6+[(1,5)],range(6),3)==0
    counts=[1,1,3,17,152,1943,33274]
    expected={3:[0,0,0,0,24,1710,101430],4:[0,0,0,0,0,0,2112],9:[0]*7}
    for m in (3,4,9):
        for n in range(1,8):
            count=marked=allmarked=0
            for g in graphs(n):
                count+=1
                v=spectrum(g,m)
                marked+=sum(i.bit_count()%2==0 and x==0 for i,x in enumerate(v))
                if n%2==0 and v[-1]==0:
                    allmarked+=1
            assert count==counts[n-1]
            assert marked==expected[m][n-1]
            assert allmarked==(118 if m==3 and n==6 else 0)
            print(m,n,count,marked,allmarked,flush=True)
    print("PASS: four literal witnesses, all connected chordal construction orders through 7, three palettes")
if __name__=="__main__":
    main()

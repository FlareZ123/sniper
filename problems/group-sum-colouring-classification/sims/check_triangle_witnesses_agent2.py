from itertools import combinations

def spectrum(g,m):
    n=len(g);v=[]
    for i,E in enumerate(g):
        assert (i==0 and E==0) or 0<E<(1<<i)
        S=[a for a in range(i) if E>>a&1]
        assert len(S)<=3 and all(g[b]>>a&1 for a,b in combinations(S,2))
    for mask in range(1<<n):
        w=1
        for i,E in enumerate(g):
            same=mask if mask>>i&1 else ~mask
            w*=m-(E&same).bit_count()
        v.append(w)
    for i in range(n):
        b=1<<i
        for j in range(0,1<<n,2*b):
            for k in range(j,j+b):
                x,y=v[k],v[k+b];v[k],v[k+b]=x+y,x-y
    return v

def main():
    data=[
      (12,[0,1,3,7,14,18,48,3,5],456,[4]),
      (16,[0,1,3,7,14,18,48,7,129,384,7,1025,3072,3],12876,[]),
      (18,[0,1,3,7,14,18,48,7,3],461,[2]),
      (24,[0,1,3,7,14,18,48,7,129,384,3],1613,[2])]
    for h,g,mk,tail in data:
        assert mk.bit_count()%2==0 and spectrum(g,h//2)[mk]==0
        G=g+tail
        assert len(G)%2==0 and spectrum(G,h//2)[-1]==0
        print("PASS",h,len(g),len(G))
if __name__=="__main__":main()

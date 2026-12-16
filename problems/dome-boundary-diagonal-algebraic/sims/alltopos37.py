from six_nonadj37 import triangulations,eds
from itertools import combinations

def canon(E,a,b):
    out=[]
    for r in [(0,1,2,3),(2,1,0,3),(0,3,2,1),(2,3,0,1)]:
        def map_cent(i): return next(j for j in range(4) if {j,(j+1)%4}=={r[i],r[(i+1)%4]})
        ra,rb=r[a],r[b] if b<4 else 4
        # If both at same O, reflection reverses their order; determine if r preserves orientation.
        swap=ra>rb or (ra==rb and (r[1]-r[0])%4==3)
        m=[map_cent(i) for i in range(4)]+([5,4] if swap else [4,5])
        out.append((min(ra,rb),max(ra,rb),tuple(sorted(tuple(sorted((m[i],m[j]))) for i,j in E))))
    return min(out)
def adjacent():
    C=set()
    for a in range(4):
      for b in range(a,4):
        links={i:[(i-1)%4]+[4+j for j,x in enumerate((a,b)) if x==i]+[i] for i in range(4)}
        cyc=tuple(x for i in range(4) for x in links[i][1:])
        forb={tuple(sorted((x,y))) for L in links.values() for k,x in enumerate(L) for y in L[k+2:]}
        for f in triangulations(cyc):
          E=eds(f)
          if E&forb or (4,5) not in E:continue
          C.add(canon(E,a,b))
    return sorted(C)
def one():
    C=set()
    for a in range(4):
        links={i:[(i-1)%4]+([4] if i==a else [])+[i] for i in range(4)}
        cyc=tuple(x for i in range(4) for x in links[i][1:]);forb={tuple(sorted((x,y))) for L in links.values() for k,x in enumerate(L) for y in L[k+2:]}
        # U degree 5 or 4. In degree 4 remove one ear, replacing its two incident polygon edges with one chord.
        for ear in [None,*cyc]:
            c=tuple(x for x in cyc if x!=ear)
            fs=[(c[i],c[(i+1)%len(c)],5) for i in range(len(c))]
            if ear is not None:
                i=cyc.index(ear);fs.append((cyc[i-1],ear,cyc[(i+1)%5]))
            E=eds(fs)
            if E&forb:continue
            # T must have total degree >=4
            if sum(4 in e for e in E)<3:continue
            C.add(canon(E,a,4))
    return sorted(C)
if __name__=='__main__':
 for name,C in [('adj',adjacent()),('one',one())]:
  print(name,len(C))
  for n,(a,b,E) in enumerate(C):
    N=[sorted(j if i==k else i for i,j in E if k in (i,j)) for k in (4,5)]
    print(n,a,b,'center edges',[e for e in E if e[1]<4], 'extra neighborhoods',N)

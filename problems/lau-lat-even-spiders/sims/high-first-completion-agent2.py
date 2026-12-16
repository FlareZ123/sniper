#!/usr/bin/env python3
"""Explicit complementary-color matchings for the two missing residues.
No solver or search; exact path and literal spider checks are supplementary.
"""
def matching(m):
    if m%12==10:
        t=m//2
        O=[(1,m-3),(-3,2*m-4),(m+t-5,m+t-2),(m-1,2*m-2)]
        O += [(x,m+x+1) for x in range(0,t-4,2)]
        O += [(x,m+x+3) for x in range(t-3,m-3,2)]
        O += [(x,m+x-3) for x in range(3,t-3,2)]
        O += [(x,m+x-1) for x in range(t-2,m-4,2)]
        E=[(-3,2*m-1),(t-2,t-1)]
        E += [(x,m+x) for x in range(t-2)]
        E += [(x,m+x-2) for x in range(t,m)]
    elif m%4==3 and m>=11:
        s=(m-3)//4
        O=[(1,m-3),(-3,2*m-1),(m+2*s-2,m+2*s),(m-1,2*m-2)]
        O += [(x,m+x+1) for x in range(0,m-3,2)]
        O += [(x,m+x-3) for x in range(3,2*s,2)]
        O += [(x,m+x+1) for x in range(2*s+1,m-3,2)]
        E=[(-3,m)] + [(x,m+x+(2 if x%2==0 else -2)) for x in range(m-1)]
    else:
        raise ValueError('require m=10 mod 12, or m>=11 and m=3 mod 4')
    return O,E

def block_path(m):
    O,E=matching(m); C=list(range(0,2*m-2,2))+[2*m-1];V={-3,*range(2*m)}
    assert sorted(x for p in O for x in p)==sorted(V-{m-2})
    assert sorted(x for p in E for x in p)==sorted(V-{2*m-2})
    assert sorted(a+b for a,b in O)==sorted(3*m-3-c for c in C)
    assert sorted(a+b for a,b in E)==sorted(3*m-4-c for c in C)
    maps=[dict(M+[(b,a) for a,b in M]) for M in (O,E)]
    p=[2*m-2]
    for j in range(2*m): p.append(maps[j%2][p[-1]])
    assert len(set(p))==len(p) and p[1]==m-1 and p[-1]==m-2 and set(p)==V
    return p

def labeling(m):
    p=block_path(m);k=3*m-2; e=[x+2*m+1 for x in p];h=(4*m+1)*k+1
    H=7*m*k+1;O=(7*m+1)*k+2;rows=[]
    for i in range(1,k+1):
        es=[(x+1)*k+1-i for x in e]
        vs=[]
        for j in range(2*m):
            c=(7*m-1 if j%2==0 else 7*m-2)-e[j]-e[j+1]
            vs.append(c*k+2*i-(j%2))
        vs.append((4*m+1)*k+i+1)
        es[0],vs[0]=vs[0],es[0]
        rows.append((es,vs))
    assert h+sum(e[0] for e,v in rows)==H!=O
    labels=[h]
    for e,v in rows:
        labels.extend(e+v)
        for j in range(2*m+1): assert v[j]+e[j]+(e[j+1] if j<2*m else 0)==(O if j%2==0 else H)
    assert sorted(labels)==list(range(1,(4*m+2)*k+2))
    return h,rows,H,O

def main():
    import argparse
    p=argparse.ArgumentParser();p.add_argument('--max-m',type=int,default=2000);p.add_argument('--literal-max',type=int,default=100);a=p.parse_args()
    count=literal=0
    for m in range(10,a.max_m+1):
        if m%12!=10 and m%4!=3:continue
        block_path(m);count+=1
        if m<=a.literal_max:labeling(m);literal+=1
    print('PASS',count,'explicit matching paths through m=',a.max_m,'with',literal,'literal checks through',a.literal_max)

if __name__=='__main__':main()

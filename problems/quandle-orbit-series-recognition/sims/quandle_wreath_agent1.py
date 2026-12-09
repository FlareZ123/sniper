from itertools import product

def mul1(g,h,m):
    a,b,e=g;c,d,f=h
    if e:c,d=d,c
    return ((a+c)%m,(b+d)%m,e^f)
def mul(g,h,b,d):return (mul1(g[0],h[0],b),mul1(g[1],h[1],d))
def group(b,d,s,t):
    a=((0,1,0),(t,0,1)); z=((s,0,1),(0,1,0)); e=((0,0,0),(0,0,0))
    seen={e};todo=[e]
    for g in todo:
        for h in (a,z):
            v=mul(g,h,b,d)
            if v not in seen:seen.add(v);todo.append(v)
    return a,z,todo

def check(b,d,s,t):
    a,z,G=group(b,d,s,t)
    good=True
    for g in G:
        if g[0][0]==g[0][2]==0 and mul(g,a,b,d)!=mul(a,g,b,d):good=False;break
        if g[1][0]==g[1][2]==0 and mul(g,z,b,d)!=mul(z,g,b,d):good=False;break
    exp=b<=4 and d<=4 and (d!=4 or s%2==1) and (b!=4 or t%2==1)
    assert good==exp,(b,d,s,t,good,exp)
    return good,len(G)
if __name__=='__main__':
    total=0
    for b,d in product((2,4,8,16),repeat=2):
        n=0;sizes=set()
        for s,t in product(range(b),range(d)):
            good,size=check(b,d,s,t);total+=1
            if good:n+=1;sizes.add(size)
        print(b,d,'valid',n,'orders',sorted(sizes))
    print('PASS',total,'carry pairs')

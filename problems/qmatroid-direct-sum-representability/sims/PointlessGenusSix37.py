# Elementary F9, F81 arithmetic; no dependency
def a(x,y): return (x%3+y%3)%3+3*((x//3+y//3)%3)
def m(x,y): return (x%3*(y%3)-(x//3)*(y//3))%3+3*((x%3*(y//3)+(x//3)*(y%3))%3)
assert 4 not in {m(i,i) for i in range(9)}
def add(x,y): return a(x%9,y%9)+9*a(x//9,y//9)
def mul(x,y):
    u,w=x%9,x//9; s,t=y%9,y//9
    return a(m(u,s),m(4,m(w,t)))+9*a(m(u,t),m(w,s))
def power(x,e):
    r=1
    while e:
        if e&1:r=mul(r,x)
        x=mul(x,x);e//=2
    return r
def ev(p,x):
    r=0
    for c in p[::-1]:r=add(mul(r,x),c)
    return r
f=[7,1,0,7,7];g=[1,1,0,5,1]
values=[]
for x in range(81):
    z=ev(g,x);assert z
    values.append(mul(ev(f,x),power(z,79)))
values.append(7)
counts=[0,0,0]
for h in values:
    t=0
    for _ in range(4):t=add(t,h);h=power(h,3)
    assert t in (1,2);counts[t]+=1
assert counts==[0,41,41]
print("PASS",counts)

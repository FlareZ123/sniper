from fractions import Fraction
S = {0, 3, 6, 9, 13, 16}
L = ('0101',)
raw = ('0101010100010100010101010010',
       '0001000101010101010001000101',
       '0100100010001000100010010010',
       '1001001000100010001001001000')
R = tuple(s[2:]+s[:2] for s in raw)
N = ((1,0),(-1,0),(0,1),(0,-1))
D2 = tuple((dx,dy) for dx in range(-2,3) for dy in range(-2,3) if abs(dx)+abs(dy)==2)
def check(code, valid, xs, ys):
    def sig(x,y):
        return {(x+dx,y+dy) for dx,dy in N if valid(x+dx,y+dy) and code(x+dx,y+dy)}
    count=0
    for x in xs:
        for y in ys:
            if code(x,y): continue
            a=sig(x,y)
            assert a,(x,y)
            for dx,dy in D2:
                xx,yy=x+dx,y+dy
                if valid(xx,yy) and not code(xx,yy):
                    assert a!=sig(xx,yy),(x,y,xx,yy,a)
            count+=1
    return count

def plane(x,y): return (x+5*y)%20 in S
assert all(not plane(x+dx,y+dy) for x in range(20) for y in range(4) if plane(x,y) for dx,dy in N)
assert {(-t+9)%20 for t in S}==S
print('plane',check(plane,lambda x,y:True,range(20),range(4)))
def half(cap,j):
    return lambda x,y: cap[x][y%len(cap[x])]=='1' if x<len(cap) else plane(j+x-len(cap),y)
for cap,j in ((L,2),(R,1)):
    print('half',len(cap),check(half(cap,j),lambda x,y:x>=0,range(len(cap)+3),range(len(cap[0]))), sum(s.count('1') for s in cap),len(cap[0]))
for w in (12,17,22,27,32):
    k=w-4
    def code(x,y):
        if x==0:return L[0][y%4]=='1'
        if x>=w-4:return R[w-1-x][(-y+(8-k)//5)%28]=='1'
        return plane(x+1,y)
    c=check(code,lambda x,y:0<=x<w,range(w),range(28))
    n=sum(code(x,y) for x in range(w) for y in range(28))
    assert Fraction(n,28)==Fraction(3*w,10)+Fraction(31,140)
    print('strip',w,c,n)

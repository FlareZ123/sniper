"""Direct integer-coordinate certificate, no DP or third-party dependencies."""
from fractions import Fraction as Q
from itertools import product

B = (1,4,10,0,5,2,8,5,0,10)
H = {
    6: ('0101', '1000'),
    7: ('010100010100', '010101010101', '100010001000'),
    8: ('1010', '0000', '0101', '1000'),
    9: ('10100100', '10101010', '00000000', '01010101', '10001000'),
    10: ('000101000101', '010010010010', '101010101010', '000000000000', '010101010101', '100010001000'),
}
V = {
    (0,1): ('00010100100100100101', '01001001010010010001', '01100001000100100100', '00100110010010001001'),
    (0,-1): ('10010010100010100100', '00101010101010001001', '10000000000100100100', '00110101010010010001'),
    (1,1): ('00100100100101000101', '01001001010101010100', '00100100000000001001', '10001001101010100100'),
    (1,-1): ('00101000101001001001', '10001010010010100100', '00100011000010001001', '01001001001100100100'),
    (2,1): ('10010010100010100100', '00101001001010001001', '10001000011000100100', '00100110010010010001'),
    (2,-1): ('10010010010100100100', '00101001010001001001', '10001010000100100100', '00100010110010001001'),
    (3,1): ('00100100100100101001', '01001001010010100010', '00100100010100001001', '01001001000101100100'),
    (3,-1): ('01010001010010010010', '00100101000100100101', '00001100010010010001', '11001001001000100100'),
}
DELTA={6:Q(1,5),7:Q(7,30),8:Q(1,10),9:Q(7,40),10:Q(1,6)}
NBR=((1,0),(-1,0),(0,1),(0,-1))
D2=tuple((a,b) for a,b in product(range(-2,3),repeat=2) if abs(a)+abs(b)==2)

def check(code,centers):
    """code returns None outside the graph, True for code, False for outside."""
    def sig(y,x):
        return frozenset((y+a,x+b) for a,b in NBR if code(y+a,x+b) is True)
    count=0
    for y,x in centers:
        if code(y,x) is not False: continue
        s=sig(y,x); assert s, ('empty',y,x)
        for a,b in D2:
            if code(y+a,x+b) is False:
                assert s!=sig(y+a,x+b),('collision',(y,x),(y+a,x+b),s)
        count+=1
    return count

def bulk(y,x): return bool((B[y%10]>>(x%4))&1)

def horizontal(w):
    w0=6+(w-6)%5; cap=H[w0]; h=len(cap); p=len(cap[0])
    def code(y,x):
        if not 0<=y<w: return None
        if y<h: return cap[y][x%p]=='1'
        return bulk(y-h+1,x)
    return code,h,p,w0

def vertical(j,d):
    cap=V[j,d]
    def code(y,x):
        # y = phase in the original vertical direction, x = inward distance.
        if x<0: return None
        if x<4: return cap[x][y%20]=='1'
        return bulk(y,j+d*(x-4))
    return code

def rectangle(w,n):
    horizontal_code,h,p,w0=horizontal(w)
    left=vertical(0,1) # first unchanged column x=4 has phase 0
    right=vertical((n-5)%4,-1)
    def code(y,x):
        if not (0<=y<w and 0<=x<n): return None
        if (y<h+3 or y>=w-4) and (x<7 or x>=n-7): return True
        if h<=y<w-1:
            if x<4: return left(y-h+1,x)
            if x>=n-4: return right(y-h+1,n-1-x)
        return horizontal_code(y,x)
    return code

def max_residual(seq):
    p=len(seq); avg=Q(sum(seq),p)
    return max(sum(seq[(i+j)%p]-avg for j in range(k)) for i in range(p) for k in range(p))

def main():
    cnt=check(bulk,product(range(10),range(4)))
    hres=Q(0); vres=Q(0)
    for w0 in H:
        for k in range(4):
            w=w0+5*k; code,h,p,_=horizontal(w)
            cnt+=check(code,product(range(w),range(p)))
            cols=[sum(code(y,x) for y in range(w)) for x in range(p)]
            assert Q(sum(cols),p)==Q(3*w,10)+DELTA[w0]
            hres=max(hres,max_residual(cols))
    for (j,d),cap in V.items():
        code=vertical(j,d)
        cnt+=check(code,product(range(20),range(8)))
        assert sum(s.count('1') for s in cap)==27
        seq=[sum(code(y,x)-bulk(y,j+d*(x-4)) for x in range(4)) for y in range(20)]
        assert sum(seq)==3
        vres=max(vres,max_residual(seq))
    # All later horizontal heights differ from one checked height by full
    # 10-row bulk cycles, which add exactly three code sites per column.
    # All later vertical depths have neighborhoods of the plane bulk.
    print('local outside centers checked:',cnt,'horizontal residual:',hres,'vertical residual:',vres)
    assert hres+2*vres+182 <= 200
    count=0
    for w,n in product(range(16,46),range(14,48)):
        code=rectangle(w,n); check(code,product(range(w),range(n)))
        size=sum(code(y,x) for y,x in product(range(w),range(n)))
        bound=Q(3*w*n,10)+DELTA[6+(w-6)%5]*n+Q(3*w,10)+200
        assert size<=bound
        count+=1
    print('rectangles checked:',count,'PASS')
if __name__=='__main__':main()

# Exact integer certificate for the uniform relative gap (Agent 43).
# k=(n-1)//2, n odd. The arrays w,v,d represent source lengths;
# dw,dv,dd their differences for the improved odd construction.
w=[1,7,33];v=[0,0,4];d=[0,0,0]; dw=[0,0,0];dv=[0,0,0];dd=[0,0,0]
for k in range(3,49):
    d.append(2*v[k-3]+2*d[k-2]+2 if k>=4 else 0)
    v.append(3*v[k-1]+2*v[k-2]+2*w[k-3]+d[k]+6)
    w.append(4*w[k-1]+2*v[k-1]+2*d[k]+5)
    dd.append(2*dv[k-3]+2*dd[k-2])
    dv.append(3*dv[k-1]+2*dv[k-2]+2*dw[k-3]+dd[k])
    dw.append(4*dw[k-1]+2*dv[k-1]+2*dd[k]+(2 if k==6 else 6 if k==8 else 0))
assert w[:12]==[1,7,33,145,629,2721,11765,50865,219909,950753,4110485,17771281]
assert dw[6:13]==[2,8,38,152,616,2520,10432]
assert all(8505*dw[k]>=w[k]+1 for k in range(6,49))
assert 8504*dw[40]<w[40]+1
for k in range(46,49):
    slacks=(8505*dd[k]-d[k],8505*dv[k]-(v[k]+1),8505*dw[k]-(w[k]+1))
    assert min(slacks)>=0
    print(2*k+1,*slacks)
print('PASS: all n>=13, gap >= (source length+1)/8505')

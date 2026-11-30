"""Exact cyclic rotation certificates at 95/24 and 99/25."""
from fractions import Fraction as Q
from bisect import bisect_right

WEIGHTS={
24:[1356531,1350776,1344345,1363774,1460975,1491307,1487733,1442674,1409165,1384948,1364849,1392075,1437180,1443900,1452164,1449496,1418006,1373889,1380470,1403443,1424256,1466314,1504093,1478899,1449529,1508175,1511403,1543282,1635603,1551772,1434765,1401867,1396931,1396767,1416316,1430423,1428547,1389563,1356018,1333844,1326828,1346656,1372533,1374028,1380064,1379077,1357292,1332101,1332631,1363920,1392092,1417928,1419321,1416479,1397833,1413452,1418050,1452737,1533610],
25:[1384405,1364666,1343820,1372677,1475910,1504324,1512481,1486942,1432263,1398872,1371503,1387309,1414431,1451654,1459357,1471114,1434411,1392028,1366267,1406575,1399490,1448683,1496971,1517889,1499310,1481836,1520699,1517681,1549763,1572740,1597118,1473352,1426686,1390982,1371862,1393495,1424420,1437810,1423374,1359421,1330872,1318345,1327617,1339859,1382340,1390413,1388457,1367794,1353127,1322294,1327451,1346772,1387061,1407177,1454796,1445594,1397268,1406365,1423243,1433292,1464415,1568916]
}

def inv(A):
    n=len(A);B=[r[:]+[Q(i==j) for j in range(n)] for i,r in enumerate(A)]
    for i in range(n):
        p=B[i][i];assert p>0;B[i]=[x/p for x in B[i]]
        for j in range(n):
            if j==i:continue
            c=B[j][i];B[j]=[x-c*y for x,y in zip(B[j],B[i])]
    return [r[n:] for r in B]

def check(A):
    A=[r[:] for r in A];worst=None
    for i in range(len(A)):
        p=A[i][i];assert p>0;worst=p if worst is None else min(worst,p)
        for j in range(i+1,len(A)):
            for k in range(j,len(A)):
                A[j][k]-=A[i][j]*A[i][k]/p;A[k][j]=A[j][k]
    return worst

def certify(q,values,scale=100000):
    b=4*q-1;t=Q(b,q);cuts=sorted({Q(i,q) for i in range(q+1)}|{Q(j,b) for j in range(b+1)})
    N=len(cuts)-1;assert len(values)==(N+1)//2 and min(values)>2*scale
    def lam(x):
        i=bisect_right(cuts,x)-1;assert 0<=i<N;return Q(values[min(i,N-1-i)],scale)
    C=8*(t*t+6*t-1)/(t-2)**2;worst=None
    for lo,hi in zip(cuts,cuts[1:]):
        u=(lo+hi)/2;S=[[Q(0) for j in range(q+1)] for i in range(q+1)]
        for i in range(q):S[i][i]=lam((i+u)/q)
        S[-1][-1]=q*C
        for i in range(q):
            ell=4 if i<q-1 else 3
            A=[[2+(2-lam((i+k*q+u)/b))/t**3 if k==j else Q(-1 if abs(k-j)==1 else 0) for j in range(ell)] for k in range(ell)]
            V=inv(A);D=[[V[k][j] for j in (0,ell-1)] for k in (0,ell-1)]
            B=[{i:Q(1),q:Q(1)},{(i+1)%q:Q(1),q:Q(-1)}]
            for k in range(2):
                for j in range(2):
                    for m,v in B[k].items():
                        for n,w in B[j].items():S[m][n]-=4*D[k][j]*v*w
        p=check(S);worst=p if worst is None else min(worst,p)
    return N,worst

if __name__=='__main__':
    for q,lower in ((24,Q(1,40)),(25,Q(23,100))):
        N,p=certify(q,WEIGHTS[q]);assert N==5*q-2 and p>lower
        print('PASS',q,N,'minimum pivot exceeds',lower)

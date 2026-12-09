from fractions import Fraction
N=200
classes=[[3,1],[9,8],[27,20],[81,11],[45,14],[63,32],[107,3],[111,2],[89,30],[97,86],[109,83],[21,21],[95,90],[39,18],[93,24],[113,87],[105,93],[51,48],[101,75],[99,81],[33,12],[69,33],[57,51],[91,23],[115,5],[83,39],[123,41],[87,72],[79,77],[85,38],[127,68],[73,56],[129,9],[137,54],[131,36],[103,50],[117,15],[125,6],[77,60],[75,66],[121,65],[133,29],[119,27],[71,69]]
assert len(classes)==44
assert len({m for m,r in classes})==len(classes)
assert min(m for m,r in classes)==3
a=[0]*(N+1)
for m,r in classes:
    assert m>1 and m%2==1 and 1<=r<=m and r+m<=N
    for j in range(r,N+1,m):
        assert a[j]==0
        a[j]=m
assert all(a[1:])
assert a[100]==3
h=sum(Fraction(1,m) for m,r in classes)
assert h==Fraction(448307221744195907464404936796535802728000040434,445304327600120140722530639880179236169182396125)
print("PASS: length",N,"classes",len(classes),"minimum",min(m for m,r in classes),"heft",h,float(h))

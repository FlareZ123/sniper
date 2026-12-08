// Exact rank-eight E-scattered mass in F_(5^9) by degree-three E-hyperplane sections.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using V4=array<int,4>; using V5=array<int,5>;
int p5[10]={1},plusT[125][125],mulT[125][125],negT[125],invT[125];
int add(int a,int b){return plusT[a][b];} int mul(int a,int b){return mulT[a][b];} int sub(int a,int b){return add(a,negT[b]);}
int divi(int a,int b){assert(b);return mul(a,invT[b]);}
int powE(int a,int n){int z=1;for(;n;n>>=1,a=mul(a,a))if(n&1)z=mul(z,a);return z;}
void initfield(){for(int i=1;i<10;++i)p5[i]=p5[i-1]*5;for(int a=0;a<125;++a)for(int b=0;b<125;++b){int x=a,y=b,z=0,m=1;for(int j=0;j<3;++j)z+=m*((x%5+y%5)%5),x/=5,y/=5,m*=5;plusT[a][b]=z;
 int c[5]{};for(int i=0;i<3;++i)for(int j=0;j<3;++j)c[i+j]+=(a/p5[i]%5)*(b/p5[j]%5); // T^3=-T-1
 for(int i=4;i>=3;--i){c[i-2]-=c[i];c[i-3]-=c[i];}z=0;for(int i=0;i<3;++i)z+=p5[i]*((c[i]%5+5)%5);mulT[a][b]=z;}
 for(int a=0;a<125;++a){negT[a]=mul(a,4);for(int b=1;b<125;++b)if(mul(a,b)==1){assert(!invT[a]);invT[a]=b;}if(a)assert(invT[a]);}for(int a=0;a<125;++a)assert(powE(a,125)==a);}
int rankF(vector<vector<int>> A,int n){int k=0;for(int j=0;j<n;++j){int i=k;while(i<(int)A.size()&&!A[i][j])++i;if(i==(int)A.size())continue;swap(A[i],A[k]);int t=invT[A[k][j]];for(int &x:A[k])x=x*t%5;for(i=k+1;i<(int)A.size();++i){t=A[i][j];for(int c=j;c<n;++c)A[i][c]=(A[i][c]-t*A[k][c]+25)%5;}if(++k==(int)A.size())break;}return k;}
vector<V4> points4;vector<pair<int,int>> planes;int pointid[625];
int code4(const V4&v){return v[0]+5*v[1]+25*v[2]+125*v[3];}
void initplanes(){fill(pointid,pointid+625,-1);for(int a=1;a<625;++a){V4 v{};int j=-1;for(int i=0;i<4;++i){v[i]=a/p5[i]%5;if(v[i])j=i;}if(v[j]!=1)continue;pointid[a]=points4.size();points4.push_back(v);}assert(points4.size()==156);
 for(int i=0;i<4;++i)for(int j=i+1;j<4;++j)for(int a=0;a<p5[i];++a)for(int b=0;b<p5[j];++b){if(b/p5[i]%5)continue;int u=pointid[p5[i]+a],v=pointid[p5[j]+b];assert(u>=0&&v>=0);planes.emplace_back(u,v);}assert(planes.size()==806);}
struct Jet {V4 v,d;};
// For each rank-two E-hyperplane u+alpha*v, alpha in E\\F, count rational
// zeros over E and whether they are simple. A degree-four divisor has an
// irreducible degree-three E-point iff it has exactly one simple E-point.
int countP(const vector<Jet>&J,int degree=4){int n=J.size();vector<vector<uint8_t>> vals(156,vector<uint8_t>(n)),ders=vals;for(int i=0;i<156;++i)for(int k=0;k<n;++k){int a=0,b=0;for(int j=0;j<4;++j){a=add(a,mul(points4[i][j],J[k].v[j]));b=add(b,mul(points4[i][j],J[k].d[j]));}vals[i][k]=a;ders[i][k]=b;}
 int total=0;for(auto [i,j]:planes){uint8_t cnt[125]{},bad[125]{};for(int k=0;k<n;++k){int u=vals[i][k],v=vals[j][k],du=ders[i][k],dv=ders[j][k];if(v){int a=divi(negT[u],v);if(a>=5){++cnt[a];if(!add(du,mul(a,dv)))bad[a]=1;}}else if(!u){for(int a=5;a<125;++a){++cnt[a];if(!add(du,mul(a,dv)))bad[a]=1;}}}for(int a=5;a<125;++a)if((degree==4&&cnt[a]==1&&!bad[a])||(degree==3&&cnt[a]==0))++total;}
 return 3*total;}
using T3=array<int,3>; T3 add3(T3 a,T3 b){for(int i=0;i<3;++i)a[i]=add(a[i],b[i]);return a;}
T3 mul3(T3 a,T3 b){T3 c{};for(int i=0;i<3;++i)for(int j=0;j<3-i;++j)c[i+j]=add(c[i+j],mul(a[i],b[j]));return c;}
T3 constant(int a){return {a,0,0};}
vector<pair<int,int>> curvepts(int a,int b,int lim){vector<pair<int,int>> P;for(int x=0;x<lim;++x){int f=add(add(powE(x,3),mul(a,x)),b);for(int y=0;y<lim;++y)if(mul(y,y)==f)P.emplace_back(x,y);}return P;}
vector<Jet> ellipticJ(int a,int b,int rx,int ry,const vector<pair<int,int>>&P){vector<Jet> J;for(auto [x,y]:P){T3 X={x,0,0},Y={y,0,0};int f1=add(mul(3,mul(x,x)),a);if(y){X[1]=1;Y[1]=divi(f1,mul(2,y));Y[2]=divi(sub(mul(3,x),mul(Y[1],Y[1])),mul(2,y));}else {assert(f1);Y[1]=1;X[2]=invT[f1];}
 array<T3,4> F;int z=0;if(rx<0){F={constant(1),X,Y,mul3(X,X)};}else{T3 G=add3(X,constant(negT[rx]));F={G,mul3(X,G),mul3(Y,G),add3(Y,constant(ry))};if(x==rx&&y==negT[ry]){z=1;for(auto f:F)assert(f[0]==0);}}
 Jet j;for(int i=0;i<4;++i){j.v[i]=F[i][z];j.d[i]=F[i][z+1];}assert(any_of(j.v.begin(),j.v.end(),[](int c){return c!=0;}));J.push_back(j);}
 if(rx<0)J.push_back({{0,0,0,1},{0,0,4,0}});else J.push_back({{0,0,4,0},{0,1,0,0}});return J;}
array<V5,4> hyperplane(V5 l){array<V5,4>B{};int p=0;while(!l[p])++p;assert(l[p]==1);int k=0;for(int i=0;i<5;++i)if(i!=p){B[k][i]=1;B[k][p]=(5-l[i])%5;++k;}return B;}
int sqrank(const array<V5,4>&B){vector<vector<int>> A;for(int i=0;i<4;++i)for(int j=i;j<4;++j){vector<int> v(9);for(int a=0;a<5;++a)for(int b=0;b<5;++b)v[a+b]=(v[a+b]+B[i][a]*B[j][b])%5;A.push_back(v);}return rankF(A,9);}
vector<Jet> rationalJ(const array<V5,4>&B,int degree=4){vector<Jet> J;for(int x=0;x<125;++x){Jet j{};for(int i=0;i<4;++i)for(int k=0;k<5;++k){j.v[i]=add(j.v[i],mul(B[i][k],powE(x,k)));if(k)j.d[i]=add(j.d[i],mul(k*B[i][k]%5,powE(x,k-1)));}assert(any_of(j.v.begin(),j.v.end(),[](int c){return c!=0;}));J.push_back(j);}Jet j;for(int i=0;i<4;++i)j.v[i]=B[i][degree],j.d[i]=B[i][degree-1];assert(any_of(j.v.begin(),j.v.end(),[](int c){return c!=0;}));J.push_back(j);return J;}

struct Rat {int64_t n=0,d=1;void plus(int64_t a,int64_t b){n=n*b+a*d;d*=b;int64_t g=gcd(n,d);n/=g;d/=g;}int64_t val()const{assert(d==1);return n;}};
int64_t n9pts(int t){int64_t s0=2,s1=t,s3=0;for(int n=2;n<=9;++n){int64_t v=t*s1-5*s0;s0=s1;s1=v;if(n==3)s3=v;}return 1953000-s1+s3;}
using V10=array<int,10>;
vector<V10> rels(const array<V5,4>&B){vector<V10>M(9);int j=0;for(int a=0;a<4;++a)for(int b=a;b<4;++b){for(int i=0;i<5;++i)for(int k=0;k<5;++k)M[i+k][j]=(M[i+k][j]+B[a][i]*B[b][k])%5;++j;}vector<int> piv;int n=0;for(int k=0;k<10&&n<9;++k){int i=n;while(i<9&&!M[i][k])++i;if(i==9)continue;swap(M[i],M[n]);int t=invT[M[n][k]];for(auto& x:M[n])x=x*t%5;for(i=0;i<9;++i)if(i!=n){t=M[i][k];for(int c=k;c<10;++c)M[i][c]=(M[i][c]-t*M[n][c]+25)%5;}piv.push_back(k);++n;}vector<V10>L;for(int k=0;k<10;++k){if(find(piv.begin(),piv.end(),k)!=piv.end())continue;V10 v{};v[k]=1;for(int i=0;i<n;++i)v[piv[i]]=(5-M[i][k])%5;L.push_back(v);}return L;}
// Type order: split, cone, nonsplit. Every nonzero relation of a
// nondegenerate degree-nine point is geometrically irreducible.
array<int,3> qtypes(const vector<V10>&L){array<int,3> n{};int d=L.size();for(int a=1;a<p5[d];++a){int k=d-1;while(!(a/p5[k]%5))--k;if(a/p5[k]%5!=1)continue;V10 Q{};for(int i=0;i<d;++i)for(int j=0;j<10;++j)Q[j]=(Q[j]+(a/p5[i]%5)*L[i][j])%5;int pts=0;for(auto v:points4){int s=0,j=0;for(int i=0;i<4;++i)for(int k=i;k<4;++k)s+=Q[j++]*v[i]*v[k];if(s%5==0)++pts;}int t=pts==36?0:pts==31?1:pts==26?2:-1;assert(t>=0);++n[t];}assert(n[0]+n[1]+n[2]==(p5[d]-1)/4);return n;}
pair<int,int> twice(int a,pair<int,int> P){auto [x,y]=P;if(x<0||!y)return {-1,0};int s=divi(add(mul(3,mul(x,x)),a),mul(2,y));int u=sub(mul(s,s),mul(2,x));int v=sub(mul(s,sub(x,u)),y);return {u,v};}
int main(){initfield();initplanes();Rat massIII;array<Rat,3> smoothAll{},smoothIII{};int models=0;for(int a=0;a<5;++a)for(int b=0;b<5;++b){
 if((4*a*a*a+27*b*b)%5==0)continue;++models;auto P=curvepts(a,b,125),R=curvepts(a,b,5);R.emplace_back(-1,0);int N=R.size(),t=6-N;int64_t sum=0;array<int64_t,3> sall{},siii{};for(auto [x,y]:R){int np=countP(ellipticJ(a,b,x,y,P));sum+=np;int c=0;for(auto S:R)if(twice(a,S)==make_pair(x,y))++c;assert((N-c)%2==0);int s=(N-c)/2,e=6-s-c;assert(s>=0&&e>=0);array<int,3> types{s,c,e};for(int k=0;k<3;++k){sall[k]+=types[k]*n9pts(t);siii[k]+=types[k]*np;}}
 int64_t d=4*N;massIII.plus(sum,d);for(int k=0;k<3;++k){smoothAll[k].plus(sall[k],d);smoothIII[k].plus(siii[k],d);}cout<<"smooth a="<<a<<" b="<<b<<" N="<<N<<" Epts="<<P.size()+1<<" sum="<<sum<<" contribution="<<sum<<"/"<<d<<"\n";}
 assert(models==20);cout<<"smooth classIII="<<massIII.val()<<"\n";
 int64_t singular=0;int nr=0;array<int,3> ranks{};array<int64_t,3> singAll{},singIII{};for(int z=1;z<3125;++z){V5 l{};int p=-1;for(int i=0;i<5;++i){l[i]=z/p5[i]%5;if(p<0&&l[i])p=i;}if(l[p]!=1)continue;auto B=hyperplane(l);int r=sqrank(B);assert(r>=7&&r<=9);++ranks[r-7];if(r!=8)continue;++nr;int np=countP(rationalJ(B));singular+=np;auto types=qtypes(rels(B));for(int k=0;k<3;++k){singAll[k]+=int64_t(types[k])*1953000;singIII[k]+=int64_t(types[k])*np;}}
 assert(nr==150&&ranks[0]==6&&ranks[2]==625);assert(singular%120==0);int64_t rank8III=massIII.val()+singular/120,rank8IV=12206250-rank8III;cout<<"singular normals="<<nr<<" sum="<<singular<<" classIII="<<singular/120<<"\n";cout<<"rank8 classIII="<<rank8III<<" classIV="<<rank8IV<<"\n";
 array<int64_t,3> weighted8III{},weighted8IV{},weighted8All{};for(int k=0;k<3;++k){assert(singAll[k]%120==0&&singIII[k]%120==0);weighted8All[k]=smoothAll[k].val()+singAll[k]/120;weighted8III[k]=smoothIII[k].val()+singIII[k]/120;weighted8IV[k]=weighted8All[k]-weighted8III[k];cout<<"rank8 type="<<k<<" all="<<weighted8All[k]<<" III="<<weighted8III[k]<<" IV="<<weighted8IV[k]<<"\n";}
 assert(accumulate(weighted8All.begin(),weighted8All.end(),int64_t(0))==6*12206250);assert(accumulate(weighted8IV.begin(),weighted8IV.end(),int64_t(0))==6*rank8IV);assert(accumulate(weighted8III.begin(),weighted8III.end(),int64_t(0))==6*rank8III);
 array<V5,4>B{};for(int i=0;i<4;++i)B[i][i]=1;int pIII=countP(rationalJ(B,3),3);assert(pIII%120==0);int64_t progIII=pIII/120,progIV=16275-progIII;auto progTypes=qtypes(rels(B));cout<<"progression III="<<progIII<<" IV="<<progIV<<" quadrics="<<progTypes[0]<<","<<progTypes[1]<<","<<progTypes[2]<<"\n";
 int64_t D=1953000,g=806,ee=120,N=3814443360000LL;array<int64_t,3> H={28800,60000,31200};array<int64_t,3>N2={2*ee*D,ee*D,0};array<int64_t,3>NIII={(g-12)*ee*D,(g-31)*ee*D,g*ee*D};array<int64_t,3> rank9IV{};for(int k=0;k<3;++k){assert((N-N2[k]-NIII[k])%H[k]==0);int64_t total=(N-N2[k]-NIII[k])/H[k];rank9IV[k]=total-weighted8IV[k]-progTypes[k]*progIV;cout<<"classIV type="<<k<<" weighted all="<<total<<" rank9="<<rank9IV[k]<<"\n";}
 assert(rank8IV+progIV+accumulate(rank9IV.begin(),rank9IV.end(),int64_t(0))==244125000);assert(NIII[2]%H[2]==0);int64_t sidonIII=NIII[2]/H[2]-weighted8III[2];assert(sidonIII+rank9IV[2]==92960460);cout<<"Sidon III="<<sidonIII<<" IV="<<rank9IV[2]<<"\n";cout<<"classIV total=244125000; after progression exclusion="<<244125000-progIV<<"\n";
}

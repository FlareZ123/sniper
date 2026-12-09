// Exact exclusion of two rank-three nine-position fibers, over F_5.
// g++ -O3 -std=c++17 two_nine31.cpp -o two_nine31
// ./two_nine31 [case=0..6]; without a case run all seven batches.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <string>
#include <vector>
using namespace std;
using Vec=array<int,4>; using Triple=array<Vec,3>; using Prof=array<int,8>;
using Mat=vector<vector<uint8_t>>;
int m(int x){return (x%5+5)%5;}
int par(int a,int b){return __builtin_popcount((unsigned)(a&b))%2;}
Vec add(Vec a,Vec b){for(int i=0;i<4;i++)a[i]=m(a[i]+b[i]);return a;}
Vec scale(Vec a,int s){for(int i=0;i<4;i++)a[i]=m(a[i]*s);return a;}
int id(Vec a){return ((a[0]*5+a[1])*5+a[2])*5+a[3];}
int deg(Vec a){return a[0]+a[1]+a[2]+a[3];}
const Vec e4{0,0,0,1};
const Triple stdbasis={Vec{1,0,0,0},Vec{0,1,0,0},Vec{0,0,1,0}};
const array<Vec,3> sig={Vec{4,3,2,0},Vec{3,3,3,0},Vec{4,2,3,0}};
vector<Vec> points; Mat EV;
// Exact elementary row operations on the augmented matrix.
bool consistent(Mat&A){
 int nr=A.size(),nc=A[0].size(),k=0,iv[5]={0,1,3,2,4};
 vector<uint8_t> mul[5];for(int c=0;c<5;c++)mul[c].resize(nc);
 for(int j=0;j<nc-1&&k<nr;j++){
  int i=k;while(i<nr&&!A[i][j])i++;if(i==nr)continue;
  swap(A[k],A[i]);auto&p=A[k];int c=iv[p[j]];
  for(int l=j;l<nc;l++)p[l]=p[l]*c%5;
  for(c=1;c<5;c++)for(int l=j;l<nc;l++)mul[c][l]=p[l]*c%5;
  for(i=k+1;i<nr;i++)if(int f=A[i][j]){
   auto&x=A[i];auto&y=mul[f];for(int l=j;l<nc;l++){
    int v=x[l]+5-y[l];x[l]=v>=5?v-5:v;
   }
  }k++;
 }
 for(int i=k;i<nr;i++)if(A[i].back())return false;return true;
}
vector<Vec> grid(int shape){
 set<Vec>s;
 for(int a=0;a<=(shape==0?4:3);a++)for(int b=0;b<=3;b++)
 for(int c=0;c<=(shape==1?3:2);c++)for(int d=0;d<=(shape==2?1:0);d++)
 if((a+b+c+d)%2==0)s.insert({m(a+d),m(b+4*d),m(c+d),0});
 return {s.begin(),s.end()};
}
Vec tf(Vec r,const Triple&v){return add(add(scale(v[0],r[0]),scale(v[1],r[1])),scale(v[2],r[2]));}
vector<Vec> tf(const vector<Vec>&s,const Triple&v){vector<Vec>out;for(Vec r:s)out.push_back(tf(r,v));return out;}
bool independent(Vec a,Vec b){for(int c=1;c<5;c++)if(scale(a,c)==b)return false;return true;}
vector<Vec> plane(int b,int c){vector<Vec>out;for(auto a:points)if(a[3]==0&&m(a[0]+b*a[1]+c*a[2])==0&&id(a)!=0)out.push_back(a);return out;}
bool proper_zero(const vector<Vec>&g,const vector<Vec>&h){set<int>s;for(auto u:g)if(id(u)!=0)s.insert(id(u));for(auto v:h)if(s.count(id(scale(v,-1))))return true;return false;}
struct Test{Prof p;vector<pair<int,int>>cols;};
vector<Test> tests(int g,int h){
 vector<int>O;for(int j=4;j<16;j++)if(j!=g&&j!=h)O.push_back(j);
 assert(O.size()==10);array<int,16>wm{};
 for(int w=0;w<16;w++)for(int j=0;j<10;j++)wm[w]|=par(w,O[j])<<j;
 set<Prof>opts;
 for(int K=0;K<1024;K++){
  Prof d;d.fill(-1);int s=5+__builtin_popcount((unsigned)K);
  for(int a=0;a<16;a++){
   int bb=2*par(a,g)+par(a,h),p=(s+par(a,g^h))%2;
   int z=11-__builtin_popcount((unsigned)(K^wm[a]));z-=(z-p+20)%2;
   d[2*bb+p]=max(d[2*bb+p],z);
  }opts.insert(d);
 }
 vector<Test>ret;
 for(auto p:opts){bool minimal=true;for(auto q:opts)if(p!=q){
  bool le=true;for(int j=0;j<8;j++)if(q[j]>p[j])le=false;if(le){minimal=false;break;}}
  if(!minimal)continue;Test t{p,{}};
  for(int b=0;b<4;b++)for(int j=0;j<625;j++)if(deg(points[j])<=p[2*b+deg(points[j])%2])t.cols.push_back({b,j});
  ret.push_back(move(t));
 }
 sort(ret.begin(),ret.end(),[](auto&a,auto&b){return a.cols.size()<b.cols.size();});return ret;
}
// Even-even and even-odd equations, with odd points obtained by complement.
bool joint(const vector<Vec>&g,const vector<Vec>&h,Vec sg,Vec sh,const vector<Test>&tt){
 vector<pair<int,int>>rows;
 for(int q=0;q<2;q++){set<int>ids;for(auto u:g)for(auto v:h)
  ids.insert(id(add(add(u,scale(sg,-3)),scale(add(v,scale(sh,-3)),q?-1:1))));
  for(int i:ids)rows.push_back({q,i});}
 int origin=id(scale(add(sg,sh),-3));
 for(auto&t:tt){Mat A;for(auto[q,i]:rows){vector<uint8_t>r;
  for(auto[b,j]:t.cols){int x=EV[i][j];r.push_back(q&&(b&1)&&x?5-x:x);}
  r.push_back(q==0&&i==origin);A.push_back(move(r));
 }if(!consistent(A))return false;}return true;
}
vector<Test>T0,T1;
struct Batch{
 int G,H,n=0,nz=0;vector<Vec>g,h0;
 Batch(int G,int H):G(G),H(H),g(grid(G)),h0(grid(H)){}
 void run(const Triple&v){n++;auto h=tf(h0,v);if(proper_zero(g,h))return;nz++;
  Vec sh=tf(sig[H],v);assert(!joint(g,h,sig[G],sh,T0));assert(!joint(g,h,sig[G],sh,T1));
 }
 void done(int a,int b){assert(n==a&&nz==b);cout<<"PASS shapes "<<G<<","<<H<<" geometries "<<n<<" zero-free "<<nz<<" both binary relations excluded\n"<<flush;}
};
void mutual(int G,int H){Batch B(G,H);auto W=plane(1,1);for(auto a:W)for(auto b:W)if(independent(a,b))B.run({e4,add(e4,a),add(e4,b)});B.done(480,480);}
void mixed01(){
 Batch B(0,1);auto W=plane(1,1);
 for(int k=1;k<5;k++){Vec d{0,k,m(-k),0};for(auto a:W)if(independent(d,a))B.run({e4,d,add(e4,a)});}B.done(80,80);
 Batch C(0,1);for(int c=0;c<5;c++)if(c!=1){auto P=plane(1,c);for(auto a:P)for(auto b:P)if(independent(a,b))C.run({e4,add(e4,a),add(e4,b)});}C.done(1920,1920);
}
void mixed00(int mode){
 Batch B(0,0);set<int>allow;for(string p:{"002","011","014","023","032","041","101","104","110","113","140","142","401","410","412","442"})allow.insert(id({p[0]-'0',p[1]-'0',p[2]-'0',0}));
 auto pairs_ok=[&](Triple v){for(int i=0;i<3;i++)for(int j=i;j<3;j++){Vec u=add(v[i],v[j]);if(u[3]==0&&!allow.count(id(u)))return false;}return true;};
 for(int c1=0;c1<5;c1++)for(int c2=0;c2<5;c2++){
  auto P=plane(c1,c2);vector<Vec>L;for(auto u:P)if(m(u[0]+u[1]+u[2])==1)L.push_back(u);bool ga=c1!=1||c2!=1;
  for(auto a:P)for(auto b:P)if(independent(a,b)){
   array<array<int,2>,625>co;for(auto&r:co)r={-1,-1};
   for(int i=0;i<5;i++)for(int j=0;j<5;j++)co[id(add(scale(a,i),scale(b,j)))]={i,j};
   if(ga){bool bad=false;for(auto w:L)if(co[id(w)][1]==0)bad=true;if(bad)continue;}
   for(int q2=0;q2<5;q2++)for(int q3=0;q3<5;q3++){
    bool ha=q2!=1||q3!=1;int cls=2*ga+ha;if(cls!=mode)continue;
    if(ha){bool ok=false;for(int c=1;c<5;c++)if(a[2]==m(c*(1-q2))&&b[2]==m(c*(1-q3)))ok=true;
     if(!ok)continue;if(q2!=1&&(a[0]!=0||m(a[1]+a[2])!=0))continue;}
    if(ga&&c1!=1){auto ij=co[id({m(-c1),1,0,0})];assert(ij[0]>=0);
     if(m(ij[0]+ij[1])!=0||m(q2*ij[0]+q3*ij[1])!=0)continue;}
    Triple hvs={e4,add(a,scale(e4,q2)),add(b,scale(e4,q3))};if(!pairs_ok(hvs))continue;
    bool ok=true;for(int i=0;i<3;i++)for(int j=i;j<3;j++){Vec w=add(stdbasis[i],stdbasis[j]);
     if(m(w[0]+c1*w[1]+c2*w[2])==0){auto ij=co[id(w)];assert(ij[0]>=0);
      Vec hco{m(-q2*ij[0]-q3*ij[1]),ij[0],ij[1],0};if(!allow.count(id(hco)))ok=false;}}
    if(ok)B.run(hvs);
   }
  }
 }B.done(mode==3?405:384,mode==3?137:384);
}
int main(int argc,char**argv){
 int pw[5][5];for(int i=0;i<5;i++){pw[i][0]=1;for(int j=1;j<5;j++)pw[i][j]=pw[i][j-1]*i%5;}
 for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)points.push_back({a,b,c,d});
 EV.assign(625,vector<uint8_t>(625));for(int i=0;i<625;i++)for(int j=0;j<625;j++){int z=1;for(int k=0;k<4;k++)z=z*pw[points[i][k]][points[j][k]]%5;EV[i][j]=z;}
 T0=tests(4,5);T1=tests(4,8);assert(T0.size()==10&&T1.size()==20);
 int c=argc>1?stoi(argv[1]):-1;assert(c>=-1&&c<=6);
 if(c<0||c==0){mutual(0,0);mutual(0,1);}
 if(c<0||c==1){mutual(1,1);mutual(2,1);}
 if(c<0||c==2){mutual(0,2);mutual(2,2);}
 if(c<0||c==3)mixed01();
 if(c<0||c==4)mixed00(1);
 if(c<0||c==5)mixed00(2);
 if(c<0||c==6)mixed00(3);
}

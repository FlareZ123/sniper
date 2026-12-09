// Exact exclusion of a rectangle nine-fiber and a seven-fiber, over F_5.
// g++ -O3 -std=c++17 rectangle_seven31.cpp -o rectangle_seven31
// Run shapes 0..5 with mode 0, and shape 0 with mode 1 (accessible).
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
  Prof d;d.fill(-1);int s=6+__builtin_popcount((unsigned)K);
  for(int a=0;a<16;a++){
   int bb=2*par(a,g)+par(a,h),p=(s+par(a,g^h))%2;
   int z=10-__builtin_popcount((unsigned)(K^wm[a]));z-=(z-p+20)%2;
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

struct Low{Prof p;int high;vector<pair<int,int>>cols;int sign;};
vector<Low> lows(int g,int h){
 // Keep actual masks and sign; choose degree-smallest low-column systems.
 vector<int>O;for(int j=4;j<16;j++)if(j!=g&&j!=h)O.push_back(j);array<int,16>wm{};for(int w=0;w<16;w++)for(int j=0;j<10;j++)wm[w]|=par(w,O[j])<<j;
 set<Prof>opts;vector<Low>ret;for(int K=0;K<1024;K++){Prof d;d.fill(-1);int s=6+__builtin_popcount((unsigned)K);for(int a=0;a<16;a++){int bb=2*par(a,g)+par(a,h),p=(s+par(a,g^h))%2;int z=10-__builtin_popcount((unsigned)(K^wm[a]));z-=(z-p+20)%2;d[2*bb+p]=max(d[2*bb+p],z);}if(!opts.insert(d).second)continue;array<int,4>n{};for(int b=0;b<4;b++)for(auto a:points)if(deg(a)<=d[2*b+deg(a)%2])n[b]++;int hi=max_element(n.begin(),n.end())-n.begin();Low t{d,hi,{},s%2?-1:1};for(int b=0;b<4;b++)if(b!=hi)for(int j=0;j<625;j++)if(deg(points[j])<=d[2*b+deg(points[j])%2])t.cols.push_back({b,j});ret.push_back(move(t));}
 // Only retain componentwise minimal low bounds for each high group.
 vector<Low>out;for(auto&p:ret){bool minimal=true;for(auto&q:ret)if(p.high==q.high&&p.sign==q.sign&&p.p!=q.p){bool le=true,lt=false;for(int j=0;j<8;j++)if(j/2!=p.high){if(q.p[j]>p.p[j])le=false;if(q.p[j]<p.p[j])lt=true;}if(le&&lt){minimal=false;break;}}if(minimal)out.push_back(p);}sort(out.begin(),out.end(),[](auto&a,auto&b){return a.cols.size()<b.cols.size();});return out;
}
vector<Vec> hgrid(int s,Vec&sig){
 static const Vec extras[]={Vec{1,1,4,0},Vec{1,2,3,0},Vec{2,2,2,0},Vec{3,4,4,0}};set<Vec>pts;
 int A=s==0||s==1?3:2,B=s==0?3:2,C=s==0?1:2,D=s<2?0:1;Vec v=s<2?Vec{0,0,0,0}:extras[s-2];sig=add({A,B,C,0},scale(v,D));
 for(int a=0;a<=A;a++)for(int b=0;b<=B;b++)for(int c=0;c<=C;c++)for(int d=0;d<=D;d++)if((a+b+c+d)%2==0)pts.insert(add({a,b,c,0},scale(v,d)));return {pts.begin(),pts.end()};
}
array<uint8_t,625> membership(const vector<Vec>&g,const vector<Vec>&h,Vec sg,Vec sh){array<uint8_t,625>mem{};for(auto u:g)for(auto v:h){Vec a=add(u,scale(sg,-3)),b=add(v,scale(sh,-3));for(int p=0;p<4;p++)mem[id(add(scale(a,p&2?-1:1),scale(b,p&1?-1:1)))]|=1<<p;}return mem;}
bool lowtest(const array<uint8_t,625>&mem,int x0,int x1,const Low&t){
 Mat A;bool nonzero=false;int hi=t.high;
 for(int i=0;i<625;i++){int b=mem[i];if(__builtin_popcount((unsigned)b)<2)continue;int p=__builtin_ctz((unsigned)b);b^=1<<p;auto rhs=[&](int q){return (q==0&&i==x0?1:q==3&&i==x1?t.sign:0)*(par(q,hi)?-1:1);};int rp=rhs(p);
 while(b){int q=__builtin_ctz((unsigned)b);b^=1<<q;int r=m(rhs(q)-rp);if(r)nonzero=true;vector<uint8_t>row;row.reserve(t.cols.size()+1);for(auto[k,j]:t.cols){int s=(par(q,k^hi)?-1:1)-(par(p,k^hi)?-1:1);row.push_back(m(s*EV[i][j]));}row.push_back(r);A.push_back(move(row));}
 }return !nonzero||consistent(A);
}
int main(int argc,char**argv){
 int pw[5][5];for(int i=0;i<5;i++){pw[i][0]=1;for(int j=1;j<5;j++)pw[i][j]=pw[i][j-1]*i%5;}for(int a=0;a<5;a++)for(int b=0;b<5;b++)for(int c=0;c<5;c++)for(int d=0;d<5;d++)points.push_back({a,b,c,d});EV.assign(625,vector<uint8_t>(625));for(int i=0;i<625;i++)for(int j=0;j<625;j++){int z=1;for(int k=0;k<4;k++)z=z*pw[points[i][k]][points[j][k]]%5;EV[i][j]=z;}
 int s=argc>1?atoi(argv[1]):0,mode=argc>2?atoi(argv[2]):0;Vec hs;auto g=grid(2),h0=hgrid(s,hs);auto tt=tests(4,8);auto lt=lows(4,8);cerr<<"low tests "<<lt.size()<<"\n";int total=0,nlow=0,nfull=0;assert(s>=0&&s<6&&mode>=0&&mode<=1);
 auto run=[&](const Triple&v){total++;auto h=tf(h0,v);if(proper_zero(g,h))return;Vec sh=tf(hs,v),x=scale(add(sig[2],sh),-3);auto mem=membership(g,h,sig[2],sh);bool ok=true;for(auto&t:lt)if(!lowtest(mem,id(x),id(scale(x,-1)),t)){ok=false;break;}if(!ok)return;nlow++;bool full=joint(g,h,sig[2],sh,tt);nfull+=full;if(full){cout<<"SURVIVE ";for(auto a:v)cout<<id(a)<<" ";cout<<"\n"<<flush;}};
 if(mode&1){assert(s==0);set<Vec>allow;for(string p:{"011","014","041","101","104","401"})allow.insert({p[0]-'0',p[1]-'0',p[2]-'0',0});for(auto a:points)if(a[3]==0&&a[2]==0&&id(a)!=0)for(auto b:points)if(b[3]==0&&b[2]!=0)for(int q=0;q<5;q++)if(q!=1){if(q==4&&(!allow.count(b)||!allow.count(add(a,b))))continue;run({e4,add(e4,a),add(b,scale(e4,q))});if(total%240==0)cerr<<total<<" low "<<nlow<<" full "<<nfull<<"\n";}}
 else {for(auto a:points)if(a[3]==0&&id(a)!=0)for(auto b:points)if(b[3]==0&&id(b)!=0&&independent(a,b)){run({e4,add(e4,a),add(e4,b)});if(total%240==0)cerr<<total<<" low "<<nlow<<" full "<<nfull<<"\n";}}
 assert(total==(mode==1?7214:14880));assert(nfull==0);
 const int expected[6]={232,48,0,0,0,0};assert(nlow==(mode==1?306:expected[s]));
 cout<<"TOTAL "<<total<<" low "<<nlow<<" full "<<nfull<<"\n";
}

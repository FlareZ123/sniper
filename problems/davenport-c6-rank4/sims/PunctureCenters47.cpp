// Independent rank-free punctured moment interpolation, polynomial-first.
// F_5^4, scalar RREF. Input: one 12-label base-five tuple per line; any
// old domain columns after those 12 labels are ignored. Output format
// matches PunctureDirect48.cpp (labels then 12 sizes and sorted domains).
// --compare checks the direct center-first method for all small-nullity cases.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <sstream>
#include <string>
#include <vector>
using namespace std;
using Vec=vector<int>; using V4=array<int,4>; using Tuple=array<int,12>;
const int N=625, M=35;
int mod(int a){a%=5;return a<0?a+5:a;}
int inv(int a){static const int z[5]={0,1,3,2,4};assert(a>0&&a<5);return z[a];}
V4 decode(int a){V4 v;for(int &x:v){x=a%5;a/=5;}return v;}
int encode(const V4&v){int a=0;for(int i=3;i>=0;i--)a=5*a+mod(v[i]);return a;}
int addCode(int a,int b){auto v=decode(a),w=decode(b);for(int i=0;i<4;i++)v[i]+=w[i];return encode(v);}
int scaleCode(int a,int s){auto v=decode(a);for(int& x:v)x*=s;return encode(v);}
V4 addVec(V4 a,const Vec& b,int s=1){assert(b.size()==4);for(int i=0;i<4;i++)a[i]=mod(a[i]+s*b[i]);return a;}
int addtab[N][N],mul[5][N],ev[N][M];
vector<V4> exps; vector<int> quad, masks;
int cub[10][4];
void init(){
 for(int d=0;d<=3;d++)for(int a=0;a<=d;a++)for(int b=0;b<=d-a;b++)for(int c=0;c<=d-a-b;c++){
  if(d==2)quad.push_back(exps.size());
  exps.push_back({a,b,c,d-a-b-c});
 }
 assert(exps.size()==M&&quad.size()==10);
 for(int j=0;j<10;j++)for(int k=0;k<4;k++){
  auto w=exps[quad[j]];w[k]++;auto it=find(exps.begin(),exps.end(),w);assert(it!=exps.end());cub[j][k]=it-exps.begin();
 }
 for(int a=0;a<N;a++){
  auto v=decode(a);
  for(int s=0;s<5;s++)mul[s][a]=scaleCode(a,s);
  for(int b=0;b<N;b++)addtab[a][b]=addCode(a,b);
  for(int j=0;j<M;j++){int r=1;for(int k=0;k<4;k++)for(int n=0;n<exps[j][k];n++)r=r*v[k]%5;ev[a][j]=r;}
 }
 for(int m=0;m<4096;m++){int x=0;for(int i=0;i<12;i++)if(m>>i&1)x^=4+i;if(!x)masks.push_back(m);}
 assert(masks.size()==256);
}
struct Space{bool ok;Vec origin;vector<Vec> dirs;};
// RREF from complete rows, with all pivots eliminated above and below.
// Independent of the echelon insertion implementation in A48.
Space affine(vector<Vec> a,int n){
 int nr=a.size(),r=0;vector<int> piv;
 for(auto& row:a)assert((int)row.size()==n+1);
 for(int c=0;c<n;c++){
  int t=r;while(t<nr&&!a[t][c])t++;if(t==nr)continue;
  swap(a[r],a[t]);int k=inv(a[r][c]);for(int j=c;j<=n;j++)a[r][j]=a[r][j]*k%5;
  for(int i=0;i<nr;i++)if(i!=r&&a[i][c]){int k=5-a[i][c];for(int j=c;j<=n;j++)a[i][j]=(a[i][j]+k*a[r][j])%5;}
  piv.push_back(c);r++;
 }
 for(int i=r;i<nr;i++)if(a[i][n])return {false,{}, {}};
 Vec x(n);for(int i=0;i<r;i++)x[piv[i]]=a[i][n];vector<Vec> ds;
 for(int c=0;c<n;c++)if(!binary_search(piv.begin(),piv.end(),c)){
  Vec d(n);d[c]=1;for(int i=0;i<r;i++)d[piv[i]]=mod(-a[i][c]);ds.push_back(move(d));
 }
 return {true,move(x),move(ds)};
}
template<class F> void enumerate(const Space& s,F callback){
 if(!s.ok)return;
 Vec x=s.origin;function<void(int)> rec=[&](int i){
  if(i==(int)s.dirs.size()){callback(x);return;}
  for(int j=0;j<5;j++){rec(i+1);for(int k=0;k<(int)x.size();k++)x[k]=(x[k]+s.dirs[i][k])%5;}
 };rec(0);
}
int eval(const Vec& q,int a){int r=0;for(int j=0;j<M;j++)r+=q[j]*ev[a][j];return r%5;}
int quadCoef(const Vec& q,int j,int k){return (exps[quad[j]][k]+1)*q[cub[j][k]]%5;}
Vec evenAt(const Vec&q,int c){Vec w(11);auto v=decode(c);
 for(int j=0;j<10;j++){int t=q[quad[j]];for(int k=0;k<4;k++)t+=quadCoef(q,j,k)*v[k];w[j]=t%5;}
 w[10]=eval(q,c);return w;
}
Space puncture(const Tuple& y,int g,int& fixed){
 fixed=0;for(int i=0;i<12;i++)if(i!=g)fixed=addtab[fixed][y[i]];
 vector<Vec>a;for(int m:masks)if(!(m>>g&1)){
  int x=0;for(int i=0;i<12;i++)if(m>>i&1)x=addtab[x][y[i]];x=mul[4][x];
  Vec r(ev[x],ev[x]+M);r.push_back(m==0);a.push_back(move(r));
 }assert(a.size()==128);return affine(move(a),M);
}
int labelFromCenter(int fixed,int c){return addtab[mul[4][fixed]][mul[3][c]];}
int centerFromLabel(int fixed,int z){return mul[2][addtab[fixed][z]];}
// All centers of a fixed cubic are one affine subspace, or empty:
// first kill the ten quadratic coefficients by a linear solve, then kill
// the constant by a single linear equation on that solution space.
void addPolynomialCenters(const Vec&q,int fixed,array<bool,N>&d){
 vector<Vec> a(10,Vec(5));for(int j=0;j<10;j++){
  for(int k=0;k<4;k++)a[j][k]=quadCoef(q,j,k);
  a[j][4]=mod(-q[quad[j]]);
 }
 Space c=affine(move(a),4);if(!c.ok)return;
 V4 c0{};copy(c.origin.begin(),c.origin.end(),c0.begin());int n=c.dirs.size();
 int q0=eval(q,encode(c0));Vec r(n+1);r[n]=mod(-q0);
 for(int j=0;j<n;j++)r[j]=mod(eval(q,encode(addVec(c0,c.dirs[j])))-q0);
 Space t=affine({r},n);enumerate(t,[&](const Vec&v){
  V4 w=c0;for(int j=0;j<n;j++)w=addVec(w,c.dirs[j],v[j]);int pos=encode(w);
  auto even=evenAt(q,pos);assert(all_of(even.begin(),even.end(),[](int x){return x==0;}));
  d[labelFromCenter(fixed,pos)]=true;
 });
}
array<bool,N> polynomialFirst(const Space& p,int fixed){array<bool,N>d{};
 enumerate(p,[&](const Vec&q){addPolynomialCenters(q,fixed,d);});return d;
}
array<bool,N> centerFirst(const Space& p,int fixed){array<bool,N>d{};if(!p.ok)return d;
 int n=p.dirs.size();for(int z=0;z<N;z++){
  int c=centerFromLabel(fixed,z);auto w=evenAt(p.origin,c);vector<Vec> a(11,Vec(n+1));
  for(int j=0;j<11;j++)a[j][n]=mod(-w[j]);
  for(int i=0;i<n;i++){auto b=evenAt(p.dirs[i],c);for(int j=0;j<11;j++)a[j][i]=b[j];}
  d[z]=affine(move(a),n).ok;
 }return d;
}
int main(int argc,char**argv){
 assert(argc>=2);bool compare=false;int maxNull=3;for(int i=2;i<argc;i++){
  string arg=argv[i];if(arg=="--compare")compare=true;else if(arg=="--max-nullity4")maxNull=4;else assert(false);
 }
 init();ifstream in(argv[1]);assert(in);string line;map<int,uint64_t> nullities,sizes;uint64_t cases=0,poly=0,checked=0,domains=0,total=0;
 while(getline(in,line)){
  if(line.empty())continue;
  istringstream is(line);Tuple y{};for(int&i:y){is>>i;assert(is&&i>=0&&i<N);}
  for(int x:y)cout<<x<<' ';
  for(int g=0;g<12;g++){
   int fixed;auto p=puncture(y,g,fixed);int r=p.ok?(int)p.dirs.size():-1;nullities[r]++;array<bool,N>d{};
   if(p.ok&&r<=maxNull){d=polynomialFirst(p,fixed);poly++;if(compare){assert(d==centerFirst(p,fixed));checked++;}}
   else d=centerFirst(p,fixed);
   int size=count(d.begin(),d.end(),true);sizes[size]++;total+=size;domains++;
   cout<<size<<' ';for(int x=0;x<N;x++)if(d[x])cout<<x<<' ';
  }cout<<'\n';cases++;
 }
 cerr<<"cases "<<cases<<" domains "<<domains<<" polynomial-first "<<poly<<" direct crosschecks "<<checked<<" total values "<<total<<'\n';
 for(auto[k,v]:nullities)cerr<<"nullity "<<k<<' '<<v<<'\n';
 for(auto[k,v]:sizes)cerr<<"size "<<k<<' '<<v<<'\n';
}

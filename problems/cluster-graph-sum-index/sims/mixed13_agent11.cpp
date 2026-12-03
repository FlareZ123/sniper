// Exact near-full mixed cube (13 of 16 rows) palette search.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <functional>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
constexpr int D=8;
using V=array<long long,D>;
using B=vector<V>;
using P=vector<vector<V>>;
V operator+(V a,const V&b){for(int i=0;i<D;i++)a[i]+=b[i];return a;}
V operator-(V a,const V&b){for(int i=0;i<D;i++)a[i]-=b[i];return a;}
V operator*(long long n,V a){for(auto&v:a)v*=n;return a;}
V unit(int i){V a{};a[i]=1;return a;}
int pivot(const V&x){for(int i=0;i<D;i++)if(x[i])return i;return D;}
bool zero(const V&x){return pivot(x)==D;}
V norm(V x){long long g=0;for(auto a:x)g=gcd(g,a);if(!g)return x;if(x[pivot(x)]<0)g=-g;for(auto&a:x)a/=g;return x;}
V lin(const V&x,const V&y,long long a,long long b){V v{};for(int i=0;i<D;i++){__int128 q=(__int128)a*x[i]-(__int128)b*y[i];assert(q<=INT64_MAX&&q>=-(__int128)INT64_MAX);v[i]=q;}return norm(v);}
V red(const B&b,V x){for(auto&r:b){int i=pivot(r);if(x[i])x=lin(x,r,r[i],x[i]);}return x;}
B insert(B b,V x){x=norm(red(b,x));if(zero(x))return b;int i=pivot(x);for(auto&r:b)if(r[i])r=lin(r,x,x[i],r[i]);b.push_back(x);sort(b.begin(),b.end(),[](auto&v,auto&w){return pivot(v)<pivot(w);});return b;}
bool eq(const B&b,const V&x,const V&y){return zero(red(b,x-y));}
bool valid(const B&b,const vector<V>&f){for(auto&v:f)if(zero(red(b,v)))return false;return true;}
void forbid(vector<V>&f,const vector<V>&v){for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)f.push_back(norm(v[i]-v[j]));}
struct Choice{array<V,2> x;array<V,5> y;int w,t;};
struct Solver{
 vector<array<V,3>> X;vector<vector<Choice>> ch;vector<V> basef;
 vector<array<V,2>> ex;vector<int> wpat,tpat;long long nodes=0,palnodes=0,eqbranches=0;
 int mode=0; // 0=P3+K2, 1=P5, 2=C4+isolated, 3=C4+pendant
 bool done(const B& b){cout<<"SURVIVOR rank "<<b.size()<<"\n";for(auto&r:b){for(auto v:r)cout<<v<<' ';cout<<'\n';}for(int i=0;i<(int)X.size();i++)cout<<wpat[i]<<','<<tpat[i]<<' ';cout<<endl;return true;}
 bool check(const B& b,const P& p){
  if(!valid(b,basef))return false;
  for(int j=0;j<2;j++)for(int k=0;k<(int)ex.size();k++)for(int i=0;i<k;i++)if(eq(b,ex[k][j],ex[i][j]))return false;
  for(auto&v:p)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(eq(b,v[i],v[j]))return false;
  return true;
 }
 bool palettes(const B&b,P& p,int row,const Choice&c,int j,int wm,int tm){
  palnodes++;
  if(j==5)return rows(b,p,row+1,wm,tm);
  int cap=mode==0?3:mode==1?(j<2?4:3):mode==2?(j<2?3:j==2?4:1):(j<2?4:j==2?3:1);
  // In P5 choice y order: X4+X2, X5+X3, X4+X1, X5+X1, X5+X2
  V y=c.y[j];
  for(auto&v:p[j])if(eq(b,v,y))return palettes(b,p,row,c,j+1,wm,tm);
  for(int k=0;k<(int)p[j].size();k++){
   B q=insert(b,y-p[j][k]);eqbranches++;
   if(check(q,p)&&palettes(q,p,row,c,j+1,wm,tm))return true;
  }
  if((int)p[j].size()<cap){p[j].push_back(y);if(palettes(b,p,row,c,j+1,wm,tm))return true;p[j].pop_back();}
  return false;
 }
 bool rows(const B&b,P&p,int i,int wm,int tm){
  nodes++;
  if(i==(int)X.size())return done(b);
  for(auto&c:ch[i]){
   if(c.w>wm+1||c.t>tm+1)continue;
   bool ok=true;for(auto&z:ex)for(int j=0;j<2;j++)if(eq(b,c.x[j],z[j]))ok=false;
   if(!ok)continue;
   ex.push_back(c.x);wpat.push_back(c.w);tpat.push_back(c.t);
   if(palettes(b,p,i,c,0,max(wm,c.w),max(tm,c.t)))return true;
   ex.pop_back();wpat.pop_back();tpat.pop_back();
  }
  return false;
 }
 bool run(){P p(5);return rows({},p,0,-1,-1);}
 Solver(int mask,int mode_):mode(mode_){
  vector<int> ids;for(int i=0;i<16;i++)if(mask>>i&1)ids.push_back(i);
  // Process C layers first, then A/B bits.
  sort(ids.begin(),ids.end(),[](int a,int b){return pair(a%4,a/4)<pair(b%4,b/4);});
  for(int i:ids){V A=i&8?unit(0):V{},Bv=i&4?unit(1):V{},C=i%4?unit(1+i%4):V{};X.push_back({A+Bv-C,A-Bv+C,Bv-A+C});}
  for(int j=0;j<3;j++){vector<V> f;for(auto&x:X)f.push_back(x[j]);forbid(basef,f);}
  basef.push_back(unit(0));basef.push_back(unit(1));
  forbid(basef,{V{},unit(2),unit(3),unit(4)});
  if(mode==0||mode==2){forbid(basef,{V{},unit(5),unit(6)});if(mode==0)basef.push_back(unit(7));}
  else{basef.push_back(unit(5));if(mode==1)basef.push_back(unit(6));}
  sort(basef.begin(),basef.end());basef.erase(unique(basef.begin(),basef.end()),basef.end());
  for(auto&x:X){vector<Choice> cs;
   for(int w=0;w<((mode==1||mode==3)?2:3);w++)for(int t=0;t<(mode>=2?1:2);t++){
    V W=w?unit(4+w):V{},T=t?unit(mode==1?6:7):V{};
    if(!mode){V z=2*W-x[0],q=2*T-z;cs.push_back({{z,q},{z+x[1],z+x[2],q+x[0],q+x[1],q+x[2]},w,t});}
    else if(mode>=2){V x4=V{}-x[0]-x[1]-x[2],z=2*W-x[0];cs.push_back({{z,x4},{z+x[1],z+x[2],z+x4,V{},V{}},w,t});}
    else{ // path: base coordinates X1,X2,X3, center X1=path 2, leaf X2=path 1, leaf X3=path 3
     V z=2*W-x[2],q=2*T-z;
     // High distance-two: path 2--4 (X1+z), path 3--5 (X3+q). Rest ternary.
     cs.push_back({{z,q},{z+x[0],q+x[2],z+x[1],q+x[0],q+x[1]},w,t});
    }
   }
   ch.push_back(cs);
  }
 }
};
int canonical(int mask,bool swapOK){int best=mask;array<int,4> p{0,1,2,3};do{for(int flipA=0;flipA<2;flipA++)for(int flipB=0;flipB<2;flipB++)for(int sw=0;sw<=int(swapOK);sw++){int x=0;for(int i=0;i<16;i++)if(mask>>i&1){int a=(i>>3)^flipA,b=((i>>2)&1)^flipB;if(sw)swap(a,b);x|=1<<(8*a+4*b+p[i%4]);}best=min(best,x);}}while(next_permutation(p.begin(),p.end()));return best;}
int main(int argc,char**argv){int mode=argc>1?atoi(argv[1]):0;int only=argc>2?atoi(argv[2]):-1;set<int> masks;for(int i=0;i<16;i++)for(int j=i+1;j<16;j++)for(int k=j+1;k<16;k++)masks.insert(canonical(65535^((1<<i)|(1<<j)|(1<<k)),mode!=1));cout<<"orbits "<<masks.size()<<endl;int index=0;long long total=0;for(int m:masks){if(only>=0&&index!=only){index++;continue;}cout<<"start "<<index<<" mask "<<m<<endl;Solver s(m,mode);if(s.run())return 1;total+=s.nodes;cout<<"excluded "<<index<<" nodes "<<s.nodes<<" palette "<<s.palnodes<<" equalities "<<s.eqbranches<<endl;index++;}cout<<"PASS "<<total<<endl;}

#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <map>
#include <set>
#include <fstream>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int D=10;
using V=array<long long,D>;using B=vector<V>;using P=vector<vector<V>>;using Mask=uint32_t;
V operator+(V a,const V&b){for(int i=0;i<D;i++)a[i]+=b[i];return a;}
V operator-(V a,const V&b){for(int i=0;i<D;i++)a[i]-=b[i];return a;}
V operator*(long long n,V a){for(auto&v:a)v*=n;return a;}
V unit(int i){assert(i<D);V a{};a[i]=1;return a;}
int pivot(const V&x){for(int i=0;i<D;i++)if(x[i])return i;return D;}
bool zero(const V&x){return pivot(x)==D;}
V norm(V x){long long g=0;for(auto a:x)g=gcd(g,a);if(!g)return x;if(x[pivot(x)]<0)g=-g;for(auto&a:x)a/=g;return x;}
V lin(const V&x,const V&y,long long a,long long b){V v{};for(int i=0;i<D;i++){__int128 q=(__int128)a*x[i]-(__int128)b*y[i];assert(q<=INT64_MAX&&q>=-(__int128)INT64_MAX);v[i]=q;}return norm(v);}
V red(const B&b,V x){for(auto&r:b){int i=pivot(r);if(x[i])x=lin(x,r,r[i],x[i]);}return x;}
B insert(B b,V x){x=norm(red(b,x));if(zero(x))return b;int i=pivot(x);for(auto&r:b)if(r[i])r=lin(r,x,x[i],r[i]);b.push_back(x);sort(b.begin(),b.end(),[](auto&v,auto&w){return pivot(v)<pivot(w);});return b;}
bool eq(const B&b,const V&x,const V&y){return zero(red(b,x-y));}
void forbid(vector<V>&f,const vector<V>&v){for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)f.push_back(norm(v[i]-v[j]));}
array<int,3> decode(int i){return {i/9,i/3%3,i%3};}
int encode(int a,int b,int c){return 9*a+3*b+c;}
struct Choice{array<V,2>x;array<V,5>y;int w,t;};
struct Solver{
 vector<array<V,3>> X;vector<vector<Choice>> ch;vector<V> basef;set<V> paletteGuards;vector<array<V,2>> ex;vector<int>wpat,tpat,ids;long long nodes=0,palnodes=0,eqbranches=0;int depth=0;map<B,int> guardcache;set<int> usedguards;
 bool done(const B& b){cout<<"SURVIVOR rank "<<b.size()<<"\n";for(auto&r:b){for(auto v:r)cout<<v<<' ';cout<<'\n';}for(int i=0;i<(int)X.size();i++)cout<<ids[i]<<":"<<wpat[i]<<','<<tpat[i]<<' ';cout<<endl;return true;}
 bool check(const B& b,const P& p){auto it=guardcache.find(b);int bad=-1;if(it==guardcache.end()){for(int i=0;i<(int)basef.size();i++)if(zero(red(b,basef[i]))){bad=i;break;}guardcache.emplace(b,bad);}else bad=it->second;if(bad>=0){usedguards.insert(bad);return false;}for(int j=0;j<2;j++)for(int k=0;k<(int)ex.size();k++)for(int i=0;i<k;i++)if(eq(b,ex[k][j],ex[i][j]))return false;for(auto&v:p)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(eq(b,v[i],v[j]))return false;return true;}
 bool palettes(const B&b,P& p,int row,const Choice&c,int j,int wm,int tm){
  palnodes++;if(j==5)return rows(b,p,row+1,wm,tm);V y=c.y[j];
  for(auto&v:p[j])if(eq(b,v,y))return palettes(b,p,row,c,j+1,wm,tm);
  for(int k=0;k<(int)p[j].size();k++){B q=insert(b,y-p[j][k]);eqbranches++;if(check(q,p)&&palettes(q,p,row,c,j+1,wm,tm))return true;}
  if((int)p[j].size()<3){p[j].push_back(y);if(palettes(b,p,row,c,j+1,wm,tm))return true;p[j].pop_back();}return false;
 }
 bool rows(const B&b,P&p,int i,int wm,int tm){nodes++;depth=max(depth,i);if(i==(int)X.size())return done(b);for(auto&c:ch[i]){if(c.w>wm+1||c.t>tm+1)continue;bool ok=true;for(auto&z:ex)for(int j=0;j<2;j++)if(eq(b,c.x[j],z[j]))ok=false;if(!ok)continue;ex.push_back(c.x);wpat.push_back(c.w);tpat.push_back(c.t);if(palettes(b,p,i,c,0,max(wm,c.w),max(tm,c.t)))return true;ex.pop_back();wpat.pop_back();tpat.pop_back();}return false;}
 bool run(){P p(5);return rows({},p,0,-1,-1);}
 Mask certificate(){Mask prefix=0,all=0;for(int k=0;k<(int)ids.size();k++){all|=1u<<ids[k];if(k<=depth)prefix|=1u<<ids[k];}vector<vector<Mask>> req;for(int g:usedguards){auto v=basef[g];if(paletteGuards.count(v))continue;vector<Mask> pairs;bool inside=false;for(int i=0;i<(int)ids.size();i++)for(int j=0;j<i;j++)for(int k=0;k<3;k++)if(norm(X[i][k]-X[j][k])==v){Mask m=(1u<<ids[i])|(1u<<ids[j]);if((m&prefix)==m)inside=true;pairs.push_back(m);break;}assert(!pairs.empty());if(!inside)req.push_back(pairs);}Mask extra=all&~prefix,best=all;for(Mask sub=extra;;sub=(sub-1)&extra){Mask m=sub|prefix;if(__builtin_popcount(m)<__builtin_popcount(best)){bool ok=true;for(auto&r:req){bool hit=false;for(auto q:r)if((q&m)==q){hit=true;break;}if(!hit){ok=false;break;}}if(ok)best=m;}if(!sub)break;}return best;}
 Solver(Mask mask){
  array<vector<V>,5> col;int d=0;for(int j=0;j<5;j++){col[j].push_back(V{});for(int k=1;k<3;k++)col[j].push_back(unit(d++));forbid(basef,col[j]);}
  paletteGuards.insert(basef.begin(),basef.end());
  for(int i=0;i<27;i++)if(mask>>i&1)ids.push_back(i);
  vector<int> count(3);for(int i:ids)count[decode(i)[2]]++;
  sort(ids.begin(),ids.end(),[&](int a,int b){auto x=decode(a),y=decode(b);return array<int,4>{-count[x[2]],x[2],x[0],x[1]}<array<int,4>{-count[y[2]],y[2],y[0],y[1]};});
  for(int i:ids){auto q=decode(i);V A=col[0][q[0]],Bv=col[1][q[1]],C=col[2][q[2]];X.push_back({A+Bv-C,A-Bv+C,Bv-A+C});}
  for(int j=0;j<3;j++){vector<V> f;for(auto&x:X)f.push_back(x[j]);forbid(basef,f);}sort(basef.begin(),basef.end());basef.erase(unique(basef.begin(),basef.end()),basef.end());
  for(auto&x:X){vector<Choice> cs;for(int w=0;w<3;w++)for(int t=0;t<3;t++){
   array<V,5> y{x[0],x[1],x[2],2*col[3][w]-x[0],2*col[4][t]-x[0]};
   Choice ch{{y[3],y[4]},{y[1]+y[3],y[2]+y[3],y[1]+y[4],y[2]+y[4],y[3]+y[4]},w,t};cs.push_back(ch);
  }ch.push_back(cs);}
 }
};
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):6;bool layer=argc>2&&atoi(argv[2]);int only=argc>3?atoi(argv[3]):-1;vector<Mask> ms;vector<array<int,27>> maps;array<int,3>a{0,1,2},b=a,c=a,s=a;do{do{do{do{array<int,27> q;for(int i=0;i<27;i++){auto d=decode(i);array<int,3> f{a[d[0]],b[d[1]],c[d[2]]};q[i]=encode(f[s[0]],f[s[1]],f[s[2]]);}maps.push_back(q);}while(next_permutation(s.begin(),s.end()));}while(next_permutation(c.begin(),c.end()));}while(next_permutation(b.begin(),b.end()));}while(next_permutation(a.begin(),a.end()));
 if(layer){for(Mask m=0;m<512;m++)if(__builtin_popcount(m)==N){Mask z=0;for(int i=0;i<9;i++)if(m>>i&1)z|=1u<<(i*3);ms.push_back(z);}}
 else {vector<uint64_t> seen((1u<<27)/64);for(Mask m=(1u<<N)-1;m<(1u<<27);){if(!(seen[m/64]>>(m%64)&1)){Mask best=m;for(auto&q:maps){Mask z=0;for(Mask x=m;x;x&=x-1)z|=1u<<q[__builtin_ctz(x)];seen[z/64]|=1ULL<<(z%64);best=min(best,z);}ms.push_back(best);}Mask c=m&-m,r=m+c;if(!r)break;m=(((r^m)>>2)/c)|r;}}
 cerr<<"masks "<<ms.size()<<endl;long long nodes=0;int no=0,yes=0,reused=0;array<unordered_set<Mask>,28> excluded;vector<int> sizes;vector<pair<Mask,vector<V>>> proofs;for(int j=0;j<(int)ms.size();j++){if(only>=0&&j!=only)continue;Mask m=ms[j];bool skip=false;for(int k:sizes){if(k>N)continue;vector<int> bits;for(Mask x=m;x;x&=x-1)bits.push_back(__builtin_ctz(x));for(Mask z=(1u<<k)-1;z<(1u<<N);){Mask t=0;for(Mask x=z;x;x&=x-1)t|=1u<<bits[__builtin_ctz(x)];if(excluded[k].count(t)){skip=true;break;}Mask c=z&-z,r=z+c;if(!r)break;z=(((r^z)>>2)/c)|r;}if(skip)break;}if(skip){reused++;continue;}Solver sol(m);bool ok=sol.run();nodes+=sol.nodes;no+=!ok;yes+=ok;if(!layer&&ok)return 1;if(!ok){Mask pm=sol.certificate();int k=__builtin_popcount(pm);if(excluded[k].empty())sizes.push_back(k);for(auto&q:maps){Mask z=0;for(Mask x=pm;x;x&=x-1)z|=1u<<q[__builtin_ctz(x)];excluded[k].insert(z);}if(no%10==0||no<=10)cerr<<"mask "<<j<<" "<<m<<" cert "<<pm<<" size "<<k<<" depth "<<sol.depth<<" nodes "<<sol.nodes<<" totals "<<no<<" "<<yes<<" reused "<<reused<<" rownodes "<<nodes<<endl;}}cerr<<"done "<<no<<" "<<yes<<" reused "<<reused<<" nodes "<<nodes<<endl;}

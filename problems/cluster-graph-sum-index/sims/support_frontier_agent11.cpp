// Exact palette-profile search for the five-column support inequality.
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
#include <vector>
using namespace std;
constexpr int D=16;
using V=array<long long,D>;using B=vector<V>;using P=vector<vector<V>>;
using Profile=array<int,10>;
const array<pair<int,int>,10> edges={{{0,1},{0,2},{0,3},{0,4},{1,2},{1,3},{1,4},{2,3},{2,4},{3,4}}};
int edge(int i,int j){if(i>j)swap(i,j);for(int k=0;k<10;k++)if(edges[k]==pair(i,j))return k;abort();}
long long product(const Profile&p){long long x=1;for(int a:p)x*=a;return x;}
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
bool valid(const B&b,const vector<V>&f){for(auto&v:f)if(zero(red(b,v)))return false;return true;}
void forbid(vector<V>&f,const vector<V>&v){for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)f.push_back(norm(v[i]-v[j]));}
vector<array<int,10>> vertex_perms(){vector<array<int,10>> out;array<int,5> p{0,1,2,3,4};do{array<int,10> q;for(int k=0;k<10;k++)q[k]=edge(p[edges[k].first],p[edges[k].second]);out.push_back(q);}while(next_permutation(p.begin(),p.end()));return out;}
const auto perms=vertex_perms();
Profile canon(const Profile&p){Profile best=p;for(auto&q:perms){Profile r;for(int k=0;k<10;k++)r[k]=p[q[k]];best=min(best,r);}return best;}
vector<Profile> profiles(int N){
 long long limit=1LL*N*N*N*N;set<Profile> all;
 for(int E=0;E<1024;E++){
  Profile base;for(int k=0;k<10;k++)base[k]=(E>>k&1)?2:3;
  bool good=true;
  for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)for(int k=j+1;k<5;k++){
   array<int,3> t{edge(i,j),edge(i,k),edge(j,k)};int c=0;for(int e:t)c+=E>>e&1;
   if(c==3)good=false;
   if(c==2)for(int e:t)if(!(E>>e&1))base[e]=max(base[e],(N+3)/4);
  }
  if(!good)continue;
  if(__builtin_popcount((unsigned)E)==6)for(int k=0;k<10;k++)if(!(E>>k&1))base[k]=max(base[k],(N+2)/3);
  if(product(base)>=limit||canon(base)!=base)continue;
  Profile p=base;
  function<void(int,long long)> dfs=[&](int i,long long prod){
   if(i==10){for(int a=0;a<5;a++)for(int b=a+1;b<5;b++)for(int c=b+1;c<5;c++)if(p[edge(a,b)]*p[edge(a,c)]*p[edge(b,c)]<N)return;all.insert(canon(p));return;}
   if(E>>i&1){dfs(i+1,prod);return;}
   long long rest=prod/base[i];for(int c=base[i];rest*c<limit;c++){p[i]=c;dfs(i+1,rest*c);}p[i]=base[i];
  };dfs(0,product(base));
 }
 vector<Profile> a(all.begin(),all.end()),mx;
 sort(a.begin(),a.end(),[](auto&x,auto&y){return pair(product(x),x)>pair(product(y),y);});
 for(auto&p:a){bool covered=false;for(auto&q:mx){for(auto&r:perms){bool ok=true;for(int i=0;i<10;i++)if(p[i]>q[r[i]]){ok=false;break;}if(ok){covered=true;break;}}if(covered)break;}if(!covered)mx.push_back(p);}
 sort(mx.begin(),mx.end());cout<<"profiles "<<all.size()<<" maximal "<<mx.size()<<endl;return mx;
}
struct Spec{
 Profile p;array<int,5> order;array<int,5> caps;array<int,2> anchors;array<pair<int,int>,5> rem;array<int,5> limit;int dim=0;
 Spec(Profile p_):p(p_){
  // Minimize triangle product, then basis product and largest palette cap.
  array<int,5> ord{0,1,2,3,4};array<long long,5> best{INT64_MAX,INT64_MAX,INT64_MAX,INT64_MAX,INT64_MAX};
  do{for(int a=0;a<3;a++)for(int b=0;b<4;b++){
   array<int,5> c{p[edge(ord[0],ord[1])],p[edge(ord[0],ord[2])],p[edge(ord[1],ord[2])],p[edge(ord[a],ord[3])],p[edge(ord[b],ord[4])]};
   if(c[0]>c[1]||c[1]>c[2])continue;
   long long tri=1LL*c[0]*c[1]*c[2],bas=tri*c[3]*c[4];array<long long,5> score{tri,bas,max(c[3],c[4]),c[3],c[4]};
   if(score<best){best=score;order=ord;caps=c;anchors={a,b};}
  }}while(next_permutation(ord.begin(),ord.end()));
  set<pair<int,int>> used{{0,1},{0,2},{1,2},{anchors[0],3},{anchors[1],4}};
  vector<pair<int,int>> r;for(auto e:edges)if(!used.count(e))r.push_back(e);
  assert(r.size()==5);
  sort(r.begin(),r.end(),[&](auto x,auto y){return pair(p[edge(order[x.first],order[x.second])],x)<pair(p[edge(order[y.first],order[y.second])],y);});
  for(int j=0;j<5;j++){rem[j]=r[j];limit[j]=p[edge(order[r[j].first],order[r[j].second])];}
  for(int c:caps)dim+=c-1;
 }
 int size()const{return caps[0]*caps[1]*caps[2];}
 array<int,3> decode(int i)const{return {i/(caps[1]*caps[2]),i/caps[2]%caps[1],i%caps[2]};}
 int encode(int a,int b,int c)const{return (a*caps[1]+b)*caps[2]+c;}
};
using Mask=uint64_t;
vector<Mask> masks(const Spec&s,int N){
 int M=s.size();assert(M<64&&M>=N);
 vector<vector<int>> maps;vector<int>a(s.caps[0]),b(s.caps[1]),c(s.caps[2]);iota(a.begin(),a.end(),0);iota(b.begin(),b.end(),0);iota(c.begin(),c.end(),0);
 do{do{do{vector<int> q(M);for(int i=0;i<M;i++){auto d=s.decode(i);q[i]=s.encode(a[d[0]],b[d[1]],c[d[2]]);}maps.push_back(q);}while(next_permutation(c.begin(),c.end()));}while(next_permutation(b.begin(),b.end()));}while(next_permutation(a.begin(),a.end()));
 // Enumerate deleted cells (few when near saturation); use label permutation orbit.
 set<Mask> out,seen;Mask full=(Mask(1)<<M)-1;
 function<void(int,int,Mask)> dfs=[&](int i,int left,Mask missing){if(left==0){if(seen.count(missing))return;Mask best=missing;for(auto&q:maps){Mask z=0;for(Mask m=missing;m;m&=m-1)z|=Mask(1)<<q[__builtin_ctzll(m)];seen.insert(z);best=min(best,z);}out.insert(full^best);return;}for(int k=i;k<=M-left;k++)dfs(k+1,left-1,missing|(Mask(1)<<k));};dfs(0,M-N,0);
 return vector<Mask>(out.begin(),out.end());
}
struct Choice{array<V,2>x;array<V,5>y;int w,t;};
struct Solver{
 const Spec&s;vector<array<V,3>> X;vector<vector<Choice>> ch;vector<V> basef;vector<array<V,2>> ex;vector<int>wpat,tpat,ids;long long nodes=0,palnodes=0,eqbranches=0;int depth=0;map<B,int> guardcache;set<int> usedguards;
 bool done(const B& b){cout<<"SURVIVOR rank "<<b.size()<<"\n";for(auto&r:b){for(auto v:r)cout<<v<<' ';cout<<'\n';}for(int i=0;i<(int)X.size();i++)cout<<wpat[i]<<','<<tpat[i]<<' ';cout<<endl;return true;}
 bool check(const B& b,const P& p){auto it=guardcache.find(b);int bad=-1;if(it==guardcache.end()){for(int i=0;i<(int)basef.size();i++)if(zero(red(b,basef[i]))){bad=i;break;}guardcache.emplace(b,bad);}else bad=it->second;if(bad>=0){usedguards.insert(bad);return false;}for(int j=0;j<2;j++)for(int k=0;k<(int)ex.size();k++)for(int i=0;i<k;i++)if(eq(b,ex[k][j],ex[i][j]))return false;for(auto&v:p)for(int i=0;i<(int)v.size();i++)for(int j=0;j<i;j++)if(eq(b,v[i],v[j]))return false;return true;}
 bool palettes(const B&b,P& p,int row,const Choice&c,int j,int wm,int tm){
  palnodes++;if(j==5)return rows(b,p,row+1,wm,tm);V y=c.y[j];
  for(auto&v:p[j])if(eq(b,v,y))return palettes(b,p,row,c,j+1,wm,tm);
  for(int k=0;k<(int)p[j].size();k++){B q=insert(b,y-p[j][k]);eqbranches++;if(check(q,p)&&palettes(q,p,row,c,j+1,wm,tm))return true;}
  if((int)p[j].size()<s.limit[j]){p[j].push_back(y);if(palettes(b,p,row,c,j+1,wm,tm))return true;p[j].pop_back();}return false;
 }
 bool rows(const B&b,P&p,int i,int wm,int tm){nodes++;depth=max(depth,i);if(i==(int)X.size())return done(b);for(auto&c:ch[i]){if(c.w>wm+1||c.t>tm+1)continue;bool ok=true;for(auto&z:ex)for(int j=0;j<2;j++)if(eq(b,c.x[j],z[j]))ok=false;if(!ok)continue;ex.push_back(c.x);wpat.push_back(c.w);tpat.push_back(c.t);if(palettes(b,p,i,c,0,max(wm,c.w),max(tm,c.t)))return true;ex.pop_back();wpat.pop_back();tpat.pop_back();}return false;}
 bool run(){P p(5);return rows({},p,0,-1,-1);}
 Solver(const Spec&s_,Mask mask):s(s_){
  assert(s.dim<=D);array<vector<V>,5> col;int d=0;for(int j=0;j<5;j++){col[j].push_back(V{});for(int k=1;k<s.caps[j];k++)col[j].push_back(unit(d++));forbid(basef,col[j]);}
  for(int i=0;i<s.size();i++)if(mask>>i&1)ids.push_back(i);
  // Largest C layers first, then A/B bits, regardless of canonical representative.
  vector<int> count(s.caps[2]);for(int i:ids)count[s.decode(i)[2]]++;
  sort(ids.begin(),ids.end(),[&](int a,int b){auto x=s.decode(a),y=s.decode(b);return array<int,4>{-count[x[2]],x[2],x[0],x[1]}<array<int,4>{-count[y[2]],y[2],y[0],y[1]};});
  for(int i:ids){auto q=s.decode(i);V A=col[0][q[0]],Bv=col[1][q[1]],C=col[2][q[2]];X.push_back({A+Bv-C,A-Bv+C,Bv-A+C});}
  for(int j=0;j<3;j++){vector<V> f;for(auto&x:X)f.push_back(x[j]);forbid(basef,f);}sort(basef.begin(),basef.end());basef.erase(unique(basef.begin(),basef.end()),basef.end());
  for(auto&x:X){vector<Choice> cs;for(int w=0;w<s.caps[3];w++)for(int t=0;t<s.caps[4];t++){
   array<V,5> y{x[0],x[1],x[2],V{},V{}};y[3]=2*col[3][w]-y[s.anchors[0]];y[4]=2*col[4][t]-y[s.anchors[1]];
   Choice ch{{y[3],y[4]},{},w,t};for(int j=0;j<5;j++)ch.y[j]=y[s.rem[j].first]+y[s.rem[j].second];cs.push_back(ch);
  }ch.push_back(cs);}
 }
};
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):14;int only=argc>2?atoi(argv[2]):-1,onlymask=argc>3?atoi(argv[3]):-1;auto ps=profiles(N);long long total=0;int tested=0;for(int i=0;i<(int)ps.size();i++){
 if(only>=0&&i!=only)continue;auto&p=ps[i];Spec s(p);cout<<"profile "<<i<<" ";for(int c:p)cout<<c<<' ';cout<<"product "<<product(p)<<" basis ";for(int c:s.caps)cout<<c<<' ';cout<<" anchors "<<s.anchors[0]<<' '<<s.anchors[1]<<" rem ";for(int c:s.limit)cout<<c<<' ';cout<<endl;
 if(s.dim>D||s.size()>=64){cerr<<"Unsupported dimension or base size"<<endl;return 2;}if(s.size()<N)continue;auto ms=masks(s,N);cout<<"orbits "<<ms.size()<<endl;long long nodes=0,pnodes=0,eqnodes=0,skips=0;vector<pair<Mask,vector<V>>> proofs;for(int j=0;j<(int)ms.size();j++){
  if(onlymask>=0&&onlymask!=j)continue;Solver sol(s,ms[j]);bool reused=false;for(auto&pr:proofs)if((pr.first&ms[j])==pr.first&&includes(sol.basef.begin(),sol.basef.end(),pr.second.begin(),pr.second.end())){reused=true;break;}if(reused){skips++;continue;}if(sol.run()){cout<<"mask "<<j<<" "<<ms[j]<<endl;return 1;}nodes+=sol.nodes;pnodes+=sol.palnodes;eqnodes+=sol.eqbranches;Mask pm=0;for(int k=0;k<=sol.depth&&k<(int)sol.ids.size();k++)pm|=Mask(1)<<sol.ids[k];vector<V> gf;for(int k:sol.usedguards)gf.push_back(sol.basef[k]);proofs.push_back({pm,gf});
 }cout<<"EXCLUDED "<<i<<" row nodes "<<nodes<<" palette "<<pnodes<<" equalities "<<eqnodes<<" reused "<<skips<<endl;total+=nodes;tested++;
 }cout<<"PASS profiles "<<tested<<" total row nodes "<<total<<endl;}

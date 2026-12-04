// Independent exact GTT root-order face enumeration. Agent 59.
// g++ -O3 -std=c++17 gtt59_faces.cpp -o gtt59_faces
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using ll=long long; using Rat=boost::multiprecision::cpp_rational; using U=uint64_t;
constexpr int M=18;
using State=array<int8_t,M>;
struct Hash { size_t operator()(const State &s) const { U h=0xcbf29ce484222325ULL;for(auto v:s) h=(h^uint8_t(v))*0x100000001b3ULL;return h; } };
struct Pair { int a,b; }; // signed variable indices, each in +/- [1,K]
using Triple=array<int,3>;
using Row=array<int8_t,M>;
struct Sol { array<ll,M> x{}; ll d=1; }; // common denominator for centered coordinates
struct Counters { U posets=0, usable=0, states=0, tested=0,bases=0,invertible=0,patterns=0,strict=0,valid=0,cachehits=0; } C;
int N,K; vector<Pair> two;vector<Triple> three;
unordered_set<State,Hash> seen;
// Cache all strict-box, type-3-feasible intersections for a given compressed row set.
unordered_map<string,vector<Sol>> cache;
map<ll,U> grids; set<ll> reported;
uint32_t posetmask;vector<pair<int,int>> edges;vector<int> idx;
int sign(int x){return x<0?-1:1;}
int label(const State&s,int v){return sign(v)*s[abs(v)-1];}
int node(int v){return v>0?2*v-1:-2*v;}
int value(int i){return i%2?(i+1)/2:-i/2;}
int canonical(State&s){int id[M+1]={};int k=0;for(int i=0;i<K;i++){int v=s[i];if(!v)continue;int a=abs(v);if(!id[a])id[a]=sign(v)*++k;s[i]=sign(v)*id[a];}return k;}
void equalize(State&s,int a,int b){ // labels a and b are to have equal value
 if(a==b)return;
 if(a==0)swap(a,b);
 if(b==0 || a==-b){for(int i=0;i<K;i++)if(abs(s[i])==abs(a))s[i]=0;return;}
 for(int i=0;i<K;i++)if(abs(s[i])==abs(a))s[i]=sign(s[i])*sign(a)*b;
}
// Close a state by SCCs of the order constraints. Return the quotient reachability.
vector<U> close(State&s,int&k){
 k=canonical(s);
 while(true){
  int t=2*k+1;vector<U> reach(t);for(int i=0;i<t;i++)reach[i]=1ULL<<i;
  for(auto p:two){int a=label(s,p.a),b=label(s,p.b);reach[node(a)]|=1ULL<<node(-b);reach[node(b)]|=1ULL<<node(-a);}
  for(int j=0;j<t;j++)for(int i=0;i<t;i++)if(reach[i]>>j&1)reach[i]|=reach[j];
  // Map every SCC to its lowest node; opposite SCCs are paired by negation.
  int rep[2*M+1];bool change=false;
  for(int i=0;i<t;i++){rep[i]=i;for(int j=0;j<i;j++)if((reach[i]>>j&1)&&(reach[j]>>i&1)){rep[i]=j;change=true;break;}}
  if(!change)return reach;
  int lab[2*M+1]={},newk=0;
  for(int i=1;i<t;i++)if(rep[i]==i){int mate=rep[node(-value(i))];if(mate!=i && mate!=0 && !lab[i]){lab[i]=++newk;lab[mate]=-newk;}}
  for(int i=0;i<K;i++)s[i]=lab[rep[node(s[i])]];
  k=canonical(s);
 }
}
vector<Row> compressed(const State&s){vector<Row> r;for(auto t:three){Row a{};for(int v:t){int l=label(s,v);if(l)a[abs(l)-1]+=sign(l);}int norm=0;for(auto v:a)norm+=abs(v);if(norm<2)continue;for(auto v:a)if(v){if(v<0)for(auto &u:a)u=-u;break;}r.push_back(a);}sort(r.begin(),r.end());r.erase(unique(r.begin(),r.end()),r.end());return r;}
// Independent rational Gaussian elimination (not fraction-free Gauss-Jordan).
// Rational elimination uses unbounded integers. Reduced inverse entries are
// ratios of minors of A (row 1-norm <=3), hence absolute numerators and
// common denominator <=3^18; conversion and subsequent integer dot products are safe.
bool inverse(const vector<Row>&rs,const vector<int>&sel,int k,array<array<ll,M>,M>&out,ll&den){
 vector<vector<Rat>>a(k,vector<Rat>(2*k));for(int i=0;i<k;i++){for(int j=0;j<k;j++)a[i][j]=Rat(rs[sel[i]][j]);a[i][k+i]=Rat(1);}
 for(int j=0;j<k;j++){
  int p=j;while(p<k&&a[p][j]==0)++p;if(p==k)return false;swap(a[p],a[j]);Rat q=a[j][j];for(int c=j;c<2*k;c++)a[j][c]/=q;
  for(int i=0;i<k;i++)if(i!=j){Rat r=a[i][j];if(r==0)continue;for(int c=j;c<2*k;c++)a[i][c]-=r*a[j][c];}
 }
 den=1;for(int i=0;i<k;i++)for(int j=0;j<k;j++)den=lcm(den,denominator(a[i][k+j]).convert_to<ll>());
 for(int i=0;i<k;i++)for(int j=0;j<k;j++)out[i][j]=numerator(a[i][k+j]).convert_to<ll>()*(den/denominator(a[i][k+j]).convert_to<ll>());
 for(int i=0;i<k;i++)for(int j=0;j<k;j++){ll sum=0;for(int l=0;l<k;l++)sum+=rs[sel[i]][l]*out[l][j];assert(sum==(i==j?den:0));}return true;
}
vector<Sol> candidates(const vector<Row>&rs,int k){
 vector<Sol> result;set<pair<ll,array<ll,M>>> unique;int m=rs.size();vector<int>sel(k);
 function<void(int,int)>visit=[&](int i,int j){
  if(i<k){for(;j<=m-k+i;j++){sel[i]=j;visit(i+1,j+1);}return;}
  C.bases++;array<array<ll,M>,M> inv{};ll d;if(!inverse(rs,sel,k,inv,d))return;C.invertible++;
  for(int l=0;l<k;l++){ll s=0,mx=0;for(int z=0;z<k;z++){s+=abs(inv[l][z]);mx=max(mx,abs(inv[l][z]));}if(2*mx-s>=d)return;}
  // Symmetry: the type-3 feasible set is centrally symmetric. Fix first RHS to +1,
  // test every other sign, then emit both signs; type-2 feasibility is not symmetric.
  for(U b=0;b<(1ULL<<(k-1));b++){
   C.patterns++;Sol s;s.d=d;bool ok=true;
   for(int l=0;l<k;l++){ll v=inv[l][0];for(int z=1;z<k;z++)v+=((b>>(z-1)&1)?1:-1)*inv[l][z];s.x[l]=v;if(abs(v)>=d){ok=false;break;}}
   if(!ok)continue;C.strict++;
   for(auto&a:rs){ll v=0;for(int l=0;l<k;l++)v+=a[l]*s.x[l];if(abs(v)>d){ok=false;break;}}
   if(!ok)continue;
   ll g=d;for(auto v:s.x)g=gcd(g,abs(v));s.d/=g;for(auto&v:s.x)v/=g;
   if(unique.emplace(s.d,s.x).second)result.push_back(s);
   for(auto&v:s.x)v=-v;if(unique.emplace(s.d,s.x).second)result.push_back(s);
  }
 };visit(0,0);return result;
}
ll eval(const State&s,const Sol&p,int v){int a=label(s,v);return a?sign(a)*p.x[abs(a)-1]:0;}
void test(const State&s,int k){
 auto rs=compressed(s);if((int)rs.size()<k)return;U supp=0;for(auto&a:rs)for(int i=0;i<k;i++)if(a[i])supp|=1ULL<<i;if(supp!=((1ULL<<k)-1))return;
 C.tested++;
 vector<Sol> tmp;const vector<Sol>* candidatesp=&tmp;
 if(k<=5){string key;key.push_back(char(k));for(auto&a:rs)for(int i=0;i<k;i++)key.push_back(char(a[i]+4));auto it=cache.find(key);if(it==cache.end()){tmp=candidates(rs,k);it=cache.emplace(move(key),move(tmp)).first;}else C.cachehits++;candidatesp=&it->second;}
 else tmp=candidates(rs,k);
 for(auto&p:*candidatesp){bool ok=true;for(auto row:two)if(eval(s,p,row.a)+eval(s,p,row.b)>0){ok=false;break;}if(!ok)continue;
  // All original inequalities (including the removed trivial rows) are checked.
  for(auto row:three)if(abs(eval(s,p,row[0])+eval(s,p,row[1])+eval(s,p,row[2]))>p.d){ok=false;break;}if(!ok)continue;
  vector<ll> numer;ll den=2*p.d;for(int j=0;j<(int)edges.size();j++){ll z=idx[j]<0?p.d:eval(s,p,idx[j]+1);numer.push_back(z+p.d);}ll g=den;for(auto v:numer)g=gcd(g,abs(v));den/=g;for(auto&v:numer)v/=g;
  C.valid++;grids[den]++;
  if(reported.insert(den).second){cerr<<"witness grid "<<den<<" mask "<<posetmask<<" numerator";for(auto v:numer)cerr<<" "<<v;cerr<<"\n";}
 }
}
void walk(State s){
 int k;auto reach=close(s,k);if(!seen.insert(s).second)return;C.states++;
 if(k>0 && k<=(int)three.size())test(s,k);
 // Enumerate only cover relations of the quotient partial order. Every tight
 // non-cover equality forces all edges along a saturated chain to be tight.
 int t=2*k+1;
 for(int i=0;i<t;i++)for(int j=0;j<t;j++)if(i!=j&&(reach[i]>>j&1)){
  int oi=node(-value(j)),oj=node(-value(i));if(i*t+j>oi*t+oj)continue; // antipodal duplicate
  bool cover=true;U mids=reach[i]&~((1ULL<<i)|(1ULL<<j));while(mids){int h=__builtin_ctzll(mids);mids&=mids-1;if(reach[h]>>j&1){cover=false;break;}}
  if(!cover)continue;State c=s;equalize(c,value(i),value(j));walk(c);
 }
}
void print(){cerr<<"posets="<<C.posets<<" usable="<<C.usable<<" states="<<C.states<<" tested="<<C.tested<<" bases="<<C.bases<<" invertible="<<C.invertible<<" patterns="<<C.patterns<<" strict="<<C.strict<<" valid="<<C.valid<<" cachehits="<<C.cachehits<<" grids=";for(auto [d,c]:grids)cerr<<d<<":"<<c<<",";cerr<<"\n";}
int main(int argc,char**argv){N=argc>1?stoi(argv[1]):7;assert(N==7||N==8);U start=argc>2?stoull(argv[2]):0,end=argc>3?stoull(argv[3]):~U(0);int ix[8][8]={};for(int i=0;i<N;i++)for(int j=i+1;j<N;j++){ix[i][j]=edges.size();edges.push_back({i,j});}int e=edges.size(),minimum=(3*e+N)/(N+1);vector<Triple> tris;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)for(int k=j+1;k<N;k++)tris.push_back({ix[i][j],ix[j][k],ix[i][k]});vector<bool> marked(1ULL<<e);U ordinal=0;auto t0=chrono::steady_clock::now();
 // Enumerate naturally labeled orders by adding a maximal element and an order ideal of predecessors.
 function<void(int,uint32_t)> enumerate=[&](int n,uint32_t mask){
  if(n<N){int preds[8]={};for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(mask>>ix[i][j]&1)preds[j]|=1<<i;
   for(int ideal=0;ideal<(1<<n);ideal++){bool ok=true;uint32_t next=mask;for(int j=0;j<n;j++)if(ideal>>j&1){if(preds[j]&~ideal){ok=false;break;}next|=1U<<ix[j][n];}if(ok)enumerate(n+1,next);}return;}
  if(marked[mask]||__builtin_popcount(mask)<minimum)return;
  int pred[8]={},succ[8]={};for(int i=0;i<e;i++)if(mask>>i&1){auto [a,b]=edges[i];pred[b]|=1<<a;succ[a]|=1<<b;}
  int order[8];function<void(int,int,uint32_t)>orbit=[&](int k,int left,uint32_t m){if(!left){marked[m]=true;return;}for(int i=0;i<N;i++)if((left>>i&1)&&!(pred[i]&left)){uint32_t a=m;for(int j=0;j<k;j++)if(succ[order[j]]>>i&1)a|=1U<<ix[j][k];order[k]=i;orbit(k+1,left^(1<<i),a);}};orbit(0,(1<<N)-1,0);
  U num=ordinal++;if(num<start||num>=end)return;
  C.posets++;posetmask=mask;idx.assign(e,-1);K=0;for(int j=0;j<e;j++)if(!(mask>>j&1))idx[j]=K++;assert(K<=M);two.clear();three.clear();for(auto t:tris){int n=0,f=0;Triple a{};for(int j=0;j<3;j++){int s=j==2?-1:1;if(idx[t[j]]<0)f+=s;else a[n++]=s*(idx[t[j]]+1);}if(n==2){assert(abs(f)==1);two.push_back({f*a[0],f*a[1]});}if(n==3)three.push_back(a);}
  if(!three.empty()&&K<=(int)(two.size()+three.size())){C.usable++;seen.clear();State s{};for(int j=0;j<K;j++)s[j]=j+1;walk(s);}
  if(C.posets%100==0){cerr<<"ordinal="<<num<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<" ";print();}
 };enumerate(0,0);cerr<<"DONE N="<<N<<" range="<<start<<":"<<end<<" total orbit count="<<ordinal<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";print();if(N==7&&start==0&&end>=ordinal)assert(C.posets==1790&&C.valid==0);
}

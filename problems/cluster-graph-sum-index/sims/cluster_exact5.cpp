#include <array>
#include <algorithm>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <unordered_map>
#include <numeric>
#include <cassert>
#include <stdexcept>
#include <chrono>
#include <map>
#include <set>
#include <limits>
using namespace std;
#ifndef PALETTE_SIZE
#define PALETTE_SIZE 11
#endif
constexpr int D=PALETTE_SIZE-1;
static_assert(D>=6 && D<=12, "supported palette size 7..13");
using I=int64_t; using W=__int128_t;
using Row=array<I,D>;
// Bound every stored coefficient to guarantee all __int128 intermediate
// products, differences and sums fit (D<=12). Overflow aborts, never truncates.
constexpr I LIMIT=I(1)<<40;
I checked(W z){if(z>LIMIT||z<-LIMIT)throw runtime_error("coefficient limit exceeded");return I(z);}
struct Space {vector<Row> a; bool operator==(const Space &s)const{return a==s.a;}};
struct Hash {size_t operator()(const Space &s)const{uint64_t h=0xcbf29ce484222325ULL;for(auto&r:s.a)for(auto x:r) {h^=uint64_t(x);h*=0x100000001b3ULL;}return h;}};
W wgcd(W a,W b){if(a<0)a=-a;if(b<0)b=-b;while(b){W c=a%b;a=b;b=c;}return a;}
int pivot(const Row &r){for(int i=0;i<D;i++)if(r[i])return i;return D;}
Row elim(const Row &a,const Row &b,int i){if(!a[i])return a;array<W,D> x;W g=0;for(int j=0;j<D;j++){x[j]=W(b[i])*a[j]-W(a[i])*b[j];g=wgcd(g,x[j]);}Row r{};if(!g)return r;for(auto z:x)if(z){if(z<0)g=-g;break;}for(int j=0;j<D;j++){W z=x[j]/g;r[j]=checked(z);}return r;}
Row norm(Row a){I g=0;for(I x:a)g=gcd(g,x);if(!g)return a;if(a[pivot(a)]<0)g=-g;for(auto&x:a)x/=g;return a;}
Row reduce(Row r,const Space&s){for(auto&a:s.a){int i=pivot(a);if(r[i])r=elim(r,a,i);}return norm(r);}
bool extend(Space &s,const Row&r0){Row r=reduce(r0,s);int i=pivot(r);if(i==D)return false;for(auto&a:s.a)if(a[i])a=elim(a,r,i);auto it=find_if(s.a.begin(),s.a.end(),[&](const Row&a){return pivot(a)>i;});s.a.insert(it,r);return true;}
bool bad(const Row&r){bool pos=false,neg=false;for(I a:r){pos|=a>0;neg|=a<0;}return !pos||!neg;}
// Fourier-Motzkin elimination on strict homogeneous inequalities in free variables.
// A positive vector exists iff all resulting constant inequalities are satisfiable.
// Remove positive scalar duplicates; choose variable minimizing positive-negative cross product.
// Exact arithmetic and overflow checks; all inequalities must be >0.
Row ineqnorm(Row a){I g=0;for(I x:a)g=gcd(g,x);if(g)for(auto&x:a)x/=g;return a;}
Row addpositive(const Row&a,const Row&b,int k){assert(a[k]>0&&b[k]<0);array<W,D> x; W g=0;for(int j=0;j<D;j++){x[j]=W(-b[k])*a[j]+W(a[k])*b[j];g=wgcd(g,x[j]);}Row r{};if(!g)return r;for(int j=0;j<D;j++){W z=x[j]/g;r[j]=checked(z);}return r;}
bool feasible(const Space&s){int r=s.a.size();if(r==D)return false;for(auto&a:s.a)if(bad(a))return false;bool ones=true;for(auto&a:s.a)ones&=accumulate(a.begin(),a.end(),I(0))==0;if(ones)return true;
 array<bool,D> piv{};for(auto&a:s.a)piv[pivot(a)]=true;vector<Row> L;for(int j=0;j<D;j++)if(!piv[j]){Row a{};a[j]=1;L.push_back(a);}for(auto&a:s.a){Row b{};for(int j=0;j<D;j++)if(!piv[j])b[j]=-a[j];L.push_back(ineqnorm(b));}
 while(!L.empty()){
  // Eliminate constraints with all nonnegative coefficients (free vars may no longer be positive after eliminated; retain generally).
  int best=-1; size_t score=SIZE_MAX;for(int j=0;j<D;j++)if(!piv[j]){size_t p=0,n=0;for(auto&a:L){p+=a[j]>0;n+=a[j]<0;}if(p+n && p*n<score){score=p*n;best=j;}}
  if(best<0)return false;int k=best;vector<Row>P,N,Z;for(auto&a:L){if(a[k]>0)P.push_back(a);else if(a[k]<0)N.push_back(a);else Z.push_back(a);}for(auto&a:P)for(auto&b:N){Row c=addpositive(a,b,k);if(pivot(c)==D)return false;Z.push_back(c);}sort(Z.begin(),Z.end());Z.erase(unique(Z.begin(),Z.end()),Z.end());L=move(Z);piv[k]=true;
 }
 return true;
}
struct Pat{array<Row,5> v; Space s;};
vector<pair<int,int>> E;
vector<Pat> pats;
array<int,10> vals{};
long long total_patterns=0;
Row sumr(int n){Row r{};for(int i=0;i<n;i++)r[i]=1;return r;}
void generate(int k){if(k==10){total_patterns++;array<Row,10>S;for(int i=0;i<10;i++)S[i]=sumr(vals[i]);Pat p;for(int j=0;j<D;j++)p.v[0][j]=S[0][j]+S[1][j]-S[4][j];for(int i=1;i<5;i++)for(int j=0;j<D;j++)p.v[i][j]=2*S[i-1][j]-p.v[0][j];for(int i=0;i<10;i++){Row r{};auto[a,b]=E[i];for(int j=0;j<D;j++)r[j]=p.v[a][j]+p.v[b][j]-2*S[i][j];extend(p.s,r);}if(feasible(p.s))pats.push_back(move(p));return;}auto [a,b]=E[k];int lo=0;for(int i=0;i<k;i++)if(E[i].first<=a&&E[i].second<=b)lo=max(lo,vals[i]+1);int hi=D-(3-a+4-b);for(int x=lo;x<=hi;x++){vals[k]=x;generate(k+1);}}
// For each rowspace R compute an integer-scaled free-coordinate kernel basis.
// A vector v is zero on ker(R) iff all dot products with these columns vanish.
vector<Row> kernel(const Space &R){I den=1;array<bool,D>p{};for(auto&r:R.a){I a=r[pivot(r)];W d=W(den/gcd(den,a))*a;den=checked(d);p[pivot(r)]=true;}vector<Row> K;for(int j=0;j<D;j++)if(!p[j]){Row c{};c[j]=den;for(auto&r:R.a){int k=pivot(r);W val=-W(r[j])*(den/r[k]);c[k]=checked(val);}K.push_back(c);}return K;}
I dot(const Row&a,const Row&b){W x=0;for(int i=0;i<D;i++)x+=W(a[i])*b[i];return checked(x);}
Row restrict_form(const Row &r,const vector<Row> &K){Row v{};for(int j=0;j<(int)K.size();j++)v[j]=dot(r,K[j]);return v;}
using Clique=array<int,5>;
bool disj(const Clique&a,const Clique&b){for(int i:a)for(int j:b)if(i==j)return false;return true;}
int packing(const vector<Clique>&c,vector<int>ids,int n,int&best){best=max(best,n);while(n+int(ids.size())>best){int i=ids.back();ids.pop_back();vector<int> nxt;for(int j:ids)if(disj(c[i],c[j]))nxt.push_back(j);packing(c,move(nxt),n+1,best);}return best;}
int flatpacking(const Space&R,const vector<Space>&base,const vector<vector<int>>&by,int &patcount){auto K=kernel(R);map<Row,int> labels;set<Clique> C;patcount=0;for(int i=0;i<(int)base.size();i++){bool ok=true;for(auto &r:base[i].a){for(auto&c:K)if(dot(r,c)){ok=false;break;}if(!ok)break;}if(!ok)continue;for(int j:by[i]){Clique a;for(int k=0;k<5;k++){auto f=restrict_form(pats[j].v[k],K);auto [it,ins]=labels.emplace(f,labels.size());a[k]=it->second;}sort(a.begin(),a.end());assert(adjacent_find(a.begin(),a.end())==a.end());C.insert(a);patcount++;}}vector<Clique> c(C.begin(),C.end());vector<int> ids(c.size());iota(ids.begin(),ids.end(),0);int best=0;return packing(c,move(ids),0,best);}
int main(){for(int i=0;i<5;i++)for(int j=i+1;j<5;j++)E.emplace_back(i,j);generate(0);unordered_map<Space,int,Hash> idx;vector<Space> base;vector<vector<int>> by;for(int i=0;i<pats.size();i++){auto it=idx.find(pats[i].s);if(it==idx.end()){int j=base.size();idx.emplace(pats[i].s,j);base.push_back(pats[i].s);by.push_back({i});}else by[it->second].push_back(i);}cerr<<"PALETTE "<<PALETTE_SIZE<<" PAT "<<total_patterns<<" FEASIBLE "<<pats.size()<<" BASE "<<base.size()<<endl;
 vector<Space> Q=base;unordered_set<Space,Hash> seen(base.begin(),base.end());int maxrank=0;long long tries=0;for(size_t i=0;i<Q.size();i++){Space R=Q[i];maxrank=max(maxrank,int(R.a.size()));if(R.a.size()>=D-1)continue;for(auto&B:base){Space J=R;bool changed=false,fail=false;for(auto&r:B.a){if(extend(J,r)){changed=true; if(J.a.size()==D||any_of(J.a.begin(),J.a.end(),bad)){fail=true;break;}}}if(fail||!changed)continue;tries++;if(seen.count(J))continue;if(!feasible(J))continue;seen.insert(J);Q.push_back(move(J));}if(i%1000==0)cerr<<"i "<<i<<" Q "<<Q.size()<<" tries "<<tries<<endl;}
 cerr<<"DONE "<<Q.size()<<" maxrank "<<maxrank<<" tries "<<tries<<endl;
 map<int,int> hist,ranks;int best=0,maxp=0;for(size_t i=0;i<Q.size();i++){int pc;int k=flatpacking(Q[i],base,by,pc);hist[k]++;ranks[Q[i].a.size()]++;maxp=max(maxp,pc);if(k>best){best=k;cout<<"NEW "<<best<<" flat "<<i<<" available patterns "<<pc<<endl;}if(i%1000==0)cerr<<"PACK "<<i<<" best "<<best<<" maxp "<<maxp<<endl;}cout<<"RESULT "<<best<<" hist";for(auto [k,v]:hist)cout<<" "<<k<<":"<<v;cout<<" ranks";for(auto [k,v]:ranks)cout<<" "<<k<<":"<<v;cout<<" maxp "<<maxp<<endl;
}

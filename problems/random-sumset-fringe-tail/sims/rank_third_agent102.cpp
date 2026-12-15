// Exact vector-quotient enumeration for the rank-five third-loss base.
// Independent of previous rank-four full censuses; no modular hash filtering.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <vector>
using I=int64_t;
constexpr int N=24;
using V=std::array<I,N>;
struct State {int d=0; std::vector<V> p;};
State independent(int n){State s;s.d=n;s.p.resize(n);for(int i=0;i<n;++i)s.p[i][i]=1;return s;}
State extend(State s,int k){assert(s.d+k<=N);while(k--){V x{};x[s.d++]=1;s.p.push_back(x);}return s;}
V plus(V a,const V&b,int c=1){for(int i=0;i<N;++i)a[i]+=c*b[i];return a;}
int first(const V&a){for(int i=0;i<N;++i)if(a[i])return i;return -1;}
V unoriented(V a){int j=first(a);assert(j>=0);if(a[j]<0)for(I&v:a)v=-v;return a;}
using Edges=std::map<V,std::vector<std::pair<int,int>>>;
Edges differences(const State&s){Edges e;int n=s.p.size();for(int i=0;i<n;++i)for(int j=i+1;j<n;++j)e[unoriented(plus(s.p[i],s.p[j],-1))].push_back({i,j});return e;}
int loss(const State&s){int n=s.p.size();return n*(n-1)/2-int(differences(s).size());}
bool distinct(const State&s){return std::set<V>(s.p.begin(),s.p.end()).size()==s.p.size();}
State quotient(const State&s,const V&v){int j=first(v);assert(j>=0&&j<s.d);State t;t.d=s.d-1;I g=0;for(auto&x:s.p){V y{};int k=0;for(int a=0;a<s.d;++a)if(a!=j){__int128 z=(__int128)v[j]*x[a]-(__int128)x[j]*v[a];assert(z>=INT64_MIN&&z<=INT64_MAX);y[k++]=I(z);g=std::gcd(g,I(z));}t.p.push_back(y);}if(g>1)for(V&x:t.p)for(I&z:x)z/=g;return t;}
struct Row {std::vector<int> idx,co;};
void supports(int m,int k,int fresh,int next,std::vector<int>&a,std::vector<Row>&out){int old=k-fresh;if((int)a.size()==old){auto idx=a;for(int j=0;j<fresh;++j)idx.push_back(m+j);if(k==3){for(int c=0;c<3;++c){std::vector<int>co(3,1);co[c]=-2;out.push_back({idx,co});}}else for(int c=1;c<4;++c){std::vector<int>co={1,-1,-1,-1};co[c]=1;out.push_back({idx,co});}return;}for(int i=next;i<m;++i){a.push_back(i);supports(m,k,fresh,i+1,a,out);a.pop_back();}}
std::vector<Row> rows(int m){std::vector<Row>out;for(int k:{3,4})for(int f=0;f<=k;++f){std::vector<int>a;supports(m,k,f,0,a,out);}return out;}
V evaluate(const State&s,const Row&r){V v{};for(size_t i=0;i<r.idx.size();++i)v=plus(v,s.p[r.idx[i]],r.co[i]);return v;}
State core(const State&s){auto e=differences(s);std::vector<bool>used(s.p.size());for(auto&[d,es]:e)if(es.size()>1)for(auto [i,j]:es)used[i]=used[j]=true;State t;t.d=s.d;for(size_t i=0;i<s.p.size();++i)if(used[i])t.p.push_back(s.p[i]);return t;}
// Exact labelled relation signature. A signature determines the full affine
// quotient because all actual rows span its dependence space. This only
// merges identical labelled spaces; no claim of unlabelled canonicalization.
std::string key(const State&s){auto e=differences(s);std::set<std::vector<int>>rs;int n=s.p.size();for(auto&[d,es]:e)if(es.size()>1){for(size_t k=1;k<es.size();++k){std::vector<int> r(n);auto add=[&](std::pair<int,int>ij,int sign){auto[i,j]=ij;V v=plus(s.p[i],s.p[j],-1);if(v[first(v)]<0)sign=-sign;r[i]+=sign;r[j]-=sign;};add(es[k],1);add(es[0],-1);for(int a:r)if(a){if(a<0)for(int&b:r)b=-b;break;}rs.insert(r);}}
 // A fixed representative per difference class spans every equality row.
 // Its choice is the first edge in fixed label order.
 std::string z;z.push_back(char(n));for(auto&r:rs){for(int a:r)z.push_back(char(a+2));z.push_back(char(7));}return z;}
// An isolated point cannot enter a new collision unless its independent
// affine coordinate occurs in the selected x=a+b-c representation.
std::set<V> candidates(const State&s){std::set<V> out,old(s.p.begin(),s.p.end());for(size_t i=0;i<s.p.size();++i)for(size_t j=i;j<s.p.size();++j)for(size_t k=0;k<s.p.size();++k){V x=plus(plus(s.p[i],s.p[j]),s.p[k],-1);if(!old.count(x))out.insert(x);}return out;}
int increment(const State&s,const Edges&e,const V&x){std::set<V>fresh;for(auto&a:s.p){auto d=unoriented(plus(x,a,-1));if(!e.count(d))fresh.insert(d);}return int(s.p.size())-int(fresh.size());}
bool centered(const State&s,int q){if(int(s.p.size())!=2*q+1)return false;std::set<V>a(s.p.begin(),s.p.end());for(auto&c:s.p){bool ok=true;for(auto&x:s.p)if(!a.count(plus(plus(c,c),x,-1))){ok=false;break;}if(ok)return true;}return false;}
int main(){std::vector<State> prev;for(int n:{3,4}){State s=independent(n);Row r=n==3?Row{{0,1,2},{1,-2,1}}:Row{{0,1,2,3},{1,1,-1,-1}};prev.push_back(quotient(s,evaluate(s,r)));}
 for(int rank=2;rank<=3;++rank){std::vector<State>next;uint64_t total=0,dep=0,coinc=0;std::map<int,uint64_t>hist;for(auto&s:prev)for(auto&r:rows(s.p.size())){++total;State e=extend(s,std::max(0,r.idx.back()+1-int(s.p.size())));V v=evaluate(e,r);if(first(v)<0){++dep;continue;}State t=quotient(e,v);if(!distinct(t)){++coinc;continue;}int l=loss(t);++hist[l];if(rank==2||l>=8)next.push_back(t);}std::cout<<"rank "<<rank<<" bases "<<total<<" dependent "<<dep<<" coincident "<<coinc<<" retained "<<next.size()<<"\n";for(auto[l,c]:hist)std::cout<<l<<":"<<c<<" ";std::cout<<std::endl;prev=std::move(next);}
 std::map<std::string,State> rank3;for(auto&s:prev){int l=loss(s);if(l==8||l==9||l==12){State t=core(s);rank3.emplace(key(t),t);}}
 std::cout<<"rank3 labelled high cores "<<rank3.size()<<std::endl;assert(rank3.size()==578);
 std::map<std::string,State> rank4;uint64_t checked4=0,hits4=0,second4=0;for(auto&[k,b]:rank3){int l=loss(b);State s=extend(b,3);auto e=differences(s);assert(loss(s)==l);for(auto&x:candidates(s)){++checked4;int v=l+increment(s,e,x);if(v!=15&&v!=16)continue;State t=s;t.p.push_back(x);assert(loss(t)==v);t=core(t);assert(loss(t)==v);if(v==16){++second4;assert(centered(t,4));continue;}++hits4;rank4.emplace(key(t),t);}}
 std::cout<<"rank4 loss15 extension checks "<<checked4<<" hits "<<hits4<<" labelled cores "<<rank4.size()<<" second-max hits "<<second4<<std::endl;assert(checked4==225775&&hits4==1084&&rank4.size()==700);
 std::map<int,uint64_t>hist5;uint64_t checked5=0;int maxinc=0;State witness;for(auto&[k,b]:rank4){State s=extend(b,3);auto e=differences(s);assert(loss(s)==15);for(auto&x:candidates(s)){++checked5;int inc=increment(s,e,x);++hist5[inc];if(inc>maxinc){maxinc=inc;witness=s;witness.p.push_back(x);}}}
 std::cout<<"rank5 extensions "<<checked5<<" maximum increment "<<maxinc<<std::endl;for(auto[i,c]:hist5)std::cout<<i<<":"<<c<<" ";std::cout<<std::endl;
 assert(checked5==380484&&maxinc==8);assert(hist5.at(8)==3028);
 if(!rank4.empty()){std::cout<<"witness maximum loss "<<loss(witness)<<" support "<<core(witness).p.size()<<std::endl;}
}

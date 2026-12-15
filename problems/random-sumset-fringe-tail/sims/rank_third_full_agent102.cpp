// Exact vector-quotient enumeration for the rank-four to rank-six third-loss bases.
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

int maxPairs(const State&s){std::map<V,int>cnt;int best=0;for(size_t i=0;i<s.p.size();++i)for(size_t j=i+1;j<s.p.size();++j)best=std::max(best,++cnt[plus(s.p[i],s.p[j])]);return best;}
using Models=std::map<int,std::map<std::string,State>>;
void keep(Models&out,const State&s,int lo,int hi){int l=loss(s);if(l<lo||l>hi)return;State t=core(s);out[l].emplace(key(t),t);}
// All full and near-full greedy bases: x is coordinate 0; there are q
// potential external outputs, one private direction per fresh pair,
// and optionally one AP or overlapping singleton step. Overenumeration
// does not require that x is extremal for some projection.
void templates(State s,int q,int step,int singleton,int external,Models&out,int lo,int hi,uint64_t&count){
 if(step==q){++count;keep(out,s,lo,hi);return;}
 int m=s.p.size();
 if(step==singleton){
  for(int v=1;v<m;++v){State t=s;for(auto&z:t.p)for(I&a:z)a*=2;V y=plus(s.p[0],s.p[v]);if(std::find(t.p.begin(),t.p.end(),y)==t.p.end()){t.p.push_back(y);templates(t,q,step+1,singleton,external,out,lo,hi,count);}}
  for(int u=external+1;u<m;++u)for(int v=1;v<m;++v)if(v!=u){State t=s;V y=plus(plus(s.p[0],s.p[v]),s.p[u],-1);if(std::find(t.p.begin(),t.p.end(),y)==t.p.end()){t.p.push_back(y);templates(t,q,step+1,singleton,external,out,lo,hi,count);}}
 }else for(int v=1;v<m;++v){State t=extend(s,1);V y=plus(plus(s.p[0],s.p[v]),t.p.back(),-1);assert(std::find(t.p.begin(),t.p.end(),y)==t.p.end());t.p.push_back(y);templates(t,q,step+1,singleton,external,out,lo,hi,count);}
}
void extendModels(const Models&src,Models&dst,int lo,int hi,uint64_t&tested){for(auto&[l,ms]:src)for(auto&[key_,b]:ms){State s=extend(b,3);auto e=differences(s);assert(loss(s)==l);for(auto&x:candidates(s)){++tested;int v=l+increment(s,e,x);if(v<lo||v>hi)continue;State t=s;t.p.push_back(x);assert(loss(t)==v);t=core(t);dst[v].emplace(key(t),t);}}}
void report(const Models&a,int r){for(auto&[l,ms]:a){std::map<std::pair<int,int>,int>inv;for(auto&[k,b]:ms)++inv[{b.p.size(),maxPairs(b)}];std::cout<<"rank "<<r<<" loss "<<l<<" labelled "<<ms.size()<<"\n";for(auto[x,c]:inv)std::cout<<"  size "<<x.first<<" pairs "<<x.second<<" count "<<c<<"\n";}std::cout<<std::flush;}
int main(){std::vector<State> prev;for(int n:{3,4}){State s=independent(n);Row r=n==3?Row{{0,1,2},{1,-2,1}}:Row{{0,1,2,3},{1,1,-1,-1}};prev.push_back(quotient(s,evaluate(s,r)));}
 for(int rank=2;rank<=3;++rank){std::vector<State>next;uint64_t total=0;for(auto&s:prev)for(auto&r:rows(s.p.size())){++total;State e=extend(s,std::max(0,r.idx.back()+1-int(s.p.size())));V v=evaluate(e,r);if(first(v)<0)continue;State t=quotient(e,v);if(!distinct(t))continue;if(rank==2||loss(t)>=6)next.push_back(t);}std::cout<<"rank "<<rank<<" bases "<<total<<" retained "<<next.size()<<std::endl;prev=std::move(next);}
 Models rank3;for(auto&s:prev)keep(rank3,s,6,12);report(rank3,3);
 Models rank4;uint64_t tested4=0,temp4=0;extendModels(rank3,rank4,13,20,tested4);for(int d=-1;d<4;++d)templates(independent(5),4,0,d,4,rank4,13,20,temp4);std::cout<<"rank4 tested "<<tested4<<" templates "<<temp4<<std::endl;report(rank4,4);
 assert(tested4==2961707&&temp4==24756);
 assert(rank4.at(15).size()==748&&rank4.at(16).size()==8);
 assert(rank4.count(17)==0&&rank4.count(18)==0&&rank4.count(19)==0);
 for(auto&[k,b]:rank4.at(15))assert(maxPairs(b)>=4);
 for(auto&[k,b]:rank4.at(16))assert(centered(b,4));
 Models rank5;uint64_t tested5=0,temp5=0;extendModels(rank4,rank5,22,23,tested5);templates(independent(6),5,0,-1,5,rank5,22,23,temp5);std::cout<<"rank5 tested "<<tested5<<" templates "<<temp5<<std::endl;report(rank5,5);
 assert(tested5==4455990&&temp5==45045);
 assert(rank5.at(22).size()==2501&&rank5.at(23).size()==2860);
 for(auto&[k,b]:rank5.at(23))assert(maxPairs(b)>=5);
 Models rank6;uint64_t tested6=0;extendModels(rank5,rank6,33,34,tested6);std::cout<<"rank6 tested "<<tested6<<std::endl;report(rank6,6);assert(tested6==4345753&&rank6.at(33).size()==7764);assert(rank6.count(34)==0);for(auto&[k,b]:rank6.at(33))assert(maxPairs(b)>=6);
}

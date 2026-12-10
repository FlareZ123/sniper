// Exact cubic Pisot net intervals; C++17. Reflection quotient, bounded exploration.
// A partial graph can prove interior only by a closed gap-free subgraph.
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <queue>
#include <stdexcept>
#include <unordered_map>
#include <vector>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std; using boost::multiprecision::cpp_int;
using I=int64_t;using W=__int128_t;using T=array<I,3>;
const T Z={0,0,0},H={10,0,0};const I D[]={0,2,3,4,5,6,7,8,10};
I chk(W x){if(x<numeric_limits<I>::min()||x>numeric_limits<I>::max())throw overflow_error("coefficient");return I(x);}
T add(T x,T y){return {chk(W(x[0])+y[0]),chk(W(x[1])+y[1]),chk(W(x[2])+y[2])};}
T sub(T x,T y){return {chk(W(x[0])-y[0]),chk(W(x[1])-y[1]),chk(W(x[2])-y[2])};}
struct Field{
 I a,b,c;cpp_int lo,hi,den;I l1,h1,l2,h2;static constexpr I scale=I(1)<<40;
 Field(I a,I b,I c):a(a),b(b),c(c){den=cpp_int(1)<<64;lo=7*den;hi=9*den;if(!(poly(lo)<0&&poly(hi)>0))throw runtime_error("bracket");refine();cpp_int q=lo*scale/den,r=(hi*scale+den-1)/den,u=lo*lo*scale/(den*den),v=(hi*hi*scale+den*den-1)/(den*den);l1=q.convert_to<I>();h1=r.convert_to<I>();l2=u.convert_to<I>();h2=v.convert_to<I>();if(!(sign({-llabs(c),1,0})>0&&sign({c,1-a,1})>0&&sign({c,1+a,-1})>0))throw runtime_error("not Pisot");for(I r=-8;r<=8;r++)if(r*r*r-a*r*r-b*r-c==0)throw runtime_error("reducible");}
 cpp_int poly(const cpp_int& x){return x*x*x-a*x*x*den-b*x*den*den-c*den*den*den;}
 void refine(){while(hi-lo>1){cpp_int m=(lo+hi)/2,p=poly(m);if(p<0)lo=m;else if(p>0)hi=m;else throw runtime_error("rational root");}}
 void more(){den<<=32;lo<<=32;hi<<=32;refine();}
 int sign(T t){if(t==Z)return 0;auto [x,y,z]=t;W ll=W(x)*scale+W(y)*(y>=0?l1:h1)+W(z)*(z>=0?l2:h2);W hh=W(x)*scale+W(y)*(y>=0?h1:l1)+W(z)*(z>=0?h2:l2);if(ll>0)return 1;if(hh<0)return -1;for(;;){cpp_int dl=cpp_int(x)*den*den+y*(y>=0?lo:hi)*den+z*(z>=0?lo*lo:hi*hi),dh=cpp_int(x)*den*den+y*(y>=0?hi:lo)*den+z*(z>=0?hi*hi:lo*lo);if(dl>0)return 1;if(dh<0)return -1;more();}}
 int cmp(T x,T y){return sign(sub(x,y));}
 T step(T t){return {chk(W(c)*t[2]),chk(W(t[0])+W(b)*t[2]),chk(W(t[1])+W(a)*t[2])};}
};
uint64_t mix(uint64_t x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Type{T L;vector<T> P;bool operator==(const Type&o)const{return L==o.L&&P==o.P;}};
struct Hash{size_t operator()(const Type&t)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(auto x:t.L)h=mix(h^mix(x));for(auto p:t.P)for(auto x:p)h=mix(h^mix(x));return h;}};
void canon(Type&t){sort(t.P.begin(),t.P.end());vector<T> q;for(auto p:t.P)q.push_back(sub(sub(t.L,H),p));sort(q.begin(),q.end());if(q<t.P)t.P.swap(q);}
int main(int argc,char**argv){if(argc<4)return 2;I a=atoll(argv[1]),b=atoll(argv[2]),c=atoll(argv[3]);size_t cap=argc>4?strtoull(argv[4],0,10):1000000;auto t0=chrono::steady_clock::now();try{Field f(a,b,c);auto realLess=[&](T x,T y){return f.cmp(x,y)<0;};unordered_map<Type,int,Hash> ids;vector<Type> Q;Type root={H,{Z}};canon(root);Q.push_back(root);ids.emplace(root,0);vector<vector<int>> edges;vector<uint8_t> bad;size_t unknown=0,gap=0;for(size_t i=0;i<Q.size();i++){Type t=Q[i];T W=f.step(t.L);vector<T> st;for(T p:t.P){T z=f.step(p);for(I d:D){T v=add(z,{-d,d,0});if(f.cmp(v,W)<0&&f.sign(add(v,H))>0)st.push_back(v);}}sort(st.begin(),st.end());st.erase(unique(st.begin(),st.end()),st.end());vector<T> E={Z,W};for(T p:st){if(f.sign(p)>0)E.push_back(p);T u=add(p,H);if(f.cmp(u,W)<0)E.push_back(u);}sort(E.begin(),E.end(),realLess);E.erase(unique(E.begin(),E.end()),E.end());vector<int> row;bool isbad=false,hasgap=false,hasunknown=false;for(size_t k=1;k<E.size();k++){T u=E[k-1],v=E[k];Type next{sub(v,u),{}};for(T p:st)if(f.cmp(p,u)<=0&&f.cmp(add(p,H),v)>=0)next.P.push_back(sub(p,u));if(next.P.empty()){isbad=true;hasgap=true;continue;}canon(next);auto it=ids.find(next);int j;if(it==ids.end()){if(Q.size()>=cap){isbad=true;hasunknown=true;continue;}j=int(Q.size());Q.push_back(next);ids.emplace(move(next),j);}else j=it->second;row.push_back(j);}sort(row.begin(),row.end());row.erase(unique(row.begin(),row.end()),row.end());edges.push_back(move(row));bad.push_back(isbad);gap+=hasgap;unknown+=hasunknown;}
 vector<size_t> ix(Q.size()+1,0);for(auto &r:edges)for(int j:r)ix[j+1]++;for(size_t i=1;i<ix.size();i++)ix[i]+=ix[i-1];vector<int> rev(ix.back());auto pos=ix;for(size_t i=0;i<edges.size();i++)for(int j:edges[i])rev[pos[j]++]=int(i);vector<int> work;for(size_t i=0;i<bad.size();i++)if(bad[i])work.push_back(int(i));for(size_t k=0;k<work.size();k++){int j=work[k];for(size_t h=ix[j];h<ix[j+1];h++){int i=rev[h];if(!bad[i]){bad[i]=1;work.push_back(i);}}}size_t good=Q.size()-work.size();const char* status=good?"cantorval":unknown?"unresolved":"null";double sec=chrono::duration<double>(chrono::steady_clock::now()-t0).count();cout<<"{\"p\":["<<a<<","<<b<<","<<c<<"],\"status\":\""<<status<<"\",\"states\":"<<Q.size()<<",\"gap\":"<<gap<<",\"unknown\":"<<unknown<<",\"good\":"<<good<<",\"sec\":"<<sec<<"}\n";
 }catch(const exception&e){cerr<<e.what()<<"\n";return 1;} }

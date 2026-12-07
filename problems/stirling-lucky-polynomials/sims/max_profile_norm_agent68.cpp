// Exact reverse weighted profile enumeration. No heuristic pruning.
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint32_t;using V=uint64_t;
struct Ent {U code;V count;bool operator==(const Ent& b)const{return code==b.code&&count==b.count;}};
using Profile=vector<Ent>;
struct Hash {size_t operator()(const Profile& p)const{V h=0x9e3779b97f4a7c15ULL;for(auto a:p){V x=V(a.code)*0xbf58476d1ce4e5b9ULL+a.count;x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;h^=x+(h<<6)+(h>>2);}return h;}};
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):12;assert(1<=n&&n<=16);vector<U> p(n+1,1);for(int i=1;i<=n;++i)p[i]=3*p[i-1];U N=p[n];vector<U> off(N+1),edges;edges.reserve(3*N);array<int,16> c{},q{},gap{};
for(U x=0;x<N;++x){off[x]=edges.size();U y=x;int carry=0,top=-1;for(int j=0;j<n;++j){c[j]=y%3;y/=3;if(c[j]==1)top=j;carry=max(0,carry+c[j]-1);q[j]=carry;}int end=n-1+carry;for(int j=n-1;j>=0;--j){if(q[j]==0)end=j;gap[j]=end-j;}for(int j=0;j<n;++j)if((c[j]==1&&j==top)||(c[j]==2&&j>top)){assert(gap[j]>=0&&gap[j]<2*n);edges.push_back(((x-p[j])<<6)|U(gap[j]));}}
off[N]=edges.size();cerr<<"n="<<n<<" states="<<N<<" edges="<<edges.size()<<"\n";
unordered_map<Profile,V,Hash> cur,nxt;cur.emplace(Profile{{N-1,1}},1);array<Profile,32> by;size_t peak=1;auto t0=chrono::steady_clock::now();
for(int rank=1;rank<=2*n;++rank){nxt.clear();nxt.reserve(cur.size()*2);for(auto const&[v,factor]:cur){for(auto a:v){for(U k=off[a.code];k<off[a.code+1];++k){U e=edges[k];by[e&63].push_back({e>>6,a.count});}}for(int d=0;d<2*n;++d){auto &a=by[d];if(a.empty())continue;sort(a.begin(),a.end(),[](Ent a,Ent b){return a.code<b.code;});size_t w=0;for(auto b:a){if(w&&a[w-1].code==b.code){assert(UINT64_MAX-a[w-1].count>=b.count);a[w-1].count+=b.count;}else a[w++]=b;}a.resize(w);V g=0;for(auto b:a)g=std::gcd(g,b.count);assert(g);for(auto &b:a)b.count/=g;assert(UINT64_MAX/g>=factor);auto [it,fresh]=nxt.try_emplace(a,factor*g);if(!fresh)it->second=max(it->second,factor*g);a.clear();}}
cur.swap(nxt);peak=max(peak,cur.size());cerr<<"rank "<<rank<<" profiles "<<cur.size()<<" elapsed "<<chrono::duration<double>(chrono::steady_clock::now()-t0).count()<<"\n";}
V mx=0;for(auto const&[v,factor]:cur){assert(v.size()==1&&v[0].code==0&&v[0].count==1);mx=max(mx,factor);}V fact=1;for(int j=1;j<=(n+1)/2;++j)fact*=j;cout<<"n="<<n<<" max="<<mx<<" factorial="<<fact<<" peak="<<peak<<" terminal_normalized_profiles="<<cur.size()<<endl;cerr.flush();std::_Exit(0);}

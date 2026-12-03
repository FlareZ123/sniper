// Exact checker for Peng--Yan--Zhao Conjecture 1.11, n <= 6.
// g++ -O3 -std=c++17 -Wall -Wextra verify_weak.cpp -o verify_weak && ./verify_weak
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using U=uint64_t; using V=__uint128_t;
int n,N,B,tf; U full; vector<U> inc; vector<int> bd,best,bestup;
long long cnt,cliquecalls,cliquenodes; vector<array<int,64>> perm;
unordered_set<U> checked;
int pc(U x){return __builtin_popcountll(x);}
int pos(U x){return __builtin_ctzll(x);}
int pos2(V x){return U(x)?pos(U(x)):64+pos(U(x>>64));}
V bit2(int i){return V(1)<<i;}
U compmask(U x){U y=0;while(x){int i=pos(x);x&=x-1;y|=U(1)<<(N-1-i);}return y;}
U canon(U T){U ret=T;for(auto &p:perm){U x=T,z=0;while(x){int i=pos(x);x&=x-1;z|=U(1)<<p[i];}ret=min(ret,min(z,compmask(z)));}return ret;}
V adj[128]; int target;
bool excess(V P,int s){++cliquenodes;if(s>target)return true;if(!P)return false;int order[128],bounds[128],k=0,c=0;V Q=P;while(Q){++c;V R=Q;while(R){int i=pos2(R);V b=bit2(i);order[k]=i;bounds[k++]=c;Q&=~b;R&=~b;R&=~adj[i];}}for(int j=k-1;j>=0;--j){if(s+bounds[j]<=target)return false;int i=order[j];if(excess(P&adj[i],s+1))return true;P&=~bit2(i);}return false;}
void check_clique(U usable,int t,int bound){assert(t==2);++cliquecalls;vector<int> a;while(usable){a.push_back(pos(usable));usable&=usable-1;}int u=a.size(),v=t*u;assert(v<128);for(int i=0;i<v;i++){adj[i]=0;for(int j=0;j<v;j++){int x=a[i%u],y=a[j%u];bool same=i/u==j/u;if(x!=y&&(same?x!=(N-1-y):((inc[x]>>y)&1)))adj[i]|=bit2(j);}}target=bound;if(excess((V(1)<<v)-1,0)){cerr<<"COUNTER n="<<n<<" t="<<t<<" target="<<target<<endl;abort();}}
void dfs(U T,U I,U cand,int s){++cnt;U usable=I&~compmask(T);int u=pc(usable),pairs=pc(usable&compmask(usable))/2;for(int t=2;t<=tf;t++){int val=t*s+u-pairs;best[t]=max(best[t],val);assert(val<=bd[t]);int up=t*s+min(u,N/2-s);if(up>bd[t]){assert(t==2);assert(n==4||n==6);U key=canon(T);if(checked.insert(key).second)check_clique(usable,t,bd[t]-t*s);}}while(cand){int i=pos(cand);U b=U(1)<<i;cand^=b;dfs(T|b,I&inc[i],cand&inc[i]&~(U(1)<<(N-1-i)),s+1);}}
int C(int n,int k){int x=1;for(int i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
int main(){for(n=2;n<=6;n++){N=1<<n;full=N==64?~U(0):(U(1)<<N)-1;B=C(n,n/2+1);tf=max((N-3)/B,2);bd.assign(tf+1,0);best.assign(tf+1,0);for(int t=2;t<=tf;t++){bd[t]=t*B;int sum=0;for(int h=1;h<n;h++){sum+=C(n-1,h-1);bd[t]=max(bd[t],N/2-sum+(t-1)*C(n-1,h-1));}}inc.assign(N,0);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if((i&j)!=i&&(i&j)!=j)inc[i]|=U(1)<<j;vector<int> p(n);iota(p.begin(),p.end(),0);perm.clear();do{array<int,64> q{};for(int i=0;i<N;i++)for(int j=0;j<n;j++)if(i>>j&1)q[i]|=1<<p[j];perm.push_back(q);}while(next_permutation(p.begin(),p.end()));cnt=cliquecalls=cliquenodes=0;checked.clear();dfs(0,full,full,0);cout<<"n="<<n<<" antichains="<<cnt<<" exceptional orbits="<<cliquecalls<<" search nodes="<<cliquenodes;for(int t=2;t<=tf;t++){assert(best[t]==bd[t]);cout<<" t="<<t<<":"<<bd[t];}cout<<endl;}}

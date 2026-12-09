#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <random>
#include <set>
using U=uint64_t;
using Adj=std::vector<U>;
using Sets=std::set<U>;
int pop(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
void add(Adj &a,int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;}
std::pair<int,Sets> forward(const Adj&a,bool l){int n=a.size();U F=(U(1)<<n)-1;std::vector<U> cov(F+1);std::vector<char> reach(F+1);reach[0]=1;int k=-1;Sets out;for(U S=0;S<=F;++S){if(S){U b=S&-S;cov[S]=cov[S^b]|a[low(b)];}if(!reach[S])continue;if(pop(S)>k){k=pop(S);out.clear();}if(pop(S)==k)out.insert(S);for(U b=F^S;b;b&=b-1){U t=b&-b;if((a[low(t)]|(l?t:0))&~cov[S])reach[S|t]=1;}}return {k,out};}
std::pair<int,Sets> side(const Adj& rows,int n){U F=(U(1)<<n)-1;std::vector<char>p(F+1);p[0]=1;int k=0;Sets out{0};for(U W=1;W<=F;++W){for(U a:rows){U b=a&W;if(b&&!(b&(b-1))&&p[W^b]){p[W]=1;break;}}if(!p[W])continue;if(pop(W)>k){k=pop(W);out.clear();}if(pop(W)==k)out.insert(W);}return {k,out};}
long long cases=0,sets=0;
void check(const Adj&rows,int n,int s){U all=0;for(U r:rows)all|=r;if(all!=(U(1)<<n)-1)return;int N=n+s*rows.size();assert(N<=24);Adj a(N);for(int i=0;i<n;++i)for(int j=0;j<i;++j)add(a,i,j);for(int i=0;i<(int)rows.size();++i)for(int k=0;k<s;++k)for(U q=rows[i];q;q&=q-1)add(a,n+s*i+k,low(q));auto [u,ex]=side(rows,n);auto [rank,out]=forward(a,true);assert(rank==N-n+u);U independent=((U(1)<<N)-1)^((U(1)<<n)-1);Sets lifted;for(U W:ex)lifted.insert(W|independent);assert(lifted==out);++cases;sets+=out.size();}
int main(){for(int m=1;m<=4;++m)for(int n=1;n<=4;++n)for(U b=0;b<(U(1)<<(m*n));++b){Adj rows;for(int i=0;i<m;++i)rows.push_back((b>>(i*n))&((1<<n)-1));check(rows,n,2);}std::mt19937_64 rng(20261202);for(int i=0;i<1000;++i){int m=1+rng()%5,n=1+rng()%5,s=2+rng()%2;Adj rows(m);for(U &r:rows)r=rng()%(U(1)<<n);check(rows,n,s);}std::cout<<cases<<" split incidence graphs, "<<sets<<" optimum L supports PASS\n";}

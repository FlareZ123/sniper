// Exhaustive direct L-peeling check of the maximum-independent-set gadget.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <set>
#include <vector>
using U=uint64_t;
using Adj=std::vector<U>;
using Sets=std::set<U>;
int pop(U x){return __builtin_popcountll(x);}
int low(U x){return __builtin_ctzll(x);}
void add(Adj &a,int i,int j){a[i]|=U(1)<<j;a[j]|=U(1)<<i;}
Adj input(int n,U m){Adj a(n);int c=0;for(int i=0;i<n;++i)for(int j=0;j<i;++j,++c)if(m>>c&1)add(a,i,j);return a;}
std::pair<int,Sets> independent(const Adj &a){int n=a.size(),k=-1;Sets sets;for(U S=0;S<(U(1)<<n);++S){if(pop(S)<k)continue;bool ok=true;for(U b=S;b;b&=b-1)if(a[low(b)]&S){ok=false;break;}if(!ok)continue;if(pop(S)>k){k=pop(S);sets.clear();}sets.insert(S);}return {k,sets};}
struct Gadget {Adj a;std::vector<int> ports,ps;};
Gadget make(const Adj &h,const std::vector<int>&lens){int N=0;for(int l:lens)N+=l+3;assert(N<64);Gadget g{Adj(N),{}, {}};int p=0;for(int l:lens){g.ports.push_back(p);g.ps.push_back(p+2);add(g.a,p,p+1);add(g.a,p,p+2);add(g.a,p+1,p+2);for(int j=0;j<l;++j)add(g.a,p+2+j,p+3+j);p+=l+3;}
 for(int i=0;i<(int)h.size();++i)for(int j=0;j<i;++j)if(h[i]>>j&1)for(int x=0;x<2;++x)for(int y=0;y<2;++y)add(g.a,g.ports[i]+x,g.ports[j]+y);return g;}
bool peel(U W,const Adj &a){while(W){U rem=0;for(int i=0;i<(int)a.size();++i){U b=a[i]&W;if(b&&!(b&(b-1))){rem=b;break;}if(!b&&(W>>i&1)){rem=U(1)<<i;break;}}if(!rem)return false;W^=rem;}return true;}
void omissions(const Adj&a,U full,int k,int pos,U S,Sets &out){if(!k){if(peel(full^S,a))out.insert(S);return;}for(int i=pos;i<=(int)a.size()-k;++i)omissions(a,full,k-1,i+1,S|(U(1)<<i),out);}
void predicted(U I,int v,const Gadget &g,U S,Sets &out){if(v==(int)g.ports.size()){out.insert(S);return;}if(I>>v&1)predicted(I,v+1,g,S,out);else for(int x=0;x<2;++x)predicted(I,v+1,g,S|(U(1)<<(g.ports[v]+x)),out);}
std::pair<int,Sets> forward(const Adj&a){int n=a.size();U F=(U(1)<<n)-1;std::vector<U> cov(F+1);std::vector<char> reach(F+1);reach[0]=1;int k=-1;Sets out;for(U S=0;S<=F;++S){if(S){U b=S&-S;cov[S]=cov[S^b]|a[low(b)];}if(!reach[S])continue;if(pop(S)>k){k=pop(S);out.clear();}if(pop(S)==k)out.insert(F^S);for(U b=F^S;b;b&=b-1){U t=b&-b;if((a[low(t)]|t)&~cov[S])reach[S|t]=1;}}return {n-k,out};}
void tags(const Gadget&g,const std::vector<int>&lens){const Adj&a=g.a;assert(Sets(a.begin(),a.end()).size()==a.size());std::vector<int> degree3;U tri=0;for(int i=0;i<(int)a.size();++i){if(pop(a[i])==3)degree3.push_back(i);for(U b=a[i];b;b&=b-1)if(a[i]&a[low(b)])tri|=U(1)<<i;}assert(degree3==g.ps);for(int v=0;v<(int)g.ps.size();++v){int p=g.ps[v];assert((a[p]&tri)==(U(3)<<g.ports[v]));int cur=low(a[p]&~tri),prev=p,l=1;while(pop(a[cur])==2){int nxt=low(a[cur]^(U(1)<<prev));prev=cur;cur=nxt;++l;}assert(pop(a[cur])==1&&l==lens[v]);}}
int cases=0,forwardcases=0;long long sets=0;
void check(const Adj&h,const std::vector<int>&lens,bool cross){auto [alpha,mis]=independent(h);auto g=make(h,lens);Sets expected;for(U I:mis)predicted(I,0,g,0,expected);U full=(U(1)<<g.a.size())-1;int d=h.size()-alpha;Sets out;for(int k=0;k<=d;++k){omissions(g.a,full,k,0,0,out);if(k<d)assert(out.empty());}assert(out==expected);if(cross){assert(forward(g.a)==std::make_pair(d,expected));++forwardcases;}tags(g,lens);++cases;sets+=out.size();}
int main(){for(int n=1;n<=5;++n){int bits=n*(n-1)/2;std::vector<int> shorttag(n,1),longtag;for(int i=0;i<n;++i)longtag.push_back(2*i+1);for(U m=0;m<(U(1)<<bits);++m){auto h=input(n,m);check(h,shorttag,n<=3);if(n<=4)check(h,longtag,n<=3);}}
 std::mt19937_64 rng(12027);for(int i=0;i<100;++i){int n=5;auto h=input(n,rng()%(U(1)<<(n*(n-1)/2)));check(h,{1,3,5,7,9},false);}for(int i=0;i<200;++i){int n=6;auto h=input(n,rng()%(U(1)<<(n*(n-1)/2)));check(h,std::vector<int>(n,1),false);}std::cout<<"graph instances "<<cases<<", exact maximum sets "<<sets<<", forward DP crosschecks "<<forwardcases<<"\nPASS\n";}

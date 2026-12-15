// Exact bounded-factor search for Chebyshev-Jacobi pseudoprimes.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std; using U=uint64_t; using W=__uint128_t;
U modmul(U a,U b,U m){return W(a)*b%m;}
U powmod(U a,U e,U m){U r=1%m;while(e){if(e&1)r=modmul(r,a,m);a=modmul(a,a,m);e>>=1;}return r;}
int leg(U a,U p){U v=powmod(a%p,(p-1)/2,p);return v==0?0:v==1?1:-1;}
struct P{U a,b;}; U C;
P mul(P x,P y,U m){return {U((W(x.a)*y.a+W(C)*x.b*y.b)%m),U((W(x.a)*y.b+W(x.b)*y.a)%m)};}
P step(P x,P y,U m){auto z=mul(x,y,m);return {U((W(2)*z.a+m-1)%m),U(W(2)*z.b%m)};}
P cheb(U n,U m){P a={1,0},b={1,1};if(!n)return a;int j=63-__builtin_clzll(n);for(;j>=0;--j){P t=step(a,b,m);t.b=(t.b+m-1)%m;if((n>>j)&1){a=t;b=step(b,b,m);}else{b=t;a=step(a,a,m);}}return a;}
U cheb1(U n,U x,U p){U a=1,b=x;if(!n)return a;for(int j=63-__builtin_clzll(n);j>=0;--j){U t=(2*modmul(a,b,p)+p-x)%p;if((n>>j)&1){a=t;b=(2*modmul(b,b,p)+p-1)%p;}else{a=(2*modmul(a,a,p)+p-1)%p;b=t;}}return a;}
vector<int> primes,spf;
void sieve(int N){spf.assign(N+3,0);for(int i=2;i<=N+2;++i)if(!spf[i]){primes.push_back(i);for(U j=i;j<=U(N+2);j+=i)if(!spf[j])spf[j]=i;}}
vector<U> factors(U n){vector<U> f;for(U q:primes){if(q*q>n)break;if(n%q==0){f.push_back(q);while(n%q==0)n/=q;}}if(n>1)f.push_back(n);return f;}
U inverse(U a,U m){int64_t r=m,s=a,t=0,u=1;while(s){int64_t q=r/s;int64_t z=r-q*s;r=s;s=z;z=t-q*u;t=u;u=z;}assert(r==1);return (t%int64_t(m)+m)%m;}
struct Node{U p,d;bool inert;vector<U> m;}; vector<Node> nodes;
void init(int N){sieve(N);int inert=0,split=0,cap=0;
 for(U p=3;p<=U(N);p+=2){if(spf[p]!=int(p)||p==C)continue;int l=leg(C,p);if(l==0)continue;P z=cheb(p,p*p);if(z.a==1&&z.b==(l==1?1:p*p-1)){++cap;cerr<<"power-cap p="<<p<<"\n";}
  if(l==-1){int eps=leg((C%p)*((C+p-4)%p)%p,p);assert(eps);U d=p*p-eps;for(U q:factors(d))while(d%q==0){auto v=cheb(d/q,p);if(v.a!=1||v.b!=0)break;d/=q;}auto v=cheb(d,p);assert(v.a==1&&v.b==0&&d>2);nodes.push_back({p,d,true,{1,d-1}});++inert;}
  else {if(p%4!=1||leg((4+p-C%p)%p,p)!=1)continue;U b=1;while(b*b%p!=C%p)++b;U x=(1+b)%p,y=(1+p-b)%p;int e=leg((x*x+p-1)%p,p);assert(e);U d=p-e;for(U q:factors(d))while(d%q==0&&cheb1(d/q,x,p)==1)d/=q;U dy=p-e;for(U q:factors(dy))while(dy%q==0&&cheb1(dy/q,y,p)==1)dy/=q;if(d!=dy)continue;vector<U> good;for(U a=1;a<d;++a){if(!(a&1)&&!(d&1))continue;if(gcd(a,d)!=1)continue;U s=modmul(a,a,d);if(s!=1&&s!=d-1)continue;if(cheb1(a,x,p)==y&&cheb1(a,y,p)==x)good.push_back(a);}if(good.size()){nodes.push_back({p,d,false,good});++split;}}
 }
 cerr<<"c="<<C<<" N="<<N<<" inert="<<inert<<" split="<<split<<" p2-cap="<<cap<<"\n";
}
bool compatible(const Node&a,const Node&b,U nr){if(b.d%a.p==0||a.d%b.p==0)return false;U g=gcd(a.d,b.d);for(U m:a.m)if(modmul(a.p,m,g)==nr%g)return true;return false;}
int jac(U c,const vector<int>& ids){int x=1;for(int j:ids)x*=leg(c,nodes[j].p);return x;}
uint64_t leaves=0,hits=0,nonminimal=0,entries=0;
void check(const vector<int>& ids){++leaves;for(int j:ids){const auto& a=nodes[j];U m=1;for(int i:ids)if(i!=j)m=modmul(m,nodes[i].p,a.d);if(find(a.m.begin(),a.m.end(),m)==a.m.end())return;}
 if(jac(C,ids)!=-1)return;
 for(U c=3;c<C;c+=2)if(spf[c]==int(c)&&jac(c,ids)==-1){++nonminimal;return;}
 ++hits;cout<<"COUNTEREXAMPLE c="<<C<<" primes";for(int i:ids)cout<<" "<<nodes[i].p;cout<<"\n"<<flush;
}
struct Entry{U r,inv;vector<int> ids;};
void gen(const vector<int>&cand,const vector<U>&iv,U d,int k,int start,U r,U ri,vector<int>&acc,vector<Entry>&out){if(!k){out.push_back({r,ri,acc});return;}for(int i=start;i+k<=int(cand.size());++i){acc.push_back(cand[i]);gen(cand,iv,d,k-1,i+1,modmul(r,nodes[cand[i]].p,d),modmul(ri,iv[i],d),acc,out);acc.pop_back();}}
struct Pair { U r,ri; int i,j; int next;};
void search5(int h,U target){const auto& b=nodes[h];U d=b.d,nr=modmul(b.p,target,d);vector<int>cand;vector<U>iv;for(int i=0;i<h;++i)if(compatible(nodes[i],b,nr)){cand.push_back(i);iv.push_back(inverse(nodes[i].p%d,d));}int n=cand.size();if(n<4)return;
 vector<Pair> ps;ps.reserve(n*(n-1)/2);unordered_map<U,int> heads;heads.reserve(n*(n-1)/2);
 for(int i=0;i<n;++i)for(int j=i+1;j<n;++j){U r=modmul(nodes[cand[i]].p,nodes[cand[j]].p,d),ri=modmul(iv[i],iv[j],d);auto [it,newval]=heads.try_emplace(r,-1);ps.push_back({r,ri,cand[i],cand[j],it->second});it->second=int(ps.size())-1;}
 entries+=ps.size();for(auto a:ps){auto it=heads.find(modmul(target,a.ri,d));if(it==heads.end())continue;for(int v=it->second;v!=-1;v=ps[v].next){auto b=ps[v];if(a.j<b.i)check({a.i,a.j,b.i,b.j,h});}}
}
void searchK(int h,U target,int k){if(k==5){search5(h,target);return;}auto&b=nodes[h];U d=b.d,nr=modmul(b.p,target,d);vector<int>cand;vector<U>iv;for(int i=0;i<h;++i)if(compatible(nodes[i],b,nr)){cand.push_back(i);iv.push_back(inverse(nodes[i].p%d,d));}if(int(cand.size())<k-1)return;
 int ka=(k-1)/2,kb=k-1-ka;vector<Entry>A,B;vector<int>acc;gen(cand,iv,d,ka,0,1%d,1%d,acc,A);gen(cand,iv,d,kb,0,1%d,1%d,acc,B);entries+=A.size()+B.size();sort(B.begin(),B.end(),[](auto&a,auto&b){return a.r<b.r;});for(auto&a:A){U q=modmul(target,a.inv,d);auto it=lower_bound(B.begin(),B.end(),q,[](auto&a,U r){return a.r<r;});for(;it!=B.end()&&it->r==q;++it)if(a.ids.back()<it->ids.front()){vector<int>ids=a.ids;ids.insert(ids.end(),it->ids.begin(),it->ids.end());ids.push_back(h);check(ids);}}
}
int main(int argc,char**argv){assert(argc>=4);C=stoull(argv[1]);int N=stoi(argv[2]),k=stoi(argv[3]);assert(C<=U(N)&&N<=100000&&k>=3&&k<=11);init(N);assert(spf[C]==int(C));for(int h=0;h<int(nodes.size());++h){for(U t:nodes[h].m)searchK(h,t,k);if(h%100==99)cerr<<"through "<<nodes[h].p<<" entries="<<entries<<" leaves="<<leaves<<" nonminimal="<<nonminimal<<" hits="<<hits<<"\n";}cout<<"DONE c="<<C<<" N="<<N<<" k="<<k<<" entries="<<entries<<" leaves="<<leaves<<" nonminimal="<<nonminimal<<" hits="<<hits<<"\n";}

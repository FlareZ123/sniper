#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <random>
#include <tuple>
#include <vector>
using namespace std;using ll=long long;
using Vec=vector<ll>;
struct Result{int drop;long long accepted; vector<ll> H;};
Result hilbert(const Vec&g){
 ll m=g[0]; vector<ll>d(m,1LL<<60),w(m,-1);
 priority_queue<pair<ll,ll>,vector<pair<ll,ll>>,greater<pair<ll,ll>>>Q;
 Q.emplace(0,0);map<ll,ll>delta;long long accepted=0;
 while(!Q.empty()){
  auto [weight,def]=Q.top();Q.pop();ll r=weight%m;
  if(def>=d[r])continue;
  ll j=(weight-def)/m;assert(j>=0);
  if(w[r]>=0){assert(weight>w[r]);ll prev=(weight-m-d[r])/m;assert(prev<j);delta[prev+1]--;}
  delta[j]++;w[r]=weight;d[r]=def;accepted++;
  for(size_t i=1;i<g.size();i++){ll v=weight+g[i],h=def+g[i]-m;if(h<d[v%m])Q.emplace(v,h);}
 }
 assert(count(w.begin(),w.end(),-1)==0);
 ll H=0;int drop=-1;vector<ll>hv;
 for(auto [j,change]:delta){if(change<0&&drop<0)drop=j;if(j<100000){hv.resize(j,H);H+=change;hv.push_back(H);}else H+=change;}
 assert(H==m);return{drop,accepted,hv};
}
struct Node{Vec g;string tree;};
mt19937_64 rng(37);
ll sample_elem(const Vec&g,int kmax){int k=2+rng()%max(1,kmax-1);ll r=0;for(int i=0;i<k;i++){ll idx=rng()%g.size();if(rng()%4==0)idx=0;r+=g[idx];}return r;}
Node gen(int e,int style,int maxmult){
 if(e==1)return{{1},"N"};
 int x=(style==0||rng()%4==0)?1:1+rng()%(e-1),y=e-x;
 Node A=gen(x,style,maxmult), B=gen(y,style,maxmult);if(A.g.empty()||B.g.empty())return {{},""};
 for(int retry=0;retry<30;retry++){
  ll a=sample_elem(B.g,3+(rng()%3)), b=sample_elem(A.g,3+(rng()%3));
  if(x==1&&rng()%2==0)b=2+rng()%6;if(y==1&&rng()%2==0)a=2+rng()%6;
  if(gcd(a,b)!=1)continue;
  if(min(a*A.g[0],b*B.g[0])>maxmult)continue;
  Vec g;for(ll z:A.g)g.push_back(a*z);for(ll z:B.g)g.push_back(b*z);sort(g.begin(),g.end());
  if(g.back()>10000000)continue;
  assert(adjacent_find(g.begin(),g.end())==g.end());
  return{g,"("+to_string(a)+"*"+A.tree+"+"+to_string(b)+"*"+B.tree+")"};
 }
 return{{},""};
}
int main(int argc,char**argv){
 int reps=argc>1?atoi(argv[1]):100000;int maxmult=argc>2?atoi(argv[2]):2000;if(argc>3)rng.seed(atoll(argv[3]));
 long long tested=0,steps=0;int maxe=0;for(int z=0;z<reps;z++){
  int e=4+rng()%6;Node n=gen(e,rng()%2,maxmult);if(n.g.empty())continue;
  auto r=hilbert(n.g);tested++;steps+=r.accepted;maxe=max(maxe,e);
  if(r.drop>=0){cout<<"COUNTEREXAMPLE g=";for(ll v:n.g)cout<<v<<",";cout<<" tree="<<n.tree<<" drop at "<<r.drop<<" H=";for(ll x:r.H)cout<<x<<",";cout<<"\n";return 0;}
  if(tested%10000==0)cerr<<"tested "<<tested<<" accepted "<<steps<<"\n";
 }
 cout<<"PASS tested "<<tested<<" total frontiers "<<steps<<" max edim "<<maxe<<"\n";
}

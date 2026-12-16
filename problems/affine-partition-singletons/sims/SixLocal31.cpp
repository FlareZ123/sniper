#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdio>
#include <fstream>
#include <iostream>
#include <map>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int P=17;
int mod(int x){ x%=P; return x<0?x+P:x; }
int pw(int x,int n){int z=1;while(n-- >0)z=z*x%P;return z;}
int inv(int x){return pw(x,15);}
using Mask=uint32_t;
vector<int> elems(Mask b){vector<int> a;for(int x=0;x<17;x++)if(b>>x&1)a.push_back(x);return a;}
Mask transform(Mask b,int u,int v){Mask c=0;for(int x:elems(b))c|=1u<<mod(u*x+v);return c;}
vector<Mask> reps(int n){set<Mask> seen;vector<Mask> r;for(Mask m=0;m<(1u<<17);m++)if(__builtin_popcount(m)==n&&!seen.count(m)){r.push_back(m);for(int u=1;u<17;u++)for(int v=0;v<17;v++)seen.insert(transform(m,u,v));}return r;}
// All split monic polynomials with roots in K, of degree <= d.
vector<vector<int>> mults(const vector<int>& a,int d){vector<vector<int>> v{{}};for(int k=1;k<=d;k++){size_t z=v.size();for(size_t i=0;i<z;i++)if((int)v[i].size()==k-1){auto b=v[i];for(int t:a)if(b.empty()||b.back()<=t){auto c=b;c.push_back(t);v.push_back(c);}}}return v;}
int prod(const vector<int>& b,int x){int z=1;for(int t:b)z=mod(z*(x-t));return z;}
struct Q {array<int,3> c; vector<int> sq;};
vector<Q> qs(const vector<int>& E){vector<Q> out;int rt[17];fill(rt,rt+17,-1);for(int i=0;i<=8;i++)rt[i*i%17]=i;auto add=[&](array<int,3> c){Q q{c,{}};for(int x:E){int v=mod(c[0]+c[1]*x+c[2]*x*x);if(rt[v]<0)return;q.sq.push_back(rt[v]);}out.push_back(q);};add({1,0,0});for(int t=0;t<17;t++)add({mod(t*t),mod(-2*t),1});if(E.size()==10)for(int a=0;a<17;a++)for(int b=a+1;b<17;b++)add({mod(3*a*b),mod(-3*(a+b)),3});return out;}
using Vec=array<int,4>;
Vec add(Vec a,Vec b){for(int i=0;i<4;i++)a[i]=mod(a[i]+b[i]);return a;}
Vec neg(Vec a){for(int& x:a)x=mod(-x);return a;}
int code(Vec a){int z=0;for(int x:a)z=z*17+x;return z;}
// For each possible sign choice, enumerate four homogeneous linear moments.
// First nonzero root fixed positive (global negation); zero roots have no sign.
// Meet-in-middle exact match, no probabilistic hashes/solver.
vector<pair<Vec,int>> half(const vector<Vec>& v,int lo,int hi){vector<pair<Vec,int>> a{{{0,0,0,0},0}};for(int i=lo;i<hi;i++){size_t n=a.size();for(size_t j=0;j<n;j++){auto old=a[j];a[j].first=add(old.first,v[i]);a.push_back({add(old.first,neg(v[i])),old.second|(1<<i)});}}return a;}
bool affine(const vector<int>& E,const vector<int>& z){int a=mod((z[1]-z[0])*inv(mod(E[1]-E[0]))),b=mod(z[0]-a*E[0]);for(size_t i=0;i<E.size();i++)if(mod(a*E[i]+b)!=z[i])return false;return true;}
int main(int argc,char** argv){int n=argc>1?atoi(argv[1]):6;int d=11-n;auto R=reps(n);long long tests=0, profiles=0, ds=0, orbits=0;int maxp=0;map<int,long long> hist;for(Mask K:R){auto A=elems(K),E=elems(((1u<<17)-1)^K);auto D=mults(A,d);auto Qs=qs(E);long long local=0;for(auto& roots:D){int w[17];for(int x:E)w[x]=mod(prod(A,x)*prod(roots,x));int cnt=0;for(auto& q:Qs){tests++;vector<Vec> v;vector<int> at;for(size_t i=0;i<E.size();i++)if(q.sq[i]){int x=E[i],c=mod(w[x]*q.sq[i]);Vec vv{};for(int k=0;k<4;k++)vv[k]=mod(c*pw(x,k));v.push_back(vv);at.push_back((int)i);}if(v.empty())continue;int m=(1+(int)v.size())/2;auto a=half(v,1,m),b=half(v,m,(int)v.size());unordered_multimap<int,int> bb;bb.reserve(b.size()*2);for(auto& z:b)bb.emplace(code(z.first),z.second);for(auto& z:a){auto target=code(neg(add(z.first,v[0])));auto [p,e]=bb.equal_range(target);for(;p!=e;++p){auto vals=q.sq;int mask=z.second|p->second;for(size_t j=0;j<at.size();j++)if(mask>>j&1)vals[at[j]]=mod(-vals[at[j]]);if(affine(E,vals))continue;cnt++;profiles++;local++;printf("%u %zu",K,roots.size());for(int t:roots)printf(" %d",t);for(int c:q.c)printf(" %d",c);for(int t:vals)printf(" %d",t);puts("");}}}if(cnt){ds++;maxp=max(maxp,cnt);hist[cnt]++;}}if(local)orbits++;}fprintf(stderr,"n=%d reps=%zu tests=%lld profiles=%lld D=%lld orbits=%lld maxp=%d\n",n,R.size(),tests,profiles,ds,orbits,maxp);for(auto [k,v]:hist)fprintf(stderr,"%d:%lld ",k,v);fprintf(stderr,"\n");}

#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <string>
#include <vector>
using namespace std; using U=uint64_t;using W=__uint128_t;
const U B=10000000000000ULL, L=1000000000000ULL;
string dec(W x){if(!x)return "0";string s;while(x){s+=char('0'+x%10);x/=10;}reverse(s.begin(),s.end());return s;}
struct Item{W psi; U code;};
map<pair<int,int>,vector<W>> cache;
const vector<W>& local(int p,int n){auto key=make_pair(p,n);auto it=cache.find(key);if(it!=cache.end())return it->second;vector<W> v;vector<W> powers(2*n+1,1);for(int i=1;i<=2*n;i++)powers[i]=powers[i-1]*p;
// Conjugate partitions: positive nonincreasing column heights sum to n.
auto gen=[&](auto&& self,int rem,int maxh,int j,int s,W omitted)->void{if(!rem){v.push_back(powers[n+j]-(p-1)*omitted);return;}for(int h=1;h<=min(rem,maxh);h++)self(self,rem-h,h,j+1,s+h,omitted+powers[j+s]);};gen(gen,n,n,0,0,0);sort(v.begin(),v.end());assert(adjacent_find(v.begin(),v.end())==v.end());return cache.emplace(key,move(v)).first->second;}
int main(){U lim=B;int R=0;while(U(R+1)*(R+1)<=lim)R++;vector<int> spf(R+1);for(int p=2;p<=R;p++)if(!spf[p])for(int j=p;j<=R;j+=p)if(!spf[j])spf[j]=p;auto fact=[&](int a){map<int,int> m;while(a>1){int p=spf[a];assert(p>=2);m[p]++;a/=p;}return m;};U orders=0,types=0,collisions=0,primitive=0;vector<U> os(10),ts(10);vector<Item> products;for(int b=1;U(b)*b*b<=lim;b++){auto fb=fact(b);bool sf=true;for(auto [p,e]:fb)if(e!=1)sf=false;if(!sf)continue;U b3=U(b)*b*b;for(int a=1;U(a)*a<=lim/b3;a++){U n=U(a)*a*b3;if(n<=L)continue;auto f=fact(a);for(auto &[p,e]:f)e*=2;for(auto [p,e]:fb)f[p]+=3;if(f.size()<2)continue;products={{1,0}};U stride=1;vector<pair<U,U>> radix;for(auto [p,e]:f){auto &v=local(p,e);vector<Item> newp;newp.reserve(products.size()*v.size());U j=0;for(auto y:v){for(auto x:products)newp.push_back({x.psi*y,x.code+stride*j});j++;}products.swap(newp);stride*=v.size();U pe=1;for(int k=0;k<e;k++)pe*=p;radix.push_back({v.size(),pe});}sort(products.begin(),products.end(),[](auto a,auto b){return a.psi<b.psi;});for(size_t i=0;i<products.size();){size_t j=i+1;while(j<products.size()&&products[j].psi==products[i].psi)j++;for(size_t u=i;u<j;u++)for(size_t v=u+1;v<j;v++){U x=products[u].code,y=products[v].code,reduced=n;for(auto [m,pe]:radix){if(x%m==y%m)reduced/=pe;x/=m;y/=m;}collisions++;if(reduced==n)primitive++;cout<<"collision N="<<n<<" psi="<<dec(products[u].psi)<<" reduced="<<reduced<<"\n";}i=j;}orders++;types+=products.size();os[f.size()]++;ts[f.size()]+=products.size();}}cout<<"limit="<<lim<<" lower="<<L<<" orders="<<orders<<" types="<<types<<" collisions="<<collisions<<" primitive="<<primitive<<"\n";for(int i=2;i<10;i++)if(os[i])cout<<"support="<<i<<" orders="<<os[i]<<" types="<<ts[i]<<"\n";}

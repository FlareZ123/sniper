#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using U=uint64_t;
using V=array<U,5>;
const int K=4353,M=1089,A=241;
U modpow(U a,U b,U p){U r=1;for(;b;b>>=1,a=a*a%p)if(b&1)r=r*a%p;return r;}
bool prime(U p){if(p<2)return false;for(U i=2;i*i<=p;++i)if(p%i==0)return false;return true;}
struct Field{U p,z;bool ext; U size()const{return ext?p*p:p;}U mul(U x,U y)const{if(!ext)return x*y%p;U a=x%p,b=x/p,c=y%p,d=y/p;U re=(a*c+p*p-b*d)%p,im=(a*d+b*c+p*p-b*d)%p;return re+p*im;}U sub(U x,U y)const{if(!ext)return (x+p-y)%p;return (x%p+p-y%p)%p+p*((x/p+p-y/p)%p);}U pow(U x,U n)const{U r=1;while(n){if(n&1)r=mul(r,x);x=mul(x,x);n>>=1;}return r;}U inv(U x)const{assert(x);U y=pow(x,size()-2);assert(mul(x,y)==1);return y;}U X(int e)const{e=(e%K+K)%K;return pow(mul(modpow(2,485,p),z),e);}U bin(int e)const{U v=sub(1,X(e));assert(v);return v;}};
array<Field,5> f;
V mul(const V& a,const V& b){V c;for(int j=0;j<5;++j)c[j]=f[j].mul(a[j],b[j]);return c;}
V inv(const V& a){V c;for(int j=0;j<5;++j)c[j]=f[j].inv(a[j]);return c;}
V ones(){return {1,1,1,1,1};}
struct Half{V v,iv;int a,b;};
U key(const V& v,const array<int,3>& c){U r=0;for(int j:c){assert(v[j]<f[j].size());r=r*f[j].size()+v[j];}return r;}
int main(){U p0=2903,p1=174121,p2=696481;auto root=[](U p){for(U a=2;a<p;++a){U z=modpow(a,(p-1)/3,p);if(z!=1){assert(modpow(z,3,p)==1);return z;}}abort();};U z1=root(p1),z2=root(p2);f={Field{p0,p0,true},Field{p1,z1,false},Field{p1,z1*z1%p1,false},Field{p2,z2,false},Field{p2,z2*z2%p2,false}};assert(prime(1451));for(auto g:f){assert(prime(g.p)&&modpow(2,1451,g.p)==1&&modpow(2,1,g.p)!=1);assert(g.pow(g.z,3)==1&&g.z!=1);assert(g.X(M)==2&&g.X(K)==1&&g.X(K/3)!=1&&g.X(K/1451)!=1);cerr<<"field "<<g.p<<" "<<g.z<<" "<<g.size()<<"\n";}vector<array<int,3>> triples;for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)for(int k=j+1;k<5;++k){triples.push_back({i,j,k});assert((__uint128_t)f[i].size()*f[j].size()*f[k].size()<=UINT64_MAX);}
U total=0,raw=0,valid=0;array<U,10> hits{};for(int w=1;w<=119;++w){V h;vector<V> r(241),ri(241);for(int j=0;j<5;++j){auto g=f[j];h[j]=g.mul(g.X(-M-w),g.mul(g.bin(-A),g.inv(g.bin(-M-w-A))));for(int s=1;s<241;++s){r[s][j]=g.mul(g.bin(M-s),g.inv(g.bin(-w-s)));ri[s][j]=g.inv(r[s][j]);}h[j]=g.mul(h[j],r[121][j]);}V target=inv(h);vector<Half> H;H.push_back({ones(),ones(),0,0});for(int i=1;i<241;++i)if(i!=121){H.push_back({r[i],ri[i],i,0});for(int j=i+1;j<241;++j)if(j!=121)H.push_back({mul(r[i],r[j]),mul(ri[i],ri[j]),i,j});}assert(H.size()==28681);for(int t=0;t<10;++t){auto c=triples[t];vector<pair<U,int>> table;table.reserve(H.size());for(int i=0;i<(int)H.size();++i)table.emplace_back(key(H[i].v,c),i);sort(table.begin(),table.end());for(int i=0;i<(int)H.size();++i){U wanted=key(mul(target,H[i].iv),c);auto lo=lower_bound(table.begin(),table.end(),make_pair(wanted,-1));for(auto it=lo;it!=table.end()&&it->first==wanted;++it){++raw;const Half &a=H[i],&b=H[it->second];if((a.a&& (a.a==b.a||a.a==b.b))||(a.b&&(a.b==b.a||a.b==b.b)))continue;++valid;++hits[t];cerr<<"MATCH "<<w<<" "<<t<<" "<<a.a<<" "<<a.b<<" "<<b.a<<" "<<b.b<<"\n";}}total+=H.size();}if(w%10==0)cerr<<"done "<<w<<" raw "<<raw<<" valid "<<valid<<"\n";}
cout<<"weights 119 triples 10 half-size 28681 queries "<<total<<" raw "<<raw<<" disjoint "<<valid<<"\n";for(int t=0;t<10;++t)cout<<"triple "<<t<<" "<<hits[t]<<"\n";return valid?1:0;}

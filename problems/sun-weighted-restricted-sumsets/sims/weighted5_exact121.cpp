// Exact five-input consecutive-weight certificate. Agent 121.
// C++17, standard library only. Integer arithmetic; no randomness.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
using A4=array<int,4>; using A5=array<int,5>;
using I=long long;
vector<A4> V,N,H,B;
int mod(I x,int p){int r=x%p;return r<0?r+p:r;}
A4 primitive(A4 a){int g=0;for(int x:a)g=gcd(g,x);if(!g)return a;for(int x:a)if(x){if(x<0)g=-g;break;}for(int&x:a)x/=g;return a;}
A4 diff(A4 a,A4 b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
A5 lift(A4 a){return {-accumulate(a.begin(),a.end(),0),a[0],a[1],a[2],a[3]};}
A4 drop(A5 a){return {a[1],a[2],a[3],a[4]};}
void setup(){
 A5 w={0,1,2,3,4};do{V.push_back(drop(w));}while(next_permutation(w.begin(),w.end()));
 set<A4> ns,hs,bs;for(int i=0;i<120;i++)for(int j=0;j<i;j++)ns.insert(primitive(diff(V[i],V[j])));
 for(auto n:ns){A5 a=lift(n),b=a;sort(a.begin(),a.end());for(int&x:b)x=-x;sort(b.begin(),b.end());hs.insert(primitive(drop(min(a,b))));}
 for(int i=0;i<5;i++)for(int j=i+1;j<5;j++){A5 a={};a[i]=1;a[j]=-1;bs.insert(primitive(drop(a)));}
 N.assign(ns.begin(),ns.end());H.assign(hs.begin(),hs.end());B.assign(bs.begin(),bs.end());
 assert(V.size()==120&&N.size()==1370&&H.size()==27&&B.size()==10);
 for(auto b:B)assert(ns.count(b));for(int i=0;i<4;i++){A4 e={};e[i]=1;assert(ns.count(e));}
 // Every primitive normal has squared norm at most 40 in the sum-zero space;
 // any raw difference is at most 4 in each coordinate, so removed gcd is <=4.
 for(auto n:N){I q=0;for(auto x:lift(n))q+=x*x;assert(q<=40);}
}
array<I,6> wedge(A4 a,A4 b){return {I(a[0])*b[1]-I(a[1])*b[0],I(a[0])*b[2]-I(a[2])*b[0],I(a[0])*b[3]-I(a[3])*b[0],I(a[1])*b[2]-I(a[2])*b[1],I(a[1])*b[3]-I(a[3])*b[1],I(a[2])*b[3]-I(a[3])*b[2]};}
A4 cross3(const array<I,6>&w,A4 c){return {int(w[3]*c[3]-w[4]*c[2]+w[5]*c[1]),int(-w[1]*c[3]+w[2]*c[2]-w[5]*c[0]),int(w[0]*c[3]-w[2]*c[1]+w[4]*c[0]),int(-w[0]*c[2]+w[1]*c[1]-w[3]*c[0])};}
bool zero(A4 a,int p){for(int x:a)if(p?mod(x,p)!=0:x!=0)return false;return true;}
// Canonical rational direction modulo translation, nonzero scale, and relabelling.
uint64_t ratkey(A4 r){A5 a={0,r[0],r[1],r[2],r[3]};sort(a.begin(),a.end());for(int i=1;i<5;i++)if(a[i]==a[i-1])return 0;int t=a[0];for(int&x:a)x-=t;int g=0;for(int x:a)g=gcd(g,x);for(int&x:a)x/=g;A5 b={0,a[4]-a[3],a[4]-a[2],a[4]-a[1],a[4]};a=min(a,b);uint64_t key=0;for(int x:a){assert(x>=0&&x<1024);key=(key<<10)|x;}return key;}
A4 unpack(uint64_t u){A4 a;for(int i=3;i>=0;i--){a[i]=u&1023;u>>=10;}assert(!u);return a;}
int ratcount(A4 a){array<I,120> vals;int i=0;for(auto v:V){I s=0;for(int j=0;j<4;j++)s+=I(v[j])*a[j];vals[i++]=s;}sort(vals.begin(),vals.end());return unique(vals.begin(),vals.end())-vals.begin();}
// Exact rank-one and rank-two quotients, in Q (p=0) or F_p.
int lowrank(int p,int rank){int best=120;I tested=0;for(A4 h:H){if(zero(h,p))continue;int i=0;while(p?mod(h[i],p)==0:h[i]==0)i++;
 if(rank==1){auto key=[&](A4 v){array<I,3> a;int t=0;for(int j=0;j<4;j++)if(j!=i){I x=I(h[i])*v[j]-I(h[j])*v[i];a[t++]=p?mod(x,p):x;}return a;};bool valid=true;for(auto b:B)if(key(b)==array<I,3>{})valid=false;if(!valid)continue;set<array<I,3>> s;for(auto v:V)s.insert(key(v));best=min(best,(int)s.size());tested++;}
 else for(A4 k:N){int j=-1;I d=0;for(int t=0;t<4;t++)if(t!=i){I z=I(h[i])*k[t]-I(h[t])*k[i];if(p?mod(z,p)!=0:z!=0){j=t;d=z;break;}}if(j<0)continue;
  auto key=[&](A4 v){I u=I(v[i])*k[j]-I(v[j])*k[i],w=I(h[i])*v[j]-I(h[j])*v[i];array<I,2> a;int t=0;for(int l=0;l<4;l++)if(l!=i&&l!=j){I x=d*v[l]-u*h[l]-w*k[l];a[t++]=p?mod(x,p):x;}return a;};bool valid=true;for(auto b:B)if(key(b)==array<I,2>{})valid=false;if(!valid)continue;set<array<I,2>> s;for(auto v:V)s.insert(key(v));best=min(best,(int)s.size());tested++;
 }
 }cout<<"lowrank p="<<p<<" rank="<<rank<<" tested="<<tested<<" min="<<best<<endl;return best;}
void rational(){assert(lowrank(0,1)>21);assert(lowrank(0,2)>21);unordered_set<uint64_t> dirs;I triples=0,valid=0;for(A4 h:H){for(int i=0;i<(int)N.size();i++){auto w=wedge(h,N[i]);if(all_of(w.begin(),w.end(),[](I x){return x==0;}))continue;for(int j=0;j<i;j++){triples++;auto r=cross3(w,N[j]);if(zero(r,0))continue;auto k=ratkey(r);if(k){valid++;dirs.insert(k);}}}}
 int best=120;vector<uint64_t> eq;for(auto k:dirs){int c=ratcount(unpack(k));if(c<best){best=c;eq.clear();}if(c==best)eq.push_back(k);}sort(eq.begin(),eq.end());cout<<"rational triples="<<triples<<" valid="<<valid<<" affine_orbits="<<dirs.size()<<" min="<<best<<" equality="<<eq.size()<<endl;for(auto k:eq){for(int x:unpack(k))cout<<x<<",";cout<<endl;}assert(best==21&&eq.size()==1&&unpack(eq[0])==A4({1,2,3,4}));}
// Finite prime-field census: one evaluation per affine orbit of five-element sets.
// Each representative contains 0 and 1. Mark all 20 ordered-pair normalizations.
uint64_t C2(uint64_t n){return n<2?0:n*(n-1)/2;}
uint64_t C3(uint64_t n){return n<3?0:n*(n-1)*(n-2)/6;}
uint64_t idx(int a,int b,int c){return C3(c-2)+C2(b-2)+(a-2);}
struct Bits{vector<uint64_t> a;Bits(uint64_t n):a((n+63)/64){}bool get(uint64_t i){return (a[i>>6]>>(i&63))&1;}bool mark(uint64_t i){uint64_t mask=1ULL<<(i&63);bool old=a[i>>6]&mask;a[i>>6]|=mask;return !old;}};
int fieldcount(A5 a,int p,int limit,vector<int>&stamp,int&tick){++tick;int n=0;for(auto v:V){int s=(v[0]+v[1]*a[2]+v[2]*a[3]+v[3]*a[4])%p;if(stamp[s]!=tick){stamp[s]=tick;if(++n>limit)return n;}}return n;}
void finite(int p){int target=min(p,21);Bits seen(C3(p-2));vector<int> inv(p),stamp(p);inv[1]=1;for(int i=2;i<p;i++)inv[i]=p-int(I(p/i)*inv[p%i]%p);I total=0,orbits=0,eq=0;int best=p+1,tick=0;vector<A5> examples;for(int z=4;z<p;z++)for(int y=3;y<z;y++)for(int x=2;x<y;x++){auto id=idx(x,y,z);if(seen.get(id))continue;A5 a={0,1,x,y,z};orbits++;int c=fieldcount(a,p,target,stamp,tick);if(c<best){best=c;eq=0;examples.clear();}if(c==best){eq++;if(examples.size()<12)examples.push_back(a);}for(int i=0;i<5;i++)for(int j=0;j<5;j++)if(i!=j){array<int,3>b;int t=0;int d=inv[mod(a[j]-a[i],p)];for(int k=0;k<5;k++)if(k!=i&&k!=j)b[t++]=mod(I(a[k]-a[i])*d,p);sort(b.begin(),b.end());assert(b[0]>=2&&b[0]<b[1]&&b[1]<b[2]);total+=seen.mark(idx(b[0],b[1],b[2]));}}
 assert(total==(I)C3(p-2));cout<<"p="<<p<<" normalized="<<total<<" orbits="<<orbits<<" min="<<best<<" equality_orbits="<<eq<<" witnesses=";for(auto a:examples){cout<<"[";for(int x:a)cout<<x<<",";cout<<"]";}cout<<endl;assert(best==target);if(p==23){assert(eq==2&&examples[0]==A5({0,1,2,3,4})&&examples[1]==A5({0,1,3,5,6}));}if(p>=29)assert(eq==1&&examples[0]==A5({0,1,2,3,4}));}
bool prime(int p){if(p<2)return false;for(int i=2;i*i<=p;i++)if(p%i==0)return false;return true;}
int main(int argc,char**argv){setup();int mode=argc>1?atoi(argv[1]):0;if(mode==0||mode==1)rational();if(mode==0||mode==3){int lo=argc>2?atoi(argv[2]):7,hi=argc>3?atoi(argv[3]):253;for(int p=lo;p<=hi;p++)if(prime(p)){assert(lowrank(p,1)>21);assert(lowrank(p,2)>21);}}if(mode==0||mode==2){int lo=argc>2?atoi(argv[2]):7,hi=argc>3?atoi(argv[3]):715;for(int p=lo;p<=hi;p++)if(prime(p))finite(p);}return 0;}

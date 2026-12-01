// Exact search in complements that are disjoint unions of complete multipartite graphs.
// Supported cap 39 or 42; assertions enabled.
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cstdlib>
#include <cassert>
#include <algorithm>
#include <unordered_map>
using namespace std;
using R=array<int64_t,4>;
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash {size_t operator()(const R&a) const {uint64_t x=0x9e3779b97f4a7c15ULL;for(auto v:a)x=mix(x^uint64_t(v));return x;}};
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R target(R a){return {-1-a[0],-a[1],-a[2],-a[3]};}
R xm(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R factor(R a,int m){R b=xm(a);for(int i=0;i<4;i++)a[i]+=m*b[i];return a;}
struct Atom {int n; R r; vector<int> p;};
vector<Atom> atoms;
vector<int> part;
unordered_map<R,int,Hash> ai;
void gen(int n,int rem,int lo,R r){if(!rem){if(part.size()==1 && n!=1)return;r[0]--;if(ai.emplace(r,n).second)atoms.push_back({n,r,part});return;}for(int p=lo;p<=rem;p++){part.push_back(p);gen(n,rem-p,p,factor(r,p));part.pop_back();}}
unordered_map<R,uint8_t,Hash> best;
uint64_t visited=0;
int cap,B,opt;R ar,br;int ac,bc;
void update(R a,int n,R b,int m){if(n+m<opt){opt=n+m;ar=a;br=b;ac=n;bc=m;cerr<<"NEW MIN CANDIDATE "<<opt<<" split "<<n<<"+"<<m<<endl;}}
void scan(int start,int n,R r){visited++;auto it=best.find(target(r));if(it!=best.end())update(r,n,it->first,it->second);auto [p,fresh]=best.emplace(r,n);if(!fresh&&n<p->second)p->second=n;
 for(int j=start;j<(int)atoms.size()&&n+atoms[j].n<=B;j++)scan(j,n+atoms[j].n,add(r,atoms[j].r));}
vector<int> path;
bool reconstruct(int start,int n,R r){if(n==0){return r==R{0,0,0,0};}for(int j=start;j<(int)atoms.size()&&atoms[j].n<=n;j++){auto z=r;for(int k=0;k<4;k++)z[k]-=atoms[j].r[k];path.push_back(j);if(reconstruct(j,n-atoms[j].n,z))return true;path.pop_back();}return false;}
void print(R r,int n){path.clear();if(n>B){for(int j=0;j<(int)atoms.size();j++)if(atoms[j].n==n&&atoms[j].r==r){path.push_back(j);break;}assert(!path.empty());}else assert(reconstruct(0,n,r));for(int j:path){cout<<" [";for(int k:atoms[j].p)cout<<k<<",";cout<<"]";}cout<<endl;}
int main(int argc,char**argv){cap=argc>1?atoi(argv[1]):42;assert(cap==39||cap==42);B=2*cap/3;opt=cap+1;for(int n=1;n<=cap;n++)gen(n,n,1,{1,0,0,0});cerr<<"atoms "<<atoms.size()<<" cap "<<cap<<" split "<<B<<endl;best.reserve(4000000);scan(0,0,{0,0,0,0});cerr<<"enumerated "<<visited<<" unions; "<<best.size()<<" distinct residues\n";for(auto &a:atoms)if(a.n>B){auto it=best.find(target(a.r));if(it!=best.end())update(a.r,a.n,it->first,it->second);}if(opt<=cap){cout<<"EXACT MIN "<<opt<<endl;print(ar,ac);print(br,bc);}else cout<<"NO order <= "<<cap<<endl;}

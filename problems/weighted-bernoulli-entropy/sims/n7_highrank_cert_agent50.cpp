// Positive orientations of rank-five kernels, rank-six rays, and exact residual signatures.
#include <array>
#include <vector>
#include <algorithm>
#include <iostream>
#include <fstream>
#include <map>
#include <set>
#include <unordered_set>
#include <numeric>
#include <cstdint>
#include <cassert>
using namespace std;
constexpr int N=7,K=1<<N;using I=long long;using U=uint64_t;
template<size_t S>struct Hash{size_t operator()(const array<int,S>&v)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(int x:v)h^=uint32_t(x)+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
struct VH{size_t operator()(const vector<U>&v)const{uint64_t h=0x9e3779b97f4a7c15ULL;for(U x:v)h^=x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);return h;}};
using R=array<int,N>;using C=array<int,N+1>;using Sig=vector<U>;
vector<R> zs;unordered_set<R,Hash<N>> rays;unordered_set<Sig,VH>sigs;
I costs[8][8]{},P[8][8]{};int pc[K];I examined=0,passed=0,failed=0;
struct Relation{int a,b,h,d;};
struct Fibers{vector<vector<int>>f;vector<Relation>rs;};
template<int D>using Rows=array<array<int,D>,N>;
template<int D>Fibers groups(const Rows<D>&W){array<pair<array<int,D>,int>,K> g{};g[0].second=0;for(int i=1;i<K;i++){int j=__builtin_ctz((unsigned)i),m=i&(i-1);g[i].first=g[m].first;for(int t=0;t<D;t++)g[i].first[t]+=W[j][t];g[i].second=i;}sort(g.begin(),g.end());Fibers F;bool seen[K*K]{};for(int i=0,j;i<K;i=j){for(j=i+1;j<K&&g[j].first==g[i].first;j++);if(j-i<2)continue;vector<int>f;for(int l=i;l<j;l++)f.push_back(g[l].second);F.f.push_back(f);for(int l=0;l<(int)f.size();l++)for(int k=l+1;k<(int)f.size();k++){int a=f[l]&~f[k],b=f[k]&~f[l];if(a>b)swap(a,b);int z=a*K+b;if(seen[z])continue;seen[z]=true;F.rs.push_back({a,b,pc[a|b],pc[a]-pc[b]});}}return F;}
void check(const Fibers&F,int sign,int target){examined++;I tot=0,best=0;for(auto r:F.rs){int d=abs(r.d-2*(pc[r.a&sign]-pc[r.b&sign]));assert(d<=r.h-2&&r.h>=2);I b=costs[r.h][d];assert(b>0);tot+=b;best=max(best,b-P[r.h][d]);}if(tot<=1000000LL*target||tot-best<=1000000LL*target){passed++;return;}failed++;Sig s;for(auto&f:F.f){U v=0;for(int x:f)v+=U(1)<<(6*pc[x^sign]);s.push_back(v);}sort(s.begin(),s.end());sigs.insert(move(s));}
void process_child(const Rows<2>&W,int target){auto F=groups<2>(W);bool seen[K]{};for(int i=0;i<N;i++)for(int b:{-1,1}){int mask=0;for(int j=0;j<N;j++){int z=W[i][0]*W[j][1]-W[i][1]*W[j][0];if(!z)z=b*(W[i][0]*W[j][0]+W[i][1]*W[j][1]);assert(z);if(z<0)mask|=1<<j;}mask=min(mask,(K-1)^mask);if(!seen[mask])seen[mask]=true,check(F,mask,target);}
 // Every extension normal is a nonzero signed ternary sum of the kernel rows.
 vector<array<int,2>> cs;cs.reserve(zs.size());for(auto z:zs){int a=0,b=0;for(int i=0;i<N;i++)a+=z[i]*W[i][0],b+=z[i]*W[i][1];int g=gcd(abs(a),abs(b));if(!g)continue;if(a<0||(!a&&b<0))g=-g;cs.push_back({a/g,b/g});}sort(cs.begin(),cs.end());cs.erase(unique(cs.begin(),cs.end()),cs.end());
 for(auto c:cs){R w{};int g=0;bool ok=true;for(int i=0;i<N;i++){w[i]=abs(c[0]*W[i][1]-c[1]*W[i][0]);if(!w[i]){ok=false;break;}g=gcd(g,w[i]);}if(!ok)continue;for(int&x:w)x/=g;sort(w.begin(),w.end());rays.insert(w);}
}
void write_sigs(const string&path){ofstream out(path);assert(out);for(auto&s:sigs){map<C,int>m;C rem={1,7,21,35,35,21,7,1};for(U z:s){C c{};for(int k=0;k<=N;k++){c[k]=(z>>(6*k))&63;rem[k]-=c[k];assert(rem[k]>=0);}m[c]++;}for(int k=0;k<=N;k++)if(rem[k]){C c{};c[k]=1;m[c]+=rem[k];}for(auto [c,k]:m){out<<k<<' ';for(int x:c)out<<x<<' ';}out<<'\n';}}
int main(int argc,char**argv){assert(argc==5);int mode=atoi(argv[1]);int target=atoi(argv[2]);for(int i=0;i<K;i++)pc[i]=__builtin_popcount((unsigned)i);{ifstream f("/tmp/curvature_cost.txt");int n,h,d;I c;while(f>>n>>h>>d>>c)if(n==N)costs[h][d]=c;for(int h=2;h<=N;h++)for(int d=h%2;d<=h-2;d+=2){assert(costs[h][d]);I den=1LL<<(h-1);P[h][d]=(I(max(69*h+31*d*d,70*h+30*d*d))*10000+den-1)/den;}}
 for(int x=0;x<2187;x++){int y=x;R z{};for(int i=0;i<N;i++)z[i]=y%3-1,y/=3;int f=0;for(int a:z)if(a){f=a;break;}if(f==1)zs.push_back(z);}assert(zs.size()==1093);
 ifstream in(argv[3]);assert(in);I n=0;if(mode==5){int den;while(in>>den){Rows<2>W{};for(auto&r:W)for(int&x:r)in>>x;assert(in);process_child(W,target);if(++n%100000==0)cerr<<"children "<<n<<" examined "<<examined<<" pass "<<passed<<" signatures "<<sigs.size()<<" rays "<<rays.size()<<endl;}ofstream out(string(argv[4])+".rays");assert(out);for(auto w:rays){for(int x:w)out<<x<<' ';out<<'\n';}}
 else{assert(mode==6);R w;while(in>>w[0]){for(int i=1;i<N;i++)in>>w[i];assert(in);Rows<1>W{};for(int i=0;i<N;i++)W[i][0]=w[i];check(groups<1>(W),0,target);if(++n%100000==0)cerr<<"rays "<<n<<" examined "<<examined<<" pass "<<passed<<" signatures "<<sigs.size()<<endl;}}
 assert(examined==passed+failed);cerr<<"mode "<<mode<<" inputs "<<n<<" examined "<<examined<<" pass "<<passed<<" fail "<<failed<<" signatures "<<sigs.size()<<" rays "<<rays.size()<<endl;write_sigs(string(argv[4])+".sigs");}

#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using R=array<int64_t,4>;
R operator+(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R operator-(R a,R b){for(int i=0;i<4;i++)a[i]-=b[i];return a;}
R X(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
R Xi(R a){return {a[1],a[2]-3*a[0],a[3],-a[0]};}
uint64_t hv(R a){return uint64_t(a[0])*0x9e3779b185ebca87ULL + uint64_t(a[1])*0xc2b2ae3d27d4eb4fULL+uint64_t(a[2])*0x165667b19e3779f9ULL+uint64_t(a[3])*0x85ebca77c2b2ae63ULL;}
uint64_t mix(uint64_t a){a^=a>>30;a*=0xbf58476d1ce4e5b9ULL;a^=a>>27;a*=0x94d049bb133111ebULL;return a^(a>>31);}
struct Hash {static constexpr int H=16384;int stamp[H]{},idx[H]{},now=0;uint64_t h[H]{};void clear(){++now;}void insert(uint64_t v,int i){int p=mix(v)&(H-1);while(stamp[p]==now)p=(p+1)&(H-1);stamp[p]=now;h[p]=v;idx[p]=i;} template<class F> void get(uint64_t v,F f){int p=mix(v)&(H-1);while(stamp[p]==now){if(h[p]==v)f(idx[p]);p=(p+1)&(H-1);}}};
constexpr int rows[]={730,3698,1618,1618,1762,141,2085,1650,1404,1643,1651,3862,132,1618,2552};
constexpr int ext[]={3564,3580,2747,3895,1742,911,3859,3895,3819,3580,987,975};
struct Base {int del[3],E;vector<int> row;};
vector<Base> bases; R pw[13][16];
int compress(int m,int E){int o=0,j=0;for(int k=0;k<12;k++)if((E>>k)&1){o|=((m>>k)&1)<<j;j++;}return o;}
vector<R> palette(Base const& b){int q=__builtin_popcount((unsigned)b.E), N=1<<q;vector<int> e;for(int k=0;k<12;k++)if((b.E>>k)&1)e.push_back(compress(ext[k],b.E));vector<R> p(N);vector<char> clique(N);clique[0]=1;for(int s=0;s<N;s++){if(s){int u=__builtin_ctz((unsigned)s),t=s&(s-1);clique[s]=clique[t]&&((e[u]&t)==t);}if(clique[s]){int k=0;for(int a:b.row)k+=(a&s)==s;p[s]=pw[__builtin_popcount((unsigned)s)][k];}}for(int j=0;j<q;j++)for(int s=0;s<N;s++)if((s>>j)&1)p[s]=p[s]+p[s^(1<<j)];return p;}
#include <map>
using V=array<int64_t,8>;
V dirs(R a){return {8*a[0]-21*a[2],8*a[1]-21*a[3],21*a[0]-8*a[2],21*a[1]-8*a[3],a[0],a[1],a[2],a[3]};}
R Ti(R y){int64_t u=y[1]-y[0]+y[3]-y[2];assert(u%5==0);int64_t d=u/5,a=y[0]+d,b=y[1]-a,c=y[3]-d;return {a,b,c,d};}
vector<R> omit(vector<R> const&p,int row){vector<R> out(p.size());for(int s=0;s<(int)p.size();s++)out[s]=p[s]-Ti(X(p[s&row]));return out;}
struct Pal{vector<R>p;vector<V>lo,hi;vector<uint64_t>hp;};
Pal bounds(vector<R> p,int q){int N=p.size();Pal a;a.p=move(p);a.lo.resize(N);a.hi.resize(N);a.hp.resize(N);for(int s=0;s<N;s++){a.lo[s]=a.hi[s]=dirs(a.p[s]);a.hp[s]=hv(a.p[s]);}for(int j=0;j<q;j++)for(int s=0;s<N;s++)if(!(s>>j&1)){for(int k=0;k<8;k++){a.lo[s][k]=min(a.lo[s][k],a.lo[s|(1<<j)][k]);a.hi[s][k]=max(a.hi[s][k],a.hi[s|(1<<j)][k]);}}return a;}
struct Pair {int A,B,U,actualA,actualB;};
bool feasible(V const&t,Pal const&A,Pal const&B,int I){for(int k=0;k<8;k++)if(t[k]<A.lo[I][k]+B.lo[I][k]||t[k]>A.hi[I][k]+B.hi[I][k])return false;return true;}
int main(int argc,char**argv){pw[0][0]={1,0,0,0};for(int k=1;k<=15;k++)pw[0][k]=pw[0][k-1]+X(pw[0][k-1]);for(int s=1;s<=12;s++)for(int k=0;k<=15;k++)pw[s][k]=X(pw[s-1][k]);set<pair<int,vector<int>>> seen;int raw=0;for(int a=0;a<27;a++)for(int b=a+1;b<27;b++)for(int c=b+1;c<27;c++){raw++;int D=(1<<a)|(1<<b)|(1<<c),E=4095&~(D>>15);vector<int> row;for(int j=0;j<15;j++)if(!(D>>j&1))row.push_back(compress(rows[j],E));sort(row.begin(),row.end());if(seen.emplace(E,row).second)bases.push_back({{a,b,c},E,row});}
 int K=argc>1?atoi(argv[1]):2,start=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):bases.size(),minK=argc>4?atoi(argv[4]):0;assert(K>=0&&K<=3);cerr<<"raw "<<raw<<" bases "<<bases.size()<<" K "<<K<<" minK "<<minK<<endl;Hash h;uint64_t queries=0,hashhits=0,actual=0,intersections=0,passed=0,defpairs=0,nonpairs=0,nonpassed=0;int tested=0;
 for(int id=start;id<end;id++){auto const& b=bases[id];int r=b.row.size(),q=__builtin_popcount((unsigned)b.E),N=1<<q,F=N-1;
 vector<int> groups;for(int i=0;i<r;){int j=i+1;while(j<r&&b.row[j]==b.row[i])j++;groups.push_back(((1<<j)-1)^((1<<i)-1));i=j;}
 vector<int> can(1<<r),ds,all;for(int D=0;D<(1<<r);D++){int C=0;for(int g:groups){int k=__builtin_popcount((unsigned)(D&g)),j=__builtin_ctz((unsigned)g);C|=((1<<k)-1)<<j;}can[D]=C;if(__builtin_popcount((unsigned)D)<=K){all.push_back(D);if(C==D)ds.push_back(D);}}
 vector<int> ix(1<<r,-1);vector<Pal> pp;pp.reserve(ds.size());for(int D:ds){ix[D]=pp.size();if(!D)pp.push_back(bounds(palette(b),q));else{int bit=31-__builtin_clz((unsigned)D),P=D^(1<<bit);assert(ix[P]>=0);pp.push_back(bounds(omit(pp[ix[P]].p,b.row[bit]),q));}}
 R tar=R{}-Xi(pp[0].p[F]);V t0=dirs(tar);vector<Pair> pairs;map<tuple<int,int,int>,pair<int,int>> uniq;for(int A:ds)for(int B:all){int C=can[B],U=can[A|B];if(max(__builtin_popcount((unsigned)A),__builtin_popcount((unsigned)C))<minK)continue;int a=A,c=C,aa=A,bb=B;if(a>c){swap(a,c);swap(aa,bb);}uniq.try_emplace({U,a,c},aa,bb);}
 for(auto const&[key,ab]:uniq){auto [U,A,B]=key;pairs.push_back({A,B,U,ab.first,ab.second});}
 auto found=[&](int a,int c,Pair P,bool adj,Pal const&A,Pal const&B,vector<R>const&U){R residue=pp[0].p[F]+X(A.p[a])+X(B.p[c]);if(adj)residue=residue+X(X(U[a&c]));assert(residue==R{});cout<<"WITNESS id="<<id<<" deleted="<<b.del[0]<<","<<b.del[1]<<","<<b.del[2]<<" ext="<<b.E<<" row="<<a<<","<<c<<" defects="<<P.actualA<<","<<P.actualB<<" adjacent="<<adj<<endl;actual++;};
 // Nonadjacent only needs the canonical single-defect palettes, not their union.
 for(int i=0;i<(int)ds.size();i++)for(int j=i;j<(int)ds.size();j++){int D1=ds[i],D2=ds[j];if(max(__builtin_popcount((unsigned)D1),__builtin_popcount((unsigned)D2))<minK)continue;auto const&A=pp[i];auto const&B=pp[j];nonpairs++;if(!feasible(t0,A,B,0))continue;nonpassed++;h.clear();for(int a=0;a<N;a++)h.insert(A.hp[a],a);uint64_t ht=hv(tar);for(int c=0;c<N;c++){queries++;h.get(ht-B.hp[c],[&](int a){hashhits++;if(A.p[a]+B.p[c]==tar)found(a,c,{D1,D2,0,D1,D2},false,A,B,pp[0].p);});}}
 // Cache canonical union palettes on demand; recurse removing the highest omitted vertex.
 map<int,vector<R>> temp;auto getp=[&](auto&&self,int U)->vector<R>const&{if(ix[U]>=0)return pp[ix[U]].p;auto f=temp.find(U);if(f!=temp.end())return f->second;int bit=31-__builtin_clz((unsigned)U),P=U^(1<<bit);return temp.emplace(U,omit(self(self,P),b.row[bit])).first->second;};
 int last=-1;vector<R> target;vector<V> td;vector<uint64_t> th;vector<R> const*up=nullptr;
 for(auto P:pairs){auto const&A=pp[ix[P.A]];auto const&B=pp[ix[P.B]];if(P.U!=last){last=P.U;up=&getp(getp,last);target.resize(N);td.resize(N);th.resize(N);for(int I=0;I<N;I++){target[I]=tar-X((*up)[I]);td[I]=dirs(target[I]);th[I]=hv(target[I]);}}defpairs++;for(int I=0;I<N;I++){intersections++;if(!feasible(td[I],A,B,I))continue;passed++;int rem=F^I;h.clear();for(int z=rem;;z=(z-1)&rem){int a=I|z;h.insert(A.hp[a],a);if(!z)break;}for(int z=rem;;z=(z-1)&rem){int c=I|z;queries++;h.get(th[I]-B.hp[c],[&](int a){hashhits++;if((a&c)==I&&A.p[a]+B.p[c]==target[I])found(a,c,P,true,A,B,*up);});if(!z)break;}}}
 tested++;if(tested%25==0)cerr<<"progress "<<id<<" defpairs="<<defpairs<<" intersections="<<intersections<<" passed="<<passed<<" nonpairs="<<nonpairs<<" nonpassed="<<nonpassed<<" queries="<<queries<<" hits="<<hashhits<<" exact="<<actual<<endl;
 }cerr<<"DONE "<<start<<" "<<end<<" tested="<<tested<<" defpairs="<<defpairs<<" intersections="<<intersections<<" passed="<<passed<<" nonpairs="<<nonpairs<<" nonpassed="<<nonpassed<<" queries="<<queries<<" hashhits="<<hashhits<<" exact="<<actual<<endl;
}

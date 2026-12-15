#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int W=8;
using V=array<int,W>;
using P=vector<V>;
V add(const V&a,const V&b){V r{};for(int i=0;i<W;i++)r[i]=a[i]+b[i];return r;}
V sub(const V&a,const V&b){V r{};for(int i=0;i<W;i++)r[i]=a[i]-b[i];return r;}
V neg(V a){for(int &x:a)x=-x;return a;}
V norm(V a){int g=0;for(int x:a)g=gcd(g,x);if(!g)return a;for(int x:a)if(x){if(x<0)g=-g;break;}for(int&x:a)x/=g;return a;}
struct Hash { size_t operator()(const V&v) const {size_t h=0xcbf29ce484222325ULL;for(int x:v){h^=uint32_t(x);h*=0x100000001b3ULL;}return h;}};
P uniq(P p){sort(p.begin(),p.end());p.erase(unique(p.begin(),p.end()),p.end());return p;}
P project(const P&a,const V&r,int d){int p=0;while(!r[p])p++;P b(a.size());int j=0;for(int i=0;i<d;i++)if(i!=p){int g=0;for(size_t k=0;k<a.size();k++){int64_t x=int64_t(r[p])*a[k][i]-int64_t(r[i])*a[k][p];assert(x>=INT32_MIN && x<=INT32_MAX);b[k][j]=int(x);g=gcd(g,b[k][j]);}if(g){for(auto &v:b)if(v[j]){if(v[j]<0)g=-g;break;}for(auto &v:b)v[j]/=g;}j++;}return b;}
string key(const P&a,int d){string s;for(auto &v:a)for(int j=0;j<d;j++){int x=v[j];assert(x>=-32767&&x<=32767);uint16_t z=uint16_t(x);s+=char(z&255);s+=char(z>>8);}return s;}
struct Bits {uint64_t l=0,h=0;void set(int i){if(i<64)l|=1ULL<<i;else h|=1ULL<<(i-64);}int count()const{return __builtin_popcountll(l)+__builtin_popcountll(h);}};
struct Merge {Bits s,d;};
int m,extra,center,rootdim;long long calls[9]{},dups[9]{},pruned[9]{},bad[9]{},wins=0,terminalRelations=0; unordered_set<string> seen[9]; bool useMemo=true;bool dynamicMode=false;long long symPrune[9]{}; long long maxcalls=0;int shard=-1,nshard=1;
void witness(const P&a,int d){wins++;cerr<<"MSTD witness dim "<<d<<": ";for(auto &v:a){cerr<<"(";for(int i=0;i<d;i++)cerr<<v[i]<<",";cerr<<")";}cerr<<endl;exit(42);}
// all unordered sum pairs and all ordered differences, using exact vectors.
void sd(const P&a,P&S,P&D,P&B){for(int i=0;i<(int)a.size();i++){for(int j=i;j<(int)a.size();j++){V s=add(a[i],a[j]);S.push_back(s);if(i<2*m+center)B.push_back(s);}for(auto&v:a)D.push_back(sub(a[i],v));}S=uniq(S);D=uniq(D);B=uniq(B);}
// For any s in A+A, B_s = {a in A:s-a in A}. (B_s+A)-s lies in A-A.
// A symmetric subset of >=8 points contains four antipodal pairs. The seed 4 3 0 run excludes this at rank >=3 for eleven points.
bool dynamicC(const P&a,P&S,P&D,P&C){P best=C;V chosen{};for(auto&s:S){P Bs;for(auto&v:a)if(find(a.begin(),a.end(),sub(s,v))!=a.end())Bs.push_back(v);if(Bs.size()>=8)return false;if(Bs.size()<6)continue;P c;for(auto&b:Bs)for(auto&v:a)c.push_back(sub(add(b,v),s));c=uniq(c);if(c.size()>best.size()){best=move(c);chosen=s;}}for(auto&x:S)x=sub(x,chosen);C=move(best);return true;}
// At rank 4, rank 3 images can only identify points along one line.
// Pack four primitive normalized coordinates; fail explicitly if any does not fit.
constexpr int CAP=16384;constexpr uint64_t MASK=(1ULL<<16)-1;
uint64_t key3(const V&a,const V&b){V r{};int g=0;for(int i=0;i<4;i++){r[i]=a[i]-b[i];g=gcd(g,r[i]);}assert(g);for(int i=0;i<4;i++)if(r[i]){if(r[i]<0)g=-g;break;}uint64_t key=0;for(int i=0;i<4;i++){int x=r[i]/g;assert(x>=-32767&&x<=32767);key|=(uint64_t(x)&MASK)<<(16*i);}return key;}
V unpack3(uint64_t x){V r{};for(int i=0;i<4;i++){int z=(x>>(16*i))&MASK;r[i]=z>=32768?z-65536:z;}return r;}
struct Entry { uint64_t k=0;uint32_t epoch=0;Bits s,d;bool eligible=false;};
Entry tab[CAP];uint32_t epoch=0;int used[CAP],nu;
int idx3(uint64_t k){uint64_t h=k;h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;h^=h>>27;h*=0x94d049bb133111ebULL;h^=h>>31;int i=h&(CAP-1);while(tab[i].epoch==epoch && tab[i].k!=k)i=(i+1)&(CAP-1);return i;}
#ifndef REFERENCE_TERMINAL
void last(const P&a,const P&S,const P&D){assert(D.size()<=111 && S.size()<=66);if(++epoch==0){for(auto&e:tab)e.epoch=0;++epoch;}nu=0;int n=D.size();assert(D.front()==neg(D.back()));for(int i=1;i<n;i++)for(int j=max(0,n-1-i);j<i;j++){uint64_t k=key3(D[i],D[j]);int h=idx3(k);Entry&e=tab[h];if(e.epoch!=epoch){e={k,epoch,{},{},false};used[nu++]=h;assert(nu<CAP);}e.d.set(i);e.d.set(n-1-j);}terminalRelations+=nu;int need=int(D.size())-int(S.size())+1;bool any=false;for(int u=0;u<nu;u++){auto&e=tab[used[u]];if(e.d.count()>=need){e.eligible=true;any=true;}}if(!any)return;for(int i=1;i<(int)S.size();i++)for(int j=0;j<i;j++){auto&e=tab[idx3(key3(S[i],S[j]))];if(e.epoch==epoch && e.eligible)e.s.set(i);}for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++){auto&e=tab[idx3(key3(a[i],a[j]))];if(e.epoch==epoch)e.eligible=false;}for(int u=0;u<nu;u++){auto&e=tab[used[u]];if(e.eligible && e.d.count()-e.s.count()>=need)witness(project(a,unpack3(e.k),4),3);}}
#else
void last(const P&a,const P&S,const P&D){map<V,Merge> mm;for(int i=1;i<(int)D.size();i++)for(int j=0;j<i;j++)mm[norm(sub(D[i],D[j]))].d.set(i);for(int i=1;i<(int)S.size();i++)for(int j=0;j<i;j++){V r=norm(sub(S[i],S[j]));auto it=mm.find(r);if(it!=mm.end())it->second.s.set(i);}set<V> badr;for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++)badr.insert(norm(sub(a[i],a[j])));terminalRelations+=mm.size();for(auto &[r,t]:mm){if(int(S.size())-t.s.count()>int(D.size())-t.d.count()&&!badr.count(r))witness(project(a,r,4),3);}}
#endif
// Symmetric-point signed permutations and extra permutations are exact at the initial seed.
V rootcanon(V r){for(int i=0;i<m;i++)r[i]=abs(r[i]);sort(r.begin(),r.begin()+m);sort(r.begin()+m,r.begin()+m+extra);V t=r;for(int i=m;i<m+extra;i++)t[i]=-t[i];sort(t.begin()+m,t.begin()+m+extra);return min(r,t);}
void dfs(const P&a,int d){calls[d]++;if(maxcalls && accumulate(calls,calls+9,0LL)>maxcalls){cerr<<"LIMIT\n";exit(3);}if(calls[d]%100000==0)cerr<<"d="<<d<<" calls="<<calls[d]<<" d3="<<calls[3]<<" seen="<<seen[d].size()<<"\n";if(uniq(a).size()!=a.size()){bad[d]++;return;}if(useMemo&&!seen[d].insert(key(a,d)).second){dups[d]++;return;}P S,D,B;sd(a,S,D,B);if(S.size()>D.size())witness(a,d);if(dynamicMode&&!dynamicC(a,S,D,B)){symPrune[d]++;return;}P T,U;set_difference(S.begin(),S.end(),B.begin(),B.end(),back_inserter(T));set_difference(D.begin(),D.end(),B.begin(),B.end(),back_inserter(U));int t=T.size();if(!t||d==3){pruned[d]++;return;}assert(U.size()>=T.size());if(d==4){last(a,S,D);return;}
// Choose t distinct U; if they survive as t distinct points outside image B, positivity impossible.
// Choose smallest number of legal one-relation identifications with B.
unordered_set<V,Hash> badr;for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++)badr.insert(norm(sub(a[i],a[j])));
vector<pair<int,V>> scored;for(auto &u:U){unordered_set<V,Hash> tmp;for(auto &b:B){V r=norm(sub(u,b));if(!badr.count(r))tmp.insert(r);}scored.push_back({int(tmp.size()),u});}sort(scored.begin(),scored.end());P C;for(int i=0;i<t;i++)C.push_back(scored[i].second);
set<V> rel;for(int i=0;i<t;i++){for(auto &b:B){V r=norm(sub(C[i],b));if(!badr.count(r))rel.insert(d==rootdim?rootcanon(r):r);}for(int j=0;j<i;j++){V r=norm(sub(C[i],C[j]));if(!badr.count(r))rel.insert(d==rootdim?rootcanon(r):r);}}
int idx=0;for(auto&r:rel){if(d==rootdim){cerr<<"root "<<idx<<"/"<<rel.size()<<" r=";for(int j=0;j<d;j++)cerr<<r[j]<<",";cerr<<endl;if(shard>=0 && idx++%nshard!=shard)continue;}dfs(project(a,r,d),d-1);}}
// Edges are encoded in a 55-bit mask. Generate all 5760 label symmetries of seed B=3 pairs, E=5 extras.
int eid(int x,int y){if(x>y)swap(x,y);assert(x<y);return x*(21-x)/2+y-x-1;}
using Match=array<pair<int,int>,3>;
uint64_t mask(Match q){uint64_t r=0;for(auto [x,y]:q)r|=1ULL<<eid(x,y);return r;}
vector<Match> matches;void genmatch(Match q,int level,int used,int prev){if(level==3){matches.push_back(q);return;}for(int x=0;x<11;x++)if(!(used>>x&1))for(int y=x+1;y<11;y++)if(!(used>>y&1)&&eid(x,y)>prev&&!(x<6&&x%2==0&&y==x+1)){q[level]={x,y};genmatch(q,level+1,used|(1<<x)|(1<<y),eid(x,y));}}
vector<array<int,11>> permutations(){vector<array<int,11>> out;array<int,3> p{0,1,2};do{for(int signs=0;signs<8;signs++){array<int,5> e{6,7,8,9,10};do{array<int,11> t;for(int i=0;i<3;i++){t[2*i]=2*p[i]+(signs>>i&1);t[2*i+1]=2*p[i]+1-(signs>>i&1);}for(int i=0;i<5;i++)t[6+i]=e[i];out.push_back(t);}while(next_permutation(e.begin(),e.end()));}}while(next_permutation(p.begin(),p.end()));return out;}
int main(int argc,char**argv){if(argc>=5&&string(argv[1])=="seed"){m=atoi(argv[2]);extra=atoi(argv[3]);center=atoi(argv[4]);rootdim=m+extra;assert(rootdim<=W);if(argc>=7){shard=atoi(argv[5]);nshard=atoi(argv[6]);}P a;for(int i=0;i<m;i++){V v{};v[i]=1;a.push_back(v);a.push_back(neg(v));}if(center)a.push_back(V{});for(int i=0;i<extra;i++){V v{};v[m+i]=1;a.push_back(v);}dfs(a,rootdim);for(int d=3;d<=rootdim;d++)cout<<d<<" calls="<<calls[d]<<" dups="<<dups[d]<<" bad="<<bad[d]<<" pruned="<<pruned[d]<<"\n";cout<<"terminalRelations="<<terminalRelations<<" wins="<<wins<<"\n";return 0;}m=3;extra=5;center=0;rootdim=8;dynamicMode=true;int lo=0,hi=1000000;if(argc>=3){lo=atoi(argv[1]);hi=atoi(argv[2]);}if(argc>=4)dynamicMode=atoi(argv[3]);P a;for(int i=0;i<m;i++){V v{};v[i]=1;a.push_back(v);a.push_back(neg(v));}for(int i=0;i<extra;i++){V v{};v[m+i]=1;a.push_back(v);}genmatch(Match{},0,0,-1);auto perms=permutations();unordered_set<uint64_t> orbit;vector<Match> reps;for(auto q:matches){if(orbit.count(mask(q)))continue;reps.push_back(q);for(auto p:perms){Match qq=q;for(auto &[x,y]:qq){x=p[x];y=p[y];}orbit.insert(mask(qq));}}assert(orbit.size()==matches.size());cout<<"matchings="<<matches.size()<<" perms="<<perms.size()<<" reps="<<reps.size()<<"\n";int skipped=0,ran=0;for(int i=0;i<(int)reps.size();i++){if(i<lo||i>=hi)continue;auto q=reps[i];P b=a;int d=8;auto sum=[&](int j){return add(b[q[j].first],b[q[j].second]);};for(int j=1;j<3;j++){V r=sub(sum(j),sum(0));if(r!=V{}){b=project(b,norm(r),d);d--;}}if(uniq(b).size()!=b.size()||sum(0)==V{}){skipped++;continue;}cerr<<"matching "<<i<<" d="<<d<<" edges=";for(auto [x,y]:q)cerr<<x<<","<<y<<";";cerr<<"\n";ran++;dfs(b,d);}cout<<"ran="<<ran<<" skipped="<<skipped<<"\n";for(int d=3;d<=rootdim;d++)cout<<d<<" calls="<<calls[d]<<" dups="<<dups[d]<<" bad="<<bad[d]<<" pruned="<<pruned[d]<<" symPrune="<<symPrune[d]<<"\n";cout<<"terminalRelations="<<terminalRelations<<" wins="<<wins<<"\n";}

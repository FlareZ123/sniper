// Exact rational quotient search; see ../im-results/rank-two-quotient-agent17.md.
// Arguments: number m of symmetric pairs, number r of extras, shard index, shard count.
// A successful witness exits 42; an exclusion is certified only by a normal exit of all shards.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int W=7;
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
int m,extra,rootdim,center=0;long long calls[8]{},dups[8]{},pruned[8]{},bad[8]{},terminalRelations=0; unordered_set<string> seen[8];int shard=0,nshard=1,rootsRun=0;
void witness(const P&a,int d){cerr<<"MSTD witness dim "<<d<<": ";for(auto &v:a){cerr<<"(";for(int i=0;i<d;i++)cerr<<v[i]<<",";cerr<<")";}cerr<<endl;exit(42);}
void sd(const P&a,P&S,P&D,P&B){for(int i=0;i<(int)a.size();i++){for(int j=i;j<(int)a.size();j++){V s=add(a[i],a[j]);S.push_back(s);if(i<2*m+center)B.push_back(s);}for(auto&v:a)D.push_back(sub(a[i],v));}S=uniq(S);D=uniq(D);B=uniq(B);}
#ifdef REFERENCE_LAST
// Independent, direct relation-map terminal census (no packed keys or reflection shortcut).
void last(const P&a,const P&S,const P&D){unordered_map<V,Merge,Hash> mm;mm.reserve(4096);for(int i=1;i<(int)D.size();i++)for(int j=0;j<i;j++)mm[norm(sub(D[i],D[j]))].d.set(i);for(int i=1;i<(int)S.size();i++)for(int j=0;j<i;j++){V r=norm(sub(S[i],S[j]));auto it=mm.find(r);if(it!=mm.end())it->second.s.set(i);}unordered_set<V,Hash> badr;for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++)badr.insert(norm(sub(a[i],a[j])));terminalRelations+=mm.size();for(auto &[r,t]:mm){if(int(S.size())-t.s.count()>int(D.size())-t.d.count()&&!badr.count(r))witness(project(a,r,3),2);}}
#else
// 21-bit signed coordinates suffice since all point coordinates fit signed 16-bit
// with absolute value <=32767; a difference of two sums/differences is <=131068.
constexpr int CAP=8192;constexpr uint64_t MASK=(1ULL<<21)-1;
uint64_t key3(const V&a,const V&b){int x=a[0]-b[0],y=a[1]-b[1],z=a[2]-b[2];int g=gcd(gcd(x,y),z);assert(g);if(x<0||(x==0&&(y<0||(y==0&&z<0))))g=-g;x/=g;y/=g;z/=g;return (uint64_t(x)&MASK)|((uint64_t(y)&MASK)<<21)|((uint64_t(z)&MASK)<<42);}
int dec21(uint64_t a){return int(a&((1ULL<<20)-1))-int(a&(1ULL<<20));}
V unpack3(uint64_t x){return V{dec21(x),dec21(x>>21),dec21(x>>42)};}
struct Entry { uint64_t k=0;uint32_t epoch=0;Bits s,d;bool eligible=false;};
Entry tab[CAP];uint32_t epoch=0;int used[CAP],nu;
int idx3(uint64_t k){uint64_t h=k;h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;h^=h>>27;h*=0x94d049bb133111ebULL;h^=h>>31;int i=h&(CAP-1);while(tab[i].epoch==epoch && tab[i].k!=k)i=(i+1)&(CAP-1);return i;}
void last(const P&a,const P&S,const P&D){assert(D.size()<=91 && S.size()<=55);if(++epoch==0){for(auto&e:tab)e.epoch=0;++epoch;}nu=0;int n=D.size();for(int i=0;i<n;i++)assert(D[i]==neg(D[n-1-i]));for(int i=1;i<n;i++)for(int j=max(0,n-1-i);j<i;j++){uint64_t k=key3(D[i],D[j]);int h=idx3(k);Entry&e=tab[h];if(e.epoch!=epoch){e={k,epoch,{},{},false};used[nu++]=h;assert(nu<CAP);}e.d.set(i);e.d.set(n-1-j);}terminalRelations+=nu;int need=int(D.size())-int(S.size())+1;bool any=false;for(int u=0;u<nu;u++){auto&e=tab[used[u]];if(e.d.count()>=need){e.eligible=true;any=true;}}if(!any)return;for(int i=1;i<(int)S.size();i++)for(int j=0;j<i;j++){auto&e=tab[idx3(key3(S[i],S[j]))];if(e.epoch==epoch && e.eligible)e.s.set(i);}for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++){auto&e=tab[idx3(key3(a[i],a[j]))];if(e.epoch==epoch)e.eligible=false;}for(int u=0;u<nu;u++){auto&e=tab[used[u]];if(e.eligible && e.d.count()-e.s.count()>=need)witness(project(a,unpack3(e.k),3),2);}}
#endif
V rootcanon(V r){for(int i=0;i<m;i++)r[i]=abs(r[i]);sort(r.begin(),r.begin()+m);sort(r.begin()+m,r.begin()+m+extra);V t=r;for(int i=m;i<m+extra;i++)t[i]=-t[i];sort(t.begin()+m,t.begin()+m+extra);return min(r,t);}
void dfs(const P&a,int d){calls[d]++;if(calls[d]%100000==0)cerr<<"d="<<d<<" calls="<<calls[d]<<" d3="<<calls[3]<<" seen="<<seen[d].size()<<"\n";if(uniq(a).size()!=a.size()){bad[d]++;return;}if(!seen[d].insert(key(a,d)).second){dups[d]++;return;}P S,D,B;sd(a,S,D,B);if(S.size()>D.size())witness(a,d);P T,U;set_difference(S.begin(),S.end(),B.begin(),B.end(),back_inserter(T));set_difference(D.begin(),D.end(),B.begin(),B.end(),back_inserter(U));int t=T.size();if(!t||d==2){pruned[d]++;return;}assert(U.size()>=T.size());if(d==3){last(a,S,D);return;}
unordered_set<V,Hash> badr;for(int i=1;i<(int)a.size();i++)for(int j=0;j<i;j++)badr.insert(norm(sub(a[i],a[j])));
vector<pair<int,V>> scored;for(auto &u:U){unordered_set<V,Hash> tmp;for(auto &b:B){V r=norm(sub(u,b));if(!badr.count(r))tmp.insert(r);}scored.push_back({int(tmp.size()),u});}sort(scored.begin(),scored.end());P C;for(int i=0;i<t;i++)C.push_back(scored[i].second);
set<V> rel;for(int i=0;i<t;i++){for(auto &b:B){V r=norm(sub(C[i],b));if(!badr.count(r))rel.insert(d==rootdim?rootcanon(r):r);}for(int j=0;j<i;j++){V r=norm(sub(C[i],C[j]));if(!badr.count(r))rel.insert(d==rootdim?rootcanon(r):r);}}
int idx=0;if(d==rootdim)assert(rel.size()==(center?12:9));for(auto&r:rel){if(d==rootdim){int id=idx++;if(id%nshard!=shard)continue;rootsRun++;cerr<<"root "<<id<<"/"<<rel.size()<<" r=";for(int j=0;j<d;j++)cerr<<r[j]<<",";cerr<<endl;}dfs(project(a,r,d),d-1);}}

void printStats(){for(int d=2;d<=rootdim;d++)cout<<d<<" calls="<<calls[d]<<" dups="<<dups[d]<<" bad="<<bad[d]<<" pruned="<<pruned[d]<<"\n";cout<<"roots="<<rootsRun<<" terminalRelations="<<terminalRelations<<" wins=0\n";}
P initial(){P a;for(int i=0;i<m;i++){V v{};v[i]=1;a.push_back(v);a.push_back(neg(v));}if(center)a.push_back(V{});for(int i=0;i<extra;i++){V v{};v[m+i]=1;a.push_back(v);}return a;}
// The second symmetry center is encoded by a matching of 3 pairs on 10 vertices.
// A matching sharing an edge with the first center necessarily has the same sum,
// and is not included. Orbit reduction uses the full 2^3*3!*4! seed label group.
int eid(int x,int y){if(x>y)swap(x,y);assert(x<y);return x*(19-x)/2+y-x-1;}
using Match=array<pair<int,int>,3>;
uint64_t mask(Match q){uint64_t r=0;for(auto [x,y]:q)r|=1ULL<<eid(x,y);return r;}
vector<Match> matches;
void genmatch(Match q,int level,int used,int prev){if(level==3){matches.push_back(q);return;}for(int x=0;x<10;x++)if(!(used>>x&1))for(int y=x+1;y<10;y++)if(!(used>>y&1)&&eid(x,y)>prev&&!(x<6&&x%2==0&&y==x+1)){q[level]={x,y};genmatch(q,level+1,used|(1<<x)|(1<<y),eid(x,y));}}
vector<array<int,10>> permutations(){vector<array<int,10>> out;array<int,3> p{0,1,2};do{for(int signs=0;signs<8;signs++){array<int,4> e{6,7,8,9};do{array<int,10> t;for(int i=0;i<3;i++){t[2*i]=2*p[i]+(signs>>i&1);t[2*i+1]=2*p[i]+1-(signs>>i&1);}for(int i=0;i<4;i++)t[6+i]=e[i];out.push_back(t);}while(next_permutation(e.begin(),e.end()));}}while(next_permutation(p.begin(),p.end()));return out;}
void twoCenters(){m=3;extra=4;center=0;rootdim=7;P a=initial();genmatch(Match{},0,0,-1);auto perms=permutations();unordered_set<uint64_t> orbit;vector<Match> reps;for(auto q:matches){if(orbit.count(mask(q)))continue;reps.push_back(q);for(auto p:perms){Match qq=q;for(auto &[x,y]:qq){x=p[x];y=p[y];}orbit.insert(mask(qq));}}assert(orbit.size()==matches.size());assert(matches.size()==2564&&perms.size()==1152&&reps.size()==15);cout<<"matchings="<<matches.size()<<" perms="<<perms.size()<<" reps="<<reps.size()<<"\n";int skipped=0,ran=0;for(int i=0;i<(int)reps.size();i++){auto q=reps[i];P b=a;int d=7;auto sum=[&](int j){return add(b[q[j].first],b[q[j].second]);};for(int j=1;j<3;j++){V r=sub(sum(j),sum(0));if(r!=V{}){b=project(b,norm(r),d);d--;}}if(uniq(b).size()!=b.size()||sum(0)==V{}){skipped++;continue;}cerr<<"matching "<<i<<" d="<<d<<" edges=";for(auto [x,y]:q)cerr<<x<<","<<y<<";";cerr<<"\n";assert(d==5);ran++;dfs(b,d);}assert(ran==12&&skipped==3);cout<<"ran="<<ran<<" skipped="<<skipped<<"\n";printStats();}
int main(int argc,char**argv){if(argc==2&&string(argv[1])=="two"){twoCenters();return 0;}assert(argc==5||argc==6);m=atoi(argv[1]);extra=atoi(argv[2]);shard=atoi(argv[3]);nshard=atoi(argv[4]);if(argc==6)center=atoi(argv[5]);rootdim=m+extra;assert(rootdim<=W&&rootdim>=3&&2*m+center+extra<=10&&m>=1&&extra>=1);int expected=center?12:9;assert(center==0||(m==3&&extra==3&&center==1));assert(nshard>=1&&nshard<=expected&&shard>=0&&shard<nshard);dfs(initial(),rootdim);assert(rootsRun==(expected+nshard-1-shard)/nshard);printStats();}

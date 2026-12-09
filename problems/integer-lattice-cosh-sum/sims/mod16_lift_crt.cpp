// Exact q=16 dimension-four collision exclusion via all lifts of q=8 base codes.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int N=4096, n=4;
using Group=vector<uint16_t>;
uint16_t ad[N][N],fl[16][N],aut[11][N];
int key[N],order8[N],hi16[65536],lo16[65536],sign16[16][65536];
uint16_t add16(uint16_t x,uint16_t y){int z=0;for(int i=0;i<4;i++)z|=(((x>>(4*i))+(y>>(4*i)))&15)<<(4*i);return z;}
uint16_t lift(uint16_t x){int z=0;for(int i=0;i<4;i++)z|=((x>>(3*i))&7)<<(4*i);return z;}
string enc(Group const&g){string s;s.reserve(2*g.size());for(int x:g){s.push_back(x&255);s.push_back(x>>8);}return s;}
vector<Group> groups;unordered_map<string,int> ids;
uint64_t extension_count=0,orbit_count=0,baseW_count=0,lift_count=0,raw_lift_count=0,signature_count=0,comparisons=0;
map<int,uint64_t> sizehist;
void init(){for(int x=0;x<N;x++){int o=1,abskey=0;for(int i=0;i<4;i++){int a=(x>>(3*i))&7;abskey|=min(a,8-a)<<(3*i);o=max(o,8/gcd(8,a));}order8[x]=o;key[x]=abskey;for(int s=0;s<16;s++){int y=0;for(int i=0;i<4;i++){int a=(x>>(3*i))&7;if(s>>i&1)a=(-a)&7;y|=a<<(3*i);}fl[s][x]=y;}for(int i=0;i<4;i++){aut[i][x]=fl[1<<i][x];int a=(x>>(3*i))&7;aut[4+i][x]=(x&~(7<<(3*i)))|(((3*a)&7)<<(3*i));}for(int i=0;i<3;i++){int a=(x>>(3*i))&7,b=(x>>(3*(i+1)))&7;aut[8+i][x]=(x&~(63<<(3*i)))|(b<<(3*i))|(a<<(3*(i+1)));}}
for(int x=0;x<N;x++)for(int y=0;y<N;y++){int z=0;for(int i=0;i<4;i++)z|=(((x>>(3*i))+(y>>(3*i)))&7)<<(3*i);ad[x][y]=z;}
for(int x=0;x<65536;x++){int lo=0,hi=0;for(int i=0;i<4;i++){int a=(x>>(4*i))&15;lo|=(a&7)<<(3*i);hi|=(a>>3)<<i;}lo16[x]=lo;hi16[x]=hi;for(int s=0;s<16;s++){int y=0;for(int i=0;i<4;i++){int a=(x>>(4*i))&15;if(s>>i&1)a=(-a)&15;y|=a<<(4*i);}sign16[s][x]=y;}}}
void enumerate(){groups.push_back({0});ids.emplace(enc(groups[0]),0);for(size_t qi=0;qi<groups.size();qi++){Group H=groups[qi];vector<uint8_t> used(N);for(int x:H)used[x]=1;sizehist[H.size()]++;for(int x=1;x<N;x++){if(used[x])continue;Group K=H;int jx=x,r=1;while(!binary_search(H.begin(),H.end(),jx)){for(int h:H)K.push_back(ad[h][jx]);jx=ad[jx][x];++r;}jx=x;for(int j=1;j<r;j++){if(gcd(j,r)==1)for(int h:H)used[ad[h][jx]]=1;jx=ad[jx][x];}sort(K.begin(),K.end());++extension_count;auto [it,fresh]=ids.emplace(enc(K),groups.size());if(fresh)groups.push_back(move(K));}}}
vector<uint16_t> subspaces(){vector<uint16_t> v{1};vector<bool> seen(65536);seen[1]=true;for(size_t i=0;i<v.size();i++){auto m=v[i];for(int a=1;a<16;a++)if(!(m>>a&1)){int w=m;for(int b=0;b<16;b++)if(m>>b&1)w|=1<<(a^b);if(!seen[w]){seen[w]=true;v.push_back(w);}}}sort(v.begin(),v.end());assert(v.size()==67);return v;}
// Greedy cyclic decomposition, independently verify direct product covers the entire group.
void basis(Group const&A,vector<int>&gen,vector<int>&ord,array<int,N>&par,array<int,N>&base){par.fill(-1);base.fill(-1);par[0]=base[0]=0;Group B{0};while(B.size()<A.size()){int best=-1,o=0;for(int x:A)if(par[x]<0&&order8[x]>o){int h=0;bool ok=true;for(int j=1;j<order8[x];j++){h=ad[h][x];if(par[h]>=0){ok=false;break;}}if(ok){best=x;o=order8[x];}}assert(best>=0);int r=gen.size();gen.push_back(best);ord.push_back(o);Group old=B;int u=0,v=0;for(int j=1;j<o;j++){u=ad[u][best];v=add16(v,lift(best));for(int x:old){int y=ad[x][u];assert(par[y]<0);par[y]=par[x]^((j&1)<<r);base[y]=add16(base[x],v);assert(lo16[base[y]]==y);B.push_back(y);}}}sort(B.begin(),B.end());assert(B==A);}
int fftsupport[65536];vector<int> partitions;uint64_t crt8=0,crt16=0;
void initcrt(){for(int m=0;m<65536;m++){int S=0;for(int t=0;t<16;t++){int sum=0;for(int s=0;s<16;s++)if(m>>s&1)sum+=__builtin_parity(s&t)?-1:1;if(sum)S|=1<<t;}fftsupport[m]=S;}for(int p=0;p<256;p++){int V=0;for(int t=0;t<16;t++){int c[4]{};for(int i=0;i<4;i++)if(t>>i&1)c[(p>>(2*i))&3]^=1;if(!(c[0]|c[1]|c[2]|c[3]))V|=1<<t;}partitions.push_back(V);}sort(partitions.begin(),partitions.end());partitions.erase(unique(partitions.begin(),partitions.end()),partitions.end());assert(partitions.size()==15);}
int span(int S){int T=1;for(int t=0;t<16;t++)if(S>>t&1){int old=T;for(int s=0;s<16;s++)if(old>>s&1)T|=1<<(s^t);}return T;}
bool crt_ok(int S){int T=span(S);for(int V:partitions)if(span(S&V)!=(T&V))return false;return true;}
struct OrbitEntry{uint8_t parity,top,s;};
// Compute signatures only over one representative of each base sign orbit.
void test(Group const&A,int multiplier,vector<uint16_t> const&spaces){vector<int> gen,ord;array<int,N> par,base;basis(A,gen,ord,par,base);int r=gen.size();int tors=0;for(int a:A)if(order8[a]<=2){int m=0;for(int i=0;i<4;i++)m|=(((a>>(3*i))&7)>>2)<<i;tors|=1<<m;}assert(__builtin_popcount((unsigned)tors)==(1<<r));
vector<vector<OrbitEntry>> entries;vector<uint8_t> seen(N);for(int a:A)if(!seen[key[a]]){seen[key[a]]=1;vector<OrbitEntry> row;for(int s=0;s<16;s++){int b=fl[s][a];if(par[b]>=0){int x=sign16[s][base[b]];assert(lo16[x]==a);row.push_back({uint8_t(par[b]),uint8_t(hi16[x]),uint8_t(s)});}}entries.push_back(move(row));}
int S8=0;for(auto const&row:entries){int m=0;for(auto e:row)m|=1<<e.s;S8|=fftsupport[m];}if(!crt_ok(S8)){cerr<<"CRT8 obstruction S="<<S8<<endl;exit(2);}++crt8;
vector<int> stab;for(int s=0;s<16;s++){bool ok=true;for(int g:gen)if(par[fl[s][g]]<0){ok=false;break;}if(ok)stab.push_back(s);}assert(stab.size()>=2);
for(int W:spaces)if((W&tors)==tors){++baseW_count;array<int,16> qi;qi.fill(-1);vector<int> reps;for(int x=0;x<16;x++)if(qi[x]<0){int q=reps.size();reps.push_back(x);for(int w=0;w<16;w++)if(W>>w&1)qi[x^w]=q;}int Q=reps.size(),L=1;for(int i=0;i<r;i++)L*=Q;assert(L<=16);lift_count+=L;raw_lift_count+=uint64_t(L)*multiplier;unordered_map<string,int> hist;for(int z=0;z<L;z++){int rem=z;array<int,16> shifts{};for(int i=0;i<r;i++){shifts[1<<i]=reps[rem%Q];rem/=Q;}for(int m=1;m<(1<<r);m++)if(m&(m-1))shifts[m]=shifts[m&-m]^shifts[m&(m-1)];
string sig;int S16=0;sig.reserve(entries.size()*16);for(auto const&row:entries){array<uint8_t,16> rr{};array<int,16> masks{};int j=0;for(auto e:row){int q=qi[e.top^shifts[e.parity]];rr[j++]=q;masks[q]|=1<<e.s;}for(int q=0;q<Q;q++)S16|=fftsupport[masks[q]];sort(rr.begin(),rr.begin()+j);for(int k=0;k<j;k++)sig.push_back(rr[k]);}if(!crt_ok(S16)){cerr<<"CRT16 obstruction A size "<<A.size()<<" W "<<W<<" twist "<<z<<" S="<<S16<<endl;for(int g:gen)cerr<<g<<" ";cerr<<endl;exit(2);}++crt16;
int canon=z;for(int s:stab){int v=0,mult=1;for(int g:gen){int b=fl[s][g],x=sign16[s][base[b]];assert(lo16[x]==g);int q=qi[hi16[x]^shifts[par[b]]^hi16[base[g]]];v+=mult*q;mult*=Q;}canon=min(canon,v);}auto [it,fresh]=hist.emplace(move(sig),canon);if(!fresh){++comparisons;if(it->second!=canon){cerr<<"COLLISION A size "<<A.size()<<" W "<<W<<" twist "<<z<<" canon "<<canon<<" previous "<<it->second<<"\n";for(int g:gen)cerr<<g<<" ";cerr<<"\n";exit(1);}}}signature_count+=hist.size();}}
int main(){init();initcrt();enumerate();cout<<"base subgroups "<<groups.size()<<" extensions "<<extension_count<<"\n";for(auto [k,v]:sizehist)cout<<k<<":"<<v<<" ";cout<<endl;assert(groups.size()==43339);auto spaces=subspaces();vector<uint8_t> visited(groups.size());for(int i=0;i<(int)groups.size();i++)if(!visited[i]){vector<int> orb{i};visited[i]=1;for(size_t j=0;j<orb.size();j++)for(int t=0;t<11;t++){Group g;for(int x:groups[orb[j]])g.push_back(aut[t][x]);sort(g.begin(),g.end());auto it=ids.find(enc(g));assert(it!=ids.end());int k=it->second;if(!visited[k]){visited[k]=1;orb.push_back(k);}}++orbit_count;test(groups[i],orb.size(),spaces);if(orbit_count%100==0)cout<<"orbits "<<orbit_count<<" lifts "<<lift_count<<" weighted "<<raw_lift_count<<endl;}assert(count(visited.begin(),visited.end(),1)==(int)groups.size());cout<<"PASS base orbits "<<orbit_count<<" baseW "<<baseW_count<<" lifts "<<lift_count<<" weighted all lifts "<<raw_lift_count<<" signatures "<<signature_count<<" duplicate comparisons "<<comparisons<<" CRT8 "<<crt8<<" CRT16 "<<crt16<<endl;}

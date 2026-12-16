// D>40 frontier, adapted from Agent41 rose_outer_filter.cpp (359a69009786644ab73bf62695d63a2cab292589). New doubled outer closed-walk count module modulo 4.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std; using U=__uint128_t;
using Key=array<array<array<int,2>,2>,3>;
const int H1[4][4]={{-1,-1,1,-1},{1,-1,1,1},{-1,-1,-1,1},{1,-1,-1,-1}};
const int H2[4][4]={{-1,1,-1,1},{-1,-1,-1,-1},{1,1,-1,-1},{-1,1,1,-1}};
struct Move{U mask;int t;};
struct Pattern{Key key;int gcd=0,maxd=0,boundary=0;array<vector<Move>,2> trans;vector<array<vector<Move>,2>> fixed;};
vector<Pattern> P[2];
int lowbit(U x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
U reflect(U m){const U E=(U(0x5555555555555555ULL)<<64)|0x5555555555555555ULL;return ((m&E)<<1)|((m&~E)>>1);}
void add_move(Pattern &p,int t,int C,bool outer){auto f=p.key[t];array<int,8> v;int j=0;for(int i=0;i<2;i++)for(int d:f[i])for(int s:{-1,1}){int L=(i?-C:C)+s*d;assert(L%2);v[j++]=2*((abs(L)-1)/2)+(L<0);}int anchor=*min_element(v.begin(),v.end())/2;U m=0;for(int z:v){int k=z-2*anchor;assert(k>=0&&k<128);m|=U(1)<<k;}if(__builtin_popcountll(uint64_t(m))+__builtin_popcountll(uint64_t(m>>64))!=8)return;if(outer)assert(anchor==0);else{p.boundary=max(p.boundary,anchor+1);if(int(p.fixed.size())<=anchor)p.fixed.resize(anchor+1);}for(int tr=0;tr<2;tr++)if((m>>tr)&1)(outer?p.trans[tr]:p.fixed[anchor][tr]).push_back({m,t});}
void generate(int D){set<Key> seen[2];int B=D/2;for(int a=-B;a<=B;a++)for(int b=-B;b<=B;b++)for(int c=-B;c<=B;c++)for(int d=-B;d<=B;d++){array<int,4> u={a,b,c,d};if(((a^b)&1)==((c^d)&1))continue;int side=((a^b)&1)?(c&1):(a&1);Key k;bool ok=true;for(int t=0;t<3;t++){array<int,4> f;for(int i=0;i<4;i++){f[i]=t?0:2*u[i];if(t)for(int j=0;j<4;j++)f[i]+=(t==1?H1[i][j]:H2[i][j])*u[j];f[i]=abs(f[i]);}auto sorted=f;sort(sorted.begin(),sorted.end());if(sorted[0]==0||sorted[3]>D||adjacent_find(sorted.begin(),sorted.end())!=sorted.end()){ok=false;break;}for(int i=0;i<2;i++){k[t][i]={f[2*i],f[2*i+1]};sort(k[t][i].begin(),k[t][i].end());}sort(k[t].begin(),k[t].end());}if(ok){sort(k.begin(),k.end());seen[side].insert(k);}}
 for(int s=0;s<2;s++)for(auto k:seen[s]){Pattern p;p.key=k;for(int t=0;t<3;t++){int m=0;for(auto a:k[t])for(int x:a){p.gcd=gcd(p.gcd,x);m=max(m,x);}p.maxd=max(p.maxd,m);add_move(p,t,m+1,true);add_move(p,t,-m-1,true);for(int C=-m+1;C<m;C+=2)add_move(p,t,C,false);}P[s].push_back(move(p));}}
struct Node{U mask;uint32_t pos,first,end,reverse;uint16_t pot;};
struct Edge{uint32_t src,dst,next;uint8_t type;};
const uint32_t NIL=UINT32_MAX;
vector<Node> nodes;vector<Edge> edges;vector<uint32_t> ix(4096),stamp(4096);uint32_t ep=0;
uint64_t nodehash(U m,uint32_t p){uint64_t h=uint64_t(m)*0x9e3779b97f4a7c15ULL+uint64_t(m>>64)*0xbf58476d1ce4e5b9ULL+p*0x94d049bb133111ebULL;h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;return h^(h>>27);}
void grow(){ix.resize(2*ix.size());stamp.assign(ix.size(),0);ep=1;for(uint32_t i=0;i<nodes.size();i++){auto s=nodes[i];size_t j=nodehash(s.mask,s.pos)&(ix.size()-1);while(stamp[j]==ep)j=(j+1)&(ix.size()-1);stamp[j]=ep;ix[j]=i;}}
uint32_t insert(U m,uint32_t p,uint16_t pot){if(nodes.size()*2>=ix.size())grow();size_t j=nodehash(m,p)&(ix.size()-1);while(stamp[j]==ep){auto &s=nodes[ix[j]];if(s.mask==m&&s.pos==p)return ix[j];j=(j+1)&(ix.size()-1);}assert(nodes.size()<NIL);uint32_t id=nodes.size();nodes.push_back({m,p,0,0,NIL,pot});stamp[j]=ep;ix[j]=id;return id;}
// digitwise addition in (Z/4)^6: low bits xor; high bits xor plus carry.
unsigned add4(unsigned a,unsigned b){return (a^b)^(((a&b)&0x555)<<1);}
unsigned neg4(unsigned a){return a^((a&0x555)<<1);}
uint64_t lower[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};
uint64_t toggle(uint64_t x,int t){int s=1<<t;return ((x&lower[t])<<s)|((x&~lower[t])>>s);}
uint64_t total_geom=0,total_live=0,total_edges=0,total_par=0,maxgeom=0,nontrivial=0;
uint64_t outer_geom=0,outer_edges=0,outer_live=0,outer_passes=0,module_passes=0;
uint64_t outer_hist[64]={},group_hist[4097]={};
vector<uint32_t> queue;vector<uint8_t> live;vector<uint64_t> reached,pending;
void build(const Pattern &a,const Pattern &b,bool outer){nodes.clear();edges.clear();if(++ep==0){fill(stamp.begin(),stamp.end(),0);ep=1;}insert(0,0,0);int boundary=outer?0:max(a.boundary,b.boundary);
 for(uint32_t i=0;i<nodes.size();i++){const auto n=nodes[i];int tr=n.mask&1;nodes[i].first=edges.size();auto use=[&](const vector<Move>&v,int off){for(auto t:v){if(n.mask&t.mask)continue;U m=n.mask|t.mask;int delta=lowbit(~m)/2;assert(delta<64);m>>=2*delta;m=min(m,reflect(m));uint32_t d=insert(m,min(boundary,int(n.pos)+delta),add4(n.pot,1u<<(2*(t.t+off))));assert(edges.size()<NIL);uint32_t e=edges.size();edges.push_back({i,d,nodes[d].reverse,uint8_t(t.t+off)});nodes[d].reverse=e;}};use(a.trans[tr],0);use(b.trans[tr],3);if(!outer&&n.pos<a.fixed.size())use(a.fixed[n.pos][tr],0);if(!outer&&n.pos<b.fixed.size())use(b.fixed[n.pos][tr],3);nodes[i].end=edges.size();}
}
void mark_live(){live.assign(nodes.size(),0);queue.clear();for(uint32_t i=0;i<nodes.size();i++)if(nodes[i].mask==0){live[i]=1;queue.push_back(i);}for(size_t i=0;i<queue.size();i++){uint32_t d=queue[i];for(uint32_t e=nodes[d].reverse;e!=NIL;e=edges[e].next){uint32_t s=edges[e].src;if(!live[s]){live[s]=1;queue.push_back(s);}}}}
bool module_test(){array<bool,4096> has{};vector<unsigned> g{0};has[0]=true;
 for(auto u:queue)for(uint32_t e=nodes[u].first;e<nodes[u].end;e++){auto ed=edges[e];if(!live[ed.dst])continue;unsigned d=add4(add4(nodes[u].pot,1u<<(2*ed.type)),neg4(nodes[ed.dst].pot));if(has[d])continue;unsigned sz=g.size(),v=d;for(int j=1;j<=3&&!has[v];j++,v=add4(v,d))for(unsigned k=0;k<sz;k++){unsigned a=add4(g[k],v);assert(!has[a]);has[a]=true;g.push_back(a);}}
 group_hist[g.size()]++;return has[0xaaa];}
int test(const Pattern &a,const Pattern &b){build(a,b,true);mark_live();outer_geom+=nodes.size();outer_edges+=edges.size();outer_live+=queue.size();unsigned labels=0;for(auto u:queue)for(uint32_t e=nodes[u].first;e<nodes[u].end;e++)if(live[edges[e].dst])labels|=1u<<edges[e].type;outer_hist[labels]++;if(labels!=63)return 0;outer_passes++;if(!module_test())return 0;module_passes++;
 build(a,b,false);mark_live();total_geom+=nodes.size();total_edges+=edges.size();maxgeom=max(maxgeom,uint64_t(nodes.size()));total_live+=queue.size();nontrivial+=queue.size()>1;reached.assign(nodes.size(),0);pending.assign(nodes.size(),0);queue.clear();reached[0]=pending[0]=1;queue.push_back(0);
 for(size_t i=0;i<queue.size();i++){uint32_t s=queue[i];uint64_t p=pending[s];pending[s]=0;assert(p);if(!nodes[s].mask&&(p>>63))return 1;for(uint32_t e=nodes[s].first;e<nodes[s].end;e++){const auto edge=edges[e];if(!live[edge.dst])continue;uint64_t fresh=toggle(p,edge.type)&~reached[edge.dst];if(!fresh)continue;reached[edge.dst]|=fresh;if(!pending[edge.dst])queue.push_back(edge.dst);pending[edge.dst]|=fresh;}}
 for(uint64_t r:reached)total_par+=__builtin_popcountll(r);
 return 0;}
int main(int argc,char**argv){int D=argc>1?atoi(argv[1]):41;assert(D>0&&D<=62);int old=argc>2?atoi(argv[2]):40;generate(D);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):P[0].size();assert(0<=lo&&lo<=hi&&hi<=int(P[0].size()));cout<<"D="<<D<<" old="<<old<<" patterns="<<P[0].size()<<","<<P[1].size()<<" range="<<lo<<","<<hi<<endl;uint64_t pairs=0,surv=0;for(int i=lo;i<hi;i++){for(int j=0;j<int(P[1].size());j++){auto&a=P[0][i];auto&b=P[1][j];if(max(a.maxd,b.maxd)<=old||gcd(a.gcd,b.gcd)>1)continue;pairs++;if(test(a,b)){surv++;cout<<"SURVIVOR "<<i<<","<<j<<"\n";for(auto p:{a,b}){for(auto f:p.key){for(auto q:f)cout<<q[0]<<","<<q[1]<<";";cout<<" / ";}cout<<"\n";}cout<<flush;}}}
 cout<<"DONE pairs="<<pairs<<" survivors="<<surv<<" geometry="<<total_geom<<" live="<<total_live<<" edges="<<total_edges<<" live_parity="<<total_par<<" maxgeom="<<maxgeom<<" nontrivial="<<nontrivial<<" outer_geom="<<outer_geom<<" outer_edges="<<outer_edges<<" outer_live="<<outer_live<<" outer_passes="<<outer_passes<<" module_passes="<<module_passes<<endl;
 cout<<"OUTER_LABEL_HIST";for(int i=0;i<64;i++)if(outer_hist[i])cout<<" "<<i<<":"<<outer_hist[i];cout<<endl;cout<<"MODULE_SIZE_HIST";for(int i=0;i<=4096;i++)if(group_hist[i])cout<<" "<<i<<":"<<group_hist[i];cout<<endl;}

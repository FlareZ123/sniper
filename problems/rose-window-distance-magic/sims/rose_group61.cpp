// Grouped outer frontier: exact two-placement transitions, unpaired even-type counts.
// Inspired by rose_mod4_agent61.cpp; no width or node bound.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using U=__uint128_t;
using Frame=array<array<int,2>,2>;using Key=array<Frame,3>;
struct Pattern{Key key;array<U,3> m;int gcd=0,maxd=0,even=-1;};
vector<Pattern> P[2];
int lowbit(U x){assert(x);uint64_t l=x;return l?__builtin_ctzll(l):64+__builtin_ctzll(uint64_t(x>>64));}
U reflect(U m){const U E=(U(0x5555555555555555ULL)<<64)|0x5555555555555555ULL;return ((m&E)<<1)|((m&~E)>>1);}
// Positive ordered half-frame, and all six bijections of its three perfect matchings.
void generate(int D){set<Key> seen[2];const int matching[3][4]={{0,1,2,3},{0,2,1,3},{0,3,1,2}};
 for(int a=1;a<=D/2;a++)for(int b=a+1;b<=D/2;b++)for(int c=b+1;c<=D/2;c++)for(int d=c+1;d<=D/2;d++){
  int u[4]={a,b,c,d};int S=a+b+c+d;if(!(S&1)||S>D)continue;
  array<int,3> perm={0,1,2};do{Key k{};int side=-1;
   for(int t=0;t<3;t++){auto mat=matching[perm[t]];array<vector<int>,2> q;
    if(t==0){for(int i=0;i<4;i++)q[i/2].push_back(2*u[mat[i]]);side=((u[mat[0]]^u[mat[1]])&1)?(u[mat[2]]&1):(u[mat[0]]&1);}
    else{for(int bits=0;bits<16;bits++){if((__builtin_popcount(unsigned(bits))&1)!=(t-1))continue;if(bits&1)continue;int f=S;for(int j=0;j<4;j++)if(bits>>j&1)f-=2*u[j];int tr=((bits>>mat[0])^(bits>>mat[1]))&1;q[tr].push_back(abs(f));}}
    assert(q[0].size()==2&&q[1].size()==2);for(int tr=0;tr<2;tr++){sort(q[tr].begin(),q[tr].end());copy(q[tr].begin(),q[tr].end(),k[t][tr].begin());}sort(k[t].begin(),k[t].end());}
   bool ok=true;for(auto f:k){array<int,4> v={f[0][0],f[0][1],f[1][0],f[1][1]};sort(v.begin(),v.end());if(v[0]==0||v[3]>D||adjacent_find(v.begin(),v.end())!=v.end())ok=false;}
   if(ok){sort(k.begin(),k.end());seen[side].insert(k);}
  }while(next_permutation(perm.begin(),perm.end()));}
 for(int s=0;s<2;s++)for(auto k:seen[s]){Pattern p;p.key=k;for(int t=0;t<3;t++){int m=0;for(auto q:k[t])for(int x:q){p.gcd=gcd(p.gcd,x);m=max(m,x);}p.maxd=max(p.maxd,m);if(!(m&1))p.even=t;U v=0;for(int i=0;i<2;i++)for(int x:k[t][i])for(int sign:{-1,1}){int j=m+sign*x+i;assert(j>=0&&j<128);v|=U(1)<<j;}assert((v&3)==1||(v&3)==2);if(v&2)v=reflect(v);p.m[t]=v;}assert(p.even>=0);P[s].push_back(p);}}
struct Node{U mask;uint32_t first,end,reverse;uint16_t pot;};
struct Edge{uint32_t src,dst,next;uint16_t count;};
struct Move{U mask;uint16_t count;};
const uint32_t NIL=UINT32_MAX;
vector<Node> nodes;vector<Edge> edges;vector<uint32_t> ix(4096),stamp(4096);uint32_t ep=0;
uint64_t nodehash(U m){uint64_t h=uint64_t(m)*0x9e3779b97f4a7c15ULL+uint64_t(m>>64)*0xbf58476d1ce4e5b9ULL;h^=h>>30;h*=0xbf58476d1ce4e5b9ULL;return h^(h>>27);}
void grow(){ix.resize(2*ix.size());stamp.assign(ix.size(),0);ep=1;for(uint32_t i=0;i<nodes.size();i++){size_t j=nodehash(nodes[i].mask)&(ix.size()-1);while(stamp[j]==ep)j=(j+1)&(ix.size()-1);stamp[j]=ep;ix[j]=i;}}
uint32_t insert(U m,uint16_t pot){if(nodes.size()*2>=ix.size())grow();size_t j=nodehash(m)&(ix.size()-1);while(stamp[j]==ep){if(nodes[ix[j]].mask==m)return ix[j];j=(j+1)&(ix.size()-1);}assert(nodes.size()<NIL);uint32_t id=nodes.size();nodes.push_back({m,0,0,NIL,pot});stamp[j]=ep;ix[j]=id;return id;}
unsigned add4(unsigned a,unsigned b){return (a^b)^(((a&b)&0x5555)<<1);}
unsigned neg4(unsigned a){return a^((a&0x5555)<<1);}
uint64_t states=0,edgesum=0,livesum=0,all6=0,unpaired=0,module=0,skip_start=0;uint64_t hist[9]={};
vector<uint32_t> queue;vector<uint8_t> live;
bool test(const Pattern&a,const Pattern&b){array<Move,6> singles;array<U,6> right;array<Move,21> pairs;int np=0;for(int t=0;t<6;t++){auto&p=t<3?a:b;unsigned e=(t%3==p.even)?(1u<<(2*(6+t/3))):0;singles[t]={p.m[t%3],uint16_t((1u<<(2*t))|e)};right[t]=reflect(singles[t].mask);}
 // If no cross-side pair can start a nontrivial component, every complete cover is paired.
 bool cross=false;for(int i=0;i<6;i++)for(int j=i;j<6;j++){if(singles[i].mask&right[j])continue;if(i/3!=j/3)cross=true;assert(i==j||i/3!=j/3);U m=singles[i].mask|right[j];unsigned count=i==j?(2u<<(2*i)):add4(singles[i].count,singles[j].count);pairs[np++]={m,uint16_t(count)};}
 if(!cross){skip_start++;return false;}
 nodes.clear();edges.clear();if(++ep==0){fill(stamp.begin(),stamp.end(),0);ep=1;}insert(0,0);
 for(uint32_t i=0;i<nodes.size();i++){auto n=nodes[i];nodes[i].first=edges.size();assert((n.mask&3)!=3);
  auto use=[&](Move t){if(n.mask&t.mask)return;U m=n.mask|t.mask;assert((m&3)==3);int delta=lowbit(~m)/2;assert(delta>0&&delta<64);m>>=2*delta;m=min(m,reflect(m));uint32_t d=insert(m,add4(n.pot,t.count));assert(edges.size()<NIL);uint32_t e=edges.size();edges.push_back({i,d,nodes[d].reverse,t.count});nodes[d].reverse=e;};
  if(!(n.mask&3)){for(int j=0;j<np;j++){use(pairs[j]);U r=reflect(pairs[j].mask);if(r!=pairs[j].mask)use({r,pairs[j].count});}}else if(n.mask&1){for(int j=0;j<6;j++)use({right[j],singles[j].count});}else for(auto t:singles)use(t);nodes[i].end=edges.size();}
 states+=nodes.size();edgesum+=edges.size();live.assign(nodes.size(),0);queue={0};live[0]=1;for(size_t i=0;i<queue.size();i++)for(uint32_t e=nodes[queue[i]].reverse;e!=NIL;e=edges[e].next)if(!live[edges[e].src]){live[edges[e].src]=1;queue.push_back(edges[e].src);}livesum+=queue.size();
 unsigned labels=0;for(auto u:queue)for(uint32_t e=nodes[u].first;e<nodes[u].end;e++)if(live[edges[e].dst]){unsigned z=edges[e].count;for(int j=0;j<8;j++)if((z>>(2*j))&3)labels|=1u<<j;}hist[__builtin_popcount(labels)]++;if((labels&63)!=63)return false;all6++;if(labels!=255)return false;unpaired++;
 array<bool,65536> has{};vector<unsigned> g{0};has[0]=true;for(auto u:queue)for(uint32_t e=nodes[u].first;e<nodes[u].end;e++){auto ed=edges[e];if(!live[ed.dst])continue;unsigned d=add4(add4(nodes[u].pot,ed.count),neg4(nodes[ed.dst].pot));if(has[d])continue;unsigned sz=g.size(),v=d;for(int j=1;j<=3&&!has[v];j++,v=add4(v,d))for(unsigned k=0;k<sz;k++){unsigned x=add4(g[k],v);assert(!has[x]);has[x]=true;g.push_back(x);}}if(!has[0xaaaa])return false;module++;return true;}
int main(int argc,char**argv){int D=argc>1?atoi(argv[1]):51;assert(D>0&&D<=62);int old=argc>2?atoi(argv[2]):D-1;generate(D);int lo=argc>3?atoi(argv[3]):0,hi=argc>4?atoi(argv[4]):P[0].size();assert(0<=lo&&lo<=hi&&hi<=int(P[0].size()));cout<<"D="<<D<<" old="<<old<<" patterns="<<P[0].size()<<","<<P[1].size()<<" range="<<lo<<","<<hi<<endl;uint64_t n=0;for(int i=lo;i<hi;i++)for(int j=0;j<int(P[1].size());j++){auto&a=P[0][i];auto&b=P[1][j];if(max(a.maxd,b.maxd)<=old||gcd(a.gcd,b.gcd)>1)continue;n++;if(test(a,b)){cout<<"SURVIVOR "<<i<<","<<j<<"\n";for(auto p:{a,b}){for(auto f:p.key){for(auto q:f)cout<<q[0]<<","<<q[1]<<";";cout<<" / ";}cout<<"\n";}cout<<flush;}}cout<<"DONE pairs="<<n<<" skip_start="<<skip_start<<" states="<<states<<" edges="<<edgesum<<" live="<<livesum<<" all6="<<all6<<" unpaired="<<unpaired<<" survivors="<<module<<endl;}

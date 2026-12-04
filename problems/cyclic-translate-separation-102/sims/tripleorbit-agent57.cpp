// Exact near-order-three-translation-invariant separators for MO 515698.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=102,L=34,V=204,O=68;
struct Bits{
 uint64_t a[4]={};
 void set(int p){a[p/64]|=1ull<<(p%64);}void clear(int p){a[p/64]&=~(1ull<<(p%64));}
 bool any()const{return a[0]||a[1]||a[2]||a[3];}int pop(){for(int j=0;j<4;j++)if(a[j]){int k=__builtin_ctzll(a[j]);a[j]&=a[j]-1;return 64*j+k;}return -1;}
 bool test(int p)const{return a[p/64]>>(p%64)&1;}
 int count()const{int n=0;for(auto x:a)n+=__builtin_popcountll(x);return n;}
 Bits operator&(Bits b)const{Bits c;for(int j=0;j<4;j++)c.a[j]=a[j]&b.a[j];return c;}
 Bits operator-(Bits b)const{Bits c;for(int j=0;j<4;j++)c.a[j]=a[j]&~b.a[j];return c;}
};
int A[]={0,1,4,43,54,71,74,85,98,100},B[]={0,2,10,22,34,40,47,55,66,89};
bool in[V][N];uint32_t digit[O][N];Bits sep[N][N],all,orbit[O];int sel[7];
int rem=1,Q=6,typ=0,budget,K=19;long long nodes[8]={},prdef[8]={},prcost[8]={},leaves=0,eligible=0,zero=0,failed=0,cap=0,compnodes=0,compsuffix=0,compcands=0,compblocked=0,compleaves=0;
int pts[V][10],rootlo=0,roothi=O; int wtCost[21][N+1],exCost[21][21][N+1];
void init(){
 for(int v=0;v<V;v++){all.set(v);for(int j=0;j<10;j++)in[v][pts[v][j]=((v<N?A[j]:B[j])+v)%N]=true;}
 for(int o=0;o<O;o++){int s=(o<L?o:N+o-L);for(int i=0;i<3;i++){int v=s+L*i;orbit[o].set(v);for(int x=0;x<N;x++)if(in[v][x])digit[o][x]|=1u<<i;}}
 for(int o=0;o<O;o++)for(int x=0;x<L;x++){assert(digit[o][x]!=7);unsigned v=digit[o][x];assert(digit[o][x+L]==((v<<1)|(v>>2))%8);}
 for(int x=0;x<N;x++)for(int y=x+1;y<N;y++)for(int v=0;v<V;v++)if(in[v][x]!=in[v][y])sep[x][y].set(v);
}
struct State{array<uint32_t,L> a{},b{},c{};};
State extend(State const& S,int o,int q){State R;for(int x=0;x<L;x++){R.a[x]=S.a[x]|(digit[o][x]<<(3*q));R.b[x]=S.b[x]|(digit[o][x+L]<<(3*q));R.c[x]=S.c[x]|(digit[o][x+2*L]<<(3*q));}return R;}
void initCosts(){for(int r=0;r<=20;r++){int bin[21]={1};for(int w=1;w<=r;w++)bin[w]=bin[w-1]*(r-w+1)/w;for(int w0=0;w0<=20;w0++){int k=0,v=0,e=0;for(int w=0;w<=r&&k<N;w++)for(int j=0;j<bin[w]&&k<N;j++){++k;v+=w;e+=max(0,w0+w-2);wtCost[r][k]=v;exCost[r][w0][k]=e;}for(;k<N;){++k;wtCost[r][k]=10000;exCost[r][w0][k]=10000;}}}}
int mincost(int m,int t){return wtCost[t][m];}
vector<int> append;
int mapcode[1<<20],stamp[1<<20],epoch=0;
bool search(array<uint32_t,N> const& code,Bits pool,int r,int sig){
 ++compnodes;int ng=0,g[N],sz[N]={},z=-1,req=0,head[N],next[N],groupwt[N],priv=0; ++epoch;
 for(int x=0;x<N;x++){unsigned c=code[x];if(stamp[c]!=epoch){stamp[c]=epoch;mapcode[c]=ng;head[ng]=-1;groupwt[ng]=__builtin_popcount(c);priv+=groupwt[ng]==1;++ng;}int j=mapcode[c];g[x]=j;++sz[j];next[x]=head[j];head[j]=x;if(!c)z=j;}
 int exc=0;for(int j=0;j<ng;j++){req+=mincost(sz[j],r);exc+=exCost[r][groupwt[j]][sz[j]];}
 int m0=z<0?0:sz[z];int miss=K-r-priv+max(0,r-m0);int eb=K==19?max(4,exc):exc;
 if(eb+miss>11*K-2*N+2 || req>10*r){++compsuffix;return false;}
 if(!r){++compleaves;return ng==N;}
 if(pool.count()<r){++compcands;return false;}
 int maxinc=11*K-2*N+2-sig;
 int cost[V],base=0,cnt[N]={};for(int j=0;j<ng;j++)base+=mincost(sz[j],r-1);Bits q=pool;
 while(q.any()){
  int v=q.pop(),touched[10],n=0,h=0;
  for(int x:pts[v]){int j=g[x];if(j==z)++h;if(!cnt[j]++)touched[n++]=j;}
  int spl=h>0,reqafter=base;for(int i=0;i<n;i++){int j=touched[i];if(j!=z)spl+=cnt[j]<sz[j];reqafter+=mincost(cnt[j],r-1)+mincost(sz[j]-cnt[j],r-1)-mincost(sz[j],r-1);cnt[j]=0;}
  cost[v]=11-h-spl;
  if(cost[v]>maxinc||reqafter>10*(r-1))pool.clear(v);
 }
 if(pool.count()<r){++compcands;return false;}
 Bits branch;int best=V+1;
 for(int j=0;j<ng;j++)for(int x=head[j];x!=-1;x=next[x])for(int y=next[x];y!=-1;y=next[y]){Bits a=sep[min(x,y)][max(x,y)]&pool;int n=a.count();if(n<best){best=n;branch=a;}if(!n){++compblocked;return false;}}
 if(best==V+1){while(r--){append.push_back(pool.pop());}return true;}
 if(r==1){Bits a=pool;for(int j=0;j<ng;j++)for(int x=head[j];x!=-1;x=next[x])for(int y=next[x];y!=-1;y=next[y]){a=a&sep[min(x,y)][max(x,y)];if(!a.any())return false;}append.push_back(a.pop());return true;}
 vector<pair<int,int>> choices;while(branch.any()){int v=branch.pop();choices.emplace_back(cost[v],v);}sort(choices.begin(),choices.end());
 for(auto [c,v]:choices){pool.clear(v);append.push_back(v);array<uint32_t,N> t=code;int b=K-r;for(int x:pts[v])t[x]|=1u<<b;if(search(t,pool,r-1,sig+c))return true;append.pop_back();}
 return false;
}
bool complete(State const& S,Bits pool,int sig){
 array<uint32_t,N> codes;for(int x=0;x<L;x++){codes[x]=S.a[x];codes[x+L]=S.b[x];codes[x+2*L]=S.c[x];}
 append.clear();if(!search(codes,pool,rem,sig))return false;
 vector<int> ans;for(int i=0;i<Q;i++){Bits b=orbit[sel[i]];while(b.any())ans.push_back(b.pop());}for(int v:append)ans.push_back(v);
 if((int)ans.size()!=K)abort();
 uint32_t sigs[N]={};for(int i=0;i<(int)ans.size();i++)for(int x=0;x<N;x++)if(in[ans[i]][x])sigs[x]|=1u<<i;for(int x=0;x<N;x++)for(int y=0;y<x;y++)if(sigs[x]==sigs[y])abort();
 cout<<"FOUND";for(int v:ans)cout<<' '<<v;cout<<'\n';return true;
}
bool dfs(State const& S,int q,int start,Bits pool){
 ++nodes[q];if(cap&&nodes[q]>cap){cerr<<"CAP depth "<<q<<"\n";exit(3);}int covered=0,distinct=0;array<uint32_t,L> key;for(int x=0;x<L;x++){key[x]=min({S.a[x],S.b[x],S.c[x]});covered+=key[x]!=0;}
 sort(key.begin(),key.end());int cost=0,groupsize=0;
 for(int j=0;j<L;){int k=j+1;while(k<L&&key[k]==key[j])++k;if(key[j]){++distinct;if(q==Q)cost+=3*mincost(k-j,rem);}else if(q==Q)cost+=mincost(3*(k-j),rem);j=k;}
 if(11*q-covered-distinct>budget){++prdef[q];return false;}
 if(q==Q){++leaves;if(cost>10*rem){++prcost[q];return false;}++eligible;return complete(S,pool,3*(11*q-covered-distinct));}
 // In root type A, all other orbits with positive ID allowed; pure B root only B.
 for(int o=(q==1?max(start,rootlo):start);o<=O-(Q-q)&&(q!=1||o<roothi);o++){sel[q]=o;State R=extend(S,o,q);if(dfs(R,q+1,o+1,pool-orbit[o]))return true;}
 return false;
}
int main(int argc,char**argv){K=argc>1?atoi(argv[1]):19;Q=argc>2?atoi(argv[2]):5;typ=argc>3?atoi(argv[3]):0;rem=K-3*Q;if(K<19||K>20||Q<1||Q>6||typ<0||typ>1)return 2;budget=(11*K-2*N+2)/3;cap=argc>4?atoll(argv[4]):0;rootlo=argc>5?atoi(argv[5]):0;roothi=argc>6?atoi(argv[6]):O;init();initCosts();int o=typ?L:0;sel[0]=o;State S;S=extend(S,o,0);bool found=dfs(S,1,o+1,all-orbit[o]);cout<<"RESULT "<<(found?"SAT":"UNSAT")<<" K="<<K<<" Q="<<Q<<" rem="<<rem<<" type="<<typ<<" range="<<rootlo<<":"<<roothi<<" budget="<<budget<<" leaves="<<leaves<<" eligible="<<eligible<<" compnodes="<<compnodes<<" compsuffix="<<compsuffix<<" compcands="<<compcands<<" compblocked="<<compblocked<<" compleaves="<<compleaves<<"\n";for(int q=1;q<=Q;q++)cout<<q<<" nodes="<<nodes[q]<<" deficit="<<prdef[q]<<" suffix="<<prcost[q]<<"\n";}

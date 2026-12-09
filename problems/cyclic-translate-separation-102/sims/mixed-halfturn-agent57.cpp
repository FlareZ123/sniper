// Exact mixed antipodal-orbit search, Agent 57.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=102,O=102,V=306;
struct B {
 uint64_t w[5]={};
 void set(int p){w[p>>6]|=1ull<<(p&63);}
 void reset(int p){w[p>>6]&=~(1ull<<(p&63));}
 bool test(int p)const{return w[p>>6]>>(p&63)&1;}
 bool any()const{return w[0]||w[1]||w[2]||w[3]||w[4];}
 int count()const{int n=0;for(auto x:w)n+=__builtin_popcountll(x);return n;}
 B operator&(B b)const{B c;for(int j=0;j<5;++j)c.w[j]=w[j]&b.w[j];return c;}
 B operator|(B b)const{B c;for(int j=0;j<5;++j)c.w[j]=w[j]|b.w[j];return c;}
 B operator-(B b)const{B c;for(int j=0;j<5;++j)c.w[j]=w[j]&~b.w[j];return c;}
 int pop(){for(int j=0;j<5;++j)if(w[j]){int i=__builtin_ctzll(w[j]);w[j]&=w[j]-1;return 64*j+i;}return -1;}
};
int A[]={0,1,4,43,54,71,74,85,98,100},BB[]={0,2,10,22,34,40,47,55,66,89};
int pt[V][20],digit[V][N],sz[V];B all,pairs,sings,orbit[O],sep[N][N];
struct State{
 int code[N]={},pcode[N]={},scode[N]={};
 int sigma=0,psigma=0,ssigma=0,q=0,t=0;
};
int chosen[20],Q=8,T=3,K=19,budget=7;
int group[N],gsz[N],ng,pg[N],psz[N],npg,sg[N],ssz[N],nsg;
int gmap[1<<20],stamp[1<<20],epoch=0;
long long nodes=0,cap=0;bool capped=false;
long long prune[7]={};
int costs[11][21][103];
void init(){
 for(int s=0;s<O;++s){
  int type=s/51,sh=s%51;int p=s,u=O+s,v=2*O+s;
  all.set(p);all.set(u);all.set(v);pairs.set(p);sings.set(u);sings.set(v);
  orbit[s].set(p);orbit[s].set(u);orbit[s].set(v);sz[p]=20;sz[u]=sz[v]=10;
  for(int j=0;j<10;++j){int x=((type?BB[j]:A[j])+sh)%102,y=(x+51)%102;
   pt[p][j]=x;pt[p][j+10]=y;digit[p][x]=1;digit[p][y]=2;
   pt[u][j]=x;digit[u][x]=1;pt[v][j]=y;digit[v][y]=1;
  }
 }
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)for(int a=0;a<V;++a)if(digit[a][x]!=digit[a][y])sep[x][y].set(a);
 for(int q=0;q<=Q;++q)for(int t=0;t<=T;++t){
  int a[32]={1},m=0;
  for(int j=0;j<q+t;++j){int z=j<q?2:1;for(int k=m+1;k>0;--k)a[k]=min(N,a[k]+z*a[k-1]);++m;}
  int k=0,v=0;costs[q][t][0]=0;
  for(int w=0;w<=m;++w)for(int j=0;j<a[w]&&k<N;++j){v+=w;costs[q][t][++k]=v;}
  for(;k<N;)costs[q][t][++k]=10000;
 }
}
int groups(int const* code,int* g,int* sz){
 int ng=0;++epoch;
 for(int x=0;x<N;++x){int c=code[x];if(stamp[c]!=epoch){stamp[c]=epoch;gmap[c]=ng;sz[ng++]=0;}
 int j=gmap[c];g[x]=j;++sz[j];}
 return ng;
}
int cost(int v,int const* code,int const* g,int const* gsize){
 int z[2]={},ids[20],n0[N]={},n1[N]={},m=0;
 for(int j=0;j<sz[v];++j){
  int p=pt[v][j],b=digit[v][p]-1;
  if(!code[p]){++z[b];continue;}
  int k=g[p];if(!n0[k]&&!n1[k])ids[m++]=k;
  if(b)++n1[k];else ++n0[k];
 }
 int gain=!!z[0]+!!z[1];
 for(int j=0;j<m;++j){int k=ids[j];gain+=(n0[k]>0)+(n1[k]>0)-(n0[k]+n1[k]==gsize[k]);}
 return sz[v]+(v<O?2:1)-z[0]-z[1]-gain;
}
State add(State const& S,int v,int c,int pc){
 State R=S;R.sigma+=c;int k=2*S.q+S.t;
 if(v<O){R.psigma+=pc;++R.q;}else{R.ssigma+=pc;++R.t;}
 for(int j=0;j<sz[v];++j){
  int p=pt[v][j],b=digit[v][p]-1;R.code[p]|=1<<(k+b);
  if(v<O)R.pcode[p]|=1<<(2*S.q+b);else R.scode[p]|=1<<S.t;
 }
 return R;
}
bool verify(State const& S){
 for(int i=0;i<N;++i)for(int j=0;j<i;++j)if(S.code[i]==S.code[j])return false;return true;
}
bool dfs(State const& S,B avail){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;
 int q=Q-S.q,t=T-S.t,k=S.q+S.t;
 if(!q&&!t){if(!verify(S))return false;cout<<"FOUND";for(int i=0;i<k;++i)cout<<" "<<chosen[i];cout<<"\n";return true;}
 if(!q)avail=avail-pairs;if(!t)avail=avail-sings;
 if((avail&pairs).count()<q||(avail&sings).count()<t){++prune[0];return false;}
 ng=groups(S.code,group,gsz);npg=groups(S.pcode,pg,psz);nsg=groups(S.scode,sg,ssz);
 int mreq=0;for(int j=0;j<ng;++j)mreq+=costs[q][t][gsz[j]];
 if(mreq>20*q+10*t){++prune[1];return false;}
 B a=avail;int co[V],pco[V];
 int sb=budget-S.psigma-S.ssigma,fb=budget-S.sigma;
 while(a.any()){
  int v=a.pop();int pc=v<O?cost(v,S.pcode,pg,psz):cost(v,S.scode,sg,ssz);pco[v]=pc;
  if(pc>sb){avail.reset(v);continue;}
  int c=cost(v,S.code,group,gsz);co[v]=c;if(c>fb)avail.reset(v);
 }
 if((avail&pairs).count()<q||(avail&sings).count()<t){++prune[2];return false;}
 int best=V+1;B branch;
 auto pick=[&](B x){int c=x.count();if(c<best){best=c;branch=x;}};
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)if(S.code[x]==S.code[y])pick(sep[x][y]&avail);
 if(best==0){++prune[4];return false;}
 if(best==V+1)branch=avail;
 vector<array<int,3>> order;
 while(branch.any()){int v=branch.pop();order.push_back({co[v],pco[v],v});}
 sort(order.begin(),order.end());
 for(auto [c,pc,v]:order){avail.reset(v);chosen[k]=v;State R=add(S,v,c,pc);
  if(dfs(R,avail-orbit[v%O]))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){
 Q=argc>1?atoi(argv[1]):8;T=argc>2?atoi(argv[2]):3;K=2*Q+T;
 if(Q<0||Q>10||T<1||T>20||K<19||K>20)return 2;
 budget=11*K-2*N+2;cap=argc>3?atoll(argv[3]):0;int typ=argc>4?atoi(argv[4]):-1;
 init();bool sat=false;
 for(int s:{O,O+51}){if(typ>=0&&(s-O)/51!=typ)continue;State S;chosen[0]=s;
  for(int j=0;j<10;++j)S.code[pt[s][j]]=S.scode[pt[s][j]]=1;
  S.t=1;B a=all-orbit[s%O];sat=dfs(S,a);if(sat||capped)break;}
 cout<<"RESULT "<<(sat?"SAT":capped?"CAPPED":"UNSAT")<<" nodes="<<nodes;
 for(int j=0;j<7;++j)cout<<" p"<<j<<"="<<prune[j];cout<<"\n";
}

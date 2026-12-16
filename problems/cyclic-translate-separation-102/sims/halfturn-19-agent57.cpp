// Exact 19-set search: nine complete half-turn orbits and one singleton (Agent57).
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
constexpr int N=102,V=102;
struct B {
 uint64_t a=0,b=0;
 void set(int p){if(p<64)a|=1ull<<p;else b|=1ull<<(p-64);}
 void reset(int p){if(p<64)a&=~(1ull<<p);else b&=~(1ull<<(p-64));}
 bool test(int p)const{return p<64?(a>>p&1):(b>>(p-64)&1);}
 bool any()const{return a||b;}
 int count()const{return __builtin_popcountll(a)+__builtin_popcountll(b);}
 B operator&(B x)const{return {a&x.a,b&x.b};}
 B operator|(B x)const{return {a|x.a,b|x.b};}
 B operator-(B x)const{return {a&~x.a,b&~x.b};}
 int pop(){if(a){int p=__builtin_ctzll(a);a&=a-1;return p;}if(b){int p=__builtin_ctzll(b);b&=b-1;return p+64;}return -1;}
};
int A[]={0,1,4,43,54,71,74,85,98,100},BB[]={0,2,10,22,34,40,47,55,66,89};
int pt[V][20],digit[V][N];B cover[N],all,sep[N][N];
struct State{
 int code[N]={},pcode[N]={};
 int sigma=0,psigma=0,k=0;
};
int chosen[10],K=9,total=19,singles=1,budget=7,pbudget=6;
int group[N],gsz[N],ng,pg[N],psz[N],npg;
long long nodes=0,cap=0;bool capped=false;
long long prune[7]={};
void init(){
 for(int s=0;s<V;++s){
  all.set(s);int type=s/51,sh=s%51;
  for(int j=0;j<10;++j){int x=((type?BB[j]:A[j])+sh)%102;
   int y=(x+51)%102;pt[s][j]=x;pt[s][j+10]=y;digit[s][x]=1;digit[s][y]=2;cover[x].set(s);cover[y].set(s);
  }
 }
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)for(int s=0;s<V;++s)if(digit[s][x]!=digit[s][y])sep[x][y].set(s);
}
int groups(int const* code,int* g,int* sz){
 int ng=0,keys[N];
 for(int x=0;x<N;++x){int j=0;for(;j<ng;++j)if(keys[j]==code[x])break;
 if(j==ng){keys[ng]=code[x];sz[ng++]=0;}g[x]=j;++sz[j];}
 return ng;
}
int cost(int v,int const* code,int const* g,int const* sz){
 int z[2]={},jj[20],n[20][2]={},m=0;
 for(int p:pt[v]){
  int b=digit[v][p]-1;
  if(!code[p]){++z[b];continue;}
  int k=g[p],j=0;while(j<m&&jj[j]!=k)++j;
  if(j==m)jj[m++]=k;
  ++n[j][b];
 }
 int gain=!!z[0]+!!z[1];
 for(int j=0;j<m;++j)gain+=(n[j][0]>0)+(n[j][1]>0)-(n[j][0]+n[j][1]==sz[jj[j]]);
 return 22-z[0]-z[1]-gain;
}
State add(State const& S,int v,int c,int pc){
 State T=S;T.sigma+=c;T.psigma+=pc;T.k++;
 for(int p:pt[v]){
  int b=digit[v][p]-1;
  T.code[p]|=1<<(singles+2*S.k+b);
  T.pcode[p]|=1<<(2*S.k+b);
 }
 return T;
}
bool verify(State const& S){
 for(int i=0;i<N;++i)for(int j=0;j<i;++j)if(S.code[i]==S.code[j])return false;return true;
}
int chooseN(int n,int t){if(t>n)return 0;int c=1;for(int i=1;i<=t;++i)c=c*(n-i+1)/i;return c;}
int mininc(int m,int r){
 int s=0;
 for(int j=0;j<=r&&m;++j){
  int cnt=chooseN(r,j)*(1<<j);int take=min(m,cnt);s+=take*j;m-=take;
 }
 return m?10000:s;
}
bool dfs(State const& S,B avail){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;
 int r=K-S.k;
 if(!r){if(!verify(S))return false;cout<<"FOUND";for(int i=0;i<K;++i)cout<<" "<<chosen[i];cout<<"\n";return true;}
 if(avail.count()<r){++prune[0];return false;}
 ng=groups(S.code,group,gsz);npg=groups(S.pcode,pg,psz);
 int mreq=0;for(int j=0;j<ng;++j)mreq+=mininc(gsz[j],r);
 if(mreq>20*r){++prune[1];return false;}
 B q=avail;int co[V],pco[V];
 while(q.any()){int v=q.pop();int pc=cost(v,S.pcode,pg,psz);pco[v]=pc;
  if(pc+S.psigma>pbudget){avail.reset(v);continue;}
  int c=cost(v,S.code,group,gsz);co[v]=c;if(c+S.sigma>budget)avail.reset(v);
 }
 if(avail.count()<r){++prune[2];return false;}
 int best=V+1;B branch;
 auto pick=[&](B x){int c=x.count();if(c<best){best=c;branch=x;}};
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)if(S.code[x]==S.code[y])pick(sep[x][y]&avail);
 if(best==0){++prune[4];return false;}
 if(best==V+1)branch=avail;
 vector<array<int,3>> order;
 while(branch.any()){int v=branch.pop();order.push_back({pco[v],co[v],v});}
 sort(order.begin(),order.end());
 for(auto [pc,c,v]:order){avail.reset(v);chosen[S.k]=v;State T=add(S,v,c,pc);
  if(dfs(T,avail))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){
 cap=argc>1?atoll(argv[1]):0;int t=argc>2?atoi(argv[2]):-1;
 init();bool sat=false;
 for(int s:{0,51}){if(t>=0&&s/51!=t)continue;State S;for(int j=0;j<10;++j)S.code[pt[s][j]]=1;
  B a=all;a.reset(s);sat=dfs(S,a);if(sat||capped)break;}
 cout<<"RESULT "<<(sat?"SAT":capped?"CAPPED":"UNSAT")<<" nodes="<<nodes;
 for(int j=0;j<7;++j)cout<<" p"<<j<<"="<<prune[j];cout<<"\n";
}

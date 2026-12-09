// Exact half-turn-invariant 20-set separation search (Agent57).
#include <algorithm>
#include <array>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <unordered_map>
using namespace std;
constexpr int N=51,V=102,K=10,BUDGET=8;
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
int pt[V][10],digit[V][N];B cover[N],all,sep[N][N][2];
struct State{
 int code[N]={},flip[N]={},wt[N]={};
 int sigma=0,k=0;
};
int chosen[K],group[N],gsz[N],ng;
long long nodes=0,cap=0;bool capped=false;
long long prune[7]={};
void init(){
 for(int s=0;s<V;++s){
  all.set(s);int type=s/N,sh=s%N;
  for(int j=0;j<10;++j){int x=((type?BB[j]:A[j])+sh)%102;
   int p=x%51;pt[s][j]=p;digit[s][p]=1+x/51;cover[p].set(s);
  }
 }
 for(int x=0;x<N;++x)for(int y=x+1;y<N;++y)for(int s=0;s<V;++s){
  int a=digit[s][x],b=digit[s][y];
  if(a!=b)sep[x][y][0].set(s);
  if(a!=(b?3-b:0))sep[x][y][1].set(s);
 }
}
void groups(State const& S){
 ng=0;int keys[N];
 for(int x=0;x<N;++x){int j=0;for(;j<ng;++j)if(keys[j]==S.code[x])break;
 if(j==ng){keys[ng]=S.code[x];gsz[ng++]=0;}group[x]=j;++gsz[j];}
}
int cost(int v,State const& S){
 int z=0,jj[10],n[10][2]={},m=0;
 for(int p:pt[v]){
  if(!S.code[p]){++z;continue;}
  int g=group[p],j=0;while(j<m&&jj[j]!=g)++j;
  if(j==m)jj[m++]=g;
  int b=(digit[v][p]-1)^S.flip[p];++n[j][b];
 }
 int gain=!!z;
 for(int j=0;j<m;++j){gain+=(n[j][0]>0)+(n[j][1]>0)-(n[j][0]+n[j][1]==gsz[jj[j]]);}
 return 11-z-gain;
}
State add(State const& S,int v,int c){
 State T=S;T.sigma+=c;T.k++;
 for(int p:pt[v]){
  int b=digit[v][p]-1;
  if(!T.code[p])T.flip[p]=b;
  T.code[p]|=1<<(2*S.k+(b^T.flip[p]));++T.wt[p];
 }
 return T;
}
bool verify(State const& S){
 for(int i=0;i<N;++i){if(!S.code[i])return false;for(int j=0;j<i;++j)if(S.code[i]==S.code[j])return false;}return true;
}
int chooseN(int n,int t){if(t>n)return 0;int c=1;for(int i=1;i<=t;++i)c=c*(n-i+1)/i;return c;}
int mininc(int m,int r,bool zero){
 int s=0;
 for(int j=zero?1:0;j<=r&&m;++j){
  int cnt=chooseN(r,j)*(1<<(zero?j-1:j));int take=min(m,cnt);s+=take*j;m-=take;
 }
 return m?10000:s;
}
bool dfs(State const& S,B avail){
 if(cap&&nodes>=cap){capped=true;return false;}++nodes;
 int r=K-S.k;
 if(!r){if(!verify(S))return false;cout<<"FOUND";for(int x:chosen)cout<<" "<<x;cout<<"\n";return true;}
 if(avail.count()<r){++prune[0];return false;}
 groups(S);
 int mreq=0,zero=0,first[N];fill(first,first+ng,-1);
 for(int i=0;i<N;++i){if(first[group[i]]<0)first[group[i]]=i;}
 for(int j=0;j<ng;++j){int p=first[j];mreq+=mininc(gsz[j],r,!S.code[p]);if(!S.code[p])zero=gsz[j];}
 if(mreq>10*r){++prune[1];return false;}
 int budget=BUDGET-S.sigma;
 B q=avail;int co[V];
 while(q.any()){int v=q.pop();int c=cost(v,S);co[v]=c;if(c>budget)avail.reset(v);}
 if(avail.count()<r){++prune[2];return false;}
 int top[11]={};q=avail;
 while(q.any()){int v=q.pop();int z=0;for(int p:pt[v])z+=!S.code[p];
  for(int j=0;j<r;++j)if(z>top[j])swap(z,top[j]);
 }
 int s=0;for(int j=0;j<r;++j)s+=top[j];
 if(s<zero){++prune[3];return false;}
 int best=V+1;B branch;
 auto pick=[&](B x){int c=x.count();if(c<best){best=c;branch=x;}};
 for(int x=0;x<N;++x){
  if(!S.code[x])pick(cover[x]&avail);
  else for(int y=x+1;y<N;++y)if(S.code[x]==S.code[y])pick(sep[x][y][S.flip[x]^S.flip[y]]&avail);
 }
 if(best==0){++prune[4];return false;}
 if(best==V+1)branch=avail;
 vector<pair<int,int>> order;
 while(branch.any()){int v=branch.pop();order.emplace_back(co[v],v);}
 sort(order.begin(),order.end());
 for(auto [c,v]:order){avail.reset(v);chosen[S.k]=v;State T=add(S,v,c);
  if(dfs(T,avail))return true;if(capped)return false;
 }
 return false;
}
int main(int argc,char**argv){
 cap=argc>1?atoll(argv[1]):0;int typ=argc>2?atoi(argv[2]):-1;
 init();bool sat=false;
 for(int s:{0,51}){if(typ>=0&&s/N!=typ)continue;State S;groups(S);int c=cost(s,S);chosen[0]=s;B a=all;a.reset(s);sat=dfs(add(S,s,c),a);if(sat||capped)break;}
 cout<<"RESULT "<<(sat?"SAT":capped?"CAPPED":"UNSAT")<<" nodes="<<nodes;
 for(int j=0;j<7;++j)cout<<" p"<<j<<"="<<prune[j];cout<<"\n";
}

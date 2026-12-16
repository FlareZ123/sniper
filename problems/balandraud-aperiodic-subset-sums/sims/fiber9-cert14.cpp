#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <array>
#include <algorithm>
#include <map>
#include <set>
#include <tuple>
#include <cstdlib>
using namespace std;
using I=int64_t;
const int INF=1000000;
int F(int m){return 1+(m+1)*(m+1)/4;}
int rt(int n){int a=0;while((a+1)*(a+1)<=n)++a;return a;}
int add[9][9],neg[9],ord[9];
using Arr=array<int,9>;
struct Pair{int n1,n2;bool g1,g2;Arr e;};
vector<vector<Pair>> pp;
struct Row{int p,m,a,c,B,Fm;};
vector<Row> rows[67];
I leaves=0,tested=0,res=0;map<int,I> fails,gapcount;
vector<Pair> chosen;
vector<int> reps; I actual=0,partclosed=0,actualres=0;map<int,I> actfail,actgap;set<tuple<int,int,int,vector<int>>> seen;
Arr conv(const Arr&a,const Arr&b){Arr c;c.fill(INF);for(int i=0;i<9;++i)if(a[i]<INF)for(int j=0;j<9;++j)if(b[j]<INF)c[add[i][j]]=min(c[add[i][j]],a[i]+b[j]);return c;}
Arr energy(int v,int n){Arr e;e.fill(INF);int x=0,c=n/2;for(int i=0;i<c;++i)x=add[x][neg[v]];for(int k=0;k<=n;++k){e[x]=min(e[x],n*n/4-k*(n-k));x=add[x][v];}return e;}
int sumfiber(const Arr &e,int H,int p){int z=0;for(int x:e)if(x<INF)z+=min(p,max(0,H-x));return z;}
int partitionbound(int p,int a,const vector<int>&n,bool nonsymorigin){
 vector<int> v,sz,ht;for(int i=1;i<9;++i)if(n[i]){v.push_back(i);sz.push_back(n[i]);ht.push_back(n[i]*n[i]/4);}
 int a1=a/2,a2=a-a1;if(nonsymorigin&&a%2==0&&a>=2){--a1;++a2;}
 for(int x:{a1,a2})if(x){v.push_back(0);sz.push_back(x);ht.push_back(x*(x+1)/2);}
 int N=1<<v.size(),full=N-1;vector<Arr> e(N);vector<int> H(N,1),num(N),L(N),dp(N);e[0].fill(INF);e[0][0]=0;L[0]=1;
 vector<Arr> ei;for(int i=0;i<(int)v.size();++i){if(v[i])ei.push_back(energy(v[i],sz[i]));else{Arr z;z.fill(INF);z[0]=0;ei.push_back(z);}}
 for(int mask=1;mask<N;++mask){int b=__builtin_ctz(mask),r=mask&(mask-1);e[mask]=conv(e[r],ei[b]);H[mask]=H[r]+ht[b];num[mask]=num[r]+sz[b];L[mask]=sumfiber(e[mask],H[mask],p);if(mask!=full)L[mask]=max(L[mask],F(num[mask]));}
 for(int mask=1;mask<N;++mask){dp[mask]=L[mask]-1;int b=mask&-mask;for(int t=(mask-1)&mask;t;t=(t-1)&mask)if(t&b)dp[mask]=max(dp[mask],dp[mask^t]+L[t]-1);}
 return dp[full]+1;
}
void handle(const Row&r,vector<int> n){
 for(int v:reps)if(n[v]<n[neg[v]])swap(n[v],n[neg[v]]);
 auto key=make_tuple(r.p,r.m,r.a,n);if(!seen.insert(key).second)return;++actual;
 bool outsidepaired=true;for(int v:reps)if(n[v]!=n[neg[v]])outsidepaired=false;
 if(outsidepaired&&r.a==0){++partclosed;return;}
 int z=partitionbound(r.p,r.a,n,outsidepaired);if(z>=r.Fm||z==9*r.p){++partclosed;return;}
 int t=r.a+1,exc=0;assert(t==1||t==3||t==5||t==7);
 for(int v=1;v<9;++v)if(n[v]!=t){assert(abs(n[v]-t)==1);++exc;}
 assert(exc==1);assert(t!=1||(r.p==5&&r.m==9&&r.a==0));assert(r.Fm-z<=(add[1][2]==0?2:1));
 ++actualres;++actfail[r.p];++actgap[r.Fm-z];
 if(actualres<=100){cout<<"ACT p "<<r.p<<" m "<<r.m<<" a "<<r.a<<" z "<<z<<" gap "<<r.Fm-z<<" n";for(int x:n)cout<<' '<<x;cout<<'\n';}
}
void enumactual(const Row&r,int hmax){
 vector<int> low,high,vars;for(int i=0;i<4;++i){auto p=chosen[i];low.push_back(p.n1);low.push_back(p.n2);high.push_back(p.g1?r.B:p.n1);high.push_back(p.g2?r.B:p.n2);vars.push_back(reps[i]);vars.push_back(neg[reps[i]]);}
 vector<int> n(9);int mn[9]={},mx[9]={},wmin[9]={};for(int i=7;i>=0;--i){if(high[i]<low[i])return;high[i]-=(high[i]-low[i])%2;mn[i]=mn[i+1]+low[i];mx[i]=mx[i+1]+high[i];wmin[i]=wmin[i+1]+low[i]*low[i]/4;}
 auto rec=[&](auto&&self,int i,int c,int w)->void{if(c<mn[i]||c>mx[i]||w+wmin[i]>hmax)return;if(i==8){assert(c==0);handle(r,n);return;}for(int x=low[i];x<=high[i]&&x<=c-mn[i+1];x+=2){if(c-x>mx[i+1])continue;n[vars[i]]=x;self(self,i+1,c-x,w+x*x/4);}};rec(rec,0,r.c,0);
}
void leaf(Arr e,int cmin,int Wmin,int maxn){
 ++leaves;for(int j:e)if(j>=INF)return;
 int w[67];fill(w,w+67,INF);w[cmin]=Wmin;
 vector<int> g;for(auto p:chosen){if(p.g1)g.push_back(p.n1);if(p.g2)g.push_back(p.n2);}
 if(!g.empty())for(int c=cmin+2;c<=66;c+=2){auto it=min_element(g.begin(),g.end());w[c]=w[c-2]+*it+1;*it+=2;}
 for(int c=cmin;c<=66;c+=2){if(w[c]>=INF)continue;for(auto r:rows[c]){if(r.B<maxn)continue;int H=F(r.a)+w[c];int sum=0;for(int x:e)sum+=min(r.p,max(0,H-x));++tested;if(sum>=r.Fm||sum==9*r.p)continue;++res;++fails[r.p];++gapcount[r.Fm-sum];int hmax=H;while(sumfiber(e,hmax+1,r.p)<r.Fm&&sumfiber(e,hmax+1,r.p)<9*r.p)++hmax;enumactual(r,hmax-F(r.a));}}
}
void dfs(int i,Arr e,int c,int w,int maxn){if(i==4){leaf(e,c,w,maxn);return;}for(auto p:pp[i]){int n=c+p.n1+p.n2;if(n>66)continue;chosen.push_back(p);dfs(i+1,conv(e,p.e),n,w+p.n1*p.n1/4+p.n2*p.n2/4,max({maxn,p.n1,p.n2}));chosen.pop_back();}}
void solve(bool elem){
 leaves=tested=res=0;fails.clear();gapcount.clear();pp.clear();chosen.clear();reps.clear();actual=partclosed=actualres=0;actfail.clear();actgap.clear();seen.clear();
 for(int i=0;i<9;++i)for(int j=0;j<9;++j)add[i][j]=elem?((i/3+j/3)%3)*3+(i%3+j%3)%3:(i+j)%9;
 for(int i=1;i<9;++i){int x=i,d=1;while(x){x=add[x][i];++d;}ord[i]=d;for(int j=1;j<9;++j)if(add[i][j]==0)neg[i]=j;}
 for(int i=1;i<9;++i)if(i<neg[i]){reps.push_back(i);vector<Pair> p;int d=ord[i];for(int n1=0;n1<=d;++n1)for(int n2=0;n2<=n1;++n2)p.push_back({n1,n2,n1>=d-1,n2>=d-1,conv(energy(i,n1),energy(neg[i],n2))});pp.push_back(p);}
 assert(pp.size()==4);Arr e;e.fill(INF);e[0]=0;dfs(0,e,0,0,0);
 cout<<"TYPE "<<elem<<" leaves "<<leaves<<" rows "<<tested<<" residual "<<res<<'\n';
 cout<<"actual "<<actual<<" partclosed "<<partclosed<<" actualres "<<actualres<<'\n';
 assert(leaves==(elem?10000:1663750)&&tested==(elem?23922340LL:2761694188LL)&&res==(elem?2643:3339));
 assert(actual==3339&&partclosed==3175&&actualres==164);
}
int main(){for(int p=5;p<=125;p+=2){bool prime=true;for(int d=3;d*d<=p;d+=2)if(p%d==0)prime=false;if(!prime)continue;int M=9*p,B=p;for(int m=2;F(m-1)<M;++m)if(2*F(m)>M+1){int cap=rt(4*min(p-1,(F(m)-1)/9)-1)-1;for(int a=0;a<=cap;++a){int c=m-a;assert(c<=66);rows[c].push_back({p,m,a,c,B,F(m)});}}}solve(false);solve(true);}

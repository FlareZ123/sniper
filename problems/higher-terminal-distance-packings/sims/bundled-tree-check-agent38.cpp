#include <algorithm>
#include <cassert>
#include <iostream>
#include <numeric>
#include <queue>
#include <vector>
using namespace std;
using ll=long long;
ll P(ll a,ll r){return a*(r-a);}ll Ar(ll r){return r*(r*r-1)/6;}
ll C2(ll a){return a*(a-1)/2;}ll C3(ll a){return a*(a-1)*(a-2)/6;}
ll formula(const vector<int>&x,int s){int p=x.size(),M=1<<p,full=M-1,r=accumulate(x.begin(),x.end(),0);vector<ll>mass(M),cut(M),pair(M),triple(M),E(M);vector<vector<ll>>f(p+1,vector<ll>(M,-(1LL<<60)));for(int U=1;U<M;U++){int bit=__builtin_ctz(U),V=U^(1<<bit),k=__builtin_popcount((unsigned)U);mass[U]=mass[V]+x[bit];cut[U]=P(mass[U],r);pair[U]=pair[V]+x[bit]*mass[V];triple[U]=triple[V]+x[bit]*pair[V];E[U]=(1-r+mass[U])*pair[U]-triple[U];f[k][U]=E[U]+cut[U];for(int j=1;j<k;j++)for(int i=0;i<p;i++)if(U>>i&1)f[j][U]=max(f[j][U],cut[U]+f[j][U^(1<<i)]);}
ll ans=-(1LL<<60);for(int U=1;U<full;U++){int V=full^U;for(int k=1;k<=__builtin_popcount((unsigned)U);k++)for(int l=1;l<=__builtin_popcount((unsigned)V);l++){int m=p-k-l;if(s<m+1||(m==0&&k>=2&&l>=2&&s<2))continue;ans=max(ans,f[k][U]+f[l][V]+(s-m-2)*cut[U]);}}return Ar(r)+ans;}
ll uniform_formula(int p,int t,int s){assert(s>=p-1);ll m=p*p/4,best=0;for(int k=1;k<=p/2;k++){ll B=C2(k)*(p-k)+C3(k);best=max(best,(k-1)*m-(t+1)*B);}return Ar(p*t)+1LL*t*t*(Ar(p)+(s-p+1)*m+2*best);}
struct Enum {vector<int>x;int p,s,n,r;vector<int>pruf,deg;vector<vector<int>>adj;ll accepted=0,best=-1;Enum(vector<int>x,int s):x(x),p(x.size()),s(s),n(p+s),r(accumulate(x.begin(),x.end(),0)),pruf(n-2),deg(n),adj(n){}
 int mass(int u,int prev){int m=u<p?x[u]:0;for(int v:adj[u])if(v!=prev)m+=mass(v,u);return m;}
 ll port(const vector<int>&b,int xi){vector<int>assigned(xi);ll best=-1;auto rec=[&](auto&&self,int j)->void{if(j==(int)b.size()){ll val=0,left=0;for(int k=0;k<xi-1;k++){left+=1+assigned[k];val+=P(left,r);}best=max(best,val);return;}for(int k=0;k<xi;k++){assigned[k]+=b[j];self(self,j+1);assigned[k]-=b[j];}};rec(rec,0);return best;}
 void check(){fill(deg.begin(),deg.end(),1);for(int v:pruf)deg[v]++;for(int i=p;i<n;i++)if(deg[i]<2)return;for(auto&a:adj)a.clear();auto add=[&](int a,int b){if(a<p&&b<p)return false;adj[a].push_back(b);adj[b].push_back(a);return true;};for(int v:pruf){int u=0;while(deg[u]!=1)u++;if(!add(u,v))return;deg[u]--;deg[v]--;}int a=-1,b=-1;for(int i=0;i<n;i++)if(deg[i]==1){if(a<0)a=i;else b=i;}if(!add(a,b))return;accepted++;ll w=0;for(int i=0;i<n;i++)for(int j:adj[i])if(i<j)w+=P(mass(i,j),r);for(int i=0;i<p;i++){vector<int>b;for(int j:adj[i])b.push_back(mass(j,i));w+=port(b,x[i]);}best=max(best,w);}
 void rec(int i){if(i==n-2){check();return;}for(int v=0;v<n;v++){pruf[i]=v;rec(i+1);}}
 void run(){rec(0);ll pred=formula(x,s);cout<<"p="<<p<<" sizes=";for(int i:x)cout<<i<<",";cout<<" s="<<s<<" accepted="<<accepted<<" best="<<best<<" formula="<<pred<<endl;assert(best==pred);if(s>=p-1&&all_of(x.begin(),x.end(),[&](int t){return t==x[0];}))assert(best==uniform_formula(p,x[0],s));}
};
// Enumerate all half-grid metric trees for small p,h, including zero even Steiner nodes.
struct MetricEnum {int p,h,z,n,t;vector<int>pruf,deg;vector<vector<int>>adj;ll accepted=0,best=-1;MetricEnum(int p,int h,int z,int t):p(p),h(h),z(z),n(p+h+z),t(t),pruf(n-2),deg(n),adj(n){}
 bool even(int u){return u<p||u>=p+h;}
 void check(){fill(deg.begin(),deg.end(),1);for(int v:pruf)deg[v]++;for(int i=p;i<n;i++)if(deg[i]<2)return;for(auto&a:adj)a.clear();auto add=[&](int a,int b){if(even(a)==even(b))return false;adj[a].push_back(b);adj[b].push_back(a);return true;};for(int v:pruf){int u=0;while(deg[u]!=1)u++;if(!add(u,v))return;deg[u]--;deg[v]--;}int a=-1,b=-1;for(int i=0;i<n;i++)if(deg[i]==1){if(a<0)a=i;else b=i;}if(!add(a,b))return;accepted++;vector<vector<int>>d(p,vector<int>(p));for(int a=0;a<p;a++){vector<int>dist(n,-1);queue<int>q;q.push(a);dist[a]=0;while(!q.empty()){int u=q.front();q.pop();for(int v:adj[u])if(dist[v]<0){dist[v]=dist[u]+1;q.push(v);}}for(int b=0;b<p;b++){assert(dist[b]%2==0);d[a][b]=dist[b]/2;}}ll W=0,Q=0;for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)W+=d[i][j];for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)for(int k=j+1;k<p;k++)if(d[i][j]+d[i][k]>d[j][k]&&d[i][j]+d[j][k]>d[i][k]&&d[i][k]+d[j][k]>d[i][j])Q++;best=max(best,Ar(p*t)+1LL*t*t*(W-t*Q));}
 void rec(int i){if(i==n-2){check();return;}for(int v=0;v<n;v++){pruf[i]=v;rec(i+1);}}
 void run(){rec(0);cout<<"metric p="<<p<<" h="<<h<<" z="<<z<<" accepted="<<accepted<<" best="<<best<<endl;assert(best<=formula(vector<int>(p,t),h));}
};
int main(){for(int p=2;p<=5;p++)for(int s=1;s<=p-1;s++)Enum(vector<int>(p,2),s).run();for(auto x:{vector<int>{2,3,2},vector<int>{3,2,3,2},vector<int>{2,3,2,3,2}})for(int s=1;s<=min(3,(int)x.size()-1);s++)Enum(x,s).run();for(int p=2;p<=4;p++)for(int h=1;h<=3;h++)for(int z=0;z<h;z++)MetricEnum(p,h,z,2).run();for(int p=2;p<=30;p++)for(int t=2;t<=10;t++){ll m=p*p/4,best=0;for(int k=1;k<=p/2;k++)best=max(best,(k-1)*m-(t+1)*(C2(k)*(p-k)+C3(k)));if(p>=3)assert((best==0)==(m<=(t+1)*(p-2)));}cout<<"p=10,t=2,s=9: tree metric optimum="<<uniform_formula(10,2,9)<<", path="<<Ar(20)+4*Ar(10)<<endl;}

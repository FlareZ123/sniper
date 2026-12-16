#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <queue>
#include <vector>
using namespace std;
constexpr int n=12;
using Mat=array<array<int,n>,n>;
struct Edge{int to,rev,c;};
struct Net{
 vector<Edge> e[6*n+2]; int lev[6*n+2],it[6*n+2];
 int add(int u,int v,int c){int k=e[u].size();e[u].push_back({v,(int)e[v].size(),c});e[v].push_back({u,k,0});return k;}
 bool bfs(int s,int t){fill(lev,lev+6*n+2,-1);queue<int>q;q.push(s);lev[s]=0;while(!q.empty()){int u=q.front();q.pop();for(auto a:e[u])if(a.c&&lev[a.to]<0){lev[a.to]=lev[u]+1;q.push(a.to);}}return lev[t]>=0;}
 int dfs(int u,int t,int f){if(u==t)return f;for(int &k=it[u];k<(int)e[u].size();++k){auto &a=e[u][k];if(a.c&&lev[a.to]==lev[u]+1){int z=dfs(a.to,t,min(f,a.c));if(z){a.c-=z;e[a.to][a.rev].c+=z;return z;}}}return 0;}
 int maxflow(int s,int t){int f=0;while(bfs(s,t)){fill(it,it+6*n+2,0);while(int z=dfs(s,t,10000))f+=z;}return f;}
};
int mod(int x){return (x%3+3)%3;}
Mat neg(Mat a){for(auto &r:a)for(int &x:r)x=-x;return a;}
// mode 0 mixed, 1 ceil, 2 floor, 3..5 larger positive-zero caps.
// Optional fixed signed corrections -3*d.
bool flow(const Mat &A,int S,int mode,const vector<array<int,3>>&fix={}){
 int Q=(4*(n/3)-S)/2;Net G;constexpr int s=6*n,t=s+1;int total=0;int delta[2*n]={},cost[2*n]={};
 for(auto [i,j,d]:fix){delta[i]+=d;delta[n+j]+=d;cost[i]+=d==1?2:1;cost[n+j]+=d==1?2:1;}
 for(int i=0;i<2*n;i++){
  int p=0,q=0;for(int j=0;j<n;j++){int x=i<n?A[i][j]:A[j][i-n];p+=x==1;q+=x==-1;}int z=n-p-q;assert(mod(p-q-S)==0);
  int H=Q-(p+2*q-S)/3-cost[i];if(H<0)return false;
  int a=S==2?(z==0?p/3:(p+2)/3):(mode==2?p/3:mode==1?(z==0?p/3:(p+2)/3):(z==0||z==2?p/3:(p+2)/3));
  if(mode>=3)a=mode==3?p/3:mode==4?((z==0||z==1)?p/3:(p+2)/3):(z==0?p/3:(p+2)/3);
  int c=S==2&&mode<3?(z>=2):H-a;
  a=min(a,H);c=min(max(0,c),H-a);assert(a>=0&&c>=0&&a+c<=H);
  int supply=((p-q-S)/3-delta[i])*(i<n?1:-1);
  if(supply>0){G.add(s,i,supply);total+=supply;}else if(supply<0)G.add(i,t,-supply);
  int v=i%n;if(i<n){G.add(i,2*n+v,a);G.add(4*n+v,i,c);}else{G.add(3*n+v,i,a);G.add(i,5*n+v,c);}
 }
 int u[n][n],k[n][n];for(int i=0;i<n;i++)for(int j=0;j<n;j++){
  int x=A[i][j],from=x==1?2*n+i:x==-1?n+j:5*n+j,to=x==1?3*n+j:x==-1?i:4*n+i;
  u[i][j]=from;k[i][j]=G.add(from,to,1);
 }
 if(G.maxflow(s,t)!=total)return false;
 Mat B=A;for(auto [i,j,d]:fix)B[i][j]-=3*d;
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(!G.e[u[i][j]][k[i][j]].c)B[i][j]+=A[i][j]==1?-3:3;
 for(int i=0;i<2*n;i++){int sum=0,mass=0;for(int j=0;j<n;j++){int x=i<n?B[i][j]:B[j][i-n];sum+=x;mass+=max(0,-x);}assert(sum==S&&mass<=Q);}
 return true;
}
uint64_t leaves=0,balanced=0,checked=0,good[6]={};
void verify(const Mat&A,int g,int special){
 ++leaves;for(int i=g;i<n;i++){int sum=0;for(int x:A[i])sum+=x;if(mod(sum)!=2)return;}
 ++balanced;for(int i=g;i<n;i++){bool same=A[i][0]==1;for(int j=1;j<n;j++)same&=A[i][j]==-1;if(same)return;}
 // Canonical row order within interchangeable residual rows.
 for(int i=g+(special!=0)+1;i<n;i++)if(A[i]<A[i-1])return;
 ++checked;Mat B=neg(A);
 for(int m=0;m<6;m++)if(flow(B,4,m)){++good[0];return;}
 for(int m=0;m<6;m++)if(flow(A,2,m)){++good[1];return;}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)for(int d:{1,-1})for(int m=3;m<6;m++){
   if(flow(A,2,m,{{i,j,d}})||flow(B,4,m,{{i,j,d}})){++good[2];return;}}
 for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(A[i][j]==0)for(int u=i;u<n;u++)for(int v=0;v<n;v++)if(A[u][v]==0&&(i<u||j<v))for(int m=3;m<6;m++){
   if(flow(A,2,m,{{i,j,1},{u,v,1}})||flow(B,4,m,{{i,j,1},{u,v,1}})){++good[3];return;}}
 cerr<<"UNRESOLVED g="<<g<<" special="<<special<<"\n";for(auto r:A){for(int x:r)cerr<<x<<' ';cerr<<'\n';}exit(2);
}
using Vec=vector<int>;
void patterns(int m,int s,vector<Vec>&out,Vec&v,bool binary=false){
 if((int)v.size()==m){int t=0;for(int x:v)t+=x;if(mod(t)==mod(s))out.push_back(v);return;}
 for(int x=-1;x<=1;x++){if(binary&&x==0)continue;v.push_back(x);patterns(m,s,out,v,binary);v.pop_back();}
}
int encode(const Vec&v){int x=0;for(int z:v)x=3*x+z+1;return x;}
vector<int> indexpat;
uint64_t nodes=0;
void cols(Mat &A,int g,int j,int first,const vector<Vec>&p,int special,Vec sums,int eq){
 ++nodes;
 int begin=g+(special!=0);
 if(j==n-1){Vec w;for(int x:sums){int z=mod(2-x);w.push_back(z==2?-1:z);}int idx=indexpat[encode(w)];if(idx<first)return;
  for(int k=begin+1;k<n;k++)if((eq>>(k-g))&1)if(w[k-g]<w[k-g-1])return;
  for(int k=g;k<n;k++)A[k][j]=w[k-g];verify(A,g,special);return;
 }
 for(int i=first;i<(int)p.size();i++){
  const auto&w=p[i];bool ok=true;int ee=eq;for(int k=begin+1;k<n;k++)if((eq>>(k-g))&1){if(w[k-g]<w[k-g-1]){ok=false;break;}if(w[k-g]>w[k-g-1])ee&=~(1<<(k-g));}if(!ok)continue;
  Vec ss=sums;for(int k=g;k<n;k++){A[k][j]=w[k-g];ss[k-g]+=w[k-g];}cols(A,g,j+1,i,p,special,ss,ee);
 }
}
void run(int g,int special,int only){
 int m=n-g;Mat A{};for(int i=0;i<g;i++){A[i].fill(-1);A[i][0]=1;}
 vector<Vec>j0,pat,dist;Vec v;patterns(m,2-g,j0,v);
 if(!special)patterns(m,2+g,pat,v);
 else{
  patterns(m-1,2+g,pat,v,true);for(auto &w:pat)w.insert(w.begin(),0);
  if(special==2){patterns(m-1,1+g,dist,v);for(auto&w:dist)w.insert(w.begin(),1);}
 }
 int pow=1;for(int k=0;k<m;k++)pow*=3;indexpat.assign(pow,-1);for(int k=0;k<(int)pat.size();k++)indexpat[encode(pat[k])]=k;
 int which=0;uint64_t before=checked,b0=leaves;
 for(auto w:j0){
  int D=g-2;for(int x:w)D-=x==1?2:x==-1?1:0;
  if(!special){if(D<3)continue;}else if(D<0||w[0]!=(special==1?-1:1))continue;
  if(!is_sorted(w.begin()+(special!=0),w.end()))continue;
  if(only>=0&&which++!=only)continue;
  for(int k=g;k<n;k++)A[k][0]=w[k-g];int eq=0;for(int k=(special!=0)+1;k<m;k++)if(w[k]==w[k-1])eq|=1<<k;
  if(special==2){for(const auto &z:dist){bool ok=true;int ee=eq;for(int k=2;k<m;k++)if((eq>>k)&1){if(z[k]<z[k-1]){ok=false;break;}if(z[k]>z[k-1])ee&=~(1<<k);}if(!ok)continue;Vec ss=w;for(int k=g;k<n;k++){A[k][1]=z[k-g];ss[k-g]+=z[k-g];}cols(A,g,2,0,pat,special,ss,ee);}}
  else cols(A,g,1,0,pat,special,w,eq);
 }
 cout<<"g="<<g<<" special="<<special<<" only="<<only<<" leaves="<<leaves-b0<<" checked="<<checked-before<<" total="<<checked<<" nodes="<<nodes<<" methods=";for(auto z:good)cout<<z<<",";cout<<endl;
}
int main(int argc,char**argv){int g=argc>1?atoi(argv[1]):8,sp=argc>2?atoi(argv[2]):0,only=argc>3?atoi(argv[3]):-1;run(g,sp,only);cout<<"ALL PASS leaves="<<leaves<<" balanced="<<balanced<<" checked="<<checked<<endl;}

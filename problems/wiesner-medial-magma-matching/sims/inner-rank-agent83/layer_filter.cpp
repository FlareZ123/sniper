#include <bits/stdc++.h>
using namespace std;using ll=long long;
int F(int u,int v,int mode){if(mode==4)return u&v;int a=u&1,b=u>>1,c=v&1,d=v>>1,x=a*c,y=b*d,z=a*d^b*c;if(mode==0)return x+2*z;if(mode==1)return (x^z)+2*z;if(mode==2)return x+2*y;return (x^z)+2*(y^z);}
int H(int v,int w,int mode){if(mode==4)return v&w;int a=v&1,b=v>>1,c=w&1,d=w>>1;return mode==0?(a*d^b*c):(a*c^b*d);}
int C2(int x){return x*(x-1)/2;}
int balC2(int x,int m){if(x==0)return 0;assert(m>0);int q=x/m,r=x%m;return m*C2(q)+r*q;}
int ceildiv(int a,int b){return a>=0?(a+b-1)/b:a/b;}
// All values integer scaled by 8. Precompute cheapest marginals for each population b, number of labels p,
// layer cap a, and lambda=l/8. Lagrange lower on M: (sumcost - l*P)/8.
const int ML=80,MAX=24,MM=12,MT=180;
int cost[MM+1][MM+1][ML+1][MT+1];
int maxCostT[MM+1][MM+1];
void init(int a){for(int b=1;b<=MM;++b)for(int p=1;p<=MM;++p){int maxT=min(MT,a*b);maxCostT[b][p]=maxT;for(int l=0;l<=ML;++l){vector<int>v;v.reserve(a*b);for(int i=0;i<a;++i)for(int j=0;j<b;++j)v.push_back(8*i+l*j);sort(v.begin(),v.end());int k=0,s=0;for(int i=0;i<(int)v.size()&&k<maxT;++i)for(int j=0;j<p&&k<maxT;++j){s+=v[i];cost[b][p][l][++k]=s;}}}}
int W[MAX+1][MAX*MAX+1];
void initW(){for(int a=1;a<=MAX;++a){vector<int>v;for(int i=0;i<a;++i)for(int j=0;j<a;++j)v.push_back(i+j);sort(v.begin(),v.end());for(int i=0;i<a*a;++i)W[a][i+1]=W[a][i]+v[i];}}
struct Bcat{int u,v,k;};
struct Row{int mode,U,V,c,d,n,m,score;int B[16],A[4];};
int layer(int b,const int* T,const int* M,int P){if(b==0)return 0;int best=0;for(int l=0;l<=ML;++l){int s=-l*P;for(int g=0;g<4;++g)if(T[g]){assert(M[g]>0&&T[g]<=maxCostT[b][M[g]]);s+=cost[b][M[g]][l][T[g]];}best=max(best,ceildiv(s,8));}return best;}
int layer2(int b,const int* T,const int* M,int P){ // fast subsample lambda grid
 if(b==0)return 0;int best=0;for(int l=0;l<=ML;l+=8){int s=-l*P;for(int g=0;g<4;++g)if(T[g])s+=cost[b][M[g]][l][T[g]];best=max(best,ceildiv(s,8));}return best;}
int main(int argc,char**argv){string file=argv[1];ifstream in(file);ofstream out(file+".layer");int n=stoi(file.substr(5,2));int lastA=-1;initW(); // input has varying m, process precomputation for max a=n, cap a=n safe (actual counts<=a)
 init(n);ll total=0,passed=0,rej[6]{};Row r;while(in>>r.mode>>r.U>>r.V>>r.c>>r.d>>r.n>>r.m>>r.score){for(int &x:r.B)in>>x;for(int &x:r.A)in>>x;++total;int a=r.n-r.m,m=r.m,R=(r.n-1)/2,M[4]{},Bu[4]{},T[4]{},deg[4]{},AAm[4]{},mix[4][4]{};vector<Bcat>B;
 for(int x=0;x<16;++x)if(r.B[x]){M[x/4]+=r.B[x];Bu[x%4]+=r.B[x];B.push_back({x%4,x/4,r.B[x]});}for(int u=0;u<4;++u)for(int w=0;w<4;++w){deg[u]+=M[w]*H(u,w,r.mode);int g=F(u,w,r.mode);AAm[g]+=r.A[u]*r.A[w];mix[u][g]+=r.A[w];T[g]+=Bu[u]*r.A[w];}
 int LAA2=0;for(int g=0;g<4;++g)if(AAm[g]){int q=AAm[g]/M[g],rem=AAm[g]%M[g];LAA2+=(M[g]-rem)*W[a][q]+rem*W[a][q+1];}int LAA=ceildiv(LAA2,2),budget=R*C2(a)-LAA;
 if(budget<0){++rej[0];continue;}
 int P=0;for(int i=0;i<(int)B.size();++i){P+=C2(B[i].k)*(R-m);for(int j=0;j<i;++j)P+=B[i].k*B[j].k*(R-m+abs(deg[B[i].v]-deg[B[j].v]));}
 if(P<0){++rej[1];continue;}
 int minRow=0;for(auto b:B)for(int g=0;g<4;++g)if(mix[b.u][g])minRow+=b.k*balC2(mix[b.u][g],M[g]);if(minRow>budget){++rej[2];continue;}
 int L=layer2(m,T,M,P);if(L>budget){++rej[3];continue;}
 // Exact lower for each subset of categories, then strongest disjoint partition.
 int k=B.size(),all=(1<<k)-1;int dp[256]{},low[256]{},count[256]{},PP[256]{},TT[256][4]{};bool ok=true;
 for(int mask=1;mask<=all;++mask){int b=__builtin_ctz((unsigned)mask),p=mask^(1<<b);auto x=B[b];count[mask]=count[p]+x.k;int P1=PP[p]+C2(x.k)*(R-m);for(int j=0;j<k;++j)if(p>>j&1)P1+=x.k*B[j].k*(R-m+abs(deg[x.v]-deg[B[j].v]));PP[mask]=P1;if(P1<0){ok=false;break;}for(int g=0;g<4;++g)TT[mask][g]=TT[p][g]+x.k*mix[x.u][g];low[mask]=layer(count[mask],TT[mask],M,P1);dp[mask]=low[mask];for(int sub=(mask-1)&mask;sub;sub=(sub-1)&mask)if(sub>>b&1)dp[mask]=max(dp[mask],dp[sub]+dp[mask^sub]);if(dp[mask]>budget){ok=false;break;}}
 if(!ok||dp[all]>budget){++rej[4];continue;}
 ++passed;out<<r.mode<<' '<<r.U<<' '<<r.V<<' '<<r.c<<' '<<r.d<<' '<<r.n<<' '<<r.m<<' '<<r.score<<' ';for(int x:r.B)out<<x<<' ';for(int x:r.A)out<<x<<' ';out<<budget<<' '<<dp[all]<<'\n';
 }
 cerr<<file<<" TOTAL "<<total<<" PASS "<<passed<<" rejections ";for(ll x:rej)cerr<<x<<' ';cerr<<'\n';
}

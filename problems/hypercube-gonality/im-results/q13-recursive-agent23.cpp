// Q13 necessary-profile certificate, Agent 23. C++20, exact integer arithmetic.
// This stage is a partial result. The surviving profiles are not counterexamples.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
#include <map>
#include <queue>
#include <functional>
#include <bitset>
using namespace std;
using I=int64_t;
constexpr int MAXN=16, INF=100000000, n=13,m=12,N=1<<n,d=N/2-1;
using Face=array<int,MAXN+1>;
int gradecap[MAXN+1], t,H,linkH,cap[MAXN+1],C[MAXN+1][MAXN+1];
int bin(int a,int b){return a>=0&&a<=MAXN&&b>=0&&b<=a?C[a][b]:0;}
int kk(int i,int q,int j){if(!q)return 0;if(!j)return q;if(j>i)return 0;if(j==i)return 1;int a=n;while(bin(a,i)>q)--a;return bin(a,i-j)+kk(i-1,q-bin(a,i),j);}
vector<int> need[MAXN+1],lo[MAXN+1],up[MAXN+1][MAXN+1];
int hi(int i,int a,int dim){return min((dim-i+1)*a/i,int(upper_bound(lo[i].begin(),lo[i].end(),a)-lo[i].begin())-1);}
void edge_bounds(){vector<int>E={0,0},F={-1,0};for(int k=1;k<=n;k++){int half=1<<(k-1);vector<int>G(2*half+1),J(2*half+1,-1);for(int s=1;s<=2*half;s++)G[s]=G[s-1]+__builtin_popcount(s-1);for(int a=0;a<=half;a++)for(int b=0;b<=a;b++)assert(E[a]+E[b]+b<=G[a+b]);for(int v=1;v<=half;v++)if(F[v]>=0)for(int u=1;u<=v;u++)J[v+u]=max(J[v+u],min(G[v+u],F[v]+E[u]+u));E.swap(G);F.swap(J);}int small=0;for(int s=0;s<=N/2;s++)if(n*s-2*E[s]<=d)small=s;assert(3*small<N);t=0;for(int s=0;s<=small;s++)if(F[s]>=0&&n*s-2*F[s]<=d)t=s;H=0;while((1<<(H+1))<=t)++H;linkH=H-1;cout<<"n="<<n<<" small="<<small<<" t="<<t<<" H="<<H<<endl;}
using Mat=vector<vector<int>>;Mat tail[MAXN+2];
void capacities(){tail[H+1]=Mat(bin(n,H)+1,vector<int>(t+1,0));for(int i=H;i>=2;i--){int A=bin(n,i-1),B=bin(n,i);tail[i]=Mat(A+1,vector<int>(t+1,INF));vector<int>pref(B+1,INF);for(int q=0;q<=t;q++){int best=INF;for(int b=0;b<=min(B,q);b++){best=min(best,(n-2*i)*b+tail[i+1][b][q-b]);pref[b]=best;}for(int a=0;a<=A;a++)tail[i][a][q]=pref[min(q,hi(i,a,n))];}}Mat pre(bin(n,1)+1,vector<int>(t+1,INF));pre[n][n+1]=n+n*(n-2);cap[0]=1;cap[1]=n+1;gradecap[0]=1;gradecap[1]=n;for(int i=2;i<=H;i++){int A=bin(n,i-1),B=bin(n,i);for(int q=0;q<=t;q++)for(int a=A-1;a>=0;a--)pre[a][q]=min(pre[a][q],pre[a+1][q]);Mat nex(B+1,vector<int>(t+1,INF));for(int b=0;b<=B;b++){int a=max(lo[i][b],(i*b+n-i)/(n-i+1));if(a>A)continue;for(int q=b;q<=t;q++)if(pre[a][q-b]<INF){int val=pre[a][q-b]+(n-2*i)*b;nex[b][q]=val;if(val+tail[i+1][b][t-q]<=d){cap[i]=max(cap[i],q);gradecap[i]=max(gradecap[i],b);}}}pre.swap(nex);}for(int i=H+1;i<=n;i++)cap[i]=cap[H];cout<<"cap:";for(int i=0;i<=n;i++)cout<<' '<<cap[i];cout<<endl;cout<<"gradecap:";for(int i=0;i<=n;i++)cout<<' '<<gradecap[i];cout<<endl;}
I scale=1,M[MAXN+1];
void constants(int num=6,int den=1){scale=den;for(int j=2;j<n;j++)scale*=j/2+1;for(int j=1;j<n;j+=2)if(j+1<n){int a=bin(n,j)/(j+1),b=bin(n,j+1)/(j+2);for(int x=0;x<=a;x++){int y=(bin(n,j+1)-kk(n-j,(j+1)*x,1))/(j+2);assert(x*b+y*a<=a*b);}}fill(M,M+MAXN+1,0);for(int j=1;j<n;j++){I cur=scale,tot=scale;for(int k=j;k<n;k++){if(k>j){assert(cur*(n-k)%(k/2+1)==0);cur=cur*(n-k)/(k/2+1);tot+=cur;}if(j==1){assert(tot%den==0);M[k]=max(M[k],I(num)*(tot/den));}else M[k]=max(M[k],I(bin(n,j)/(j+1))*tot);}}cout<<"M/"<<scale<<":";for(int k=1;k<n;k++)cout<<' '<<M[k];cout<<endl;}
int excess(const Face& l){int a=0,res=0, suffix=0;for(int z=0;z<=n;z++)suffix+=max(0,l[z]-gradecap[z]);res=suffix;for(int z=0;z<=n;z++){a+=l[z];suffix-=max(0,l[z]-gradecap[z]);res=max(res,max(0,a-cap[z])+suffix);}return res;}
#include "q13-recursive-shadow-agent23.hpp"
vector<int> active_up[MAXN+1][MAXN+1][MAXN+1];
map<array<int,4>,Face> two;
bool use_two=false,invalid=false;
int maxq[MAXN+1][MAXN+1],maxl[MAXN+1][MAXN+1];
vector<Face> pending; long long hist[700]={}, minex[700];
I cheapfit=0, all=0,active_fit=0,two_fit=0,two_fail=0,final_fail=0;
int active_A(const Face&f,int j,int z){int a=f[1],res=0;if(z<0||z>m)return 0;for(int e=0;e<=min({m-a,z,j});e++){int zz=z-e,h=j-e,i=zz-h;if(zz>a)continue;int v=i<=0?bin(a,zz):active_up[a][h][i][f[i]];if(use_two&&i>=2&&f[i]>0&&f[i]<=QMAX&&f[i-1]<=LMAX){int vv=sh[a][i].get(f[i],f[i-1],zz);if(vv==SINF){invalid=true;return 0;}v=max(v,vv);}res+=bin(m-a,e)*v;}return res;}
Face active_L(const Face& f,int k){Face out{};for(int z=0;z<=n;z++)out[z]=active_A(f,k+1,z)+active_A(f,k,z-1);if(invalid)return out;for(int z=n;z>=2;z--)out[z-1]=max(out[z-1],need[z][out[z]]);return out;}
int dual(const Face& l,const Face& l0,int la,int mu,int den){
  int v=la*d+mu*cap[n],sum=0;for(int z=0;z<=n;z++){sum+=l[z];int c=la*(n-2*z)+mu;int a=l0[z],b=gradecap[z],x=min(b,max(a,l[z])); if(c<0)x=b;else if(c>den)x=a;v+=den*min(x,l[z])-c*x;}return sum-v/den;
}
int joint2(const Face& l,const Face& L,const Face& l0,int a1,int a2,int la,int mu,int den){
 const int NEG=-1000000000;array<int,400> a{},b{};int prev=n;a.fill(NEG);a[n]=den*(a1*(min(l[0],1)+min(l[1],n))+a2*(min(L[0],1)+min(L[1],n)))-la*(n+n*(n-2))-mu*(n+1);
 for(int i=2;i<=H;i++){
  for(int j=prev-1;j>=0;j--)a[j]=max(a[j],a[j+1]);
  int top=gradecap[i];assert(top<400);b.fill(NEG);
  for(int q=l0[i];q<=top;q++){int j=need[i][q];if(j>prev||a[j]==NEG)continue;b[q]=a[j]+den*(a1*min(q,l[i])+a2*min(q,L[i]))-(la*(n-2*i)+mu)*q;}
  a.swap(b);prev=top;
 }
 int v=*max_element(a.begin(),a.begin()+prev+1);if(v==NEG)return INF;v+=la*d+mu*cap[n];if(v<0)return INF;return a1*accumulate(l.begin(),l.end(),0)+a2*accumulate(L.begin(),L.end(),0)-v/den;
}
int joint(const Face& l,const Face& l0,int la,int mu,int den){return joint2(l,l,l0,1,0,la,mu,den);}
I singlefail=0;
bool multiradius(const Face&f,const Face& l0,int r){
 for(int k=1;k<n;k++)for(int j=k+1;j<n;j++){
  if(M[j]*r>I(N)*scale)break;
  Face l=active_L(f,k),L=active_L(f,j);int max1=(M[k]*r-1)/scale,max2=(M[j]*r-1)/scale;
  for(auto [a,b]:vector<pair<int,int>>{{1,1},{1,2},{2,1},{1,3},{3,1},{2,3},{3,2}})
   for(int la:{0,1,2,3,4,6,8,12,16,24,32,48,64})for(int mu:{0,4,8,12,16,24,32,48,64,96,128}){
    if(joint2(l,L,l0,a,b,la,mu,16)>a*max1+b*max2)return true;
   }
 }
 return false;
}
I dualfail=0;
bool shell_closes(const Face&f,int r){Face l0=active_L(f,0);for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;Face l=active_L(f,k);if(invalid)return true;if(I(excess(l))*scale>=M[k]*r)return true;
  for(int la:{0,1,2,3,4,6,8,12,16,24,32})for(int mu:{0,2,4,6,8,12,16,24,32,48,64})if(I(dual(l,l0,la,mu,16))*scale>=M[k]*r)return true;
}++dualfail;
for(int k=1;k<n;k++){if(M[k]*r>I(N)*scale)break;Face l=active_L(f,k);
 for(int la:{0,1,2,3,4,6,8,12,16,24,32})for(int mu:{0,2,4,6,8,12,16,24,32,48,64})if(I(joint(l,l0,la,mu,16))*scale>=M[k]*r)return true;}
++singlefail;return multiradius(f,l0,r);}
int minnum=100,minr=1;Face minf{};
void first(const Face&f,int r){++all;invalid=false;Face l0=active_L(f,0);if(invalid)return;int sz=accumulate(l0.begin(),l0.end(),0);if(excess(l0)>0)return;++active_fit;
int cut=0,rem=cap[n]-sz;for(int i=0;i<=n;i++){if(l0[i]>gradecap[i])return;cut+=(n-2*i)*l0[i];}
for(int i=H;i>n/2;i--){int add=min(rem,gradecap[i]-l0[i]);cut+=(n-2*i)*add;rem-=add;}
if(cut>d)return;++cheapfit;
assert(67*sz>=299*r);
if(I(sz)*minr<I(minnum)*r){minnum=sz;minr=r;minf=f;}if(shell_closes(f,r))return;pending.push_back(f);++hist[r]; int ex=excess(active_L(f,1)); minex[r]=min(minex[r],(long long)ex);int a=f[1];for(int i=2;i<=linkH;i++)if(f[i]){maxq[a][i]=max(maxq[a][i],f[i]);maxl[a][i]=max(maxl[a][i],f[i-1]);}}
void enumerate(Face& f,int i,int r){if(i>linkH||f[i-1]==0){for(int j=i;j<=linkH;j++)f[j]=0;first(f,r);return;}int upper=min({bin(m,i),hi(i,f[i-1],m),cap[n]/2-r});if(i>=2)upper=min(upper,bin(f[1],i));for(int z=0;z<=upper;z++){f[i]=z;bool ok=true;int p=1;for(int j=1;j<=i+1;j++){p+=up[1][j-1][f[j-1]]+f[j-1];if(p>cap[j]){ok=false;break;}}if(ok)enumerate(f,i+1,r+z);}}
void verify_halved(){
 vector<int> F={0,0},E={0,0};
 for(int k=1;k<=12;k++){int half=1<<(k-1);vector<int> J(2*half+1),G(2*half+1);for(int s=1;s<=2*half;s++)G[s]=G[s-1]+__builtin_popcount(unsigned(s-1));for(int a=0;a<=half;a++)for(int b=0;b<=a;b++){assert(E[a]+E[b]+b<=G[a+b]);J[a+b]=max(J[a+b],F[a]+F[b]+b+min((k-1)*b,E[a]+E[b]));}F.swap(J);E.swap(G);}
 int pmax=(4097*67-299)/(299-67);assert(pmax==1181);
 for(int s=1;s<=pmax;s++)assert(2*F[s]<=57*s);
 for(int k=0;k<=6;k++){int y=bin(13-2*k,2)/3;assert(355*k*26+2106*y<=2106*26+(k<2?0:8*26*(2*k*(k-1)-57)));}
}
int main(){fill(minex,minex+700,1000000000);for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];edge_bounds();for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}for(int i=1;i<=n;i++){need[i].resize(bin(n,i)+1);for(int b=0;b<=bin(n,i);b++)need[i][b]=max(kk(i,b,1),(i*b+n-i)/(n-i+1));}capacities();constants(2106,355);for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);}for(int a=0;a<=m;a++)for(int k=0;k<=a;k++)for(int i=1;i<=a-k;i++){active_up[a][k][i].resize(bin(a,i)+1);for(int q=0;q<=bin(a,i);q++)active_up[a][k][i][q]=kk(a-i,q,k);}init_shadows();use_two=true;Face f{};f[0]=1;enumerate(f,1,1);verify_halved();cout<<"all="<<all<<" active_fit="<<active_fit<<" cheapfit="<<cheapfit<<" dualfail="<<dualfail<<" singlefail="<<singlefail<<" active_fail="<<accumulate(hist,hist+700,0LL)<<" min density="<<minnum<<"/"<<minr<<" f=";for(int i:minf)cout<<i<<' ';cout<<endl;assert(all==16889943&&active_fit==3591913&&cheapfit==1904798&&dualfail==19477&&singlefail==3990&&pending.size()==3850);for(int r=1;r<700;r++)if(hist[r])cout<<r<<' '<<hist[r]<<' '<<minex[r]<<endl;for(auto&f:pending){cout<<"res";for(int i=0;i<=linkH;i++)cout<<' '<<f[i];cout<<endl;}return 0;}

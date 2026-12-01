// Exact coefficient-flow profile relaxation for a maximum-clique exterior of clique number at most 3.
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <fstream>
#include <numeric>
#include <vector>
using namespace std;using I=long long;using A=array<int,20>;
int n=17,r=8,m=9,C[20][20],T2[20],T3[20],KK[200],goodman[200];
int maxe,maxt;A P,R,D,B,T,tailD;I profiles=0,pairs=0,steps=0,passed=0,kept=0;bool first=false;
int bin(int a,int b){return a>=b&&b>=0?C[a][b]:0;}
struct Deg{A p{},kt{};int total=0,tri=0;int cap2[20][20]{},cap3[20][20]{};};vector<Deg> all;
void init(){for(int i=0;i<20;i++){C[i][0]=C[i][i]=1;for(int j=1;j<i;j++)C[i][j]=C[i-1][j-1]+C[i-1][j];}for(int k=0;k<=m;k++){int a=k/3,b=(k+1)/3,c=(k+2)/3;T2[k]=a*b+a*c+b*c;T3[k]=a*b*c;}maxe=T2[m];maxt=T3[m];for(int e=0;e<=bin(m,2);e++){int a=1;while(bin(a+1,2)<=e)a++;KK[e]=bin(a,3)+bin(e-bin(a,2),2);int q=2*e/m,z=2*e%m;goodman[e]=max(0,((m-z)*q*q+z*(q+1)*(q+1)-m*e+2)/3);}}
void degrees(int d,int rem,Deg&x){if(d==r-1){x.p[d]=rem;vector<int>v;for(int i=0;i<r;i++)for(int j=0;j<x.p[i];j++)v.push_back(i);assert((int)v.size()==m);x.total=accumulate(v.begin(),v.end(),0);x.tri=0;for(int i:v)x.tri+=bin(i,2);int t=0;for(int i=r-1;i>=0;i--)x.kt[i]=t+=x.p[i];
 for(int l=0;l<=r-2;l++)for(int u=l;u<=r-2;u++)x.cap2[l][u]=0;
 for(int l=0;l<=r-3;l++)for(int u=l;u<=r-3;u++)x.cap3[l][u]=0;
 for(int i=0;i<m;i++)for(int j=i+1;j<m;j++){int lo=max(0,v[i]+v[j]-r),hi=min({v[i],v[j],r-2});for(int l=0;l<=r-2;l++)for(int u=l;u<=r-2;u++)x.cap2[l][u]+=lo<=u&&hi>=l&&lo<=hi;
 for(int k=j+1;k<m;k++){int lo=max(0,v[i]+v[j]+v[k]-2*r),hi=min({v[i],v[j],v[k],r-3});for(int l=0;l<=r-3;l++)for(int u=l;u<=r-3;u++)x.cap3[l][u]+=lo<=u&&hi>=l&&lo<=hi;}}
 all.push_back(x);x.p[d]=0;return;}for(int a=0;a<=rem;a++){x.p[d]=a;degrees(d+1,rem-a,x);}x.p[d]=0;}
const Deg* X;int edgecount;
bool leaf(){int q=0,t=0;for(int d=0;d<=r-2;d++)q+=B[d];for(int d=0;d<=r-3;d++)t+=T[d];assert(q==edgecount);if(t==0||t<goodman[q])return false;
 for(int l=0;l<=r-2;l++){int ct=0;for(int u=l;u<=r-2;u++){ct+=B[u];if(ct>X->cap2[l][u])return false;}}
 for(int l=0;l<=r-3;l++){int ct=0;for(int u=l;u<=r-3;u++){ct+=T[u];if(ct>X->cap3[l][u])return false;}}
 // For every core-subset size k, sum over all k-core sets U of the clique
 // counts in F[N(U)]; each (s+1)-clique has s+1 distinct s-faces.
 for(int k=0;k<=r-2;k++){I v=0,e=0,t=0;for(int d=k;d<r;d++)v+=I(X->p[d])*bin(d,k);for(int d=k;d<=r-2;d++)e+=I(B[d])*bin(d,k);for(int d=k;d<=r-3;d++)t+=I(T[d])*bin(d,k);if(2*e>(m-1)*v||3*t>(m-2)*e)return false;}
 ++passed;cout<<"PROFILE ";for(int k=0;k<=r;k++)cout<<P[k]<<' ';cout<<" p=";for(int d=0;d<r;d++)cout<<X->p[d]<<',';cout<<" q=";for(int d=0;d<=r-2;d++)cout<<B[d]<<',';cout<<" t=";for(int d=0;d<=r-3;d++)cout<<T[d]<<',';cout<<'\n';return true;}
// Descend t=d+1: q_d = D_d + T_d - T_(d-1). The already chosen
// higher T's determine T_d; choose T_(d-1). This simultaneously fixes
// the edge tail q_{>=d}. Use exact shadow capacities at every level.
bool dfs(int d,int tritail,int Tcur){++steps;if(d==0){B[0]=D[0]+Tcur;if(B[0]<0)return false;return leaf();}int maxT=min({maxt-tritail,tailD[d],D[d]+Tcur,X->cap3[d-1][d-1]});int minT=max(0,tailD[d]-T2[X->kt[d]]);bool found=false;for(int v=minT;v<=maxT;v++){int qtail=tailD[d]-v;if(qtail<0||qtail>maxe)continue;int vertices=X->kt[d];if(tritail>T3[vertices]||tritail>KK[qtail]||3*tritail>max(0,vertices-2)*qtail)continue;int qd=D[d]+Tcur-v;if(qd<0||qd>X->cap2[d][d])continue;B[d]=qd;T[d-1]=v;int tt=tritail+v;if(tt>T3[X->kt[d-1]])continue;if(d==1){if(tt<goodman[edgecount]||tt>KK[edgecount]||tt==0)continue;}if(dfs(d-1,tt,v)){found=true;if(first)return true;}}return found;}
void process(){++profiles;for(int k=0;k<r;k++){R[k]=0;for(int j=k;j<r;j++)R[k]+=(P[j+1]-bin(r,j+1))*bin(j,k)*(((j-k)&1)?-1:1);}assert(accumulate(R.begin(),R.begin()+r,0)==m);
 for(auto&x:all){edgecount=P[2]-bin(r,2)-x.total;if(edgecount<3||edgecount>maxe)continue;int diff=P[3]-bin(r,3)-x.tri;if(diff<1)continue; // at least one exterior triangle
 int maxqmom=0;for(int k=1;k<=r-2;k++)maxqmom+=min(edgecount,T2[x.kt[k]]);if(diff>maxqmom+min(maxt,KK[edgecount]))continue;
 int v=0;for(int k=r-1;k>=1;k--){v+=R[k]-x.p[k];D[k-1]=v;}assert(v==x.p[0]-R[0]);v=0;for(int k=r-2;k>=0;k--)tailD[k]=(v+=D[k]);assert(v==edgecount);bool ok=true;for(int k=0;k<=r-2;k++)if(tailD[k]<0)ok=false;if(!ok)continue;++pairs;X=&x;I before=passed;dfs(r-2,0,0);if(passed>before)++kept;
 }
}
int main(int argc,char**argv){r=atoi(argv[1]);m=n-r;assert(r>=3&&r<=12);init();Deg x;degrees(0,m,x);cerr<<"degree profiles="<<all.size()<<endl;ifstream in(argv[2]);while(in>>P[0]){for(int j=1;j<=r;j++)in>>P[j];process();if(profiles%100==0)cerr<<"P="<<profiles<<" pairs="<<pairs<<" steps="<<steps<<" pass="<<passed<<endl;}cerr<<"DONE P="<<profiles<<" pairs="<<pairs<<" steps="<<steps<<" pass="<<passed<<" distinct_P_p="<<kept<<endl;}

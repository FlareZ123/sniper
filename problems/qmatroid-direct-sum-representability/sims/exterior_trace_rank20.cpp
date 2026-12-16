// Exact arithmetic checks of exterior trace-rank theorem over q=2,3,5.
// g++ -O3 -std=c++17 exterior_trace_rank20.cpp -o exterior && ./exterior
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using ll=long long;
struct Field{
 int q,Q,n,mod[3];vector<vector<int>> ad,mu;vector<int> neg,iv,f,f2,N,tr,P;
 Field(int q):q(q),Q(q*q*q),n(q*q+q+1),ad(Q,vector<int>(Q)),mu(ad),neg(Q),iv(Q),f(Q),f2(Q),N(Q),tr(Q){
  bool ok=false;for(int a=0;a<q&&!ok;a++)for(int b=0;b<q&&!ok;b++)for(int c=0;c<q&&!ok;c++){ok=true;for(int x=0;x<q;x++)if((x*x*x+a*x*x+b*x+c)%q==0)ok=false;if(ok){mod[2]=a;mod[1]=b;mod[0]=c;}}assert(ok);
  for(int x=0;x<Q;x++)for(int y=0;y<Q;y++){int a[3]={x%q,x/q%q,x/q/q},b[3]={y%q,y/q%q,y/q/q},z[5]={};ad[x][y]=(a[0]+b[0])%q+q*((a[1]+b[1])%q)+q*q*((a[2]+b[2])%q);for(int i=0;i<3;i++)for(int j=0;j<3;j++)z[i+j]+=a[i]*b[j];for(int i=4;i>=3;i--)for(int j=0;j<3;j++)z[i-3+j]-=z[i]*mod[j];for(int i=0;i<3;i++)z[i]=(z[i]%q+q)%q;mu[x][y]=z[0]+q*z[1]+q*q*z[2];}
  for(int x=0;x<Q;x++)neg[x]=mu[q-1][x];
  for(int x=0;x<Q;x++){if(x){iv[x]=pow(x,Q-2);assert(mu[x][iv[x]]==1);}f[x]=pow(x,q);f2[x]=pow(x,q*q);N[x]=pow(x,n);tr[x]=ad[ad[x][f[x]]][f2[x]];assert(N[x]<q&&tr[x]<q);if(x){int y=x;for(int s=2;s<q;s++)y=min(y,mu[s][x]);if(x==y)P.push_back(x);}}assert(int(P.size())==n);
 }
 int pow(int x,int a)const{int r=1;while(a){if(a&1)r=mu[r][x];x=mu[x][x];a/=2;}return r;}
 int m(int a,int b)const{return mu[a][b];}
 int a(int a,int b)const{return ad[a][b];}
 int sub(int a,int b)const{return ad[a][neg[b]];}
 int div(int a,int b)const{assert(b);return mu[a][iv[b]];}
 int s2(int x)const{return a(a(m(x,f[x]),m(f[x],f2[x])),m(f2[x],x));}
 struct Mat{int a,b,c,d;};
 Mat inv(Mat b)const{int e=sub(m(b.a,b.d),m(b.b,b.c));assert(e);return {div(b.d,e),div(neg[b.b],e),div(neg[b.c],e),div(b.a,e)};}
 int rank(array<int,9> A)const{int r=0;for(int j=0;j<3;j++){int i=r;while(i<3&&!A[3*i+j])i++;if(i==3)continue;for(int k=j;k<3;k++)swap(A[3*r+k],A[3*i+k]);int v=iv[A[3*r+j]];for(int h=r+1;h<3;h++){int t=m(A[3*h+j],v);for(int k=j;k<3;k++)A[3*h+k]=sub(A[3*h+k],m(t,A[3*r+k]));}r++;}return r;}
 int traceRank(Mat B,int e)const{
  // Literal bilinear evaluation on F-basis, not the split-coordinate formula.
  int x[3]={1,q,q*q};array<int,9>C{};for(int i=0;i<3;i++)for(int j=0;j<3;j++){
   int y=x[j],v=x[i],h=a(a(m(B.a,m(v,y)),m(B.b,m(v,f[y]))),a(m(B.c,m(f[v],y)),m(B.d,m(f[v],f[y]))));C[3*i+j]=tr[m(e,h)];}
  return rank(C);
 }
 bool rankoneNorm(Mat B)const{return B.b&&B.c&&N[B.b]==N[B.c]&&sub(a(a(N[div(B.a,B.b)],N[div(B.d,B.c)]),tr[div(m(B.a,B.d),m(B.b,B.c))]),1)==0;}
 bool rankonePoint(Mat B,int e)const{if(!B.b||!B.c||N[B.b]!=N[B.c])return false;int g=div(m(f2[B.c],B.c),f[B.b]),z=iv[e];return sub(a(m(f2[B.d],z),m(B.a,f2[z])),m(g,f[z]))==0;}
};
ll numMat(int q,int r){ll Q=q*q*q,num=1,den=1,z=1,R=1;for(int i=0;i<r;i++)R*=q;for(int i=0;i<r;i++){num*=(Q-z)*(Q-z);den*=R-z;z*=q;}assert(num%den==0);return num/den;}
void run(int q){Field F(q);using Mat=Field::Mat;int Q=F.Q,n=F.n;ll count[4]={},all=0,r1total=0,r0total=0;int fixed=1;for(int e:F.P)if(!F.tr[e]){fixed=e;break;}assert(!F.tr[fixed]);
 for(int c0=0;c0<=Q;c0++){int a=c0<Q?1:0,c=c0<Q?c0:1;for(int b=0;b<Q;b++)for(int d=0;d<Q;d++){Mat B{a,b,c,d};if(F.m(a,d)==F.m(b,c))continue;all++;int r=F.traceRank(B,fixed);count[r]++;assert((r==1)==F.rankonePoint(B,fixed));if(r==0)assert(!b&&!c);
  bool p=F.rankoneNorm(B);int roots=0;if(b&&c&&F.N[b]==F.N[c]){for(int e:F.P)if(F.rankonePoint(B,e)){roots++;assert(F.traceRank(B,e)==1);}assert(roots==p);r1total+=roots;}
  if(!b&&!c){int zeros=0;for(int e:F.P)zeros+=F.traceRank(B,e)==0;assert(zeros==(F.N[a]==F.neg[F.N[d]]));r0total+=zeros;}
  // Every projective parameter checked by literal rank at the smaller fields.
  if(q<=3)for(int e:F.P)assert((F.traceRank(B,e)==1)==F.rankonePoint(B,e));
 }}
 assert(all==ll(Q)*(Q*Q-1));ll h=Q+1-n;ll sing[4]={1,ll(n)*n*(q*q-1),ll(n)*n*(Q-q*q)+2*ll(n)*h*(Q-1),h*h*(Q-1)};for(int r=0;r<4;r++)assert(count[r]*(Q-1)==Q*numMat(q,r)-sing[r]);assert(r1total==ll(n)*n*(Q-q-1)&&r0total==n);
 cout<<"q="<<q<<" all="<<all<<" fixed-ranks="<<count[0]<<","<<count[1]<<","<<count[2]<<","<<count[3]<<" rank1-any="<<r1total<<" rank0-any="<<r0total<<" reject="<<(q+1)*count[1]+r0total<<endl;
 ll profile[3]={},fixedker[3]={},u0=0;auto check=[&](int u,int v,int w){int p=F.m(v,w),delta=F.sub(F.m(u,F.f[u]),p);if(!delta)return;int dd=F.sub(F.a(F.a(F.N[u],F.N[v]),F.N[w]),F.tr[F.m(u,F.f[p])]);if(dd)return;Mat B=F.inv({u,v,w,F.f[u]});int n2=0,n3=0,j=0;for(int e:F.P){int r=F.traceRank(B,e);assert(r==2||r==3);bool line=!F.tr[e];if(u){assert(u==1);bool conic=!F.s2(F.div(e,delta));assert((r==2)==(line||conic));j+=line&&conic;}else assert(r==2);n2+=r==2;n3+=r==3;}if(u){assert(j<=2&&n2==2*(q+1)-j&&n2+n3==n);profile[j]++;if(!F.a(F.a(1,v),F.f2[w]))fixedker[j]++;}else u0++;};
 for(int w=1;w<Q;w++)check(0,1,w);for(int v=0;v<Q;v++)for(int w=0;w<Q;w++)check(1,v,w);assert(u0==n);ll total=u0;for(int j=0;j<3;j++){total+=profile[j];assert(profile[j]==n*fixedker[j]);}assert(total==ll(n)*(Q-q));assert(fixedker[0]==ll(q)*q*(q-1)/2&&fixedker[1]==q*q-1&&fixedker[2]==ll(q)*(q-2)*(q+1)/2);
 cout<<"q="<<q<<" special u0="<<u0<<" u1-intersection0,1,2="<<profile[0]<<","<<profile[1]<<","<<profile[2]<<" fixed-kernel="<<fixedker[0]<<","<<fixedker[1]<<","<<fixedker[2]<<" total="<<total<<endl;
}
int main(){for(int q:{2,3,5})run(q);cout<<"PASS"<<endl;}

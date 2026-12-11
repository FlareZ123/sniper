#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std; using V=vector<int>;
struct FF{
 static constexpr int p=5,n=8,Q=390625,M=Q-1;
 array<int,8> c{3,0,1,3,3,1,2,4};array<int,9> pows;V ex,lg;vector<array<unsigned char,8>> dig;
 FF(){pows[0]=1;for(int i=1;i<=n;i++)pows[i]=pows[i-1]*p;assert(pows[n]==Q);dig.resize(Q);for(int a=0;a<Q;a++){int t=a;for(int j=0;j<n;j++){dig[a][j]=t%5;t/=5;}}lg.assign(Q,-1);ex.resize(M);int x=1;for(int j=0;j<M;j++){assert(x&&lg[x]==-1);ex[j]=x;lg[x]=j;x=times_g(x);}assert(x==1);}
 int add(int a,int b){int z=0;for(int i=0;i<n;i++)z+=((dig[a][i]+dig[b][i])%p)*pows[i];return z;}
 int times_g(int a){int v=a/pows[n-1];int z=0;for(int i=0;i<n;i++){int t=(i?dig[a][i-1]:0)-v*c[i];z+=((t%p+p)%p)*pows[i];}return z;}
 int prod(int a,int b){return a&&b?ex[(lg[a]+lg[b])%M]:0;}
};
constexpr int N=313,S=97656,D=312;
const int inv[5]={0,1,3,2,4};
int main(){FF F;int start=0,end=428;
 V Z;int c=130;for(int j=0;j<N;j++){int t=0,e=c+D*j;for(int k=0;k<8;k++){t=F.add(t,F.ex[e]);e=(1LL*e*5)%F.M;}if(!t)Z.push_back(j);}
 assert(Z.size()==45);cout<<"Z size "<<Z.size()<<endl;
 auto norm=[&](int a){int t=a-a%5;assert(t);int k=1;while(!F.dig[t][k])k++;return F.prod(t,inv[F.dig[t][k]])/5;};
 vector<char> seen(F.Q/5);V reps;
 for(int a=5;a<F.Q;a+=5)if(norm(a)==a/5&&!seen[a/5]){reps.push_back(a);int b=a;for(int f=0;f<8;f++){
   seen[norm(b)]=1;
   for(int j=1;j<5;j++){int v=F.add(1,F.prod(j,b));int iv=F.ex[(F.M-F.lg[v])%F.M];seen[norm(iv)]=1;}
   int iv=F.ex[(F.M-F.lg[b])%F.M];seen[norm(iv)]=1;
   b=F.ex[(1LL*F.lg[b]*5)%F.M];
  }}
 assert(reps.size()==428);cout<<"line orbits "<<reps.size()<<endl;
 // Precompute the 990 pair and 14190 triple normalized differences for each multiplier.
 vector<V> pairdiff(N), tripdiff(N);
 for(int t=1;t<N;t++){
  auto &P=pairdiff[t];auto &T=tripdiff[t];
  for(int i=0;i<45;i++)for(int j=i+1;j<45;j++){int d=(t*(Z[j]-Z[i]))%N;P.push_back(d);for(int k=j+1;k<45;k++){int e=(t*(Z[k]-Z[i]))%N;T.push_back(d*N+e);}}
 }
 int pow5[7]={1,5,25,125,625,3125,15625};
 int failures=0,overall=93750,bada=0,badt=0;int pairid[45][45];int pid=0;for(int i=0;i<45;i++)for(int j=i+1;j<45;j++)pairid[i][j]=pid++;assert(pid==990);
 for(int ri=start;ri<min(end,(int)reps.size());ri++){
  int a=reps[ri];V Alines{1,a};for(int j=1;j<5;j++)Alines.push_back(F.add(1,F.prod(j,a)));
  V Alog;for(int x:Alines)Alog.push_back(F.lg[x]%S);
  array<unsigned char,N> pr{};vector<unsigned char> wt(N*N,0);
  for(int d=1;d<N;d++){
   int z=F.ex[D*d], za=F.prod(z,a);int gen[4]={1,a,z,za};
   // Select independent generators, exact row elimination.
   int A[4][8],row=0;V base;for(int j=0;j<4;j++)for(int k=0;k<8;k++)A[j][k]=F.dig[gen[j]][k];
   for(int k=0;k<8&&row<4;k++){int r=row;while(r<4&&!A[r][k])r++;if(r==4)continue;for(int l=0;l<8;l++)swap(A[row][l],A[r][l]);swap(gen[row],gen[r]);base.push_back(gen[row]);int x=inv[A[row][k]];for(int l=k;l<8;l++)A[row][l]=A[row][l]*x%5;for(int h=row+1;h<4;h++)if(A[h][k]){int c=A[h][k];for(int l=k;l<8;l++)A[h][l]=(A[h][l]+20-c*A[row][l])%5;}row++;}
   assert(row==3||row==4||row==2);pr[d]=row;
   // List all projective points in the span by first nonzero coefficient 1.
   array<int,N> cnt{};
   V U{0};for(int x:base){int len=U.size();for(int k=1;k<5;k++){int y=F.prod(x,k);for(int j=0;j<len;j++)U.push_back(F.add(U[j],y));}}
   assert((int)U.size()==pow5[row]);
   for(int k=1;k<(int)U.size();k++){int x=k;while(x%5==0)x/=5;if(x%5!=1)continue;int log=F.lg[U[k]]%S;for(int l:Alog){int diff=log-l;if(diff<0)diff+=S;if(diff%D==0)cnt[diff/D]++;}}
   for(int e=1;e<N;e++)if(e!=d){int c=cnt[e];assert(c==0||c==1||c==6);int r=row+2-(c==0?0:c==1?1:2);assert(r>=2&&r<=6);wt[d*N+e]=pow5[6-r];}
  }
  int minscore=93750, mint=0;
  for(int t=1;t<N;t++){
   int good=0;for(int d:pairdiff[t])good+=pr[d]==4;
   int tri=0,extra=0;
   if(good==990){for(int k:tripdiff[t])tri+=wt[k];}
   else {
    int load[990]={};int ptr=0;
    for(int i=0;i<45;i++)for(int j=i+1;j<45;j++)for(int k=j+1;k<45;k++){
     int key=tripdiff[t][ptr++],d=key/N,e=key%N,delta=e-d;if(delta<0)delta+=N;
     int w=wt[key],best=-1;int ids[3]={pairid[i][j],pairid[i][k],pairid[j][k]},ds[3]={d,e,delta};
     for(int z=0;z<3;z++)if(pr[ds[z]]<4&&(best<0||load[ids[z]]<load[best]))best=ids[z];
     if(best>=0)load[best]+=w;else tri+=w;
    }
    assert(ptr==14190);
    for(int i=0;i<990;i++)if(pr[pairdiff[t][i]]<4)extra+=min(0,5*pow5[6-pr[pairdiff[t][i]]]-3*load[i]);
   }
   int score=93750-45*3750+125*good-3*tri+extra;
   if(score<minscore){minscore=score;mint=t;}
  }
  if(minscore<overall){overall=minscore;bada=a;badt=mint;}
  if(minscore<=0){failures++;cout<<"FAIL orbit "<<ri<<" a "<<a<<" t "<<mint<<" score "<<minscore<<endl;}
  if((ri-start)%20==0)cout<<"progress "<<ri<<" overall "<<overall<<" a "<<bada<<" t "<<badt<<endl;
 }
 assert(failures==0&&overall==3617);cout<<"DONE "<<start<<" "<<end<<" failures "<<failures<<" minscore "<<overall<<" a "<<bada<<" t "<<badt<<endl;
}

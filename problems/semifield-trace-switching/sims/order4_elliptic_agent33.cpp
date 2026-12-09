#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
using namespace std;
struct Fld {
 int q,p,n; vector<int> mod,neg,iv; vector<vector<int>> ad,mu;
 vector<int> dig(int x,int k){vector<int> a(k);for(int &v:a){v=x%p;x/=p;}return a;}
 int enc(const vector<int>& a){int r=0;for(int i=(int)a.size()-1;i>=0;i--)r=r*p+a[i];return r;}
 vector<int> rem(vector<int> a,const vector<int>& b){for(int i=(int)a.size()-(int)b.size();i>=0;i--){int c=a[i+b.size()-1];for(int j=0;j<(int)b.size();j++)a[i+j]=(a[i+j]-c*b[j]+p*p)%p;}a.resize(b.size()-1);return a;}
 Fld(int Q):q(Q){p=q;for(int d=2;d*d<=q;d++)if(q%d==0){p=d;break;}int k=q;n=0;while(k%p==0)k/=p,n++;assert(k==1);if(n==1)mod={0,1};else for(int v=1;v<q;v++){auto f=dig(v,n);if(!f[0])continue;f.push_back(1);bool ok=true;int num=1;for(int d=1;d<=n/2;d++){num*=p;for(int i=0;i<num;i++){auto g=dig(i,d);g.push_back(1);auto r=rem(f,g);if(all_of(r.begin(),r.end(),[](int t){return t==0;}))ok=false;}}if(ok){mod=f;break;}}assert(!mod.empty());ad.assign(q,vector<int>(q));mu=ad;neg.resize(q);iv.resize(q);for(int i=0;i<q;i++){auto a=dig(i,n),z=a;for(int &v:z)v=(p-v)%p;neg[i]=enc(z);for(int j=0;j<q;j++){auto b=dig(j,n),s=a;for(int k=0;k<n;k++)s[k]=(s[k]+b[k])%p;ad[i][j]=enc(s);vector<int> c(2*n-1);for(int k=0;k<n;k++)for(int l=0;l<n;l++)c[k+l]=(c[k+l]+a[k]*b[l])%p;mu[i][j]=enc(rem(c,mod));if(mu[i][j]==1)iv[i]=j;}}}
 int a(int x,int y){return ad[x][y];}int m(int x,int y){return mu[x][y];}int s(int x,int y){return a(x,neg[y]);}int d(int x,int y){assert(y);return m(x,iv[y]);}int c(int x){return (x%p+p)%p;}int pow(int x,int e){int r=1;while(e){if(e&1)r=m(r,x);x=m(x,x);e>>=1;}return r;}
};
// Exact base-field check of the order-four residual incidence formula.
// Supports every odd prime power; intended as a small-field independent replay.
using i64=long long;
using Jet=array<int,7>;
struct Calc {
 Fld F;int q;
 Calc(int Q):F(Q),q(Q){}
 int a(int x,int y){return F.a(x,y);}int s(int x,int y){return F.s(x,y);}int m(int x,int y){return F.m(x,y);}int d(int x,int y){return F.d(x,y);}int c(int x){return F.c(x);}int pow(int x,int e){return F.pow(x,e);}
 Jet sum(Jet A,Jet B){for(int i=0;i<7;i++)A[i]=a(A[i],B[i]);return A;}
 Jet sc(Jet A,int x){for(auto &u:A)u=m(u,x);return A;}
 Jet mul(Jet A,Jet B){Jet C{};for(int i=0;i<7;i++)for(int j=0;i+j<7;j++)C[i+j]=a(C[i+j],m(A[i],B[j]));return C;}
 Jet quart(Jet W,int A,int b){auto Z=mul(W,W);Z[0]=s(Z[0],A);auto P=mul(Z,Z);P[0]=s(P[0],m(c(4),b));return P;}
 vector<array<Jet,5>> jets(int A,int b){vector<array<Jet,5>> J;
  for(int w=0;w<q;w++)for(int v=0;v<q;v++)if(m(v,v)==s(pow(s(m(w,w),A),2),m(c(4),b))){
   Jet W{},V{},one{};one[0]=1;W[0]=w;V[0]=v;
   if(v){W[1]=1;auto P=quart(W,A,b);for(int k=1;k<7;k++){int u=P[k];for(int i=1;i<k;i++)u=s(u,m(V[i],V[k-i]));V[k]=d(u,m(c(2),v));}}
   else{V[1]=1;int der=m(c(4),m(w,s(m(w,w),A)));assert(der);for(int k=1;k<7;k++){auto P=quart(W,A,b);W[k]=d(s(k==2?1:0,P[k]),der);}}
   assert(mul(V,V)==quart(W,A,b));J.push_back({one,W,mul(W,W),V,mul(W,V)});
  }return J;
 }
 pair<i64,i64> sections(const vector<array<Jet,5>>& J,int deg){
  static const int fac[]={1,1,2,6,24,120,720};i64 T=0,B=0;
  for(int h=0;h<(deg==6?q:1);h++)for(int i=0;i<(deg==6?q:1);i++)for(int j=0;j<q;j++)for(int k=0;k<q;k++){
   int tot=0,den=1,maxord=0;
   for(auto &P:J){int ord=0;for(;ord<=deg;ord++){int val;
     if(deg==6) val=a(a(a(a(P[4][ord],m(h,P[3][ord])),m(i,P[2][ord])),m(j,P[1][ord])),m(k,P[0][ord]));
     else val=a(a(P[3][ord],m(j,P[1][ord])),m(k,P[0][ord]));
     if(val)break;
    }assert(ord<=deg);tot+=ord;den*=fac[ord];maxord=max(maxord,ord);assert(tot<=deg);
   }
   if(tot==deg){assert(fac[deg]%den==0);T+=fac[deg]/den;if(deg==6&&maxord>=5)B++;}
  }return {T,B};
 }
 i64 smooth(int A,int b){auto J=jets(A,b);i64 ss=J.size(),at=q-1-ss;auto [T6,B]=sections(J,6);auto [T4,dummy]=sections(J,4);
  i64 ans=T6-5*q*T4+5*ss*(at+2)*(at*at-at*q+at+i64(q)*q-3*q+3)-B;
  assert(ans>=0&&ans%5==0);return ans;
 }
 i64 singular(int cc){
  // Pair algebra F[z]/(z^2+c); norm-one torus also works in split case.
  auto mm=[&](int x,int y){int u=x%q,v=x/q,w=y%q,z=y/q;return s(m(u,w),m(cc,m(v,z)))+q*a(m(u,z),m(v,w));};
  auto nr=[&](int x){return a(m(x%q,x%q),m(cc,m(x/q,x/q)));};
  auto ratio=[&](int x){int n=nr(x);assert(n);int y=x%q+q*F.neg[x/q];int z=mm(y,y);return d(z%q,n)+q*d(z/q,n);};
  vector<int> tor;for(int x=0;x<q*q;x++)if(nr(x)==1)tor.push_back(x);
  int t=tor.size(),n=(q-1)*t;vector<int> idx(q*q,-1);for(int i=0;i<t;i++)idx[tor[i]]=i;
  auto en=[&](int v,int z){assert(v&&idx[z]>=0);return (v-1)*t+idx[z];};
  vector<vector<int>> prod(n,vector<int>(n));for(int i=0;i<n;i++)for(int j=0;j<n;j++)prod[i][j]=en(m(i/t+1,j/t+1),mm(tor[i%t],tor[j%t]));
  vector<i64> C1(n),C2(n);
  for(int x=1;x<q;x++){int y=F.neg[x]+q;if(nr(y))C1[en(x,ratio(y))]++;}
  for(int b=0;b<q;b++)for(int e=1;e<q;e++){int y=s(e,cc)+q*b;if(nr(y))C2[en(e,ratio(y))]++;}
  auto conv=[&](const vector<i64>& u,const vector<i64>& v){vector<i64> w(n);for(int i=0;i<n;i++)if(u[i])for(int j=0;j<n;j++)if(v[j])w[prod[i][j]]+=u[i]*v[j];return w;};
  auto C11=conv(C1,C1),C14=conv(C11,C11),C16=conv(C14,C11),C142=conv(C14,C2),C122=conv(C11,conv(C2,C2));
  int target=en(F.neg[pow(cc,3)],F.neg[1]);i64 S1=0,D2=0;for(auto u:C1)S1+=u;for(auto u:C2)D2+=u;
  i64 Q5=i64(q)*q*q*q*q,S5=Q5-1-(t==q-1?2:0);assert(D2==(S1*S1+i64(q)*q-3)/2);
  i64 corr=S5*S1-S1*S1*S1*S1*S1*S1+5*S1*S1*S1*S1*D2-5*S1*S1*D2*D2;assert(corr%n==0);
  i64 ans=C16[target]-5*C142[target]+5*C122[target]+corr/n;
  for(int i=0;i<n;i++)if(C1[i]){int k=prod[prod[prod[prod[i][i]][i]][i]][i];for(int j=0;j<n;j++)if(C1[j]&&prod[k][j]==target)ans-=C1[i]*C1[j];}
  assert(ans>=0&&ans%5==0);return ans;
 }
 i64 direct(){
  vector<array<array<int,2>,6>> quads;for(int b=0;b<q;b++)for(int e=0;e<q;e++){bool ok=true;for(int x=0;x<q;x++)if(a(a(m(x,x),m(b,x)),e)==0){ok=false;break;}if(!ok)continue;array<array<int,2>,6> pp{};pp[0]={1,0};pp[1]={0,1};for(int k=2;k<6;k++){auto [u,v]=pp[k-1];pp[k]={m(F.neg[e],v),a(u,m(F.neg[b],v))};}quads.push_back(pp);}
  auto irr=[&](const array<int,6>& f){for(int x=0;x<q;x++){int r=1;for(int j=4;j>=0;j--)r=a(m(r,x),f[j]);if(!r)return false;}for(auto &pp:quads){int r=0;for(int j=0;j<6;j++)r=a(r,m(f[j],pp[j][0]));if(r)continue;for(int j=0;j<6;j++)r=a(r,m(f[j],pp[j][1]));if(!r)return false;}return true;};
  i64 ans=0;
  for(int root=1;root<q;root++)for(int ss=0;ss<q;ss++)for(int b=0;b<q;b++)for(int cc=0;cc<q;cc++)for(int dd=0;dd<q;dd++){
   int e=m(root,root);array<int,6> f{F.neg[e],dd,F.neg[cc],b,F.neg[ss],1};if(!irr(f))continue;
   int S=s(1,ss),T=s(b,ss),R=s(b,cc),D=d(s(dd,e),root),C0=s(s(m(c(4),m(S,T)),pow(S,3)),m(c(8),R));
   assert(S||D||C0);for(int x=0;x<q;x++)if(!a(a(m(S,m(x,x)),m(c(4),m(D,x))),C0))ans+=5;
  }return ans;
 }
 void run(){i64 z=0,zs=0,zn=0;for(int A=0;A<q;A++)for(int b=1;b<q;b++){if(m(A,A)==m(c(4),b)){assert(A);auto x=singular(m(c(2),A));zs+=x;z+=x;}else{auto x=smooth(A,b);zn+=x;z+=x;}}
  assert(z%(q-1)==0);i64 predicted=z/(q-1),actual=direct();cout<<"q="<<q<<" J_ns="<<predicted<<" direct="<<actual<<" smooth sum="<<zn<<" singular sum="<<zs<<"\n"<<flush;assert(predicted==actual);
 }
};
int main(int argc,char**argv){for(int i=1;i<argc;i++)Calc(atoi(argv[i])).run();}

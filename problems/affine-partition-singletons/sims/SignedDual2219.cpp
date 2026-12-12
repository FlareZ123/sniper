// Exact necessary projective histogram tests. Input/output: twelve h_i and energy E per row.
#include <algorithm>
#include <array>
#include <cassert>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using ll=long long;
using Ht=array<int,13>;using Dt=array<int,19>;
int mod(int x){int y=x%17;return y<0?y+17:y;}
ll flr(ll n,ll d){return n>=0?n/d:-((-n+d-1)/d);}
ll minV(ll T,ll n){ll m=flr(T,n);return n*m*(m-1)+2*m*(T-n*m);}
ll maxV(ll T,ll n,ll lo,ll hi){if(!n)return 0;assert(lo<=hi&&n*lo<=T&&T<=n*hi);if(lo==hi)return n*lo*(lo-1);ll s=T-n*lo,cap=hi-lo,d=s/cap,r=s%cap;return n*lo*(lo-1)+2*lo*s+d*cap*(cap-1)+r*(r-1);}
bool checkUniform(ll G,ll Q,int r,const array<int,13>&h,const array<int,13>&q){assert((G-18*r)%17==0);ll E=(G-18*r)/17;ll T=r+18*E;assert((Q-r*r)%17==0);ll V=(Q-r*r)/17+E*E-T;

 if(V<minV(T,307))return false;
 ll mn=0;for(int i=0;i<=12;i++)if(h[i])mn+=1LL*h[i]*minV(E+q[i],18);
 if(18*V<mn)return false;
 return true;
}
bool uniform(array<int,13>& h,int depth){h[0]=307-accumulate(h.begin()+1,h.end(),0);for(int a=1;a<9;a++){
 int r=mod(a*13);array<int,13> q{};if(r>8)r-=17;ll G=0,Q=0;
 vector<int> types;for(int i=1;i<=12;i++)if(h[i]){int x=mod(a*i);q[i]=x<=8?x:x-17;G+=h[i]*q[i];Q+=h[i]*q[i];types.push_back(i);}
 if(!checkUniform(G,Q,r,h,q))return false;
 auto rec=[&](auto&&self,int s,int d,ll G,ll Q)->bool{if(d==0)return true;for(int j=s;j<(int)types.size();j++){
  int i=types[j],x=q[i],y=x>0?x-17:x+17;ll g=G+1LL*h[i]*(y-x),v=Q+1LL*h[i]*(y*y-x*x);
  q[i]=y;bool ok=checkUniform(g,v,r,h,q)&&self(self,j+1,d-1,g,v);q[i]=x;if(!ok)return false;
 }return true;};if(!rec(rec,0,depth,G,Q))return false;
 }return true;}
bool checkPrefix(ll G,ll Q,int r,const array<int,34>& h){assert((G-18*r)%17==0);ll E=(G-18*r)/17;ll T=r+18*E;assert((Q-r*r)%17==0);ll V=(Q-r*r)/17+E*E-T;
 if(V<minV(T,307))return false;
 ll mn=0;for(int i=0;i<34;i++)if(h[i])mn+=1LL*h[i]*minV(E+i-8,18);
 if(18*V<mn)return false;
 return true;
}
bool prefix(array<int,13>& h){h[0]=307-accumulate(h.begin()+1,h.end(),0);for(int a=1;a<9;a++){
 int r=mod(a*13);if(r>8)r-=17;ll G=0,Q=0;array<int,34> qh{};
 for(int i=0;i<=12;i++)if(h[i]){int x=mod(a*i);if(x>8)x-=17;qh[x+8]+=h[i];G+=h[i]*x;Q+=h[i]*x*x;}
 if(!checkPrefix(G,Q,r,qh))return false;
 for(int j=0;j<17;j++){
  int x=j-8,k=qh[j];
  for(int z=0;z<k;z++){
   --qh[j];++qh[j+17];G+=17;Q+=17*(2*x+17);
   if(!checkPrefix(G,Q,r,qh))return false;
  }
 }
 }return true;}
bool pairtest(int k,int S,int B){int lo=max(0,k-289),hi=min(18,k),T=18*k,n=307-B;if(S<B*lo||S>B*hi||T-S<n*lo||T-S>n*hi)return false;
 ll mn=(B?minV(S,B):0)+(n?minV(T-S,n):0),mx=maxV(S,B,lo,hi)+maxV(T-S,n,lo,hi);ll P=1LL*k*(k-1);return mn<=P&&P<=mx;}
bool simple(int B,const Dt& d){if(B<0||B>307)return false;int N=accumulate(d.begin(),d.end(),0),S=0;for(int i=0;i<19;i++)S+=i*d[i];assert(N==307&&S==18*B);
 for(int sign:{1,-1}){int k=0,s=0;for(int j=0;j<=18;j++){int i=sign==1?j:18-j;for(int z=0;z<d[i];z++){k++;s+=i;if(!pairtest(k,s,B))return false;}}}return true;}
long long reasons[3]{},calls=0,mcalls=0;
bool partial(const Ht& h,const Ht& q,int r,int m,int E,int B,int c,int t){
 // q,E,B are the unshifted base; t increments (+17) within class c would give a 0/1 line arrangement at this fixed m.
 int k=h[c];assert(k>=2&&t>=1&&t<=k/2);Ht s{};for(int i=0;i<=12;i++)s[i]=E+q[i]-18*m;
 bool noncol=false;
 if(t==1&&k>=3&&s[c]==0&&B>=0&&B<=307-max(0,18*k-k*(k-1)/2)){
  Dt d{};noncol=true;for(int i=0;i<=12;i++)if(h[i]){if(s[i]<0||s[i]>16){noncol=false;break;}d[s[i]]+=h[i];}
  if(noncol)noncol=simple(B,d);
 }
 if(noncol)return true;
 if(k>18||s[c]<-t||s[c]>1-t)return false;
 int b=s[c],P=B-b;if(P<0||P>306-17*k)return false;
 Ht low{},hi{};int target=r+17*(m+b),count=18;low[c]=hi[c]=k;
 for(int i=0;i<=12;i++)if(i!=c&&h[i]){
  bool canOff=s[i]>=0&&s[i]<=18-k,canOn=s[i]>=b&&s[i]<=b+17;
  if(!canOff&&!canOn)return false;
  low[i]=canOff?0:h[i];hi[i]=canOn?min(18-k,h[i]):0;
  if(low[i]>hi[i])return false;
 }
 Ht z{};vector<int> order;for(int i=0;i<=12;i++)if(hi[i]||low[i])order.push_back(i);
 int n=order.size();vector<int> minC(n+1),maxC(n+1),minQ(n+1),maxQ(n+1);
 for(int j=n-1;j>=0;j--){int i=order[j];minC[j]=minC[j+1]+low[i];maxC[j]=maxC[j+1]+hi[i];minQ[j]=minQ[j+1]+min(q[i]*low[i],q[i]*hi[i]);maxQ[j]=maxQ[j+1]+max(q[i]*low[i],q[i]*hi[i]);}
 auto rec=[&](auto&&self,int j,int C,int Q)->bool{
  if(C<minC[j]||C>maxC[j]||Q<minQ[j]||Q>maxQ[j])return false;
  if(j==n){assert(!C&&!Q);mcalls++;Dt d{};for(int i=0;i<=12;i++)if(h[i]){if(z[i]){int v=s[i]-b;assert(v>=0&&v<=17);d[v]+=z[i];}if(h[i]>z[i]){int v=s[i];assert(v>=0&&v<=18-k);d[v]+=h[i]-z[i];}}return simple(P,d);}
  int i=order[j];for(int v=max(low[i],C-maxC[j+1]);v<=min(hi[i],C-minC[j+1]);v++){z[i]=v;if(self(self,j+1,C-v,Q-v*q[i]))return true;}z[i]=0;return false;
 };
 return rec(rec,0,count,target);
}
bool zeroGeometry(Ht& h){h[0]=307-accumulate(h.begin()+1,h.end(),0);
 for(int a=1;a<9;a++){
  int r=mod(a*13);if(r>8)r-=17;ll G=0,Q=0;Ht q{};vector<int> types;
  for(int i=0;i<=12;i++)if(h[i]){int x=mod(a*i);if(x>8)x-=17;q[i]=x;G+=h[i]*x;Q+=h[i]*x*x;types.push_back(i);}
  sort(types.begin(),types.end(),[&](int i,int j){return q[i]<q[j];});
  auto get=[&](ll g,ll qq){assert((g-18*r)%17==0&&(qq-r*r)%17==0);ll E=(g-18*r)/17,T=r+18*E,V=(qq-r*r)/17+E*E-T,m=flr(T,307),B=T-307*m,D=V-minV(T,307);assert(D>=0);return array<ll,4>{E,m,B,D};};
  auto checkSimple=[&](){auto x=get(G,Q);if(x[3])return true;Dt d{};for(int i:types){ll s=x[0]+q[i]-18*x[1];if(s<0||s>18)return false;d[s]+=h[i];}return simple(x[2],d);};
  if(!checkSimple()){reasons[0]++;return false;}
  for(int c:types){int x=q[c],k=h[c];ll GG=G,QQ=Q;
   for(int t=1;t<k;t++){
    auto z=get(GG+17*t,QQ+17LL*(2*x+17)*t);if(z[3])continue;calls++;
    int m=z[1],B=z[2],E=z[0];bool ok;
    if(t<=k/2)ok=partial(h,q,r,m,E-t,B-18*t,c,t);
    else{Ht nq{};for(int i:types)nq[i]=-q[i];nq[c]-=17;int u=k-t;ok=partial(h,nq,-r,-m-1,-E-u,307-B-18*u,c,u);}
    if(!ok){reasons[1]++;return false;}
   }
   G+=17*k;Q+=17LL*(2*x+17)*k;q[c]+=17;
   if(!checkSimple()){reasons[2]++;return false;}
  }
 }
 return true;
}
int main(int argc,char**argv){assert(argc==3);ifstream in(argv[1]);ofstream out(argv[2]);assert(in&&out);long long n=0,u=0,p=0,z=0;Ht h{};int E;while(in>>h[1]){for(int j=2;j<=12;j++)assert(bool(in>>h[j]));assert(bool(in>>E));n++;if(!uniform(h,12))continue;u++;if(!prefix(h))continue;p++;if(!zeroGeometry(h))continue;z++;for(int i=1;i<=12;i++)out<<h[i]<<' ';out<<E<<'\n';}cerr<<"FINAL "<<n<<" uniform "<<u<<" prefix "<<p<<" geometry "<<z<<" zero tests "<<calls<<" M "<<mcalls<<endl;}

#include <array>
#include <algorithm>
#include <cassert>
#include <cstdlib>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
constexpr int q=17;
using P=array<int,9>; // coefficients low to high
int mod(int a){a%=q; return a<0?a+q:a;}
int inv(int a){assert(a);for(int b=1;b<q;b++)if(mod(a*b)==1)return b;abort();}
int deg(const P&a){for(int i=8;i>=0;i--)if(a[i])return i;return -1;}
P addp(P a,const P&b,int c=1){for(int i=0;i<9;i++)a[i]=mod(a[i]+c*b[i]);return a;}
P times(const P&a,const P&b){P r{};for(int i=0;i<9;i++)for(int j=0;j<9;j++)if(a[i]&&b[j]){assert(i+j<9);r[i+j]=mod(r[i+j]+a[i]*b[j]);}return r;}
P scale(P a,int c){for(int&x:a)x=mod(x*c);return a;}
pair<P,P> divrem(P a,const P&b){P quo{};int d=deg(b);assert(d>=0);int iv=inv(b[d]);for(int i=deg(a);i>=d;i--){int c=mod(a[i]*iv);quo[i-d]=c;for(int j=0;j<=d;j++)a[i-d+j]=mod(a[i-d+j]-c*b[j]);}return {quo,a};}
int eval(const P&a,int x){int y=0;for(int i=8;i>=0;i--)y=mod(y*x+a[i]);return y;}
int key(const P&a){assert(a[4]==1&&deg(a)==4);int r=0;for(int i=3;i>=0;i--)r=r*q+a[i];return r;}
struct RootPoly{P f;int cost;array<int,4> roots;};
vector<RootPoly> all;
array<int,83521> costs;
vector<int> H,N;
// T*P0 == -1 (mod R), deg T<deg R. U=(1+T*P0)/R.
// For nonzero delta the only possible partner is Q0=P0+delta*U, S=R+delta*T.
bool bezout(const P&P0,const P&R,P&T,P&U){
 int l=deg(R);assert(l>=0&&l<=3);T={};
 if(l){
  int M[3][4]{};
  for(int j=0;j<l;j++){P e{};e[j]=1;P rem=divrem(times(P0,e),R).second;for(int i=0;i<l;i++)M[i][j]=rem[i];}
  M[0][l]=16;
  for(int j=0;j<l;j++){
   int k=j;while(k<l&&!M[k][j])k++;if(k==l)return false;
   for(int i=0;i<=l;i++)swap(M[j][i],M[k][i]);
   int z=inv(M[j][j]);for(int i=0;i<=l;i++)M[j][i]=mod(M[j][i]*z);
   for(int k=0;k<l;k++)if(k!=j){int a=M[k][j];for(int i=0;i<=l;i++)M[k][i]=mod(M[k][i]-a*M[j][i]);}
  }
  for(int j=0;j<l;j++)T[j]=M[j][l];
 }
 P one{};one[0]=1;auto qr=divrem(addp(one,times(T,P0)),R);
 assert(deg(qr.second)<0);U=qr.first;assert(deg(U)<=3);return true;
}
vector<pair<int,int>> freq(const P&a,const vector<int>&D){map<int,int> m;for(int u:D)m[eval(a,u)]++;return {m.begin(),m.end()};}
int profile(const P&P0,const P&R,const vector<pair<int,int>>&F){int c=0;for(auto [a,n]:F){int r=costs[key(addp(P0,R,a))];if(r<0)return -1;c+=n*r;}return c;}
void printp(const P&a){cout<<"[";for(int i=0;i<=4;i++)cout<<(i?",":"")<<a[i];cout<<"]";}
int main(){
 costs.fill(-1);bool isH[17]{};
 for(int x=1;x<17;x++)isH[x*x%17]=true;
 for(int x=1;x<17;x++)(isH[x]?H:N).push_back(x);
 // Every monic quartic split over F17, including repetitions, exactly once.
 for(int a=0;a<17;a++)for(int b=a;b<17;b++)for(int c=b;c<17;c++)for(int d=c;d<17;d++){
  array<int,4> roots{a,b,c,d};P f{};f[0]=1;int cost=0;
  for(int i=0;i<4;i++){P z{};z[0]=mod(-roots[i]);z[1]=1;f=times(f,z);for(int j=0;j<i;j++)cost+=roots[i]==roots[j];}
  assert(costs[key(f)]<0);costs[key(f)]=cost;all.push_back({f,cost,roots});
 }
 assert(all.size()==4845);
 int global=999;long long grand=0;
 const long long expect_orbits[]={0,1,2,20,309},expect_pairs[]={0,1380540,161880,90320,55620},expect_P[]={0,0,20,0,192},expect_Q[]={0,0,0,0,32};
 for(int k=1;k<=4;k++){
  map<vector<int>,vector<const RootPoly*>> groups;
  for(auto&f:all){vector<int> hi;for(int j=3;j>4-k;j--)hi.push_back(f.f[j]);groups[hi].push_back(&f);}
  int count=1;for(int j=1;j<k;j++)count*=17;
  long long orbits=0,pairs=0,goodP=0,goodQ=0;int best=999;map<int,long long> hist;
  for(int n=0;n<count;n++){
   // Monic a(u), a(0)=0, degree k. Canonical under u->lambda*u,
   // with simultaneous sign-class swap when lambda is nonsquare.
   P a{};a[k]=1;int t=n;for(int j=1;j<k;j++){a[j]=t%17;t/=17;}
   bool canon=true;
   for(int lam=1;lam<17;lam++){
    P b{};b[k]=1;int z=inv(lam);
    for(int j=k-1;j>=1;j--){b[j]=mod(a[j]*z);z=mod(z*inv(lam));}
    if(b<a){canon=false;break;}
   }
   if(!canon)continue;orbits++;
   auto F=freq(a,H),G=freq(a,N);assert(F.size()>=2&&G.size()>=2);
   // Any two distinct parameter values reconstruct P0,R uniquely.
   sort(F.begin(),F.end(),[](auto x,auto y){return x.second!=y.second?x.second>y.second:x.first<y.first;});
   int x=F[0].first,y=F[1].first,iv=inv(mod(y-x));
   for(auto&f:all){
    if(f.f[3])continue; // common translation in v kills first-fiber trace
    vector<int> hi;for(int j=3;j>4-k;j--)hi.push_back(f.f[j]);
    for(auto g:groups.at(hi)){
     if(g->f==f.f)continue;pairs++;
     P R=scale(addp(g->f,f.f,-1),iv),P0=addp(f.f,R,-x);
     assert(deg(R)<=4-k);
     int c=profile(P0,R,F);if(c<0)continue;
     P T{},U{};if(!bezout(P0,R,T,U))continue;goodP++;
     for(int delta=1;delta<17;delta++){
      P Q0=addp(P0,U,delta),S=addp(R,T,delta);assert(deg(S)==deg(R));
      P check=addp(times(R,Q0),times(S,P0),-1);
      assert(deg(check)==0&&check[0]==delta);
      int e=profile(Q0,S,G);if(e<0)continue;
      goodQ++;hist[c+e]++;
      assert(Q0[3]==P0[3]); // unequal trace is impossible
      assert(k==4&&a[1]==0&&a[2]==0&&a[3]==0&&deg(R)==0&&deg(S)==0);
      if(c+e<best){
       best=c+e;cout<<"new minimum k="<<k<<" cost="<<best<<" a=";printp(a);
       cout<<" P0=";printp(P0);cout<<" R=";printp(R);
       cout<<" Q0=";printp(Q0);cout<<" S=";printp(S);cout<<"\n";
      }
     }
    }
   }
  }
  assert(orbits==expect_orbits[k]&&pairs==expect_pairs[k]&&goodP==expect_P[k]&&goodQ==expect_Q[k]);
  if(k==4){assert(hist.size()==2&&hist.at(0)==16&&hist.at(48)==16);}else assert(hist.empty());
  cout<<"k="<<k<<" orbits="<<orbits<<" reconstruction_pairs="<<pairs<<" P="<<goodP<<" Q="<<goodQ<<" min="<<best<<"\n";
  for(auto [c,n]:hist)cout<<c<<":"<<n<<" ";cout<<"\n";
  global=min(global,best);grand+=goodQ;
 }
 assert(global==0&&grand==32);
 cout<<"global_min="<<global<<" normalized_pairs="<<grand<<" unequal_trace=0\n";
}

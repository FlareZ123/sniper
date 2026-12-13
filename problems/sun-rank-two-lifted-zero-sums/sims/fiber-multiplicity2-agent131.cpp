#include <array>
#include <algorithm>
#include <vector>
#include <iostream>
#include <cstring>
#include <map>
#include <set>
using namespace std;
constexpr int P=11,H=P-1;
using A=array<int,P>;
int ix(int a,int b,int k){return (a*(H+1)+b)*(H+1)+k;}
constexpr int STATES=(H+1)*(H+1)*(H+1);
int M=2;
struct Layer{int j,s;};
vector<Layer> layers(A c){vector<Layer> v;for(int j=0;j<P;j++)for(int k=0;k<M;k++)if((c[j]+M-1-k)/M>0)v.push_back({j,(c[j]+M-1-k)/M});return v;}
bool greedy(A c,int mode){auto v=layers(c);int K=0;
 for(int side=0;side<2;side++){int need=H;while(need){int best=-1,br=0,bs=0,be=0,score=-100000;
  for(int j=0;j<(int)v.size();j++)if(v[j].s>=2)for(int r=1;r<v[j].s;r++){
   if(mode==0&&r!=1)continue;
   int e=min(need,r*(v[j].s-r)),s=r+(e+r-1)/r;
   int val=mode==1?100*e/r-5*r-s:mode==2?100*e-30*r-s:100*e-s;
   if(val>score){best=j;br=r;bs=s;be=e;score=val;}
  }
  if(best<0||K+br>=H)return false;v[best].s-=bs;need-=be;K+=br;
 }}
 A rem{};for(auto l:v)rem[l.j]+=l.s;int z=H-K,cap=0;for(int j=1;j<P;j++)cap+=min(rem[j],z);return cap>=H;
}
struct Opt{int a,b,k,q;};
vector<Opt> opts[23][11];
void init(){for(int n=0;n<=M*P;n++){
 int best[STATES];fill(best,best+STATES,-1);best[0]=0;
 for(int i=0;i<M;i++){int s=(n+M-1-i)/M;if(!s)continue;
  vector<Opt> o;for(int a=0;a<=s;a++)if(a!=1)for(int b=0;b<=s-a;b++)if(b!=1)
   for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++){
    int ea=min(H,ra*(a-ra)),eb=min(H,rb*(b-rb));if(ra+rb>H)continue;o.push_back({ea,eb,ra+rb,s-a-b});}
  int next[STATES];fill(next,next+STATES,-1);
  for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H;k++)if(best[ix(a,b,k)]>=0)
   for(auto t:o)if(k+t.k<=H){int id=ix(min(H,a+t.a),min(H,b+t.b),k+t.k);next[id]=max(next[id],best[ix(a,b,k)]+t.q);}
  copy(next,next+STATES,best);
 }
 for(int z=0;z<=H;z++)for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=H-z;k++)if(best[ix(a,b,k)]>=0)opts[n][z].push_back({a,b,k,min(z,best[ix(a,b,k)])});
}}
bool exact(A c){for(int z=H-2;z>=1;--z){int maxK=H-z;
 int8_t old[STATES],next[STATES];memset(old,-1,sizeof old);old[0]=0;
 for(int j=0;j<P;j++){
  if(!c[j])continue;memset(next,-1,sizeof next);
  for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=maxK;k++){
    int v=old[ix(a,b,k)];if(v<0)continue;for(auto o:opts[c[j]][z])if(k+o.k<=maxK){int w=min(H,v+(j?o.q:0));int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]=max<int>(next[id],w);}
  }memcpy(old,next,sizeof old);
 }for(int k=2;k<=maxK;k++)if(old[ix(H,H,k)]>=H)return true;
 }return false;
}
bool exchange(A c){
 int8_t res[2][H+1][STATES];memset(res,-1,sizeof res);
 for(int i=0;i<M;i++){
  int hist[P+1]={};for(int j=1;j<P;j++)hist[(c[j]+M-1-i)/M]++;
  int n0=(c[0]+M-1-i)/M;
  for(int z=0;z<=H-2;z++){
   int maxK=H-z;int8_t old[STATES],next[STATES];memset(old,-1,sizeof old);
   for(int a=0;a<=n0;a++)if(a!=1)for(int b=0;b<=n0-a;b++)if(b!=1)
    for(int ra=(a>0);ra<=max(0,a-1);ra++)for(int rb=(b>0);rb<=max(0,b-1);rb++)if(ra+rb<=maxK)old[ix(min(H,ra*(a-ra)),min(H,rb*(b-rb)),ra+rb)]=0;
   for(int n=1;n<=P;n++)if(hist[n]){
    int s=hist[n];memset(next,-1,sizeof next);vector<Opt> opts;
    for(int t=0;t<=s;t++){
     opts.push_back({0,0,0,min(H,t*min(n,z))});
     for(int r0=1;r0<n;r0++)for(int a=0;a<=s-t;a++)for(int b=0;b<=s-t-a;b++)if(a+b&&(a+b)*r0<=maxK){int r=a+b,e=r0*(n-r0);int q=r*(s-t-r)+t*min(n,z);opts.push_back({min(H,a*e),min(H,b*e),r*r0,min(H,q)});}
    }
    for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=maxK;k++)if(old[ix(a,b,k)]>=0)
     for(auto o:opts)if(k+o.k<=maxK){int w=min(H,old[ix(a,b,k)]+o.q);int id=ix(min(H,a+o.a),min(H,b+o.b),k+o.k);next[id]=max<int>(next[id],w);}
    memcpy(old,next,sizeof old);
   }
   if(M==1){for(int k=2;k<=maxK;k++)if(old[ix(H,H,k)]>=H)return true;}
   memcpy(res[i][z],old,sizeof old);
  }
 }
 if(M==1)return false;
 for(int z0=0;z0<=H-2;z0++)for(int z1=0;z1<=H-2-z0;z1++){
  int maxK=H-z0-z1;
  for(int a=0;a<=H;a++)for(int b=0;b<=H;b++)for(int k=0;k<=maxK;k++)if(res[0][z0][ix(a,b,k)]>=0){
   int v=res[0][z0][ix(a,b,k)];for(int c=H-a;c<=H;c++)for(int d=H-b;d<=H;d++)for(int l=0;l<=maxK-k;l++)if(res[1][z1][ix(c,d,l)]>=H-v)return true;
  }
 }
 return false;
}
bool test(A c,bool dp){auto f=[&](A x){for(int mode=0;mode<3;mode++)if(greedy(x,mode))return true;return dp&&(exact(x)||exchange(x));};
 if(c[0]){--c[0];if(f(c))return true;++c[0];}
 set<int> seen;for(int j=0;j<P;j++)if(c[j]>M&&(j==0||seen.insert(c[j]).second)){c[j]-=2;if(f(c))return true;c[j]+=2;}
 return false;
}
long long hist,ngreedy,nexact;A c;vector<A> bad;int maxE=0,MAX=0;long long skip=0;
void rec(int j,int n,int hi){if(j==P){if(n==0){++hist;int E=0;for(int x:c)E+=x*(x-1)/2;if(E<MAX){++skip;return;}if(test(c,false))return;++ngreedy;if(test(c,true))return;++nexact;maxE=max(maxE,E);bad.push_back(c);}return;}
 for(int x=min(hi,n);x>=0&&n-x<=(P-j-1)*x;--x){c[j]=x;rec(j+1,n-x,x);}}
int main(int argc,char**argv){int N=argc>1?atoi(argv[1]):50;M=argc>2?atoi(argv[2]):2;MAX=argc>3?atoi(argv[3]):114;if(M<1||M>2)return 2;init();for(int n0=0;n0<=min(M*H,2*H);n0++){c[0]=n0;rec(1,N-n0,M*P);cerr<<n0<<" hist "<<hist<<" energy skipped "<<skip<<" greedy survivors "<<ngreedy<<" exact survivors "<<nexact<<" maxE "<<maxE<<"\n";}cout<<N<<" hist "<<hist<<" energy skipped "<<skip<<" greedy survivors "<<ngreedy<<" exact survivors "<<nexact<<" maxE "<<maxE<<"\n";if(bad.size()<=1000000){for(auto a:bad){for(int x:a)cout<<x<<",";cout<<"\n";}}}

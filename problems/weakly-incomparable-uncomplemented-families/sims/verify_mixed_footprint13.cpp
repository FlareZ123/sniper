#include <bits/stdc++.h>
using namespace std;
#ifndef GROUND
#define GROUND 13
#endif
#ifndef MATCH_LIMIT
#define MATCH_LIMIT 512
#endif
constexpr int n=GROUND,N=1<<n,W=N/64,h=n/2;
static_assert(n%2==1);
struct Bits{
 uint64_t w[W]{};
 void set(int i){w[i>>6]|=1ull<<(i&63);}bool get(int i)const{return w[i>>6]>>(i&63)&1;}
 int count()const{int s=0;for(auto a:w)s+=__builtin_popcountll(a);return s;}
 bool any()const{for(auto a:w)if(a)return true;return false;}
 Bits operator|(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]|b.w[i];return c;}
 Bits operator&(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&b.w[i];return c;}
 Bits operator-(const Bits&b)const{Bits c;for(int i=0;i<W;i++)c.w[i]=w[i]&~b.w[i];return c;}
 Bits cp()const{Bits c;for(int i=0;i<W;i++){uint64_t a=w[i];a=((a&0x5555555555555555ull)<<1)|((a>>1)&0x5555555555555555ull);a=((a&0x3333333333333333ull)<<2)|((a>>2)&0x3333333333333333ull);a=((a&0x0f0f0f0f0f0f0f0full)<<4)|((a>>4)&0x0f0f0f0f0f0f0f0full);a=__builtin_bswap64(a);c.w[W-1-i]=a;}return c;}
};
Bits down[N],up[N],dnbr[N],dnbrcp[N],enbr[N],all,layer[n+1],ballotLow;
array<int,h> elem[N];
int rk[N]; long long nodes=0; int maxdiff=-1; long long kills[8]{}; int pivot; vector<Bits> traceClasses;
int killed(Bits b){return (b&b.cp()).count()/2;}
bool ballot(int a){int c=0;for(int i=0;i<n;i++){if(a>>i&1)++c;if(2*c>i+1)return false;}return true;}
int B=0,mmin=778,mmax=1024,target=5148; int needfoot[N]; long long cut[5]{}; vector<int> kks[N];int kk[N][n+1];
int bin(int a,int b){if(b<0||b>a)return 0;int x=1;for(int j=1;j<=b;j++)x=x*(a-j+1)/j;return x;}
int sh(int m,int r){if(!m)return 0;int v=0;for(int i=r;i>=1&&m;i--){int a=i;while(bin(a+1,i)<=m)a++;m-=bin(a,i);v+=bin(a,i-1);}assert(!m);return v;}
void preparekk(){B=bin(n,h);ifstream f("profileall13.txt");assert(f);int m,v;long long rows=0;while(f>>m>>v){++rows;assert(m>=mmin&&m<=mmax);int sum=0,c;for(int j=0;j<=n;j++){assert(f>>c);sum+=c;}needfoot[m]=max(needfoot[m],v-target+sum);}for(int m=0;m<=B;m++){int x=m,y=m;for(int j=h-1;j>=0;j--){x=sh(x,j+1);kk[m][j]=x;}for(int j=h+1;j<=n;j++){y=sh(y,n-j+1);kk[m][j]=y;}int tot=0;for(int j=0;j<=n;j++)tot+=kk[m][j];if(needfoot[m]>tot)kks[0].push_back(m);}assert(rows==29001&&kks[0].size()==203);cerr<<"candidates="<<kks[0].size()<<"\n";}
void dfs(Bits I,Bits U,Bits NN,int sz,int nn){
 ++nodes;
 int q=U.count(),lo=max(mmin,sz),hi=min(mmax,sz+q);
 if(nodes%100000==0)cerr<<"nodes="<<nodes<<" sz="<<sz<<" q="<<q<<" nn="<<nn<<" cuts="<<cut[0]<<","<<cut[1]<<","<<cut[2]<<"\n";
 if(hi<lo){++cut[0];return;}
 int nr[n+1];for(int j=0;j<=n;j++)nr[j]=(NN&layer[j]).count();
 int gap=-1;for(int m:kks[0]){if(m<lo)continue;if(m>hi)break;int bound=0;for(int j=0;j<=n;j++)bound+=max(nr[j],kk[m][j]);gap=max(gap,needfoot[m]-bound);}
 if(gap<=0){++cut[1];return;}
 if(sz>=mmin&&needfoot[sz]>nn){cerr<<"UNIFORM FOOTPRINT COUNTEREXAMPLE sz="<<sz<<" nn="<<nn<<" score="<<N+2*sz-nn<<"\n";for(int a=0;a<N;a++)if(I.get(a))cout<<a<<",";cout<<endl;exit(1);}
 // Charge up to two distinct new strict comparable vertices per undecided member.
 int got=0;Bits used=NN;int need=0;for(int m:kks[0])if(m>=lo&&m<=hi)need=max(need,needfoot[m]-nn+2*(sz+q-m));
 if(need<=2*q){
  for(int j=0;j<W;j++){uint64_t z=U.w[j];while(z){int a=__builtin_ctzll(z)+64*j;z&=z-1;int b=0;for(int k=0;k<W&&b<2;k++){uint64_t x=dnbr[a].w[k]&~used.w[k];while(x&&b<2){uint64_t low=x&-x;used.w[k]|=low;x-=low;got++;b++;if(got>=need){++cut[2];return;}}}}}
 }
 int best=-1,score=-1;for(int j=0;j<W;j++){uint64_t z=U.w[j];while(z){int a=__builtin_ctzll(z)+64*j;z&=z-1;int nd=0,nu=0;for(int k=0;k<W;k++){nd+=__builtin_popcountll(down[a].w[k]&U.w[k]);nu+=__builtin_popcountll(up[a].w[k]&U.w[k]);}int sc=nd*nu;if(sc>score){best=a;score=sc;}}}
 if(best<0)return;Bits d=down[best]&U,e=up[best]&U,newNN=NN|dnbr[best];dfs(I|d,U-d,newNN,sz+d.count(),newNN.count());dfs(I,U-e,NN,sz,nn);
}
Bits strict_neighbors(int a){
 Bits b;int free=(N-1)^a;
 if(a)for(int z=(a-1)&a;;z=(z-1)&a){b.set(z);if(!z)break;}
 if(free)for(int z=free;z;z=(z-1)&free)b.set(a|z);
 return b;
}
void prepare(){
 for(int a=0;a<N;a++){
  all.set(a);rk[a]=__builtin_popcount(a);layer[rk[a]].set(a);
  if(rk[a]==h){int q=a;for(int i=0;i<h;i++){elem[a][i]=__builtin_ctz(q);q&=q-1;}if(ballot(a))ballotLow.set(a);}
  down[a].set(a);dnbr[a]=strict_neighbors(a);
  for(int j=0;j<n-1;j++)if(((a>>j)&3)==2){int b=a^(3<<j);down[a]=down[a]|down[b];dnbr[a]=dnbr[a]|dnbr[b];}
  dnbrcp[a]=dnbr[a].cp();
 }
 for(int a=N-1;a>=0;a--){
  up[a].set(a);if(rk[a]==h)enbr[a]=strict_neighbors(a);
  for(int j=0;j<n-1;j++)if(((a>>j)&3)==1){int b=a^(3<<j);up[a]=up[a]|up[b];if(rk[a]==h)enbr[a]=enbr[a]|enbr[b];}
 }
}
int main(){static_assert(n==13);prepare();preparekk();Bits I,U=layer[h],NN;dfs(I,U,NN,0,0);cout<<"PASS nodes="<<nodes<<" cuts=";for(auto a:cut)cout<<a<<",";cout<<endl;}

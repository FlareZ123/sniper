// Exact small-order min-degree-two subcubic bipartite coefficient census.
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <algorithm>
#include <vector>
using namespace std;
using u64=uint64_t;using u128=__uint128_t;
int l,r,rows[12],col[12],limq;vector<int> masks;u64 cnt;
int pc(unsigned x){return __builtin_popcount(x);}
int ctz(unsigned x){return __builtin_ctz(x);}
struct Part{int k;unsigned char distinct[256];};
vector<Part> parts;int colors[8];
void genpart(int i,int k){
 if(i==l){Part p{};p.k=k;for(int mask=1;mask<(1<<l);mask++){unsigned seen=0;for(unsigned x=mask;x;x&=x-1)seen|=1u<<colors[ctz(x)];p.distinct[mask]=pc(seen);}parts.push_back(p);return;}
 for(int j=0;j<=k&&j<limq;j++){colors[i]=j;genpart(i+1,max(k,j+1));}
}
u64 weight[16][9][13][13][13];
void precompute(){
 parts.clear();genpart(0,0);
 for(int q=1;q<=limq;q++)for(int k=1;k<=l;k++)for(int a=0;a<=r;a++)for(int b=0;b<=r-a;b++)for(int c=0;c<=r-a-b;c++){
  // a,b,c count right vertices with 1,2,3 distinct neighbour colours; a+b+c=r.
  if(a+b+c!=r||k>q)continue;
  u64 w=1;for(int i=0;i<k;i++)w*=q-i;
  if((b&&q<2)||(c&&q<3))w=0;
  else{for(int i=0;i<a;i++)w*=q-1;for(int i=0;i<b;i++)w*=q-2;for(int i=0;i<c;i++)w*=q-3;}
  weight[q][k][a][b][c]=w;
 }
}
void test(){
 ++cnt;unsigned nb[12]={};for(int i=0;i<l;i++)for(unsigned x=rows[i];x;x&=x-1)nb[ctz(x)]|=1u<<i;
 unsigned prof[9][13][13]={};
 for(auto const& p:parts){int a=0,b=0;for(int j=0;j<r;j++){int d=p.distinct[nb[j]];a+=(d==1);b+=(d==2);}prof[p.k][a][b]++;}
 u64 P[16]={},S[16]={};for(int k=1;k<=l;k++)for(int a=0;a<=r;a++)for(int b=0;b<=r-a;b++)if(prof[k][a][b])for(int q=k;q<=limq;q++)P[q]+=u64(prof[k][a][b])*weight[q][k][a][b][r-a-b];
 for(int q=1;q<=limq;q++){u64 w=1,v=P[q];for(int j=1;j<q;j++){w*=q-j+1;assert(v>=w*S[j]);v-=w*S[j];}w*=1;assert(v%w==0);S[q]=v/w;}
 for(int q=2;q<limq;q++)assert(u128(S[q])*S[q]>=u128(S[q-1])*S[q+1]);
}
void rec(int depth,unsigned eq,int last){
 if(depth==l){for(int j=0;j<r;j++)assert(col[j]>=2&&col[j]<=3);test();return;}
 int rem=l-depth;unsigned banned=0,required=0;int deficit=0;
 for(int j=0;j<r;j++){if(col[j]==3)banned|=1u<<j;int d=max(0,2-col[j]);deficit+=d;if(d>rem)return;if(d==rem)required|=1u<<j;}
 if(deficit>3*rem||pc(required)>3)return;
 for(int mask:masks){if(mask>last||mask&banned||(unsigned(mask)&required)!=required)continue;
  if((unsigned(mask)&~(unsigned(mask)>>1)&eq)!=0)continue;
  rows[depth]=mask;for(unsigned x=mask;x;x&=x-1)col[ctz(x)]++;
  rec(depth+1,eq&~(unsigned(mask)^(unsigned(mask)>>1)),mask);
  for(unsigned x=mask;x;x&=x-1)col[ctz(x)]--;
 }
}
int main(){for(int n=4;n<=16;n++)for(l=2;l<=n/2;l++){r=n-l;if(2*r>3*l)continue;
 limq=15;cnt=0;fill(col,col+12,0);masks.clear();for(int mask=(1<<r)-1;mask>0;mask--)if(pc(mask)==2||pc(mask)==3)masks.push_back(mask);
 precompute();rec(0,(1u<<(r-1))-1,(1<<r)-1);printf("%d %d+%d: %llu PASS\n",n,l,r,(unsigned long long)cnt);fflush(stdout);
}}

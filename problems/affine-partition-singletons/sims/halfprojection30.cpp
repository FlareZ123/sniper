#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <vector>
#include <map>
using namespace std;
using U=uint32_t;
int q,h,poly,m;int mul[32][32],sq[32],inv[32],tr[32],lg[32],ex[64]; U allowed[32], all, masks[5];
vector<array<uint8_t,65536>> low,high;
uint64_t total=0,traceok=0,interceptok=0,profiles=0,constant_profiles=0;
map<pair<int,int>,uint64_t> histogram;
vector<pair<U,int>> survivors;
int fieldmul(int a,int b){int r=0;for(;b;b>>=1){if(b&1)r^=a;a<<=1;if(a&q)a^=poly;}return r;}
U translate(U x,int t){for(int i=0;i<h;i++)if(t&(1<<i)){int s=1<<i;U mask=masks[i];x=((x&mask)<<s)|((x&~mask)>>s);}return x&all;}
int trace(int x){int r=0;for(int i=0;i<h;i++){r^=x;x=sq[x];}return r;}
// Among translates containing 0, select the least bitmask.
bool canonical(U X){U tmp=X&~1u;while(tmp){int t=__builtin_ctz(tmp);tmp&=tmp-1;if(translate(X,t)<X)return false;}return true;}
bool check_profile(const int*xs,const int*us,int &zeros,int &excess){
 int k=m,rhos=1;zeros=0;excess=0;
 int ys[32], cnt[32]={};
 for(int i=0;i<k;i++){ys[i]=sq[xs[i]]^sq[us[i]];cnt[ys[i]]++;}
 int ry=0;for(int y=0;y<q;y++)if(cnt[y]){if(!ry)ry=cnt[y];else if(cnt[y]!=ry)return false;}
 rhos+=ry;excess+=ry-1;
 for(int a=1;a<q;a++){
   int n[32]={};for(int i=0;i<k;i++)n[ys[i]^mul[a][xs[i]]]++;
   int rho=-1;for(int b=0;b<q;b++)if(n[b]){int z=n[b]-tr[mul[b][sq[inv[a]]]];if(rho<0)rho=z;else if(rho!=z)return false;}
   if(rho<0)return false;
   rhos+=rho;if(!rho)zeros++;else excess+=rho-1;
 }
 return rhos==k+m;
}
void process(U X){
 total++;
 // A trace-one scalar exists only if all inverse derivative values have a common trace-one multiplier.
 U candidates=all&~U(1),tmp=X;
 int xs[32],ws[32],j=0;
 while(tmp){int x=__builtin_ctz(tmp);tmp&=tmp-1;
   int sum=low[x][X&65535]+high[x][X>>16];if(sum>=q-1)sum-=q-1;
   int w=ex[sum?q-1-sum:0];
   candidates&=allowed[w];
   if(!candidates)return;
   xs[j]=x;ws[j++]=w;
 }
 if(!canonical(X))return;
 traceok++;
 while(candidates){int lam=__builtin_ctz(candidates);candidates&=candidates-1;U Z=0,types=0;int us[32];bool bad=false;
   for(int i=0;i<m;i++){int u=mul[lam][ws[i]], z=sq[xs[i]]^xs[i]^sq[u];if(Z>>z&1){bad=true;break;}Z|=U(1)<<z;types|=U(1)<<u;us[i]=u;}
   if(bad)continue;
   interceptok++;
   int zeros,excess;if(!check_profile(xs,us,zeros,excess))continue;
   profiles++;int d=__builtin_popcount(types);histogram[{d,zeros}]++;
   if(d==1)constant_profiles++;else {survivors.push_back({X,lam});printf("SURVIVOR X=%08x lambda=%d types=%d zeros=%d excess=%d\n",X,lam,d,zeros,excess);fflush(stdout);}
 }
}
int main(int argc,char**argv){q=argc>1?atoi(argv[1]):32;h=__builtin_ctz(q);m=q/2;poly=q==8?11:q==16?19:37;all=q==32?~U(0):(U(1)<<q)-1;
 for(int i=0;i<h;i++)for(int j=0;j<q;j++)if(!(j&(1<<i)))masks[i]|=U(1)<<j;
 for(int a=0;a<q;a++)for(int b=0;b<q;b++)mul[a][b]=fieldmul(a,b);
 for(int a=0;a<q;a++){sq[a]=mul[a][a];for(int b=1;b<q;b++)if(mul[a][b]==1)inv[a]=b;}
 int gen=2;ex[0]=1;U seen=1u<<1;for(int i=1;i<q-1;i++){ex[i]=mul[ex[i-1]][gen];if(seen>>ex[i]&1)return 2;seen|=1u<<ex[i];}if(seen!=(all&~1u))return 2;for(int i=0;i<q-1;i++)lg[ex[i]]=i;
 for(int a=0;a<q;a++)tr[a]=trace(a);for(int a=1;a<q;a++)for(int b=1;b<q;b++)if(tr[mul[a][b]])allowed[a]|=U(1)<<b;
 low.resize(q);high.resize(q);for(int x=0;x<q;x++)for(int mask=1;mask<65536;mask++){int i=__builtin_ctz((U)mask),t=mask&(mask-1);int l=low[x][t]+(i<q?lg[x^i]:0),r=high[x][t]+(i+16<q?lg[x^(i+16)]:0);low[x][mask]=l%(q-1);high[x][mask]=r%(q-1);}
 U X=(U(1)<<(m-1))-1, lim=(U(1)<<(q-1))-1;
 // Iterate every (m-1)-subset of nonzero x via Gosper's hack.
 while(X&&!(X&~lim)) {process((X<<1)|1);U b=X&(-X),y=X+b;if(!y)break;X=y|(((X^y)>>2)/b);}
 printf("q=%d total=%llu traceok_translation_reps=%llu interceptok=%llu profiles=%llu constant=%llu nonconstant=%zu\n",q,(unsigned long long)total,(unsigned long long)traceok,(unsigned long long)interceptok,(unsigned long long)profiles,(unsigned long long)constant_profiles,survivors.size());for(auto [k,v]:histogram)printf("types=%d zeros=%d count=%llu\n",k.first,k.second,(unsigned long long)v);
}

#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
#include <algorithm>
#include <map>
using U=uint32_t;using namespace std;
int pc(U x){return __builtin_popcount(x);}int first(U x){return __builtin_ctz(x);}
int proj(int x,int b){int k=31-__builtin_clz(b);if(x>>k&1)x^=b;return (x&((1<<k)-1))|((x>>(k+1))<<k);}
vector<array<int,16>> Cs[3];
// Inverse Walsh witnesses, total 4 or 8, rank-four quotient.
void gen(int tot,int left,int start,array<int,16>&t){if(!left){array<int,16> c{};for(int g=1;g<16;g++){int w=0;for(int a=0;a<16;a++)if(pc(a&g)%2)w+=t[a];if(w%2)return;c[g]=(w-tot/2)/2;}Cs[tot/4].push_back(c);return;}for(int i=start;i<16;i++){t[i]++;gen(tot,left-1,i,t);t[i]--;}}
bool impossible(array<int,16>m,int n){for(int c0=-m[0];c0<=m[0];c0+=2){int K=n-24-c0;if(K<0)continue;assert(K<=2);if(K==0){bool ok=true;for(int g=1;g<16;g++)if(m[g]&1)ok=false;if(ok)return true;continue;}for(auto&c:Cs[K]){bool ok=true;for(int g=1;g<16;g++){if((m[g]-c[g])%2||abs(c[g])>m[g]){ok=false;break;}}if(ok)return true;}}return false;}
int main(){for(int N:{4,8}){array<int,16>t{};gen(N,N,0,t);printf("N=%d c=%zu\n",N,Cs[N/4].size());}assert(Cs[1].size()==276&&Cs[2].size()==30954);
 U O=0x0ffffffe;int allwant[]={0,27,351,2824,16944},badwant[]={0,27,351,504,0};
 for(int t=1;t<=4;t++){int all=0,bad=0;int xcnt[32]={};for(U B=O;B;B=(B-1)&O){if(pc(B)!=t)continue;int b=0;for(U s=B;s;s&=s-1)b^=first(s);if(!b)continue;array<int,16> m{};for(U s=O^B;s;s&=s-1)m[proj(first(s),b)]++;all++;if(impossible(m,27-t)){bad++;xcnt[b]++;}}printf("t=%d total=%d forbidden=%d allowed=%d xorcount",t,all,bad,all-bad);for(int g=1;g<32;g++)printf(" %d",xcnt[g]);puts("");assert(all==allwant[t]&&bad==badwant[t]);if(t==3)for(int b=1;b<32;b++)assert(xcnt[b]==(b<=3?88:b<=27?10:0));}
 // All weight-10 coset leaders. Strictly unique leaders have no equal-weight row shift.
 U R[32]{};int d[32]{};for(int a=1;a<32;a++){for(int g=1;g<32;g++)if((O>>g&1)&&pc(a&g)%2)R[a]|=1u<<g;d[a]=pc(R[a])/2;}
 map<U,int>C;int num=0;for(U J=O;J;J=(J-1)&O){if(pc(J)!=10)continue;bool good=true;for(int a=1;a<32;a++)if(pc(J&R[a])>d[a]){good=false;break;}if(!good)continue;U m=J;for(int a=1;a<32;a++)if(pc(J&R[a])==d[a])m=min(m,J^R[a]);C[m]++;num++;}
 vector<U> want;for(int x:{4,8,12}){int y=x^28;U block=0xeu|(15u<<x)|(15u<<y);for(int i=x;i<x+4;i++)want.push_back(block^(1u<<i));for(int i=y;i<y+4;i++)want.push_back(block^(1u<<i));}sort(want.begin(),want.end());vector<U> got;long long hist[33]={};for(auto [m,k]:C){hist[k]++;if(k==1)got.push_back(m);}
 printf("leaders=%d classes=%zu unique=%zu\n",num,C.size(),got.size());for(int i=1;i<=32;i++)if(hist[i])printf("size %d: %lld\n",i,hist[i]);assert(num==2091057&&C.size()==348107&&got==want&&got.size()==24);
 for(U m:got)printf("unique %08x\n",m);
}

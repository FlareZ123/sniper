#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using u64=uint64_t;using u32=uint32_t;using u16=uint16_t;
constexpr int N=32,Q=1024,NT=13;
constexpr u32 reps[NT]={1118480,1118482,1118484,1118485,1118486,1118616,1118680,1118744,1118745,1122448,1122450,1122451,1122820};
// Independent rank test: count the actual binary kernel by testing all 32 vectors.
int image(u32 t,int x){int y=0;for(int i=0;i<5;i++)y|=(popcount((t>>(5*i))&unsigned(x))&1)<<i;return y;}
u32 matrix(int d,int a){u32 t=0;int b=0;for(int i=0;i<5;i++){if(d>>i&1)t|=1u<<(6*i);for(int j=i+1;j<5;j++,b++)if(a>>b&1)t|=1u<<(5*i+j)|1u<<(5*j+i);}return t;}
struct Bits{
 array<u64,16>w{};
 void set(int x){w[x>>6]|=1ull<<(x&63);}bool get(int x)const{return w[x>>6]>>(x&63)&1;}
 bool any()const{for(u64 z:w)if(z)return true;return false;}
 Bits& operator&=(const Bits&b){for(int i=0;i<16;i++)w[i]&=b.w[i];return *this;}
 Bits shifted(int x)const{Bits r;constexpr u64 mask[6]={0x5555555555555555ull,0x3333333333333333ull,0x0f0f0f0f0f0f0f0full,0x00ff00ff00ff00ffull,0x0000ffff0000ffffull,0x00000000ffffffffull};for(int i=0;i<16;i++){u64 z=w[i^(x>>6)];for(int j=0;j<6;j++)if(x>>j&1)z=((z&mask[j])<<(1<<j))|((z&~mask[j])>>(1<<j));r.w[i]=z;}return r;}
 template<class F> void each(F f)const{for(int i=0;i<16;i++){u64 x=w[i];while(x){int j=countr_zero(x);f(64*i+j);x&=x-1;}}}
};
Bits good[NT][N];u16 holemask[Q];u64 total=0,Hcnt[NT]{},allcos[NT]{},full[NT]{},eval[NT]{},ext[NT]{};
int cur[N],choice[5];
void verify(int t,const array<int,8>&H,const Bits&canon){full[t]++;vector<u32>matrices;for(int i=0;i<5;i++)matrices.push_back(matrix(1<<i,choice[i]));for(int a:{H[1],H[2],H[4]})matrices.push_back(matrix(0,a));bool surj=true;for(int x=1;x<N;x++){u32 set=1;for(auto a:matrices){int y=image(a,x);u32 prev=set;while(prev){int b=countr_zero(prev);set|=1u<<(b^y);prev&=prev-1;}}if(set!=UINT32_MAX){surj=false;break;}}eval[t]+=surj;bool extends=false;canon.each([&](int a){if(!a)return;for(int d=0;d<N;d++)for(int h:H)if(!good[t][d].get(cur[d]^h^a))return;extends=true;});ext[t]+=extends;cout<<"SOL "<<reps[t]<<" H "<<H[1]<<" "<<H[2]<<" "<<H[4]<<" L";for(int a:choice)cout<<" "<<a;cout<<" eval "<<surj<<" extend "<<extends<<endl;}
void dfs(int t,const array<int,8>&H,const Bits&canon,const Bits*cand,int i){if(i==5){verify(t,H,canon);return;}int bit=1<<i;Bits b=cand[bit];for(int d=1;d<bit&&b.any();d++)b&=cand[d^bit].shifted(cur[d]);b.each([&](int a){choice[i]=a;for(int d=0;d<bit;d++)cur[d^bit]=cur[d]^a;dfs(t,H,canon,cand,i+1);});}
void test(int a,int b,int c,u16 mask){array<int,8>H{0,a,b,a^b,c,c^a,c^b,c^a^b};Bits canon;for(int x=0;x<Q;x++){bool mn=true;for(int h:H)if((x^h)<x){mn=false;break;}if(mn)canon.set(x);}while(mask){int t=countr_zero(mask);mask&=mask-1;Hcnt[t]++;Bits cand[N];bool pass=true;for(int d=1;d<N;d++){// A coset is good iff all three successive doubling steps are good.
 Bits z=good[t][d];z&=z.shifted(a);z&=z.shifted(b);z&=z.shifted(c);z&=canon;cand[d]=z;if(!z.any()){pass=false;break;}}
 if(pass){allcos[t]++;cur[0]=0;dfs(t,H,canon,cand,0);}}
}
int main(){for(int t=0;t<NT;t++)for(int d=0;d<N;d++)for(int a=0;a<Q;a++){int count=0;u32 T=reps[t]^matrix(d,a);for(int x=0;x<N;x++)count+=image(T,x)==0;if(count==(d?2:1)){good[t][d].set(a);if(!d)holemask[a]|=1u<<t;}}
 // Greedy lexicographically smallest ordered independent basis, not RREF.
 // b is the smaller of its two translates by <a>; c is the smallest of four.
 // Every 3-subspace has exactly one such basis.
 for(int a=1;a<Q;a++)for(int b=a+1;b<Q;b++)if((a^b)>b){u16 mask=holemask[a]&holemask[b]&holemask[a^b];for(int c=b+1;c<Q;c++)if((c^a)>c&&(c^b)>c&&(c^a^b)>c){total++;u16 m=mask&holemask[c]&holemask[c^a]&holemask[c^b]&holemask[c^a^b];if(m)test(a,b,c,m);}}
 cout<<"TOTAL H "<<total<<endl;assert(total==6347715);u64 s=0;for(int t=0;t<NT;t++){cout<<"DONE "<<reps[t]<<" H "<<Hcnt[t]<<" allcos "<<allcos[t]<<" full "<<full[t]<<" eval "<<eval[t]<<" extend "<<ext[t]<<endl;assert(!eval[t]&&!ext[t]);s+=full[t];}assert(s==16);cout<<"PASS "<<s<<endl;
}

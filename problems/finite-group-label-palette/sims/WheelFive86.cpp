#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;using U=uint64_t;const U FULL=~U(0);
U perm(U m,int k){static constexpr U masks[6]={0x5555555555555555ULL,0x3333333333333333ULL,0x0f0f0f0f0f0f0f0fULL,0x00ff00ff00ff00ffULL,0x0000ffff0000ffffULL,0x00000000ffffffffULL};for(int i=0;i<6;i++)if(k>>i&1){int s=1<<i;m=((m&masks[i])<<s)|((m&~masks[i])>>s);}return m;}
int main(){vector<pair<int,int>> E;for(int i=1;i<=5;i++){E.emplace_back(0,i);E.emplace_back(i,1+i%5);}U S[64]{},H[64]{};for(int f=0;f<64;f++)for(int q=0;q<64;q++){bool ok=true;for(auto[u,v]:E)if((((f>>u)^(f>>v))&1)&&(((q>>u)^(q>>v))&1)){ok=false;break;}if(ok)S[f]|=1ull<<q;}
 for(int z=0;z<(1<<10);z++){int r[6]={};for(int i=0;i<10;i++)if(z>>i&1){r[E[i].first]++;r[E[i].second]++;}int p=0,h=0;for(int i=0;i<6;i++){p|=(r[i]&1)<<i;h|=((r[i]>>1)&1)<<i;}H[p]|=1ull<<h;}
 long long count=0;for(int p=0;p<64;p++)if(__builtin_parity((unsigned)p)){U good[64]{};for(int f=0;f<64;f++)if(__builtin_parity((unsigned)f)){for(U h=H[p^f];h;h&=h-1)good[f]|=perm(S[f],__builtin_ctzll(h));}for(int s=0;s<64;s++){U mask=0;for(int f=0;f<64;f++)if(__builtin_parity((unsigned)f))mask|=perm(good[f],f&~s);assert(mask==FULL);count+=64;}}assert(count==131072);cout<<"PASS wheel W5 "<<count<<" arbitrary-offset profiles with odd baseline\n";}

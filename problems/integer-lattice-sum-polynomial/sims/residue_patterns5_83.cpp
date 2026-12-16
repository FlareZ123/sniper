#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
Mask xperm(Mask a,int t){if(t&1)a=((a&0x55555555u)<<1)|((a&0xaaaaaaaau)>>1);if(t&2)a=((a&0x33333333u)<<2)|((a&0xccccccccu)>>2);if(t&4)a=((a&0x0f0f0f0fu)<<4)|((a&0xf0f0f0f0u)>>4);if(t&8)a=((a&0x00ff00ffu)<<8)|((a&0xff00ff00u)>>8);if(t&16)a=(a<<16)|(a>>16);return a;}
Mask xsum(Mask a,Mask b){if(!a||!b)return 0;if(a==0xffffffffu||b==0xffffffffu)return 0xffffffffu;if(__builtin_popcount(a)>__builtin_popcount(b))swap(a,b);Mask z=0;while(a&&z!=0xffffffffu){int i=__builtin_ctz(a);a&=a-1;z|=xperm(b,i);}return z;}
vector<Mask> subsetxor(const vector<int>& c){vector<Mask> dp(c.size()+1);dp[0]=1;int n=0;for(int t:c){for(int k=n;k>=0;k--)dp[k+1]|=xperm(dp[k],t);n++;}return dp;}
set<uint64_t> patterns;
uint64_t cases=0,assignments=0;
void process(const vector<int>& mons,int parity){
 array<vector<int>,4> C;int target=0,odd=0;for(int t=1;t<32;t++){int q=parity*(t&1);for(int m:mons)if((t&m)==m)q+=2;q&=7;C[q&3].push_back(t);if(q>=4){target^=t;odd^=1;}}
 array<vector<Mask>,4> dp;array<int,4> n{};for(int i=0;i<4;i++){dp[i]=subsetxor(C[i]);n[i]=C[i].size();}
 vector<vector<Mask>> left(n[0]+1,vector<Mask>(n[1]+1)),right(n[2]+1,vector<Mask>(n[3]+1));for(int a=0;a<=n[0];a++)for(int b=0;b<=n[1];b++)left[a][b]=xsum(dp[0][a],dp[1][b]);for(int c=0;c<=n[2];c++)for(int d=0;d<=n[3];d++)right[c][d]=xperm(xsum(dp[2][c],dp[3][d]),target);
 for(int a=0;a<=n[0];a++)for(int b=0;b<=n[1];b++)for(int c=0;c<=n[2];c++)for(int d=0;d<=n[3];d++)if(((a+b+c+d)&1)==odd && (left[a][b]&right[c][d])){array<int,4> k{a,b,c,d};uint64_t z=0;for(int i=0;i<4;i++){z|=uint64_t(n[i]-k[i])<<(5*i);z|=uint64_t(k[i])<<(5*(i+4));}patterns.insert(z);assignments++;}
 cases++;
}
int main(){
 // parity zero: normalize the alternating polar form to h symplectic pairs, keep all linear parts.
 for(int h=0;h<=2;h++)for(int l=0;l<32;l++){vector<int> mons;for(int i=0;i<h;i++)mons.push_back(3<<(2*i));for(int i=0;i<5;i++)if(l>>i&1)mons.push_back(1<<i);process(mons,0);}
 // parity one: fix t0, normalize the polar form on its four-dimensional kernel.
 // Enumerate all remaining linear, cross and t0 terms; block diagonal changes suffice.
 for(int h=0;h<=2;h++)for(int l=0;l<32;l++)for(int cross=0;cross<16;cross++){vector<int> mons;for(int i=0;i<h;i++)mons.push_back(3<<(2*i+1));for(int i=0;i<5;i++)if(l>>i&1)mons.push_back(1<<i);for(int i=0;i<4;i++)if(cross>>i&1)mons.push_back(1|(2<<i));process(mons,1);}
 cerr<<"normal-form cases "<<cases<<" feasible split counts "<<assignments<<" distinct residue patterns "<<patterns.size()<<"\n";
 for(auto z:patterns){for(int i=0;i<8;i++)cout<<((z>>(5*i))&31)<<(i==7?'\n':' ');}
}

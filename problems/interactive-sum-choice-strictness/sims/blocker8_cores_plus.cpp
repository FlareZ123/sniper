#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <set>
#include <vector>
using namespace std;
// Each palette mask is a union of disjoint color blocks.  Minimal transversals
// in the block hypergraph supply the opposite lists, one per transversal of
// actual colors.  Enumerate explicit weighted blow-ups of small cores.
using Profile=array<int,12>; // 8 sorted palette sizes, cumulative blocker counts <=2,3,4,5
set<Profile> profiles;
int n;vector<int> F,H;int w[9];long long evaluated=0,cores=0;
void inspect(){++evaluated;Profile a{};int j=0;for(int m:F){int z=0;for(int i=0;i<n;i++)if(m>>i&1)z+=w[i];a[j++]=z;}sort(a.begin(),a.begin()+8);if(a[0]<2)return;int c[10]={};for(int m:H){int z=1;for(int i=0;i<n;i++)if(m>>i&1)z*=w[i];if(z){int r=__builtin_popcount((unsigned)m);if(r<2||r>5)return;c[r]+=z;}}int tot=0;for(int i=2;i<=5;i++){tot+=c[i];a[6+i]=tot;}if(tot>65)return;profiles.insert(a);}
void weights(int i,int lim){if(i==n){inspect();return;}for(w[i]=0;w[i]<=lim;w[i]++)weights(i+1,lim);}
void core(int N,vector<int> f,int lim){n=N;F=f;assert(F.size()==8);sort(F.begin(),F.end());if(adjacent_find(F.begin(),F.end())!=F.end())return;H.clear();for(int m=1;m<(1<<n);m++){int privatebits=0;bool ok=true;for(int x:F){int v=m&x;if(!v){ok=false;break;}if(!(v&(v-1)))privatebits|=v;}if(ok&&privatebits==m)H.push_back(m);}++cores;weights(0,lim);}
int bits(initializer_list<int>l){int m=0;for(int x:l)m|=1<<x;return m;}
int main(){vector<int> fano={bits({0,1,2}),bits({0,3,4}),bits({0,5,6}),bits({1,3,5}),bits({1,4,6}),bits({2,3,6}),bits({2,4,5})};
 // One extra palette, with or without a shrunk Fano line.  All extra masks
 // considered, no transitivity assumptions needed.
 for(int variant=0;variant<3;variant++){auto f=fano;if(variant==1)f[0]=bits({0,1});if(variant==2)for(auto&x:f)x^=127;for(int extra=1;extra<128;extra++){auto g=f;g.push_back(extra);core(7,g,3);}}
 // Eight lines of AG(2,3) avoiding origin; take their complements.
 vector<int> aff;for(int a=0;a<3;a++)for(int b=1;b<3;b++){int m=0;for(int x=0;x<3;x++){int y=(a*x+b)%3;int id=3*x+y;assert(id);m|=1<<(id-1);}aff.push_back(255^m);}for(int x=1;x<3;x++){int m=0;for(int y=0;y<3;y++)m|=1<<(3*x+y-1);aff.push_back(255^m);}assert(aff.size()==8);core(8,aff,5);
 // Shrink one affine complement by one block to better fit nonuniform sizes.
 for(int i=0;i<8;i++)for(int j=0;j<8;j++)if(aff[i]>>j&1){auto f=aff;f[i]^=1<<j;core(8,f,3);}
 // Optional additional uniform-core census input: n, complement size,
 // four cumulative counts, eight palette masks.  Counts are recomputed.
 int N,r,tmp;while(cin>>N>>r){for(int j=0;j<4;j++)cin>>tmp;vector<int>f(8);for(int&x:f)cin>>x;core(N,f,3);}
 for(auto a:profiles){for(int i=0;i<12;i++)cout<<a[i]<<(i==11?'\n':' ');}cerr<<"cores="<<cores<<" weight_vectors="<<evaluated<<" profiles="<<profiles.size()<<endl;
}

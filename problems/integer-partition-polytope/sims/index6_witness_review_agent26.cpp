#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
using V=array<int,6>;
const V w={3,5,24,41,42,53};
vector<V> Y;
void gen(int i,int rem,V &a){if(i==5){if(rem%w[i]==0){a[i]=rem/w[i];if(a!=V{1,1,1,1,1,1})Y.push_back(a);}return;} for(a[i]=0;a[i]*w[i]<=rem;++a[i])gen(i+1,rem-a[i]*w[i],a);}
using I=__int128_t;
using R=array<I,10>;
I ab(I a){return a<0?-a:a;}I gcd(I a,I b){a=ab(a);b=ab(b);while(b){I c=a%b;a=b;b=c;}return a;}
struct Basis {array<R,5> rows{}; array<int,5> piv{};int rank=0;
int add(const V &v){R r{};for(int i=0;i<5;i++)r[i]=v[i]-1;r[5+rank]=1;
for(int k=0;k<rank;k++){int p=piv[k];if(!r[p])continue;I a=rows[k][p],b=r[p];for(int j=0;j<10;j++)r[j]=a*r[j]-b*rows[k][j];I g=0;for(auto z:r)g=gcd(g,z);if(g>1)for(auto &z:r)z/=g;}
int p=0;while(p<5&&!r[p])p++;if(p==5){bool pos=true,neg=true;for(int j=0;j<=rank;j++){pos&=r[5+j]>0;neg&=r[5+j]<0;}return pos||neg?1:-1;}
rows[rank]=r;piv[rank]=p;rank++;return 0;}
};
vector<int> masks; uint64_t nodes=0;int dp[4096];
bool dfs(const Basis &B, vector<int> cand,int covered,int left){nodes++;int need=4095^covered;if(dp[need]>left)return false; if(!left)return false;int bit=-1;unsigned mn=cand.size()+1;if(need){for(int i=0;i<12;i++)if(need>>i&1){unsigned n=0;for(int j:cand)n+=masks[j]>>i&1;if(n<mn){mn=n;bit=i;}}if(mn==0)return false;}
vector<int> remaining=cand;for(int j:cand){if(bit>=0&&!(masks[j]>>bit&1))continue;remaining.erase(find(remaining.begin(),remaining.end(),j));Basis T=B;int stat=T.add(Y[j]);if(stat==1){cerr<<"positive circuit at depth "<<B.rank+1<<"\n";return true;}if(stat==0&&left>1&&dfs(T,remaining,covered|masks[j],left-1))return true;}return false;}
int main(){V a{};gen(0,168,a);assert(Y.size()==234);for(auto y:Y){int m=0;for(int i=0;i<6;i++)if(y[i]!=1)m|=1<<(2*i+(y[i]>1));masks.push_back(m);}
int c[6][5]={{-3,0,-11,-4,0},{-1,0,0,0,0},{-23,-11,0,6,31},{-15,-25,-14,2,0},{-30,-50,6,0,85},{-3,-5,0,-5,6}};
for(int i=0;i<6;i++){int count=0,gap=100000;for(auto y:Y)if(y[i]==1){int s=0,k=0;for(int j=0;j<6;j++)if(j!=i)s+=c[i][k++]*(1-y[j]);count++;gap=min(gap,s);}cout<<i<<" deletion "<<count<<" gap "<<gap<<endl;assert(gap>0);}
for(int s=1;s<4096;s++){dp[s]=99;for(int m:masks){int t=s&~m;if(t!=s)dp[s]=min(dp[s],1+dp[t]);}}
vector<int> cands;for(int i=0;i<(int)Y.size();i++)cands.push_back(i); bool found=dfs(Basis{},cands,0,5);cout<<"fiber="<<Y.size()<<" nodes="<<nodes<<" circuit <=5="<<found<<endl;assert(!found);
}

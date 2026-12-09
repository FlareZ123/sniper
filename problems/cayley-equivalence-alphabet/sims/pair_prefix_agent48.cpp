#include <array>
#include <cstdint>
#include <iostream>
#include <algorithm>
using namespace std;
using U=uint32_t;using N=uint64_t;
constexpr int MAX=15;
N cnt[2][MAX+1]{};
U low(int x){return (1u<<x)-1;}
// Even slot 2r inserts a new rank r; odd slot 2r+1 appends old rank r.
constexpr U EVEN=0x55555555u, ODD=0xaaaaaaaau;
U badp(const array<uint8_t,MAX>&w,int n,int k){int last[MAX], second[MAX], mn[MAX];fill(last,last+k,-1);fill(second,second+k,-1);int m=MAX;for(int j=0;j<n;j++){mn[j]=m;m=min<int>(m,w[j]);second[w[j]]=last[w[j]];last[w[j]]=j;}
 U bad=0;for(int d=0;d<k;d++)for(int j=1;j<second[d];j++){int c=w[j],a=mn[j];if(a<c && c<d)bad|=low(2*c+1)&~low(2*a+2);}return bad;}
U badq(const array<uint8_t,MAX>&w,int n,int k){int last[MAX],mn[MAX];fill(last,last+k,-1);int m=MAX;for(int j=0;j<n;j++){mn[j]=m;m=min<int>(m,w[j]);last[w[j]]=j;}
 U bad=0;for(int i=1;i<n-2;i++){int a=mn[i],d=w[i];if(d<a+3)continue;for(int j=i+1;j<n-1;j++){int b=w[j];if(a<b && b+1<d)for(int c=b+1;c<d;c++)if(last[c]>j)bad|=1u<<(2*c+1);}}return bad;}
template<int P>void dfs(array<uint8_t,MAX> w,int n,int k,int limit){U bad=P==0?badp(w,n,k):badq(w,n,k);U avail=low(2*k+1)&~bad;
 if(n+1==limit){cnt[P][k]+=__builtin_popcount(avail&ODD);cnt[P][k+1]+=__builtin_popcount(avail&EVEN);return;}
 while(avail){int slot=__builtin_ctz(avail);avail&=avail-1;int r=slot/2;auto v=w;v[n]=r;if(!(slot&1)){for(int i=0;i<n;i++)v[i]+=(v[i]>=r);dfs<P>(v,n+1,k+1,limit);}else dfs<P>(v,n+1,k,limit);}}
int main(int argc,char**argv){int n=argc>1?atoi(argv[1]):9; if(n<1||n>MAX)return 1; dfs<0>({},0,0,n);dfs<1>({},0,0,n);N sum1=0,sum2=0;for(int k=1;k<=n;k++){cout<<k<<" "<<cnt[0][k]<<" "<<cnt[1][k]<<" "<<int64_t(cnt[0][k]-cnt[1][k])<<"\n";sum1+=cnt[0][k];sum2+=cnt[1][k];}cout<<"n="<<n<<" totals "<<sum1<<" "<<sum2<<" diff "<<int64_t(sum1-sum2)<<endl;}

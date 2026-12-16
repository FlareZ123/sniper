#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <chrono>
#include <fstream>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using U=uint64_t;using R=std::array<int,4>;using A=std::array<unsigned,12>;
struct Hash { size_t operator()(U x)const{x^=x>>30;x*=0xbf58476d1ce4e5b9ull;x^=x>>27;x*=0x94d049bb133111ebull;return x^(x>>31);} };
A decode(U g,int n){A a{};int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if((g>>b)&1){a[i]|=1u<<j;a[j]|=1u<<i;}return a;}
U encode(const A&a,int n,const int*p){U g=0;int b=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,b++)if((a[p[j]]>>p[i])&1)g|=1ull<<b;return g;}
U canon(const A&a,int n){int c[12],p[12],nc[12],m=0;U s[12];for(int i=0;i<n;i++){c[i]=__builtin_popcount(a[i]);p[i]=i;}for(;;){for(int i=0;i<n;i++){U sig=0;for(unsigned t=a[i];t;t&=t-1)sig+=1ull<<(4*c[__builtin_ctz(t)]);s[i]=(U(c[i])<<48)|sig;}std::sort(p,p+n,[&](int i,int j){return s[i]<s[j];});int k=0;for(int j=0;j<n;j++){if(j&&s[p[j]]!=s[p[j-1]])k++;nc[p[j]]=k;}++k;for(int i=0;i<n;i++)c[i]=nc[i];if(k==m)break;m=k;if(k==n)return encode(a,n,p);}
 // Exhaust all permutations of the canonically ordered equitable color blocks.
 // Vertex order within a block can start arbitrary; sort it before next_permutation.
 int lo[12],hi[12];m=0;for(int j=0;j<n;){int k=j+1;while(k<n&&c[p[k]]==c[p[j]])k++;lo[m]=j;hi[m]=k;std::sort(p+j,p+k);m++;j=k;}
 U best=~0ull;
 for(;;){best=std::min(best,encode(a,n,p));int j=m-1;while(j>=0&&!std::next_permutation(p+lo[j],p+hi[j]))j--;if(j<0)break;}
 return best;
}
R add(R a,R b){for(int i=0;i<4;i++)a[i]+=b[i];return a;}
R xmul(R a){return {-a[3],a[0],a[1]-3*a[3],a[2]};}
U pack(R a){U z=0;for(int i=0;i<4;i++){assert(a[i]>=-32768&&a[i]<=32767);z|=U(uint16_t(a[i]))<<(16*i);}return z;}
R unpack(U a){R z;for(int i=0;i<4;i++)z[i]=int16_t(a>>(16*i));return z;}
void dp(const A&a,int n,R*v){v[0]={1,0,0,0};for(unsigned s=1;s<(1u<<n);s++){int i=__builtin_ctz(s);unsigned t=s&(s-1);v[s]=add(v[t],xmul(v[t&a[i]]));}}
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):10;assert(maxn>=1&&maxn<=10);std::vector<U> prev{0};std::ofstream out("golden_full_lib.txt");assert(out);for(int n=1;n<=maxn;n++){std::unordered_set<U,Hash> next;if(n<maxn)next.reserve(n==9?300000:20000);std::unordered_map<U,U,Hash> residues;R v[1<<10];for(U code:prev){A a=decode(code,n-1);dp(a,n-1,v);R b=v[(1u<<(n-1))-1];for(unsigned s=0;s<(1u<<(n-1));s++){U key=pack(add(b,xmul(v[s])));U g=code|(U(s)<<((n-1)*(n-2)/2));residues.emplace(key,g);if(n<maxn){A w=a;w[n-1]=s;for(int j=0;j<n-1;j++)if(s>>j&1)w[j]|=1u<<(n-1);next.insert(canon(w,n));}}}std::vector<std::pair<U,U>> res(residues.begin(),residues.end());std::sort(res.begin(),res.end());for(auto [k,g]:res){auto a=unpack(k);out<<n;for(int x:a)out<<' '<<x;out<<' '<<g<<'\n';}out.flush();fprintf(stderr,"n=%d graphs=%zu residues=%zu\n",n,next.size(),residues.size());if(n<maxn){prev.assign(next.begin(),next.end());std::sort(prev.begin(),prev.end());}}
}

#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <map>
#include <tuple>
#include <vector>
using namespace std;
int n; int a[16],bud[16]; uint32_t all; uint64_t wordCount=0,quotaCount=0;
using Vec=uint64_t;
vector<Vec> mins;
uint32_t success(uint32_t f,int i,Vec v){for(;i<n;i++){int b=(v>>(4*i))&15;int x=a[i];uint32_t p=f&((1u<<(x+1))-1);int y=p?31-__builtin_clz(p):-100;if(y>=x-b)f^=1u<<y;else{uint32_t q=f&~((1u<<(x+1))-1);if(!q)return 0;f^=q&-q;}}return 1;}
void rec(int i,uint32_t f,Vec v){if(i==n){for(int j=1;j<n;j++)if((v>>(4*j))&15)if(success(all,0,v-(1ull<<(4*j))))return;mins.push_back(v);return;}int x=a[i];uint32_t p=f&((1u<<(x+1))-1);int y=p?31-__builtin_clz(p):-1; if(y==x){rec(i+1,f^(1u<<x),v);return;}if(y>=0&&x-y<=i)rec(i+1,f^(1u<<y),v|(Vec(x-y)<<(4*i)));uint32_t q=f&~((1u<<(x+1))-1);if(q)rec(i+1,f^(q&-q),v);}
int C(int q,int h){int b=1;for(int i=1;i<=h;i++)b=b*(q-i+1)/i;return b;}
map<tuple<int,int,Vec>, pair<uint64_t,Vec>> stats;
void test(){wordCount++;mins.clear();rec(0,all,0);if(mins.size()<3)return;int t[16]={};int h=-1,q=0;uint32_t supports=0;for(Vec v:mins){int k=0;for(int j=1;j<n;j++){int b=(v>>(4*j))&15;if(!b)continue;k++;if(t[j]&&t[j]!=b)return;if(!t[j]){q++;t[j]=b;}}if(h<0)h=k;else if(h!=k)return;}if(h<2||h>=q||int(mins.size())!=C(q,h))return;Vec profile=0,w=0;for(int i=0;i<n;i++){profile|=Vec(t[i])<<(4*i);w|=Vec(a[i]+1)<<(4*i);}quotaCount++;auto &s=stats[{q,h,profile}];if(!s.first)s.second=w;s.first++;}
void enumw(int i){if(i==n){test();return;}for(a[i]=0;a[i]<n;a[i]++)enumw(i+1);}
void printVec(Vec v){for(int i=0;i<n;i++)printf("%d%s",int((v>>(4*i))&15),i==n-1?"":" ");}
int main(int argc,char**argv){n=atoi(argv[1]);all=(1u<<n)-1;enumw(0);fprintf(stderr,"n=%d words=%llu quota_words=%llu profiles=%zu\n",n,(unsigned long long)wordCount,(unsigned long long)quotaCount,stats.size());for(auto &[key,val]:stats){auto [q,h,p]=key;printf("q=%d h=%d profile=",q,h);printVec(p);printf(" count=%llu example=",(unsigned long long)val.first);printVec(val.second);puts("");}}

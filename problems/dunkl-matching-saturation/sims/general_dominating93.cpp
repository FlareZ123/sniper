// Independent diagnostic for the arbitrary dominating-perfect-matching theorem.
// This is not a premise of the proof.
#include <algorithm>
#include <array>
#include <bitset>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
constexpr int MaxD=429;
using Row=bitset<MaxD>;
int k,n,d,rankr;uint64_t leaves;int ad[14],ix[1<<14];Row bas[MaxD];pair<int,int> ed[7];
void coeff(Row&r,int dep,int mask){
    if(dep==k){int j=ix[mask];if(j>=0)r.flip(j);return;}
    coeff(r,dep+1,mask|(1<<ed[dep].first));coeff(r,dep+1,mask|(1<<ed[dep].second));
}
void insert(Row r){for(int i=0;i<d;i++)if(r[i]){if(!bas[i][i]){bas[i]=r;++rankr;return;}r^=bas[i];}}
void dfs(int rem,int dep){if(rankr==d)return;if(!rem){++leaves;Row r;coeff(r,0,0);insert(r);return;}
    int a=__builtin_ctz(rem),rr=rem^(1<<a),nbr=rr&ad[a];while(nbr&&rankr<d){int b=__builtin_ctz(nbr);nbr&=nbr-1;ed[dep]={a,b};dfs(rr^(1<<b),dep+1);}}
void add(int a,int b){ad[a]|=1<<b;ad[b]|=1<<a;}
void init(int K){k=K;n=2*k;d=0;fill(ix,ix+(1<<n),-1);for(int m=0;m<(1<<n);m++)if(__builtin_popcount(m)==k){int bal=0;bool ok=true;for(int i=0;i<n;i++){bal+=m>>i&1?1:-1;if(bal<0){ok=false;break;}}if(ok)ix[m]=d++;}assert(d<=MaxD);}
// a mask specifies all four interpair edges, indexed 2*bit_i+bit_j.
const array<int,7> choices{9,6,7,11,13,14,15};
void graph(const vector<int>&masks){fill(ad,ad+n,0);for(int i=0;i<k;i++)add(2*i,2*i+1);int p=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){int m=masks[p++];for(int a=0;a<2;a++)for(int b=0;b<2;b++)if(m&(1<<(2*a+b)))add(2*i+a,2*j+b);}}
bool cut(const vector<int>&masks){for(int s=0;s<(1<<(k-1));s++){
    int g[7]{};int p=0;for(int i=0;i<k;i++)for(int j=i+1;j<k;j++){int m=masks[p++];int crossed=(((s>>i)^(s>>j))&1)?9:6;if(m&crossed){g[i]|=1<<j;g[j]|=1<<i;}}
    int rem=(1<<k)-1,nc=0;while(rem){++nc;if(nc==3)return true;int f=rem&-rem;rem^=f;while(f){int z=__builtin_ctz(f);f&=f-1;int next=g[z]&rem;rem^=next;f|=next;}}}return false;}
int main(int argc,char**argv){int K=argc>1?atoi(argv[1]):4;int samples=argc>2?atoi(argv[2]):0;assert(2<=K&&K<=7);init(K);int p=k*(k-1)/2;uint64_t total=1;for(int i=0;i<p;i++)total*=7;if(samples)total=samples;else if(k>4)return 2;
    mt19937_64 rng(930004);uint64_t pos=0,neg=0,visited=0;
    for(uint64_t a=0;a<total;a++){vector<int>masks(p);uint64_t b=a;for(int i=0;i<p;i++){if(samples){int v=rng()%10;int w=(a%3==0)?v<8?v%2:2+rng()%5:(a%3==1)?rng()%7:v<5?2+rng()%5:rng()%2;masks[i]=choices[w];}else{masks[i]=choices[b%7];b/=7;}}
        bool ob=cut(masks);graph(masks);for(int i=0;i<d;i++)bas[i].reset();rankr=0;leaves=0;dfs((1<<n)-1,0);visited+=leaves;if((rankr==d)==ob){cerr<<"FAIL k="<<k<<" rank="<<rankr<<" cut="<<ob<<" masks:";for(int m:masks)cerr<<" "<<m;cerr<<"\n";return 1;}if(ob)++neg;else ++pos;
    }
    cout<<"k="<<k<<" cases="<<total<<" positive="<<pos<<" negative="<<neg<<" rows="<<visited<<" PASS\n";
}

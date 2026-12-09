// Exact three-step maximum from eight triple seeds on nine points.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
using U = __uint128_t;
constexpr int N=9,M=84;
int v[M],ix[1<<N],A,B,C;
U bits[M], all;
vector<pair<int,int>> pairs[M];
vector<array<unsigned char,M>> gp;
uint64_t nodes[7], leaf_count, hist[85], max2hist[85];
int best=0,bs[8],selected[8];
bool found=false;
inline int lo(U x){uint64_t y=(uint64_t)x;return y?__builtin_ctzll(y):64+__builtin_ctzll((uint64_t)(x>>64));}
inline int pop(U x){return __builtin_popcountll((uint64_t)x)+__builtin_popcountll((uint64_t)(x>>64));}
U step(U s){
    U result=s;
    for(U t=s;t;t&=t-1){
        int i=lo(t);
        for(auto [j,k]:pairs[i]) if(s&bits[j])result|=bits[k];
    }
    return result;
}
void evaluate(U s){
    ++leaf_count;
    U a=step(s), b=step(a), c=step(b);
    int val=pop(c); ++hist[val]; ++max2hist[pop(b)];
    if(val>best){best=val;copy(selected,selected+8,bs);}
    if(c==all)found=true;
}
void dfs(int d,int last,U s,const vector<int>& g){
    ++nodes[d];
    if(found)return;
    if(d==6){evaluate(s);return;}
    // Representatives under the stabilizer of the chosen prefix.
    // The full canonical set has its next member minimal under this stabilizer.
    for(int i=last+1;i<M;i++){
        if(i==A||i==B||i==C)continue;
        int available=0;for(int j=i+1;j<M;j++)if(j!=A&&j!=B&&j!=C)++available;
        if(available<5-d)break;
        bool rep=true;
        for(int h:g)if(gp[h][i]<i){rep=false;break;}
        if(!rep)continue;
        vector<int> g2;g2.reserve(g.size());
        for(int h:g)if(gp[h][i]==i)g2.push_back(h);
        assert(!g2.empty());
        selected[2+d]=i;
        dfs(d+1,i,s|bits[i],g2);
        if(found)return;
    }
}
int main(){
    fill(ix,ix+(1<<N),-1);int cnt=0;
    for(int m=0;m<(1<<N);m++)if(__builtin_popcount((unsigned)m)==3){v[cnt]=m;ix[m]=cnt;bits[cnt]=(U)1<<cnt;++cnt;}
    assert(cnt==M);all=((U)1<<M)-1;
    A=ix[7];B=ix[56];C=ix[448];
    for(int i=0;i<M;i++)for(int j=i+1;j<M;j++)if(!(v[i]&v[j])){
        int k=ix[511^v[i]^v[j]];assert(k>=0);pairs[i].push_back({j,k});
    }
    array<int,N> p; for(int i=0;i<N;i++)p[i]=i;
    do{
        int a=0,b=0,c=0;for(int i=0;i<3;i++){a|=1<<p[i];b|=1<<p[i+3];c|=1<<p[i+6];}
        if(c!=448||!((a==7&&b==56)||(a==56&&b==7)))continue;
        array<unsigned char,M> h;
        for(int i=0;i<M;i++){int m=0;for(int j=0;j<N;j++)if(v[i]&(1<<j))m|=1<<p[j];h[i]=ix[m];}
        gp.push_back(h);
    }while(next_permutation(p.begin(),p.end()));
    assert(gp.size()==432);
    vector<int> g;for(int i=0;i<(int)gp.size();i++)g.push_back(i);
    selected[0]=A;selected[1]=B;
    dfs(0,-1,bits[A]|bits[B],g);
    printf("group=%zu leaves=%llu best=%d found=%d\n",gp.size(),(unsigned long long)leaf_count,best,(int)found);
    printf("nodes");for(auto x:nodes)printf(" %llu",(unsigned long long)x);puts("");
    printf("best masks");for(int i=0;i<8;i++)printf(" %d",v[bs[i]]);puts("");
    printf("third hist");for(int i=0;i<=M;i++)if(hist[i])printf(" %d:%llu",i,(unsigned long long)hist[i]);puts("");
    printf("second hist");for(int i=0;i<=M;i++)if(max2hist[i])printf(" %d:%llu",i,(unsigned long long)max2hist[i]);puts("");
    assert(!found&&best==77&&leaf_count==5358978&&hist[77]==21&&max2hist[44]==25);
    for(int i=45;i<=M;i++)assert(max2hist[i]==0);
    U s=0;for(int m:{7,56,11,28,97,224,388,400})s|=bits[ix[m]];
    U a=step(s),b=step(a),c=step(b);
    assert(pop(a)==19&&pop(b)==43&&pop(c)==77&&step(c)==all);
    for(int extra:{133,322})assert(step(step(step(s|bits[ix[extra]])))==all);
    puts("PASS");
}

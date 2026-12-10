#include <array>
#include <vector>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cassert>
using I=int64_t;
const int N=10;
I sp[N][1<<N];
uint64_t cnt[N];
int h,nmax;
std::vector<int> cliques[N];
int pc(int x){return __builtin_popcount((unsigned)x);}
void dfs(int n){
    ++cnt[n];
    if(n==nmax)return;
    int sz=1<<n;
    for(int S:cliques[n]){
        int d=pc(S);
        for(int mask=0;mask<sz;mask++){
            if(pc(mask)%2==0){sp[n+1][mask]=(h-d)*sp[n][mask];assert(sp[n+1][mask]!=0);}
            else{
                I sum=0;
                for(int s=S;s;s&=s-1)sum+=sp[n][mask^(s&-s)];
                assert(sum!=0);
                sp[n+1][mask|sz]=-sum;
            }
        }
        if(n+1<nmax){
            auto &dst=cliques[n+1];dst.clear();
            for(int t:cliques[n])dst.push_back(t);
            dst.push_back(sz);
            for(int t=S;t;t=(t-1)&S)if(pc(t)<=2)dst.push_back(t|sz);
        }
        dfs(n+1);
    }
}
int main(){
    const uint64_t expected[]={0,1,1,3,17,152,1943,33274,727806,19593811};
    for(int H:{12,16,18,24}){
        h=H;nmax=(h==12||h==18)?8:9;
        I bound=1;for(int i=0;i<nmax;i++){assert(bound<=INT64_MAX/h);bound*=h;}
        for(auto &c:cnt)c=0;
        sp[1][0]=h;cliques[1]={1};dfs(1);
        printf("PASS h=%d:",h);for(int i=1;i<=nmax;i++){assert(cnt[i]==expected[i]);printf(" %d:%llu",i,(unsigned long long)cnt[i]);}puts("");
    }
}

#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdio>
#include <vector>
using namespace std;
constexpr int V=8,H=6,ALL=(1<<V)-1;
vector<int> triples;
int cur[H],deg[V]={};
uint64_t total=0,covered=0,connected=0,hall=0,gain=0,critical=0;
inline int pc(int x){return __builtin_popcount((unsigned)x);}
bool fullclosure(int seed) {
    int s=seed;
    while(true){
        int old=s;
        for(int e:cur) if(pc(e&s)>=2) s|=e;
        if(s==ALL)return true;
        if(s==old)return false;
    }
}
void check(int mask){
    ++total;
    if(mask!=ALL)return;
    ++covered;
    int reach=cur[0];
    while(true){
      int old=reach;
      for(int e:cur)if(e&reach)reach|=e;
      if(reach==old)break;
    }
    if(reach!=ALL)return;
    ++connected;
    int U[1<<H]={};
    for(int q=1;q<(1<<H);++q){
        int bit=__builtin_ctz((unsigned)q);
        U[q]=U[q&(q-1)]|cur[bit];
        if(pc(U[q])<pc(q)+2)return;
    }
    ++hall;
    for(int s=0;s<=ALL;++s)if(pc(s)==3 && fullclosure(s)){
        ++gain;return;
    }
    ++critical;
    int centers=0;
    for(int u=0;u<V;++u){
        assert(deg[u]==2 || deg[u]==3);
        if(deg[u]==3) centers|=1<<u;
    }
    assert(pc(centers)==2);
    int parts[ALL+1]={}, used=0, cnt=0;
    for(int e:cur){
        assert(pc(e&centers)==1);
        int pair=e&~centers;
        if(!parts[pair]){
            assert(!(used&pair));
            used|=pair; ++cnt;
        }
        assert(!(parts[pair]&(e&centers)));
        parts[pair]|=e&centers;
    }
    assert(cnt==3 && (used|centers)==ALL);
    for(int part:parts) assert(part==0 || part==centers);
}
void dfs(int i,int start,int mask){
    if(i==H){check(mask);return;}
    if(V-pc(mask)>3*(H-i))return;
    for(int j=start;j<=(int)triples.size()-(H-i);++j){
        int e=triples[j];bool ok=true;
        for(int u=0;u<V;++u) if((e>>u&1)&&deg[u]==3){ok=false;break;}
        if(!ok)continue;
        cur[i]=e;
        for(int u=0;u<V;++u)if(e>>u&1)++deg[u];
        dfs(i+1,j+1,mask|e);
        for(int u=0;u<V;++u)if(e>>u&1)--deg[u];
    }
}
int main(){
    for(int s=0;s<=ALL;++s) if(pc(s)==3)triples.push_back(s);
    dfs(0,0,0);
    printf("V=%d H=%d leaves=%llu covered=%llu connected=%llu Hall=%llu seed<=3=%llu critical=%llu\n",V,H,(unsigned long long)total,(unsigned long long)covered,(unsigned long long)connected,(unsigned long long)hall,(unsigned long long)gain,(unsigned long long)critical);
    assert(critical==420);
}

// Relaxed exact bounded-span candidates, minimal-suffix compact trie.
// Standard C++17; all certificate inequalities checked using integer arithmetic.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <queue>
#include <vector>
#include <unordered_map>
#include <cstdlib>
using namespace std;
using U=uint32_t; using Q=uint64_t;
struct Node{U first=0,mask=0,fail=0,out=0;};
static_assert(sizeof(Node)==16);
vector<Node> nodes; vector<Q> patterns; int K,cap,a[32];Q total=0,dominated=0;
int pc(U x){return __builtin_popcount(x);}
int ctz(U x){return __builtin_ctz(x);}
void enumerate(int k,int p,int sum,int w,Q code){
    const int T=(k*k-1)/2;
    if(p==k){int diff=T-w;if(diff%k)return;int b=diff/k,e=k+1-b-sum;if(e<0)return;++total;
        if(e==2){++dominated;return;}
        int s=0,z=0;
        for(int d=1;d<k-1;++d){int x=a[k-d];s+=x;z+=d*x;
            if(d%2==0){int l=d+1,B=(l*l-1)/2-z;if(B>=0&&B%l==0&&l+1-B/l-s==e){++dominated;return;}}}
        const int bits=sum+k-1;assert(bits>0&&bits<=2*K&&2*K+12<64);
        patterns.push_back((code<<(64-bits))|(Q(k-1)<<6)|e);return;}
    for(int x=0;x+sum<=k+1&&w+(k-p)*x<=T;++x){a[p]=x;enumerate(k,p+1,sum+x,w+(k-p)*x,(code<<(x+1))|(((1ULL<<x)-1)<<1));}
}
int len(Q x){return (x>>6)&63;}
int sym(Q x,int bitpos){Q y=x<<bitpos;return __builtin_clzll(~y);}
void build(U v,U lo,U hi,int depth,int bitpos){
    while(lo<hi&&len(patterns[lo])==depth){nodes[v].out|=1U<<(patterns[lo]&63);++lo;}
    if(lo==hi)return;
    U begins[32],ends[32];int symbols[32],nc=0;U mask=0;
    while(lo<hi){int c=sym(patterns[lo],bitpos);assert(c<=cap&&!(mask&(1U<<c)));U r=lo+1;
        while(r<hi&&sym(patterns[r],bitpos)==c)++r;
        begins[nc]=lo;ends[nc]=r;symbols[nc++]=c;mask|=1U<<c;lo=r;}
    U first=nodes.size();assert(nodes.size()+nc<=nodes.capacity());nodes.resize(nodes.size()+nc);nodes[v].first=first;nodes[v].mask=mask;
    for(int i=0;i<nc;++i)build(first+i,begins[i],ends[i],depth+1,bitpos+symbols[i]+1);
}
U go(U v,int c){U bit=1U<<c;for(;;){U m=nodes[v].mask;if(m&bit)return nodes[v].first+pc(m&(bit-1));if(!v)return 0;v=nodes[v].fail;}}
int reward(U v,int c){return pc(nodes[v].out&((1U<<c)-1))-1;}
int main(int argc,char**argv){
    K=argc>1?stoi(argv[1]):15;assert(K>=3&&K<=23&&K%2==1);cap=K+2;
    size_t maxpatterns=K>=17?70000000:6000000,maxnodes=K>=17?150000000:15000000;
    patterns.reserve(maxpatterns);
    // k=1 short witness offset 2 is always included as a relaxation.
    total=dominated=1;
    for(int k=3;k<=K;k+=2){enumerate(k,1,0,0,0);cerr<<"k="<<k<<" raw="<<total<<" minimal="<<patterns.size()<<" dominated="<<dominated<<"\n";assert(patterns.size()<=maxpatterns);}
    sort(patterns.begin(),patterns.end());nodes.reserve(maxnodes);nodes.emplace_back();nodes[0].out=1U<<2;
    build(0,0,patterns.size(),0,0);cerr<<"nodes="<<nodes.size()<<"\n";
    vector<Q>().swap(patterns);
    // Aho-Corasick failure links, breadth first, only two depth layers kept.
    vector<U> layer,next;for(U bits=nodes[0].mask;bits;bits&=bits-1){int c=ctz(bits);U u=go(0,c);nodes[u].out|=nodes[0].out;layer.push_back(u);}
    unsigned depth=1;
    while(!layer.empty()){next.clear();for(U v:layer){U child=nodes[v].first;for(U bits=nodes[v].mask;bits;bits&=bits-1,++child){int c=ctz(bits);U f=go(nodes[v].fail,c);nodes[child].fail=f;nodes[child].out|=nodes[f].out;next.push_back(child);}}
        cerr<<"depth="<<depth++<<" states="<<layer.size()<<"\n";layer.swap(next);}
    vector<U>().swap(layer);vector<U>().swap(next);
    // Queue relaxation. Upper bit of p indicates already queued.
    const size_t N=nodes.size();vector<uint8_t> p(N,0);deque<U> work;Q updates=0,processed=0;
    auto relax=[&](U v){int pv=p[v]&127;for(int c=0;c<=cap;++c){int val=pv+reward(v,c);if(val<=0)continue;U u=go(v,c);if(val>(p[u]&127)){if(val>=127){cerr<<"potential overflow, not certified\n";exit(2);}if(!(p[u]&128))work.push_back(u);p[u]=uint8_t(128|val);++updates;}}};
    for(U v=0;v<N;++v)if(pc(nodes[v].out)>1)relax(v);
    cerr<<"initial queue="<<work.size()<<" updates="<<updates<<"\n";
    while(!work.empty()){U v=work.front();work.pop_front();p[v]&=127;relax(v);++processed;}
    cerr<<"queue processed="<<processed<<" updates="<<updates<<"\n";
    Q checked=0,trivial=0;int maxp=0;
    for(U v=0;v<N;++v){maxp=max(maxp,int(p[v]));assert(p[v]<128);if(!p[v]&&pc(nodes[v].out)<=1){trivial+=cap+1;continue;}
        for(int c=0;c<=cap;++c){assert(int(p[go(v,c)])>=int(p[v])+reward(v,c));++checked;}}
    assert(checked+trivial==Q(N)*(cap+1));
    cout<<"PASS relaxed K="<<K<<" raw_patterns="<<total<<" dominated="<<dominated<<" states="<<N<<" edges="<<checked+trivial<<" explicit="<<checked<<" trivial="<<trivial<<" updates="<<updates<<" maxpotential="<<maxp<<"\n";
    // Explore all low-mass prefixes whose total reduced slack is within budget.
    // The final cap symbol supplies the last up-run and returns to root.
    auto cost=[&](U v,int c){U u=go(v,c);int z=int(p[u])-int(p[v])-reward(v,c);assert(z>=0);return z;};
    cerr<<"root potential="<<int(p[0])<<"\n";
    int limit=argc>2?stoi(argv[2]):18,B=argc>3?stoi(argv[3]):0,masscap=limit+2;
    using M=unordered_map<Q,uint16_t>;
    M current,nextmap;current.emplace(0,0);
    int prefix=argc>4?stoi(argv[4]):0;
    M frontier=current;
    for(int pre=0;pre<prefix;++pre){M nf;for(auto &kv:frontier){U v=kv.first>>8;int slack=kv.first&255;for(int c=0;c<=cap;++c){U u=go(v,c);int z=slack+cost(v,c);if(z<=B){Q key=(Q(u)<<8)|z;nf.emplace(key,0);current.emplace(key,0);}}}frontier.swap(nf);}
    cerr<<"prefix starts="<<current.size()<<"\n";
    for(int n=0;n<=limit;++n){
        int best=1000000,minmass=1000000,minslack=1000000;Q accepted=0,partial=0;
        for(auto &kv:current){U v=kv.first>>8;int slack=kv.first&255,mass=kv.second;
            if(mass<=n+2){++partial;minslack=min(minslack,slack);int z=slack+cost(v,cap);best=min(best,z);if(z<=B){minmass=min(minmass,mass);++accepted;}}}
        cout<<"LOWMASS n="<<n<<" budget="<<B<<" states="<<current.size()<<" best_close_slack="<<best<<" accepted="<<accepted<<" minmass="<<minmass<<" partial="<<partial<<" minslack="<<minslack<<endl;
        if(n==18||n==20){
            // Prefix length is over-approximated by all starts of length <=prefix.
            // Try all tails of at most prefix arbitrary run symbols, then final cap.
            Q tries=0,passed=0;int besttail=1000000;
            auto search_tail=[&](auto&& self,U v,int slack,int left)->void{
                ++tries;int z=slack+cost(v,cap);besttail=min(besttail,z);
                if(z<=B){++passed;return;}if(!left)return;
                for(int c=0;c<=cap;++c){int q=slack+cost(v,c);if(q<=B)self(self,go(v,c),q,left-1);}
            };
            for(auto &kv:current)if(kv.second<=n+2)search_tail(search_tail,kv.first>>8,kv.first&255,prefix);
            cout<<"LOWMASS_TAIL n="<<n<<" budget="<<B<<" prefix_tail_max="<<prefix<<" tried="<<tries<<" passed="<<passed<<" best_tail_close="<<besttail<<endl;
        }
        if(n==limit)break;nextmap.clear();
        for(auto &kv:current){U v=kv.first>>8;int slack=kv.first&255,mass=kv.second;
            for(int c=0;c<=cap&&mass+c<=masscap;++c){U u=go(v,c);int z=slack+int(p[u])-int(p[v])-reward(v,c);assert(z>=slack);if(z>B)continue;Q key=(Q(u)<<8)|z;uint16_t val=mass+c;auto it=nextmap.find(key);if(it==nextmap.end())nextmap.emplace(key,val);else it->second=min(it->second,val);}}
        current.swap(nextmap);
    }

}

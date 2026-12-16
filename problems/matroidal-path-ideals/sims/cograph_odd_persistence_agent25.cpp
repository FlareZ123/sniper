// Independent diagnostic for the zero/one-slack descent theorems.
// g++ -O3 -std=c++17 cograph_persistence.cpp -o check && ./check [seed]
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <random>
#include <vector>
using namespace std;
using U=uint32_t;
static int pop(U s){return __builtin_popcount(s);}
static int bit(U s){return __builtin_ctz(s);}
struct Stats{uint64_t graphs=0,subsets=0,witness[2]={},interval=0,boundary=0,lower=0,ext=0,limited[2]={},odd=0,odd_bad=0;};
// Random labeled cotrees, biased to include very unbalanced decompositions.
void gen(vector<U>& adj,int lo,int hi,mt19937_64& rng,int mode,int root=-1){
    if(hi-lo<=1)return;
    int mid=lo+1+rng()%(hi-lo-1);
    if(mode==1 && rng()%3==0)mid=lo+1;
    if(mode==2 && rng()%3==0)mid=hi-1;
    int join=root>=0?root:int(rng()%2);
    if(join)for(int i=lo;i<mid;i++)for(int j=mid;j<hi;j++)adj[i]|=1u<<j,adj[j]|=1u<<i;
    gen(adj,lo,mid,rng,mode);gen(adj,mid,hi,rng,mode);
}
void check(const vector<U>& adj,Stats& st){
    const int n=adj.size();const U N=1u<<n, all=N-1;
    vector<uint8_t> pc(N),ep(size_t(N)*n,100),components(N),weight(N),mx(N);
    vector<U> mn(N),ma(N);
    // Endpoint DP: append an adjacent vertex to the current path or start a new path.
    // It directly enumerates ordered path covers, without a cotree recurrence.
    for(U s=1;s<N;s++){
        int best=100;
        for(U t=s;t;t&=t-1){int v=bit(t);U u=s^(1u<<v);int val=pc[u]+1;
            for(U w=adj[v]&u;w;w&=w-1)val=min(val,int(ep[size_t(u)*n+bit(w)]));
            ep[size_t(s)*n+v]=val;best=min(best,val);}
        pc[s]=best;
        // Independent connectivity and extremal-component score.
        U todo=s;int c=0;
        while(todo){++c;U seen=0,front=todo&-todo;while(front){int v=bit(front);front&=front-1;if(seen&(1u<<v))continue;seen|=1u<<v;front|=adj[v]&todo&~seen;}todo&=~seen;}
        components[s]=c;weight[s]=pop(s)+c;int val=weight[s];U lo=s,hi=s;
        for(U t=s;t;t&=t-1){U a=s^(1u<<bit(t));if(mx[a]>val){val=mx[a];lo=mn[a];hi=ma[a];}else if(mx[a]==val){lo&=mn[a];hi|=ma[a];}}
        mx[s]=val;mn[s]=lo;ma[s]=hi;
        assert(mx[s]==pop(s)+pc[s]);assert(weight[lo]==val&&weight[hi]==val);
    }
    // L_k(mask): maximum size of a subset coverable by k paths; subset-max transform.
    vector<vector<uint8_t>> L(n+1,vector<uint8_t>(N));
    for(int k=1;k<=n;k++){auto& l=L[k];for(U s=1;s<N;s++)if(pc[s]<=k)l[s]=pop(s);
        for(int v=0;v<n;v++)for(U s=0;s<N;s++)if(s&(1u<<v))l[s]=max(l[s],l[s^(1u<<v)]);}
    struct W{int slack,t,p,j,need;};vector<W> witnesses;
    // 'need' is minimum outside factor size m (m>=1) for the extension condition.
    // A witness can be used at every m >= need. Store min need for each rank/slack/p.
    const int INF=1000;vector<int> need(2*(2*n+2)*(n+1),INF);
    auto index=[&](int slack,int t,int p){return (slack*(2*n+2)+t)*(n+1)+p;};
    for(U s=1;s<N;s++){
        const int a=pop(s),p=pc[s],cost=a+p;U d0=0,d1=0;bool valid0=false,valid1=false;
        for(U w=all^s;w;w&=w-1){U x=w&-w;int inc=pop(s|x)+pc[s|x]-cost;assert(0<=inc&&inc<=2);
            if(inc>=1)d0|=x;else valid0=true;
            if(inc==2)d1|=x;else valid1=true;}
        for(int slack=0;slack<=1;slack++){
            int t=cost-1+slack,b=p-2+slack,k=p-1+slack;
            if(b<0||t<2||2*a<t||a>t-1||k<1)continue;
            U d=slack?d1:d0;
            if(L[k][s|d]<a+1)continue;
            bool valid=slack?valid1:valid0;int m=max(1,b+(!valid));
            int j=components[slack?mn[s]:ma[s]];
            assert(j>=1&&j>=p&&t>=2*j-1+slack);
            witnesses.push_back({slack,t,p,j,m});st.witness[slack]++;
            if(m<j-2+slack)st.limited[slack]++;
            if(m==b)st.ext++;
            int &v=need[index(slack,t,p)];v=min(v,m);
        }
    }
    for(auto w:witnesses){int s=w.slack,t=w.t,p=w.p,j=w.j,m=w.need;
        // Exact same-p compressed interval, including tight extension budgets.
        for(int u=2*j-1+s;u<=t;u++){assert(need[index(s,u,p)]<=m);st.interval++;}
        if(!s){assert(j>=2);assert(need[index(1,2*j-2,p-1)]<=m);st.boundary++;}
        // Below the interval, the proof gives a slack-one witness with <= p paths.
        for(int u=2;u<2*j-1+s;u+=2){bool ok=false;for(int q=1;q<=p;q++)ok|=need[index(1,u,q)]<=m;assert(ok);st.lower++;}
    }
    for(auto w:witnesses)if(w.t%2==1 && w.t>=7){for(int u=5;u<w.t;u+=2){bool ok=false;for(int sl=0;sl<2;sl++)for(int q=1;q<=n;q++)ok|=need[index(sl,u,q)]<=w.need;st.odd++;if(!ok){st.odd_bad++;cout<<"ODD FAIL t="<<w.t<<" u="<<u<<" slack="<<w.slack<<" p="<<w.p<<" j="<<w.j<<" m="<<w.need<<" n="<<n<<" adj=";for(auto a:adj)cout<<a<<",";cout<<endl;exit(2);}}}
    st.graphs++;st.subsets+=N-1;
}
int main(int argc,char**argv){uint64_t seed=argc>1?stoull(argv[1]):251203;mt19937_64 rng(seed);Stats st;
    // Deliberately larger than the previous all-small-cograph census. Root union
    // is the generic complement component of the outer connected join.
    for(auto [n,count]:vector<pair<int,int>>{{10,1000},{12,800},{14,350},{16,100},{18,12}}){
        for(int i=0;i<count;i++){vector<U> adj(n);gen(adj,0,n,rng,i%3,0);check(adj,st);}
        cout<<"n="<<n<<" graphs="<<st.graphs<<" subsets="<<st.subsets
            <<" slack0="<<st.witness[0]<<" slack1="<<st.witness[1]
            <<" budget_limited0="<<st.limited[0]<<" budget_limited1="<<st.limited[1]
            <<" tight_extensions="<<st.ext<<" interval_checks="<<st.interval
            <<" boundary_checks="<<st.boundary<<" lower_checks="<<st.lower<<" odd_checks="<<st.odd<<" odd_bad="<<st.odd_bad<<" PASS\n"<<flush;
    }
}

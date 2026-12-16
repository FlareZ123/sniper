// g++ -O3 -std=c++20 ConductanceDense3.cpp -o dense3 && ./dense3
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <unordered_set>
#include <vector>
using namespace std;
constexpr int N=17;
using Mask=uint32_t;
using Graph=array<Mask,N>;
using Part=array<Mask,N>;
struct Key {
    array<uint64_t,3> w{};
    bool operator==(const Key&) const = default;
    bool operator<(const Key& k) const {return w<k.w;}
};
struct Hash {
    size_t operator()(const Key& k) const {
        uint64_t h=0x9e3779b97f4a7c15ULL;
        for(auto v:k.w){v^=v>>30;v*=0xbf58476d1ce4e5b9ULL;v^=v>>27;
            v*=0x94d049bb133111ebULL;v^=v>>31;h^=v+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2);}
        return h;
    }
};
int pop(Mask x){return __builtin_popcount(x);}
int bit(Mask x){return __builtin_ctz(x);}
Mask low(Mask x){return x&-x;}
Key encode(const Graph& g,const Part& p,int n){
    Key k;int j=0;
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)
        if(g[bit(p[a])]&p[b])k.w[j/64]|=1ULL<<(j%64);
    return k;
}
Graph decode(const Key& k,int n){
    Graph g{};int j=0;
    for(int a=0;a<n;a++)for(int b=a+1;b<n;b++,j++)
        if((k.w[j/64]>>(j%64))&1ULL){g[a]|=1U<<b;g[b]|=1U<<a;}
    return g;
}
// Canonical ordered partition refinement, followed by exhaustive individualization.
int refine(const Graph& g,Part& p,int c){
    for(;;){Part out{};int nc=0;
        for(int i=0;i<c;i++){
            Mask cell=p[i];if(pop(cell)==1){out[nc++]=cell;continue;}
            array<pair<uint64_t,Mask>,N> sig{};int s=0;
            for(Mask rem=cell;rem;rem^=low(rem)){
                int v=bit(rem);uint64_t x=0;
                for(int j=0;j<c;j++)x=(x<<2)|pop(g[v]&p[j]);
                sig[s++]={x,1U<<v};
            }
            sort(sig.begin(),sig.begin()+s,[](auto a,auto b){return a.first<b.first;});
            for(int j=0;j<s;j++)if(j==0||sig[j].first!=sig[j-1].first)out[nc++]=sig[j].second;
                else out[nc-1]|=sig[j].second;
        }
        p=out;if(nc==c)return c;c=nc;
    }
}
void canonrec(const Graph& g,Part p,int c,int n,Key& best,bool& have){
    c=refine(g,p,c);
    if(c==n){Key k=encode(g,p,n);if(!have||k<best){best=k;have=true;}return;}
    int i=-1;
    for(int j=0;j<c;j++)if(pop(p[j])>1&&(i<0||pop(p[j])<pop(p[i])))i=j;
    Mask cell=p[i];
    for(Mask rem=cell;rem;rem^=low(rem)){
        Mask v=low(rem);Part next=p;
        for(int j=c;j>i+1;j--)next[j]=next[j-1];
        next[i]=v;next[i+1]=cell^v;canonrec(g,next,c+1,n,best,have);
    }
}
Key canon(const Graph& g,int n){
    Part p{};for(int i=0;i<n;i++)p[pop(g[i])]|=1U<<i;
    int c=0;for(int i=0;i<4;i++)if(p[i])p[c++]=p[i];
    Key best;bool have=false;canonrec(g,p,c,n,best,have);return best;
}
vector<Key> extend(const vector<Key>& prev,int n){
    unordered_set<Key,Hash> out;out.reserve(prev.size()*6);
    for(const Key& k:prev){auto g=decode(k,n-1);Mask avail=0;
        for(int i=0;i<n-1;i++)if(pop(g[i])<3)avail|=1U<<i;
        auto add=[&](Mask a){Graph h=g;h[n-1]=a;
            for(Mask rem=a;rem;rem^=low(rem))h[bit(rem)]|=1U<<(n-1);
            out.insert(canon(h,n));};
        for(Mask x=avail;x;x^=low(x)){Mask a=low(x);add(a);
            for(Mask y=x^a;y;y^=low(y)){Mask b=low(y);add(a|b);
                for(Mask z=y^b;z;z^=low(z))add(a|b|low(z));}}
    }
    vector<Key> v(out.begin(),out.end());sort(v.begin(),v.end());return v;
}
int matchrec(const Graph& g,Mask avail,vector<int8_t>& memo){
    if(!avail)return 0;auto& x=memo[avail];if(x>=0)return x;
    int v=bit(avail);Mask r=avail^low(avail);int best=matchrec(g,r,memo);
    for(Mask s=g[v]&r;s;s^=low(s))best=max(best,1+matchrec(g,r^low(s),memo));
    return x=best;
}
int matching(const Graph& g,int n){vector<int8_t> memo(1U<<n,-1);return matchrec(g,(1U<<n)-1,memo);}
using Frac=pair<int,int>;
uint64_t cuts=0;
Frac score(const Graph& H,int n){
    Mask lim=1U<<n,half=lim>>1;Graph G{};int m2=0;
    for(int v=0;v<n;v++){G[v]=((lim-1)^(1U<<v))^H[v];m2+=pop(G[v]);}
    // One representative of each complementary pair of nontrivial cuts.
    static array<uint16_t,1U<<(N-1)> vol,cross;vol[0]=cross[0]=0;int a=1,b=1;
    for(Mask s=1;s<half;s++){
        int v=bit(s);Mask t=s^low(s);int d=pop(G[v]);
        vol[s]=vol[t]+d;cross[s]=cross[t]+d-2*pop(G[v]&t);cuts++;
        int denom=min<int>(vol[s],m2-vol[s]),c=cross[s];
        if(denom==0||9*c<=5*denom)return {0,1};
        if(c*b<a*denom){a=c;b=denom;}
    }
    int g=gcd(a,b);return {a/g,b/g};
}
struct Type {int n,q;Graph g;};
int main(){
    vector<Type> types;vector<Key> keys{Key{}};
    const int connected[]={0,1,1,2,6,10,29,64,194,531,1733,5524,19430,69322};
    for(int n=1;n<=13;n++){
        if(n>1)keys=extend(keys,n);assert(keys.size()==size_t(connected[n]));
        cout<<"connected "<<n<<" "<<keys.size()<<"\n";
        for(auto& k:keys){auto g=decode(k,n);types.push_back({n,matching(g,n),g});}
    }
    const int orders[]={2,3,4,5,6,7,8,9,10,11,13,15,17};
    const int totals[]={2,4,11,23,62,150,424,1165,3547,10946,124380,2378,35};
    const int highs[]={1,2,3,11,6,30,4,33,1,31,29,12,2};
    set<Frac> values;
    for(int i=0;i<13;i++){
        int n=orders[i],maxq=n==17?2:n==15?4:n/2;
        uint64_t total=0,high=0;map<Frac,uint64_t> hist;Graph H{};
        function<void(int,int,int)> go=[&](int size,int lo,int q){
            if(size==n){total++;auto f=score(H,n);if(f.first){high++;hist[f]++;values.insert(f);}return;}
            for(int j=lo;j<(int)types.size();j++){
                auto& t=types[j];if(size+t.n>n)break;if(q+t.q>maxq)continue;
                for(int v=0;v<t.n;v++)H[size+v]=t.g[v]<<size;
                go(size+t.n,j,q+t.q);
                for(int v=0;v<t.n;v++)H[size+v]=0;
            }
        };
        go(0,0,0);assert(total==uint64_t(totals[i])&&high==uint64_t(highs[i]));
        cout<<"order "<<n<<" candidates "<<total<<" high "<<high<<" :";
        for(auto [f,c]:hist)cout<<" "<<f.first<<"/"<<f.second<<"="<<c;
        cout<<"\n";
    }
    const set<Frac> expected={{53,95},{19,34},{71,127},{23,41},{9,16},{13,23},{55,97},{4,7},{27,47},{41,71},{7,12},{17,29},{29,49},{3,5},{19,31},{5,8},{7,11},{11,17},{2,3},{5,7},{3,4},{1,1}};
    assert(values==expected);cout<<"PASS "<<values.size()<<" values; "<<cuts<<" exact cut representatives\n";
}

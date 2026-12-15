// Exhaustively check the new inequalities and equality characterizations.
// No isomorphism reduction: all labeled graphs, all small fixed partitions.
// C++17; default all partitions through order 6, degree partitions through 7.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <vector>
using namespace std;
using G=array<int,8>;
int pc(int a){return __builtin_popcount((unsigned)a);}
int bit(int a){return __builtin_ctz((unsigned)a);}
struct Opt {int roman, total;};
Opt exact(const G& g,int n){
    int full=(1<<n)-1, neigh[256]={0};
    Opt o{n,n+1};
    for(int s=1;s<=full;s++){
        int i=bit(s);
        neigh[s]=neigh[s&(s-1)]|g[i];
        o.roman=min(o.roman,2*pc(s)+pc(full&~(s|neigh[s])));
        if(neigh[s]==full)o.total=min(o.total,pc(s));
    }
    return o;
}
int matching_number(const G& q,int k){
    int dp[256]={0};
    for(int s=1;s<(1<<k);s++){
        int i=bit(s), t=s&(s-1);
        dp[s]=dp[t];
        for(int p=q[i]&t;p;p&=p-1)dp[s]=max(dp[s],1+dp[t&~(1<<bit(p))]);
    }
    return dp[(1<<k)-1];
}
bool matching(const G& g,int mask){
    for(int p=mask;p;p&=p-1)if(pc(g[bit(p)]&mask)!=1)return false;
    return true;
}
bool cycle5(const G& g,int mask){
    if(pc(mask)!=5)return false;
    for(int p=mask;p;p&=p-1)if(pc(g[bit(p)]&mask)!=2)return false;
    return true;
}
struct Counts {uint64_t cases=0,rtight=0,tadmiss=0,ttight=0,rcorrected=0,tcorrected=0;};
void test(const G& g,const Opt& a,int n,const G& labels,int k,bool degree,Counts& c){
    G blocks{},q{},h=g;
    for(int i=0;i<n;i++)blocks[labels[i]]|=1<<i;
    int s1=0,s2=0,single=0;
    for(int i=0;i<k;i++){
        int m=pc(blocks[i]);s1+=(m==1);s2+=(m==2);
        if(m==1)single|=blocks[i];
    }
    for(int i=0;i<n;i++){
        h[i]^=blocks[labels[i]]^(1<<i);
        for(int p=g[i];p;p&=p-1){
            int j=bit(p),a=labels[i],b=labels[j];
            if(a!=b && (pc(blocks[a])>1 || pc(blocks[b])>1))q[a]|=1<<b;
        }
    }
    const Opt b=exact(h,n);
    int nu=matching_number(q,k), R=n+3*k-2*s1-s2,T=n+2*k-s1;
    bool re=(nu==0),te=(nu==0);
    for(int i=0;i<k;i++){
        int mask=blocks[i],m=pc(mask);
        if(m>=3)re&=matching(g,mask)||matching(h,mask)||cycle5(g,mask);
        if(m>=2)te&=(m>=4&&(matching(g,mask)||matching(h,mask)));
    }
    for(int p=single;p;p&=p-1)re&=(pc(g[bit(p)]&single)<=1);
    te&=matching(g,single);
    auto require=[&](bool ok,const char* why){
        if(!ok){
            cerr<<"FAIL "<<why<<" n="<<n<<" degree="<<degree<<" g=";
            for(int i=0;i<n;i++)cerr<<g[i]<<",";
            cerr<<" labels=";for(int i=0;i<n;i++)cerr<<labels[i]<<",";
            cerr<<" R="<<a.roman+b.roman<<" T="<<a.total+b.total<<" nu="<<nu<<"\n";
            exit(1);
        }
    };
    c.cases++;
    require(a.roman+b.roman<=R-nu,"Roman matching correction");
    require((a.roman+b.roman==R)==re,"Roman equality iff");
    c.rtight+=(a.roman+b.roman==R);
    c.rcorrected+=(nu>0);
    if(degree){
        bool no_cross=true,large_ok=true;
        for(int i=0;i<n;i++)for(int p=g[i];p;p&=p-1)no_cross&=(labels[i]==labels[bit(p)]);
        for(int i=0;i<k;i++)if(pc(blocks[i])>=3)
            large_ok&=matching(g,blocks[i])||matching(h,blocks[i])||cycle5(g,blocks[i]);
        require((a.roman+b.roman==R)==(no_cross&&large_ok),"degree Roman equality iff");
    }
    if(a.total>n||b.total>n)return;
    c.tadmiss++;
    require(a.total+b.total<=T-nu,"total matching correction");
    require((a.total+b.total==T)==te,"total equality iff");
    c.ttight+=(a.total+b.total==T);
    c.tcorrected+=(nu>0);
    if(degree){
        require(a.total+b.total<=T-((s1+s2)>0),"explicit small class correction");
        require((a.total+b.total==n+2*k)==(te&&s1==0),"degree total equality iff");
    }
}
vector<pair<G,int>> partitions(int n){
    vector<pair<G,int>> out;G a{};
    function<void(int,int)> rec=[&](int i,int k){
        if(i==n){out.push_back({a,k});return;}
        for(int j=0;j<=k;j++){a[i]=j;rec(i+1,max(k,j+1));}
    };
    rec(0,0);return out;
}
void print(int n,const char* mode,const Counts& c){
    cout<<"n="<<n<<" "<<mode<<" cases="<<c.cases<<" roman_tight="<<c.rtight
        <<" total_admissible="<<c.tadmiss<<" total_tight="<<c.ttight
        <<" roman_corrected="<<c.rcorrected<<" total_corrected="<<c.tcorrected<<"\n";
}
int main(int argc,char**argv){
    int nd=argc>1?atoi(argv[1]):7,np=argc>2?atoi(argv[2]):6;
    if(nd<1||nd>7||np<0||np>6)return 2;
    for(int n=1;n<=nd;n++){
        vector<pair<int,int>> edges;for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.push_back({i,j});
        auto ps=n<=np?partitions(n):vector<pair<G,int>>{};
        Counts d,p;G g{};int prev=0;
        for(int mask=0;mask<(1<<(int)edges.size());mask++){
            int gray=mask^(mask>>1);
            if(mask){auto [i,j]=edges[bit(gray^prev)];g[i]^=1<<j;g[j]^=1<<i;}
            prev=gray;
            auto a=exact(g,n);
            G deg{},ids;ids.fill(-1);int k=0;
            for(int i=0;i<n;i++){
                int z=pc(g[i]);if(ids[z]<0)ids[z]=k++;
                deg[i]=ids[z];
            }
            test(g,a,n,deg,k,true,d);
            for(const auto& [p0,k0]:ps)test(g,a,n,p0,k0,false,p);
        }
        print(n,"degree",d);if(!ps.empty())print(n,"all_partitions",p);
    }
    cout<<"PASS: exact domination minima and all asserted equivalences\n";
}

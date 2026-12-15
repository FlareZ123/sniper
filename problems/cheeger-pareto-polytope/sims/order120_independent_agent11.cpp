// Independent order-120 exact lower checker (Agent11).
// Analytic P>=28 reduction: see accompanying manuscript. Here E(P)=28.
// Enumeration: sorted g0 partition, positive core, multiset of zero-neighbor
// masks. Direct full-vertex small-cut tests; enumerate PORT vectors, not g
// columns; direct component cut loops over actual 16-vertex subsets.
// H is checked by sorted degree sequences and residual-neighbor recursion,
// at every edge count 8..12, rather than the original 12-edge labeled census.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <stdexcept>
#include <utility>
#include <vector>
using namespace std;
void ck(bool b,const char* s){if(!b)throw runtime_error(s);}
int pop(unsigned x){return __builtin_popcount(x);}
int low(unsigned x){return __builtin_ctz(x);}
using Arr=array<int,16>;
using Row=array<unsigned,16>;
constexpr int N=16,FULL=1<<N;
vector<unsigned> small;
long long graph_candidates=0, small_valid=0, port_profiles=0, port_survivors=0;
long long hp_graphs[13]={},hp_pass[13]={};

bool smalltest(const Row &adj,const Arr &g,int n){
    for(unsigned a:small){
        if(a>=(1u<<n))break;
        int w=0,t=0;
        for(unsigned b=a;b;b&=b-1){int v=low(b);w+=g[v];t+=pop(adj[v]&a);}
        if(w<t-pop(a)/2)return false;
    }
    return true;
}
void make_small(){
    for(unsigned a=1;a<FULL;++a)if(pop(a)<=4)small.push_back(a);
}
int cap(int g,int z){return min(z,g<=2?1:g==3?2:z);}

struct P{
    vector<int> g;
    int p,z;
    Arr d{},g0{};
    Row adj{};
    vector<pair<int,int>> core_edges;
    vector<unsigned> types;
    vector<int> multiplicity;
    vector<int> active;
    vector<int> reqmask,reqval;
    vector<Arr> port_candidates;
    vector<int> boundary;
    vector<unsigned> amat; // compressed active-mask -> actual vertex mask
    P(vector<int> a):g(move(a)),p(g.size()),z(N-p){
        for(int i=0;i<p;i++)g0[i]=g[i];
    }
    bool simple_gate(){
        int caps=0,need=0;
        for(int a:g){int c=cap(a,z);caps+=c;need+=max(0,2+(a+1)/2-c);}
        return caps>=2*z && caps+p*(p-1)/2>=28 && 2*z+(need+1)/2<=28;
    }
    void run(){
        if(!simple_gate())return;
        // These are the only high-support partitions surviving simple_gate;
        // they are excluded analytically in the manuscript.
        if(p>6){
            ck(g==vector<int>(12,1) || g==vector<int>({1,1,1,1,1,1,1,1,1,1,2}) ||
                g==vector<int>({1,1,1,1,1,1,1,1,4}),"unexpected large support");
            return;
        }
        // Every zero has >=2 neighbors, all positive. A star consisting of
        // this zero and any <=3 of its neighbors must meet the cut bound.
        for(unsigned a=1;a<(1u<<p);a++)if(pop(a)>=2){
            bool ok=true;
            for(unsigned b=a;b;b=(b-1)&a)if(pop(b)<=3){
                int sum=0;for(unsigned c=b;c;c&=c-1)sum+=g[low(c)];
                if(sum<2*pop(b)-(pop(b)+1)/2){ok=false;break;}
            }
            if(ok)types.push_back(a);
        }
        // Multiset ordering is independent of the original degree-first order.
        multiplicity.assign(types.size(),0);
        for(int i=0;i<p;i++)for(int j=i+1;j<p;j++)core_edges.push_back({i,j});
        int emax=28-2*z;
        for(unsigned cm=0;cm<(1u<<core_edges.size());cm++){
            int ec=pop(cm);if(ec>emax)continue;
            adj.fill(0);d.fill(0);
            for(unsigned b=cm;b;b&=b-1){
                auto [i,j]=core_edges[low(b)];adj[i]|=1u<<j;adj[j]|=1u<<i;d[i]++;d[j]++;
            }
            bool ok=true;
            for(int i=0;i<p;i++)if(d[i]+cap(g[i],z)<2+(g[i]+1)/2)ok=false;
            if(!ok||!smalltest(adj,g0,p))continue;
            fillzero(0,z,28-ec);
        }
    }
    void fillzero(int pos,int rem,int edges){
        if(rem==0){
            if(edges!=0)return;
            for(int i=0;i<p;i++)if(d[i]<2+(g[i]+1)/2)return;
            int at=p;Row a=adj;
            for(int k=0;k<(int)types.size();k++)for(int j=0;j<multiplicity[k];j++){
                unsigned t=types[k];a[at]=t;
                for(unsigned b=t;b;b&=b-1)a[low(b)]|=1u<<at;
                ++at;
            }
            ck(at==N,"zero count");
            ++graph_candidates;
            if(!smalltest(a,g0,N))return;
            ++small_valid;analyze(a);return;
        }
        if(pos==(int)types.size() || edges<2*rem || edges>p*rem)return;
        unsigned t=types[pos];int k=pop(t);
        int mx=min(rem,edges/k);
        for(unsigned b=t;b;b&=b-1){int i=low(b);mx=min(mx,cap(g[i],z)-(d[i]-pop(adj[i])));}
        if(mx<0)return;
        for(int c=0;c<=mx;c++){
            multiplicity[pos]=c;fillzero(pos+1,rem-c,edges-c*k);
            for(unsigned b=t;b;b&=b-1)d[low(b)]++;
        }
        for(unsigned b=t;b;b&=b-1)d[low(b)]-=mx+1;
        multiplicity[pos]=0;
    }
    void portlists(int k,int rem,Arr &v,const Arr &deg){
        if(k==(int)active.size()){
            if(rem)return;
            // A port column v determines the opposite g column:
            // g_other = 2(d-2)-g0-2v. Check it on every small full subset
            // via precomputed strongest requirements on its active submask.
            Arr gOther{};
            for(int i:active)gOther[i]=2*(deg[i]-2)-g0[i]-2*v[i];
            for(int j=0;j<(int)reqmask.size();j++){
                int w=0;for(unsigned b=amat[reqmask[j]];b;b&=b-1)w+=gOther[low(b)];
                if(w<reqval[j])return;
            }
            port_candidates.push_back(v);return;
        }
        int i=active[k],mx=min({8,rem,deg[i]-2-(g0[i]+1)/2});
        for(int a=0;a<=mx;a++){v[i]=a;portlists(k+1,rem-a,v,deg);}
        v[i]=0;
    }
    void analyze(const Row &a){
        Arr deg{};active.clear();
        for(int i=0;i<N;i++){deg[i]=pop(a[i]);ck(deg[i]>=2,"degree");if(deg[i]>2)active.push_back(i);else ck(!g0[i],"degree2 mass");}
        int m=active.size();vector<int> req(1<<m,0);
        amat.assign(1<<m,0);
        for(unsigned s=1;s<amat.size();s++)amat[s]=amat[s&(s-1)]|(1u<<active[low(s)]);
        for(unsigned s:small){
            int am=0,ne=0;
            for(int i=0;i<m;i++)if(s>>active[i]&1)am|=1<<i;
            for(unsigned b=s;b;b&=b-1)ne+=pop(a[low(b)]&s);
            req[am]=max(req[am],ne-pop(s)/2);
        }
        reqmask.clear();reqval.clear();
        for(unsigned s=0;s<req.size();s++)if(req[s]>0){reqmask.push_back(s);reqval.push_back(req[s]);}
        port_candidates.clear();Arr v{};portlists(0,12,v,deg);
        if(port_candidates.empty())return;
        boundary.assign(FULL,0);
        for(unsigned s=1;s<FULL;s++){
            int x=low(s);unsigned t=s&(s-1);
            boundary[s]=boundary[t]+deg[x]-2*pop(a[x]&t);
        }
        for(const Arr &r1:port_candidates)for(const Arr &r2:port_candidates){
            array<Arr,3> r{};r[1]=r1;r[2]=r2;
            bool ok=true;int total=0;
            for(int i:active){
                int D=deg[i]-2;
                r[0][i]=r1[i]+r2[i]-D+g0[i];
                int g1=2*D-g0[i]-2*r2[i];
                if(r[0][i]<0||r[0][i]>4*min(2,g0[i]/2)||r1[i]>4*min(2,g1/2)){ok=false;break;}
                total+=r[0][i];
            }
            if(!ok)continue;
            ck(total==12,"port0 sum");
            ++port_profiles;
            if(check_components(r))++port_survivors;
        }
    }
    // q selected out of four 2-vertex components must be able to
    // capture at least the q largest of a balanced integer composition.
    static int top(int R,int q){return q*(R/4)+min(q,R%4);}
    bool check_components(const array<Arr,3> &r){
        // No minimum-cut compression: directly inspect every P subset C.
        array<vector<int>,3> rr;
        for(int j=0;j<3;j++){
            rr[j].assign(FULL,0);
            for(unsigned s=1;s<FULL;s++)rr[j][s]=rr[j][s&(s-1)]+r[j][low(s)];
        }
        for(unsigned s=0;s<FULL;s++){
            int k=pop(s),R=rr[0][s]+rr[1][s]+rr[2][s],c=boundary[s];
            for(int l=0;l<3;l++){
                int j=(l+1)%3,h=(l+2)%3;
                for(int x=0;x<=4;x++)for(int y=0;y<=4;y++){
                    if((j==2&&x!=0&&x!=4)||(h==2&&y!=0&&y!=4))continue;
                    int u=top(rr[j][s],x)+top(rr[h][s],y);
                    int n=k+2*(x+y);
                    if(n<=20&&2*(c+R-2*u)<3*k)return false;
                    if(n<=12&&2*(c+R-2*rr[l][s]-2*u)<3*k)return false;
                }
            }
        }
        return true;
    }
};
void partitions(int rem,int lo,vector<int> &g){
    if(rem==0){P(g).run();return;}
    for(int x=lo;x<=rem;x++){g.push_back(x);partitions(rem-x,x,g);g.pop_back();}
}

struct Hub{
    array<int,8>d{},rem{};
    array<unsigned,8>a{};
    int E;
    void degree_sequences(int i,int lo,int sum){
        if(i==8){if(sum==0){rem=d;a.fill(0);rows(0);}return;}
        for(int x=lo;x<=7 && x*(8-i)<=sum;x++){
            d[i]=x;degree_sequences(i+1,x,sum-x);
        }
    }
    void rows(int i){
        if(i==8){
            ++hp_graphs[E];
            for(unsigned s=1;s<256;s++)if(pop(s)<=4){
                int c=0;for(unsigned b=s;b;b&=b-1){int v=low(b);c+=d[v]-pop(a[v]&s);}
                if(2*c<3*pop(s))return;
            }
            ++hp_pass[E];ck(E==12,"H below 12");
            unsigned roots=0;for(int v=0;v<8;v++)if(d[v]==6)roots|=1u<<v;
            ck(pop(roots)==2,"H roots");
            for(int v=0;v<8;v++)ck(a[v]==((roots>>v&1)?(255u^roots):roots),"H not K2,6");
            return;
        }
        int need=rem[i];if(need<0||need>7-i)return;
        unsigned avail=0;
        for(int j=i+1;j<8;j++)if(rem[j]>0&&!(d[i]==2&&d[j]==2))avail|=1u<<j;
        for(unsigned s=avail;;s=(s-1)&avail){
            if(pop(s)==need){
                rem[i]=0;a[i]|=s;
                for(unsigned b=s;b;b&=b-1){int j=low(b);--rem[j];a[j]|=1u<<i;}
                bool ok=true;
                for(int j=i+1;j<8;j++)if(rem[j]<0||rem[j]>6-i)ok=false;
                if(ok)rows(i+1);
                for(unsigned b=s;b;b&=b-1){int j=low(b);++rem[j];a[j]^=1u<<i;}
                a[i]^=s;rem[i]=need;
            }
            if(!s)break;
        }
    }
    void run(){
        for(E=8;E<=12;E++){
            degree_sequences(0,2,2*E);
            cout<<"H"<<E<<": degree-sorted realizations "<<hp_graphs[E]<<", passes "<<hp_pass[E]<<"\n";
        }
        ck(hp_pass[12]==1,"H12 sorted count");
    }
};
int main(){
    make_small();
    vector<int> g;partitions(12,1,g);
    cout<<"P28 candidates "<<graph_candidates<<", all-small-cut passes "<<small_valid
        <<", port profiles "<<port_profiles<<", two-matching survivors "<<port_survivors<<"\n";
    ck(small_valid==726 && port_profiles==226 && port_survivors==0,"independent P28 census");
    Hub().run();
    cout<<"PASS: P28 two-matching obstruction and H8 minimum/classification\n";
}

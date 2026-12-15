// Independent labeled-graph enumeration for Italian, signed, r-domination,
// and weighted Roman {r} claims. C++17. No external graph libraries.
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdlib>
#include <functional>
#include <iostream>
#include <numeric>
#include <string>
#include <vector>
using namespace std;
using G=array<int,8>;
int pc(int s){return __builtin_popcount((unsigned)s);}
int bit(int s){return __builtin_ctz((unsigned)s);}
struct Assignment{G lab; int zeros,weight;};
vector<Assignment> labels(int n,int r){
    vector<Assignment> out;G a{};
    function<void(int,int,int)> go=[&](int i,int w,int z){
        if(w>=n)return;
        if(i==n){out.push_back({a,z,w});return;}
        for(int x=0;x<=r&&w+x<n;x++){a[i]=x;go(i+1,w+x,z|(x==0?1<<i:0));}
    };
    go(0,0,0);
    sort(out.begin(),out.end(),[](auto& a,auto& b){return a.weight<b.weight;});
    return out;
}
int weighted(const G& g,int n,int r,const vector<Assignment>& as){
    for(auto& a:as){
        if(a.weight<r)continue;
        bool ok=true;
        for(int z=a.zeros;z&&ok;z&=z-1){
            int s=0;
            for(int p=g[bit(z)];p&&s<r;p&=p-1)s+=a.lab[bit(p)];
            if(s<r)ok=false;
        }
        if(ok)return a.weight;
    }
    return n;
}
struct Opt{array<int,9> d{};array<int,5> w{};int signed_num=0;};
Opt exact(const G& g,int n,const array<vector<Assignment>,5>& as,bool variants){
    Opt o; int full=(1<<n)-1;
    array<int,9> rem{};
    int negmax=0;
    for(int s=1;s<=full;s++){
        int z=n;
        for(int p=s;p;p&=p-1){
            z=min(z,pc(g[bit(p)]&(full^s)));
            if(z==0)break;
        }
        for(int r=1;r<=z;r++)rem[r]=max(rem[r],pc(s));
        if(variants&&pc(s)>negmax){
            bool ok=true;
            for(int i=0;i<n&&ok;i++)if(2*pc(s&(g[i]|(1<<i)))>pc(g[i]))ok=false;
            if(ok)negmax=pc(s);
        }
    }
    for(int r=1;r<=8;r++)o.d[r]=n-rem[r];
    if(variants){
        o.signed_num=n-2*negmax;
        for(int r=2;r<=4;r++)o.w[r]=weighted(g,n,r,as[r]);
    }
    return o;
}
vector<pair<G,int>> partitions(int n){
    vector<pair<G,int>> out;G a{};
    function<void(int,int)> go=[&](int i,int k){
        if(i==n){out.push_back({a,k});return;}
        for(int j=0;j<=k;j++){a[i]=j;go(i+1,max(k,j+1));}
    };
    go(0,0);return out;
}
pair<G,int> degree_parts(const G& g,int n){
    G a{},id;id.fill(-1);int k=0;
    for(int i=0;i<n;i++){int d=pc(g[i]);if(id[d]<0)id[d]=k++;a[i]=id[d];}
    return {a,k};
}
bool regular(const G& g,int mask,int d){
    for(int p=mask;p;p&=p-1)if(pc(g[bit(p)]&mask)!=d)return false;
    return true;
}
pair<int,int> deg_range(const G& g,int mask){
    int lo=99,hi=0;
    for(int p=mask;p;p&=p-1){int d=pc(g[bit(p)]&mask);lo=min(lo,d);hi=max(hi,d);}
    return {lo,hi};
}
bool p4(const G& g,int mask){
    if(pc(mask)!=4)return false;
    int a=0,b=0;
    for(int p=mask;p;p&=p-1){int d=pc(g[bit(p)]&mask);a+=d==1;b+=d==2;}
    return a==2&&b==2; // The only simple graph on four vertices with degrees 1,1,2,2.
}
bool signed_extreme(const G& g,int n){
    int Z=0,L=0,C=0;
    for(int i=0;i<n;i++){
        int d=pc(g[i]);
        if(d==0)Z|=1<<i;else if(d==1)L|=1<<i;else C|=1<<i;
    }
    if(pc(Z)>2)return false;
    if(!C)return pc(L)<=2;
    for(int p=L;p;p&=p-1)if((g[bit(p)]&C)==0)return false;
    for(int p=C;p;p&=p-1){
        int v=bit(p),d=pc(g[v]);
        if(pc(g[v]&L)!=1)return false;
        int same=0;
        for(int q=C;q;q&=q-1){int u=bit(q);if(u!=v&&pc(g[u])==d)same|=1<<u;}
        if((g[v]&C)!=same)return false;
    }
    return true;
}
void require(bool ok,const char* why,int n,int mask,const G* labels=nullptr,int r=0){
    if(ok)return;
    cerr<<"FAIL "<<why<<" n="<<n<<" graph_mask="<<mask<<" r="<<r;
    if(labels){cerr<<" labels=";for(int i=0;i<n;i++)cerr<<(*labels)[i]<<",";}
    cerr<<"\n";exit(1);
}
// Direct regression: K4,K5,K9 joined by a cross perfect matching.
// All three degree classes are complete; H is a matching. Exhaust
// every labeling of G of weight <=5 to independently prove i(G)>=6.
void degree_counterexample(){
    constexpr int n=18;vector<unsigned> a(n);
    auto edge=[&](int i,int j){a[i]|=1u<<j;a[j]|=1u<<i;};
    for(auto bounds:vector<pair<int,int>>{{0,4},{4,9},{9,18}})
        for(int i=bounds.first;i<bounds.second;i++)for(int j=i+1;j<bounds.second;j++)edge(i,j);
    for(int i=0;i<9;i++)edge(i,9+i);
    for(int i=0;i<n;i++)require(pc(a[i])==(i<4?4:i<9?5:9),"degree regression",n,0);
    vector<int> f(n);
    auto valid=[&](){for(int i=0;i<n;i++)if(!f[i]){
        int s=0;for(unsigned p=a[i];p;p&=p-1)s+=f[bit(p)];
        if(s<2)return false;
    }return true;};
    uint64_t checked=0;
    function<void(int,int)> go=[&](int i,int left){
        if(i==n){checked++;require(!valid(),"K4 K5 K9 weight <=5 infeasible",n,0);return;}
        for(int x=0;x<=2&&x<=left;x++){f[i]=x;go(i+1,left-x);}
    };
    go(0,5);fill(f.begin(),f.end(),0);f[0]=f[4]=f[9]=2;
    require(valid(),"K4 K5 K9 feasible weight 6",n,0);
    cout<<"PASS true-degree cross-edge equality regression; "<<checked<<" lower-weight labelings; i(G)=6, i(H)=18 (matching)"<<endl;
}
int main(int argc,char** argv){
    degree_counterexample();
    int maxn=argc>1?atoi(argv[1]):6, ordinary7=argc>2?atoi(argv[2]):1;
    if(maxn<1||maxn>6)return 2;
    for(int n=1;n<=maxn+ordinary7;n++){
        bool variants=n<=maxn;
        if(n>7)return 2;
        vector<pair<int,int>> edges;
        for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)edges.push_back({i,j});
        int N=1<<(int)edges.size(),full=(1<<n)-1;
        vector<Opt> vals(N);
        array<vector<Assignment>,5> as;
        if(variants)for(int r=2;r<=4;r++)as[r]=labels(n,r);
        G g{};int prev=0;
        for(int a=0;a<N;a++){
            int mask=a^(a>>1);
            if(a){auto [i,j]=edges[bit(mask^prev)];g[i]^=1<<j;g[j]^=1<<i;}
            prev=mask;
            vals[mask]=exact(g,n,as,variants);
        }
        vector<pair<G,int>> ps=variants?partitions(n):vector<pair<G,int>>{};
        uint64_t ordinary=0,allp=0,degp=0,itight=0,stight=0,rex=0;
        g={};prev=0;
        for(int a=0;a<N;a++){
            int mask=a^(a>>1);
            if(a){auto [i,j]=edges[bit(mask^prev)];g[i]^=1<<j;g[j]^=1<<i;}
            prev=mask;
            const auto& x=vals[mask];const auto& y=vals[(N-1)^mask];
            for(int r=2;r<=n+1;r++){
                bool e=n==2*r-1&&regular(g,full,r-1);
                int sum=x.d[r]+y.d[r];
                require(sum<=n+2*r-1,"Prince bound",n,mask,nullptr,r);
                require((sum==n+2*r-1)==e,"Prince equality iff",n,mask,nullptr,r);
                if(!e)require(sum<=n+2*r-2,"parity/order refinement",n,mask,nullptr,r);
                rex+=e;
            }
            ordinary++;
            if(!variants)continue;
            auto [dl,dh]=deg_range(g,full);
            for(int r=2;r<=4;r++){
                int sum=x.w[r]+y.w[r];
                require(sum<=n+2*r-2,"weighted Roman bound",n,mask,nullptr,r);
                if(r>=3&&(dl==dh||dh-dl>=2))
                    require(sum<=n+2*r-3,"weighted Roman improved bound",n,mask,nullptr,r);
            }
            auto check=[&](const G& lab,int k,bool degree){
                G blocks{},h=g,typ;typ.fill(-1);
                for(int i=0;i<n;i++)blocks[lab[i]]|=1<<i;
                int hm=mask,s1=0;
                for(int e=0;e<(int)edges.size();e++){
                    auto [i,j]=edges[e];if(lab[i]==lab[j])hm^=1<<e;
                }
                for(int i=0;i<n;i++)h[i]^=blocks[lab[i]]^(1<<i);
                bool local=true,cross=true,reducible=false,degree_expected=true;
                for(int i=0;i<k;i++){
                    int b=blocks[i],m=pc(b);
                    s1+=m==1;
                    auto [lo,hi]=deg_range(g,b);
                    auto [hlo,hhi]=deg_range(h,b);
                    bool sparse=hi<=1||hhi<=1;
                    local&=sparse||p4(g,b);
                    int side=hi<=1?0:(hhi<=1?1:-1);
                    if(m>=3&&side>=0){
                        const G& f=side?h:g;
                        for(int p=b;p;p&=p-1)if(!(f[bit(p)]&b))typ[bit(p)]=side;
                        if(deg_range(f,b).second==0){
                            for(int q=b;q;q&=q-1){
                                int a=bit(q);bool ok=true;G counts{};
                                for(int p=b^(1<<a);p;p&=p-1){
                                    int v=bit(p),outside=g[v]&~b;
                                    if(pc(outside)!=1){ok=false;break;}
                                    if(++counts[lab[bit(outside)]]>2){ok=false;break;}
                                }
                                reducible|=ok;
                            }
                        }
                    }
                    bool incident=false,allone=true;G cnt{};
                    for(int p=b;p;p&=p-1){
                        int v=bit(p),outside=g[v]&~b;
                        incident|=outside!=0;allone&=pc(outside)==1;
                        for(int z=outside;z;z&=z-1)cnt[lab[bit(z)]]++;
                    }
                    if(!incident)degree_expected&=sparse;
                    else{
                        int big=0;bool huge=false;
                        for(int j=0;j<k;j++){big+=cnt[j]>=3;huge|=cnt[j]>=4;}
                        degree_expected&=m>=3&&lo==m-1&&allone&&(huge||big>=2);
                    }
                }
                for(int i=0;i<n;i++){
                    int b=blocks[lab[i]],p=g[i]&~b;
                    if(pc(p)>1)cross=false;
                    for(;p;p&=p-1){
                        int j=bit(p);
                        if(pc(b)==1&&pc(blocks[lab[j]])==1)continue;
                        if(typ[i]<0||typ[i]!=typ[j])cross=false;
                    }
                }
                const auto& z=vals[hm];int I=n+2*k-s1;
                require(x.w[2]+z.w[2]<=I,"Italian partition bound",n,mask,&lab);
                require((x.w[2]+z.w[2]==I)==(local&&cross&&!reducible),"Italian partition equality iff",n,mask,&lab);
                itight+=x.w[2]+z.w[2]==I;
                if(degree){
                    require((x.w[2]+z.w[2]==I)==degree_expected,"Italian degree equality iff",n,mask,&lab);
                    bool se=signed_extreme(g,n);
                    require((x.signed_num+z.signed_num==2*n)==se,"signed degree equality iff",n,mask,&lab);
                    stight+=se;
                }
                for(int r=2;r<=n+1;r++){
                    int B=n;
                    for(int i=0;i<k;i++){
                        int b=blocks[i],m=pc(b);
                        B+=min(m,2*r-2)+(r%2&&m==2*r-1&&regular(g,b,r-1));
                    }
                    require(x.d[r]+z.d[r]<=B,"r-dom partition bound",n,mask,&lab,r);
                }
                for(int r=2;r<=4;r++){
                    int B=n;
                    for(int i=0;i<k;i++){
                        auto [lo,hi]=deg_range(g,blocks[i]);
                        int c=2*r-2;
                        if(r>=3&&(lo==hi||hi-lo>=2))c--;
                        B+=min(pc(blocks[i]),c);
                    }
                    require(x.w[r]+z.w[r]<=B,"weighted Roman partition bound",n,mask,&lab,r);
                }
            };
            auto [lab,k]=degree_parts(g,n);check(lab,k,true);degp++;
            for(auto& [p,kp]:ps){check(p,kp,false);allp++;}
        }
        cout<<"n="<<n<<" ordinary="<<ordinary<<" all_partitions="<<allp
            <<" degree_partitions="<<degp<<" Prince_exceptional="<<rex
            <<" Italian_tight="<<itight<<" signed_tight="<<stight<<endl;
    }
    cout<<"PASS: all exact variant bounds and equality assertions\n";
}

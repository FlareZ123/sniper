// Exact center margin verifier for the U=2 four-mark local model.
// Input: number of (simplex, raw status) cases, then id/mask and 8 integral
// vertices (four a coordinates, four s coordinates). No floating-point
// arithmetic is used for any acceptance decision.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <map>
#include <numeric>
#include <tuple>
#include <unordered_map>
#include <utility>
#include <vector>
using namespace std;
using Z=__int128_t;
using U=__uint128_t;
using P=map<uint32_t,Z>;
constexpr int n=8,D=5;
constexpr uint32_t shift(int i){return 3*i;}
constexpr int expat(uint32_t x,int i){return (x>>shift(i))&7;}
constexpr int binom(int n,int k){int a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
P plusp(P a,const P& b,Z c=1){for(auto [k,v]:b)a[k]+=c*v;return a;}
P timesp(const P& a,const P& b){
    P p;
    for(auto [i,x]:a)for(auto [j,y]:b)if(x&&y)p[i+j]+=x*y;
    return p;
}
P scale(P a,Z c){for(auto& [k,v]:a)v*=c;return a;}
P prod(initializer_list<P> p){P out{{0,1}};for(auto& q:p)out=timesp(out,q);return out;}
P sumv(const vector<P>& a){P p;for(auto& q:a)p=plusp(p,q);return p;}
vector<uint32_t> keys;unordered_map<uint32_t,int> ids;
vector<array<int,n>> exps;
void genkeys(int pos,int d,uint32_t key){
    if(pos==n-1){key|=(uint32_t)d<<shift(pos);ids[key]=keys.size();keys.push_back(key);array<int,n> a{};for(int i=0;i<n;i++)a[i]=expat(key,i);exps.push_back(a);return;}
    for(int e=0;e<=d;e++)genkeys(pos+1,d-e,key|((uint32_t)e<<shift(pos)));
}
struct Move{int to;int mult;};
vector<vector<Move>> moves[n][n];
void make_moves(){
    genkeys(0,D,0);
    for(int i=0;i<n;i++)for(int j=0;j<n;j++)if(i!=j){
        auto& m=moves[i][j];m.resize(keys.size());
        for(int k=0;k<(int)keys.size();k++){
            int a=exps[k][i],b=exps[k][j];
            for(int t=0;t<=a;t++){
                uint32_t to=keys[k]-((uint32_t)t<<shift(i))+((uint32_t)t<<shift(j));
                m[k].push_back({ids.at(to),binom(a,t)*(1<<(D-b-t))});
            }
        }
    }
}
using Poly=vector<Z>;
using Polys=vector<Poly>;
Poly dense(const P& p){Poly a(keys.size());for(auto [k,v]:p)if(v)a[ids.at(k)]=v;return a;}
U absz(Z x){return x<0?U(-(x+1))+1:U(x);}
int ctz(U x){if(!x)return 128;uint64_t lo=(uint64_t)x;return lo?__builtin_ctzll(lo):64+__builtin_ctzll((uint64_t)(x>>64));}
void normalize(Polys& a){
    int g=128;for(auto& p:a)for(auto x:p)if(x)g=min(g,ctz(absz(x)));
    if(g>0&&g<128){Z d=Z(1)<<g;for(auto& p:a)for(auto& x:p)x/=d;}
}
Polys subdivide(const Polys& a,int i,int j){
    Polys b(a.size(),Poly(keys.size()));
    const auto& m=moves[i][j];
    const U guard=U(1)<<114;
    for(int p=0;p<(int)a.size();p++)for(int k=0;k<(int)keys.size();k++){
        Z x=a[p][k];if(!x)continue;
        if(absz(x)>=guard){cerr<<"coefficient overflow guard\n";exit(2);}
        for(auto t:m[k])b[p][t.to]+=x*t.mult;
    }
    // Each target receives <= D+1 terms, multipliers <= 2^D*binom(D,2)=320.
    // 6*320*2^114 < 2^125 < 2^127.
    normalize(b);
    return b;
}
struct Cert {
    uint64_t nodes=0;
    int maxdepth=0;
    uint64_t limit=3000000;
    using Verts=array<array<long double,8>,n>;
    bool check(const Polys& a,const Verts& v,int depth=0){
        nodes++;maxdepth=max(maxdepth,depth);
        // <=11 summands in a combined coefficient; also guard addition.
        for(const auto& p:a)for(Z x:p)if(absz(x)>=(U(1)<<120)){cerr<<"sum overflow guard\n";return false;}
        if(nodes>limit||depth>80){cerr<<"node/depth limit "<<nodes<<" "<<depth<<"\n";return false;}
        // P0 + sum min(0,Pj). Coefficientwise lower bound is exact
        // since every homogeneous monomial is nonnegative.
        long double score[n][n]{};
        bool neg=false;
        for(int k=0;k<(int)keys.size();k++){
            Z x=a[0][k];
            for(int j=1;j<(int)a.size();j++)if(a[j][k]<0)x+=a[j][k];
            if(x>=0)continue;
            neg=true;
            int supp=0;
            for(int i=0;i<n;i++)if(exps[k][i])supp++;
            if(supp==1){cerr<<"negative vertex ";for(int z=0;z<n;z++)if(exps[k][z])for(auto t:v[z])cerr<<(double)t<<" ";cerr<<"\n";return false;}
            // Weights only choose a split; no floating-point positivity test.
            long double z=(long double)(-x);
            for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)
                if(exps[k][i]&&exps[k][j])score[i][j]+=z*exps[k][i]*exps[k][j];
        }
        if(!neg)return true;
        int i=-1,j=-1;long double best=-1;
        for(int p=0;p<n;p++)for(int q=p+1;q<n;q++){
            long double len=0;for(int k=0;k<8;k++){auto dx=v[p][k]-v[q][k];len+=dx*dx;}
            long double val=score[p][q]*len;
            if(val>best){best=val;i=p;j=q;}
        }
        if(i<0||j<0||best<=0){cerr<<"no split\n";return false;}
        Verts l=v,r=v;
        for(int k=0;k<8;k++)l[j][k]=r[i][k]=(v[i][k]+v[j][k])/2;
        Polys b=subdivide(a,i,j);
        if(!check(b,l,depth+1))return false;
        b=subdivide(a,j,i);
        return check(b,r,depth+1);
    }
};
int main(){
    make_moves();
    int count;if(!(cin>>count)||count!=64)return 3;
    uint64_t total=0;int depth=0;
    for(int cc=0;cc<count;cc++){
        int id,m;cin>>id>>m;
        if(!cin||id!=cc||m!=(cc<48?4:3))return 3;
        Cert::Verts vert{};
        array<P,4>a,s,R;
        P H,T;
        for(int i=0;i<n;i++){
            int row[8];for(auto& x:row)cin>>x;
            if(!cin)return 3;
            uint32_t key=uint32_t(1)<<shift(i);H[key]=1;
            int as=0,ss=0;
            for(int j=0;j<4;j++){
                if(row[j]<0||row[j+4]<0||row[j]+row[j+4]>1)return 3;
                as+=row[j];ss+=row[j+4];
                a[j][key]=row[j];s[j][key]=row[j+4];
                R[j][key]=j<m?1-row[j]-row[j+4]:0;
            }
            if(as>1||ss!=2||(cc>=48&&as!=1))return 3;
            T[key]=as;
            for(int j=0;j<8;j++)vert[i][j]=row[j];
        }
        P pos=scale(prod({plusp(scale(H,343),T,-1024),s[0],s[1],s[2],s[3]}),3);
        vector<P> neg;
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
            int k=-1,l=-1;for(int z=0;z<4;z++)if(z!=i&&z!=j){if(k<0)k=z;else l=z;}
            auto br=plusp(plusp(timesp(a[k],a[l]),timesp(a[k],R[l])),timesp(a[l],R[k]));
            pos=plusp(pos,scale(prod({s[i],s[j],br,H}),686));
            P co=plusp(scale(H,343),plusp(a[k],a[l]),-1024);
            neg.push_back(scale(prod({co,s[i],s[j],R[k],R[l]}),2));
        }
        for(int h=0;h<4;h++){
            P ph{{0,1}};for(int j=0;j<4;j++)if(j!=h)ph=timesp(ph,s[j]);
            pos=plusp(pos,scale(prod({ph,a[h],H}),1029));
        }
        for(int m0=0;m0<4;m0++){
            P rr;
            for(int h=0;h<4;h++)if(h!=m0){
                P ph=R[h];for(int j=0;j<4;j++)if(j!=h)ph=timesp(ph,s[j]);
                rr=plusp(rr,ph);
            }
            neg.push_back(timesp(plusp(scale(H,343),plusp(T,a[m0],-1),-1024),rr));
        }
        Polys polys{dense(pos)};
        for(auto& q:neg){auto x=dense(q);if(any_of(x.begin(),x.end(),[](Z x){return x<0;}))polys.push_back(move(x));}
        normalize(polys);
        Cert c;
        bool ok=c.check(polys,vert);
        cout<<id<<" "<<m<<" "<<ok<<" "<<c.nodes<<" "<<c.maxdepth<<endl;
        if(!ok)return 1;
        total+=c.nodes;depth=max(depth,c.maxdepth);
    }
    cerr<<"PASS cases="<<count<<" nodes="<<total<<" depth="<<depth<<"\n";
}

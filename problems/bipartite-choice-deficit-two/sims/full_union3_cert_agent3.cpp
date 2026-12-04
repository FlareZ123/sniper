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
    using Verts=array<array<Z,13>,n>;
    // Domain pruning certifies the exact original surplus, not just the
    // conservative polynomial. All bounds below use integer arithmetic.
    bool analytic(const Verts& v,int depth) const {
        const Z D=Z(1)<<depth, S=Z(1)<<20;
        array<Z,4> lo,hi;
        lo.fill(D);hi.fill(0);
        Z tmax=0;
        bool us[4]={},vs[4]={};
        for(auto& x:v){
            Z t=0;
            for(int i=0;i<4;i++){lo[i]=min(lo[i],x[i]);hi[i]=max(hi[i],x[i]);t+=x[i];
                us[i]|=x[i+4]>0;vs[i]|=x[i+8]>0;}
            tmax=max(tmax,t);
        }
        // Three-mark margin: if any a_i <= 5/3072, delete that mark;
        // P0 >= (5/1029)W0 and extra loss <= lambda a_i W0.
        for(int i=0;i<4;i++)if(3072*hi[i]<=5*D || 1024*lo[i]>=681*D)return true;
        if(count(us,us+4,true)<=1||count(vs,vs+4,true)<=1)return true;
        if(8*tmax<=5*D)return true;
        // Near-singleton column: bound sum of off-dominant v_i/a_i.
        // On a simplex the upper bound of a nonnegative linear ratio is
        // the maximum of its vertex ratios (0/0 contributes zero).
        for(int col:{4,8}){
            array<Z,4> ratio{};
            for(auto& x:v)for(int j=0;j<4;j++)if(x[col+j]){
                if(!x[j])ratio[j]=S*10000;
                else ratio[j]=max(ratio[j],min(S*10000,(x[col+j]*S+x[j]-1)/x[j]));
            }
            Z z=accumulate(ratio.begin(),ratio.end(),Z(0))-*max_element(ratio.begin(),ratio.end());
            if(2048*z<=5*S)return true;
        }
        // Ordinary restoration charges already suffice unless a possible
        // complete bad pair produces a negative margin.
        array<Z,4> L,B;
        for(int i=0;i<4;i++){L[i]=lo[i]*S/D;B[i]=S-L[i];}
        auto upper=[&](int omit)->Z{
            Z z=0;for(auto& x:v){Z q=0;for(int i=0;i<4;i++)if(i!=omit)q+=x[i];z=max(z,q);}
            return (z*S+D-1)/D;
        };
        Z T=upper(-1);
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
            if(!((us[i]&&us[j])||(vs[i]&&vs[j])))continue;
            int k=-1,l=-1;for(int h=0;h<4;h++)if(h!=i&&h!=j){if(k<0)k=h;else l=h;}
            Z G=S*S-L[i]*L[j];
            // B with eligible endpoint m, remaining noneligible h.
            for(int h:{k,l}){
                int m=k+l-h;
                if(!((us[i]&&us[j]&&vs[m])||(vs[i]&&vs[j]&&us[m])))continue;
                Z Zmax=upper(m);
                if(343*G*S*S < 1024*Zmax*B[i]*B[j]*B[h])return false;
            }
            if((us[i]&&us[j]&&vs[k]&&vs[l])||(vs[i]&&vs[j]&&us[k]&&us[l])){
                Z H=S*S-L[k]*L[l];
                if(343*G*H*S <1024*T*B[i]*B[j]*B[k]*B[l])return false;
            }
        }
        return true;
    }
    int nbase=0;
    vector<vector<int>> choices;
    // All candidate vectors are bounds on one frozen contribution. Independent
    // selections per group are permitted; coefficients may NEVER be maximized
    // separately (that would not certify a single valid polynomial).
    bool check(const Polys& a,const Verts& v,int depth=0){
        nodes++;maxdepth=max(maxdepth,depth);
        if(analytic(v,depth))return true;
        if(nodes>limit||depth>90){cerr<<"node/depth limit "<<nodes<<" "<<depth<<"\n";return false;}
        int N=keys.size();
        for(const auto& p:a)for(Z x:p)if(absz(x)>=(U(1)<<119)){cerr<<"sum overflow guard\n";return false;}
        Poly base=a[0];
        for(int p=1;p<nbase;p++)for(int k=0;k<N;k++)if(a[p][k]<0)base[k]+=a[p][k];
        // Try the baseline frozen bounds (index zero in each group).
        vector<int> chosen;
        for(auto& c:choices){chosen.push_back(c[0]);for(int k=0;k<N;k++)base[k]+=a[c[0]][k];}
        auto score=[&](const Poly& p)->long double{
            long double z=0;
            for(int k=0;k<N;k++)if(p[k]<0)z+=static_cast<long double>(-p[k]);
            return z;
        };
        long double best=score(base);
        if(best==0)return true;
        // Exact candidate combinations; use numerical deficit score ONLY to
        // select candidate or subdivision. Exact recheck on resulting vector.
        Poly p=base;
        for(int sweep=0;sweep<3;sweep++){
            bool changed=false;
            for(int g=0;g<(int)choices.size();g++){
                int old=chosen[g], sel=old;
                for(int cand:choices[g])if(cand!=old){
                    long double z=0;
                    for(int k=0;k<N;k++){
                        Z x=p[k]-a[old][k]+a[cand][k];
                        if(x<0)z+=static_cast<long double>(-x);
                        if(z>best)break;
                    }
                    if(z<best){best=z;sel=cand;}
                }
                if(sel!=old){
                    for(int k=0;k<N;k++)p[k]+=a[sel][k]-a[old][k];
                    chosen[g]=sel;changed=true;
                }
                if(best==0&&all_of(p.begin(),p.end(),[](Z x){return x>=0;}))return true;
            }
            if(!changed)break;
        }
        long double scores[n][n]{};
        bool neg=false;
        for(int k=0;k<N;k++)if(p[k]<0){
            neg=true;
            int supp=0;
            for(int i=0;i<n;i++)if(exps[k][i])supp++;
            if(supp==1){
                // If this negative coefficient occurs at a simplex vertex,
                // look for the best *whole polynomial* at this vertex.
                // This only directs split, not acceptance. If even the best
                // vertex value is negative, the bound is actually insufficient.
                Z z=a[0][k];
                for(int j=1;j<nbase;j++)if(a[j][k]<0)z+=a[j][k];
                for(auto& c:choices){Z m=a[c[0]][k];for(int c1:c)m=max(m,a[c1][k]);z+=m;}
                if(z<0){
                    cerr<<"negative vertex ";
                    for(int q=0;q<n;q++)if(exps[k][q])for(auto t:v[q])cerr<<(double)t/(double)(Z(1)<<depth)<<" ";
                    cerr<<" actual lower bound "<<(double)z<<"\n";return false;
                }
                // Need split at this vertex to make a local choice possible.
                for(int q=0;q<n;q++)if(exps[k][q])for(int j=0;j<n;j++)if(q!=j)
                    scores[min(q,j)][max(q,j)]+=(long double)(-p[k]);
                continue;
            }
            long double z=(long double)(-p[k]);
            for(int i=0;i<n;i++)for(int j=i+1;j<n;j++)if(exps[k][i]&&exps[k][j])
                scores[i][j]+=z*exps[k][i]*exps[k][j];
        }
        if(!neg)return true;
        int i=-1,j=-1;long double bs=-1;
        for(int p0=0;p0<n;p0++)for(int q=p0+1;q<n;q++){
            long double len=0;for(int k=0;k<13;k++){long double dx=(long double)(v[p0][k]-v[q][k]);len+=dx*dx;}
            long double val=scores[p0][q]*len;
            if(val>bs){bs=val;i=p0;j=q;}
        }
        if(i<0||j<0||bs<=0){cerr<<"no split\n";return false;}
        Verts l=v,r=v;
        for(int h=0;h<n;h++)for(int k=0;k<13;k++){l[h][k]*=2;r[h][k]*=2;}
        for(int k=0;k<13;k++)l[j][k]=r[i][k]=v[i][k]+v[j][k];
        if(!analytic(l,depth+1)){
            Polys b=subdivide(a,i,j);
            if(!check(b,l,depth+1))return false;
        }else{nodes++;maxdepth=max(maxdepth,depth+1);}
        if(!analytic(r,depth+1)){
            Polys b=subdivide(a,j,i);
            return check(b,r,depth+1);
        }else{nodes++;maxdepth=max(maxdepth,depth+1);return true;}
    }
};
bool nonzero(const P& p){return any_of(p.begin(),p.end(),[](auto x){return x.second!=0;});}
int main(int argc,char**argv){
    make_moves();
    int count;if(!(cin>>count)||count!=19)return 3;
    int start=argc>1?atoi(argv[1]):0, end=argc>2?atoi(argv[2]):count;
    uint64_t total=0;int depth=0;int done=0;
    for(int cc=0;cc<count;cc++){
        int id,typ,sl;cin>>id>>typ>>sl;
        int wantsl=cc<7?-1:cc<9?0:cc<12?2:3;
        if(!cin||id!=cc||typ!=0||sl!=wantsl)return 3;
        Cert::Verts vert{};
        array<P,4>a,u,v,R;
        P H,T;
        for(int i=0;i<n;i++){
            int row[13];for(auto& x:row)cin>>x;
            if(!cin)return 3;
            uint32_t key=uint32_t(1)<<shift(i);H[key]=1;
            int as=0,us=0,vs=0;
            for(int j=0;j<4;j++){
                if(row[j]<0||row[j+4]<0||row[j+8]<0||row[j]+row[j+4]+row[j+8]+(j==sl?row[12]:0)>1)return 3;
                as+=row[j];us+=row[j+4];vs+=row[j+8];
                a[j][key]=row[j];u[j][key]=row[j+4];v[j][key]=row[j+8];
                R[j][key]=j==sl?row[12]:1-row[j]-row[j+4]-row[j+8];
            }
            if(as>1||us!=1||vs!=1||row[6]||row[7]||row[11]||(sl>=0&&as!=1)||row[12]<0||(sl<0&&row[12]))return 3;
            T[key]=as;
            for(int j=0;j<13;j++)vert[i][j]=row[j];
        }
        if(cc<start||cc>=end)continue;
        P pos;vector<P> neg;
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
            int k=-1,l=-1;for(int z=0;z<4;z++)if(z!=i&&z!=j){if(k<0)k=z;else l=z;}
            auto C=plusp(timesp(u[i],v[j]),timesp(v[i],u[j]));
            auto br=plusp(plusp(timesp(a[k],a[l]),timesp(a[k],R[l])),timesp(a[l],R[k]));
            pos=plusp(pos,scale(prod({C,br,H}),1029));
            P co=plusp(scale(H,343),plusp(a[k],a[l]),-1024);
            neg.push_back(scale(prod({co,C,R[k],R[l]}),3));
            pos=plusp(pos,scale(prod({plusp(scale(H,343),T,-1024),u[i],u[j],v[k],v[l]}),3));
        }
        for(int m=0;m<4;m++){
            P rr,uu{{0,1}},vv{{0,1}};
            for(int h=0;h<4;h++)if(h!=m){
                uu=timesp(uu,u[h]);vv=timesp(vv,v[h]);
                int i=-1,j=-1;for(int z=0;z<4;z++)if(z!=m&&z!=h){if(i<0)i=z;else j=z;}
                P C=plusp(prod({u[i],u[j],v[m]}),prod({v[i],v[j],u[m]}));
                rr=plusp(rr,timesp(C,R[h]));
                pos=plusp(pos,scale(prod({C,a[h],H}),1029));
            }
            P co=plusp(scale(H,343),plusp(T,a[m],-1),-1024);
            neg.push_back(scale(timesp(co,rr),3));
            pos=plusp(pos,scale(timesp(co,plusp(timesp(uu,v[m]),timesp(vv,u[m]))),3));
        }
        Polys polys{dense(pos)};
        for(auto& q:neg){auto x=dense(q);if(any_of(x.begin(),x.end(),[](Z x){return x<0;}))polys.push_back(move(x));}
        Cert cert;cert.nbase=polys.size();
        for(int i=0;i<4;i++){
            P di=timesp(u[i],v[i]);if(!nonzero(di))continue;
            P A{{0,1}};for(int j=0;j<4;j++)if(j!=i)A=timesp(A,a[j]);
            vector<int> c{(int)polys.size()};
            polys.push_back(dense(scale(timesp(di,A),5)));
            for(int h=0;h<4;h++)if(h!=i){
                int j=-1,k=-1;for(int z=0;z<4;z++)if(z!=i&&z!=h){if(j<0)j=z;else k=z;}
                P D0=plusp(A,timesp(a[h],plusp(plusp(timesp(a[j],R[k]),timesp(a[k],R[j])),timesp(plusp(a[j],a[k]),R[h]),-1)));
                for(int l:{j,k}){
                    P D=plusp(scale(D0,1029),prod({a[h],R[h],R[l]}),-6144);
                    Poly q=dense(timesp(di,D));
                    bool dominated=false;
                    for(int z:c){bool ge=true;for(int m=0;m<(int)q.size();m++)if(q[m]>polys[z][m]){ge=false;break;}if(ge){dominated=true;break;}}
                    if(!dominated){c.push_back(polys.size());polys.push_back(move(q));}
                }
            }
            cert.choices.push_back(move(c));
        }
        normalize(polys);
        bool ok=cert.check(polys,vert);
        cout<<id<<" "<<typ<<" "<<sl<<" "<<ok<<" "<<cert.nodes<<" "<<cert.maxdepth<<endl;
        if(!ok)return 1;
        total+=cert.nodes;depth=max(depth,cert.maxdepth);done++;
    }
    cerr<<"PASS cases="<<done<<" nodes="<<total<<" depth="<<depth<<"\n";
}

// Exact all-lift sign-histogram rigidity census for 4-coordinate 2-groups.
// g++ -O3 -std=c++17 mod2k_hnf.cpp -o mod2k_hnf && ./mod2k_hnf 8
#include <algorithm>
#include <array>
#include <cassert>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <unordered_map>
#include <vector>
using namespace std;
using I=int64_t;using U=uint64_t;
template<size_t D> using Vec=array<I,D>;
template<size_t D> using Mat=array<Vec<D>,D>;
using V4=Vec<4>;using M4=Mat<4>;
I mod(I a,I m){I r=a%m;return r<0?r+m:r;}
template<size_t D> Mat<D> hnf(vector<Vec<D>> a){
    assert(a.size()>=D);for(size_t j=0;j<D;j++){
        size_t k=j;while(k<a.size()&&!a[k][j])k++;assert(k<a.size());swap(a[j],a[k]);
        for(size_t i=j+1;i<a.size();i++)while(a[i][j]){
            I c=a[i][j]/a[j][j];for(size_t z=j;z<D;z++)a[i][z]-=c*a[j][z];
            if(a[i][j])swap(a[i],a[j]);
        }
        if(a[j][j]<0)for(size_t z=j;z<D;z++)a[j][z]=-a[j][z];
        for(size_t i=0;i<j;i++){I c=(a[i][j]-mod(a[i][j],a[j][j]))/a[j][j];for(size_t z=j;z<D;z++)a[i][z]-=c*a[j][z];}
    }Mat<D> b;copy_n(a.begin(),D,b.begin());return b;
}
template<size_t D> bool coords(Mat<D> const& a,Vec<D> x,Vec<D>& c){
    for(size_t i=0;i<D;i++){if(x[i]%a[i][i])return false;c[i]=x[i]/a[i][i];for(size_t j=i;j<D;j++)x[j]-=c[i]*a[i][j];}return true;
}
template<size_t D> bool member(Mat<D> const&a,Vec<D>x){Vec<D>c;return coords(a,x,c);}
U det(M4 const&a){U d=1;for(int i=0;i<4;i++)d*=a[i][i];return d;}
int coeffmask(M4 const&a,V4 x){V4 c;assert(coords(a,x,c));int b=0;for(int i=0;i<4;i++)b|=(c[i]&1)<<i;return b;}
struct Mon{array<int,4> p;array<int,4> u;bool operator==(Mon const&b)const{return p==b.p&&u==b.u;}bool operator!=(Mon const&b)const{return !(*this==b);}bool operator<(Mon const&b)const{return p<b.p||(p==b.p&&u<b.u);}};
Mon identity(int q){return {{0,1,2,3},{1%q,1%q,1%q,1%q}};}
Mon mul(Mon const&g,Mon const&h,int q){Mon a;for(int i=0;i<4;i++){a.p[i]=h.p[g.p[i]];a.u[i]=I(g.u[i])*h.u[g.p[i]]%q;}return a;}
int invunit(int u,int q){if(q==1)return 0;int x=1;for(int bit=2;bit<q;bit*=2)if((I(x)*u)&bit)x+=bit;assert(I(x)*u%q==1);return x;}
Mon inverse(Mon const&g,int q){Mon a;for(int i=0;i<4;i++){a.p[g.p[i]]=i;a.u[g.p[i]]=invunit(g.u[i],q);}return a;}
V4 act(Mon const&g,V4 const&x,int q){V4 y;for(int i=0;i<4;i++)y[i]=mod(I(g.u[i])*x[g.p[i]],q);return y;}
M4 actmat(Mon const&g,M4 const&a,int q){vector<V4>b;for(auto x:a)b.push_back(act(g,x,q));for(int i=0;i<4;i++){V4 x{};x[i]=q;b.push_back(x);}return hnf<4>(b);}
vector<array<int,4>> perms;
int pindex(array<int,4> const&p){auto i=lower_bound(perms.begin(),perms.end(),p);assert(i!=perms.end()&&*i==p);return i-perms.begin();}
vector<int> log5,logsign,pow5;
void initunits(int q){log5.assign(q,-1);logsign.assign(q,-1);pow5.clear();int d=q>=4?q/4:1;int x=1%q;for(int i=0;i<d;i++){pow5.push_back(x);log5[x]=i;logsign[x]=0;if(q>=4){log5[mod(-x,q)]=i;logsign[mod(-x,q)]=1;}x=I(x)*5%q;}if(q==2){log5[1]=0;logsign[1]=0;}}
// Schreier reduction of an arbitrary generator set of a monomial stabilizer.
// First generate the permutation projection using few original generators.
// The diagonal kernel is a subgroup of (Z/2)^4 x (Z/(q/4))^4 and is compressed by HNF.
vector<Mon> compress(vector<Mon> gs,int q){
    sort(gs.begin(),gs.end());gs.erase(unique(gs.begin(),gs.end()),gs.end());Mon id=identity(q);gs.erase(remove(gs.begin(),gs.end(),id),gs.end());
    vector<Mon> pgens,trans(24);array<bool,24> seen{};vector<int> queue;
    auto build=[&](){seen.fill(false);queue={0};seen[0]=true;trans[0]=id;for(size_t i=0;i<queue.size();i++)for(auto const&g:pgens){Mon h=mul(g,trans[queue[i]],q);int p=pindex(h.p);if(!seen[p]){seen[p]=true;trans[p]=h;queue.push_back(p);}}};
    build();for(auto const&g:gs)if(!seen[pindex(g.p)]){pgens.push_back(g);build();}
    vector<Vec<8>> rows;int m0=q>=4?2:1,m1=q>=4?q/4:1;for(int i=0;i<8;i++){Vec<8>v{};v[i]=i<4?m0:m1;rows.push_back(v);}auto B=hnf<8>(rows);
    if(q>2)for(int pi:queue)for(auto const&g:gs){Mon x=mul(g,trans[pi],q);int p=pindex(x.p);Mon h=mul(inverse(trans[p],q),x,q);assert(pindex(h.p)==0);Vec<8>v{};for(int i=0;i<4;i++){assert(logsign[h.u[i]]>=0);v[i]=logsign[h.u[i]];v[4+i]=log5[h.u[i]];}
        if(!member(B,v)){vector<Vec<8>>a(B.begin(),B.end());a.push_back(v);B=hnf<8>(a);}}
    vector<Mon> out=pgens;for(auto v:B){Mon g=id;for(int i=0;i<4;i++){g.u[i]=pow5[mod(v[4+i],m1)];if(v[i]&1)g.u[i]=mod(-g.u[i],q);}if(g!=id)out.push_back(g);}return out;
}
vector<int> spaces;int spaceidx[65536],spandim[65536];
void initspaces(){spaces={1};fill_n(spaceidx,65536,-1);spaceidx[1]=0;for(size_t i=0;i<spaces.size();i++)for(int x=1;x<16;x++)if(!(spaces[i]>>x&1)){int v=spaces[i];for(int y=0;y<16;y++)if(spaces[i]>>y&1)v|=1<<(x^y);if(spaceidx[v]<0){spaceidx[v]=spaces.size();spaces.push_back(v);}}assert(spaces.size()==67);for(int x:spaces)spandim[x]=__builtin_ctz(__builtin_popcount((unsigned)x));}
int sumspace(int a,int b){int c=0;for(int x=0;x<16;x++)if(a>>x&1)for(int y=0;y<16;y++)if(b>>y&1)c|=1<<(x^y);return c;}
int transform(int U,array<int,16> const&map){int v=0;for(int i=0;i<16;i++)if(U>>i&1)v|=1<<map[i];return v;}
array<int,16> binarymap(M4 const&A,Mon const&g,int q){array<int,16> b{};for(int i=0;i<4;i++)b[1<<i]=coeffmask(A,act(g,A[i],q));for(int x=1;x<16;x++)if(x&(x-1))b[x]=b[x&-x]^b[x&(x-1)];assert(set<int>(b.begin(),b.end()).size()==16);return b;}
M4 lift(M4 const&A,int U){vector<V4>rows;for(auto r:A){for(auto &x:r)x*=2;rows.push_back(r);}int span=1;for(int x=1;x<16;x++)if((U>>x&1)&&!(span>>x&1)){V4 y{};for(int i=0;i<4;i++)if(x>>i&1)for(int j=0;j<4;j++)y[j]+=A[i][j];rows.push_back(y);int v=span;for(int j=0;j<16;j++)if(v>>j&1)span|=1<<(j^x);}assert(span==U);return hnf<4>(rows);}
int Wmask(M4 const&A,int q){int m=0;for(int x=0;x<16;x++){V4 v{};for(int i=0;i<4;i++)if(x>>i&1)v[i]=q/2;if(member(A,v))m|=1<<x;}return m;}
U sumdet(M4 const&A,M4 const&B,int s){vector<V4>rows(A.begin(),A.end());for(auto r:B){for(int i=0;i<4;i++)if(s>>i&1)r[i]=-r[i];rows.push_back(r);}return det(hnf<4>(rows));}
U selfsum(M4 const&A){U z=det(A);for(int s=2;s<16;s+=2)z+=sumdet(A,A,s);return z;}
struct Rep{M4 a;vector<Mon> stab;U orbit;};
struct Lift{M4 a;int U,W;uint64_t self,det;};
U comparisons=0,allpairs=0,rigidpairs=0;bool collision=false;
void printmat(M4 const&a){for(auto r:a){for(auto x:r)cout<<x<<" ";cout<<"; ";}cout<<endl;}
bool check(vector<Lift> const&v,int q){
    map<pair<int,U>,vector<int>> buckets;for(int i=0;i<(int)v.size();i++)buckets[{v[i].W,v[i].self}].push_back(i);
    for(auto const&[key,ix]:buckets)for(int k=0;k<(int)ix.size();k++)for(int j=0;j<k;j++){const auto&a=v[ix[k]],&b=v[ix[j]];assert(a.det==b.det);++comparisons;U z=0;bool sign=false;for(int s=0;s<16;s+=2){U d=sumdet(a.a,b.a,s);if(d==a.det){sign=true;break;}z+=d;}if(sign){++rigidpairs;continue;}if(z==a.self){cout<<"COLLISION q="<<q<<" W="<<a.W<<" U="<<a.U<<","<<b.U<<" self="<<z<<endl;printmat(a.a);printmat(b.a);return false;}}
    for(auto const&[key,ix]:buckets)allpairs+=U(ix.size())*(ix.size()-1)/2;return true;
}
vector<Rep> step(vector<Rep> const&prev,int q){int Q=2*q;initunits(Q);vector<Rep> next;U raw=0,tuples=0,groups=0,checkedbase=0;map<int,U> ranks;
    for(auto const&R:prev){auto const&A=R.a;vector<Mon> gs=R.stab;for(auto&g:gs)for(auto&u:g.u)if(q==1)u=1; // lift actual units, q=1 special
        if(q>1)for(int i=0;i<4;i++){Mon g=identity(Q);g.u[i]=1+q;gs.push_back(g);}if(q==1)for(auto&g:gs)for(int i=0;i<4;i++)g.u[i]=1;
        int Rspace=1;for(int i=0;i<4;i++){V4 x{};x[i]=q;int b=coeffmask(A,x),v=Rspace;for(int y=0;y<16;y++)if(v>>y&1)Rspace|=1<<(y^b);}
        vector<Lift> v;array<int,67> eligible;eligible.fill(-1);for(int uSpace:spaces)if(sumspace(uSpace,Rspace)==65535){auto B=lift(A,uSpace);int W=Wmask(B,Q);U detB=det(B);assert(detB==det(A)*(16>>spandim[uSpace]));eligible[spaceidx[uSpace]]=v.size();v.push_back({B,uSpace,W,selfsum(B),detB});}
        tuples+=v.size();raw+=R.orbit*v.size();if(!check(v,Q)){collision=true;return {};}
        vector<array<int,16>> maps;for(auto const&g:gs)maps.push_back(binarymap(A,g,Q));
        vector<bool> seen(v.size());for(int i=0;i<(int)v.size();i++)if(!seen[i]){
            vector<int> queue{i};seen[i]=true;vector<Mon> trans(v.size());trans[i]=identity(Q);vector<Mon> stab;
            for(size_t j=0;j<queue.size();j++)for(size_t k=0;k<gs.size();k++){
                int U=transform(v[queue[j]].U,maps[k]);int l=eligible[spaceidx[U]];assert(l>=0);Mon x=mul(gs[k],trans[queue[j]],Q);
                if(!seen[l]){seen[l]=true;trans[l]=x;queue.push_back(l);}else {Mon h=mul(inverse(trans[l],Q),x,Q);if(h!=identity(Q))stab.push_back(h);}
            }
            // Every Schreier element fixes this representative (checked in the binary quotient by construction).
            auto gens=compress(move(stab),Q);for(auto const&g:gens)assert(transform(v[i].U,binarymap(A,g,Q))==v[i].U);
            U orbit=R.orbit*queue.size();groups+=orbit;ranks[spandim[v[i].W]]+=orbit;next.push_back({v[i].a,move(gens),orbit});
        }
        ++checkedbase;if(checkedbase%100000==0)cerr<<"q="<<Q<<" bases="<<checkedbase<<"/"<<prev.size()<<" next="<<next.size()<<endl;
    }
    assert(raw==groups);cout<<"PASS q="<<Q<<" bases="<<prev.size()<<" lifts="<<tuples<<" all="<<raw<<" reps="<<next.size()<<" comparisons="<<comparisons<<" sign-equiv="<<rigidpairs<<" ranks";for(auto [k,v]:ranks)cout<<" "<<k<<":"<<v;cout<<endl;return next;
}
int main(int argc,char**argv){int maxk=argc>1?atoi(argv[1]):6;assert(maxk>=1&&maxk<=14);array<int,4> p{0,1,2,3};do{perms.push_back(p);}while(next_permutation(p.begin(),p.end()));initspaces();M4 I{};for(int i=0;i<4;i++)I[i][i]=1;vector<Mon> gens;for(int i=0;i<3;i++){Mon g=identity(1);swap(g.p[i],g.p[i+1]);gens.push_back(g);}vector<Rep> reps{{I,gens,1}};for(int k=1;k<=maxk;k++){comparisons=allpairs=rigidpairs=0;reps=step(reps,1<<(k-1));if(collision)return 1;}return 0;}

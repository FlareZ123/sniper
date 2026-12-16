// A40: exact final extension of compatible a=3,b=4 partial AU codes.
// Input: 16 primal basis words C0, then 19 restricted dual basis words D0.
// Each word packs seven output bytes (ground basis X then P), H/H* low nibble.
// Unsigned decimal or 0x-prefixed hex. Run without NDEBUG.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <random>
#include <string>
#include <vector>
using namespace std;
using U=uint64_t;
constexpr U MASK56=(U(1)<<56)-1;
constexpr U TOP=(U(1)<<24)-1;
constexpr U HM=0x0f0f0f0f0f0f0fULL;
constexpr U QM=MASK56^HM;
constexpr int G=13,T=8,W=G+T,GN=1<<G,TN=1<<T,WN=1<<W;
int hi(U v){assert(v);return 63-__builtin_clzll(v);}
int par(U v){return __builtin_parityll(v);}
struct Basis {
    array<U,64> b{}; int dim=0;
    U reduce(U v) const {while(v){int k=hi(v);if(!b[k]){ // reduce lower pivots too
            for(int j=k-1;j>=0;--j)if((v>>j&1)&&b[j])v^=b[j];
            return v;
        }v^=b[k];}return 0;}
    bool add(U v){v=reduce(v);if(!v)return false;b[hi(v)]=v;++dim;return true;}
    bool has(U v)const{return reduce(v)==0;}
};
vector<U> orthogonal(const vector<U>& rows,int n){
    // Row reduction with least pivot gives a direct nullspace basis.
    vector<U> a=rows;int k=0;vector<int> piv;
    for(int j=0;j<n;++j){int i=k;while(i<(int)a.size()&&!(a[i]>>j&1))++i;if(i==(int)a.size())continue;
        swap(a[k],a[i]);for(int i=0;i<(int)a.size();++i)if(i!=k&&(a[i]>>j&1))a[i]^=a[k];piv.push_back(j);++k;}
    vector<U> out;for(int j=0;j<n;++j)if(find(piv.begin(),piv.end(),j)==piv.end()){
        U v=U(1)<<j;for(int i=0;i<k;++i)if(a[i]>>j&1)v|=U(1)<<piv[i];for(U r:rows)assert(!par(r&v));out.push_back(v);}
    assert((int)out.size()==n-k);return out;
}
vector<U> span(const vector<U>& b){vector<U> a{0};for(U v:b){int n=a.size();for(int i=0;i<n;++i)a.push_back(a[i]^v);}return a;}
int eval(U a,int v){int x=0;for(int i=0;i<7;++i)if(v>>i&1)x^=(a>>(8*i))&255;return x;}
int eval3(U a,array<int,3> const& l){return eval(a,l[0])|(eval(a,l[1])<<8)|(eval(a,l[2])<<16);}
int rankword(U a){Basis b;for(int i=0;i<7;++i)b.add((a>>(8*i))&255);return b.dim;}
int topq(U a){return ((a>>4)&15)|((a>>8)&240)|((a>>12)&3840);}
int ranktop(int a){Basis b;for(int i=0;i<3;++i)b.add((a>>(4*i))&15);return b.dim;}
// All 3-spaces by least-pivot RREF. Every nonpivot column may occur only
// in rows whose pivot is earlier. Returns 11811 for dimension seven.
void spaces3(function<void(array<int,3> const&)> fn){
    for(int p=0;p<7;++p)for(int q=p+1;q<7;++q)for(int r=q+1;r<7;++r){
        array<int,3> a{1<<p,1<<q,1<<r};int piv[3]={p,q,r};vector<pair<int,int>> free;
        for(int i=0;i<3;++i)for(int j=piv[i]+1;j<7;++j)if(j!=p&&j!=q&&j!=r)free.emplace_back(i,j);
        for(int z=0;z<(1<<free.size());++z){auto b=a;for(int j=0;j<(int)free.size();++j)if(z>>j&1)b[free[j].first]|=1<<free[j].second;fn(b);}
    }
}
// Kernel coefficients of a column matrix; pivot elimination stores the
// original coefficient vectors. Works for any number of columns <=64.
vector<U> dependencies(const vector<U>& a,int& rank){
    array<U,64> val{},coef{};vector<U> dep;rank=0;
    for(int i=0;i<(int)a.size();++i){U v=a[i],c=U(1)<<i;while(v){int j=hi(v);if(!val[j]){val[j]=v;coef[j]=c;++rank;break;}v^=val[j];c^=coef[j];}if(!v)dep.push_back(c);}
    return dep;
}
struct Search{
    const vector<uint8_t>& bad;long long nodes=0;array<vector<int>,TN> fibers;vector<int> chosen;
    Search(const vector<uint8_t>& b):bad(b){for(int u=1;u<TN;++u)for(int g=0;g<GN;++g)if(!bad[(u<<G)|g])fibers[u].push_back(g);}
    bool solve(vector<int> const& points){
        ++nodes;if(points.size()==TN)return true;
        bool used[TN]{};for(int z:points)used[z>>G]=true;
        int bestu=-1;vector<int> best;
        // Choose a currently unspanned top point with the fewest compatible lifts.
        for(int u=1;u<TN;++u)if(!used[u]){
            if(fibers[u].empty())return false;
            vector<int> a;
            for(int g:fibers[u]){int z=(u<<G)|g;bool ok=true;for(int y:points)if(bad[z^y]){ok=false;break;}if(ok){a.push_back(z);if(bestu>=0&&a.size()>=best.size())break;}}
            if(a.empty())return false;
            if(bestu<0||a.size()<best.size()){bestu=u;best=move(a);if(best.size()==1)break;}
        }
        assert(bestu>=0&&!best.empty());
        for(int z:best){vector<int> next=points;for(int y:points)next.push_back(y^z);chosen.push_back(z);if(solve(next))return true;chosen.pop_back();}
        return false;
    }
};
void verify_full(vector<U> const& c){
    assert(c.size()==24);int count=0;
    spaces3([&](auto const& l){Basis b;for(U a:c)b.add(eval3(a,l));bool x=l==array<int,3>{1,2,4};assert(b.dim==(x?16:24));++count;});assert(count==11811);
}
// Deterministic unit tests for the algebra and RREF enumeration. This is
// NOT a census of actual AU partial lifts.
void selftest(){
    mt19937_64 rng(40);int checks=0;
    for(int it=0;it<300;++it){int n=1+rng()%12,m=1+rng()%12;vector<U> a(m);for(U& x:a)x=rng()&((U(1)<<n)-1);int r;auto d=dependencies(a,r);auto ds=span(d);int k=0;for(int z=0;z<(1<<m);++z){U v=0;for(int j=0;j<m;++j)if(z>>j&1)v^=a[j];if(!v)++k;assert((find(ds.begin(),ds.end(),z)!=ds.end())==(!v));}assert(k==(1<<(m-r)));auto o=orthogonal(a,n);assert(o.size()==size_t(n-r));++checks;}
    vector<vector<int>> seen;spaces3([&](auto const& l){vector<int>s;for(int z=0;z<8;++z){int y=0;for(int j=0;j<3;++j)if(z>>j&1)y^=l[j];s.push_back(y);}sort(s.begin(),s.end());seen.push_back(s);});sort(seen.begin(),seen.end());assert(seen.size()==11811&&adjacent_find(seen.begin(),seen.end())==seen.end());
    // Graph search with exactly one permissible full graph; then remove a
    // nonbasis top point, which makes the instance impossible.
    vector<uint8_t> bad(WN,1);array<int,T> cols{};for(int& x:cols)x=rng()&(GN-1);for(int u=1;u<TN;++u){int g=0;for(int i=0;i<T;++i)if(u>>i&1)g^=cols[i];bad[(u<<G)|g]=0;}
    Search s(bad);assert(s.solve({0})&&s.chosen.size()==T);for(int g=0;g<GN;++g)bad[(255<<G)|g]=1;Search t(bad);assert(!t.solve({0}));
    cout<<"SELFTEST "<<checks<<" exact dependency/nullspace cases, 11811 unique spaces, graph SAT/UNSAT PASS\n";
}
int main(int argc,char**argv){
    if(argc==2&&string(argv[1])=="--selftest"){selftest();return 0;}
    if(argc!=2){cerr<<"usage: flag_extend40 INPUT or --selftest\n";return 2;}
    ifstream in(argv[1]);vector<U> c(16),d(19);string s;
    for(auto* a:{&c,&d})for(U& v:*a){assert(in>>s);v=stoull(s,nullptr,0);assert(!(v&~MASK56));}
    assert(!(in>>s));Basis cb,db;for(U a:c){assert(cb.add(a));assert(!topq(a));}for(U a:d){assert(db.add(a));assert(!(a&HM&~TOP));for(U v:c)assert(!par(a&v));}
    int bottom=0,topdual=0,kh=0;for(U a:span(c)){if(!a)continue;int r=rankword(a);if(!(a&TOP)){assert(r==4);++bottom;if(!(a&QM))++kh;}else assert(r>=5);}
    for(U a:span(d)){if(!a)continue;int r=rankword(a);if(!(a&~TOP)){assert(r==3);++topdual;}else assert(r>=4);}
    assert(bottom==255&&topdual==255&&kh==7);
    // Cbig=D0^perp. Start its basis with C0, then the 13 bottom-H
    // complement coordinates, then eight top-Q coordinates.
    vector<U> b=c;for(int j=3;j<7;++j)for(int i=0;i<4;++i){U a=U(1)<<(8*j+i);assert(!any_of(d.begin(),d.end(),[&](U x){return par(x&a);}));if(cb.add(a))b.push_back(a);}
    assert(b.size()==29);for(U a:orthogonal(d,56))if(cb.add(a))b.push_back(a);assert(b.size()==37);
    Basis ub;for(int i=29;i<37;++i)assert(ub.add(topq(b[i])));for(int u=1;u<TN;++u){int v=0;for(int i=0;i<T;++i)if(u>>i&1)v^=topq(b[29+i]);assert(ranktop(v)>=2);}
    vector<uint8_t> bad(WN);int n=0;array<int,4> js{};long long marked=0;
    spaces3([&](auto const& l){if(l==array<int,3>{1,2,4})return;++n;Basis pb;for(int x:l)pb.add(x>>3);++js[3-pb.dim];
        vector<U> v;Basis test;for(U a:b)v.push_back(eval3(a,l));for(int i=0;i<16;++i)assert(test.add(v[i]));int r;auto dep=dependencies(v,r);assert(r==24&&dep.size()==13);
        int z[8192]={};int len=1;Basis qb;for(U t:dep){int p=t>>16;assert(qb.add(p));for(int j=0;j<len;++j)z[len+j]=z[j]^p;len*=2;}assert(len==8192);
        for(int i=0;i<len;++i){marked+=!bad[z[i]];bad[z[i]]=1;}
    });assert(n==11810&&js[0]==7680&&js[1]==3920&&js[2]==210);
    cout<<"forbidden spaces "<<n<<" distinct quotient points "<<marked<<" of "<<WN<<"\n";
    Search s0(bad);int mn=GN,mx=0,empty=0;long long total=0;for(int u=1;u<TN;++u){int z=s0.fibers[u].size();mn=min(mn,z);mx=max(mx,z);empty+=z==0;total+=z;}cout<<"fiber min "<<mn<<" max "<<mx<<" empty "<<empty<<" total allowed "<<total<<"\n";
    if(empty){cout<<"UNSAT empty top fiber\n";return 0;}
    bool sat=s0.solve({0});cout<<(sat?"SAT":"UNSAT")<<" graph nodes "<<s0.nodes<<"\n";
    if(sat){vector<U> full=c;for(int z:s0.chosen){U a=0;for(int i=0;i<W;++i)if(z>>i&1)a^=b[16+i];full.push_back(a);}verify_full(full);cout<<"VERIFIED full matrix representation basis\n";for(U a:full)cout<<a<<"\n";}
}

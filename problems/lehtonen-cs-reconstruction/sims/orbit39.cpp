// Exact equivariant connectivity certificates for balanced weighted pairings.
// A code is a literal base-k slot labelling, not a quotient-only edge.
#include <algorithm>
#include <array>
#include <boost/multiprecision/cpp_int.hpp>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <memory>
#include <numeric>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using namespace std;
using Big = boost::multiprecision::cpp_int;
using Pid = uint16_t;
using Vec = vector<int>;
struct VecHash { size_t operator()(const Vec& v) const { size_t h=0; for(int x:v) h=h*1000003u+size_t(x)+1; return h; } };
struct Sym {
    int k,g; vector<array<uint8_t,7>> ps; vector<Pid> inverse; vector<Pid> cache; array<int,8> fact{};
    explicit Sym(int K):k(K) {
        if(k<2||k>7) throw runtime_error("alphabet size must be 2..7");
        fact[0]=1; for(int i=1;i<=k;i++) fact[i]=fact[i-1]*i;
        array<uint8_t,7> p{}; iota(p.begin(),p.begin()+k,0);
        do { ps.push_back(p); } while(next_permutation(p.begin(),p.begin()+k));
        g=(int)ps.size(); assert(g==fact[k]); cache.assign(size_t(g)*g,numeric_limits<Pid>::max());
        inverse.resize(g); for(int a=0;a<g;a++){array<uint8_t,7> q{};for(int i=0;i<k;i++)q[ps[a][i]]=i;inverse[a]=rank(q);}
    }
    Pid rank(const array<uint8_t,7>&p) const { int r=0,mask=0; for(int i=0;i<k;i++){int v=p[i];r+=(v-__builtin_popcount(unsigned(mask&((1<<v)-1))))*fact[k-i-1];mask|=1<<v;}return (Pid)r; }
    Pid mul(Pid a,Pid b) { if(!a)return b;if(!b)return a;auto& z=cache[size_t(a)*g+b]; if(z!=numeric_limits<Pid>::max())return z;array<uint8_t,7>p{}; for(int i=0;i<k;i++)p[i]=ps[a][ps[b][i]];return z=rank(p); }
    Pid inv(Pid a) const { return inverse[a]; }
    Pid swap_adj(int i) const { auto p=ps[0];swap(p[i],p[i+1]);return rank(p); }
    pair<Vec,Pid> canon(const Vec&v) const { array<uint8_t,7>p=ps[0];sort(p.begin(),p.begin()+k,[&](int a,int b){return v[a]!=v[b]?v[a]<v[b]:a<b;});Vec w(k);for(int i=0;i<k;i++)w[i]=v[p[i]];return {w,rank(p)}; }
};
struct Sub {
    vector<uint64_t> seen; vector<Pid> gen,elts;
    bool has(Pid a) const { return seen.empty()?a==0:((seen[a>>6]>>(a&63))&1u); }
    void put(Pid a){ seen[a>>6]|=uint64_t(1)<<(a&63);elts.push_back(a); }
    bool add(Sym&S,Pid a){
        if(has(a))return false;
        if(seen.empty()){seen.assign((S.g+63)/64,0);put(0);}
        gen.push_back(a);
        size_t old=elts.size();
        // H was closed under all old generators; only the new generator needs testing on old elements.
        for(size_t i=0;i<old;i++){Pid b=S.mul(elts[i],a);if(!has(b))put(b);}
        for(size_t i=old;i<elts.size();i++)for(Pid c:gen){Pid b=S.mul(elts[i],c);if(!has(b))put(b);}
        return true;
    }
};
struct EqDSU {
    Sym&S; vector<int> parent,sz; vector<Pid> pot; vector<Sub> hs; vector<uint8_t> inited; const vector<Vec>& profiles; int P;
    EqDSU(Sym&s,const vector<Vec>& p):S(s),parent(2*p.size()),sz(2*p.size(),1),pot(2*p.size()),hs(2*p.size()),inited(2*p.size()),profiles(p),P((int)p.size()){iota(parent.begin(),parent.end(),0);}
    void init(int u){if(inited[u])return;inited[u]=1;const auto&v=profiles[u%P];for(int i=0;i+1<S.k;i++)if(v[i]==v[i+1])hs[u].add(S,S.swap_adj(i));}
    int root(int u){init(u);if(parent[u]==u)return u;int p=parent[u],r=root(p);pot[u]=S.mul(pot[p],pot[u]);return parent[u]=r;}
    bool join(int u,int v,Pid label){int a=root(u),b=root(v);Pid h=S.mul(S.mul(pot[u],label),S.inv(pot[v]));if(a==b)return hs[a].add(S,h);
        if(sz[a]<sz[b]){swap(a,b);h=S.inv(h);}parent[b]=a;pot[b]=h;sz[a]+=sz[b];
        for(Pid g:hs[b].gen)hs[a].add(S,S.mul(S.mul(h,g),S.inv(h)));hs[b]=Sub{};return true;
    }
    bool aligned(int i){int a=root(i),b=root(i+P);return a==b&&hs[a].has(S.mul(pot[i],S.inv(pot[i+P])));}
};
struct SlotGroup {int a,b,n;vector<Big> prefix;};
struct Test {
    Sym&S; int k,N=0,M=0,P; vector<SlotGroup> groups; vector<Vec> profiles; unordered_map<Vec,int,VecHash> ids; vector<Big> cert; uint64_t visits=0;
    unique_ptr<EqDSU>d; vector<vector<Vec>> choices; // indexed by source capacity, complete per-bin allocations
    vector<Vec> alloc; Vec rem,y; int sid,side; uint64_t limit,used; bool stop;
    vector<int> order;
    Test(Sym&s,const array<int,16>& mat):S(s),k(s.k){
        array<int,4>rs{},cs{}; Big off=1;
        for(int j=0;j<16;j++){int n=mat[j];if(n<0)throw runtime_error("negative stock");if(!n)continue;int a=j/4+1,b=j%4+1;rs[a-1]+=n;cs[b-1]+=n;N+=a*n;M+=n;SlotGroup g={a,b,n,{Big(0)}};for(int z=0;z<n;z++){g.prefix.push_back(g.prefix.back()+off);off*=k;}groups.push_back(move(g));}
        if(rs!=cs)throw runtime_error("unbalanced margins");
        Vec x(k);enumerateProfiles(0,N,0,x);P=(int)profiles.size();d=make_unique<EqDSU>(S,profiles);
        // Start with sparse profiles. Among equally supported profiles prefer concentrated ones.
        order.resize(P);iota(order.begin(),order.end(),0);sort(order.begin(),order.end(),[&](int a,int b){auto&A=profiles[a];auto&B=profiles[b];int za=count(A.begin(),A.end(),0),zb=count(B.begin(),B.end(),0);if(za!=zb)return za>zb;return A.back()!=B.back()?A.back()>B.back():A<B;});
        alloc.assign(k,Vec(groups.size()));rem.resize(groups.size());y.resize(k);
    }
    void enumerateProfiles(int i,int n,int lo,Vec& x){if(i==k-1){if(n<lo)return;x[i]=n;ids.emplace(x,(int)profiles.size());profiles.push_back(x);return;}for(int v=lo;v*(k-i)<=n;v++){x[i]=v;enumerateProfiles(i+1,n-v,v,x);}}
    int a(int j)const{return side?groups[j].b:groups[j].a;}int b(int j)const{return side?groups[j].a:groups[j].b;}
    void genChoices(int j,int n,int target,Vec& v,vector<Vec>&out){if(j==(int)groups.size()){if(n==0)out.push_back(v);return;}int lim=min(groups[j].n,n/a(j));for(int z=0;z<=lim;z++){v[j]=z;genChoices(j+1,n-z*a(j),target,v,out);}}
    void makeChoices(int newSide){side=newSide;choices.clear();choices.resize(N+1);Vec v(groups.size());for(int n=0;n<=N;n++){genChoices(0,n,n,v,choices[n]);auto cost=[&](const Vec& v){int s=0;for(int j=0;j<(int)v.size();j++)s+=v[j]*b(j);return abs(s-n);};sort(choices[n].begin(),choices[n].end(),[&](const Vec&u,const Vec&v){int a=cost(u),b=cost(v);return a!=b?a<b:u<v;});}}
    void record(){auto [w,p]=S.canon(y);auto it=ids.find(w);if(it==ids.end())throw runtime_error("missing canonical content");int tid=it->second;bool fresh=side?d->join(tid,sid+P,S.inv(p)):d->join(sid,tid+P,p);if(!fresh)return;Big code=0;for(int j=0;j<(int)groups.size();j++){int off=0;for(int i=0;i<k;i++){int end=off+alloc[i][j];code+=i*(groups[j].prefix[end]-groups[j].prefix[off]);off=end;}assert(off==groups[j].n);}cert.push_back(move(code));}
    void enumerateEdges(int i){if(stop)return;const Vec&x=profiles[sid];if(i==k-1){int s=0,t=0;for(int j=0;j<(int)groups.size();j++){s+=rem[j]*a(j);t+=rem[j]*b(j);}if(s!=x[i])return;if(i&&x[i]==x[i-1]&&rem<alloc[i-1])return;alloc[i]=rem;y[i]=t;++used;++visits;record();if(used>=limit)stop=true;return;}
        for(const auto&v:choices[x[i]]){if(stop)return;if(i&&x[i]==x[i-1]&&v<alloc[i-1])continue;bool ok=true;int t=0;for(int j=0;j<(int)v.size();j++){if(v[j]>rem[j]){ok=false;break;}t+=v[j]*b(j);}if(!ok)continue;alloc[i]=v;y[i]=t;for(int j=0;j<(int)v.size();j++)rem[j]-=v[j];enumerateEdges(i+1);for(int j=0;j<(int)v.size();j++)rem[j]+=v[j];}
    }
    bool all(){for(int i=0;i<P;i++)if(!d->aligned(i))return false;return true;}
    bool run(){vector<uint8_t>complete[2]={vector<uint8_t>(P),vector<uint8_t>(P)};for(uint64_t L=1;;L=(L>numeric_limits<uint64_t>::max()/4?numeric_limits<uint64_t>::max():L*4)){
        bool exhausted=true;
        for(int s=0;s<2;s++){
            makeChoices(s);
            for(int u:order){if(complete[s][u])continue;sid=u;limit=L;used=0;stop=false;for(int j=0;j<(int)groups.size();j++)rem[j]=groups[j].n;enumerateEdges(0);if(!stop)complete[s][u]=1;else exhausted=false;}
            if(all())return true;
        }
        if(exhausted)return false;
        if(L==numeric_limits<uint64_t>::max())throw runtime_error("edge enumeration limit");
    }}
    void print(){bool ok=run();cerr<<"N="<<N<<" slots="<<M<<" orbits="<<P<<" visits="<<visits<<" cert="<<cert.size()<<" aligned="<<ok<<"\n";if(!ok){cout<<"null\n"<<flush;return;}cout<<"[";for(size_t i=0;i<cert.size();i++){if(i)cout<<",";cout<<cert[i];}cout<<"]\n"<<flush;}
};
int main(int argc,char**argv){if(argc!=2)return 2;try{Sym s(stoi(argv[1]));array<int,16>M;while(cin>>M[0]){for(int j=1;j<16;j++)if(!(cin>>M[j]))return 2;Test t(s,M);t.print();}}catch(const exception&e){cerr<<e.what()<<"\n";return 3;}}

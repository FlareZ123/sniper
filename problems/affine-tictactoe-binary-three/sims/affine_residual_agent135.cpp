// Independent finite defense: affine normalization for the first 16 moves,
// then only the abstract residual hypergraph. Emits a proof that can be
// checked without trusting either normalizer or the move-selection heuristic.
#include <algorithm>
#include <array>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <limits>
#include <numeric>
#include <set>
#include <stdexcept>
#include <unordered_map>
#include <vector>
using U = uint32_t;
using K = uint64_t;
int pc(U x) { return __builtin_popcount(x); }
int low(U x) { return __builtin_ctz(x); }
U bit(int x) { return U(1) << x; }
U board(int n) { return n == 32 ? ~U(0) : bit(n)-1; }
K key(U a,U b) { return K(a) | (K(b)<<32); }
std::vector<U> flats;
std::vector<int> points(U mask) {
    std::vector<int> p;
    for (;mask;mask&=mask-1) p.push_back(low(mask));
    return p;
}
struct State { int n; std::vector<U> e; };
void reduce(State &s) {
    std::sort(s.e.begin(),s.e.end(),[](U a,U b) {
        return pc(a)!=pc(b)?pc(a)<pc(b):a<b;
    });
    std::vector<U> v;
    for (U e:s.e) {
        if (pc(e)>s.n/2) break;
        bool redundant=false;
        for (U f:v) if ((e&f)==f) { redundant=true; break; }
        if (!redundant) v.push_back(e);
    }
    std::sort(v.begin(),v.end()); s.e.swap(v);
}
State move(const State &s,int p) {
    State t{s.n-1,{}};
    U lo=bit(p)-1;
    for (U e:s.e) {
        if (s.n%2 && (e&bit(p))) continue;
        t.e.push_back((e&lo)|((e>>1)&~lo));
    }
    reduce(t); return t;
}
State residual(U a,U b) {
    auto free=points(~(a|b)); State s{int(free.size()),{}};
    for (U f:flats) if (!(f&b)) {
        U e=0;
        for (int i=0;i<s.n;++i) if (f&bit(free[i])) e|=bit(i);
        s.e.push_back(e);
    }
    reduce(s); return s;
}
// All permutations are stored old -> new, restricted to free points.
struct Affine { U a,b; std::vector<int> perm; };
Affine affine_normalize(U A,U B) {
    auto free=points(~(A|B));
    if (!A) { auto p=free; std::iota(p.begin(),p.end(),0); return {A,B,p}; }
    int C[32]; U Q[32]={};
    for (int x=0;x<32;++x) C[x]=(A&bit(x))?0:((B&bit(x))?1:2);
    for (int d=1;d<32;++d) {
        for (int x=0;x<32;++x) if ((x^d)>x) {
            int a=C[x],b=C[x^d]; if(a>b)std::swap(a,b);
            int t=(a==0?b:(a==1?b+2:5)); Q[d]+=U(1)<<(5*t);
        }
    }
    struct Basis { std::array<int,32> x{}; U mask=0; };
    std::vector<Basis> bases;
    for (int x=0;x<32;++x) if (C[x]==0) {
        Basis b; b.x[0]=x;b.mask=bit(x); bases.push_back(b);
    }
    for (int m=1;m<32;m*=2) {
        std::vector<Basis> next; std::array<U,32> best;
        best.fill(std::numeric_limits<U>::max());
        for (const Basis &b:bases) for (int x:points(~b.mask)) {
            int d=x^b.x[0]; std::array<U,32> score{};
            for (int i=0;i<m;++i) {
                int y=b.x[i]^d;score[2*i]=C[y];score[2*i+1]=Q[y^b.x[0]];
            }
            if (score>best) continue;
            if (score<best) { best=score;next.clear(); }
            if (next.size()>=8) continue; // heuristic, never a proof assumption
            Basis bb=b;
            for (int i=0;i<m;++i) {bb.x[m+i]=b.x[i]^d;bb.mask|=bit(bb.x[m+i]);}
            next.push_back(bb);
        }
        bases=std::move(next);
    }
    K best=std::numeric_limits<K>::max();std::array<int,32> f{};
    for (const Basis &b:bases) {
        U a=0,c=0;
        for (int i=0;i<32;++i) {if(A&bit(b.x[i]))a|=bit(i);if(B&bit(b.x[i]))c|=bit(i);}
        if (key(a,c)<best) {best=key(a,c);f=b.x;}
    }
    U a=U(best),b=U(best>>32);
    auto nf=points(~(a|b)); std::vector<int> p;
    for (int x:free) {
        int y=int(std::find(f.begin(),f.end(),x)-f.begin());
        auto it=std::find(nf.begin(),nf.end(),y);
        if(it==nf.end()) throw std::runtime_error("invalid affine relabeling");
        p.push_back(int(it-nf.begin()));
    }
    return {a,b,p};
}
// Vertex refinement on incidence profiles. Ties need not be canonical:
// relabeling a residual hypergraph by ANY permutation preserves the game.
std::vector<int> residual_normalize(State &s) {
    const int n=s.n;
    std::vector<int> order(n),color(n); std::iota(order.begin(),order.end(),0);
    if(n<=1||s.e.empty()) return order;
    using P=std::array<uint16_t,9>;
    P single[32]={},pair[32][32]={};
    for (U e:s.e) {
        int sz=pc(e);
        for(U m=e;m;m&=m-1) {
            int x=low(m);++single[x][sz];
            for(U t=m&(m-1);t;t&=t-1){int y=low(t);++pair[x][y][sz];++pair[y][x][sz];}
        }
    }
    std::sort(order.begin(),order.end(),[&](int a,int b){return single[a]!=single[b]?single[a]<single[b]:a<b;});
    int k=0;
    for(int i=0;i<n;++i){if(i&&single[order[i]]!=single[order[i-1]])++k;color[order[i]]=k;}
    for(int step=0;step<5&&k+1<n;++step){
        std::vector<std::vector<std::pair<int,P>>> sig(n);
        for(int x=0;x<n;++x){for(int y=0;y<n;++y)if(x!=y)sig[x].push_back({color[y],pair[x][y]});std::sort(sig[x].begin(),sig[x].end());}
        std::sort(order.begin(),order.end(),[&](int a,int b){if(color[a]!=color[b])return color[a]<color[b];if(sig[a]!=sig[b])return sig[a]<sig[b];return a<b;});
        int nk=0;std::vector<int> c(n);
        for(int i=0;i<n;++i){if(i&&(color[order[i]]!=color[order[i-1]]||sig[order[i]]!=sig[order[i-1]]))++nk;c[order[i]]=nk;}
        color.swap(c);if(nk==k)break;k=nk;
    }
    std::vector<int> inv(n);
    for(int i=0;i<n;++i)inv[order[i]]=i;
    for(U &e:s.e){U f=0;for(int x:points(e))f|=bit(inv[x]);e=f;}
    std::sort(s.e.begin(),s.e.end());return inv;
}
// Produces actual disjoint two-point subsets meeting every edge.
// A budget exhaustion merely forgoes a possible shortcut.
bool pair_cover(U free,const std::vector<U>& edges,int& budget,std::vector<U>& witness) {
    if(edges.empty())return true;
    if(--budget<0)return false;
    U chosen=0;int len=33;
    for(U e:edges){U avail=e&free;int r=pc(avail);if(r<2)return false;if(r<len){len=r;chosen=avail;}}
    struct Choice{U pair;int count;};std::vector<Choice> choices;
    for(U m=chosen;m;m&=m-1)for(U n=m&(m-1);n;n&=n-1){
        U pair=bit(low(m))|bit(low(n));int count=0;
        for(U e:edges)count+=(e&pair)==pair;
        choices.push_back({pair,count});
    }
    std::sort(choices.begin(),choices.end(),[](auto a,auto b){return a.count!=b.count?a.count>b.count:a.pair<b.pair;});
    for(auto c:choices){
        std::vector<U> rem;for(U e:edges)if((e&c.pair)!=c.pair)rem.push_back(e);
        if(pair_cover(free^c.pair,rem,budget,witness)){witness.push_back(c.pair);return true;}
        if(budget<0)return false;
    }
    return false;
}
struct Result { int id; std::vector<int> perm; };
struct Edge { int p; Result child; };
struct Node { int n=0; char kind='?';std::vector<U> pairs;std::vector<Edge> edges; };
std::vector<Node> nodes;
std::unordered_map<K,int> affine_memo;
struct Hash { size_t operator()(const std::vector<U>&v) const {K h=0xcbf29ce484222325ULL;for(U x:v){h^=x;h*=1099511628211ULL;}return h;} };
std::unordered_map<std::vector<U>,int,Hash> residual_memo[33];
int add_node() {int id=int(nodes.size());nodes.emplace_back();return id;}
void prove_node(int id,const State &s,const std::function<Result(int)>& next) {
    Node node;node.n=s.n;
    int n=s.n,W=0,w[32]={},joint[32][32]={};std::array<int,8> near[32]{};
    for(U e:s.e){
        int r=pc(e);if(!r)throw std::runtime_error("Maker wins");
        int v=1<<(8-r);W+=v;
        for(U m=e;m;m&=m-1){int p=low(m);w[p]+=v;++near[p][r-1];for(U t=m&(m-1);t;t&=t-1){int q=low(t);joint[p][q]+=v;joint[q][p]+=v;}}
    }
    int mx=*std::max_element(w,w+32);bool maker=n%2==0;
    if((maker?W+mx:W)<256){node.kind='T';nodes[id]=std::move(node);return;}
    int budget=2000;
    if(maker&&n<=24&&pair_cover(board(n),s.e,budget,node.pairs)){node.kind='P';nodes[id]=std::move(node);return;}
    if(maker){node.kind='M';for(int p=0;p<n;++p)node.edges.push_back({p,next(p)});}
    else{
        node.kind='B';int p=-1,best=std::numeric_limits<int>::max();
        for(int x=0;x<n;++x){
            int threat=0;for(int y=0;y<n;++y)if(x!=y)threat=std::max(threat,w[y]-joint[x][y]);
            int v=W-w[x]+threat;
            if(p==-1||v<best||(v==best&&(w[x]>w[p]||(w[x]==w[p]&&near[x]>near[p])))){p=x;best=v;}
        }
        if(p<0)throw std::runtime_error("no Breaker move");
        node.edges.push_back({p,next(p)});
    }
    nodes[id]=std::move(node);
}
Result solve_residual(State s) {
    auto perm=residual_normalize(s); auto &memo=residual_memo[s.n];
    auto it=memo.find(s.e);if(it!=memo.end())return {it->second,perm};
    int id=add_node();memo.emplace(s.e,id);
    prove_node(id,s,[&](int p){return solve_residual(move(s,p));});
    return {id,perm};
}
Result solve_affine(U a,U b) {
    Affine f=affine_normalize(a,b);a=f.a;b=f.b;int dep=pc(a|b);
    if(dep>=16){Result r=solve_residual(residual(a,b));for(int &x:f.perm)x=r.perm[x];return {r.id,f.perm};}
    K k=key(a,b);auto it=affine_memo.find(k);if(it!=affine_memo.end())return {it->second,f.perm};
    int id=add_node();affine_memo.emplace(k,id);
    State s=residual(a,b);auto free=points(~(a|b));
    prove_node(id,s,[&](int p){return s.n%2?solve_affine(a,b|bit(free[p])):solve_affine(a|bit(free[p]),b);});
    return {id,f.perm};
}
int main(int argc,char **argv){
    if(argc!=2){std::cerr<<"usage: generator certificate.txt\n";return 2;}
    std::set<U> S;
    for(int u=1;u<32;++u)for(int v=u+1;v<32;++v){
        U s[4]={};for(int x=0;x<32;++x)s[(__builtin_parity(u&x)<<1)|__builtin_parity(v&x)]|=bit(x);
        for(U f:s)S.insert(f);
    }
    if(S.size()!=620)throw std::runtime_error("flat count");
    flats.assign(S.begin(),S.end());Result root=solve_affine(0,0);
    if(root.id!=0)throw std::runtime_error("root id");
    std::ofstream out(argv[1]);out<<"affine-residual-dag-v1\n";
    const char* alphabet="0123456789abcdefghijklmnopqrstuv";
    size_t cnt[256]={},edges=0;int mindep=32;
    for(const Node &node:nodes){
        if(node.kind=='?')throw std::runtime_error("unproved node");
        ++cnt[uint8_t(node.kind)];mindep=std::min(mindep,node.n);
        out<<node.n<<' '<<node.kind;
        if(node.kind=='P')for(U p:node.pairs)out<<' '<<std::hex<<p<<std::dec;
        for(const Edge &e:node.edges){
            ++edges;out<<' '<<e.p<<' '<<e.child.id<<' ';
            if(e.child.perm.empty())out<<'-';else for(int x:e.child.perm)out<<alphabet[x];
        }
        out<<'\n';
    }
    if(!out)throw std::runtime_error("certificate write failed");
    std::cout<<"PASS generator nodes="<<nodes.size()<<" affine="<<affine_memo.size()<<" residual="<<nodes.size()-affine_memo.size()<<" edges="<<edges<<" potential="<<cnt['T']<<" pairing="<<cnt['P']<<" Maker="<<cnt['M']<<" Breaker="<<cnt['B']<<" max_occupied="<<32-mindep<<'\n';
}

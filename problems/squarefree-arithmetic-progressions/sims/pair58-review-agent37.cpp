// Independent bitset verifier for the (5,8) square-free progression obstruction.
// Reconstructs the 40-block graph, pattern-path reachability, tail bound and witness.
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;

static bool suffix_square(const string& s) {
    const int n = (int)s.size();
    for (int d = 1; 2*d <= n; ++d) {
        if (equal(s.begin()+n-2*d, s.begin()+n-d, s.begin()+n-d)) return true;
    }
    return false;
}
static bool square_free(const string& s) {
    for (int i = 0; i < (int)s.size(); ++i) {
        for (int d = 1; i+2*d <= (int)s.size(); ++d) {
            if (equal(s.begin()+i, s.begin()+i+d, s.begin()+i+d)) return false;
        }
    }
    return true;
}
static bool append_checked(string& s, const string& t) {
    const size_t old = s.size();
    for (char c : t) {
        s.push_back(c);
        if (suffix_square(s)) { s.resize(old); return false; }
    }
    return true;
}
static bool join_square_free(const string& a, const string& b) {
    const int n=(int)a.size(), m=(int)b.size();
    auto at = [&](int i)->char { return i<n ? a[i] : b[i-n]; };
    // Both inputs are already square-free, so only squares crossing the join matter.
    for (int d=1; 2*d<=n+m; ++d) {
        const int lo=max(0,n-2*d+1), hi=min(n-1,n+m-2*d);
        for (int i=lo; i<=hi; ++i) {
            int k=0;
            while (k<d && at(i+k)==at(i+d+k)) ++k;
            if (k==d) return false;
        }
    }
    return true;
}
static string decimate(const string& s,int p) {
    string t;
    for (int i=0;i<(int)s.size();i+=p) t.push_back(s[i]);
    return t;
}
struct Block { string w,p,q; };
using Pattern=pair<string,string>;
static vector<Block> blocks;
static void generate(string& w,string& p,string& q) {
    if (w.size()==40) { blocks.push_back({w,p,q}); return; }
    const int pos=(int)w.size();
    for (char c='0';c<='2';++c) {
        const size_t a=w.size(),b=p.size(),d=q.size();
        w.push_back(c);
        bool ok=!suffix_square(w);
        if (ok && pos%5==0) { p.push_back(c); ok=!suffix_square(p); }
        if (ok && pos%8==0) { q.push_back(c); ok=!suffix_square(q); }
        if (ok) generate(w,p,q);
        w.resize(a);p.resize(b);q.resize(d);
    }
}
struct Bits {
    static constexpr int N=2352, W=(N+63)/64;
    array<uint64_t,W> x{};
    void set(int i){x[i>>6] |= uint64_t(1)<<(i&63);}
    bool test(int i) const {return (x[i>>6]>>(i&63))&1;}
    bool any() const {for(auto z:x)if(z)return true;return false;}
};
static vector<vector<int>> outedge, inedge;
static vector<Pattern> patterns;
static vector<int> which;
static vector<Bits> members;
static uint64_t path_nodes=0;
static int max_depth=0;
static vector<vector<int>> deepest;
static bool depth89=false;

static void transitions(const Bits& from, vector<Bits>& to) {
    for (int wi=0;wi<Bits::W;++wi) {
        uint64_t z=from.x[wi];
        while(z) {
            const int bit=__builtin_ctzll(z),u=wi*64+bit;
            if(u<Bits::N) for(int v:outedge[u]) to[which[v]].set(v);
            z&=z-1;
        }
    }
}
static void enumerate_paths(const vector<int>& path,const Bits& reach,string& ps,string& qs) {
    ++path_nodes;
    const int d=(int)path.size();
    if(d>max_depth){max_depth=d;deepest.clear();}
    if(d==max_depth)deepest.push_back(path);
    if(d>=89){depth89=true;return;}
    vector<Bits> next(patterns.size());
    // Aggregate all next endpoints by their projection pattern.
    transitions(reach,next);
    for(int j=0;j<(int)patterns.size();++j) if(next[j].any()) {
        const size_t a=ps.size(),b=qs.size();
        bool ok=append_checked(ps,patterns[j].first);
        if(ok) ok=append_checked(qs,patterns[j].second);
        if(ok){auto child=path;child.push_back(j);enumerate_paths(child,next[j],ps,qs);}
        ps.resize(a);qs.resize(b);
    }
}
struct Candidate { vector<int> path; int last; string tail; };
static int max_tail=-1;
static vector<Candidate> candidates;
static void enumerate_tails(const vector<int>& path,int last,int k,string& w,string& ps,string& qs) {
    if(k>max_tail){max_tail=k;candidates.clear();}
    if(k==max_tail)candidates.push_back({path,last,w.substr(40)});
    if(k==39)return;
    for(char c='0';c<='2';++c){
        const size_t a=w.size(),b=ps.size(),d=qs.size();
        string one(1,c);
        bool ok=append_checked(w,one);
        if(ok && k%5==0)ok=append_checked(ps,one);
        if(ok && k%8==0)ok=append_checked(qs,one);
        if(ok)enumerate_tails(path,last,k+1,w,ps,qs);
        w.resize(a);ps.resize(b);qs.resize(d);
    }
}
static vector<Bits> build_reach(const vector<int>& path) {
    vector<Bits> reach(path.size());
    reach[0]=members[path[0]];
    for(size_t i=1;i<path.size();++i){vector<Bits> nxt(patterns.size());transitions(reach[i-1],nxt);reach[i]=nxt[path[i]];}
    return reach;
}
static bool lift_back(int pos,int next,const vector<Bits>& reach,string& reversed,string& answer) {
    if(pos<0){answer=reversed;reverse(answer.begin(),answer.end());return true;}
    for(int u:inedge[next]) if(reach[pos].test(u)){
        string part=blocks[u].w;reverse(part.begin(),part.end());
        const size_t old=reversed.size();
        if(append_checked(reversed,part)&&lift_back(pos-1,u,reach,reversed,answer))return true;
        reversed.resize(old);
    }
    return false;
}
int main(){
    string w,p,q;generate(w,p,q);
    const int n=(int)blocks.size();
    if(n!=2352)throw runtime_error("independent block count mismatch");
    outedge.resize(n);inedge.resize(n);
    for(int i=0;i<n;++i)for(int j=0;j<n;++j){
        const auto&a=blocks[i];const auto&b=blocks[j];
        if(join_square_free(a.w,b.w)&&join_square_free(a.p,b.p)&&join_square_free(a.q,b.q)){
            outedge[i].push_back(j);inedge[j].push_back(i);
        }
    }
    map<Pattern,int> ids;
    for(int u=0;u<n;++u){
        Pattern z={blocks[u].p,blocks[u].q};
        auto [it,fresh]=ids.emplace(z,(int)patterns.size());
        if(fresh){patterns.push_back(z);members.emplace_back();}
        which.push_back(it->second);members[it->second].set(u);
    }
    if(patterns.size()!=138)throw runtime_error("independent pattern count mismatch");
    string ps,qs;
    for(int j=0;j<(int)patterns.size();++j)if(patterns[j].first.substr(0,2)=="01"){
        ps=patterns[j].first;qs=patterns[j].second;
        enumerate_paths(vector<int>{j},members[j],ps,qs);
    }
    cout<<"blocks="<<n<<" edges=";
    uint64_t edge_count=0;for(auto&v:outedge)edge_count+=v.size();cout<<edge_count<<" patterns="<<patterns.size()<<" paths="<<path_nodes<<" max_depth="<<max_depth<<" deepest="<<deepest.size()<<" depth89="<<depth89<<"\n";
    if(edge_count!=21378||path_nodes!=246871||max_depth!=88||deepest.size()!=18||depth89)throw runtime_error("independent path census mismatch");
    for(const auto& path:deepest){
        auto reach=build_reach(path);
        string a,b;for(int j:path){a+=patterns[j].first;b+=patterns[j].second;}
        for(int v=0;v<n;++v)if(reach.back().test(v)){
            string tailword=blocks[v].w;
            enumerate_tails(path,v,0,tailword,a,b);
        }
    }
    cout<<"max_tail="<<max_tail<<" candidates="<<candidates.size()<<" upper_bound="<<40*max_depth+max_tail<<"\n";
    if(max_tail!=16||candidates.size()!=6)throw runtime_error("independent tail census mismatch");
    for(const auto& cand:candidates){
        auto reach=build_reach(cand.path);
        string end=blocks[cand.last].w+cand.tail;reverse(end.begin(),end.end());
        string answer;
        if(lift_back((int)cand.path.size()-2,cand.last,reach,end,answer)){
            if(answer.size()!=3536||!square_free(answer)||!square_free(decimate(answer,5))||!square_free(decimate(answer,8)))throw runtime_error("independent lifted witness failed direct validation");
            cout<<"witness_length="<<answer.size()<<" witness="<<answer<<"\n";
            return 0;
        }
    }
    throw runtime_error("no independent reverse lift found");
}

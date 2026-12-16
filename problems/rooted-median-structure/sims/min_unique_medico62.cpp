// C++20; exhaustive cube extensions of a fixed punctured 3-cube.
// Completeness and all filters are justified in unique-medico-minimum-agent62.md.
#include <algorithm>
#include <array>
#include <bit>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_set>
#include <vector>
using namespace std;
using Key = uint64_t; // sorted 9-bit labels of up to six extra vertices
constexpr int CAP = 6, LIM = 512;
int dim(const vector<int>& F) {
    unsigned bits=0; for(int a:F) bits|=a; return bit_width(bits);
}
Key key(const vector<int>& ex) {
    Key k=0; for(int a:ex) k=(k<<9)|a; return k;
}
vector<int> unpack(Key k) {
    vector<int> ex;
    while(k) { ex.push_back(k&511); k>>=9; }
    reverse(ex.begin(),ex.end()); return ex;
}
vector<int> full(const vector<int>& ex) {
    vector<int> F={0,1,2,3,4,5,6};
    F.insert(F.end(),ex.begin(),ex.end()); return F;
}
int med(int a,int b,int c) { return (a&b)|(b&c)|(c&a); }
int hd(int a,int b) { return popcount((unsigned)(a^b)); }
bool iso(const vector<int>& F,const array<bool,LIM>& in) {
    for(int a:F) for(int b:F) if(a!=b) {
        int delta=a^b; bool ok=false;
        while(delta) {
            int bit=delta&-delta; delta-=bit;
            if(in[a^bit]) { ok=true; break; }
        }
        if(!ok) return false;
    }
    return true;
}
vector<int> roots(const vector<int>& F,const array<bool,LIM>& in) {
    vector<int> R;
    for(int r:F) {
        bool ok=true;
        for(int a:F) {
            for(int b:F) if(!in[med(r,a,b)]) { ok=false; break; }
            if(!ok) break;
        }
        if(ok) R.push_back(r);
    }
    return R;
}
// Unique-rooted graph isomorphisms are exactly coordinate permutations after
// translating the root to zero (the distance-defined Theta relation).
vector<int> canonical(vector<int> F,int root) {
    for(int& x:F) x^=root;
    int d=dim(F); vector<int> p(d), best;
    iota(p.begin(),p.end(),0);
    do {
        vector<int> labels;
        for(int x:F) {
            int y=0; for(int i=0;i<d;i++) if(x&(1<<i)) y|=1<<p[i];
            labels.push_back(y);
        }
        sort(labels.begin(),labels.end());
        if(best.empty()||labels<best) best=labels;
    } while(next_permutation(p.begin(),p.end()));
    return best;
}
// Independent literal graph-distance check for the equality witnesses.
void check_graph(const vector<int>& F,int root) {
    int n=F.size(); vector<vector<int>> d(n,vector<int>(n,n+1));
    for(int i=0;i<n;i++) for(int j=0;j<n;j++)
        if(i==j) d[i][j]=0; else if(hd(F[i],F[j])==1) d[i][j]=1;
    for(int k=0;k<n;k++) for(int i=0;i<n;i++) for(int j=0;j<n;j++)
        d[i][j]=min(d[i][j],d[i][k]+d[k][j]);
    for(int i=0;i<n;i++) for(int j=0;j<n;j++) assert(d[i][j]==hd(F[i],F[j]));
    for(int r=0;r<n;r++) {
        bool ok=true;
        for(int a=0;a<n;a++) for(int b=0;b<n;b++) {
            int count=0;
            for(int v=0;v<n;v++)
                count+=d[r][v]+d[v][a]==d[r][a] &&
                       d[r][v]+d[v][b]==d[r][b] &&
                       d[a][v]+d[v][b]==d[a][b];
            if(count!=1) ok=false;
        }
        assert(ok==(F[r]==root));
    }
}
int main() {
    unordered_set<Key> cur{0}; map<vector<int>,uint64_t> classes;
    for(int k=0;k<=CAP;k++) {
        unordered_set<Key> next;
        uint64_t n_iso=0,n_root=0,n_unique=0;
        array<uint64_t,14> hist{};
        if(k<CAP) next.reserve(cur.size()*9);
        for(Key x:cur) {
            auto ex=unpack(x); auto F=full(ex);
            array<bool,LIM> in{}; for(int a:F) in[a]=true;
            if(iso(F,in)) {
                n_iso++; auto R=roots(F,in); int n=R.size();
                n_root+=(n>0); hist[n]++;
                if(n==1) {
                    n_unique++; check_graph(F,R.front());
                    classes[canonical(F,R.front())]++;
                    if(k<CAP) { cerr<<"Smaller witness found\n"; return 1; }
                }
            }
            if(k==CAP) continue;
            int d=dim(F); array<bool,LIM> considered{};
            for(int a:F) for(int i=0;i<=d;i++) {
                int b=a^(1<<i);
                if(b<8||in[b]||considered[b]) continue;
                considered[b]=true;
                auto e=ex; e.insert(lower_bound(e.begin(),e.end(),b),b);
                next.insert(key(e));
            }
        }
        cout<<"extra="<<k<<" connected="<<cur.size()<<" isometric="<<n_iso
            <<" rooted="<<n_root<<" unique="<<n_unique<<" roots_hist=";
        for(int i=0;i<=k+7;i++) if(hist[i]) cout<<i<<":"<<hist[i]<<",";
        cout<<endl; cur.swap(next);
    }
    cout<<"equality classes="<<classes.size()<<"\n";
    for(auto& [F,n]:classes) {
        cout<<"multiplicity="<<n<<" labels=";
        for(int a:F) cout<<a<<","; cout<<"\n";
    }
    return classes.size()!=2;
}

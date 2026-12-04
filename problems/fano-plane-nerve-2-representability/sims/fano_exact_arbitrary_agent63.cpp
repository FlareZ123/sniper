// Exact finite certificate for the arbitrary-convex planar Fano-code obstruction.
// C++17; no geometry solver, random sampling, floating point, or external data.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using Sign = int;
using Word = array<Sign,35>;
const array<array<int,3>,7> L={{{0,1,2},{0,3,4},{0,5,6},{1,3,5},{1,4,6},{2,3,6},{2,4,5}}};
array<array<int,7>,7> color{};
array<array<array<int,7>,7>,7> index_of{}, parity{};
vector<array<int,3>> triples;
array<bool,35> zero_ok{};
struct Factor {int index,sign;};
struct Rule {int kind; vector<Factor> factors; int outside=-1;};
array<vector<Rule>,35> rules;
struct Edge {int a,b,c;};
vector<Edge> edges;
struct Crossing {int e,f,k;};
Word w{};
uint64_t admissible=0, order_reject=0;
vector<Word> live;
array<uint64_t,8> zero_hist{}, cap_hist{};
vector<array<int,4>> caps;
int strict_caps(const Word& s) {
    int n=0;
    for(auto q:caps) {
        int pos=0,neg=0;
        for(int i=0;i<4;i++) {
            int t[3],j=0;for(int k=0;k<4;k++)if(k!=i)t[j++]=q[k];
            // index_of/parity already initialized and q sorted.
            int z=s[index_of[t[0]][t[1]][t[2]]]*(i%2?-1:1);
            pos+=z>0;neg+=z<0;
        }
        if(pos==2 && neg==2)++n;
    }
    return n;
}

int chi(const Word& s,int a,int b,int c) {
    if(a==b || b==c || a==c) return 0;
    return parity[a][b][c]*s[index_of[a][b][c]];
}
Factor term(int a,int b,int c,int sign=1) {
    return {index_of[a][b][c],sign*parity[a][b][c]};
}
void add_rule(Rule r) {
    int last=-1; for(auto f:r.factors) last=max(last,f.index);
    rules[last].push_back(move(r));
}
bool pass(const Rule& r) {
    int x[6]{}; for(size_t j=0;j<r.factors.size();j++) x[j]=r.factors[j].sign*w[r.factors[j].index];
    if(r.kind==0) {
        // Grassmann-Plucker: three real products sum to zero.
        int a=x[0]*x[1],b=x[2]*x[3],c=x[4]*x[5];
        return (a==0 && b==0 && c==0) || (min({a,b,c})<0 && max({a,b,c})>0);
    }
    if(r.kind==1) return *min_element(x,x+4)<0 && *max_element(x,x+4)>0;
    // An outsider cannot lie in the convex hull of a line triple.
    int a=x[r.outside]; if(a==0) return true;
    for(int j=0;j<4;j++) if(j!=r.outside && a*x[j]>0) return true;
    return false;
}
vector<Crossing> crossings(const Word& s) {
    vector<Crossing> out;
    for(int i=0;i<21;i++) for(int j=i+1;j<21;j++) {
        auto e=edges[i],f=edges[j];
        if(chi(s,e.a,e.b,f.a)*chi(s,e.a,e.b,f.b)<0 &&
           chi(s,f.a,f.b,e.a)*chi(s,f.a,f.b,e.b)<0) {
            assert(e.c!=f.c);
            out.push_back({i,j,color[e.c][f.c]});
        }
    }
    return out;
}
int core_rank(Edge e,int k) {
    assert(find(L[e.c].begin(),L[e.c].end(),k)!=L[e.c].end());
    return k==e.a?0:k==e.b?2:1;
}
bool crossing_order_ok(const Word& s,const vector<Crossing>& cs) {
    array<vector<pair<int,int>>,21> on;
    for(auto p:cs) {on[p.e].push_back({p.f,p.k});on[p.f].push_back({p.e,p.k});}
    for(int i=0;i<21;i++) {
        auto e=edges[i];
        for(auto [j,k]:on[i]) for(auto [l,m]:on[i]) if(core_rank(e,k)<core_rank(e,m)) {
            auto f=edges[j],g=edges[l];
            // Edges f and g share at most one vertex when their forced cores differ.
            for(int X:{f.a,f.b}) if(X==g.a || X==g.b) {
                int Y=X==f.a?f.b:f.a, Z=X==g.a?g.b:g.a;
                if(chi(s,X,Y,Z)*chi(s,X,e.a,e.b)<=0) return false;
            }
        }
    }
    return true;
}
void enumerate(int i) {
    if(i==35) {
        ++admissible;
        ++cap_hist[strict_caps(w)];
        if(!crossing_order_ok(w,crossings(w))) {++order_reject;return;}
        live.push_back(w); ++zero_hist[count(w.begin(),w.end(),0)];return;
    }
    for(int s=-1;s<=1;s++) {
        if(s==0 && !zero_ok[i]) continue;
        w[i]=s; bool ok=true;
        for(const auto& r:rules[i]) if(!pass(r)) {ok=false;break;}
        if(ok) enumerate(i+1);
    }
}
// Sign of orientation(a,b,p), inferred from the fact that p is strictly
// inside BOTH original segments. 2 means unknown; 3 means inconsistency.
int side(const Word& s,Crossing p,int a,int b) {
    int result=2;
    for(int i:{p.e,p.f}) {
        auto e=edges[i];int u=chi(s,a,b,e.a),v=chi(s,a,b,e.b);
        if(u*v>=0) {
            int t=u?u:v;
            if(result!=2 && result!=t) return 3;
            result=t;
        }
    }
    return result;
}
string unaffected(const Word& s,int k) {
    string x;for(int i=0;i<35;i++) if(find(triples[i].begin(),triples[i].end(),k)==triples[i].end())x+=char(s[i]+1+'0');return x;
}
bool possible_replacement(const Word& s,Crossing p,const Word& t) {
    int k=p.k;
    for(int i=0;i<35;i++) {
        auto tri=triples[i];auto it=find(tri.begin(),tri.end(),k);
        if(it==tri.end()) {if(t[i]!=s[i]) return false;continue;}
        int pos=int(it-tri.begin());int a=tri[(pos+1)%3],b=tri[(pos+2)%3];
        // The cyclic triple (a,b,k) has the same orientation as sorted tri.
        int u=side(s,p,a,b);
        if(u==3 || (u!=2 && t[i]!=u))return false;
    }
    return true;
}
int main() {
    for(int i=0;i<7;i++)for(int j=0;j<7;j++) {
        bool a=find(L[i].begin(),L[i].end(),j)!=L[i].end();
        bool b=find(L[j].begin(),L[j].end(),i)!=L[j].end();assert(a==b);
    }
    for(auto& row:color) row.fill(-1);
    for(int c=0;c<7;c++) for(int a:L[c])for(int b:L[c])if(a!=b) {
        assert(color[a][b]==-1);color[a][b]=c;
    }
    for(int a=0;a<7;a++)for(int b=a+1;b<7;b++) {
        assert(color[a][b]>=0);edges.push_back({a,b,color[a][b]});
    }
    for(int c=2;c<7;c++)for(int b=1;b<c;b++)for(int a=0;a<b;a++) {
        int i=int(triples.size());triples.push_back({a,b,c});
        zero_ok[i]=color[a][b]==color[a][c];
        array<int,3> p={a,b,c};do {
            int inv=(p[0]>p[1])+(p[0]>p[2])+(p[1]>p[2]);
            index_of[p[0]][p[1]][p[2]]=i;parity[p[0]][p[1]][p[2]]=inv%2?-1:1;
        }while(next_permutation(p.begin(),p.end()));
    }
    assert(triples.size()==35 && count(zero_ok.begin(),zero_ok.end(),true)==7);
    for(int a=0;a<7;a++)for(int b=0;b<7;b++)if(b!=a)
    for(int c=b+1;c<7;c++)if(c!=a)for(int d=c+1;d<7;d++)if(d!=a)
    for(int e=d+1;e<7;e++)if(e!=a) {
        add_rule({0,{term(a,b,c),term(a,d,e),term(a,b,d,-1),term(a,c,e),term(a,b,e),term(a,c,d)}});
    }
    for(int a=0;a<7;a++)for(int b=a+1;b<7;b++)for(int c=b+1;c<7;c++)for(int d=c+1;d<7;d++) {
        array<int,4> p={a,b,c,d};Rule r{1,{}};
        for(int i=0;i<4;i++) {
            vector<int> t;for(int j=0;j<4;j++)if(j!=i)t.push_back(p[j]);
            r.factors.push_back(term(t[0],t[1],t[2],i%2?-1:1));
        }
        add_rule(r);
        bool cap=true;for(int i=0;i<4;i++)if(zero_ok[r.factors[i].index])cap=false;
        if(cap)caps.push_back(p);
        for(int i=0;i<4;i++)if(zero_ok[r.factors[i].index]) {Rule q=r;q.kind=2;q.outside=i;add_rule(q);}
    }
    assert(caps.size()==7);
    enumerate(0);
    assert(cap_hist[0]==0);
    cout<<"determinant/hull admissible: "<<admissible<<"\n";
    cout<<"cap counts:";for(size_t i=0;i<cap_hist.size();i++)if(cap_hist[i])cout<<" "<<i<<":"<<cap_hist[i];cout<<"\n";
    cout<<"crossing-order rejected: "<<order_reject<<"\n";
    cout<<"remaining orientation words: "<<live.size()<<"\n";
    for(size_t i=0;i<zero_hist.size();i++)if(zero_hist[i])cout<<"with "<<i<<" zero determinants: "<<zero_hist[i]<<"\n";
    array<map<string,vector<size_t>>,7> by;
    for(size_t i=0;i<live.size();i++)for(int k=0;k<7;k++)by[k][unaffected(live[i],k)].push_back(i);
    size_t killed=0;map<int,size_t> known_hist;
    for(const Word& s:live) {
        bool dead=false;
        for(auto p:crossings(s)) {
            bool possible=false;
            for(size_t j:by[p.k].at(unaffected(s,p.k)))if(possible_replacement(s,p,live[j])){possible=true;break;}
            if(!possible) {++killed;dead=true;break;}
        }
        if(!dead) {cerr<<"SURVIVING WORD: ";for(int a:s)cerr<<"-0+"[a+1];cerr<<"\n";return 1;}
    }
    cout<<"rejected by a single forced-core replacement: "<<killed<<"\n";
    assert(killed==live.size());
    cout<<"PASS: no planar convex realization of the exact Fano code\n";
}

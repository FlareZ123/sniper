// Standalone exhaustive checker for common AP figures in a bounded cube.
// g++ -O3 -std=c++17 circuit_line_search_agent9.cpp -o /tmp/circuit-search
#include <array>
#include <bitset>
#include <vector>
#include <deque>
#include <iostream>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
using namespace std;
constexpr int MAXP=512;
using Bits=bitset<MAXP>;
struct Line { vector<int> cells; };
struct Table { Bits all; vector<Bits> on; int count=0; };
struct State {
    vector<int8_t> v;
    vector<Bits> dom;
    int ones=0,zeros=0;
    vector<int> ro,ru;
};
int N,m,goal;
vector<Line> lines;
vector<array<pair<int,int>,4>> inc;
vector<int> degree;
vector<Table> tab;
uint64_t nodes=0;
int residue(int p) {
    int z=p%N,y=(p/N)%N,x=p/N/N;
    return ((x%m)*m+y%m)*m+z%m;
}
int id(int x,int y,int z) { return (x*N+y)*N+z; }
void add(vector<int> a) {
    int i=lines.size();
    lines.push_back({a});
    for(int j=0;j<(int)a.size();j++) inc[a[j]][degree[a[j]]++]={i,j};
}
// Every word is uniquely a concatenation of zero and m ones.
void patt(int n,int p,int mask,Table& t) {
    if(p==n) {
        if(t.count>=MAXP) { cerr<<"pattern capacity exceeded\n"; exit(2); }
        t.all.set(t.count);
        for(int j=0;j<n;j++) if(mask>>j&1) t.on[j].set(t.count);
        t.count++;
        return;
    }
    patt(n,p+1,mask,t);
    if(p+m<=n) patt(n,p+m,mask|(((1<<m)-1)<<p),t);
}
bool assign(State& s,deque<pair<int,int>>& q,int p,int v) {
    if(s.v[p]>=0) return s.v[p]==v;
    s.v[p]=v; s.ones+=v; s.zeros+=1-v;
    int r=residue(p); s.ro[r]+=v; s.ru[r]--;
    q.push_back({p,v});
    return true;
}
bool prop(State& s,vector<pair<int,int>> seeds={}) {
    deque<pair<int,int>> q;
    for(auto[p,v]:seeds) if(!assign(s,q,p,v)) return false;
    while(true) {
        while(!q.empty()) {
            auto[p,v]=q.front(); q.pop_front();
            for(auto[li,j]:inc[p]) {
                auto& l=lines[li].cells;
                auto& t=tab[l.size()];
                auto& d=s.dom[li];
                Bits d2=d&(v?t.on[j]:~t.on[j]);
                if(d2.none()) return false;
                if(d2==d) continue;
                d=d2;
                for(int k=0;k<(int)l.size();k++) {
                    int x=l[k];
                    if(s.v[x]>=0) continue;
                    Bits b=d&t.on[k];
                    if(b.none()) { if(!assign(s,q,x,0)) return false; }
                    else if(b==d) { if(!assign(s,q,x,1)) return false; }
                }
            }
        }
        if(goal) {
            if(s.ones>goal||s.zeros>N*N*N-goal) return false;
            int targ=goal/(m*m*m);
            for(int r=0;r<m*m*m;r++)
                if(s.ro[r]>targ||s.ro[r]+s.ru[r]<targ) return false;
            for(int p=0;p<N*N*N;p++) if(s.v[p]<0) {
                int r=residue(p);
                if(s.ro[r]==targ) { if(!assign(s,q,p,0)) return false; }
                else if(s.ro[r]+s.ru[r]==targ) {
                    if(!assign(s,q,p,1)) return false;
                }
            }
        }
        if(q.empty()) break;
    }
    return true;
}
bool dfs(State& s) {
    nodes++;
    if(nodes%100000==0)
        cerr<<"nodes "<<nodes<<" ones "<<s.ones<<" unknown "
            <<N*N*N-s.ones-s.zeros<<"\n";
    int best=-1; double score=-1;
    // Heuristic only; both Boolean branches are explored.
    for(int p=0;p<N*N*N;p++) if(s.v[p]<0) {
        double sc=0;
        for(auto[l,j]:inc[p]) {
            auto n=s.dom[l].count();
            auto a=(s.dom[l]&tab[lines[l].cells.size()].on[j]).count();
            sc+=1.0/n+0.2*min(a,n-a)/double(n);
        }
        if(sc>score) { score=sc; best=p; }
    }
    if(best<0) {
        if(s.ones>0&&(!goal||s.ones==goal)) {
            cout<<"WITNESS "<<s.ones<<"\n";
            for(int p=0;p<N*N*N;p++) if(s.v[p]==1)
                cout<<p/N/N<<","<<(p/N)%N<<","<<p%N<<"\n";
            return true;
        }
        return false;
    }
    for(int v:{0,1}) {
        State t=s;
        if(prop(t,{{best,v}})&&dfs(t)) return true;
    }
    return false;
}
int main(int argc,char**argv) {
    if(argc!=4) return 2;
    N=atoi(argv[1]); m=atoi(argv[2]); goal=atoi(argv[3]);
    if(N<1||N>=31||m<2||m>N||goal<0||goal>N*N*N||
       (goal&&goal%(m*m*m))) return 2;
    int C=N*N*N;
    inc.resize(C); degree.resize(C); tab.resize(N+1);
    for(int n=1;n<=N;n++) { tab[n].on.resize(n); patt(n,0,0,tab[n]); }
    for(int a=0;a<N;a++) for(int b=0;b<N;b++) for(int d=0;d<3;d++) {
        vector<int> l;
        for(int t=0;t<N;t++)
            l.push_back(d==0?id(t,a,b):d==1?id(a,t,b):id(a,b,t));
        add(l);
    }
    for(int a=0;a<N;a++) for(int b=0;b<N;b++) for(int c=0;c<N;c++)
        if(min({a,b,c})==0) {
            vector<int> l;
            for(int t=0;t<N-max({a,b,c});t++) l.push_back(id(a+t,b+t,c+t));
            add(l);
        }
    for(int d:degree) if(d!=4) abort();
    State base;
    base.v.assign(C,-1); base.ro.assign(m*m*m,0); base.ru.assign(m*m*m,0);
    for(int p=0;p<C;p++) base.ru[residue(p)]++;
    for(auto&l:lines) base.dom.push_back(tab[l.cells.size()].all);
    vector<pair<int,int>> seed;
    for(int p=0;p<C;p++) for(auto[l,j]:inc[p])
        if(tab[lines[l].cells.size()].on[j].none()) seed.push_back({p,0});
    if(!prop(base,seed)) { cout<<"BASE UNSAT\n"; return 0; }
    cerr<<"base forced zeros "<<base.zeros<<" / "<<C<<"\n";
    // A translated candidate contains this cube at x-minimum zero.
    // Swap y and z if necessary, so a<=b loses no candidate.
    for(int a=0;a<=N-m;a++) for(int b=a;b<=N-m;b++) {
        State s=base; seed.clear();
        for(int x=0;x<m;x++) for(int y=a;y<a+m;y++) for(int z=b;z<b+m;z++)
            seed.push_back({id(x,y,z),1});
        uint64_t old=nodes;
        if(prop(s,seed)&&dfs(s)) { cout<<"SAT anchor "<<a<<","<<b<<"\n"; return 0; }
        cerr<<"anchor "<<a<<","<<b<<" nodes "<<nodes-old<<" cumulative "<<nodes<<"\n";
    }
    cout<<"UNSAT all anchors nodes="<<nodes<<"\n";
}

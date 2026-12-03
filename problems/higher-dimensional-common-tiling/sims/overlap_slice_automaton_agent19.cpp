// Exact transverse-state reachability for the five overlapping-triangle domino directions.
// g++ -std=c++20 -O3 overlap_slice_automaton_agent19.cpp -o overlap_slice
// ./overlap_slice X Z b c state_cap
#include <bits/stdc++.h>
using namespace std;
using U=uint64_t;
template<int B,int C> struct Solver {
    struct State {
        U a; array<U,B> b; array<U,C> c;
        bool operator==(const State&v) const {return a==v.a&&b==v.b&&c==v.c;}
    };
    struct Hash {
        size_t operator()(const State&s)const {
            auto h=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};
            U q=h(s.a);
            for(auto x:s.b)q=rotl(q,13)^h(x);
            for(auto x:s.c)q=rotl(q,19)^h(x);
            return q;
        }
    };
    struct Node {State s;int par;U slice;int dep;};
    int X,Z,cap; U ex,ez; int rowmask;
    vector<int> valid[256][256],rows;
    vector<Node> nodes;
    unordered_map<State,int,Hash> seen;
    int id; State s; U must,forbid; int found=-1;

    void printwitness(int i) {
        vector<U> ms;
        for(int p=i;p>0;p=nodes[p].par)ms.push_back(nodes[p].slice);
        reverse(ms.begin(),ms.end());
        cout<<"WIT "<<ms.size()<<"\n";
        for(int y=0;y<(int)ms.size();y++)
            for(int x=0;x<X;x++)for(int z=0;z<Z;z++)
                if(ms[y]>>(x*Z+z)&1)cout<<x<<","<<y<<","<<z<<"\n";
    }

    // prior: endpoints of x-dominoes from the previous x-row.
    void gen(int x,int prior,U m) {
        if(found>=0||nodes.size()>size_t(cap))return;
        if(x==X) {
            if(prior||(!id&&!m))return; // reject only the trivial empty root loop
            State t{};
            t.a=m^s.a;
            for(int i=0;i<B-1;i++)t.b[i]=s.b[i+1];
            t.b[B-1]=(m^s.b[0])<<Z;
            for(int i=0;i<C-1;i++)t.c[i]=s.c[i+1];
            t.c[C-1]=(m^s.c[0])<<1;
            if(t==State{} && id>0) {
                found=nodes.size();
                nodes.push_back({t,id,m,nodes[id].dep+1});
                return;
            }
            auto [it,neww]=seen.emplace(t,nodes.size());
            if(neww)nodes.push_back({t,id,m,nodes[id].dep+1});
            return;
        }
        int req=prior|int((must>>(x*Z))&rowmask);
        int ban=int((forbid>>(x*Z))&rowmask);
        if(req&ban)return;
        for(int r:valid[req][ban]) {
            if(x==X-1&&r!=prior)continue;
            gen(x+1,r^prior,m|(U(r)<<(x*Z)));
        }
    }

    void run(int x,int z,int ca) {
        X=x;Z=z;cap=ca;
        assert(X>0&&Z>0&&X*Z<=64&&Z<=8&&cap>0);
        rowmask=(1<<Z)-1;
        ex=U(rowmask)<<((X-1)*Z);
        ez=0;
        for(int i=0;i<X;i++)ez|=1ULL<<(i*Z+Z-1);
        for(int r=0;r<=rowmask;r++) {
            bool ok=1;
            for(int j=0;j<Z;) {
                if(r>>j&1) {
                    if(j+1>=Z||!(r>>(j+1)&1)){ok=0;break;}
                    j+=2;
                }else j++;
            }
            if(ok)rows.push_back(r);
        }
        for(int a=0;a<=rowmask;a++)for(int b=0;b<=rowmask;b++)
            if(!(a&b))for(int r:rows)
                if((r&a)==a&&!(r&b))valid[a][b].push_back(r);
        nodes.push_back({{},-1,0,0});seen.emplace(nodes[0].s,0);
        int last=-1;
        for(id=0;id<(int)nodes.size()&&nodes.size()<=size_t(cap);id++) {
            auto n=nodes[id];s=n.s;
            if(n.dep!=last) {
                last=n.dep;
                cerr<<"depth "<<last<<" processed "<<id<<" seen "<<nodes.size()<<"\n";
            }
            must=s.a|s.b[0]|s.c[0];
            forbid=(ex&~s.b[0])|(ez&~s.c[0]);
            if(must&forbid)continue;
            gen(0,0,0);
            if(found>=0){cerr<<"nonempty zero return "<<found<<"\n";printwitness(found);return;}
        }
        cerr<<"done "<<nodes.size()<<" exhausted="<<(nodes.size()<=size_t(cap))<<"\n";
    }
};
template<int B,int C>void run(int x,int z,int cap){auto p=make_unique<Solver<B,C>>();p->run(x,z,cap);}
int main(int argc,char**argv){
    assert(argc>=5);
    int x=atoi(argv[1]),z=atoi(argv[2]),b=atoi(argv[3]),c=atoi(argv[4]),cap=argc>5?atoi(argv[5]):5000000;
    if(b==1&&c==1)run<1,1>(x,z,cap);
    else if(b==1&&c==2)run<1,2>(x,z,cap);
    else if(b==1&&c==3)run<1,3>(x,z,cap);
    else if(b==2&&c==3)run<2,3>(x,z,cap);
    else if(b==3&&c==4)run<3,4>(x,z,cap);
    else if(b==4&&c==5)run<4,5>(x,z,cap);
    else assert(false);
}

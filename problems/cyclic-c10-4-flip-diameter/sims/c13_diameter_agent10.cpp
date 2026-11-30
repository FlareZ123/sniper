// Agent 10, exact C(13,4) distance-55 witness. C++17.
// g++ -std=c++17 -O3 c13_diameter_agent10.cpp -o c13 && ./c13
// Do not define NDEBUG. No external data or libraries.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <unordered_set>
#include <vector>
using W=uint64_t;
struct Mask {
    W a=0,b=0,c=0;
    bool operator==(Mask o)const{return a==o.a&&b==o.b&&c==o.c;}
    explicit operator bool()const{return a||b||c;}
    Mask operator&(Mask o)const{return {a&o.a,b&o.b,c&o.c};}
    Mask operator|(Mask o)const{return {a|o.a,b|o.b,c|o.c};}
    Mask operator^(Mask o)const{return {a^o.a,b^o.b,c^o.c};}
};
Mask bit(int i){return i<64?Mask{1ULL<<i,0,0}:i<128?Mask{0,1ULL<<(i-64),0}:Mask{0,0,1ULL<<(i-128)};}
int count(Mask m){return __builtin_popcountll(m.a)+__builtin_popcountll(m.b)+__builtin_popcountll(m.c);}
int pop(Mask &m){int i;if(m.a){i=__builtin_ctzll(m.a);m.a&=m.a-1;}else if(m.b){i=64+__builtin_ctzll(m.b);m.b&=m.b-1;}else{assert(m.c);i=128+__builtin_ctzll(m.c);m.c&=m.c-1;}return i;}
W mix(W x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);}
struct Hash{size_t operator()(Mask m)const{return mix(m.a)^mix(m.b+0x9e3779b97f4a7c15ULL)^mix(m.c+0x6a09e667f3bcc909ULL);}};
using Face=std::vector<int>;
using Dist=std::unordered_map<Mask,int,Hash>;
using Seen=std::unordered_set<Mask,Hash>;
struct Graph {
    int n,k; std::vector<Face> faces; std::vector<Mask> cf; Mask all;
    Graph(int n,int arity):n(n),k(arity==2?n-3:(n-4)*(n-5)/2){
        for(int a=0;a<n;++a)for(int b=a+2;b<n;++b){
            if(arity==2){if(n+a-b>=2)faces.push_back({a,b});}
            else for(int c=b+2;c<n;++c)if(n+a-c>=2)faces.push_back({a,b,c});
        }
        cf.resize(faces.size());
        for(int i=0;i<int(faces.size());++i){all=all|bit(i);for(int j=0;j<int(faces.size());++j){
            const auto &x=faces[i],&y=faces[j];
            bool xy=true,yx=true;for(int p=0;p<arity;++p){xy&=x[p]<y[p]&&(p+1==arity||y[p]<x[p+1]);yx&=y[p]<x[p]&&(p+1==arity||x[p]<y[p+1]);}
            if(xy||yx)cf[i]=cf[i]|bit(j);
        }}
    }
    int id(const Face &f)const{auto i=std::lower_bound(faces.begin(),faces.end(),f);return i!=faces.end()&&*i==f?int(i-faces.begin()):-1;}
    Mask mask(std::initializer_list<Face> f)const{Mask m;for(auto x:f){int i=id(x);assert(i>=0);m=m|bit(i);}validate(m);return m;}
    void validate(Mask t)const{assert(count(t)==k&&!(t&(t^ (t&all))));for(Mask s=t;s;){int i=pop(s);assert(!(cf[i]&t));}}
    template<class F>void neighbors(Mask t,F visit)const{for(Mask s=all^t;s;){int j=pop(s);Mask blockers=cf[j]&t;assert(blockers);if(count(blockers)==1)visit(t^blockers^bit(j));}}
    Dist distances(Mask root,size_t size)const{Dist d;d.reserve(size);d.emplace(root,0);std::vector<Mask> q{root};q.reserve(size);for(size_t i=0;i<q.size();++i){int h=d.at(q[i]);neighbors(q[i],[&](Mask u){if(d.emplace(u,h+1).second)q.push_back(u);});}assert(d.size()==size);return d;}
    Mask fan(int v)const{Mask m;for(int i=0;i<int(faces.size());++i)if(std::find(faces[i].begin(),faces[i].end(),v)!=faces[i].end())m=m|bit(i);validate(m);return m;}
};
struct Project {
    const Graph &g,&c,&l;std::vector<Mask> image;std::vector<std::pair<Mask,Mask>> link_tri;
    Project(const Graph&g,const Graph&c,const Graph&l):g(g),c(c),l(l){
        for(auto t:g.faces){for(int&x:t)x=std::max(0,x-1);int i=c.id(t);image.push_back(i<0?Mask{}:bit(i));}
        for(int a=2;a<13;++a)for(int b=a+1;b<13;++b)for(int z=b+1;z<13;++z){
            std::array<int,5>s{0,1,a,b,z};Mask req,ds;
            for(int i=0;i<5;++i)for(int j=i+1;j<5;++j)for(int k=j+1;k<5;++k){int u=g.id({s[i],s[j],s[k]});if(u>=0)req=req|bit(u);}
            for(Face e: {Face{a-2,b-2},Face{a-2,z-2},Face{b-2,z-2}}){int u=l.id(e);if(u>=0)ds=ds|bit(u);}
            link_tri.emplace_back(req,ds);
        }
    }
    Mask contract(Mask t)const{Mask out;while(t)out=out|image[pop(t)];assert(count(out)==28);return out;}
    Mask link(Mask t)const{Mask out;int m=0;for(auto [req,ds]:link_tri)if((t&req)==req){out=out|ds;++m;}assert(m==9&&count(out)==8);return out;}
};
int main(){
    Graph g(13,3),c(12,3),l(11,2);assert(g.faces.size()==156&&c.faces.size()==112&&l.faces.size()==44);
    Mask A=g.mask({{0,2,6},{0,2,7},{0,2,8},{0,3,5},{0,3,6},{0,3,7},{0,3,8},{0,4,6},{0,9,11},{1,3,5},{1,3,6},{1,8,12},{1,9,11},{1,9,12},{2,8,11},{2,8,12},{2,9,11},{2,9,12},{3,6,12},{3,7,11},{3,7,12},{3,8,10},{3,8,11},{3,8,12},{3,9,11},{4,6,11},{4,6,12},{4,7,10},{4,7,11},{4,7,12},{4,8,10},{4,8,11},{5,7,9},{5,7,10},{5,7,11},{5,8,10}});
    Mask B=g.mask({{0,2,4},{0,4,11},{0,5,10},{0,5,11},{0,6,10},{0,7,9},{0,7,10},{1,4,11},{1,4,12},{1,5,9},{1,5,10},{1,5,11},{1,6,8},{1,6,9},{1,6,10},{1,7,9},{1,7,10},{2,4,9},{2,4,10},{2,4,11},{2,4,12},{2,5,9},{2,5,10},{2,5,11},{2,6,8},{2,6,9},{3,5,8},{3,5,9},{3,6,8},{3,6,9},{4,6,8},{5,10,12},{6,10,12},{7,9,12},{7,10,12},{8,10,12}});
    Project p(g,c,l);auto ca=p.contract(A),cb=p.contract(B),la=p.link(A),lb=p.link(B);
    c.validate(ca);c.validate(cb);l.validate(la);l.validate(lb);
    auto dc=c.distances(cb,2800212),dl=l.distances(lb,4862);
    assert(dc.at(ca)==41&&dl.at(la)==12);std::cout<<"projection distances "<<dc.at(ca)<<" + "<<dl.at(la)<<"\n";
    auto heuristic=[&](Mask t){return dc.at(p.contract(t))+dl.at(p.link(t));};
    // BFS retains exactly the states that can still reach B within 54 steps
    // under the admissible additive projection bound (plus face difference).
    Seen seen{A};std::vector<Mask> layer{A};uint64_t checks=0;
    for(int depth=0;!layer.empty();++depth){std::vector<Mask> next;std::cout<<"layer "<<depth<<" states "<<layer.size()<<"\n";
        for(Mask t:layer){assert(!(t==B));if(depth==54)continue;g.neighbors(t,[&](Mask u){++checks;if(seen.count(u))return;if(depth+1+36-count(u&B)>54)return;if(depth+1+heuristic(u)>54)return;seen.insert(u);next.push_back(u);});}
        layer.swap(next);
    }
    std::cout<<"no path <=54; admitted states "<<seen.size()<<" transitions "<<checks<<"\n";
    // Explicit upper path for this witness via fan 2 (no global theorem needed here).
    Mask F=g.fan(2);auto tofan=[&](Mask t){int steps=0;while(!(t==F)){Mask best;g.neighbors(t,[&](Mask u){if(count(u&F)==count(t&F)+1)best=u;});assert(best);t=best;++steps;}return steps;};
    int a=tofan(A),b=tofan(B);assert(a+b==55);std::cout<<"explicit fan path "<<a<<" + "<<b<<" = "<<a+b<<"\n";
}

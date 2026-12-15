#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <functional>
#include <iostream>
#include <map>
#include <numeric>
#include <queue>
#include <set>
#include <string>
#include <utility>
#include <vector>
using namespace std;
using F=vector<int>;
int pc(int m){return __builtin_popcount((unsigned)m);}
vector<int> bits(int m){vector<int> v;for(int i=0;m;i++,m>>=1)if(m&1)v.push_back(i);return v;}
vector<int> sub(int m,int k){vector<int> z;for(int s=m;s;s=(s-1)&m)if(pc(s)==k)z.push_back(s);return z;}
// Canonical exact relabeling using invariant vertex signatures, refined by tetra incidence colors.
F canon(F const& f,int n){
    array<int,512> deg{};for(int t:f)for(int s=t;s;s=(s-1)&t)++deg[s];
    vector<F> sig(n);vector<int> c(n);
    for(int v=0;v<n;v++){
        sig[v]={deg[1<<v]};
        for(int k=2;k<=3;k++){
            F z;for(int s=1;s<(1<<n);s++)if((s&(1<<v))&&pc(s)==k&&deg[s])z.push_back(deg[s]);
            sort(z.begin(),z.end());sig[v].push_back((int)z.size());sig[v].insert(sig[v].end(),z.begin(),z.end());
        }
    }
    auto color=[&](){map<F,int> ranks;for(auto const& s:sig)ranks.emplace(s,0);int r=0;for(auto& x:ranks)x.second=r++;for(int i=0;i<n;i++)c[i]=ranks.at(sig[i]);return r;};
    int nr=color();
    while(nr<n){
        for(int v=0;v<n;v++){
            vector<array<int,3>> bag;
            for(int t:f)if(t&(1<<v)){
                auto vs=bits(t^(1<<v));array<int,3> a{c[vs[0]],c[vs[1]],c[vs[2]]};sort(a.begin(),a.end());bag.push_back(a);
            }
            sort(bag.begin(),bag.end());sig[v]={c[v]};for(auto a:bag)sig[v].insert(sig[v].end(),a.begin(),a.end());
        }
        int nn=color();if(nn==nr)break;nr=nn;
    }
    vector<F> blocks(nr);for(int i=0;i<n;i++)blocks[c[i]].push_back(i);
    F best;array<int,9> ren{};
    function<void(int,int)> rec=[&](int b,int pos){
        if(b==nr){
            F z;z.reserve(f.size());for(int t:f){int s=0;for(int v:bits(t))s|=1<<ren[v];z.push_back(s);}sort(z.begin(),z.end());if(best.empty()||z<best)best=move(z);return;
        }
        F p=blocks[b];do{for(int j=0;j<(int)p.size();j++)ren[p[j]]=pos+j;rec(b+1,pos+p.size());}while(next_permutation(p.begin(),p.end()));
    };rec(0,0);return best;
}
vector<F> moves(F const& f,int n){
    array<F,512> st;for(int t:f){for(int s:sub(t,2))st[s].push_back(t);for(int s:sub(t,3))st[s].push_back(t);}
    vector<F> out;
    for(int s=1;s<(1<<n);s++)if(pc(s)==3&&!st[s].empty()){
        assert(st[s].size()==2);int e=(st[s][0]|st[s][1])^s;assert(pc(e)==2);
        if(st[e].empty()){
            F g;for(int t:f)if(t!=st[s][0]&&t!=st[s][1])g.push_back(t);
            for(int a:sub(s,2))g.push_back(a|e);
            out.push_back(move(g));
        }
    }
    for(int e=1;e<(1<<n);e++)if(pc(e)==2&&st[e].size()==3){
        int s=(st[e][0]|st[e][1]|st[e][2])^e;
        if(pc(s)!=3||!st[s].empty())continue;
        set<int> link;for(int t:st[e])link.insert(t^e);if(link.size()!=3)continue;
        F g;for(int t:f)if((t&e)!=e)g.push_back(t);for(int v:bits(e))g.push_back(s|(1<<v));out.push_back(move(g));
    }return out;
}
int main(int argc,char**argv){
    int maxn=argc>1?stoi(argv[1]):9;assert(5<=maxn&&maxn<=9);
    set<F> prev;F f;for(int t=0;t<32;t++)if(pc(t)==4)f.push_back(t);prev.insert(canon(f,5));
    const int expected[]={0,0,0,0,0,1,2,5,39,1296};
    const int expectedBall[]={0,0,0,0,1,3,12,167,10211};
    for(int n=5;n<=maxn;n++){
        set<F> S;queue<F> Q;
        auto add=[&](F const& z){F c=canon(z,n);if(S.insert(c).second)Q.push(move(c));};
        if(n==5)S=prev;
        else{
            for(auto const& z:prev)for(int t:z){F g;for(int u:z)if(u!=t)g.push_back(u);for(int tri:sub(t,3))g.push_back(tri|(1<<(n-1)));add(g);}
            while(!Q.empty()){F z=move(Q.front());Q.pop();for(auto const& g:moves(z,n))add(g);}
        }
        assert((int)S.size()==expected[n]);cerr<<"sphere "<<n<<" count "<<S.size()<<"\n";
        set<F> balls;
        for(auto const& z:S)for(int v=0;v<n;v++){
            F g;int all=0;for(int t:z)if(!(t&(1<<v))){int mask=(1<<v)-1;int u=(t&mask)|((t>>1)&~mask);g.push_back(u);all|=u;}
            assert(all==(1<<(n-1))-1);balls.insert(canon(g,n-1));
        }
        assert((int)balls.size()==expectedBall[n-1]);cerr<<"ball "<<n-1<<" count "<<balls.size()<<"\n";
        for(auto const& g:balls){cout<<n-1;for(int t:g)cout<<" "<<t;cout<<"\n";}
        prev=move(S);
    }
}

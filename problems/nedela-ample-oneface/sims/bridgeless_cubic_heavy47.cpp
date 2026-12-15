// Exact census of bridgeless cubic multigraphs, Agent 47.
// Enumerates labelled edge multiplicities; loops cannot occur in a
// connected bridgeless cubic multigraph (the third incidence is a bridge).
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using Edge=pair<int,int>;
int n;
array<int,10> deg{};
vector<Edge> es;
uint64_t total,bridgefree,dipoles,expanded,heavy,treesExamined;

bool connected(uint32_t mask,int removed=-1,int removed2=-1) {
    unsigned avail=(1u<<n)-1;
    if(removed>=0)avail&=~(1u<<removed);
    if(removed2>=0)avail&=~(1u<<removed2);
    if(!avail)return false;
    unsigned seen=avail&(-avail);
    for(int k=0;k<n;k++){
        unsigned old=seen;
        for(unsigned j=0;j<es.size();j++)if(mask>>j&1){
            auto [u,v]=es[j];unsigned uv=(1u<<u)|(1u<<v);
            if((avail&uv)==uv && (seen&uv))seen|=uv;
        }
        if(seen==old)break;
    }
    return seen==avail;
}
bool heavyOdd(uint32_t mask){
    unsigned remaining=(1u<<n)-1;
    while(remaining){
        unsigned seen=remaining&(-remaining);
        for(int k=0;k<n;k++){
            unsigned old=seen;
            for(unsigned j=0;j<es.size();j++)if(mask>>j&1){
                auto [u,v]=es[j];unsigned uv=(1u<<u)|(1u<<v);
                if(seen&uv)seen|=uv;
            }
            if(seen==old)break;
        }
        int count=0;
        for(unsigned j=0;j<es.size();j++)if(mask>>j&1)
            count+=(seen>>es[j].first)&1;
        if(count>=3 && count%2)return true;
        remaining&=~seen;
    }
    return false;
}
bool hasHeavyOdd(){
    unsigned full=(1u<<es.size())-1;
    for(unsigned m=0;m<=full;m++)if(__builtin_popcount(m)==n-1 && connected(m)){
        ++treesExamined;
        if(heavyOdd(full^m))return true;
    }
    return false;
}
bool fullExpansion(){
    // For n>2 in a connected cubic graph, every double edge is a disjoint
    // digon and every other vertex is a candidate core vertex.
    int mult[10][10]={};
    for(auto [u,v]:es)++mult[u][v],++mult[v][u];
    int mate[10];fill(mate,mate+10,-1);
    for(int u=0;u<n;u++)for(int v=u+1;v<n;v++)if(mult[u][v]==2){
        assert(mate[u]<0&&mate[v]<0);
        mate[u]=v;mate[v]=u;
    }
    int core=0;
    for(int u=0;u<n;u++)if(mate[u]<0){
        ++core;
        for(int v=0;v<n;v++)if(mult[u][v] && mate[v]<0)return false;
    }else{
        for(int v=0;v<n;v++)if(v!=mate[u] && mult[u][v] && mate[v]>=0)return false;
    }
    return core>0;
}
void inspect(){
    ++total;
    unsigned full=(1u<<es.size())-1;
    if(!connected(full))return;
    for(unsigned j=0;j<es.size();j++)if(!connected(full^(1u<<j)))return;
    ++bridgefree;
    bool d=n==2, e=!d&&fullExpansion(), h=hasHeavyOdd();
    if(h==(d||e)){
        cerr<<"FAIL n="<<n<<" expansion="<<e<<" heavy="<<h<<":";
        for(auto [u,v]:es)cerr<<" "<<u<<"-"<<v;
        cerr<<endl;abort();
    }
    dipoles+=d;expanded+=e;heavy+=h;
}
void rec(int v);
void assign(int v,int w,int left){
    if(w==n){
        if(!left)rec(v+1);
        return;
    }
    int available=0;for(int u=w;u<n;u++)available+=deg[u];
    if(available<left)return;
    for(int k=0;k<=min(left,deg[w]);k++){
        deg[w]-=k;for(int i=0;i<k;i++)es.emplace_back(v,w);
        assign(v,w+1,left-k);
        deg[w]+=k;for(int i=0;i<k;i++)es.pop_back();
    }
}
void rec(int v){
    if(v==n){inspect();return;}
    int d=deg[v];deg[v]=0;assign(v,v+1,d);deg[v]=d;
}
int main(){
    for(n=2;n<=8;n+=2){
        total=bridgefree=dipoles=expanded=heavy=treesExamined=0;
        deg.fill(0);for(int i=0;i<n;i++)deg[i]=3;
        rec(0);
        assert(bridgefree==dipoles+expanded+heavy);
        cout<<"n="<<n<<" all="<<total<<" bridgeless="<<bridgefree
            <<" dipole="<<dipoles<<" full expansions="<<expanded<<" heavy odd="<<heavy
            <<" trees examined="<<treesExamined<<endl;
    }
    cout<<"PASS"<<endl;
}

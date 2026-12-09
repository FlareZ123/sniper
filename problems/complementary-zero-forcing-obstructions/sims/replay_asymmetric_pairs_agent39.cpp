// Exact finite replay of 71 asymmetric edge-pair families, Agent39.
// g++ -O3 -std=c++17 replay_asymmetric_pairs_agent39.cpp -o /tmp/asym && /tmp/asym
#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Graph=vector<Mask>;
const vector<array<int,3>> templates={
    {16388,11,52},{20496,15,17},{20496,17,31},{6400,25,38},
    {16412,17,30},{16412,17,31},{4680,9,39},{4680,9,47},
    {8290,12,61},{8266,21,42},{29248,11,52},{29248,11,60},
    {29248,23,24},{29248,24,31},{29192,24,31},{4776,20,39},
    {4776,20,55},{9313,18,57},{9313,18,59},{5832,14,49},
    {5832,24,43},{5832,24,59},{5832,30,49},{5304,14,49},
    {5304,18,43},{5304,18,59},{5304,30,49},{15426,22,41},
    {15426,22,45},{15426,29,46},{1752,24,43},{1752,24,59},
    {4001,21,42},{4001,21,46},{4001,23,46},{5033,20,37},
    {5033,20,39},{5033,20,53},{5033,20,55},{5848,14,49},
    {5848,24,43},{5848,24,59},{5848,30,49},{4909,19,44},
    {4909,19,46},{4909,27,44},{4909,27,46},{21106,17,31},
    {21225,10,41},{21225,10,43},{21225,10,57},{21225,10,59},
    {21225,28,35},{21225,28,51},{21225,30,35},{21225,30,51},
    {24113,26,34},{24113,30,34},{24113,34,58},{24113,34,62},
    {22321,7,56},{22321,7,60},{22321,20,55},{22321,30,51},
    {21118,7,56},{21118,7,57},{21118,12,52},{21118,12,53},
    {21118,12,60},{21118,12,61},{21118,15,57},
};
int pop(Mask x){return __builtin_popcount(x);}
int first(Mask x){return __builtin_ctz(x);}
Graph graph(array<int,3> row,int m){
    Graph g(6+2*m);
    auto edge=[&](int i,int j){g[i]|=Mask(1)<<j;g[j]|=Mask(1)<<i;};
    int e=0;
    for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,e++)if((row[0]>>e)&1)edge(i,j);
    for(int k=0;k<m;k++){
        int u=6+2*k,v=u+1;edge(u,v);
        for(int i=0;i<6;i++){
            if((row[1]>>i)&1)edge(i,u);
            if((row[2]>>i)&1)edge(i,v);
        }
    }
    return g;
}
int mz(const Graph& g,int del=-1){
    Mask full=(Mask(1)<<g.size())-1;
    if(del>=0)full^=Mask(1)<<del;
    vector<uint8_t> good(full+1);good[0]=1;
    int best=0;
    for(Mask w=1;w<=full;w++){
        if(w&~full)continue;
        for(Mask b=full^w;b;b&=b-1){
            Mask x=g[first(b)]&w;
            if(x && !(x&(x-1)) && good[w^x]){
                good[w]=1;best=max(best,pop(w));break;
            }
        }
    }
    return best;
}
bool connected_leafless(const Graph& g){
    Mask seen=1,prev=0;
    for(Mask a:g)if(pop(a)<2)return false;
    while(seen!=prev){prev=seen;for(Mask b=prev;b;b&=b-1)seen|=g[first(b)];}
    return pop(seen)==int(g.size());
}
// Exact graph isomorphism: joint color refinement, then exhaustive extension.
bool extend(const Graph& a,const Graph& b,const vector<int>& ca,const vector<int>& cb,
            vector<int>& f,Mask used){
    int n=a.size(),v=-1;Mask choices=0;
    for(int i=0;i<n;i++)if(f[i]<0){
        Mask options=0;
        for(int j=0;j<n;j++)if(!(used>>j&1) && ca[i]==cb[j]){
            bool ok=true;
            for(int k=0;k<n;k++)if(f[k]>=0 && ((a[i]>>k&1)!=(b[j]>>f[k]&1))){ok=false;break;}
            if(ok)options|=Mask(1)<<j;
        }
        if(!options)return false;
        if(v<0 || pop(options)<pop(choices)){v=i;choices=options;}
    }
    if(v<0)return true;
    while(choices){int j=first(choices);choices&=choices-1;f[v]=j;
        if(extend(a,b,ca,cb,f,used|(Mask(1)<<j)))return true;
    }
    f[v]=-1;return false;
}
bool iso(const Graph& a,const Graph& b){
    int n=a.size();if(int(b.size())!=n)return false;
    vector<int> colors(2*n);for(int i=0;i<n;i++){colors[i]=pop(a[i]);colors[n+i]=pop(b[i]);}
    for(int round=0;round<=2*n;round++){
        map<vector<int>,int> ids;vector<int> next(2*n);
        for(int i=0;i<2*n;i++){
            int off=i<n?0:n;Mask ns=i<n?a[i]:b[i-n];vector<int> key{colors[i]};
            vector<int> neighbors;while(ns){neighbors.push_back(colors[off+first(ns)]);ns&=ns-1;}
            sort(neighbors.begin(),neighbors.end());key.insert(key.end(),neighbors.begin(),neighbors.end());
            auto it=ids.find(key);if(it==ids.end())it=ids.emplace(key,ids.size()).first;
            next[i]=it->second;
        }
        vector<int> balance(ids.size());for(int i=0;i<n;i++){balance[next[i]]++;balance[next[n+i]]--;}
        if(any_of(balance.begin(),balance.end(),[](int x){return x!=0;}))return false;
        if(next==colors)break;
        colors=next;
    }
    vector<int> ca(colors.begin(),colors.begin()+n),cb(colors.begin()+n,colors.end()),f(n,-1);
    return extend(a,b,ca,cb,f,0);
}
int coremask(initializer_list<pair<int,int>> edges){
    int h=0,e=0;for(int i=0;i<6;i++)for(int j=i+1;j<6;j++,e++)
        for(auto p:edges)if(p==make_pair(i,j))h|=1<<e;
    return h;
}
int main(){
    if(templates.size()!=71)return 1;
    long checks=0,comparisons=0,old_comparisons=0;
    int ha=coremask({{0,1},{0,5},{1,2},{1,5},{2,3},{2,4},{3,4},{4,5}});
    int hb=coremask({{0,2},{0,3},{0,4},{0,5},{1,2},{1,3},{2,3},{3,4},{4,5}});
    vector<array<int,3>> old={{ha,18,18},{ha,20,20},{hb,9,9},{hb,12,12}};
    for(int m=2;m<=7;m++){
        vector<Graph> seen;
        for(auto row:templates){
            Graph g=graph(row,m);
            if(row[1]>=row[2] || !connected_leafless(g))return 2;
            if(m<=6){
                int t=m+4;if(mz(g)!=t)return 3;checks++;
                // Pair permutations preserve orientations; only the first pair need be tested.
                for(int v=0;v<8;v++){if(mz(g,v)!=t-1)return 4;checks++;}
            }
            for(const auto& h:seen){comparisons++;if(iso(g,h))return 5;}
            if(m<=3)for(auto r:old){old_comparisons++;if(iso(g,graph(r,m)))return 6;}
            seen.push_back(g);
        }
        cout<<"m="<<m<<" distinct="<<seen.size()<<"\n";
    }
    cout<<"PASS criticality="<<checks<<" pairwise_iso="<<comparisons<<" old_iso="<<old_comparisons<<"\n";
}

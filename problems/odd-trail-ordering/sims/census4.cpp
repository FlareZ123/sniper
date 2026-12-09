#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
using namespace std;
constexpr int n=4,k=3,all=(1<<n)-1;
vector<int> types;
array<int,7> c{};
array<int,11> x{};
uint64_t total=0,connected=0,minimal=0,route_ok=0,max_nodes=0;
vector<int> edges;
uint64_t nodes;
bool search(int i,uint64_t used);
bool path(int i,int v,int seen,uint64_t used){
    if(v==i+1)return search(i+1,used);
    int prev=-1;
    for(int j=0;j<(int)edges.size();++j){
        if((used>>j&1) || !(edges[j]>>v&1) || edges[j]==prev)continue;
        prev=edges[j];
        for(int w=0;w<n;++w)if((edges[j]>>w&1) && !(seen>>w&1))
            if(path(i,w,seen|(1<<w),used|(1ULL<<j)))return true;
    }
    return false;
}
bool search(int i,uint64_t used){++nodes;if(i==k)return true;return path(i,i,1<<i,used);}
void enumerate(int j){
    if(j==(int)types.size()){
        ++total;
        for(int d:c)if(d<k)return;
        ++connected;
        for(int l=0;l<j;++l)if(x[l]){
            bool tight=false;for(int s=1;s<8;++s)if(c[s-1]==k&&(types[l]&s)&&(types[l]&(all^s)))tight=true;
            if(!tight)return;
        }
        ++minimal;edges.clear();for(int l=0;l<j;++l)for(int r=0;r<x[l];++r)edges.push_back(types[l]);
        assert(edges.size()<=k*(n-1));nodes=0;
        if(!search(0,0)){
            cerr<<"COUNTEREXAMPLE";for(int l=0;l<j;++l)if(x[l])cerr<<" "<<types[l]<<":"<<x[l];cerr<<"\n";exit(1);
        }
        ++route_ok;max_nodes=max(max_nodes,nodes);return;
    }
    int e=types[j];
    for(int v=0;v<=k;++v){x[j]=v;enumerate(j+1);for(int s=1;s<8;++s)if((e&s)&&(e&(all^s)))++c[s-1];}
    for(int s=1;s<8;++s)if((e&s)&&(e&(all^s)))c[s-1]-=k+1;
}
int main(){for(int e=1;e<=all;++e)if(__builtin_popcount((unsigned)e)>=2)types.push_back(e);assert(types.size()==11);enumerate(0);cout<<"capacity_vectors="<<total<<" connected="<<connected<<" deletion_minimal="<<minimal<<" routed="<<route_ok<<" max_route_nodes="<<max_nodes<<"\n";assert(total==4194304 && minimal==route_ok);}

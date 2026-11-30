// Generic homogeneous degree-eight coefficient matrix over Z.
// Every selected elimination pivot is a unit, hence valid over EVERY field.
// g++ -O3 -std=c++17 agent8_generic_degree8.cpp -o degree8 && ./degree8
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <unordered_map>
#include <vector>
using namespace std;
using Key=uint64_t; using Sparse=vector<pair<uint16_t,uint16_t>>;
constexpr int d=8,n=1<<d;
int main(){
    array<Key,18> powers{};powers[0]=1;for(int i=1;i<18;i++)powers[i]=9*powers[i-1];
    int pathcount=1;for(int i=0;i<=d;i++)pathcount*=3;
    vector<array<int,d+1>> paths(pathcount);
    for(int j=0;j<pathcount;j++){int x=j;for(auto &v:paths[j]){v=x%3;x/=3;}}
    unordered_map<Key,Sparse> rows;rows.reserve(300000);
    for(int w=0;w<n;w++)for(auto &path:paths){
        Key k=0;
        for(int i=0;i<d;i++){
            int v=((w>>(d-1-i))&1)*9+path[i]*3+path[i+1];
            k+=powers[v];
        }
        k=9*k+3*path.front()+path.back();
        auto &r=rows[k];
        if(!r.empty() && r.back().first==w)r.back().second++;
        else r.emplace_back(w,1);
    }
    vector<pair<Key,const Sparse*>> order;order.reserve(rows.size());
    size_t nnz=0;
    for(auto &[k,r]:rows){order.emplace_back(k,&r);nnz+=r.size();}
    cerr<<"rows "<<rows.size()<<" nonzeros "<<nnz<<"\n";
    sort(order.begin(),order.end(),[](auto a,auto b){
        return a.second->size()!=b.second->size()?a.second->size()<b.second->size():a.first<b.first;
    });
    vector<array<int64_t,n>> basis;vector<int> pivots;vector<Key> keys;
    vector<bool> done(order.size(),false);
    int64_t maxabs=0;
    for(int pass=0;pass<10;pass++){
        int oldrank=basis.size();
        for(size_t j=0;j<order.size();j++){
            if(done[j])continue;
            auto [k,r]=order[j];array<int64_t,n> v{};
            for(auto [w,c]:*r)v[w]=c;
            for(size_t i=0;i<basis.size();i++){
                int64_t a=v[pivots[i]];if(!a)continue;
                for(int l=0;l<n;l++){
                    __int128 z=(__int128)v[l]-(__int128)a*basis[i][l];
                    assert(z<=INT64_MAX && z>=-INT64_MAX);
                    v[l]=(int64_t)z;maxabs=max(maxabs,abs(v[l]));
                }
            }
            int p=-1;bool any=false;
            for(int l=0;l<n;l++){
                if(v[l])any=true;
                if(abs(v[l])==1){p=l;break;}
            }
            if(!any){done[j]=true;continue;}
            if(p<0)continue;
            if(v[p]<0)for(auto &z:v)z=-z;
            basis.push_back(v);pivots.push_back(p);keys.push_back(k);done[j]=true;
            if(basis.size()==n)break;
        }
        cerr<<"pass "<<pass<<" rank "<<basis.size()<<" maxabs "<<maxabs<<"\n";
        if(basis.size()==n||basis.size()==oldrank)break;
    }
    for(auto k:keys)cout<<k<<",";cout<<"\n";
    for(auto p:pivots)cout<<p<<",";cout<<"\n";
    assert(basis.size()==n);
}

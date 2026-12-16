// Arbitrary or connected marked quadruple with full triple marginals and
// nonconstant total marked high parity. Extends StarSupport91's algebra.
#define main prior_star_main
#include "StarSupport91.cpp"
#undef main

void general(U start,int label) {
    auto fs=factors(2);using K=pair<U,bool>;map<K,int> seen;vector<K> q{{start,0}};seen[q[0]]=0;
    struct E{int dst;Factor f;};vector<vector<E>> ed;int loops=0;
    for(size_t i=0;i<q.size();i++){
        auto [s,lg]=q[i];ed.push_back({});
        for(auto f:fs){bool L=lg||mass(f.g)>=3;U t=canon(conv(s,f.m));if(!allowed(t,true))continue;
            K key{t,L};auto[it,ins]=seen.emplace(key,q.size());if(ins)q.push_back(key);
            ed[i].push_back({it->second,f});if(it->second==(int)i){assert(mass(f.g)==2);loops++;}else assert(pop(t)>pop(s));}
    }
    vector<int> ord(q.size());iota(ord.begin(),ord.end(),0);
    sort(ord.begin(),ord.end(),[&](int i,int j){return pop(q[i].first)<pop(q[j].first);});
    vector<array<int,7>> mx(q.size());for(auto& x:mx)x.fill(-10000);mx[0].fill(0);
    for(int i:ord)for(auto e:ed[i]){if(i==e.dst)continue;auto g=e.f.g;bool L=mass(g)>=3;
        array<int,7>w{1,L,L?mass(g):0,L?g[0]:0,L?g[1]:0,L?g[2]:0,L?g[3]:0};
        for(int j=0;j<7;j++)mx[e.dst][j]=max(mx[e.dst][j],mx[i][j]+w[j]);}
    int n=0;array<int,7>b{};for(size_t i=0;i<q.size();i++)if(q[i].second){n++;for(int j=0;j<7;j++)b[j]=max(b[j],mx[i][j]);}
    cout<<"start "<<label<<" states "<<q.size()<<" exterior "<<n<<" loops "<<loops<<" maxima ";for(int x:b)cout<<x<<",";cout<<"\n";
    if(label==0){assert(q.size()==409527&&n==390512&&loops==3756);assert((b==array<int,7>{9,7,22,14,14,14,14}));}
    if(label==1){assert(q.size()==7478&&n==6116&&loops==152);assert((b==array<int,7>{6,4,12,8,8,8,8}));}
    if(label==2){assert(b[1]==4&&b[2]==12);for(int j=3;j<7;j++)assert(b[j]==8);}
}
int main(){init();general(1,0);U p=1;for(int j:{0,6,10})p=canon(conv(p,fm[j]));general(p,1);general(base,2);cout<<"PASS\n";}

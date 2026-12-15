// Exact rank-five upper-bound certificate. No floating point arithmetic.
// Compile: c++ -O3 -std=c++17 rank5_upper_agent7.cpp -o rank5 && ./rank5
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <vector>
using namespace std;
using Mask=uint32_t;
using Vec=array<int,5>;
using Form=pair<Vec,int>;
int det4(array<array<int,4>,4> a){
    array<int,4> p{0,1,2,3}; int ans=0;
    do{
        int k=1,s=0;
        for(int i=0;i<4;i++){k*=a[i][p[i]];for(int j=0;j<i;j++)s+=p[j]>p[i];}
        ans+=(s&1)?-k:k;
    }while(next_permutation(p.begin(),p.end()));
    return ans;
}
int dot(Vec a,Vec b){int x=0;for(int i=0;i<5;i++)x+=a[i]*b[i];return x;}
int main(){
    vector<Vec> cube;
    for(int x=1;x<32;x++){Vec a{};for(int i=0;i<5;i++)a[i]=(x>>i)&1;cube.push_back(a);}
    auto validity=[&](Vec v,int q){
        Mask m=0;
        for(int i=0;i<31;i++){int z=dot(v,cube[i]);if(z==0||z==q)m|=Mask(1)<<i;}
        return m;
    };
    // Every cube-generated proper subspace lies in one of these hyperplanes.
    set<Mask> hset;
    for(int i=0;i<31;i++)for(int j=i+1;j<31;j++)for(int k=j+1;k<31;k++)for(int l=k+1;l<31;l++){
        Vec v{};array<Vec,4> rows{cube[i],cube[j],cube[k],cube[l]};
        for(int c=0;c<5;c++){
            array<array<int,4>,4> a{};
            for(int u=0;u<4;u++){int t=0;for(int z=0;z<5;z++)if(z!=c)a[u][t++]=rows[u][z];}
            v[c]=(c&1)?-det4(a):det4(a);
        }
        if(all_of(v.begin(),v.end(),[](int x){return x==0;}))continue;
        Mask m=0;for(int t=0;t<31;t++)if(dot(v,cube[t])==0)m|=Mask(1)<<t;
        hset.insert(m);
    }
    assert(hset.size()==625);
    set<Mask> unions;
    for(auto a:hset)for(auto b:hset)unions.insert(a|b);
    vector<Mask> us(unions.begin(),unions.end());
    assert(us.size()==160311);
    cout<<"hyperplanes "<<hset.size()<<" pair unions "<<us.size()<<'\n';
    // Cramer's rule plus bordered Hadamard gives |a_i|, q <= 6.
    map<Mask,bool> cover;set<Form> ex;int forms=0;
    for(int a=-6;a<=6;a++)for(int b=a;b<=6;b++)for(int c=b;c<=6;c++)
    for(int d=c;d<=6;d++)for(int e=d;e<=6;e++)for(int q=1;q<=6;q++){
        Vec v{a,b,c,d,e};int g=q;for(int z:v)g=gcd(g,z);if(g!=1)continue;
        forms++;Mask m=validity(v,q);
        auto it=cover.find(m);
        if(it==cover.end()){
            bool yes=false;
            for(auto h:us)if((m&~h)==0){yes=true;break;}
            it=cover.emplace(m,yes).first;
        }
        if(!it->second)ex.insert({v,q});
    }
    const set<Form> expected={
        {{-2,-1,1,1,1},1},{{-2,1,1,1,1},1},{{-1,-1,-1,1,1},1},
        {{-1,-1,-1,1,2},1},{{-1,-1,0,1,1},1},{{-1,-1,1,1,1},1},
        {{-1,-1,1,1,1},2},{{-1,-1,1,1,2},1},{{-1,0,1,1,1},1},
        {{-1,1,1,1,1},1},{{-1,1,1,1,1},2},{{0,0,0,0,0},1},{{0,0,0,0,1},1}
    };
    assert(forms==35490 && cover.size()==4082 && ex==expected);
    cout<<"primitive sorted forms "<<forms<<" masks "<<cover.size()<<" exceptions "<<ex.size()<<'\n';
    set<Form> actual;
    for(auto [v,q]:ex){
        if(all_of(v.begin(),v.end(),[](int x){return x==0;}))continue;
        do{actual.insert({v,q});}while(next_permutation(v.begin(),v.end()));
    }
    assert(actual.size()==170);
    vector<Mask> actualMasks;
    for(auto [v,q]:actual)actualMasks.push_back(validity(v,q));
    // Noncoverable S can use only the exceptional forms. If a non-coordinate
    // form occurs, permute it to a sorted representative and enumerate S.
    int representatives=0;
    for(auto [v,q]:ex){
        if(count(v.begin(),v.end(),0)>=4)continue;
        representatives++;
        Mask m=validity(v,q);vector<int> ids;
        for(int t=0;t<31;t++)if(m>>t&1)ids.push_back(t);
        int k=ids.size(),N=1<<k;assert(k<=19);
        auto compress=[&](Mask h){
            int ans=0;for(int i=0;i<k;i++)if(h>>ids[i]&1)ans|=1<<i;return ans;
        };
        vector<int> c(N);vector<char> cov(N);
        for(Mask h:actualMasks)c[compress(h)]++;
        for(Mask h:us)cov[compress(h)]=1;
        // Superset zeta transforms count valid forms and detect coverability.
        for(int j=0;j<k;j++)for(int t=0;t<N;t++)if(!(t>>j&1)){
            c[t]+=c[t|(1<<j)];cov[t]|=cov[t|(1<<j)];
        }
        int maxmin=0;
        for(int t=0;t<N;t++)if(!cov[t]){
            int s=__builtin_popcount((unsigned)t);
            maxmin=max(maxmin,min(s,c[t]));
            assert(min(s,c[t])<=6);
        }
        assert(maxmin==6);
        for(auto x:v)cout<<x<<',';
        cout<<" / "<<q<<" mask "<<k<<" maxmin "<<maxmin<<'\n';
    }
    assert(representatives==11);
    cout<<"PASS: every noncoverable spanning S has min(row, column directions) <= 6\n";
}

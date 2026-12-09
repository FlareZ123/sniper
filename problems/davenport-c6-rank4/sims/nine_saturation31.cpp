// Exact projected seven-factor saturation obstruction, F_5.
// g++ -O3 -std=c++17 nine_saturation31.cpp -o nine_saturation31
// Modes 0,1,2: basis 432, basis 333, rectangle (spans Z exponent <=3).
#include <algorithm>
#include <array>
#include <cassert>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
using Vec=array<int,3>; using Poly=array<int,125>;
vector<Vec> mons[13],dirs; vector<int> mids[13];
int nxt[13][125][3];
int enc(Vec v){return 25*v[0]+5*v[1]+v[2];}
Poly mult(const Poly& p,int d,int j){
    Poly q{}; auto v=dirs[j];
    for(int i:mids[d]) if(p[i]) for(int k=0;k<3;k++)
        if(nxt[d][i][k]>=0) q[nxt[d][i][k]]+=p[i]*v[k];
    for(int i:mids[d+1]) q[i]%=5;
    return q;
}
vector<int> targets(int d,Vec mu){
    vector<int> t;
    for(auto a:mons[d]) if(a[0]<=mu[0]&&a[1]<=mu[1]&&a[2]<=mu[2])
        t.push_back(enc({4-a[0],4-a[1],4-a[2]}));
    return t;
}
int common(const Poly& p,const vector<int>& t){
    int c=p[t.front()]; if(!c)return 0;
    for(int i:t)if(p[i]!=c)return 0;
    return c;
}
vector<int> t5,sel; vector<vector<int>> passes; long long tested=0;
void dfs(int d,int lo,const Poly& p){
    if(d==7){++tested;if(common(p,t5))passes.push_back(sel);return;}
    for(int j=lo;j<(int)dirs.size();++j){
        sel.push_back(j);dfs(d+1,j,mult(p,d,j));sel.pop_back();
    }
}
int main(int argc,char**argv){
    int s=argc>1?atoi(argv[1]):0;assert(s>=0&&s<=2);
    Vec mu=s==0?Vec{4,3,2}:s==1?Vec{3,3,3}:Vec{4,4,3};
    for(int a=0;a<5;++a)for(int b=0;b<5;++b)for(int c=0;c<5;++c){
        Vec v{a,b,c};int d=a+b+c,i=enc(v);
        mons[d].push_back(v);mids[d].push_back(i);
        for(int k=0;k<3;++k){auto w=v;++w[k];nxt[d][i][k]=w[k]<5?enc(w):-1;}
        if(a==1||(a==0&&b==1)||(a==0&&b==0&&c==1))dirs.push_back(v);
    }
    assert(dirs.size()==31);t5=targets(5,mu);auto t4=targets(4,mu);
    Poly one{};one[0]=1;dfs(0,0,one);
    assert(tested==10295472);assert(passes.size()==(s==0?47:s==1?19:16));
    map<vector<int>,int> six;
    long long double_repeat=0;
    for(auto v:passes){
        assert(set<int>(v.begin(),v.end()).size()==7);
        for(int j:v){auto a=dirs[j];assert((a[0]+a[1]+a[2])%5!=0);}
        for(int i=0;i<7;++i){
            auto u=v;u.erase(u.begin()+i);
            // No two passing seven-multisets share a six-submultiset.
            assert(six.emplace(u,v[i]).second);
            Poly q=one;int d=0;for(int j:u)q=mult(q,d++,j);
            // Both selected extra directions repeat a member of the fixed baseline.
            for(int j=0;j<6;++j)for(int k=j+1;k<6;++k){
                ++double_repeat;
                assert(!common(mult(mult(q,6,u[j]),7,u[k]),t4));
            }
        }
    }
    assert(six.size()==passes.size()*7);assert(double_repeat==(s==0?4935:s==1?1995:1680));
    cout<<"shape="<<s<<" multisets="<<tested<<" passes="<<passes.size()
        <<" distinct six-submultisets="<<six.size()<<" double-repeat exclusions="<<double_repeat<<"\n";
}
